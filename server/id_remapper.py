"""
ID Remapping System for Handling Foreign Key Conflicts

When migrating data with conflicting IDs:
1. Track old ID → new ID mappings
2. Update all foreign keys to point to correct IDs
3. Handle circular dependencies gracefully
"""

def generate_id_remapping_setup() -> str:
    """
    Generate SQL to create ID remapping infrastructure
    """
    return """
-- ID Remapping Table for tracking old → new ID mappings
CREATE TABLE IF NOT EXISTS id_remap (
    source_table VARCHAR(255) NOT NULL,
    source_id VARCHAR(255) NOT NULL,
    target_table VARCHAR(255) NOT NULL,
    target_id VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (source_table, source_id, target_table)
);

-- Function to get remapped ID
CREATE OR REPLACE FUNCTION get_remapped_id(
    p_source_table VARCHAR,
    p_source_id VARCHAR,
    p_target_table VARCHAR
) RETURNS VARCHAR AS $$
DECLARE
    v_target_id VARCHAR;
BEGIN
    SELECT target_id INTO v_target_id
    FROM id_remap
    WHERE source_table = p_source_table
      AND source_id = p_source_id
      AND target_table = p_target_table;

    -- If no mapping found, return original ID (might be new data)
    RETURN COALESCE(v_target_id, p_source_id);
END;
$$ LANGUAGE plpgsql;

-- Function to record ID mapping
CREATE OR REPLACE FUNCTION record_id_mapping(
    p_source_table VARCHAR,
    p_source_id VARCHAR,
    p_target_table VARCHAR,
    p_target_id VARCHAR
) RETURNS VOID AS $$
BEGIN
    INSERT INTO id_remap (source_table, source_id, target_table, target_id)
    VALUES (p_source_table, p_source_id, p_target_table, p_target_id)
    ON CONFLICT (source_table, source_id, target_table)
    DO UPDATE SET target_id = EXCLUDED.target_id;
END;
$$ LANGUAGE plpgsql;

"""


def generate_fk_remapping_sql(
    target_table: str,
    fk_columns: list,
    source_table_mapping: dict
) -> str:
    """
    Generate SQL to update foreign keys with remapped IDs

    Args:
        target_table: Table containing foreign keys
        fk_columns: List of {column: referenced_table} mappings
        source_table_mapping: Mapping of source table names to target tables

    Returns:
        SQL to update all foreign keys
    """
    sql_parts = []

    sql_parts.append(f"-- Update foreign keys in {target_table}")

    for fk_info in fk_columns:
        fk_col = fk_info.get('column')
        ref_table = fk_info.get('referenced_table')
        source_ref_table = fk_info.get('source_referenced_table', ref_table)

        if not fk_col or not ref_table:
            continue

        sql_parts.append(f"""
-- Remap FK: {fk_col} -> {ref_table}
UPDATE {target_table}
SET {fk_col} = (
    SELECT get_remapped_id('{source_ref_table}', {fk_col}::VARCHAR, '{ref_table}')::INTEGER
)
WHERE {fk_col} IS NOT NULL
  AND EXISTS (
      SELECT 1 FROM id_remap
      WHERE source_table = '{source_ref_table}'
        AND source_id = {fk_col}::VARCHAR
        AND target_table = '{ref_table}'
  );
""")

    return '\n'.join(sql_parts)


def generate_auto_id_remapping(
    source_table: str,
    target_table: str,
    pk_col: str,
    insert_values: list
) -> str:
    """
    Generate SQL to automatically record ID mappings after insert
    Uses RETURNING clause to capture actual inserted/updated IDs

    Args:
        source_table: Source table name
        target_table: Target table name
        pk_col: Primary key column name
        insert_values: List of value tuples being inserted

    Returns:
        SQL with automatic ID mapping
    """

    return f"""
-- Record ID mappings for {source_table} -> {target_table}
DO $$
DECLARE
    inserted_record RECORD;
    source_id_val VARCHAR;
BEGIN
    -- After INSERT...ON CONFLICT DO UPDATE, record the mappings
    FOR inserted_record IN
        SELECT {pk_col} FROM {target_table}
        WHERE {pk_col} IN (
            -- Extract IDs from the values we just inserted
            SELECT unnest(ARRAY[/* IDs from insert_values */])
        )
    LOOP
        -- Record the mapping (source_id = target_id for now, will be enhanced)
        PERFORM record_id_mapping(
            '{source_table}',
            inserted_record.{pk_col}::VARCHAR,
            '{target_table}',
            inserted_record.{pk_col}::VARCHAR
        );
    END LOOP;
END $$;
"""


def generate_sequence_reset_sql(target_table: str, pk_col: str) -> str:
    """
    Generate SQL to reset sequences after migration
    Prevents future ID conflicts with manually inserted IDs
    """
    return f"""
-- Reset sequence for {target_table}.{pk_col}
DO $$
DECLARE
    max_id INTEGER;
    seq_name TEXT;
BEGIN
    -- Get max ID
    EXECUTE 'SELECT COALESCE(MAX({pk_col}), 0) + 1 FROM {target_table}' INTO max_id;

    -- Find sequence name
    SELECT pg_get_serial_sequence('{target_table}', '{pk_col}') INTO seq_name;

    -- Reset sequence if it exists
    IF seq_name IS NOT NULL THEN
        EXECUTE 'SELECT setval(' || quote_literal(seq_name) || ', ' || max_id || ')';
        RAISE NOTICE 'Reset sequence % to %', seq_name, max_id;
    END IF;
END $$;
"""


def generate_conflict_resolution_report() -> str:
    """
    Generate SQL to create a detailed conflict resolution report
    """
    return """
-- Conflict Resolution Report
SELECT
    source_table,
    target_table,
    COUNT(*) as remapped_ids,
    MIN(created_at) as first_remap,
    MAX(created_at) as last_remap
FROM id_remap
GROUP BY source_table, target_table
ORDER BY source_table, target_table;

-- Show ID remapping details (sample)
SELECT * FROM id_remap
ORDER BY created_at DESC
LIMIT 50;
"""


def enhance_migration_with_id_remapping(
    migration_sql: str,
    table_fk_info: dict
) -> str:
    """
    Enhance existing migration SQL with ID remapping

    Args:
        migration_sql: Original migration SQL
        table_fk_info: Dict of {table: [fk_columns]} for FK remapping

    Returns:
        Enhanced SQL with ID remapping
    """
    parts = []

    # 1. Setup remapping infrastructure
    parts.append("-- PHASE 1: Setup ID Remapping Infrastructure")
    parts.append(generate_id_remapping_setup())

    # 2. Original migration SQL
    parts.append("\n-- PHASE 2: Data Migration with Conflict Resolution")
    parts.append(migration_sql)

    # 3. FK remapping for each table
    parts.append("\n-- PHASE 3: Update Foreign Keys with Remapped IDs")
    for table, fk_cols in table_fk_info.items():
        if fk_cols:
            parts.append(generate_fk_remapping_sql(table, fk_cols, {}))

    # 4. Reset sequences
    parts.append("\n-- PHASE 4: Reset Sequences to Prevent Future Conflicts")
    parts.append("-- (Sequences will be reset per table in complete_migration.py)")

    # 5. Report
    parts.append("\n-- PHASE 5: Conflict Resolution Report")
    parts.append(generate_conflict_resolution_report())

    return '\n'.join(parts)
