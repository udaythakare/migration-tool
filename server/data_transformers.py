"""
Data transformation and validation functions for handling edge cases during migration.
"""
import re
from typing import Any, Optional, Tuple, Dict, List
from datetime import datetime, date
import json

class DataTransformationError(Exception):
    """Raised when data transformation fails"""
    pass

class DataValidator:
    """Validates and transforms data between different database types"""

    # MySQL reserved words that conflict with PostgreSQL
    MYSQL_KEYWORDS = {
        'user', 'order', 'group', 'table', 'column', 'index', 'key',
        'constraint', 'check', 'default', 'primary', 'foreign', 'references'
    }

    # PostgreSQL type mappings
    TYPE_MAPPINGS = {
        'TINYINT(1)': 'BOOLEAN',
        'TINYINT': 'SMALLINT',
        'INT': 'INTEGER',
        'INT UNSIGNED': 'BIGINT',
        'BIGINT UNSIGNED': 'NUMERIC(20,0)',
        'DOUBLE': 'DOUBLE PRECISION',
        'DATETIME': 'TIMESTAMP',
        'BLOB': 'BYTEA',
        'TEXT': 'TEXT',
        'MEDIUMTEXT': 'TEXT',
        'LONGTEXT': 'TEXT',
    }

    @staticmethod
    def sanitize_identifier(name: str) -> str:
        """
        Sanitizes table/column names for PostgreSQL.
        Handles reserved keywords and special characters.
        """
        # Remove special characters
        name = re.sub(r'[^\w]', '_', name)

        # Check if it's a reserved keyword
        if name.lower() in DataValidator.MYSQL_KEYWORDS:
            name = f'"{name}"'

        # PostgreSQL identifiers are case-sensitive when quoted
        return name

    @staticmethod
    def validate_numeric(value: str, target_type: str) -> Tuple[bool, Optional[str], Optional[str]]:
        """
        Validates and converts numeric values.
        Returns: (is_valid, transformed_value, error_message)
        """
        if not value or value.upper() == 'NULL':
            return True, 'NULL', None

        # Remove quotes if present
        value = value.strip().strip("'\"")

        # Check for empty string
        if value == '':
            return True, 'NULL', None

        try:
            # Integer types
            if target_type.upper() in ['INTEGER', 'INT', 'SMALLINT', 'BIGINT']:
                # Check if it's actually numeric
                if not re.match(r'^-?\d+$', value):
                    return False, None, f"Invalid integer value: '{value}'"

                int_val = int(value)

                # Check ranges
                if target_type.upper() == 'SMALLINT' and (int_val < -32768 or int_val > 32767):
                    return False, None, f"SMALLINT overflow: {int_val}"
                elif target_type.upper() == 'INTEGER' and (int_val < -2147483648 or int_val > 2147483647):
                    return False, None, f"INTEGER overflow: {int_val}"

                return True, str(int_val), None

            # Float/Double types
            elif target_type.upper() in ['REAL', 'DOUBLE PRECISION', 'FLOAT', 'NUMERIC', 'DECIMAL']:
                if not re.match(r'^-?\d+\.?\d*$', value):
                    return False, None, f"Invalid numeric value: '{value}'"

                float_val = float(value)
                return True, str(float_val), None

            # Boolean (from TINYINT(1))
            elif target_type.upper() == 'BOOLEAN':
                if value in ['0', 'false', 'f', 'False', 'FALSE']:
                    return True, 'FALSE', None
                elif value in ['1', 'true', 't', 'True', 'TRUE']:
                    return True, 'TRUE', None
                else:
                    return False, None, f"Invalid boolean value: '{value}'"

            return True, value, None

        except (ValueError, OverflowError) as e:
            return False, None, f"Numeric conversion error: {str(e)}"

    @staticmethod
    def validate_string(value: str, max_length: Optional[int] = None,
                       encoding: str = 'utf-8') -> Tuple[bool, Optional[str], Optional[str]]:
        """
        Validates and converts string values.
        Handles encoding, length, and NULL/empty string differences.
        """
        if not value or value.upper() == 'NULL':
            return True, 'NULL', None

        # Remove surrounding quotes if present
        if (value.startswith("'") and value.endswith("'")) or \
           (value.startswith('"') and value.endswith('"')):
            value = value[1:-1]

        # Handle empty string vs NULL
        if value == '':
            # MySQL treats empty string differently than PostgreSQL
            # Keep as empty string but warn
            return True, "''", "Empty string (may need NULL review)"

        # Check encoding
        try:
            value.encode(encoding)
        except UnicodeEncodeError as e:
            return False, None, f"Encoding error ({encoding}): {str(e)}"

        # Check length
        if max_length and len(value) > max_length:
            return False, None, f"String exceeds max length ({len(value)} > {max_length})"

        # Escape single quotes for SQL
        value = value.replace("'", "''")

        return True, f"'{value}'", None

    @staticmethod
    def validate_datetime(value: str, target_type: str = 'TIMESTAMP') -> Tuple[bool, Optional[str], Optional[str]]:
        """
        Validates and converts date/time values.
        Handles zero dates, timezone issues, and format differences.
        """
        if not value or value.upper() == 'NULL':
            return True, 'NULL', None

        # Remove quotes
        value = value.strip().strip("'\"")

        # Handle MySQL zero dates
        zero_dates = ['0000-00-00', '0000-00-00 00:00:00', '00-00-0000']
        if value in zero_dates:
            return False, None, f"Zero date not valid in PostgreSQL: '{value}' (suggest NULL or epoch)"

        # Common date formats to try
        formats = [
            '%Y-%m-%d %H:%M:%S',
            '%Y-%m-%d',
            '%Y/%m/%d',
            '%d-%m-%Y',
            '%m/%d/%Y',
            '%Y-%m-%d %H:%M:%S.%f',
        ]

        for fmt in formats:
            try:
                dt = datetime.strptime(value, fmt)

                # Check PostgreSQL timestamp range (4713 BC to 294276 AD)
                if dt.year < -4713 or dt.year > 294276:
                    return False, None, f"Date out of PostgreSQL range: {value}"

                # Format for PostgreSQL
                if target_type.upper() == 'DATE':
                    return True, f"'{dt.strftime('%Y-%m-%d')}'", None
                else:
                    return True, f"'{dt.strftime('%Y-%m-%d %H:%M:%S')}'", None

            except ValueError:
                continue

        return False, None, f"Unrecognized date format: '{value}'"

    @staticmethod
    def validate_binary(value: str) -> Tuple[bool, Optional[str], Optional[str]]:
        """
        Validates and converts binary/blob data to PostgreSQL bytea format.
        """
        if not value or value.upper() == 'NULL':
            return True, 'NULL', None

        # PostgreSQL bytea format: '\\xDEADBEEF'
        # MySQL often returns hex strings
        value = value.strip().strip("'\"")

        if value.startswith('0x') or value.startswith('\\x'):
            # Already hex format
            if value.startswith('0x'):
                value = '\\x' + value[2:]
            return True, f"'{value}'", None

        # Try to validate as hex
        try:
            bytes.fromhex(value)
            return True, f"'\\x{value}'", None
        except ValueError:
            return False, None, f"Invalid binary/hex data: '{value[:20]}...'"

class SchemaTransformer:
    """Transforms schema definitions between MySQL and PostgreSQL"""

    @staticmethod
    def extract_column_type_info(ddl_line: str) -> Dict[str, Any]:
        """
        Extracts detailed type information from DDL column definition.
        Returns: {
            'name': str,
            'type': str,
            'length': Optional[int],
            'nullable': bool,
            'default': Optional[str],
            'auto_increment': bool
        }
        """
        info = {
            'name': None,
            'type': None,
            'length': None,
            'precision': None,
            'scale': None,
            'nullable': True,
            'default': None,
            'auto_increment': False,
            'unsigned': False
        }

        # Parse column name
        name_match = re.match(r'^\s*[`"]?(\w+)[`"]?', ddl_line)
        if name_match:
            info['name'] = name_match.group(1)

        # Parse type with length/precision
        type_match = re.search(r'\b(TINYINT|SMALLINT|INT|INTEGER|BIGINT|DECIMAL|NUMERIC|FLOAT|DOUBLE|VARCHAR|CHAR|TEXT|BLOB|DATE|DATETIME|TIMESTAMP)(?:\((\d+)(?:,\s*(\d+))?\))?', ddl_line, re.IGNORECASE)
        if type_match:
            info['type'] = type_match.group(1).upper()
            if type_match.group(2):
                info['length'] = int(type_match.group(2))
                info['precision'] = int(type_match.group(2))
            if type_match.group(3):
                info['scale'] = int(type_match.group(3))

        # Check for unsigned
        if 'UNSIGNED' in ddl_line.upper():
            info['unsigned'] = True

        # Check for NOT NULL
        if 'NOT NULL' in ddl_line.upper():
            info['nullable'] = False

        # Check for AUTO_INCREMENT
        if 'AUTO_INCREMENT' in ddl_line.upper():
            info['auto_increment'] = True

        # Extract default value
        default_match = re.search(r'DEFAULT\s+([^\s,]+)', ddl_line, re.IGNORECASE)
        if default_match:
            info['default'] = default_match.group(1)

        return info

    @staticmethod
    def transform_type_for_postgres(type_info: Dict[str, Any]) -> str:
        """
        Transforms MySQL type to PostgreSQL equivalent.
        Handles unsigned, precision, and other differences.
        """
        base_type = type_info['type']

        # Handle TINYINT(1) → BOOLEAN
        if base_type == 'TINYINT' and type_info['length'] == 1:
            return 'BOOLEAN'

        # Handle unsigned integers
        if type_info.get('unsigned'):
            if base_type == 'TINYINT':
                return 'SMALLINT'
            elif base_type in ['INT', 'INTEGER']:
                return 'BIGINT'
            elif base_type == 'BIGINT':
                return 'NUMERIC(20,0)'

        # Map standard types
        type_map = {
            'TINYINT': 'SMALLINT',
            'INT': 'INTEGER',
            'DOUBLE': 'DOUBLE PRECISION',
            'DATETIME': 'TIMESTAMP',
            'BLOB': 'BYTEA',
            'MEDIUMTEXT': 'TEXT',
            'LONGTEXT': 'TEXT',
        }

        postgres_type = type_map.get(base_type, base_type)

        # Add length/precision if applicable
        if postgres_type in ['VARCHAR', 'CHAR'] and type_info.get('length'):
            return f"{postgres_type}({type_info['length']})"
        elif postgres_type in ['NUMERIC', 'DECIMAL']:
            if type_info.get('precision') and type_info.get('scale'):
                return f"{postgres_type}({type_info['precision']},{type_info['scale']})"
            elif type_info.get('precision'):
                return f"{postgres_type}({type_info['precision']})"

        return postgres_type

class MigrationValidator:
    """Validates entire migration for potential issues"""

    @staticmethod
    def check_referential_integrity(
        tables_data: Dict[str, List[Dict]],
        foreign_keys: Dict[str, List[Dict]]
    ) -> List[str]:
        """
        Checks for orphaned records and FK violations before migration.
        tables_data: {table_name: [row_dict, ...]}
        foreign_keys: {table_name: [{'column': ..., 'references': ..., 'ref_column': ...}, ...]}
        """
        warnings = []

        for table, fks in foreign_keys.items():
            if table not in tables_data:
                continue

            for fk in fks:
                ref_table = fk['references']
                fk_column = fk['column']
                ref_column = fk['ref_column']

                if ref_table not in tables_data:
                    warnings.append(f"FK Warning: {table}.{fk_column} references non-existent table {ref_table}")
                    continue

                # Get all referenced values
                ref_values = {row.get(ref_column) for row in tables_data[ref_table]}

                # Check for orphaned records
                for row in tables_data[table]:
                    fk_value = row.get(fk_column)
                    if fk_value and fk_value not in ref_values:
                        warnings.append(f"Orphaned record: {table}.{fk_column}={fk_value} references non-existent {ref_table}.{ref_column}")

        return warnings

    @staticmethod
    def check_duplicate_data(
        table_data: List[Dict],
        unique_columns: List[List[str]],
        table_name: str
    ) -> List[str]:
        """
        Checks for duplicate data that would violate unique constraints.
        unique_columns: [[col1], [col2, col3], ...] - list of unique column sets
        """
        warnings = []

        for unique_set in unique_columns:
            seen_values = set()
            for row in table_data:
                # Build tuple of values for this unique set
                values = tuple(row.get(col) for col in unique_set)

                # Skip if any value is NULL (NULLs don't count as duplicates)
                if None in values or 'NULL' in values:
                    continue

                if values in seen_values:
                    warnings.append(f"Duplicate data in {table_name} for unique columns {unique_set}: {values}")
                else:
                    seen_values.add(values)

        return warnings

    @staticmethod
    def check_sequence_values(
        table_data: List[Dict],
        pk_column: str,
        table_name: str
    ) -> Optional[int]:
        """
        Determines the correct sequence start value for auto-increment columns.
        Returns the next value that should be used.
        """
        if not table_data or not pk_column:
            return None

        pk_values = []
        for row in table_data:
            val = row.get(pk_column)
            if val and val != 'NULL':
                try:
                    pk_values.append(int(val))
                except (ValueError, TypeError):
                    pass

        if pk_values:
            return max(pk_values) + 1

        return None

def create_type_aware_validator(source_type: str, target_type: str):
    """
    Factory function to create appropriate validator for type conversion.
    """
    target_upper = target_type.upper()

    if any(t in target_upper for t in ['INT', 'NUMERIC', 'DECIMAL', 'FLOAT', 'DOUBLE', 'BOOLEAN']):
        return lambda val: DataValidator.validate_numeric(val, target_type)
    elif any(t in target_upper for t in ['VARCHAR', 'CHAR', 'TEXT']):
        # Extract length if present
        length_match = re.search(r'\((\d+)\)', target_type)
        max_length = int(length_match.group(1)) if length_match else None
        return lambda val: DataValidator.validate_string(val, max_length)
    elif any(t in target_upper for t in ['DATE', 'TIMESTAMP', 'TIME']):
        return lambda val: DataValidator.validate_datetime(val, target_type)
    elif 'BYTEA' in target_upper or 'BLOB' in target_upper:
        return lambda val: DataValidator.validate_binary(val)
    else:
        # Default: pass through with basic validation
        return lambda val: (True, val, None)
