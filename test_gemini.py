#!/usr/bin/env python3
"""
Test Gemini API directly
"""

import os
from dotenv import load_dotenv
import google.generativeai as genai

# Load environment variables
load_dotenv()

def test_gemini_api():
    """Test Gemini API directly"""
    
    api_key = os.getenv("GEMINI_API_KEY")
    print(f"API Key found: {'Yes' if api_key else 'No'}")
    print(f"API Key length: {len(api_key) if api_key else 0}")
    
    if not api_key:
        print("ERROR: GEMINI_API_KEY not found in environment")
        return False
    
    try:
        # Configure the API
        genai.configure(api_key=api_key)
        
        # Test with a simple prompt
        model = genai.GenerativeModel('gemini-2.0-flash')
        response = model.generate_content("Hello, can you respond with just 'API working'?")
        
        print(f"Response: {response.text}")
        print("Gemini API test: SUCCESS")
        return True
        
    except Exception as e:
        print(f"Gemini API test failed: {str(e)}")
        return False

if __name__ == "__main__":
    test_gemini_api()
