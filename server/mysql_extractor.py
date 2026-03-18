import mysql.connector
from mysql.connector import Error
import re

class MySQLExtractor:
    def __init__(self, host, user, password, database, port=3306):
        self.host = host
        self.user = user
        self.password = password
        self.database = database
        self.port = port
        self.connection = None

    def connect(self):
        try:
            self.connection = mysql.connector.connect(
                host=self.host,
                user=self.user,
                password=self.password,
                database=self.database,
                port=self.port
            )
            if self.connection.is_connected():
                return True
        except Error as e:
            print(f"Error connecting to MySQL: {e}")
            return False
        return False

    def disconnect(self):
        if self.connection and self.connection.is_connected():
            self.connection.close()

    def get_tables(self):
        cursor = self.connection.cursor()
        cursor.execute("SHOW TABLES")
        tables = [row[0] for row in cursor.fetchall()]
        cursor.close()
        return tables

    def get_table_ddl(self, table_name):
        cursor = self.connection.cursor()
        cursor.execute(f"SHOW CREATE TABLE `{table_name}`")
        result = cursor.fetchone()
        cursor.close()
        if result:
            return result[1] + ";"
        return ""

    def get_table_dependencies(self):
        """
        Retrieves foreign key dependencies from information_schema.
        Returns a dict: {table_name: [referenced_table_names]}
        """
        cursor = self.connection.cursor()
        query = """
            SELECT 
                TABLE_NAME, 
                REFERENCED_TABLE_NAME 
            FROM 
                information_schema.KEY_COLUMN_USAGE 
            WHERE 
                TABLE_SCHEMA = %s AND 
                REFERENCED_TABLE_NAME IS NOT NULL
        """
        cursor.execute(query, (self.database,))
        rows = cursor.fetchall()
        
        dependencies = {}
        # Initialize with all tables to ensure they are present even if no FKs
        tables = self.get_tables()
        for t in tables:
            dependencies[t] = []
            
        for table, referenced_table in rows:
            if table in dependencies and referenced_table != table:
                if referenced_table not in dependencies[table]:
                    dependencies[table].append(referenced_table)
        
        cursor.close()
        return dependencies

    def get_ordered_tables(self):
        """
        Performs a topological sort on tables based on dependencies.
        Returns: {
            "ordered": ["table1", "table2"],
            "levels": {"table1": 0, "table2": 1},
            "dependencies": {"table2": ["table1"]}
        }
        """
        deps = self.get_table_dependencies()
        
        # Build in-degree map
        in_degree = {table: 0 for table in deps}
        for table, refs in deps.items():
            for ref in refs:
                # We want parent tables (in-degree 0 in reverse sense)
                # But topological sort usually puts independent things first.
                # In DB migration, independent (parent) tables must come first.
                # So a dependency 'table' -> 'referenced_table' means 'referenced_table'
                # must be migrated BEFORE 'table'.
                pass

        # Correct topological sort for migration:
        # A table is "ready" when all its dependencies are already in the 'result' list.
        result = []
        ready = [t for t, r in deps.items() if not r]
        
        levels = {t: 0 for t in ready}
        
        processed = set(ready)
        remaining = set(deps.keys()) - processed
        
        while ready:
            current = ready.pop(0)
            result.append(current)
            
            # Find tables that depend on 'current'
            for table in list(remaining):
                # If all dependencies of 'table' are processed, it's ready
                if all(d in processed for d in deps[table]):
                    ready.append(table)
                    processed.add(table)
                    remaining.remove(table)
                    # Level = max(parent levels) + 1
                    parent_levels = [levels[d] for d in deps[table]]
                    levels[table] = max(parent_levels) + 1 if parent_levels else 0

        # Add any tables involved in circular dependencies at the end
        if remaining:
            for t in remaining:
                levels[t] = 99 # High level for cycles
                result.append(t)
                
        return {
            "ordered": result,
            "levels": levels,
            "dependencies": deps
        }

    def get_table_data_as_inserts(self, table_name, limit=1000):
        """
        Fetches data from a table and formats it as INSERT INTO statements.
        We limit to 1000 rows by default to avoid huge memory usage, 
        though for production we might want to stream this.
        """
        cursor = self.connection.cursor(dictionary=True)
        cursor.execute(f"SELECT * FROM `{table_name}` LIMIT {limit}")
        rows = cursor.fetchall()
        
        if not rows:
            cursor.close()
            return ""
            
        columns = rows[0].keys()
        col_names = ", ".join([f"`{c}`" for c in columns])
        
        insert_statements = []
        
        # Group by 100 rows per INSERT statement for efficiency
        batch_size = 100
        for i in range(0, len(rows), batch_size):
            batch = rows[i:i+batch_size]
            values_list = []
            for row in batch:
                vals = []
                for col in columns:
                    val = row[col]
                    if val is None:
                        vals.append("NULL")
                    elif isinstance(val, (int, float)):
                        vals.append(str(val))
                    else:
                        # Escape single quotes
                        escaped = str(val).replace("'", "''")
                        vals.append(f"'{escaped}'")
                values_list.append(f"({', '.join(vals)})")
            
            stmt = f"INSERT INTO `{table_name}` ({col_names}) VALUES {', '.join(values_list)};"
            insert_statements.append(stmt)
            
        cursor.close()
        return "\n".join(insert_statements)

    def extract_all(self, limit_per_table=1000):
        """
        Extracts entire database as a SQL dump string.
        """
        if not self.connect():
            return ""
            
        output = []
        output.append(f"-- MySQL dump extracted from {self.host}/{self.database}")
        output.append(f"CREATE DATABASE IF NOT EXISTS `{self.database}`;\nUSE `{self.database}`;")
        
        tables = self.get_tables()
        for table in tables:
            print(f"Extracting table: {table}")
            ddl = self.get_table_ddl(table)
            data = self.get_table_data_as_inserts(table, limit=limit_per_table)
            output.append(ddl)
            if data:
                output.append(data)
            output.append("")
            
        self.disconnect()
        return "\n".join(output)

if __name__ == "__main__":
    # Test
    # extractor = MySQLExtractor('localhost', 'root', 'password', 'test_db')
    # print(extractor.extract_all())
    pass
