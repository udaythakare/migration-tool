import google.generativeai as genai
import json
import os

def load_credentials(filepath):
    with open(filepath, 'r') as f:
        return json.load(f)

try:
    creds = load_credentials("credentials.json")
    api_key = creds.get("google_api_key")
    print(f"Loaded API Key: {api_key[:5]}...{api_key[-5:]}")

    genai.configure(api_key=api_key)
    model = genai.GenerativeModel('gemini-1.5-flash')
    
    print("\nSending test prompt to models/gemini-2.0-flash...")
    try:
        model = genai.GenerativeModel('models/gemini-2.0-flash')
        response = model.generate_content("Hello")
        print(f"Response object: {response}")
        print(f"Response text: {response.text}")
    except Exception as e:
        print(f"Generation Error: {e}")

except Exception as e:
    print(f"Setup Error: {e}")
