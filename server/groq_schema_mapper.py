"""
Groq-backed helper for schema mapping suggestions.

Uses Groq's OpenAI-compatible chat completions endpoint without requiring an
extra SDK so the server can fall back gracefully when the API key is missing.
"""
import json
import os
import re
from pathlib import Path
from typing import Any, Dict, Optional
from urllib import error, request


class GroqSchemaMapperError(RuntimeError):
    """Raised when the Groq mapping request cannot be completed."""


class GroqSchemaMapper:
    def __init__(
        self,
        api_key: Optional[str] = None,
        model: Optional[str] = None,
        timeout: int = 45
    ):
        local_env = self._load_local_env()
        self.api_key = api_key or os.environ.get("GROQ_API_KEY") or local_env.get("GROQ_API_KEY")
        self.model = (
            model
            or os.environ.get("GROQ_MODEL")
            or local_env.get("GROQ_MODEL")
            or "llama-3.3-70b-versatile"
        )
        self.timeout = timeout
        self.endpoint = "https://api.groq.com/openai/v1/chat/completions"
        self.user_agent = (
            "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 "
            "(KHTML, like Gecko) AntiGravityMigration/1.0 Safari/537.36"
        )

    @property
    def is_configured(self) -> bool:
        return bool(self.api_key)

    def suggest_table_mapping(
        self,
        source_table: str,
        source_entry: Dict[str, Any],
        target_candidates: Dict[str, Dict[str, Any]],
        algorithm_hint: Optional[Dict[str, Any]] = None
    ) -> Dict[str, Any]:
        """
        Ask Groq for the best target table and column mapping for one source table.
        """
        if not self.is_configured:
            raise GroqSchemaMapperError("GROQ_API_KEY is not configured")

        prompt = self._build_mapping_prompt(
            source_table=source_table,
            source_entry=source_entry,
            target_candidates=target_candidates,
            algorithm_hint=algorithm_hint or {}
        )
        raw_text = self._chat_completion(prompt)
        parsed = self._extract_json(raw_text)

        return {
            "target_table": parsed.get("target_table"),
            "column_mapping": parsed.get("column_mapping") or {},
            "confidence": self._coerce_confidence(parsed.get("confidence")),
            "notes": str(parsed.get("notes") or "").strip(),
            "review_focus": parsed.get("review_focus") or []
        }

    def _build_mapping_prompt(
        self,
        source_table: str,
        source_entry: Dict[str, Any],
        target_candidates: Dict[str, Dict[str, Any]],
        algorithm_hint: Dict[str, Any]
    ) -> str:
        source_payload = self._serialize_table_entry(source_table, source_entry)
        target_payload = {
            table_name: self._serialize_table_entry(table_name, table_entry)
            for table_name, table_entry in target_candidates.items()
        }

        return f"""You are a senior database migration analyst.

Your task is to map ONE legacy source table to the best target table from the provided candidates.

Rules:
1. Use only the candidate target tables provided.
2. Prefer semantic meaning, foreign key relationships, primary keys, and type compatibility over raw name similarity.
3. Map only source columns and target columns that exist in the supplied schemas.
4. If no target table is reliable, set "target_table" to null and return an empty object for "column_mapping".
5. Keep confidence between 0 and 1.
6. Return ONLY valid JSON. No markdown. No explanation outside JSON.

Current algorithm hint:
{json.dumps(algorithm_hint, indent=2)}

Source table:
{json.dumps(source_payload, indent=2)}

Candidate target tables:
{json.dumps(target_payload, indent=2)}

Return this JSON shape exactly:
{{
  "target_table": "target_table_name or null",
  "column_mapping": {{
    "source_column_name": "target_column_name"
  }},
  "confidence": 0.0,
  "notes": "short explanation",
  "review_focus": ["optional short caution"]
}}"""

    def _serialize_table_entry(self, table_name: str, table_entry: Dict[str, Any]) -> Dict[str, Any]:
        columns = table_entry.get("columns") or {}
        if isinstance(columns, dict):
            column_items = [
                {"name": column_name, "type": column_type}
                for column_name, column_type in columns.items()
            ]
        else:
            column_items = [{"name": str(column_name), "type": "UNKNOWN"} for column_name in columns]

        return {
            "table_name": table_name,
            "primary_key": table_entry.get("pk"),
            "columns": column_items,
            "foreign_keys": table_entry.get("foreign_keys") or []
        }

    def _chat_completion(self, prompt: str) -> str:
        payload = {
            "model": self.model,
            "temperature": 0.1,
            "max_tokens": 1400,
            "messages": [
                {
                    "role": "system",
                    "content": "Return strict JSON only. Do not wrap the response in markdown."
                },
                {
                    "role": "user",
                    "content": prompt
                }
            ]
        }

        req = request.Request(
            self.endpoint,
            data=json.dumps(payload).encode("utf-8"),
            headers={
                "Authorization": f"Bearer {self.api_key}",
                "Content-Type": "application/json",
                "Accept": "application/json",
                "User-Agent": self.user_agent
            },
            method="POST"
        )

        try:
            with request.urlopen(req, timeout=self.timeout) as response:
                body = json.loads(response.read().decode("utf-8"))
        except error.HTTPError as exc:
            detail = exc.read().decode("utf-8", errors="ignore")
            raise GroqSchemaMapperError(f"Groq request failed with HTTP {exc.code}: {detail[:300]}") from exc
        except error.URLError as exc:
            raise GroqSchemaMapperError(f"Groq request failed: {exc.reason}") from exc
        except Exception as exc:
            raise GroqSchemaMapperError(f"Groq request failed: {exc}") from exc

        choices = body.get("choices") or []
        if not choices:
            raise GroqSchemaMapperError("Groq response did not contain any choices")

        message = choices[0].get("message") or {}
        content = message.get("content")
        if not content:
            raise GroqSchemaMapperError("Groq response did not contain message content")

        return str(content)

    def _extract_json(self, raw_text: str) -> Dict[str, Any]:
        text = str(raw_text or "").strip()
        text = re.sub(r"^```(?:json)?\s*", "", text)
        text = re.sub(r"\s*```$", "", text)

        start = text.find("{")
        end = text.rfind("}")
        if start == -1 or end == -1 or end < start:
            raise GroqSchemaMapperError(f"Groq response did not contain a JSON object: {text[:300]}")

        try:
            return json.loads(text[start:end + 1])
        except json.JSONDecodeError as exc:
            raise GroqSchemaMapperError(f"Failed to parse Groq JSON response: {text[:300]}") from exc

    def _coerce_confidence(self, value: Any) -> float:
        try:
            confidence = float(value)
        except (TypeError, ValueError):
            confidence = 0.0
        return max(0.0, min(confidence, 1.0))

    def _load_local_env(self) -> Dict[str, str]:
        """
        Lightweight .env reader so the mapper can work without python-dotenv.
        Looks for `.env` next to this module, then in the process cwd.
        """
        candidate_paths = [
            Path(__file__).resolve().with_name(".env"),
            Path.cwd() / ".env"
        ]

        env_values: Dict[str, str] = {}
        for env_path in candidate_paths:
            if not env_path.exists() or not env_path.is_file():
                continue

            try:
                for raw_line in env_path.read_text(encoding="utf-8").splitlines():
                    line = raw_line.strip()
                    if not line or line.startswith("#") or "=" not in line:
                        continue
                    key, value = line.split("=", 1)
                    key = key.strip()
                    value = value.strip().strip("'").strip('"')
                    if key and key not in env_values:
                        env_values[key] = value
            except OSError:
                continue

        return env_values
