import re

def parse_ddl_to_dict(ddl_text):
    schema_dict = {}
    # Regex matches: CREATE TABLE [IF NOT EXISTS] [schema.]table ( ... ) [options];
    table_pattern = re.compile(r"CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?(?:[`\"]?\w+[`\"]?\.)?[`\"]?(\w+)[`\"]?\s*\((.*?)\)[^;]*;", re.DOTALL | re.IGNORECASE)
    
    matches = table_pattern.findall(ddl_text)
    print(f"Found {len(matches)} tables.")
    
    for table_name, body in matches:
        columns = []
        lines = body.split('\n')
        for line in lines:
            line = line.strip()
            if not line: continue
            if line.upper().startswith("PRIMARY KEY"): continue
            if line.upper().startswith("KEY"): continue
            if line.upper().startswith("CONSTRAINT"): continue
            if line.upper().startswith("UNIQUE KEY"): continue
            if line.upper().startswith("FULLTEXT KEY"): continue
            if line.upper().startswith(")"): continue
            if line.startswith("--"): continue
            if line.startswith("#"): continue
            
            # Extract column name
            col_match = re.match(r"^[`\"]?(\w+)[`\"]?", line)
            if col_match:
                columns.append(col_match.group(1))
        
        schema_dict[table_name] = columns
        print(f"Table '{table_name}': {len(columns)} cols -> {columns[:3]}...")
        
    return schema_dict

sql = """
CREATE TABLE `tbl_site` (
  `site_id` int(11) NOT NULL AUTO_INCREMENT,
  `site_name` varchar(255) DEFAULT NULL,
  `address` text,
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
"""

parse_ddl_to_dict(sql)
