import paramiko
import json
import os

def load_credentials(filepath):
    """Loads credentials from a JSON file."""
    try:
        with open(filepath, 'r') as f:
            return json.load(f)
    except FileNotFoundError:
        print(f"Error: Credentials file not found at {filepath}")
        return None
    except json.JSONDecodeError:
        print(f"Error: Invalid JSON in credentials file at {filepath}")
        return None

def connect_to_vps(credentials):
    """Connects to the VPS using paramiko."""
    hostname = credentials.get('hostname')
    username = credentials.get('username')
    password = credentials.get('password')
    port = credentials.get('port', 22)
    key_filename = credentials.get('key_filename')

    if not hostname or not username:
        print("Error: Hostname and username are required in credentials.")
        return

    client = paramiko.SSHClient()
    client.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    paramiko.util.log_to_file("paramiko.log")

    try:
        print(f"Connecting to {username}@{hostname}:{port}...")
        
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
        print("Successfully connected!")

        # Execute a test command
        stdin, stdout, stderr = client.exec_command('whoami')
        user = stdout.read().decode().strip()
        print(f"Authenticated as user: {user}")

        return list_postgres_databases(client, credentials.get('sudo_password'))

    except paramiko.AuthenticationException:
        print("Authentication failed. Please check your credentials.")
        return []
    except paramiko.SSHException as e:
        print(f"SSH connection failed: {e}")
        return []
    except Exception as e:
        print(f"An error occurred: {e}")
        return []
    finally:
        client.close()
        print("Connection closed.")

def list_postgres_databases(client, sudo_password):
    """
    Lists PostgreSQL databases using sudo -u postgres psql.

    Uses a machine-friendly query (no borders/headers) so the frontend only
    receives clean database names – this avoids ANSI/TTY escape junk showing
    up in the UI.
    """
    print("\nListing PostgreSQL databases...")

    # -A  : unaligned (no table formatting)
    # -t  : tuples only (no headers/footers)
    # This returns one database name per line.
    sql = "SELECT datname FROM pg_database WHERE datistemplate = false ORDER BY datname;"
    command = f"sudo -S -u postgres psql -At -c \"{sql}\""

    stdin, stdout, stderr = client.exec_command(command, get_pty=True)

    if sudo_password:
        stdin.write(sudo_password + '\n')
        stdin.flush()

    output = stdout.read().decode()
    error = stderr.read().decode()

    databases = []
    if output:
        # Split into lines and clean up; ignore empty lines and sudo prompts
        for line in output.splitlines():
            line = line.strip()
            if not line:
                continue
            if "[sudo] password for" in line:
                continue
            databases.append(line)

    if error:
        # Ignore the interactive sudo prompt warning, log anything else
        if "[sudo] password for" not in error:
            print(f"Error/Warning: {error}")

    # Deduplicate while preserving order
    return list(dict.fromkeys(databases))

    return "\n".join(cleaned_lines)

def get_database_schema(client, db_name, sudo_password):
    """Retrieves the schema of a specific database using pg_dump -s."""
    print(f"\nFetching schema for database: {db_name}...")
    # -s means schema only, no data
    command = f"sudo -S -u postgres pg_dump -s {db_name}"
    
    stdin, stdout, stderr = client.exec_command(command, get_pty=True)
    
    if sudo_password:
        stdin.write(sudo_password + '\n')
        stdin.flush()
    
    output = stdout.read().decode()
    error = stderr.read().decode()
    
    if error:
        if "[sudo] password for" not in error:
             print(f"Error/Warning: {error}")
    
    # Clean up output to remove sudo prompt if present in stdout (pty artifacts)
    lines = output.splitlines()
    cleaned_lines = []
    for line in lines:
        if "[sudo] password for" not in line:
            cleaned_lines.append(line)
            
    return "\n".join(cleaned_lines)

def get_fk_dependency_order(client, db_name, sudo_password):
    """
    Fetches the list of tables ordered by foreign key dependencies
    using a recursive CTE in PostgreSQL. 
    This allows us to know the safe order of migration (parent tables first).
    """
    print(f"Fetching FK dependency order for {db_name}...")
    
    # This query finds tables and their dependency level
    # 0 = no dependencies, 1 = depends on level 0, etc.
    sql = """
    WITH RECURSIVE fk_tree AS (
        -- Base case: tables with no foreign keys
        SELECT 
            t.relname AS table_name,
            0 AS level,
            ARRAY[]::text[] AS path,
            ARRAY[]::text[] AS depends_on
        FROM pg_class t
        JOIN pg_namespace n ON n.oid = t.relnamespace
        WHERE t.relkind = 'r' 
          AND n.nspname = 'public'
          AND NOT EXISTS (
              SELECT 1 FROM pg_constraint c 
              WHERE c.conrelid = t.oid AND c.contype = 'f'
          )
        
        UNION ALL
        
        -- Recursive step: tables that depend on already found tables
        SELECT 
            t.relname AS table_name,
            ft.level + 1,
            ft.path || ft.table_name,
            ARRAY(
                SELECT DISTINCT r.relname 
                FROM pg_constraint c
                JOIN pg_class r ON r.oid = c.confrelid
                WHERE c.conrelid = t.oid AND c.contype = 'f'
            )
        FROM pg_class t
        JOIN pg_namespace n ON n.oid = t.relnamespace
        JOIN pg_constraint c ON c.conrelid = t.oid
        JOIN pg_class r ON r.oid = c.confrelid
        JOIN fk_tree ft ON ft.table_name = r.relname
        WHERE t.relkind = 'r' 
          AND n.nspname = 'public'
          AND c.contype = 'f'
          AND t.relname != ALL(ft.path) -- Prevent infinite loops
    )
    SELECT table_name, MAX(level) as level, depends_on
    FROM fk_tree
    GROUP BY table_name, depends_on
    ORDER BY level ASC;
    """
    
    command = f"sudo -S -u postgres psql -At -d {db_name} -c \"{sql}\" --field-separator '|'"
    
    stdin, stdout, stderr = client.exec_command(command, get_pty=True)
    
    if sudo_password:
        stdin.write(sudo_password + '\n')
        stdin.flush()
        
    output = stdout.read().decode()
    
    fk_rows = []
    tables_ordered = []
    
    for line in output.splitlines():
        if not line or "[sudo] password for" in line:
            continue
        parts = line.split('|')
        if len(parts) >= 2:
            table = parts[0]
            level = int(parts[1])
            # Parse PG array format {table1,table2}
            deps_str = parts[2].strip('{}') if len(parts) > 2 else ""
            depends_on = [d.strip() for d in deps_str.split(',')] if deps_str else []
            
            fk_rows.append({
                "table": table,
                "level": level,
                "depends_on": depends_on
            })
            if table not in tables_ordered:
                tables_ordered.append(table)
                
    # Also add any tables that might have been missed (though query covers public schema)
    # This is a fallback
    return fk_rows, tables_ordered

if __name__ == "__main__":
    credentials_path = "credentials.json"
    # Ensure the path is absolute or correct relative to execution
    if not os.path.exists(credentials_path):
         # Try looking in the same directory as the script
         script_dir = os.path.dirname(os.path.abspath(__file__))
         credentials_path = os.path.join(script_dir, "credentials.json")

    creds = load_credentials(credentials_path)
    if creds:
        dbs = connect_to_vps(creds)
        print("Databases found:", dbs)
