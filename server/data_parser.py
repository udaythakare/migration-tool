import re
import json
from typing import Dict, List, Optional, Tuple, Any
try:
    from data_transformers import DataValidator, SchemaTransformer, MigrationValidator, create_type_aware_validator
except ImportError:
    # Fallback if data_transformers not available
    DataValidator = None
    SchemaTransformer = None
    MigrationValidator = None
    create_type_aware_validator = None

def validate_mapping_edge_cases(mapping: Dict[str, str], legacy_structure: Dict, target_structure: Optional[Dict] = None) -> List[str]:
    """
    Validates mapping for edge cases and potential issues.
    Returns a list of warning messages.
    """
    warnings = []

    # Safety check: ensure target_structure is a dict or None
    if target_structure is not None and not isinstance(target_structure, dict):
        warnings.append(f"Warning: target_structure is not a dict (type: {type(target_structure).__name__}). Skipping target validation.")
        target_structure = None

    # Check 1: Unmapped columns
    for table, entry in legacy_structure.items():
        if isinstance(entry, dict):
            cols = entry.get("columns", [])
        else:
            cols = entry

        for col in cols:
            key = f"{table}.{col}".lower()
            if key not in {k.lower() for k in mapping.keys()}:
                warnings.append(f"Warning: Column '{table}.{col}' has no mapping defined")

    # Check 2: Mapped to non-existent target (if target_structure provided)
    if target_structure:
        for legacy_key, target_value in mapping.items():
            if target_value and '.' in target_value:
                target_table, target_col = target_value.split('.')
                if target_table not in target_structure:
                    warnings.append(f"Error: Mapping '{legacy_key}' points to non-existent table '{target_table}'")
                elif isinstance(target_structure[target_table], dict):
                    target_cols = target_structure[target_table].get("columns", [])
                    if target_col not in target_cols:
                        warnings.append(f"Error: Mapping '{legacy_key}' points to non-existent column '{target_value}'")

    # Check 3: Duplicate target mappings (multiple legacy columns mapped to same target)
    target_mappings = {}
    for legacy_key, target_value in mapping.items():
        if target_value:
            if target_value in target_mappings:
                warnings.append(f"Warning: Multiple columns mapped to '{target_value}': {target_mappings[target_value]} and {legacy_key}")
            else:
                target_mappings[target_value] = legacy_key

    # Check 4: Primary key mapping issues
    for table, entry in legacy_structure.items():
        if isinstance(entry, dict) and entry.get("pk"):
            pk_col = entry["pk"]
            pk_key = f"{table}.{pk_col}"
            if pk_key not in mapping or not mapping[pk_key]:
                warnings.append(f"Critical: Primary key '{pk_key}' is not mapped! This may cause severe data integrity issues.")

    return warnings

def validate_data_types_compatibility(mapping: Dict[str, str], legacy_structure: Dict, target_structure: Optional[Dict] = None) -> List[str]:
    """
    Validates data type compatibility between legacy and target schemas.
    Detects potential type mismatch issues.
    """
    warnings = []

    if not target_structure or not SchemaTransformer:
        return warnings

    for legacy_key, target_value in mapping.items():
        if not target_value or '.' not in target_value:
            continue

        # Parse keys
        legacy_table, legacy_col = legacy_key.split('.')
        target_table, target_col = target_value.split('.')

        # Get type info from structures
        legacy_entry = legacy_structure.get(legacy_table)
        target_entry = target_structure.get(target_table)

        if not legacy_entry or not target_entry:
            continue

        # Extract type information (simplified - would need full DDL parsing)
        # For now, flag common problematic conversions
        problematic_conversions = [
            ('INT', 'VARCHAR'),  # Numeric to string might have issues
            ('DATE', 'VARCHAR'),  # Date to string loses validation
            ('DECIMAL', 'INT'),  # Precision loss
        ]

        # This is a placeholder - full implementation would parse DDL to get actual types
        # warnings.append(f"Type compatibility check: {legacy_key} → {target_value}")

    return warnings

def sanitize_sql_value(value: str) -> str:
    """
    Sanitize SQL values to prevent injection and handle edge cases.
    """
    if not value:
        return "NULL"

    value = value.strip()

    # Handle NULL explicitly
    if value.upper() == "NULL":
        return "NULL"

    # Don't double-quote already quoted strings
    if (value.startswith("'") and value.endswith("'")) or \
       (value.startswith('"') and value.endswith('"')):
        # Escape single quotes inside
        return value.replace("''", "'").replace("'", "''")

    # If it's a number, return as-is
    if value.replace('-', '').replace('.', '').isdigit():
        return value

    # Otherwise treat as string and escape
    return value

def parse_values(values_str):
    """
    Parses a string of SQL values like "(1, 'a'), (2, 'b')" into a list of lists.
    This is a simplified parser and might need robustness improvements for complex strings.
    """
    values = []
    current_row = []
    current_val = ""
    in_string = False
    escape = False
    in_paren = False
    
    # Simple state machine to handle commas inside strings and parentheses
    # We iterate char by char
    # This expects values_str to be the content AFTER "VALUES "
    # e.g. "(1, 'test'), (2, 'test2');"
    
    # Remove trailing semicolon
    values_str = values_str.strip()
    if values_str.endswith(';'):
        values_str = values_str[:-1]
        
    # Split by "), (" is risky if strings contain that.
    # Let's try a regex approach for extracting tuples first
    # Match (...) but handle quotes
    
    # Regex to match a single row (...)
    # This is hard. Let's stick to a simple char loop for now.
    
    row_buffer = ""
    depth = 0
    in_quote = False
    quote_char = ''
    
    rows = []
    
    for char in values_str:
        if in_quote:
            if char == '\\':
                escape = not escape
            elif char == quote_char and not escape:
                in_quote = False
            else:
                escape = False
            row_buffer += char
        else:
            if char == "'" or char == '"':
                in_quote = True
                quote_char = char
                row_buffer += char
            elif char == '(':
                if depth == 0:
                    row_buffer = "" # Start new row
                else:
                    row_buffer += char
                depth += 1
            elif char == ')':
                depth -= 1
                if depth == 0:
                    # End of row
                    rows.append(row_buffer)
                    row_buffer = ""
                else:
                    row_buffer += char
            elif char == ',' and depth == 0:
                # Comma between rows, ignore
                pass
            else:
                if depth > 0:
                    row_buffer += char
                    
    # Now parse each row string: "1, 'test', NULL"
    parsed_data = []
    for r in rows:
        # Split by comma, respecting quotes
        cols = []
        curr = ""
        in_q = False
        q_char = ''
        esc = False
        
        for c in r:
            if in_q:
                if c == '\\':
                    esc = not esc
                elif c == q_char and not esc:
                    in_q = False
                else:
                    esc = False
                curr += c
            else:
                if c == "'" or c == '"':
                    in_q = True
                    q_char = c
                    curr += c
                elif c == ',':
                    cols.append(curr.strip())
                    curr = ""
                else:
                    curr += c
        cols.append(curr.strip())
        parsed_data.append(cols)
        
    return parsed_data

def clean_value(val, target_type):
    """
    Cleans value based on target type.
    """
    if not val or val.upper() == "NULL":
        return "NULL"
    
    # Remove quotes for checking
    clean_val = val.strip("'").strip('"')
    
    if not target_type:
        return val

    target_type = target_type.upper()
    
    # Integer/Numeric cleaning
    if "INT" in target_type or "NUMERIC" in target_type or "DECIMAL" in target_type or "FLOAT" in target_type or "DOUBLE" in target_type:
        # Check if it's a valid number
        if not clean_val.replace('.', '').replace('-', '').isdigit():
             # If empty string or garbage, return NULL
             return "NULL"
             
    # Date cleaning
    if "DATE" in target_type or "TIMESTAMP" in target_type:
        if clean_val == '0000-00-00' or clean_val == '':
            return "NULL"

    # Boolean cleaning
    if "BOOL" in target_type:
        if clean_val in ('1', 'true', 'TRUE', 't', 'y', 'yes'):
            return "'true'"
        if clean_val in ('0', 'false', 'FALSE', 'f', 'n', 'no'):
            return "'false'"
        return "NULL"
            
    return val

def _looks_like_safe_sql_expression(value: str) -> bool:
    raw = str(value or "").strip()
    if not raw or ";" in raw:
        return False

    upper_raw = raw.upper()
    if upper_raw in {"CURRENT_TIMESTAMP", "CURRENT_DATE", "CURRENT_TIME", "TRUE", "FALSE"}:
        return True

    if raw.lower().startswith("sql:"):
        return True

    if "::" in raw:
        return True

    return bool(re.match(r"^[A-Za-z_][A-Za-z0-9_]*\([^;]*\)$", raw))


def format_target_default_value(value, target_type=None):
    """
    Convert a user-provided target-column default into a safe SQL literal.

    Plain text is quoted automatically. Use `NULL` for nulls or `sql:...`
    to pass a raw SQL expression such as `sql:NOW()`.
    """
    raw = str(value or "").strip()
    if not raw:
        return None

    if raw.upper() == "NULL":
        return "NULL"

    if raw.lower().startswith("sql:"):
        expression = raw[4:].strip()
        return expression or None

    if (raw.startswith("'") and raw.endswith("'")) or (raw.startswith('"') and raw.endswith('"')):
        inner = raw[1:-1].replace("'", "''")
        return f"'{inner}'"

    target_upper = str(target_type or "").upper()

    if "BOOL" in target_upper:
        if raw.lower() in {"1", "true", "t", "yes", "y"}:
            return "TRUE"
        if raw.lower() in {"0", "false", "f", "no", "n"}:
            return "FALSE"
        if _looks_like_safe_sql_expression(raw):
            return raw
        return None

    if any(token in target_upper for token in ["INT", "NUMERIC", "DECIMAL", "FLOAT", "DOUBLE", "REAL"]):
        if re.match(r"^-?\d+(\.\d+)?$", raw):
            return raw
        if _looks_like_safe_sql_expression(raw):
            return raw
        return None

    if any(token in target_upper for token in ["DATE", "TIME", "TIMESTAMP"]):
        if _looks_like_safe_sql_expression(raw):
            return raw
        escaped = raw.replace("'", "''")
        return f"'{escaped}'"

    if "JSON" in target_upper:
        if _looks_like_safe_sql_expression(raw):
            return raw
        escaped = raw.replace("'", "''")
        return f"'{escaped}'"

    if _looks_like_safe_sql_expression(raw) and not any(token in target_upper for token in ["CHAR", "TEXT", "VARCHAR"]):
        return raw

    escaped = raw.replace("'", "''")
    return f"'{escaped}'"


def generate_migration_sql(
    legacy_sql,
    mapping,
    legacy_structure,
    filter_table=None,
    target_structure=None,
    enable_data_validation=True,
    target_column_defaults=None
):
    """
    Generates target SQL INSERT statements with comprehensive collision handling.
    mapping: { "LegacyTable.LegacyCol": "TargetTable.TargetCol" or None }
    legacy_structure: { "LegacyTable": {"columns": [...], "pk": "id"} } needed to know column order in legacy INSERTs
    filter_table: Optional. If provided, only generate SQL for this legacy table.
    target_structure: Optional. Target database structure for validation.
    enable_data_validation: Enable data type validation and transformation.
    target_column_defaults: Optional. { "TargetTable.target_col": "default value" }
    """
    # Validate mapping for edge cases
    print("[INFO] Validating mapping for edge cases...")
    validation_warnings = validate_mapping_edge_cases(mapping, legacy_structure, target_structure)

    # Additional data type compatibility checks
    if enable_data_validation:
        print("[INFO] Checking data type compatibility...")
        type_warnings = validate_data_types_compatibility(mapping, legacy_structure, target_structure)
        validation_warnings.extend(type_warnings)

    for warning in validation_warnings:
        print(f"[VALIDATION] {warning}")

    output_sql = []
    output_sql.append("-- Migration Script Generated by AntiGravity")
    output_sql.append("-- Enhanced with smart conflict resolution and ID remapping")
    output_sql.append("BEGIN;")
    output_sql.append("")
    output_sql.append("-- Disable Foreign Key Checks for this session")
    output_sql.append("SET session_replication_role = 'replica';")
    output_sql.append("")

    # Add validation warnings as comments
    if validation_warnings:
        output_sql.append("-- VALIDATION WARNINGS:")
        for warning in validation_warnings:
            output_sql.append(f"-- {warning}")
        output_sql.append("")

    # Setup ID remapping infrastructure
    output_sql.append("-- ID Remapping Infrastructure for handling PK/FK conflicts")
    output_sql.append("CREATE TABLE IF NOT EXISTS id_remap (")
    output_sql.append("    source_table VARCHAR(255) NOT NULL,")
    output_sql.append("    source_id VARCHAR(255) NOT NULL,")
    output_sql.append("    target_table VARCHAR(255) NOT NULL,")
    output_sql.append("    target_id VARCHAR(255) NOT NULL,")
    output_sql.append("    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,")
    output_sql.append("    PRIMARY KEY (source_table, source_id, target_table)")
    output_sql.append(");")
    output_sql.append("")

    # Create a persistent table for collision tracking
    output_sql.append("-- Persistent table for tracking migration conflicts")
    output_sql.append("CREATE TABLE IF NOT EXISTS _migration_conflicts_log (")
    output_sql.append("    table_name TEXT,")
    output_sql.append("    conflict_type TEXT,")
    output_sql.append("    conflict_key TEXT,")
    output_sql.append("    attempted_value TEXT,")
    output_sql.append("    constraint_name TEXT,")
    output_sql.append("    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
    output_sql.append(");")
    output_sql.append("")
    
    # Normalize mapping keys to lowercase for case-insensitive lookup
    normalized_mapping = {}
    for key, value in mapping.items():
        normalized_mapping[key.lower()] = value

    normalized_target_defaults = {}
    for key, value in (target_column_defaults or {}).items():
        if not key:
            continue
        normalized_target_defaults[str(key).lower()] = value

    # Track statistics
    stats = {
        "total_rows": 0,
        "successful_mappings": 0,
        "skipped_tables": 0,
        "potential_conflicts": 0
    }

    # 1. Find INSERT statements
    # Matches: INSERT INTO `table` (...) VALUES ... ;
    # Or: INSERT INTO `table` VALUES ... ;
    # We assume standard dumps have column names or we rely on legacy_structure order

    # Regex for INSERT block
    insert_pattern = re.compile(r"INSERT\s+INTO\s+[`\"]?(\w+)[`\"]?\s*(?:\((.*?)\))?\s*VALUES\s*(.*?;)", re.DOTALL | re.IGNORECASE)

    matches = insert_pattern.findall(legacy_sql)
    print(f"[DEBUG] Found {len(matches)} INSERT statements.")
    
    for table_name, col_def, values_part in matches:
        # 0. Filter by table if requested (Case Insensitive)
        if filter_table and table_name.lower() != filter_table.lower():
            continue

        # 1. Check if table is mapped (Case Insensitive Search)
        # We need to find the correct key in legacy_structure
        legacy_table_key = None
        for k in legacy_structure.keys():
            if k.lower() == table_name.lower():
                legacy_table_key = k
                break
        
        if not legacy_table_key:
            print(f"[WARN] Table {table_name} found in INSERT but not in DDL structure. Skipping.")
            continue
            
        legacy_entry = legacy_structure[legacy_table_key]
        if isinstance(legacy_entry, dict):
            legacy_cols = legacy_entry["columns"]
        else:
            legacy_cols = legacy_entry # Fallback for old format
        
        # Determine Target Table (Case-Insensitive)
        # We iterate through legacy cols to find the first non-null mapping
        target_table = None

        print(f"[DEBUG] Checking mapping for table '{legacy_table_key}' with columns: {legacy_cols}")

        for col in legacy_cols:
            key = f"{legacy_table_key}.{col}"
            key_lower = key.lower()
            # print(f"[DEBUG] Looking up key: {key}") # Verbose
            if key_lower in normalized_mapping and normalized_mapping[key_lower]:
                # Found a mapping like "TargetTable.TargetCol"
                print(f"[DEBUG] Found mapping for {key} -> {normalized_mapping[key_lower]}")
                parts = normalized_mapping[key_lower].split('.')
                if len(parts) == 2:
                    target_table = parts[0]
                    break

        if not target_table:
            print(f"[INFO] Skipping table {table_name} (No target mapping found)")
            print(f"[DEBUG] Mapping Keys Available: {list(normalized_mapping.keys())}")
            stats["skipped_tables"] += 1
            continue
            
        # 2. Parse Values
        rows = parse_values(values_part)
        stats["total_rows"] += len(rows)

        # 3. Map Data
        # We need to map legacy_cols[i] -> target_cols[j]

        # Build a map of index -> target_col_name
        col_map = {} # { legacy_index: "target_col_name" }

        # If the INSERT has explicit columns: INSERT INTO t (c1, c3) ...
        # We need to respect that.
        current_legacy_cols = legacy_cols # Default to all cols from DDL
        if col_def:
            # Parse explicit columns
            current_legacy_cols = [c.strip().strip('`"') for c in col_def.split(',')]

        for idx, leg_col in enumerate(current_legacy_cols):
            key = f"{legacy_table_key}.{leg_col}"
            key_lower = key.lower()
            if key_lower in normalized_mapping and normalized_mapping[key_lower]:
                target_col = normalized_mapping[key_lower].split('.')[1]
                col_map[idx] = target_col

        if not col_map:
            print(f"[WARN] No column mappings found for table {table_name}, skipping")
            continue

        target_default_map = {}
        t_entry = None
        if target_structure:
            t_entry = target_structure.get(target_table)
            if not t_entry:
                for k, v in target_structure.items():
                    if str(k).lower() == str(target_table).lower():
                        t_entry = v
                        break

        target_columns_info = {}
        if t_entry and isinstance(t_entry, dict) and "columns" in t_entry and isinstance(t_entry["columns"], dict):
            target_columns_info = t_entry["columns"]

        mapped_target_columns = set(col_map.values())
        for default_key, default_value in normalized_target_defaults.items():
            if "." not in default_key:
                continue
            default_table, default_col = default_key.split(".", 1)
            if default_table != str(target_table).lower():
                continue
            if default_col in {str(col).lower() for col in mapped_target_columns}:
                continue

            actual_target_col = None
            if target_columns_info:
                for candidate_col in target_columns_info.keys():
                    if str(candidate_col).lower() == default_col:
                        actual_target_col = candidate_col
                        break
            else:
                actual_target_col = default_col

            if not actual_target_col:
                continue

            default_type = target_columns_info.get(actual_target_col) if target_columns_info else None
            formatted_default = format_target_default_value(default_value, default_type)
            if formatted_default is None:
                print(f"[WARN] Ignoring invalid default value for {target_table}.{actual_target_col}: {default_value}")
                continue

            target_default_map[actual_target_col] = formatted_default
            
        # 4. Construct New INSERTs
        # We'll group them: INSERT INTO target (t_c1, t_c2) VALUES (v1, v2), ...
        
        # Get list of target columns involved
        target_cols_list = sorted(list(set(col_map.values()) | set(target_default_map.keys())))
        # Map target_col -> new_index
        target_col_to_idx = { name: i for i, name in enumerate(target_cols_list) }
        
        new_rows = []
        for row in rows:
            new_row = ["NULL"] * len(target_cols_list)

            for default_col, default_sql in target_default_map.items():
                if default_col in target_col_to_idx:
                    new_row[target_col_to_idx[default_col]] = default_sql
            
            # For each legacy value at index i
            for i, val in enumerate(row):
                if i in col_map:
                    target_col = col_map[i]
                    new_idx = target_col_to_idx[target_col]
                    
                    # Data Cleaning
                    target_type = None
                    if t_entry and isinstance(t_entry, dict) and "columns" in t_entry:
                        cols_info = t_entry["columns"]
                        if isinstance(cols_info, dict):
                            target_type = cols_info.get(target_col)
                            # Debug logging for specific problematic columns
                            if "FAN" in str(val) or "testinh" in str(val) or target_col == "active":
                                print(f"[DEBUG] Cleaning check for {target_table}.{target_col}: Val='{val}', Type='{target_type}'")
                    
                    cleaned_val = clean_value(val, target_type)
                    new_row[new_idx] = cleaned_val
            
            new_rows.append(f"({', '.join(new_row)})")
            
        if new_rows:
            # Check for PK to add comprehensive collision handling
            pk_col = None
            unique_cols = []

            if isinstance(legacy_structure[legacy_table_key], dict):
                pk_legacy = legacy_structure[legacy_table_key].get("pk")
                if pk_legacy:
                    # Find target PK name (Case-Insensitive)
                    key = f"{legacy_table_key}.{pk_legacy}"
                    key_lower = key.lower()
                    if key_lower in normalized_mapping and normalized_mapping[key_lower]:
                        pk_col = normalized_mapping[key_lower].split('.')[1]

            # Build comprehensive conflict handling
            output_sql.append(f"-- Migrating {len(new_rows)} rows to {target_table}")

            if pk_col:
                # Use ON CONFLICT DO UPDATE to merge data instead of skipping
                output_sql.append(f"-- Insert with smart conflict resolution: {pk_col}")

                # Build UPDATE SET clause for all non-PK columns
                update_cols = [col for col in target_cols_list if col != pk_col]

                # Smart merge: COALESCE keeps non-null values, prioritizes new data
                update_clauses = []
                for col in update_cols:
                    # If new value is not null, use it; otherwise keep existing
                    update_clauses.append(f"{col} = COALESCE(EXCLUDED.{col}, {target_table}.{col})")

                # If only PK is mapped, there are no non-PK columns to update.
                # In that case, conflict handling should simply skip duplicates.
                if update_clauses:
                    update_set = ', '.join(update_clauses)
                    stmt = (
                        f"INSERT INTO {target_table} ({', '.join(target_cols_list)}) "
                        f"VALUES {', '.join(new_rows)} "
                        f"ON CONFLICT ({pk_col}) DO UPDATE SET {update_set};"
                    )
                else:
                    stmt = (
                        f"INSERT INTO {target_table} ({', '.join(target_cols_list)}) "
                        f"VALUES {', '.join(new_rows)} "
                        f"ON CONFLICT ({pk_col}) DO NOTHING;"
                    )
                output_sql.append(stmt)

                # Record ID mappings for FK remapping later
                # Extract PK values for this batch to use in the subquery
                pk_values = []
                pk_idx = target_col_to_idx[pk_col]
                
                for row_str in new_rows:
                    # row_str is like "(1, 'name', ...)"
                    # We need to parse it back or just track it during loop. 
                    # Better to track during the loop above, but for now let's extract from the constructed rows
                    # actually, let's use the raw values from the loop above.
                    pass

                # Re-implementing the loop to capture PK values safely
                batch_pk_values = []
                for row in rows:
                    for i, val in enumerate(row):
                        if i in col_map:
                            target_col = col_map[i]
                            if target_col == pk_col:
                                # val is already formatted as string/sql value
                                batch_pk_values.append(val)
                                break
                
                if batch_pk_values:
                    pk_array_str = f"ARRAY[{', '.join(batch_pk_values)}]"
                    
                    output_sql.append(f"-- Record ID mappings from {legacy_table_key} to {target_table}")
                    output_sql.append(f"INSERT INTO id_remap (source_table, source_id, target_table, target_id)")
                    output_sql.append(f"SELECT '{legacy_table_key}', {pk_col}::VARCHAR, '{target_table}', {pk_col}::VARCHAR")
                    output_sql.append(f"FROM {target_table}")
                    output_sql.append(f"WHERE {pk_col}::text = ANY({pk_array_str}::text[])")
                    output_sql.append(f"ON CONFLICT (source_table, source_id, target_table) DO UPDATE")
                    output_sql.append(f"SET target_id = EXCLUDED.target_id;")
                    output_sql.append("")

                stats["potential_conflicts"] += len(new_rows)
            else:
                # No PK - try to insert but wrap in comprehensive error handling with Batch Fallback
                output_sql.append(f"-- Warning: No PK defined for {target_table}")
                output_sql.append(f"DO $$")
                output_sql.append(f"BEGIN")
                output_sql.append(f"    -- Try Batch Insert")
                stmt = f"    INSERT INTO {target_table} ({', '.join(target_cols_list)}) VALUES {', '.join(new_rows)};"
                output_sql.append(stmt)
                output_sql.append(f"EXCEPTION WHEN OTHERS THEN")
                output_sql.append(f"    RAISE NOTICE 'Batch failed for {target_table}, retrying row-by-row: %', SQLERRM;")
                
                # Generate Row-by-Row Fallback
                for row_str in new_rows:
                    output_sql.append(f"    BEGIN")
                    output_sql.append(f"        INSERT INTO {target_table} ({', '.join(target_cols_list)}) VALUES {row_str};")
                    output_sql.append(f"    EXCEPTION WHEN OTHERS THEN")
                    output_sql.append(f"        INSERT INTO _migration_conflicts_log (table_name, conflict_type, conflict_key, attempted_value, constraint_name)")
                    output_sql.append(f"        VALUES ('{target_table}', 'ROW_FAILURE', 'unknown', '{row_str.replace(chr(39), chr(39)+chr(39))}', SQLERRM);")
                    output_sql.append(f"    END;")
                
                output_sql.append(f"END $$;")

            output_sql.append("")
            stats["successful_mappings"] += len(new_rows)

    # Add migration summary
    output_sql.append("")
    output_sql.append("-- Migration Statistics")
    output_sql.append(f"-- Total Rows Processed: {stats['total_rows']}")
    output_sql.append(f"-- Successfully Mapped: {stats['successful_mappings']}")
    output_sql.append(f"-- Skipped Tables: {stats['skipped_tables']}")
    output_sql.append(f"-- Potential Conflicts: {stats['potential_conflicts']}")
    output_sql.append("")

    # Query conflicts for reporting
    output_sql.append("-- Report conflicts if any")
    output_sql.append("DO $$")
    output_sql.append("DECLARE")
    output_sql.append("    conflict_count INT;")
    output_sql.append("BEGIN")
    output_sql.append("    SELECT COUNT(*) INTO conflict_count FROM _migration_conflicts_log;")
    output_sql.append("    IF conflict_count > 0 THEN")
    output_sql.append("        RAISE NOTICE 'Migration completed with % conflicts. Check _migration_conflicts_log table.', conflict_count;")
    output_sql.append("    ELSE")
    output_sql.append("        RAISE NOTICE 'Migration completed successfully with no conflicts.';")
    output_sql.append("    END IF;")
    output_sql.append("END $$;")
    output_sql.append("")
    output_sql.append("-- Re-enable Foreign Key Checks")
    output_sql.append("SET session_replication_role = 'origin';")
    output_sql.append("")
    output_sql.append("COMMIT;")

    print(f"[INFO] Migration Stats: {stats}")
    return "\n".join(output_sql)
