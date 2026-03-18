import requests
import json

url = "http://localhost:8000/api/map-schema"
payload = {
    "legacy_schema": "CREATE TABLE users (id INT, name TEXT);",
    "target_schema": "CREATE TABLE app_users (user_id INT, full_name TEXT);"
}

try:
    response = requests.post(url, json=payload)
    print(f"Status Code: {response.status_code}")
    print(f"Response Body: {response.text}")
except Exception as e:
    print(f"Request failed: {e}")
