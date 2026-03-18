import re

def parse_ddl_to_dict(ddl_text):
    schema_dict = {}
    # Current Regex
    table_pattern = re.compile(r"CREATE\s+TABLE\s+[`\"]?(\w+)[`\"]?\s*\((.*?)\)[^;]*;", re.DOTALL | re.IGNORECASE)
    
    matches = table_pattern.findall(ddl_text)
    print(f"Found {len(matches)} tables.")
    
    for table_name, body in matches:
        print(f"Parsing table: {table_name}")
        columns = []
        lines = body.split('\n')
        for line in lines:
            line = line.strip()
            if not line: continue
            if line.upper().startswith("PRIMARY KEY"): continue
            if line.upper().startswith("KEY"): continue
            if line.upper().startswith("CONSTRAINT"): continue
            if line.upper().startswith(")"): continue
            if line.startswith("--"): continue # Ignore comments
            if line.startswith("#"): continue # Ignore comments
            
            # Extract column name
            col_match = re.match(r"^[`\"]?(\w+)[`\"]?", line)
            if col_match:
                columns.append(col_match.group(1))
        
        schema_dict[table_name] = columns
        print(f"  Columns: {columns}")
        
    return schema_dict

# Test Cases
sql_samples = [
    """
    CREATE TABLE `simple_table` (
      `id` int(11) NOT NULL,
      `name` varchar(255) DEFAULT NULL
    );
    """,
    """
    CREATE TABLE IF NOT EXISTS `complex_table` (
      `id` int(11) NOT NULL AUTO_INCREMENT,
      `description` text,
      PRIMARY KEY (`id`),
      KEY `idx_desc` (`description`(255))
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8;
    """,
    """
    -- Some comment
    CREATE TABLE "mixed_quotes" (
        "col1" int,
        col2 varchar(50) -- inline comment
    );
    """
]

for i, sql in enumerate(sql_samples):
    print(f"\n--- Test Case {i+1} ---")
    result = parse_ddl_to_dict(sql)
    if not result:
        print("FAILED to parse.")
