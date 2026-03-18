def group_mapping_by_table(mapping):
    grouped = {}
    if not mapping:
        return grouped
    
    for legacy_key, target_key in mapping.items():
        # legacy_key is "Table.Column"
        if '.' in legacy_key:
            legacy_table, legacy_col = legacy_key.split('.', 1)
        else:
            legacy_table = "UNKNOWN_TABLE"
            legacy_col = legacy_key
            
        if legacy_table not in grouped:
            grouped[legacy_table] = {
                "targetTable": None,
                "columns": []
            }
            
        target_col = None
        if target_key:
            if '.' in target_key:
                parts = target_key.split('.')
                if len(parts) == 2:
                    grouped[legacy_table]["targetTable"] = parts[0]
                    target_col = parts[1]
                else:
                     # Handle case with multiple dots or weird format if needed
                     grouped[legacy_table]["targetTable"] = parts[0]
                     target_col = ".".join(parts[1:])
            else:
                target_col = target_key
        
        grouped[legacy_table]["columns"].append({
            "legacy": legacy_col,
            "target": target_col
        })
        
    return grouped

# Test Data
mapping = {
  "guarantee_material.guarantee_material_id": "guarantee_material.guarantee_material_id",
  "guarantee_material.mod_quot_id": "guarantee_material.mod_quot_id",
  "handover_data_detail.id": "handover_data_detail.id",
  "handover_data_detail.job_id": None,
  "simple_col": "target_table.col"
}

import json
print(json.dumps(group_mapping_by_table(mapping), indent=2))
