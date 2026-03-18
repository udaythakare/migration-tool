import requests

url = "http://localhost:8000/api/parse-legacy-schema"
files = {'file': ('test.sql', """
-- This is a comment
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL
);

INSERT INTO users (username) VALUES ('test');

ALTER TABLE users ADD COLUMN email VARCHAR(100);

/* Another comment */
CREATE INDEX idx_username ON users(username);
""")}

response = requests.post(url, files=files)
print(response.json())
