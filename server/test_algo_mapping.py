import requests
import json

url = "http://localhost:8000/api/map-schema"

legacy_sql = """
CREATE TABLE users (
    id INT,
    full_name VARCHAR(100),
    email_address VARCHAR(100),
    created_at DATETIME
);

CREATE TABLE orders (
    order_id INT,
    user_id INT,
    total DECIMAL(10,2)
);
"""

target_sql = """
CREATE TABLE app_users (
    user_id INT,
    name VARCHAR(100),
    email VARCHAR(100),
    joined_at DATETIME
);

CREATE TABLE app_orders (
    id INT,
    uid INT,
    amount DECIMAL(10,2)
);
"""

payload = {
    "legacy_schema": legacy_sql,
    "target_schema": target_sql
}

try:
    print("Sending request to /api/map-schema...")
    response = requests.post(url, json=payload)
    
    if response.status_code == 200:
        data = response.json()
        mapping = json.loads(data["mapping"])
        print("\nMapping Result:")
        print(json.dumps(mapping, indent=2))
    else:
        print(f"Error: {response.status_code}")
        print(response.text)
        
except Exception as e:
    print(f"Request failed: {e}")
