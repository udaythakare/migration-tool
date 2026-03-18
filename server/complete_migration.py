"""
Complete Hybrid Migration System
Handles: Algorithm mapping -> AI validation -> Safe execution order -> Data migration
"""
import json
import time
from typing import Dict, List, Optional
from hybrid_mapper import HybridMapper
from connect_vps import load_credentials, get_database_schema
from data_parser import generate_migration_sql
from main import parse_ddl_to_dict
from mysql_extractor import MySQLExtractor
import paramiko
import tempfile
import os

class CompleteMigration:
    def __init__(self, credentials_path: str = "credentials.json"):
        """Initialize migration system"""
        self.creds = load_credentials(credentials_path)
        self.gemini_api_key = self.creds.get('gemini_api_key')

        if not self.gemini_api_key or self.gemini_api_key == "your_gemini_api_key_here":
            raise ValueError("Gemini API key not configured in credentials.json")

        self.mapper = HybridMapper(api_key=self.gemini_api_key)
        print("[INFO] Hybrid Migration System initialized (Algorithm + AI)")

    def analyze_schemas(self, legacy_ddl: str, target_db: str) -> Dict:
        """
        Step 1: Hybrid analysis - Algorithm + AI validation
        Returns: Complete migration plan
        """
        print("\n" + "="*60)
        print("STEP 1: HYBRID SCHEMA ANALYSIS")
        print("="*60)

        # Get target schema from VPS
        print(f"\nFetching target schema from VPS database: {target_db}...")

        # Connect to VPS
        client = paramiko.SSHClient()
        client.set_missing_host_key_policy(paramiko.AutoAddPolicy())

        connect_kwargs = {
            'hostname': self.creds['hostname'],
            'username': self.creds['username'],
            'port': self.creds.get('port', 22)
        }
        if self.creds.get('password'):
            connect_kwargs['password'] = self.creds['password']

        client.connect(**connect_kwargs)

        # Get schema
        target_ddl = get_database_schema(client, target_db, self.creds.get('sudo_password'))

        client.close()

        # Use hybrid mapper: Algorithm + AI
        plan = self.mapper.create_migration_plan(legacy_ddl, target_ddl)

        mapped_count = len([m for m in plan['mappings'].values() if m.get('target_table')])
        total_count = len(plan['mappings'])

        print(f"\n✓ Hybrid mapping complete:")
        print(f"  - Mapped: {mapped_count}/{total_count} tables")
        print(f"  - Execution order: {len(plan['execution_order'])} tables")

        return {
            'source_schema': plan['source_schema'],
            'target_schema': plan['target_schema'],
            'mappings': plan['mappings'],
            'migration_order': plan['execution_order'],
            'validation': plan.get('validation', {}),
            'legacy_ddl': legacy_ddl,
            'target_db': target_db
        }

    def fetch_source_schema_from_db(self, source_info: Dict) -> str:
        """
        Connects to MySQL source and returns the full DDL.
        """
        print(f"\nConnecting to source MySQL database: {source_info.get('database')}...")
        extractor = MySQLExtractor(
            host=source_info.get('host', 'localhost'),
            port=source_info.get('port', 3306),
            user=source_info.get('user', 'root'),
            password=source_info.get('password', ''),
            database=source_info.get('database')
        )
        
        if not extractor.connect():
            raise ConnectionError("Failed to connect to source MySQL database")
            
        try:
            tables = extractor.get_tables()
            ddl_list = []
            for table in tables:
                ddl = extractor.get_table_ddl(table)
                ddl_list.append(ddl)
            return "\n\n".join(ddl_list)
        finally:
            extractor.disconnect()

    def fetch_source_data_from_db(self, source_info: Dict, table_name: Optional[str] = None) -> str:
        """
        Connects to MySQL source and returns data as INSERT statements.
        """
        extractor = MySQLExtractor(
            host=source_info.get('host', 'localhost'),
            port=source_info.get('port', 3306),
            user=source_info.get('user', 'root'),
            password=source_info.get('password', ''),
            database=source_info.get('database')
        )
        
        if not extractor.connect():
            raise ConnectionError("Failed to connect to source MySQL database")
            
        try:
            if table_name:
                return extractor.get_table_data_as_inserts(table_name)
            else:
                return extractor.extract_all()
        finally:
            extractor.disconnect()

    def preview_migration_plan(self, plan: Dict):
        """Display the migration plan for user review"""
        print("\n" + "="*60)
        print("MIGRATION PLAN PREVIEW")
        print("="*60)

        mappings = plan['mappings']
        order = plan['migration_order']

        print(f"\nTotal tables to migrate: {len(order)}")
        print(f"\nMigration Order (Parent tables first):\n")

        for i, source_table in enumerate(order, 1):
            mapping = mappings[source_table]
            target_table = mapping.get('target_table')
            confidence = mapping.get('confidence', 0)
            col_count = len(mapping.get('column_mapping', {}))

            print(f"{i:3d}. {source_table:40s} -> {target_table:40s}")
            print(f"     Confidence: {confidence:.2f} | Columns: {col_count}")

        # Show unmapped tables
        unmapped = [t for t, m in mappings.items() if not m.get('target_table')]
        if unmapped:
            print(f"\n⚠️  Unmapped tables (will be skipped): {len(unmapped)}")
            for table in unmapped[:5]:  # Show first 5
                print(f"   - {table}")
            if len(unmapped) > 5:
                print(f"   ... and {len(unmapped)-5} more")

    def execute_migration(self, plan: Dict, enable_validation: bool = True) -> Dict:
        """
        Step 2: Execute the migration in correct order
        Returns: Migration results with statistics
        """
        print("\n" + "="*60)
        print("STEP 2: EXECUTING MIGRATION")
        print("="*60)

        results = {
            'total_tables': len(plan['migration_order']),
            'successful': 0,
            'failed': 0,
            'skipped': 0,
            'table_results': [],
            'total_rows_inserted': 0,
            'total_conflicts': 0
        }

        for i, source_table in enumerate(plan['migration_order'], 1):
            mapping = plan['mappings'][source_table]
            target_table = mapping.get('target_table')
            col_mapping = mapping.get('column_mapping', {})

            print(f"\n[{i}/{results['total_tables']}] Migrating: {source_table} -> {target_table}")

            if not target_table:
                print(f"  ⚠️  Skipped: No target table mapping")
                results['skipped'] += 1
                continue

            try:
                # Convert column mapping to format expected by generate_migration_sql
                mapping_dict = {}
                for src_col, tgt_col in col_mapping.items():
                    mapping_dict[f"{source_table}.{src_col}"] = f"{target_table}.{tgt_col}"

                # Generate migration SQL
                legacy_structure = plan['source_schema']['tables']
                
                # Use live data if source_db info is available
                legacy_content = plan['legacy_ddl']
                if 'source_db' in self.creds:
                    print(f"  [INFO] Fetching live data for {source_table}...")
                    live_data = self.fetch_source_data_from_db(self.creds['source_db'], source_table)
                    legacy_content = plan['legacy_ddl'] + "\n\n" + live_data
                
                migration_sql = generate_migration_sql(
                    legacy_content,
                    mapping_dict,
                    legacy_structure,
                    filter_table=source_table,
                    enable_data_validation=enable_validation
                )

                # Debug: Check if SQL has any data
                insert_count = migration_sql.count('INSERT INTO')
                print(f"  [DEBUG] Generated {insert_count} INSERT statements")

                # Execute on VPS
                result = self._execute_on_vps(
                    migration_sql,
                    plan['target_db'],
                    source_table,
                    target_table
                )

                if result['status'] == 'success':
                    rows_msg = f"{result['rows_inserted']} rows processed"
                    if result['conflicts'] > 0:
                        rows_msg += f" ({result['conflicts']} merged with existing data)"
                    print(f"  ✓ Success: {rows_msg}")
                    results['successful'] += 1
                    results['total_rows_inserted'] += result['rows_inserted']
                    results['total_conflicts'] += result['conflicts']
                else:
                    print(f"  ✗ Failed: {result['error']}")
                    results['failed'] += 1

                results['table_results'].append({
                    'source_table': source_table,
                    'target_table': target_table,
                    'status': result['status'],
                    'rows_inserted': result.get('rows_inserted', 0),
                    'conflicts': result.get('conflicts', 0),
                    'error': result.get('error')
                })

            except Exception as e:
                print(f"  ✗ Exception: {e}")
                results['failed'] += 1
                results['table_results'].append({
                    'source_table': source_table,
                    'target_table': target_table,
                    'status': 'error',
                    'error': str(e)
                })

        return results

    def _execute_on_vps(self, migration_sql: str, target_db: str,
                       source_table: str, target_table: str) -> Dict:
        """Execute migration SQL on VPS and return results"""
        try:
            client = paramiko.SSHClient()
            client.set_missing_host_key_policy(paramiko.AutoAddPolicy())

            connect_kwargs = {
                'hostname': self.creds['hostname'],
                'username': self.creds['username'],
                'port': self.creds.get('port', 22)
            }
            if self.creds.get('password'):
                connect_kwargs['password'] = self.creds['password']

            client.connect(**connect_kwargs)

            # Create temp file
            with tempfile.NamedTemporaryFile(mode='w', delete=False, suffix='.sql', encoding='utf-8') as tmp:
                tmp.write(migration_sql)
                tmp_path = tmp.name

            # Upload
            sftp = client.open_sftp()
            remote_path = f"/tmp/migration_{source_table}_{int(time.time())}.sql"
            sftp.put(tmp_path, remote_path)
            sftp.close()

            # Execute with PGPASSWORD
            output_file = f"/tmp/output_{int(time.time())}.log"
            postgres_password = self.creds.get('postgres_password', '')

            if postgres_password:
                psql_cmd = f"PGPASSWORD='{postgres_password}' psql -U postgres -h localhost -v ON_ERROR_STOP=1 -d {target_db} -f {remote_path} > {output_file} 2>&1; echo $? >> {output_file}"
            else:
                psql_cmd = f"echo {self.creds['sudo_password']} | sudo -S -u postgres psql -v ON_ERROR_STOP=1 -d {target_db} -f {remote_path} > {output_file} 2>&1; echo $? >> {output_file}"

            stdin, stdout, stderr = client.exec_command(psql_cmd, get_pty=True)
            stdout.read()

            # Read output
            stdin, stdout, stderr = client.exec_command(f"cat {output_file}")
            output = stdout.read().decode()

            # Debug: Show postgres output
            print(f"  [DEBUG] Postgres output (first 500 chars):")
            print(f"  {output[:500]}")

            # Parse results
            lines = output.strip().split('\n')
            exit_code = 0
            try:
                exit_code = int(lines[-1])
                psql_output = '\n'.join(lines[:-1])
            except:
                psql_output = output

            # Count rows processed (inserted + updated)
            rows_inserted = 0
            rows_updated = 0
            conflicts = 0

            import re
            for line in psql_output.split('\n'):
                # Count actual INSERTs: "INSERT 0 5" means 5 rows inserted
                insert_match = re.search(r'INSERT 0 (\d+)', line)
                if insert_match:
                    count = int(insert_match.group(1))
                    if count > 0:
                        rows_inserted += count

                # Count UPDATEs (from ON CONFLICT DO UPDATE)
                update_match = re.search(r'UPDATE (\d+)', line)
                if update_match:
                    rows_updated += int(update_match.group(1))

                # Count conflicts (for reporting)
                if 'conflict' in line.lower():
                    conflicts += 1

            # Total rows processed = inserts + updates
            total_processed = rows_inserted + rows_updated

            # Cleanup
            client.exec_command(f"rm {remote_path} {output_file}")
            client.close()
            os.unlink(tmp_path)

            if exit_code == 0:
                return {
                    'status': 'success',
                    'rows_inserted': total_processed,  # Total rows processed (inserts + updates)
                    'rows_updated': rows_updated,      # How many were updates
                    'conflicts': conflicts
                }
            else:
                return {
                    'status': 'error',
                    'error': psql_output[-500:]  # Last 500 chars
                }

        except Exception as e:
            return {
                'status': 'error',
                'error': str(e)
            }

    def print_summary(self, results: Dict):
        """Print migration summary"""
        print("\n" + "="*60)
        print("MIGRATION SUMMARY")
        print("="*60)

        print(f"\nTotal Tables: {results['total_tables']}")
        print(f"✓ Successful: {results['successful']}")
        print(f"✗ Failed: {results['failed']}")
        print(f"⊘ Skipped: {results['skipped']}")

        print(f"\nData Statistics:")
        print(f"  Total rows inserted: {results['total_rows_inserted']}")
        print(f"  Total conflicts: {results['total_conflicts']}")

        if results['failed'] > 0:
            print(f"\n⚠️  Failed Tables:")
            for result in results['table_results']:
                if result['status'] == 'error':
                    print(f"  - {result['source_table']} -> {result['target_table']}")
                    print(f"    Error: {result['error'][:100]}")

        success_rate = (results['successful'] / results['total_tables'] * 100) if results['total_tables'] > 0 else 0
        print(f"\n{'='*60}")
        print(f"SUCCESS RATE: {success_rate:.1f}%")
        print(f"{'='*60}")


def migrate_database(legacy_sql_file: str, target_db: str, auto_execute: bool = False):
    """
    Main function to migrate a database

    Args:
        legacy_sql_file: Path to legacy SQL file OR 'db' to use source_db in credentials
        target_db: Target database name on VPS
        auto_execute: If False, shows preview and asks for confirmation
    """
    print("\n" + "="*60)
    print("COMPLETE DATABASE MIGRATION")
    print("="*60)
    print(f"Source: {legacy_sql_file}")
    print(f"Target: {target_db}")
    print("="*60)

    # Initialize migration system
    migration = CompleteMigration()

    # Get legacy DDL
    if legacy_sql_file.lower() == 'db':
        if 'source_db' not in migration.creds:
            print("Error: 'source_db' not configured in credentials.json")
            return
        legacy_ddl = migration.fetch_source_schema_from_db(migration.creds['source_db'])
    else:
        # Read legacy SQL file
        with open(legacy_sql_file, 'r', encoding='utf-8') as f:
            legacy_ddl = f.read()

    # Step 1: Analyze and create plan
    plan = migration.analyze_schemas(legacy_ddl, target_db)

    # Preview plan
    migration.preview_migration_plan(plan)

    # Ask for confirmation unless auto_execute
    if not auto_execute:
        print("\n" + "="*60)
        response = input("Proceed with migration? (yes/no): ").strip().lower()
        if response != 'yes':
            print("Migration cancelled by user.")
            return

    # Step 2: Execute migration
    results = migration.execute_migration(plan, enable_validation=True)

    # Step 3: Print summary
    migration.print_summary(results)

    return results


if __name__ == "__main__":
    import sys

    if len(sys.argv) < 2:
        print("Usage: python complete_migration.py <legacy_sql_file> <target_db> [--auto]")
        print("\nExample:")
        print("  python complete_migration.py lagacy.sql at_db1")
        print("  python complete_migration.py lagacy.sql at_db1 --auto")
        sys.exit(1)

    legacy_file = sys.argv[1]
    target_db = sys.argv[2] if len(sys.argv) > 2 else "at_db1"
    auto_execute = "--auto" in sys.argv

    migrate_database(legacy_file, target_db, auto_execute)
