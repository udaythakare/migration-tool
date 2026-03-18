from fastapi import FastAPI, HTTPException, UploadFile, File
from fastapi.middleware.cors import CORSMiddleware
import os
import time
import json
import re
import difflib
import tempfile
import paramiko
from pydantic import BaseModel
from typing import Optional, List, Dict, Any, Tuple
try:
    from supabase import create_client, Client
except ImportError:
    create_client = None
from connect_vps import load_credentials, connect_to_vps, get_database_schema, get_fk_dependency_order
from data_parser import generate_migration_sql
from groq_schema_mapper import GroqSchemaMapper, GroqSchemaMapperError
from simple_mapper import get_fk_ordered_tables, simple_table_match
from mysql_extractor import MySQLExtractor

app = FastAPI()

# Enable CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000"],  # Allow frontend origin
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Simple in-memory cache
# Structure: { "key": {"data": ..., "timestamp": ...} }
CACHE = {}
CACHE_EXPIRY = 300  # 5 minutes

# Supabase Configuration (Optional - Load from credentials if available)
creds_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "credentials.json")
SUPABASE_URL = None
SUPABASE_KEY = None
supabase: Optional[Any] = None

if os.path.exists(creds_path):
    with open(creds_path, "r") as f:
        try:
            config = json.load(f)
            SUPABASE_URL = config.get("supabase_url")
            SUPABASE_KEY = config.get("supabase_key")
            if SUPABASE_URL and SUPABASE_KEY and create_client:
                supabase = create_client(SUPABASE_URL, SUPABASE_KEY)
                print(f"[INFO] Supabase client initialized: {SUPABASE_URL}")
        except Exception as e:
            print(f"[WARN] Failed to load Supabase config: {e}")


def _extract_migration_failure_reason(log_text: str) -> str:
    """
    Extract a concise error reason from psql output.
    """
    if not log_text:
        return ""

    lines = [line.strip() for line in str(log_text).splitlines() if line.strip()]
    if not lines:
        return ""

    def _trim(msg: str, limit: int = 300) -> str:
        if len(msg) <= limit:
            return msg
        return msg[:limit] + "..."

    # Prefer explicit SQL error markers.
    for i, line in enumerate(lines):
        if re.search(r"\b(ERROR|FATAL|PANIC)\b", line, flags=re.IGNORECASE):
            reason = line
            # Attach nearby DETAIL if present for context.
            for j in range(i + 1, min(i + 6, len(lines))):
                if lines[j].upper().startswith("DETAIL:"):
                    reason = f"{reason} | {lines[j]}"
                    break
            return _trim(reason)

    # Common psql wrapper errors.
    for line in lines:
        if line.lower().startswith("psql:"):
            return _trim(line)

    common_signals = [
        "permission denied",
        "does not exist",
        "violates foreign key constraint",
        "duplicate key value",
        "invalid input syntax",
        "syntax error",
        "connection refused",
        "authentication failed",
        "timeout",
    ]
    for line in lines:
        lower = line.lower()
        if any(sig in lower for sig in common_signals):
            return _trim(line)

    # Fallback to the last non-empty line.
    return _trim(lines[-1])

@app.get("/api/databases")
async def get_databases(refresh: bool = False):
    cache_key = "databases"
    now = time.time()
    
    # Check cache
    if not refresh and cache_key in CACHE:
        entry = CACHE[cache_key]
        if now - entry["timestamp"] < CACHE_EXPIRY:
            print("Serving databases from cache")
            return {"databases": entry["data"]}

    credentials_path = "credentials.json"
    if not os.path.exists(credentials_path):
        script_dir = os.path.dirname(os.path.abspath(__file__))
        credentials_path = os.path.join(script_dir, "credentials.json")

    creds = load_credentials(credentials_path)
    if not creds:
        raise HTTPException(status_code=500, detail="Could not load credentials")

    databases = connect_to_vps(creds)
    if databases is None:
         raise HTTPException(status_code=500, detail="Failed to connect to VPS")
    
    # Update cache
    CACHE[cache_key] = {"data": databases, "timestamp": now}
         
    return {"databases": databases}

@app.get("/api/databases/{db_name}/schema")
async def get_schema(db_name: str):
    cache_key = f"schema_{db_name}"
    now = time.time()

    # Check cache
    if cache_key in CACHE:
        entry = CACHE[cache_key]
        if now - entry["timestamp"] < CACHE_EXPIRY:
            print(f"Serving schema for {db_name} from cache")
            # If data is a dict (new format), return it directly
            if isinstance(entry["data"], dict):
                return entry["data"]
            # Fallback for old string-only cache
            return {"schema": entry["data"]}

    credentials_path = "credentials.json"
    if not os.path.exists(credentials_path):
        script_dir = os.path.dirname(os.path.abspath(__file__))
        credentials_path = os.path.join(script_dir, "credentials.json")

    creds = load_credentials(credentials_path)
    if not creds:
        raise HTTPException(status_code=500, detail="Could not load credentials")
    
    hostname = creds.get('hostname')
    username = creds.get('username')
    password = creds.get('password')
    port = creds.get('port', 22)
    key_filename = creds.get('key_filename')
    sudo_password = creds.get('sudo_password')

    client = paramiko.SSHClient()
    client.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    
    try:
        connect_kwargs = {
            "hostname": hostname,
            "username": username,
            "port": port,
        }
        if password:
            connect_kwargs["password"] = password
        if key_filename:
             connect_kwargs["key_filename"] = key_filename

        # Add timeouts
        connect_kwargs["timeout"] = 20
        connect_kwargs["banner_timeout"] = 20

        client.connect(**connect_kwargs)

        schema_ddl = get_database_schema(client, db_name, sudo_password)
        parsed_structure = parse_ddl_to_dict(schema_ddl)

        # Get FK-ordered tables directly from Postgres using recursive query
        fk_rows, fk_ordered = get_fk_dependency_order(client, db_name, sudo_password)
        table_count = len(fk_ordered)

        # Update cache
        CACHE[cache_key] = {
            "data": {
                "schema": schema_ddl,
                "parsed_structure": parsed_structure,
                "tables_ordered": fk_ordered,
                "fk_tree": fk_rows,
                "table_count": table_count,
            },
            "timestamp": now
        }

        return {
            "schema": schema_ddl,
            "parsed_structure": parsed_structure,
            "tables_ordered": fk_ordered,
            "fk_tree": fk_rows,
            "table_count": table_count,
        }
        
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
    finally:
        client.close()

@app.post("/api/parse-legacy-schema")
async def parse_legacy_schema(file: UploadFile = File(...)):
    """
    Parses an uploaded SQL file and extracts DDL statements (CREATE TABLE, etc.).
    """
    content = await file.read()
    text = content.decode("utf-8", errors="ignore")

    # Cache full legacy content on the server so the frontend doesn't need
    # to send huge SQL strings back for every migration request.
    now = time.time()
    CACHE["legacy_ddl_raw"] = {"data": text, "timestamp": now}
    
    lines = text.splitlines()
    ddl_statements = []
    current_statement = []
    in_statement = False
    
    # Simple state machine to capture DDL
    # We look for CREATE TABLE, ALTER TABLE, CREATE INDEX, CREATE VIEW, CREATE SEQUENCE
    keywords = ("CREATE TABLE", "ALTER TABLE", "CREATE INDEX", "CREATE VIEW", "CREATE SEQUENCE", "CREATE DATABASE")
    
    for line in lines:
        stripped = line.strip()
        
        # Start of a statement
        if not in_statement:
            upper_line = stripped.upper()
            if any(upper_line.startswith(k) for k in keywords):
                in_statement = True
                current_statement.append(line)
                if stripped.endswith(";"):
                    ddl_statements.append("\n".join(current_statement))
                    current_statement = []
                    in_statement = False
        else:
            # Continuation of a statement
            current_statement.append(line)
            if stripped.endswith(";"):
                ddl_statements.append("\n".join(current_statement))
                current_statement = []
                in_statement = False
                
    # Also attempt to extract dependency order from file
    ordered_tables = []
    try:
        from simple_mapper import get_fk_ordered_tables
        ordered_tables = get_fk_ordered_tables(text)
    except:
        pass

    return {
        "schema": "\n\n".join(ddl_statements),
        "ordered_tables": ordered_tables
    }

class SourceDBRequest(BaseModel):
    host: str
    port: int = 3306
    user: str
    password: str = ""
    database: str

@app.post("/api/connect-source-db")
async def connect_source_db(request: SourceDBRequest):
    """
    Connects to a source MySQL database and extracts the schema (DDL).
    """
    extractor = MySQLExtractor(
        host=request.host,
        port=request.port,
        user=request.user,
        password=request.password,
        database=request.database
    )
    
    if not extractor.connect():
        raise HTTPException(status_code=500, detail="Failed to connect to source MySQL database")
        
    try:
        tables = extractor.get_tables()
        ddl_list = []
        for table in tables:
            ddl = extractor.get_table_ddl(table)
            ddl_list.append(ddl)
            
        full_ddl = "\n\n".join(ddl_list)
        
        # Get source dependency order
        source_order = extractor.get_ordered_tables()
        
        # Cache the DDL for mapping
        now = time.time()
        CACHE["legacy_ddl_raw"] = {"data": full_ddl, "timestamp": now}
        
        # Also cache connection info for later data extraction during migration
        CACHE["source_db_info"] = {
            "data": request.dict(),
            "timestamp": now
        }
        
        return {
            "status": "success",
            "table_count": len(tables),
            "schema": full_ddl,
            "ordered_tables": source_order.get("ordered", []),
            "dependency_levels": source_order.get("levels", {})
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
    finally:
        extractor.disconnect()

class SchemaMappingRequest(BaseModel):
    legacy_schema: str
    target_schema: str

COMMON_TABLE_TOKENS = {
    "tbl",
    "table",
    "legacy",
    "source",
    "src",
    "tmp",
    "temp"
}


def _load_server_credentials() -> Dict[str, Any]:
    credentials_path = "credentials.json"
    if not os.path.exists(credentials_path):
        script_dir = os.path.dirname(os.path.abspath(__file__))
        credentials_path = os.path.join(script_dir, "credentials.json")

    creds = load_credentials(credentials_path)
    return creds or {}


def _split_identifier_tokens(name: str, drop_common_table_tokens: bool = False) -> List[str]:
    raw = re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", str(name or "")).lower()
    raw = re.sub(r"[^a-z0-9]+", "_", raw).strip("_")
    tokens = [token for token in raw.split("_") if token]

    normalized_tokens = []
    for token in tokens:
        if token.endswith("ies") and len(token) > 4:
            token = token[:-3] + "y"
        elif token.endswith("s") and len(token) > 3 and not token.endswith("ss"):
            token = token[:-1]
        if drop_common_table_tokens and token in COMMON_TABLE_TOKENS:
            continue
        normalized_tokens.append(token)

    return normalized_tokens


def _normalize_identifier(name: str, drop_common_table_tokens: bool = False) -> str:
    tokens = _split_identifier_tokens(name, drop_common_table_tokens=drop_common_table_tokens)
    return "_".join(tokens)


def _parse_identifier_list(value: str) -> List[str]:
    return [
        part.replace("`", "").replace('"', "").strip()
        for part in str(value or "").split(",")
        if part.strip()
    ]


def _extract_foreign_keys_from_ddl(ddl_text: str) -> Dict[str, List[Dict[str, Optional[str]]]]:
    fk_map: Dict[str, List[Dict[str, Optional[str]]]] = {}
    text = str(ddl_text or "")

    def ensure_table(table_name: Optional[str]) -> None:
        if table_name and table_name not in fk_map:
            fk_map[table_name] = []

    def add_fk(
        table_name: Optional[str],
        column_name: Optional[str],
        referenced_table: Optional[str],
        referenced_column: Optional[str]
    ) -> None:
        if not table_name or not referenced_table:
            return

        ensure_table(table_name)
        relation = {
            "column": column_name,
            "references_table": referenced_table,
            "references_column": referenced_column
        }
        if relation not in fk_map[table_name]:
            fk_map[table_name].append(relation)

    create_table_regex = re.compile(
        r"CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?(?:[`\"]?\w+[`\"]?\.)?[`\"]?(\w+)[`\"]?\s*\(([\s\S]*?)\);",
        re.IGNORECASE
    )
    for match in create_table_regex.finditer(text):
        table_name = match.group(1)
        body = match.group(2) or ""
        ensure_table(table_name)

        constraint_regex = re.compile(
            r"FOREIGN\s+KEY\s*\(([^)]+)\)\s*REFERENCES\s+(?:[`\"]?\w+[`\"]?\.)?[`\"]?(\w+)[`\"]?\s*\(([^)]+)\)",
            re.IGNORECASE
        )
        for constraint_match in constraint_regex.finditer(body):
            local_columns = _parse_identifier_list(constraint_match.group(1))
            referenced_table = constraint_match.group(2)
            referenced_columns = _parse_identifier_list(constraint_match.group(3))
            add_fk(
                table_name,
                local_columns[0] if local_columns else None,
                referenced_table,
                referenced_columns[0] if referenced_columns else None
            )

        for raw_line in body.splitlines():
            line = raw_line.strip().rstrip(",")
            if not line or re.search(r"\bFOREIGN\s+KEY\b", line, re.IGNORECASE):
                continue
            inline_reference = re.match(
                r"^[`\"]?(\w+)[`\"]?.*?\bREFERENCES\s+(?:[`\"]?\w+[`\"]?\.)?[`\"]?(\w+)[`\"]?(?:\s*\(([^)]+)\))?",
                line,
                re.IGNORECASE
            )
            if not inline_reference:
                continue
            referenced_columns = _parse_identifier_list(inline_reference.group(3))
            add_fk(
                table_name,
                inline_reference.group(1),
                inline_reference.group(2),
                referenced_columns[0] if referenced_columns else None
            )

    alter_table_regex = re.compile(
        r"ALTER\s+TABLE\s+(?:ONLY\s+)?(?:[`\"]?\w+[`\"]?\.)?[`\"]?(\w+)[`\"]?[\s\S]*?;",
        re.IGNORECASE
    )
    for match in alter_table_regex.finditer(text):
        table_name = match.group(1)
        statement = match.group(0) or ""
        ensure_table(table_name)

        constraint_regex = re.compile(
            r"(?:ADD\s+(?:CONSTRAINT\s+[`\"]?\w+[`\"]?\s+)?)?FOREIGN\s+KEY\s*\(([^)]+)\)\s*REFERENCES\s+(?:[`\"]?\w+[`\"]?\.)?[`\"]?(\w+)[`\"]?\s*\(([^)]+)\)",
            re.IGNORECASE
        )
        for constraint_match in constraint_regex.finditer(statement):
            local_columns = _parse_identifier_list(constraint_match.group(1))
            referenced_table = constraint_match.group(2)
            referenced_columns = _parse_identifier_list(constraint_match.group(3))
            add_fk(
                table_name,
                local_columns[0] if local_columns else None,
                referenced_table,
                referenced_columns[0] if referenced_columns else None
            )

    return fk_map


def parse_ddl_to_dict(ddl_text):
    """
    Parses SQL DDL statements into a dictionary:
    {
      "table_name": {
        "columns": {"col1": "TYPE", ...},
        "pk": "id",
        "foreign_keys": [...]
      }
    }
    """
    schema_dict = {}
    fk_map = _extract_foreign_keys_from_ddl(ddl_text)
    # Split by semicolon to get individual statements
    statements = ddl_text.split(';')
    
    for stmt in statements:
        stmt = stmt.strip()
        if not stmt: continue
        
        # Check if it's a CREATE TABLE
        create_match = re.search(r"CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?(?:[`\"]?\w+[`\"]?\.)?[`\"]?(\w+)[`\"]?", stmt, re.IGNORECASE)
        
        if create_match:
            table_name = create_match.group(1)
            
            # Extract body: content between first ( and last )
            start_idx = stmt.find('(')
            end_idx = stmt.rfind(')')
            
            if start_idx != -1 and end_idx != -1 and end_idx > start_idx:
                body = stmt[start_idx+1:end_idx]
                
                columns = {}
                pk = None
                
                # Split by newline which is standard in dumps
                lines = body.split('\n')
                for line in lines:
                    line = line.strip()
                    if not line: continue
                    
                    # Clean line
                    line = line.rstrip(',')
                    
                    # Check for PRIMARY KEY constraint: PRIMARY KEY (`id`)
                    pk_match = re.search(r"PRIMARY\s+KEY\s*\([`\"]?(\w+)[`\"]?\)", line, re.IGNORECASE)
                    if pk_match:
                        pk = pk_match.group(1)
                        continue
                        
                    # Skip other keys/constraints
                    upper_line = line.upper()
                    if upper_line.startswith("KEY") or \
                       upper_line.startswith("CONSTRAINT") or \
                       upper_line.startswith("UNIQUE") or \
                       upper_line.startswith("FULLTEXT") or \
                       upper_line.startswith("FOREIGN KEY") or \
                       upper_line.startswith("CHECK") or \
                       upper_line.startswith(")"): 
                        continue
                        
                    if line.startswith("--") or line.startswith("#"): continue
                    
                    # Extract column name and type
                    # Match: `col` TYPE ...
                    col_match = re.match(r"^[`\"]?(\w+)[`\"]?\s+([a-zA-Z0-9_]+(?:\(.*?\))?)", line)
                    if col_match:
                        col_name = col_match.group(1)
                        col_type = col_match.group(2).upper()
                        columns[col_name] = col_type
                        
                        # Check for inline PRIMARY KEY: id INT PRIMARY KEY
                        if "PRIMARY KEY" in upper_line:
                            pk = col_name
                
                schema_dict[table_name] = {
                    "columns": columns,
                    "pk": pk,
                    "foreign_keys": fk_map.get(table_name, [])
                }
                
    return schema_dict

def calculate_similarity(s1, s2):
    return difflib.SequenceMatcher(None, s1.lower(), s2.lower()).ratio()


def _column_type_family(type_name: Optional[str]) -> Optional[str]:
    type_value = str(type_name or "").upper()
    if not type_value:
        return None

    if "JSON" in type_value:
        return "json"
    if "BOOL" in type_value or "TINYINT(1)" in type_value:
        return "bool"
    if "UUID" in type_value:
        return "uuid"
    if any(token in type_value for token in ["INT", "SERIAL"]):
        return "int"
    if any(token in type_value for token in ["DECIMAL", "NUMERIC", "FLOAT", "DOUBLE", "REAL"]):
        return "numeric"
    if any(token in type_value for token in ["DATE", "TIME", "TIMESTAMP"]):
        return "datetime"
    if any(token in type_value for token in ["BYTEA", "BLOB", "BINARY"]):
        return "binary"
    if any(token in type_value for token in ["CHAR", "TEXT", "CLOB", "VARCHAR"]):
        return "text"
    return "other"


def _calculate_table_match_score(source_table: str, target_table: str) -> float:
    raw_similarity = calculate_similarity(source_table, target_table)
    source_normalized = _normalize_identifier(source_table, drop_common_table_tokens=True)
    target_normalized = _normalize_identifier(target_table, drop_common_table_tokens=True)
    normalized_similarity = calculate_similarity(source_normalized or source_table, target_normalized or target_table)

    source_tokens = set(_split_identifier_tokens(source_table, drop_common_table_tokens=True))
    target_tokens = set(_split_identifier_tokens(target_table, drop_common_table_tokens=True))
    token_union = source_tokens | target_tokens
    token_overlap = (len(source_tokens & target_tokens) / len(token_union)) if token_union else 0.0

    score = max(raw_similarity, normalized_similarity)

    if source_normalized and target_normalized and source_normalized == target_normalized:
        score += 0.55
    elif source_tokens and target_tokens and source_tokens == target_tokens:
        score += 0.45

    if source_tokens and target_tokens and (source_tokens & target_tokens):
        score += 0.35 * token_overlap

    if source_normalized and target_normalized and (
        source_normalized in target_normalized or target_normalized in source_normalized
    ):
        score += 0.18

    return round(score, 4)


def _calculate_column_match_score(
    source_column: str,
    target_column: str,
    source_type: Optional[str] = None,
    target_type: Optional[str] = None
) -> float:
    raw_similarity = calculate_similarity(source_column, target_column)
    source_normalized = _normalize_identifier(source_column)
    target_normalized = _normalize_identifier(target_column)
    normalized_similarity = calculate_similarity(source_normalized or source_column, target_normalized or target_column)

    source_tokens = set(_split_identifier_tokens(source_column))
    target_tokens = set(_split_identifier_tokens(target_column))
    token_union = source_tokens | target_tokens
    token_overlap = (len(source_tokens & target_tokens) / len(token_union)) if token_union else 0.0

    score = max(raw_similarity, normalized_similarity)

    if source_normalized and target_normalized and source_normalized == target_normalized:
        score += 0.55
    elif source_tokens and target_tokens and source_tokens == target_tokens:
        score += 0.4

    if source_tokens and target_tokens and (source_tokens & target_tokens):
        score += 0.3 * token_overlap

    if source_normalized and target_normalized and (
        source_normalized in target_normalized or target_normalized in source_normalized
    ):
        score += 0.12

    source_family = _column_type_family(source_type)
    target_family = _column_type_family(target_type)
    if source_family and target_family:
        if source_family == target_family:
            score += 0.15
        elif {source_family, target_family} <= {"int", "numeric"}:
            score += 0.08
        else:
            score -= 0.06

    if source_normalized.endswith("_id") and target_normalized.endswith("_id"):
        score += 0.08
    if source_normalized in {"created_at", "updated_at", "deleted_at"} and source_normalized == target_normalized:
        score += 0.08

    return round(score, 4)


def _build_algorithmic_table_plan(
    source_table: str,
    source_entry: Dict[str, Any],
    target_dict: Dict[str, Dict[str, Any]]
) -> Dict[str, Any]:
    source_columns = source_entry.get("columns") if isinstance(source_entry, dict) else source_entry
    source_columns = source_columns if isinstance(source_columns, dict) else {}

    ranked_candidates = []
    for target_table, target_entry in target_dict.items():
        ranked_candidates.append({
            "table": target_table,
            "score": _calculate_table_match_score(source_table, target_table)
        })

    ranked_candidates.sort(key=lambda item: item["score"], reverse=True)
    best_candidate = ranked_candidates[0] if ranked_candidates else None
    second_candidate = ranked_candidates[1] if len(ranked_candidates) > 1 else None

    selected_target = None
    if best_candidate and best_candidate["score"] >= 0.52:
        selected_target = best_candidate["table"]

    column_mapping = {}
    if selected_target:
        target_entry = target_dict.get(selected_target, {})
        target_columns = target_entry.get("columns") if isinstance(target_entry, dict) else target_entry
        target_columns = target_columns if isinstance(target_columns, dict) else {}

        for source_column, source_type in source_columns.items():
            best_column = None
            best_score = 0.0

            for target_column, target_type in target_columns.items():
                column_score = _calculate_column_match_score(
                    source_column,
                    target_column,
                    source_type,
                    target_type
                )
                if column_score > best_score:
                    best_score = column_score
                    best_column = target_column

            if best_column is not None and best_score >= 0.6:
                column_mapping[source_column] = best_column

    source_column_count = len(source_columns)
    mapped_column_count = len(column_mapping)
    coverage = (mapped_column_count / source_column_count) if source_column_count else 0.0
    source_normalized = _normalize_identifier(source_table, drop_common_table_tokens=True)
    target_normalized = _normalize_identifier(selected_target, drop_common_table_tokens=True) if selected_target else ""
    exact_name_match = bool(selected_target and source_normalized and source_normalized == target_normalized)

    return {
        "source_table": source_table,
        "target_table": selected_target,
        "column_mapping": column_mapping,
        "table_confidence": best_candidate["score"] if best_candidate else 0.0,
        "candidate_gap": (
            (best_candidate["score"] - second_candidate["score"])
            if best_candidate and second_candidate else (best_candidate["score"] if best_candidate else 0.0)
        ),
        "candidate_tables": ranked_candidates[:8],
        "source_columns": source_column_count,
        "mapped_columns": mapped_column_count,
        "coverage": round(coverage, 4),
        "unmapped_columns": max(source_column_count - mapped_column_count, 0),
        "exact_name_match": exact_name_match
    }


def _table_needs_ai_review(table_plan: Dict[str, Any]) -> bool:
    if not table_plan.get("target_table"):
        return True
    if table_plan.get("exact_name_match") and table_plan.get("coverage", 0) >= 0.85:
        return False
    if table_plan.get("table_confidence", 0) < 0.9:
        return True
    if table_plan.get("candidate_gap", 0) < 0.12:
        return True
    if table_plan.get("coverage", 0) < 0.72 and table_plan.get("source_columns", 0) >= 2:
        return True
    if table_plan.get("unmapped_columns", 0) >= 2:
        return True
    return False


def _validate_ai_mapping_result(
    source_table: str,
    source_entry: Dict[str, Any],
    target_dict: Dict[str, Dict[str, Any]],
    ai_result: Dict[str, Any]
) -> Dict[str, Any]:
    source_columns = source_entry.get("columns") if isinstance(source_entry, dict) else source_entry
    source_columns = source_columns if isinstance(source_columns, dict) else {}

    target_table = ai_result.get("target_table")
    try:
        confidence = float(ai_result.get("confidence") or 0.0)
    except (TypeError, ValueError):
        confidence = 0.0
    notes = str(ai_result.get("notes") or "").strip()
    review_focus = ai_result.get("review_focus") or []

    if not target_table or target_table not in target_dict:
        return {
            "source_table": source_table,
            "target_table": None,
            "column_mapping": {},
            "mapped_columns": 0,
            "coverage": 0.0,
            "confidence": confidence,
            "notes": notes,
            "review_focus": review_focus
        }

    target_entry = target_dict.get(target_table, {})
    target_columns = target_entry.get("columns") if isinstance(target_entry, dict) else target_entry
    target_columns = target_columns if isinstance(target_columns, dict) else {}

    validated_mapping = {}
    for source_column, target_column in (ai_result.get("column_mapping") or {}).items():
        if source_column in source_columns and target_column in target_columns:
            validated_mapping[source_column] = target_column

    mapped_column_count = len(validated_mapping)
    coverage = (mapped_column_count / len(source_columns)) if source_columns else 0.0

    return {
        "source_table": source_table,
        "target_table": target_table,
        "column_mapping": validated_mapping,
        "mapped_columns": mapped_column_count,
        "coverage": round(coverage, 4),
        "confidence": confidence,
        "notes": notes,
        "review_focus": review_focus
    }


def _should_apply_ai_mapping(
    source_table: str,
    algorithm_plan: Dict[str, Any],
    ai_plan: Dict[str, Any]
) -> Tuple[bool, str]:
    if not ai_plan.get("target_table"):
        return False, "Groq did not identify a reliable target table"

    algorithm_target = algorithm_plan.get("target_table")
    ai_target = ai_plan.get("target_table")
    algorithm_mapped = algorithm_plan.get("mapped_columns", 0)
    ai_mapped = ai_plan.get("mapped_columns", 0)

    if (
        algorithm_plan.get("exact_name_match")
        and algorithm_plan.get("coverage", 0) >= 0.85
        and algorithm_target
        and ai_target != algorithm_target
    ):
        return False, "Kept strong exact-match algorithm table mapping"

    if not algorithm_target:
        if ai_plan.get("confidence", 0) >= 0.55:
            return True, "Groq supplied a missing table match"
        return False, "Groq confidence was too low to apply"

    if ai_target == algorithm_target:
        if ai_mapped > algorithm_mapped:
            return True, "Groq improved column coverage for the same target table"
        return False, "Algorithm mapping was kept for this table"

    source_normalized = _normalize_identifier(source_table, drop_common_table_tokens=True)
    ai_normalized = _normalize_identifier(ai_target, drop_common_table_tokens=True)

    if ai_plan.get("confidence", 0) >= 0.78 and (
        ai_mapped >= algorithm_mapped + 1
        or ai_plan.get("coverage", 0) >= algorithm_plan.get("coverage", 0) + 0.2
        or (source_normalized and ai_normalized and source_normalized == ai_normalized)
    ):
        return True, "Groq found a stronger semantic table match"

    return False, "Algorithm mapping was kept for stability"


def _build_flat_mapping(
    legacy_dict: Dict[str, Dict[str, Any]],
    table_plans: Dict[str, Dict[str, Any]]
) -> Dict[str, Optional[str]]:
    mapping = {}
    for source_table, source_entry in legacy_dict.items():
        plan = table_plans.get(source_table, {})
        target_table = plan.get("target_table")
        source_columns = source_entry.get("columns") if isinstance(source_entry, dict) else source_entry
        source_columns = source_columns if isinstance(source_columns, dict) else {}
        for source_column in source_columns.keys():
            target_column = (plan.get("column_mapping") or {}).get(source_column)
            mapping[f"{source_table}.{source_column}"] = (
                f"{target_table}.{target_column}" if target_table and target_column else None
            )
    return mapping


def _build_mapping_plans(
    legacy_dict: Dict[str, Dict[str, Any]],
    target_dict: Dict[str, Dict[str, Any]],
    mode: str = "algorithm"
) -> Tuple[Dict[str, Dict[str, Any]], Dict[str, Dict[str, Any]], Dict[str, Any]]:
    algorithm_plans = {
        source_table: _build_algorithmic_table_plan(source_table, source_entry, target_dict)
        for source_table, source_entry in legacy_dict.items()
    }
    final_plans = {
        source_table: dict(plan)
        for source_table, plan in algorithm_plans.items()
    }

    mapping_insights = {}
    mapping_summary = {
        "requested_mode": mode,
        "used_mode": "algorithm",
        "provider": "algorithm",
        "ai_available": False,
        "ai_candidate_tables": 0,
        "ai_reviewed_tables": 0,
        "ai_applied_tables": 0,
        "warning": ""
    }

    normalized_mode = str(mode or "algorithm").strip().lower()
    if normalized_mode not in {"hybrid-groq", "groq", "ai"}:
        for source_table, plan in final_plans.items():
            mapping_insights[source_table] = {
                "source_table": source_table,
                "mode": "algorithm",
                "provider": "algorithm",
                "status": "algorithm_only",
                "final_target_table": plan.get("target_table"),
                "algorithm_target_table": plan.get("target_table"),
                "algorithm_confidence": round(plan.get("table_confidence", 0.0), 4),
                "algorithm_coverage": round(plan.get("coverage", 0.0), 4),
                "notes": (
                    "Exact/strong deterministic match."
                    if plan.get("exact_name_match")
                    else "Mapped using deterministic name and type similarity."
                ),
                "manual_review_recommended": bool(
                    plan.get("coverage", 0) < 0.75 or not plan.get("target_table")
                )
            }
        return final_plans, mapping_insights, mapping_summary

    creds = _load_server_credentials()
    groq_api_key = os.environ.get("GROQ_API_KEY") or creds.get("groq_api_key")
    groq_model = os.environ.get("GROQ_MODEL") or creds.get("groq_model")
    groq_mapper = GroqSchemaMapper(api_key=groq_api_key, model=groq_model)

    if not groq_mapper.is_configured:
        mapping_summary["warning"] = "Groq API key not configured; fell back to deterministic mapping."
        for source_table, plan in final_plans.items():
            mapping_insights[source_table] = {
                "source_table": source_table,
                "mode": "hybrid-groq",
                "provider": "algorithm",
                "status": "fallback_algorithm",
                "final_target_table": plan.get("target_table"),
                "algorithm_target_table": plan.get("target_table"),
                "algorithm_confidence": round(plan.get("table_confidence", 0.0), 4),
                "algorithm_coverage": round(plan.get("coverage", 0.0), 4),
                "notes": mapping_summary["warning"],
                "manual_review_recommended": bool(
                    plan.get("coverage", 0) < 0.75 or not plan.get("target_table")
                )
            }
        return final_plans, mapping_insights, mapping_summary

    mapping_summary["used_mode"] = "hybrid-groq"
    mapping_summary["provider"] = "groq"
    mapping_summary["ai_available"] = True

    ai_candidates = [
        source_table
        for source_table, plan in algorithm_plans.items()
        if _table_needs_ai_review(plan)
    ]

    ai_candidates.sort(
        key=lambda table_name: (
            algorithm_plans[table_name].get("coverage", 0.0),
            algorithm_plans[table_name].get("table_confidence", 0.0),
            algorithm_plans[table_name].get("candidate_gap", 0.0)
        )
    )

    max_ai_tables = 20
    reviewed_tables = ai_candidates[:max_ai_tables]
    mapping_summary["ai_candidate_tables"] = len(ai_candidates)
    mapping_summary["ai_reviewed_tables"] = len(reviewed_tables)

    for source_table in reviewed_tables:
        algorithm_plan = algorithm_plans[source_table]
        source_entry = legacy_dict[source_table]
        candidate_tables = {
            item["table"]: target_dict[item["table"]]
            for item in algorithm_plan.get("candidate_tables", [])[:6]
            if item.get("table") in target_dict
        }
        if not candidate_tables:
            candidate_tables = target_dict

        try:
            ai_raw_result = groq_mapper.suggest_table_mapping(
                source_table=source_table,
                source_entry=source_entry,
                target_candidates=candidate_tables,
                algorithm_hint={
                    "algorithm_target_table": algorithm_plan.get("target_table"),
                    "algorithm_confidence": algorithm_plan.get("table_confidence"),
                    "mapped_columns": algorithm_plan.get("mapped_columns"),
                    "coverage": algorithm_plan.get("coverage")
                }
            )
            ai_plan = _validate_ai_mapping_result(source_table, source_entry, target_dict, ai_raw_result)
            apply_ai, apply_reason = _should_apply_ai_mapping(source_table, algorithm_plan, ai_plan)

            if apply_ai:
                final_plans[source_table] = {
                    **algorithm_plan,
                    "target_table": ai_plan.get("target_table"),
                    "column_mapping": ai_plan.get("column_mapping") or {},
                    "mapped_columns": ai_plan.get("mapped_columns", 0),
                    "coverage": ai_plan.get("coverage", 0.0),
                    "ai_confidence": ai_plan.get("confidence", 0.0)
                }
                mapping_summary["ai_applied_tables"] += 1

            final_plan = final_plans[source_table]
            mapping_insights[source_table] = {
                "source_table": source_table,
                "mode": "hybrid-groq",
                "provider": "groq",
                "status": "ai_applied" if apply_ai else "ai_reviewed",
                "final_target_table": final_plan.get("target_table"),
                "algorithm_target_table": algorithm_plan.get("target_table"),
                "algorithm_confidence": round(algorithm_plan.get("table_confidence", 0.0), 4),
                "algorithm_coverage": round(algorithm_plan.get("coverage", 0.0), 4),
                "ai_target_table": ai_plan.get("target_table"),
                "ai_confidence": round(ai_plan.get("confidence", 0.0), 4),
                "ai_coverage": round(ai_plan.get("coverage", 0.0), 4),
                "notes": ai_plan.get("notes") or apply_reason,
                "review_focus": ai_plan.get("review_focus") or [],
                "decision_reason": apply_reason,
                "manual_review_recommended": bool(
                    final_plan.get("coverage", 0) < 0.75 or not final_plan.get("target_table")
                )
            }
        except GroqSchemaMapperError as exc:
            mapping_insights[source_table] = {
                "source_table": source_table,
                "mode": "hybrid-groq",
                "provider": "algorithm",
                "status": "ai_error",
                "final_target_table": algorithm_plan.get("target_table"),
                "algorithm_target_table": algorithm_plan.get("target_table"),
                "algorithm_confidence": round(algorithm_plan.get("table_confidence", 0.0), 4),
                "algorithm_coverage": round(algorithm_plan.get("coverage", 0.0), 4),
                "notes": str(exc),
                "manual_review_recommended": True
            }

    for source_table, final_plan in final_plans.items():
        if source_table in mapping_insights:
            continue
        mapping_insights[source_table] = {
            "source_table": source_table,
            "mode": "hybrid-groq",
            "provider": "algorithm",
            "status": "algorithm_kept",
            "final_target_table": final_plan.get("target_table"),
            "algorithm_target_table": final_plan.get("target_table"),
            "algorithm_confidence": round(final_plan.get("table_confidence", 0.0), 4),
            "algorithm_coverage": round(final_plan.get("coverage", 0.0), 4),
            "notes": "Deterministic mapping was strong enough; Groq review was not needed.",
            "manual_review_recommended": bool(
                final_plan.get("coverage", 0) < 0.75 or not final_plan.get("target_table")
            )
        }

    if len(ai_candidates) > max_ai_tables:
        mapping_summary["warning"] = (
            f"Groq reviewed the {max_ai_tables} most ambiguous tables out of {len(ai_candidates)} candidates."
        )

    return final_plans, mapping_insights, mapping_summary

@app.post("/api/map-schema")
async def map_schema(request: dict):
    try:
        # Be very forgiving about the incoming payload to avoid 422s from
        # strict validation when schemas are large or types get coerced.
        legacy_text = str((request or {}).get("legacy_schema") or "")
        target_text = str((request or {}).get("target_schema") or "")
        target_db = str((request or {}).get("target_db") or "")  # NEW: Get target DB name
        mode = str((request or {}).get("mode") or "algorithm")
        focus_tables_raw = (request or {}).get("focus_tables") or []
        focus_tables = {
            str(table_name).strip()
            for table_name in focus_tables_raw
            if str(table_name).strip()
        }

        legacy_dict = parse_ddl_to_dict(legacy_text)
        target_dict = parse_ddl_to_dict(target_text)

        legacy_subset = (
            {table_name: legacy_dict[table_name] for table_name in focus_tables if table_name in legacy_dict}
            if focus_tables else legacy_dict
        )

        table_plans, mapping_insights, mapping_summary = _build_mapping_plans(
            legacy_subset,
            target_dict,
            mode=mode
        )
        mapping = _build_flat_mapping(legacy_subset, table_plans)
        
        # NEW: Get FK dependency order from cache if target_db provided
        fk_dependency_order = None
        if target_db:
            cache_key = f"schema_{target_db}"
            if cache_key in CACHE:
                entry = CACHE[cache_key]
                if time.time() - entry["timestamp"] < CACHE_EXPIRY:
                    cached_data = entry["data"]
                    if isinstance(cached_data, dict):
                        fk_dependency_order = {
                            "fk_tree": cached_data.get("fk_tree", []),
                            "tables_ordered": cached_data.get("tables_ordered", [])
                        }
                        print(f"[INFO] Included FK dependency order for {target_db}")
                    
        return {
            "mapping": json.dumps(mapping),
            "target_structure": target_dict,
            "legacy_structure": legacy_dict,
            "fk_dependency_order": fk_dependency_order,  # NEW: Include dependency data
            "mapping_insights": mapping_insights,
            "mapping_summary": mapping_summary
        }
        
    except Exception as e:
        print(f"Error in map_schema: {e}")
        raise HTTPException(status_code=500, detail=str(e))

class SaveMappingRequest(BaseModel):
    mapping_name: str
    version_name: str
    mapping_data: list
    source_info: Optional[Dict[str, Any]] = None
    target_db: Optional[str] = None

@app.post("/api/save-mapping")
async def save_mapping(request: SaveMappingRequest):
    """
    Saves a structured mapping JSON to Supabase (if configured) or local storage.
    Includes connection context: source database and target database.
    """
    try:
        mapping_entry = {
            "name": request.mapping_name,
            "version": request.version_name,
            "mapping_data": request.mapping_data,
            "source_info": request.source_info,
            "target_db": request.target_db,
            "updated_at": time.strftime('%Y-%m-%d %H:%M:%S')
        }

        # 1. Try Supabase
        if supabase:
            try:
                # Upsert by name and version
                res = supabase.table("mappings").upsert(mapping_entry, on_conflict="name,version").execute()
                return {"status": "success", "message": f"Mapping '{request.mapping_name}' (v{request.version_name}) saved to Supabase", "source": "supabase"}
            except Exception as e:
                print(f"[ERROR] Supabase save failed: {e}")
                # Fallback to local if Supabase fails

        # 2. Local Fallback
        mappings_dir = os.path.join(os.path.dirname(os.path.abspath(__file__)), "mappings")
        if not os.path.exists(mappings_dir):
            os.makedirs(mappings_dir)
            
        filename = f"{request.mapping_name}_{request.version_name}.json"
        filename = re.sub(r'[^\w\-_\.]', '_', filename)
        file_path = os.path.join(mappings_dir, filename)
        
        with open(file_path, "w") as f:
            json.dump(mapping_entry, f, indent=2)
            
        return {"status": "success", "message": f"Mapping saved locally as {filename}", "file_path": file_path, "source": "local"}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.get("/api/list-mappings")
async def list_mappings():
    """
    Lists all saved mapping versions from Supabase and local storage.
    """
    all_mappings = []
    
    # 1. Get from Supabase
    if supabase:
        try:
            res = supabase.table("mappings").select("name, version, target_db, updated_at").execute()
            for row in res.data:
                all_mappings.append({
                    "name": row["name"],
                    "version": row["version"],
                    "target_db": row["target_db"],
                    "updated_at": row["updated_at"],
                    "source": "supabase",
                    "id": f"{row['name']}|{row['version']}"
                })
        except Exception as e:
            print(f"[ERROR] Supabase list failed: {e}")

    # 2. Get from Local
    mappings_dir = os.path.join(os.path.dirname(os.path.abspath(__file__)), "mappings")
    if os.path.exists(mappings_dir):
        for f in os.listdir(mappings_dir):
            if f.endswith(".json"):
                try:
                    with open(os.path.join(mappings_dir, f), "r") as file:
                        data = json.load(file)
                        all_mappings.append({
                            "name": data.get("name", f),
                            "version": data.get("version", "1.0.0"),
                            "target_db": data.get("target_db"),
                            "updated_at": data.get("updated_at"),
                            "source": "local",
                            "id": f.replace(".json", "")
                        })
                except:
                    pass

    return {"mappings": all_mappings}

@app.get("/api/load-mapping/{mapping_id}")
async def load_mapping(mapping_id: str):
    """
    Loads a specific mapping version. mapping_id can be "name|version" for Supabase 
    or filename for local.
    """
    try:
        # 1. Try Supabase
        if "|" in mapping_id and supabase:
            try:
                name, version = mapping_id.split("|")
                res = supabase.table("mappings").select("*").eq("name", name).eq("version", version).execute()
                if res.data:
                    return {"status": "success", "mapping": res.data[0]}
            except Exception as e:
                print(f"[ERROR] Supabase load failed: {e}")

        # 2. Local Fallback
        mappings_dir = os.path.join(os.path.dirname(os.path.abspath(__file__)), "mappings")
        file_path = os.path.join(mappings_dir, f"{mapping_id}.json")
        
        if not os.path.exists(file_path):
            # Try searching by name match if ID is name|version
            if "|" in mapping_id:
                name, version = mapping_id.split("|")
                file_path = os.path.join(mappings_dir, f"{name}_{version}.json")

        if not os.path.exists(file_path):
            raise HTTPException(status_code=404, detail="Mapping version not found")
            
        with open(file_path, "r") as f:
            data = json.load(f)
            
        return {"status": "success", "mapping": data}
    except Exception as e:
        if isinstance(e, HTTPException): raise e
        raise HTTPException(status_code=500, detail=str(e))

@app.get("/api/check-dependencies/{db_name}/{table_name}")
async def check_dependencies(db_name: str, table_name: str):
    """
    Check if all dependencies for a table have been migrated.
    Returns list of dependencies and whether the table can be migrated.
    """
    try:
        # Get FK tree from cache
        cache_key = f"schema_{db_name}"
        if cache_key not in CACHE:
            raise HTTPException(status_code=404, detail="Schema not cached. Please select the database first.")
        
        entry = CACHE[cache_key]
        if time.time() - entry["timestamp"] >= CACHE_EXPIRY:
            raise HTTPException(status_code=404, detail="Schema cache expired. Please refresh.")
        
        cached_data = entry["data"]
        fk_tree = cached_data.get("fk_tree", [])
        
        # Find dependencies for this table
        dependencies = []
        dependency_level = 0
        full_path = ""
        
        for row in fk_tree:
            if row["table"] == table_name:
                if row.get("depends_on"):
                    dependencies.append(row["depends_on"])
                dependency_level = row.get("level", 0)
                full_path = row.get("full_path", "")
                break
        
        # For now, we can't check actual migration status without querying the DB
        # This would require checking if tables have data
        # Return dependency info for frontend validation
        
        return {
            "table": table_name,
            "dependencies": dependencies,
            "dependency_level": dependency_level,
            "full_path": full_path,
            "can_migrate": True  # Frontend will validate based on tableStatus
        }
        
    except HTTPException:
        raise
    except Exception as e:
        print(f"Error checking dependencies: {e}")
        raise HTTPException(status_code=500, detail=str(e))

class MigrationRequest(BaseModel):
    # Optional: if omitted, we'll fall back to the cached legacy content
    legacy_content: str | None = None
    mapping: str # JSON string
    target_db: str
    table_name: str = None # Optional: Migrate only this table
    target_column_defaults: Dict[str, str] | None = None

@app.post("/api/migrate")
async def migrate_data(request: MigrationRequest):
    try:
        if request.table_name:
            print(f"[INFO] Starting Migration for table: {request.table_name}...")
        else:
            print("[INFO] Starting Full Migration...")
            
        # Prefer explicit legacy_content from request, otherwise use cached
        legacy_content = request.legacy_content or ""
        if not legacy_content and "legacy_ddl_raw" in CACHE:
            entry = CACHE["legacy_ddl_raw"]
            if time.time() - entry["timestamp"] < CACHE_EXPIRY:
                legacy_content = entry["data"]

        # NEW: Check if we need to fetch live data from source DB
        if "source_db_info" in CACHE:
            source_info_entry = CACHE["source_db_info"]
            if time.time() - source_info_entry["timestamp"] < CACHE_EXPIRY:
                source_info = source_info_entry["data"]
                print(f"[INFO] Fetching live data from source DB: {source_info['database']}")
                
                extractor = MySQLExtractor(
                    host=source_info['host'],
                    port=source_info['port'],
                    user=source_info['user'],
                    password=source_info['password'],
                    database=source_info['database']
                )
                
                if extractor.connect():
                    try:
                        # If a specific table is requested, just get that (for migrate_data)
                        if request.table_name:
                            print(f"[INFO] Fetching data for table: {request.table_name}")
                            data_inserts = extractor.get_table_data_as_inserts(request.table_name)
                            # We combine the cached DDL with the fresh data inserts
                            legacy_content = legacy_content + "\n\n" + data_inserts
                        else:
                            # For full migration, we might need all data
                            print("[INFO] Fetching all data from source DB")
                            legacy_content = extractor.extract_all()
                    except Exception as e:
                        print(f"[ERROR] Live data extraction failed: {e}")
                    finally:
                        extractor.disconnect()

        print(f"[DEBUG] Received Legacy Content Length: {len(legacy_content)}")
        print(f"[DEBUG] Legacy Content Preview: {legacy_content[:200]}")
        
        mapping = json.loads(request.mapping)
        target_column_defaults = request.target_column_defaults or {}

        # 1. Parse Legacy Structure (needed for column order)
        legacy_structure = parse_ddl_to_dict(legacy_content)

        # 1.5 Get target structure if available (for validation)
        target_structure = None
        try:
            # Try to get target structure from cache or database
            cache_key = f"schema_{request.target_db}"
            if cache_key in CACHE:
                entry = CACHE[cache_key]
                if time.time() - entry["timestamp"] < CACHE_EXPIRY:
                    # The cache contains the DDL string, we need to parse it
                    # The cache contains {"ddl": ..., "tables_ordered": ...}
                    cached_data = entry["data"]
                    if isinstance(cached_data, dict) and "ddl" in cached_data:
                         target_ddl = cached_data["ddl"]
                         target_structure = parse_ddl_to_dict(target_ddl)
                         print(f"[DEBUG] Parsed target structure from cache: {list(target_structure.keys())}")
                    elif isinstance(cached_data, str):
                         # Fallback if cache structure is different
                         target_structure = parse_ddl_to_dict(cached_data)
        except Exception as e:
            print(f"[WARN] Could not load target structure for validation: {e}")

        # 2. Generate Migration SQL
        print("[INFO] Generating SQL...")
        print(f"[DEBUG] target_structure keys: {list(target_structure.keys()) if target_structure else 'None'}")
        
        migration_sql = generate_migration_sql(
            legacy_content,
            mapping,
            legacy_structure,
            filter_table=request.table_name,
            target_structure=target_structure,
            target_column_defaults=target_column_defaults
        )
        
        if not migration_sql.strip():
            return {"status": "success", "message": "No data to migrate (SQL empty).", "logs": "No INSERTs found or mapped for this table."}
            
        # 3. Save to Temp File
        with tempfile.NamedTemporaryFile(mode='w', delete=False, suffix='.sql', encoding='utf-8', newline='\n') as tmp:
            tmp.write(migration_sql)
            tmp_path = tmp.name
            
        print(f"[INFO] SQL generated at {tmp_path} ({len(migration_sql)} bytes)")
        print(f"[DEBUG] SQL Content:\n{migration_sql}\n[DEBUG] End SQL Content")
        
        # 4. Upload and Execute on VPS
        creds = load_credentials("credentials.json")
        client = paramiko.SSHClient()
        client.set_missing_host_key_policy(paramiko.AutoAddPolicy())
        
        connect_kwargs = {
            "hostname": creds['hostname'],
            "username": creds['username'],
            "port": creds.get('port', 22),
        }
        if creds.get('password'): connect_kwargs["password"] = creds['password']
        if creds.get('key_filename'): connect_kwargs["key_filename"] = creds['key_filename']
        
        client.connect(**connect_kwargs)
        
        sftp = client.open_sftp()
        remote_path = f"/tmp/migration_{int(time.time())}.sql" # Unique path to avoid collisions
        sftp.put(tmp_path, remote_path)
        sftp.close()

        # Execute psql with PostgreSQL credentials
        print(f"[INFO] Executing migration on {request.target_db}...")

        # Use PGPASSWORD environment variable for authentication
        postgres_user = creds.get('postgres_user', 'postgres')
        postgres_password = creds.get('postgres_password', '')

        # Execute psql directly with credentials
        output_file = f"/tmp/migration_output_{int(time.time())}.log"

        if postgres_password:
            # Use PGPASSWORD for authentication
            psql_cmd = f"PGPASSWORD='{postgres_password}' psql -U {postgres_user} -h localhost -v ON_ERROR_STOP=1 -d {request.target_db} -f {remote_path} > {output_file} 2>&1; echo $? >> {output_file}"
        else:
            # Fall back to sudo -u postgres (peer authentication)
            psql_cmd = f"echo {creds['sudo_password']} | sudo -S -u postgres psql -v ON_ERROR_STOP=1 -d {request.target_db} -f {remote_path} > {output_file} 2>&1; echo $? >> {output_file}"

        print(f"[DEBUG] Executing command: {psql_cmd[:80]}...")
        stdin, stdout, stderr = client.exec_command(psql_cmd, get_pty=True)
        stdout.read()  # Wait for completion

        # Read the output file
        read_cmd = f"cat {output_file}"
        stdin, stdout, stderr = client.exec_command(read_cmd)
        full_output = stdout.read().decode()

        print(f"[DEBUG] Output file content length: {len(full_output)} bytes")
        print(f"[DEBUG] Output file content:\n{full_output}")

        # Last line should be the exit status
        output_lines = full_output.strip().split('\n')
        try:
            exit_status = int(output_lines[-1])
            out = '\n'.join(output_lines[:-1])
        except:
            exit_status = 0
            out = full_output

        err = ""

        # Cleanup
        client.exec_command(f"rm {output_file}")
        
        # Cleanup remote file
        client.exec_command(f"rm {remote_path}")
        
        client.close()
        os.unlink(tmp_path)
        
        # Combine and aggressively truncate logs so the frontend can't OOM
        combined_logs = f"{out}\n{err}".strip()
        # Keep this very small – we only need a short snippet for debugging,
        # not the full PostgreSQL output.
        MAX_LOG_CHARS = 2000
        if len(combined_logs) > MAX_LOG_CHARS:
            truncated_len = len(combined_logs) - MAX_LOG_CHARS
            combined_logs = combined_logs[:MAX_LOG_CHARS] + f"\n...[truncated {truncated_len} characters]..."

        if exit_status == 0:
            # Check if any rows were actually inserted
            # Parse output for INSERT statements
            insert_count = 0
            conflict_count = 0

            # Debug: Log what we received (already truncated above)
            print(f"[DEBUG] STDOUT+STDERR combined length (truncated): {len(combined_logs)}")

            # Count INSERTs and conflicts from output
            for line in combined_logs.split('\n'):
                if 'INSERT' in line and '0' in line:
                    # PostgreSQL returns "INSERT 0 N" where N is number of rows
                    print(f"[DEBUG] Found INSERT line: {line}")
                    match = re.search(r'INSERT 0 (\d+)', line)
                    if match:
                        count = int(match.group(1))
                        insert_count += count
                        print(f"[DEBUG] Extracted count: {count}, total: {insert_count}")
                elif 'NOTICE' in line and 'conflict' in line.lower():
                    conflict_count += 1
                    print(f"[DEBUG] Found conflict notice: {line}")

            print(f"[DEBUG] Final insert_count: {insert_count}, conflict_count: {conflict_count}")

            success_msg = f"Migration executed successfully! Rows inserted: {insert_count}"
            if conflict_count > 0:
                success_msg += f", Conflicts detected: {conflict_count} (check migration_conflicts table)"
            elif insert_count == 0:
                success_msg += " ⚠️ WARNING: No rows were inserted! This could mean all records already exist (ON CONFLICT DO NOTHING) or the SQL didn't match any data."

            return {
                "status": "success",
                "message": success_msg,
                "logs": combined_logs,
                "rows_inserted": insert_count,
                "conflicts": conflict_count,
                "debug_info": {
                    "stdout_lines": len(out.split('\n')),
                    "stderr_lines": len(err.split('\n')),
                    "has_insert_keyword": "INSERT" in out or "INSERT" in err
                }
            }
        else:
            failure_reason = _extract_migration_failure_reason(combined_logs) or "Unknown SQL/VPS execution error."
            return {
                "status": "error",
                "message": "Migration failed on VPS.",
                "reason": failure_reason,
                "logs": combined_logs
            }

    except Exception as e:
        print(f"[ERROR] Migration failed: {e}")
        failure_reason = _extract_migration_failure_reason(str(e)) or str(e)
        return {"status": "error", "message": str(e), "reason": failure_reason, "logs": str(e)}

def _group_mapping_by_table(mapping: dict):
    """
    Groups a flat column mapping into tables, similar to the frontend logic.
    Returns:
      {
        legacy_table: {
          "target_table": <str or None>,
          "columns": [ { "legacy": col_name, "target": target_col_or_None }, ...]
        },
        ...
      }
    """
    groups = {}
    for key, value in mapping.items():
        # key format: legacyTable.legacyCol
        if '.' not in key:
            continue
        legacy_table, legacy_col = key.split('.', 1)
        if legacy_table not in groups:
            groups[legacy_table] = {"target_table": None, "columns": []}

        target_table = None
        target_col = None
        if value:
            parts = str(value).split('.')
            if len(parts) == 2:
                target_table, target_col = parts

        if target_table and not groups[legacy_table]["target_table"]:
            groups[legacy_table]["target_table"] = target_table

        groups[legacy_table]["columns"].append({
            "legacy": legacy_col,
            "target": target_col
        })

    # Sort columns by legacy name for deterministic order
    for entry in groups.values():
        entry["columns"].sort(key=lambda c: c["legacy"])

    return groups

@app.post("/api/migrate-bulk")
async def migrate_bulk(request: MigrationRequest):
    """
    Performs a full migration of all tables in one backend call.
    This avoids sending huge mapping + legacy payloads repeatedly
    from the browser and keeps the frontend very light.
    """
    try:
        print("[INFO] Starting BULK migration...")
        mapping = json.loads(request.mapping)
        target_column_defaults = request.target_column_defaults or {}

        # Prefer explicit legacy_content from request, otherwise use cached
        legacy_content = request.legacy_content or ""
        if not legacy_content and "legacy_ddl_raw" in CACHE:
            entry = CACHE["legacy_ddl_raw"]
            if time.time() - entry["timestamp"] < CACHE_EXPIRY:
                legacy_content = entry["data"]

        # NEW: Check if we need to fetch live data from source DB
        if "source_db_info" in CACHE:
            source_info_entry = CACHE["source_db_info"]
            if time.time() - source_info_entry["timestamp"] < CACHE_EXPIRY:
                source_info = source_info_entry["data"]
                print(f"[INFO] Fetching live data from source DB for bulk migration: {source_info['database']}")
                
                extractor = MySQLExtractor(
                    host=source_info['host'],
                    port=source_info['port'],
                    user=source_info['user'],
                    password=source_info['password'],
                    database=source_info['database']
                )
                
                if extractor.connect():
                    try:
                        # For bulk, get EVERYTHING once
                        legacy_content = extractor.extract_all()
                    except Exception as e:
                        print(f"[ERROR] Bulk live data extraction failed: {e}")
                    finally:
                        extractor.disconnect()

        # 1. Parse Legacy Structure (needed for column order)
        legacy_structure = parse_ddl_to_dict(legacy_content)

        # 1.5 Get target structure if available (for validation)
        target_structure = None
        try:
            cache_key = f"schema_{request.target_db}"
            if cache_key in CACHE:
                entry = CACHE[cache_key]
                if time.time() - entry["timestamp"] < CACHE_EXPIRY:
                    cached_data = entry["data"]
                    if isinstance(cached_data, dict) and "ddl" in cached_data:
                        target_ddl = cached_data["ddl"]
                        target_structure = parse_ddl_to_dict(target_ddl)
                        print(f"[DEBUG] Parsed target structure from cache (bulk): {list(target_structure.keys())}")
                    elif isinstance(cached_data, str):
                        target_structure = parse_ddl_to_dict(cached_data)
        except Exception as e:
            print(f"[WARN] Could not load target structure for validation (bulk): {e}")

        grouped = _group_mapping_by_table(mapping)

        table_results = {}
        total_inserted = 0
        total_conflicts = 0

        for legacy_table, data in grouped.items():
            target_table = data["target_table"]
            if not target_table or target_table == "SKIP":
                table_results[legacy_table] = {
                    "status": "skipped",
                    "message": "Table skipped by mapping configuration."
                }
                continue

            print(f"[INFO] [BULK] Migrating table: {legacy_table} -> {target_table}")

            # Generate SQL for this single table
            migration_sql = generate_migration_sql(
                legacy_content,
                mapping,
                legacy_structure,
                filter_table=legacy_table,
                target_structure=target_structure,
                target_column_defaults=target_column_defaults
            )

            if not migration_sql.strip():
                table_results[legacy_table] = {
                    "status": "success",
                    "rows_inserted": 0,
                    "conflicts": 0,
                    "message": "No data to migrate (SQL empty)."
                }
                continue

            # 3. Save to Temp File
            with tempfile.NamedTemporaryFile(mode='w', delete=False, suffix='.sql', encoding='utf-8', newline='\n') as tmp:
                tmp.write(migration_sql)
                tmp_path = tmp.name

            creds = load_credentials("credentials.json")
            client = paramiko.SSHClient()
            client.set_missing_host_key_policy(paramiko.AutoAddPolicy())

            try:
                connect_kwargs = {
                    "hostname": creds['hostname'],
                    "username": creds['username'],
                    "port": creds.get('port', 22),
                }
                if creds.get('password'):
                    connect_kwargs["password"] = creds['password']
                if creds.get('key_filename'):
                    connect_kwargs["key_filename"] = creds['key_filename']

                client.connect(**connect_kwargs)

                sftp = client.open_sftp()
                remote_path = f"/tmp/migration_{legacy_table}_{int(time.time())}.sql"
                sftp.put(tmp_path, remote_path)
                sftp.close()

                postgres_user = creds.get('postgres_user', 'postgres')
                postgres_password = creds.get('postgres_password', '')
                output_file = f"/tmp/migration_output_{legacy_table}_{int(time.time())}.log"

                if postgres_password:
                    psql_cmd = f"PGPASSWORD='{postgres_password}' psql -U {postgres_user} -h localhost -v ON_ERROR_STOP=1 -d {request.target_db} -f {remote_path} > {output_file} 2>&1; echo $? >> {output_file}"
                else:
                    psql_cmd = f"echo {creds['sudo_password']} | sudo -S -u postgres psql -v ON_ERROR_STOP=1 -d {request.target_db} -f {remote_path} > {output_file} 2>&1; echo $? >> {output_file}"

                stdin, stdout, stderr = client.exec_command(psql_cmd, get_pty=True)
                stdout.read()

                read_cmd = f"cat {output_file}"
                stdin, stdout, stderr = client.exec_command(read_cmd)
                full_output = stdout.read().decode()

                output_lines = full_output.strip().split('\n')
                try:
                    exit_status = int(output_lines[-1])
                    out = '\n'.join(output_lines[:-1])
                except:
                    exit_status = 0
                    out = full_output

                combined_logs = out.strip()
                MAX_LOG_CHARS = 1000
                if len(combined_logs) > MAX_LOG_CHARS:
                    combined_logs = combined_logs[:MAX_LOG_CHARS] + "...[truncated]"

                client.exec_command(f"rm {output_file}")
                client.exec_command(f"rm {remote_path}")

                insert_count = 0
                conflict_count = 0

                if exit_status == 0:
                    for line in combined_logs.split('\n'):
                        if 'INSERT' in line and '0' in line:
                            match = re.search(r'INSERT 0 (\d+)', line)
                            if match:
                                count = int(match.group(1))
                                insert_count += count
                        elif 'NOTICE' in line and 'conflict' in line.lower():
                            conflict_count += 1

                    total_inserted += insert_count
                    total_conflicts += conflict_count

                    table_results[legacy_table] = {
                        "status": "success",
                        "rows_inserted": insert_count,
                        "conflicts": conflict_count,
                        "message": f"Rows inserted: {insert_count}, conflicts: {conflict_count}"
                    }
                else:
                    failure_reason = _extract_migration_failure_reason(combined_logs) or "Unknown SQL/VPS execution error."
                    table_results[legacy_table] = {
                        "status": "error",
                        "rows_inserted": 0,
                        "conflicts": 0,
                        "message": "Migration failed for this table.",
                        "reason": failure_reason,
                        "logs": combined_logs
                    }

            except Exception as e:
                table_results[legacy_table] = {
                    "status": "error",
                    "rows_inserted": 0,
                    "conflicts": 0,
                    "message": f"Migration exception: {e}",
                    "reason": _extract_migration_failure_reason(str(e)) or str(e)
                }
            finally:
                client.close()
                os.unlink(tmp_path)

        summary = f"Bulk migration completed. Total rows inserted: {total_inserted}, total conflicts: {total_conflicts}."

        return {
            "status": "success",
            "message": summary,
            "total_rows_inserted": total_inserted,
            "total_conflicts": total_conflicts,
            "table_results": table_results
        }

    except Exception as e:
        print(f"[ERROR] Bulk migration failed: {e}")
        return {"status": "error", "message": str(e)}

@app.post("/api/verify-data")
async def verify_data(request: MigrationRequest):
    """
    Verifies if data exists in the target database after migration.
    Useful for debugging "migration succeeded but no data" issues.
    """
    try:
        creds = load_credentials("credentials.json")
        client = paramiko.SSHClient()
        client.set_missing_host_key_policy(paramiko.AutoAddPolicy())

        connect_kwargs = {
            "hostname": creds['hostname'],
            "username": creds['username'],
            "port": creds.get('port', 22),
        }
        if creds.get('password'): connect_kwargs["password"] = creds['password']
        if creds.get('key_filename'): connect_kwargs["key_filename"] = creds['key_filename']

        client.connect(**connect_kwargs)

        # Parse table name from mapping
        mapping = json.loads(request.mapping)
        target_table = None
        for value in mapping.values():
            if value and '.' in value:
                target_table = value.split('.')[0]
                break

        if not target_table:
            return {"status": "error", "message": "Could not determine target table from mapping"}

        # Query to check data
        check_queries = [
            f"SELECT COUNT(*) FROM {target_table};",
            f"SELECT * FROM {target_table} LIMIT 5;",
            "SELECT * FROM migration_conflicts LIMIT 10;"
        ]

        results = {}
        for query in check_queries:
            cmd = f"psql -d {request.target_db} -c \"{query}\""
            if creds.get('sudo_password'):
                cmd = f"echo {creds['sudo_password']} | sudo -S -u postgres {cmd}"

            stdin, stdout, stderr = client.exec_command(cmd)
            out = stdout.read().decode()
            err = stderr.read().decode()

            results[query] = {"stdout": out, "stderr": err}

        client.close()

        return {
            "status": "success",
            "target_table": target_table,
            "results": results
        }

    except Exception as e:
        return {"status": "error", "message": str(e)}

@app.get("/api/migration-conflicts")
async def get_migration_conflicts(db_name: str):
    """
    Fetches migration conflicts from the persistent log table.
    """
    credentials_path = "credentials.json"
    if not os.path.exists(credentials_path):
        script_dir = os.path.dirname(os.path.abspath(__file__))
        credentials_path = os.path.join(script_dir, "credentials.json")

    creds = load_credentials(credentials_path)
    if not creds:
        raise HTTPException(status_code=500, detail="Could not load credentials")

    hostname = creds.get('hostname')
    username = creds.get('username')
    password = creds.get('password')
    port = creds.get('port', 22)
    key_filename = creds.get('key_filename')
    sudo_password = creds.get('sudo_password')

    client = paramiko.SSHClient()
    client.set_missing_host_key_policy(paramiko.AutoAddPolicy())

    try:
        connect_kwargs = {
            "hostname": hostname,
            "username": username,
            "port": port,
        }
        if password:
            connect_kwargs["password"] = password
        if key_filename:
             connect_kwargs["key_filename"] = key_filename
        
        connect_kwargs["timeout"] = 20
        
        client.connect(**connect_kwargs)
        
        # Query the conflict log table
        query = f"SELECT table_name, conflict_type, conflict_key, attempted_value, constraint_name, created_at FROM _migration_conflicts_log ORDER BY created_at DESC LIMIT 100;"
        
        # Use psql to execute
        cmd = f"PGPASSWORD='{sudo_password}' psql -U postgres -d {db_name} -c \"{query}\" --no-align --field-separator '|' --pset footer=off"
        
        stdin, stdout, stderr = client.exec_command(cmd)
        output = stdout.read().decode().strip()
        error = stderr.read().decode().strip()
        
        if error and "does not exist" in error:
            return {"conflicts": []} # Table doesn't exist yet, no conflicts
            
        if error and "ERROR" in error:
             print(f"Error fetching conflicts: {error}")
             return {"conflicts": []}

        conflicts = []
        lines = output.splitlines()
        
        for line in lines:
            if "table_name|conflict_type" in line: continue
            parts = line.split('|')
            if len(parts) >= 5:
                conflicts.append({
                    "table_name": parts[0],
                    "conflict_type": parts[1],
                    "conflict_key": parts[2],
                    "attempted_value": parts[3],
                    "constraint_name": parts[4],
                    "created_at": parts[5] if len(parts) > 5 else ""
                })
                
        return {"conflicts": conflicts}

    except Exception as e:
        print(f"Error fetching conflicts: {e}")
        return {"conflicts": []}
    finally:
        client.close()
