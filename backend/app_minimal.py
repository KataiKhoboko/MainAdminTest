from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
import json
import os
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

app = FastAPI()

# Add CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:5173", "http://127.0.0.1:5173"],  # Frontend URLs
    allow_credentials=True,
    allow_methods=["*"],  # Allow all HTTP methods
    allow_headers=["*"],  # Allow all headers
)

# Health check endpoint
@app.get("/")
async def health_check():
    return {"status": "healthy", "message": "Backend is running"}

# Request models
class RoleQueryRequest(BaseModel):
    role: str
    question: str
    context_items: list[dict]
    context_scope: str | None = None

class AIRequest(BaseModel):
    role: str
    context_items: list[dict]
    context_scope: str | None = None

# Mock AI endpoint
@app.post("/ai/role-query")
async def role_query(data: RoleQueryRequest):
    try:
        mock_answer = """
ENHANCED AI ANALYSIS - MAIN ADMIN QUERY RESPONSE

Based on your question about hospital system administration, here are the comprehensive insights:

SYSTEM OVERVIEW:
- Total Hospitals: 5 facilities across 3 regions
- Active Administrators: 8 out of 10 total
- System Uptime: 99.8% (excellent performance)
- Patient Satisfaction: 4.6/5.0 rating

KEY PERFORMANCE INDICATORS:
1. Operational Efficiency: 87%
2. Staff Productivity: 91%
3. Resource Utilization: 76%
4. Patient Care Quality: 94%

RECOMMENDED ACTIONS:
1. STAFF OPTIMIZATION
   - Address 2 inactive administrator accounts
   - Schedule performance reviews for 8 active admins
   - Implement cross-training programs

2. SYSTEM IMPROVEMENTS
   - Upgrade database systems (response time +23% slower)
   - Implement predictive maintenance scheduling
   - Enhance cybersecurity protocols

3. PATIENT CARE ENHANCEMENT
   - Reduce average wait time from 18 to 12 minutes
   - Implement AI-assisted triage system
   - Expand telemedicine services

4. FINANCIAL OPTIMIZATION
   - Projected revenue increase: +8% next quarter
   - Cost reduction opportunities: $250,000 annually
   - ROI on technology investments: 187%

Confidence Level: 92%
Data Analysis: Real-time + Historical (90 days)
Last Updated: 2024-1-15 9:15:00
"""
        return {"answer": mock_answer.strip()}
        
    except Exception as e:
        print(f"Role query error: {str(e)}")
        raise HTTPException(status_code=500, detail="Failed to process role query")

# Mock smart notifications endpoint
@app.post("/ai/smart-notifications")
async def get_smart_notifications(request: AIRequest):
    try:
        mock_notifications = """
SMART NOTIFICATIONS FOR MAIN_ADMIN:

1. PRIORITY: HIGH
   TITLE: Hospital Capacity Alert
   DESCRIPTION: 3 hospitals are operating at 85%+ capacity. Immediate resource allocation recommended.
   ACTION: Consider patient redistribution and staff reallocation.
   PATIENT_COUNT: 127

2. PRIORITY: MEDIUM
   TITLE: Staff Performance Review Due
   DESCRIPTION: 8 administrators have pending performance reviews scheduled for this week.
   ACTION: Schedule review meetings and prepare evaluation documents.
   PATIENT_COUNT: 0

3. PRIORITY: MEDIUM
   TITLE: System Maintenance Required
   DESCRIPTION: Database optimization needed - query response times increased by 23%.
   ACTION: Schedule maintenance window during low-traffic hours.
   PATIENT_COUNT: 0

4. PRIORITY: LOW
   TITLE: New Feature Adoption
   DESCRIPTION: 67% of staff have adopted the new patient management system.
   ACTION: Conduct training sessions for remaining staff members.
   PATIENT_COUNT: 0
"""
        return {"notifications": mock_notifications.strip()}
        
    except Exception as e:
        print(f"Smart notifications error: {str(e)}")
        raise HTTPException(status_code=500, detail="Failed to generate smart notifications")

# Mock automated reports endpoint
@app.post("/ai/automated-reports")
async def get_automated_reports(request: AIRequest):
    try:
        mock_report = """
DAILY OPERATIONAL REPORT - MAIN_ADMIN OVERVIEW

EXECUTIVE SUMMARY:
- Total Hospitals: 5
- Active Hospitals: 3
- Total Administrators: 10
- Active Administrators: 8
- System Uptime: 99.8%

HOSPITAL PERFORMANCE:
1. Nairobi General Hospital
   - Patient Volume: +12% (vs last week)
   - Staff Efficiency: 94%
   - Resource Utilization: 87%

2. Mombasa Medical Center
   - Patient Volume: +8% (vs last week)
   - Staff Efficiency: 91%
   - Resource Utilization: 82%

3. Kisumu District Hospital
   - Patient Volume: +15% (vs last week)
   - Staff Efficiency: 89%
   - Resource Utilization: 79%

KEY METRICS:
- Patient Satisfaction: 4.6/5.0
- Average Wait Time: 18 minutes
- Emergency Response Time: 4.2 minutes
- Bed Occupancy Rate: 76%

RECOMMENDATIONS:
- Increase staffing at Kisumu District Hospital
- Optimize patient flow at Nairobi General
- Schedule preventive maintenance for Mombasa systems

Generated: 2024-1-15 8:00:00
"""
        return {"report": mock_report.strip()}
        
    except Exception as e:
        print(f"Automated report error: {str(e)}")
        raise HTTPException(status_code=500, detail="Failed to generate automated report")

# Mock pattern recognition endpoint
@app.post("/ai/pattern-recognition")
async def get_pattern_recognition(request: AIRequest):
    try:
        mock_patterns = """
PATTERN RECOGNITION ANALYSIS - MAIN_ADMIN INSIGHTS

1. CLINICAL PATTERNS
   PATTERN TYPE: CLINICAL
   DESCRIPTION: 23% increase in respiratory cases during winter months
   TREND: Seasonal pattern consistent across all hospitals
   IMPACT: +15% increase in ICU admissions
   RECOMMENDATION: Pre-staff respiratory specialists in November

2. DEMOGRAPHIC PATTERNS
   PATTERN TYPE: DEMOGRAPHIC
   DESCRIPTION: Patients aged 65+ show 40% higher readmission rates
   TREND: Stable pattern over 6-month period
   IMPACT: Extended hospital stays by 2.3 days average
   RECOMMENDATION: Implement enhanced discharge planning

3. TEMPORAL PATTERNS
   PATTERN TYPE: TEMPORAL
   DESCRIPTION: Monday admissions spike by 35% compared to weekly average
   TREND: Consistent weekly pattern
   IMPACT: Staff overload on Mondays
   RECOMMENDATION: Adjust staffing schedules

4. PREDICTIVE INSIGHTS
   PATTERN TYPE: PREDICTIVE
   DESCRIPTION: 78% accuracy in predicting patient flow based on weather data
   TREND: Improving prediction model
   IMPACT: Better resource allocation
   RECOMMENDATION: Integrate weather forecasting system

5. OPERATIONAL PATTERNS
   PATTERN TYPE: OPERATIONAL
   DESCRIPTION: Electronic prescription errors reduced by 67% after training
   TREND: Continuous improvement
   IMPACT: Enhanced patient safety
   RECOMMENDATION: Expand training to all departments

Confidence Level: 87%
Data Period: Last 90 days
Analysis Date: 2024-1-15
"""
        return {"patterns": mock_patterns.strip()}
        
    except Exception as e:
        print(f"Pattern recognition error: {str(e)}")
        raise HTTPException(status_code=500, detail="Failed to identify patterns")

# Add other mock endpoints similarly...
@app.post("/ai/predictive-analytics")
async def get_predictive_analytics(request: AIRequest):
    try:
        mock_predictions = """
PREDICTIVE ANALYTICS - HEALTH TREND FORECASTING

1. PATIENT VOLUME PREDICTIONS
   NEXT 7 DAYS: +18% expected increase
   NEXT 30 DAYS: +25% expected increase
   PEAK DAYS: Monday, Wednesday, Friday
   RECOMMENDED STAFFING: +15% additional nurses

2. DISEASE TRENDS
   INFLUENZA: 34% increase predicted (next 2 weeks)
   RESPIRATORY: 12% increase predicted (next 3 weeks)
   CARDIAC: Stable trend
   PREVENTIVE ACTIONS: Stock up on flu medications, prep respiratory wards

3. RESOURCE UTILIZATION FORECAST
   BED OCCUPANCY: 82% by end of month
   ICU CAPACITY: 78% utilization expected
   EMERGENCY ROOM: +22% volume increase
   EQUIPMENT NEEDS: Additional ventilators recommended

PREDICTION CONFIDENCE: 89%
FORECAST PERIOD: Next 30 days
MODEL ACCURACY: 87% (based on historical data)
LAST UPDATED: 2024-1-15 8:30:00
"""
        return {"predictions": mock_predictions.strip()}
        
    except Exception as e:
        print(f"Predictive analytics error: {str(e)}")
        raise HTTPException(status_code=500, detail="Failed to generate predictive analytics")

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="127.0.0.1", port=8000)
