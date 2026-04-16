#!/usr/bin/env python3
"""
Test script for all AI endpoints
"""

import requests
import json
import time

def test_ai_endpoints():
    """Test all AI endpoints with sample data"""
    
    # Test data
    test_data = {
        'role': 'MAIN_ADMIN',
        'question': 'Generate comprehensive system insights',
        'context_items': [
            {
                'scope': 'system overview',
                'totalHospitals': 5,
                'activeHospitals': 3,
                'totalAdmins': 10,
                'activeAdmins': 8,
                'hospitalsByRegion': {
                    'Nairobi': 2,
                    'Mombasa': 1,
                    'Kisumu': 2
                }
            }
        ]
    }
    
    # Test endpoints
    endpoints = [
        ('role-query', 'http://127.0.0.1:8000/ai/role-query'),
        ('smart-notifications', 'http://127.0.0.1:8000/ai/smart-notifications'),
        ('automated-reports', 'http://127.0.0.1:8000/ai/automated-reports'),
        ('pattern-recognition', 'http://127.0.0.1:8000/ai/pattern-recognition'),
        ('predictive-analytics', 'http://127.0.0.1:8000/ai/predictive-analytics'),
        ('security-monitoring', 'http://127.0.0.1:8000/ai/security-monitoring'),
        ('patient-engagement', 'http://127.0.0.1:8000/ai/patient-engagement'),
        ('workflow-automation', 'http://127.0.0.1:8000/ai/workflow-automation'),
        ('comprehensive-insights', 'http://127.0.0.1:8000/ai/comprehensive-insights')
    ]
    
    print("Testing AI Endpoints...")
    print("=" * 60)
    
    results = {}
    
    for name, url in endpoints:
        print(f"\nTesting: {name.upper()}")
        print("-" * 40)
        
        try:
            start_time = time.time()
            response = requests.post(url, json=test_data, timeout=30)
            end_time = time.time()
            
            print(f"Status Code: {response.status_code}")
            print(f"Response Time: {end_time - start_time:.2f}s")
            
            if response.status_code == 200:
                data = response.json()
                keys = list(data.keys())
                print(f"Response Keys: {keys}")
                print(f"Response Length: {len(str(data))} characters")
                
                # Check if we have meaningful content
                for key in keys:
                    content = str(data[key])
                    if len(content) > 100:  # Check if there's substantial content
                        print(f"  {key}: {len(content)} chars - OK")
                    else:
                        print(f"  {key}: {len(content)} chars - SHORT")
                
                results[name] = "SUCCESS"
            else:
                print(f"Error Response: {response.text}")
                results[name] = f"ERROR_{response.status_code}"
                
        except requests.exceptions.Timeout:
            print("Request timed out")
            results[name] = "TIMEOUT"
        except requests.exceptions.ConnectionError:
            print("Connection error - is the server running?")
            results[name] = "CONNECTION_ERROR"
        except Exception as e:
            print(f"Exception: {str(e)}")
            results[name] = f"EXCEPTION: {str(e)[:50]}"
    
    print("\n" + "=" * 60)
    print("SUMMARY:")
    print("-" * 40)
    
    for name, result in results.items():
        status = "PASS" if result == "SUCCESS" else "FAIL"
        print(f"{name:20} {result:15} {status}")
    
    success_count = sum(1 for r in results.values() if r == "SUCCESS")
    print(f"\nOverall: {success_count}/{len(endpoints)} endpoints working")
    
    return results

if __name__ == "__main__":
    test_ai_endpoints()
