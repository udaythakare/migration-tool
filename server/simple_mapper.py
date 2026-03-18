"""
Simple FK-Aware Table Mapper
Just parse DDL and order tables by foreign key dependencies
"""
import re
from typing import Dict, List, Set, Tuple

def extract_foreign_keys(ddl: str) -> Dict[str, List[str]]:
    """
    Extract foreign key relationships from DDL
    Returns: {table_name: [referenced_tables]}
    """
    fk_pattern = re.compile(
        r'CONSTRAINT\s+[`"]?\w+[`"]?\s+FOREIGN\s+KEY\s*\([^)]+\)\s*REFERENCES\s+[`"]?(\w+)[`"]?',
        re.IGNORECASE
    )

    dependencies = {}
    current_table = None

    for line in ddl.split('\n'):
        # Find CREATE TABLE
        create_match = re.search(r'CREATE\s+TABLE\s+[`"]?(\w+)[`"]?', line, re.IGNORECASE)
        if create_match:
            current_table = create_match.group(1)
            if current_table not in dependencies:
                dependencies[current_table] = []

        # Find FOREIGN KEY
        if current_table:
            fk_match = fk_pattern.search(line)
            if fk_match:
                referenced_table = fk_match.group(1)
                if referenced_table != current_table:  # Avoid self-references
                    dependencies[current_table].append(referenced_table)

    return dependencies


def topological_sort(dependencies: Dict[str, List[str]]) -> List[str]:
    """
    Sort tables by FK dependencies (parent tables first)
    Uses Kahn's algorithm for topological sorting
    """
    # Build in-degree map (how many tables depend on this table)
    in_degree = {table: 0 for table in dependencies}

    for table, refs in dependencies.items():
        for ref in refs:
            if ref in in_degree:
                in_degree[table] += 1

    # Start with tables that have no dependencies
    queue = [table for table, degree in in_degree.items() if degree == 0]
    result = []

    while queue:
        table = queue.pop(0)
        result.append(table)

        # Remove this table from dependencies
        for other_table, refs in dependencies.items():
            if table in refs:
                in_degree[other_table] -= 1
                if in_degree[other_table] == 0:
                    queue.append(other_table)

    # If we couldn't sort all tables, there are circular dependencies
    if len(result) != len(dependencies):
        # Add remaining tables at the end
        remaining = [t for t in dependencies if t not in result]
        result.extend(remaining)

    return result


def get_fk_ordered_tables(ddl: str) -> List[Dict]:
    """
    Get tables ordered by FK dependencies with metadata
    Returns: [
        {
            'name': 'table_name',
            'depends_on': ['parent1', 'parent2'],
            'level': 0  # Dependency level (0 = no deps, 1 = depends on level 0, etc.)
        }
    ]
    """
    dependencies = extract_foreign_keys(ddl)
    ordered_tables = topological_sort(dependencies)

    # Calculate dependency levels
    result = []
    table_levels = {}

    for table in ordered_tables:
        # Level = max(parent levels) + 1
        deps = dependencies.get(table, [])
        if not deps:
            level = 0
        else:
            parent_levels = [table_levels.get(d, 0) for d in deps if d in table_levels]
            level = max(parent_levels) + 1 if parent_levels else 0

        table_levels[table] = level

        result.append({
            'name': table,
            'depends_on': deps,
            'level': level
        })

    return result


def simple_table_match(source_table: str, target_tables: List[str]) -> str:
    """
    Simple name-based table matching
    Returns the best matching target table name
    """
    source_lower = source_table.lower()

    # Try exact match first
    for target in target_tables:
        if target.lower() == source_lower:
            return target

    # Try partial match
    for target in target_tables:
        if source_lower in target.lower() or target.lower() in source_lower:
            return target

    # No match
    return None
