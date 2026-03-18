"""
Gemini AI-powered schema mapper for large database migrations
Uses Google Gemini API (cheaper and larger context window than Claude)
"""
import google.generativeai as genai
import json
import os
from typing import Dict, List, Optional

class GeminiSchemaMapper:
    def __init__(self, api_key: Optional[str] = None):
        """Initialize with Gemini API key"""
        self.api_key = api_key or os.environ.get('GEMINI_API_KEY')
        if not self.api_key:
            raise ValueError("GEMINI_API_KEY not found. Get it from https://aistudio.google.com/app/apikey")

        genai.configure(api_key=self.api_key)
        # Use Gemini 2.5 Pro for large context (1M tokens)
        self.model = genai.GenerativeModel('gemini-2.5-pro')

    def extract_table_info(self, ddl: str) -> Dict:
        """
        Extract table structure information from DDL
        Handles large DDL files (up to 2M tokens with Gemini)
        """
        prompt = f"""Extract table structure from this DDL. Return ONLY valid JSON.

DDL:
```sql
{ddl}
```

Return JSON format:
{{
  "tables": {{
    "table_name": {{
      "columns": [
        {{"name": "col1", "type": "INT", "nullable": false, "primary_key": true}},
        {{"name": "col2", "type": "VARCHAR(100)", "nullable": true}}
      ],
      "foreign_keys": [
        {{"column": "user_id", "references_table": "users", "references_column": "id"}}
      ],
      "constraints": ["PRIMARY KEY (id)", "UNIQUE (email)"]
    }}
  }}
}}

Extract ALL tables. Return only the JSON, no explanation."""

        try:
            response = self.model.generate_content(prompt)
            response_text = response.text

            # Extract JSON from response
            start = response_text.find('{')
            end = response_text.rfind('}') + 1
            if start == -1 or end == 0:
                print(f"[ERROR] No JSON found in response: {response_text[:200]}")
                return {"tables": {}}

            json_str = response_text[start:end]
            return json.loads(json_str)
        except Exception as e:
            print(f"[ERROR] Failed to extract table info: {e}")
            return {"tables": {}}

    def map_schemas(self, source_schema: Dict, target_schema: Dict) -> Dict[str, Dict]:
        """
        Use Gemini AI to intelligently map source tables to target tables
        Returns: {
            "source_table": {
                "target_table": "target_table_name",
                "column_mapping": {"source_col": "target_col"},
                "confidence": 0.95,
                "notes": "mapping explanation"
            }
        }
        """
        source_tables = list(source_schema.get('tables', {}).keys())
        target_tables = list(target_schema.get('tables', {}).keys())

        print(f"[INFO] Mapping {len(source_tables)} source tables to {len(target_tables)} target tables...")

        # Gemini can handle large context, so we can process more at once
        chunk_size = 50  # Process 50 tables at a time
        mappings = {}

        for i in range(0, len(source_tables), chunk_size):
            chunk = source_tables[i:i+chunk_size]
            print(f"[INFO] Processing tables {i+1} to {min(i+chunk_size, len(source_tables))}...")

            chunk_mapping = self._map_table_chunk(
                chunk,
                source_schema['tables'],
                target_tables,
                target_schema['tables']
            )
            mappings.update(chunk_mapping)

        return mappings

    def _map_table_chunk(self, source_tables: List[str], source_info: Dict,
                        target_tables: List[str], target_info: Dict) -> Dict:
        """Map a chunk of source tables to target tables"""

        # Build schema info
        source_desc = {}
        for tbl in source_tables:
            if tbl in source_info:
                cols = [c['name'] for c in source_info[tbl].get('columns', [])]
                fks = source_info[tbl].get('foreign_keys', [])
                source_desc[tbl] = {"columns": cols, "foreign_keys": fks}

        target_desc = {}
        for tbl in target_tables:
            if tbl in target_info:
                cols = [c['name'] for c in target_info[tbl].get('columns', [])]
                fks = target_info[tbl].get('foreign_keys', [])
                target_desc[tbl] = {"columns": cols, "foreign_keys": fks}

        prompt = f"""You are a database migration expert. Map these source tables to target tables.

SOURCE TABLES:
{json.dumps(source_desc, indent=2)}

TARGET TABLES:
{json.dumps(target_desc, indent=2)}

RULES:
1. Match tables by semantic meaning (e.g., tbl_mod_job -> tbl_amc_job, tbl_users -> users)
2. Consider foreign key relationships - if source FK references a table, target should too
3. If no good match exists, set target_table to null
4. Map columns by name similarity and data type compatibility
5. Only map columns that exist in BOTH source and target
6. Ignore columns that don't have a clear match

Return ONLY valid JSON (no markdown, no explanation):
{{
  "source_table_name": {{
    "target_table": "target_table_name or null",
    "column_mapping": {{"source_col": "target_col"}},
    "confidence": 0.85,
    "notes": "brief explanation"
  }}
}}"""

        try:
            response = self.model.generate_content(prompt)
            response_text = response.text

            # Remove markdown code blocks if present
            response_text = response_text.replace('```json', '').replace('```', '')

            start = response_text.find('{')
            end = response_text.rfind('}') + 1
            if start == -1 or end == 0:
                print(f"[ERROR] No JSON found in mapping response")
                return {}

            json_str = response_text[start:end]
            return json.loads(json_str)
        except Exception as e:
            print(f"[ERROR] Failed to map table chunk: {e}")
            return {}

    def get_migration_order(self, mappings: Dict, source_schema: Dict) -> List[str]:
        """
        Determine the correct order to migrate tables based on foreign key dependencies
        Returns: List of source table names in migration order
        """
        # Build FK dependency map
        fk_map = {}
        for table, info in source_schema.get('tables', {}).items():
            fks = info.get('foreign_keys', [])
            if fks:
                fk_map[table] = [fk['references_table'] for fk in fks]
            else:
                fk_map[table] = []

        prompt = f"""Given these table mappings and foreign key dependencies, determine the migration order.

FOREIGN KEY DEPENDENCIES:
{json.dumps(fk_map, indent=2)}

RULES:
1. Parent tables (referenced by FKs) must be migrated BEFORE child tables
2. Tables with no dependencies can be migrated first
3. If there's a circular dependency, break it logically
4. Order should prevent FK constraint violations

Return ONLY valid JSON (no markdown):
{{
  "migration_order": ["table1", "table2", "table3"],
  "circular_dependencies": ["tableA <-> tableB"],
  "notes": "brief explanation"
}}"""

        try:
            response = self.model.generate_content(prompt)
            response_text = response.text.replace('```json', '').replace('```', '')

            start = response_text.find('{')
            end = response_text.rfind('}') + 1
            json_str = response_text[start:end]
            result = json.loads(json_str)

            order = result.get('migration_order', [])

            # Filter to only include tables that have valid mappings
            order = [t for t in order if t in mappings and mappings[t].get('target_table')]

            return order
        except Exception as e:
            print(f"[ERROR] Failed to determine migration order: {e}")
            # Fallback: return tables in order they appear
            return [t for t in mappings.keys() if mappings[t].get('target_table')]


# Test script
if __name__ == "__main__":
    import sys
    sys.path.append(os.path.dirname(__file__))
    from connect_vps import load_credentials

    print("="*60)
    print("Gemini Schema Mapper Test")
    print("="*60)

    # Load API key from credentials
    creds = load_credentials("credentials.json")
    api_key = creds.get('gemini_api_key')

    if not api_key or api_key == "your_gemini_api_key_here":
        print("\nERROR: Please add your Gemini API key to credentials.json")
        print("Get it from: https://aistudio.google.com/app/apikey")
        sys.exit(1)

    mapper = GeminiSchemaMapper(api_key=api_key)

    # Test with a simple DDL
    test_ddl = """
    CREATE TABLE users (
        id INT PRIMARY KEY,
        username VARCHAR(50),
        email VARCHAR(100)
    );

    CREATE TABLE orders (
        id INT PRIMARY KEY,
        user_id INT,
        total DECIMAL(10,2),
        FOREIGN KEY (user_id) REFERENCES users(id)
    );
    """

    print("\nExtracting schema from test DDL...")
    schema = mapper.extract_table_info(test_ddl)

    print(f"\nExtracted {len(schema.get('tables', {}))} tables:")
    for table in schema.get('tables', {}).keys():
        print(f"  - {table}")

    print("\n" + "="*60)
    print("Test complete!")
    print("\nTo use with your migration:")
    print("1. Update credentials.json with your Gemini API key")
    print("2. Call /api/ai-map-schema endpoint")
    print("="*60)
