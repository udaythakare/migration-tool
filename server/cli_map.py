import argparse
import json
import re
import difflib
import os
import sys

# --- DDL Parser (Same as backend) ---
def parse_ddl_to_dict(ddl_text):
    schema_dict = {}
    statements = ddl_text.split(';')
    
    for stmt in statements:
        stmt = stmt.strip()
        if not stmt: continue
        
        create_match = re.search(r"CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?(?:[`\"]?\w+[`\"]?\.)?[`\"]?(\w+)[`\"]?", stmt, re.IGNORECASE)
        
        if create_match:
            table_name = create_match.group(1)
            start_idx = stmt.find('(')
            end_idx = stmt.rfind(')')
            
            if start_idx != -1 and end_idx != -1 and end_idx > start_idx:
                body = stmt[start_idx+1:end_idx]
                columns = []
                lines = body.split('\n')
                for line in lines:
                    line = line.strip()
                    if not line: continue
                    upper_line = line.upper()
                    if upper_line.startswith("PRIMARY KEY") or \
                       upper_line.startswith("KEY") or \
                       upper_line.startswith("CONSTRAINT") or \
                       upper_line.startswith("UNIQUE") or \
                       upper_line.startswith("FULLTEXT") or \
                       upper_line.startswith("FOREIGN KEY") or \
                       upper_line.startswith("CHECK") or \
                       upper_line.startswith(")"):
                        continue
                    if line.startswith("--") or line.startswith("#"): continue
                    
                    col_match = re.match(r"^[`\"]?(\w+)[`\"]?", line)
                    if col_match:
                        columns.append(col_match.group(1))
                
                schema_dict[table_name] = columns
        
    print(f"[DEBUG] Found {len(schema_dict)} tables in DDL.")
    return schema_dict

# --- Similarity Logic ---
def calculate_similarity(s1, s2):
    s1 = s1.lower()
    s2 = s2.lower()
    if s1 == s2: return 1.0
    if s1 in s2 or s2 in s1: return 0.9
    return difflib.SequenceMatcher(None, s1, s2).ratio()

# --- Main Logic ---
def main():
    parser = argparse.ArgumentParser(description="Map Legacy SQL schema to Target PostgreSQL schema.")
    parser.add_argument("--file", required=True, help="Path to legacy SQL file")
    parser.add_argument("--db", required=True, help="Target database name on VPS")
    args = parser.parse_args()

    # 1. Read Legacy File
    try:
        with open(args.file, "r", encoding="utf-8", errors="ignore") as f:
            legacy_sql = f.read()
        print(f"[INFO] Loaded legacy file: {args.file} ({len(legacy_sql)} bytes)")
    except Exception as e:
        print(f"[ERROR] Could not read file: {e}")
        return

    # 2. Fetch Target Schema (using existing connect_vps logic if possible, or mock for now)
    # To keep this CLI simple and standalone, we will try to import the project's modules.
    # We assume this script is run from g:\python\plan\server
    try:
        from connect_vps import load_credentials, connect_to_vps, get_database_schema
        import paramiko
        
        print(f"[INFO] Connecting to VPS to fetch schema for '{args.db}'...")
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
        target_sql = get_database_schema(client, args.db, creds.get('sudo_password'))
        client.close()
        print(f"[INFO] Fetched target schema ({len(target_sql)} bytes)")
        print(f"[DEBUG] Target SQL Snippet:\n{target_sql[:500]}\n...")
        
    except Exception as e:
        print(f"[ERROR] Failed to fetch target schema: {e}")
        return

    # 3. Parse Schemas
    print("[INFO] Parsing schemas...")
    legacy_dict = parse_ddl_to_dict(legacy_sql)
    target_dict = parse_ddl_to_dict(target_sql)
    
    if not legacy_dict:
        print("[WARNING] No tables found in Legacy SQL! Check the file format.")
    if not target_dict:
        print("[WARNING] No tables found in Target Database!")

    # 4. Map
    print("[INFO] Mapping...")
    mapping = {}
    TABLE_THRESHOLD = 0.6
    COLUMN_THRESHOLD = 0.6
    
    mapped_tables_count = 0
    
    for leg_table, leg_cols in legacy_dict.items():
        best_table_match = None
        best_table_score = 0
        
        for tgt_table in target_dict.keys():
            score = calculate_similarity(leg_table, tgt_table)
            if score > best_table_score:
                best_table_score = score
                best_table_match = tgt_table
        
        if best_table_score < TABLE_THRESHOLD:
            print(f"  [SKIP] Table '{leg_table}' (No match found)")
            continue
            
        mapped_tables_count += 1
        print(f"  [MATCH] Table '{leg_table}' -> '{best_table_match}' (Score: {best_table_score:.2f})")
        
        tgt_cols = target_dict[best_table_match]
        for leg_col in leg_cols:
            best_col_match = None
            best_col_score = 0
            for tgt_col in tgt_cols:
                score = calculate_similarity(leg_col, tgt_col)
                if score > best_col_score:
                    best_col_score = score
                    best_col_match = tgt_col
            
            final_target = best_col_match if best_col_score > COLUMN_THRESHOLD else None
            key = f"{leg_table}.{leg_col}"
            val = f"{best_table_match}.{final_target}" if final_target else None
            mapping[key] = val

    # 5. Output
    output_file = "mapping.json"
    with open(output_file, "w") as f:
        json.dump(mapping, f, indent=2)
        
    print(f"\n[SUCCESS] Mapping complete.")
    print(f"Mapped {mapped_tables_count} / {len(legacy_dict)} tables.")
    print(f"Results saved to: {os.path.abspath(output_file)}")

if __name__ == "__main__":
    main()
