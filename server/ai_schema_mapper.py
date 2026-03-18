"""
AI-powered schema mapper for large database migrations
Uses Claude API to intelligently map tables and columns
"""
import anthropic
import json
import os
from typing import Dict, List, Tuple, Optional

class AISchemaMapper:
    def __init__(self, api_key: Optional[str] = None):
        """Initialize with Anthropic API key"""
        self.api_key = api_key or os.environ.get('ANTHROPIC_API_KEY')
        if not self.api_key:
            raise ValueError("ANTHROPIC_API_KEY not found. Set it in environment or pass to constructor.")
        self.client = anthropic.Anthropic(api_key=self.api_key)

    def extract_table_info(self, ddl: str, max_tables: int = 50) -> Dict:
        """
        Extract table structure information from DDL
        Returns: {table_name: {columns: [...], constraints: [...], foreign_keys: [...]}}
        """
        prompt = f"""Extract table structure from this DDL. Return ONLY valid JSON, no explanation.

DDL:
{ddl[:20000]}  # Limit to first 20k chars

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
}}"""

        message = self.client.messages.create(
            model="claude-3-5-sonnet-20241022",
            max_tokens=4096,
            messages=[{"role": "user", "content": prompt}]
        )

        response_text = message.content[0].text
        # Extract JSON from response
        try:
            # Try to find JSON in response
            start = response_text.find('{')
            end = response_text.rfind('}') + 1
            json_str = response_text[start:end]
            return json.loads(json_str)
        except:
            print(f"[ERROR] Failed to parse AI response: {response_text[:200]}")
            return {"tables": {}}

    def map_schemas(self, source_schema: Dict, target_schema: Dict) -> Dict[str, Dict]:
        """
        Use AI to intelligently map source tables to target tables
        Returns: {
            "source_table": {
                "target_table": "target_table_name",
                "column_mapping": {"source_col": "target_col", ...},
                "confidence": 0.95,
                "notes": "mapping explanation"
            }
        }
        """
        # Process in chunks if too large
        source_tables = list(source_schema.get('tables', {}).keys())
        target_tables = list(target_schema.get('tables', {}).keys())

        mappings = {}

        # Process 10 source tables at a time
        for i in range(0, len(source_tables), 10):
            chunk = source_tables[i:i+10]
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

        # Build concise schema info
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

Rules:
1. Match tables by semantic meaning (e.g., tbl_mod_job -> tbl_amc_job)
2. Consider foreign key relationships
3. If no good match exists, set target_table to null
4. Map columns by name similarity and data type compatibility
5. Only map columns that exist in BOTH schemas

Return ONLY valid JSON:
{{
  "source_table_name": {{
    "target_table": "target_table_name or null",
    "column_mapping": {{"source_col": "target_col"}},
    "confidence": 0.85,
    "notes": "brief explanation"
  }}
}}"""

        message = self.client.messages.create(
            model="claude-3-5-sonnet-20241022",
            max_tokens=4096,
            messages=[{"role": "user", "content": prompt}]
        )

        response_text = message.content[0].text
        try:
            start = response_text.find('{')
            end = response_text.rfind('}') + 1
            json_str = response_text[start:end]
            return json.loads(json_str)
        except:
            print(f"[ERROR] Failed to parse mapping response")
            return {}

    def get_migration_order(self, mappings: Dict, source_schema: Dict) -> List[str]:
        """
        Determine the correct order to migrate tables based on foreign key dependencies
        Returns: List of source table names in migration order
        """
        prompt = f"""Given these table mappings and foreign key relationships, determine the migration order.

MAPPINGS:
{json.dumps(mappings, indent=2)}

SOURCE SCHEMA (with FK dependencies):
{json.dumps({k: v.get('foreign_keys', []) for k, v in source_schema.get('tables', {}).items()}, indent=2)}

Rules:
1. Parent tables (referenced by FKs) must be migrated BEFORE child tables
2. Tables with no dependencies can be migrated first
3. If there's a circular dependency, note it

Return ONLY valid JSON:
{{
  "migration_order": ["table1", "table2", "table3"],
  "circular_dependencies": ["tableA <-> tableB"],
  "notes": "brief explanation"
}}"""

        message = self.client.messages.create(
            model="claude-3-5-sonnet-20241022",
            max_tokens=2048,
            messages=[{"role": "user", "content": prompt}]
        )

        response_text = message.content[0].text
        try:
            start = response_text.find('{')
            end = response_text.rfind('}') + 1
            json_str = response_text[start:end]
            result = json.loads(json_str)
            return result.get('migration_order', [])
        except:
            print(f"[ERROR] Failed to parse migration order")
            return list(mappings.keys())


# Example usage:
if __name__ == "__main__":
    # Example usage
    mapper = AISchemaMapper()

    # Read source and target DDL
    with open('legacy.sql', 'r') as f:
        source_ddl = f.read()

    with open('target.sql', 'r') as f:
        target_ddl = f.read()

    # Extract schemas
    print("Extracting source schema...")
    source_schema = mapper.extract_table_info(source_ddl)

    print("Extracting target schema...")
    target_schema = mapper.extract_table_info(target_ddl)

    # Map schemas
    print("Mapping schemas with AI...")
    mappings = mapper.map_schemas(source_schema, target_schema)

    # Get migration order
    print("Determining migration order...")
    order = mapper.get_migration_order(mappings, source_schema)

    print("\n" + "="*60)
    print("MIGRATION PLAN")
    print("="*60)
    print(f"Total tables to migrate: {len(order)}")
    print(f"\nMigration order:")
    for i, table in enumerate(order, 1):
        mapping = mappings.get(table, {})
        target = mapping.get('target_table', 'UNMAPPED')
        confidence = mapping.get('confidence', 0)
        print(f"{i}. {table} -> {target} (confidence: {confidence})")
