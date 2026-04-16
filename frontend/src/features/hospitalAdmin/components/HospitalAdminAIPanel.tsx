import React, { useState } from "react";
import { Send, Loader2, Bot, AlertCircle, Users, Building, TrendingUp, Calendar, Activity } from "lucide-react";

interface HospitalAdminAIPanelProps {
  patients: Array<{
    fullName: string;
    sex: string;
    age: number;
    status: string;
    hospitalName: string;
    createdAt: string;
    registeredBy: string;
  }>;
  workers: Array<{
    fullName: string;
    role: string;
    department: string;
    status: string;
    hospitalName: string;
    createdAt: string;
  }>;
  hospitalInfo: {
    name: string;
    id: string;
    location: string;
    districtCode: string;
    status: string;
  };
  adminId: string;
}

const HospitalAdminAIPanel: React.FC<HospitalAdminAIPanelProps> = ({
  patients,
  workers,
  hospitalInfo,
  adminId,
}) => {
  const [aiQuestion, setAiQuestion] = useState("");
  const [aiAnswer, setAiAnswer] = useState("");
  const [askingAi, setAskingAi] = useState(false);
  const [error, setError] = useState("");

  const askHospitalAdminAI = async () => {
    if (!aiQuestion.trim()) {
      setError("Enter a question for the AI assistant.");
      return;
    }

    setAskingAi(true);
    setError("");
    setAiAnswer("");

    try {
      // Prepare comprehensive context for Hospital Admin
      const contextItems = [
        {
          scope: "hospital overview",
          hospitalName: hospitalInfo.name,
          hospitalId: hospitalInfo.id,
          location: hospitalInfo.location,
          districtCode: hospitalInfo.districtCode,
          status: hospitalInfo.status,
        },
        {
          scope: "patient demographics",
          totalPatients: patients.length,
          activePatients: patients.filter(p => p.status === "ACTIVE").length,
          inactivePatients: patients.filter(p => p.status === "DISABLED").length,
          malePatients: patients.filter(p => p.sex === "MALE").length,
          femalePatients: patients.filter(p => p.sex === "FEMALE").length,
          averageAge: patients.length > 0 ? Math.round(patients.reduce((sum, p) => sum + p.age, 0) / patients.length) : 0,
          ageGroups: {
            under18: patients.filter(p => p.age < 18).length,
            age18to35: patients.filter(p => p.age >= 18 && p.age <= 35).length,
            age36to50: patients.filter(p => p.age >= 36 && p.age <= 50).length,
            over50: patients.filter(p => p.age > 50).length,
          },
        },
        {
          scope: "workforce overview",
          totalWorkers: workers.length,
          activeWorkers: workers.filter(w => w.status === "ACTIVE").length,
          inactiveWorkers: workers.filter(w => w.status === "DISABLED").length,
          departments: [...new Set(workers.map(w => w.department))],
          roles: [...new Set(workers.map(w => w.role))],
        },
        {
          scope: "operational metrics",
          patientsPerWorker: workers.length > 0 ? Math.round(patients.length / workers.length * 10) / 10 : 0,
          registrationTrend: patients.length > 0 ? {
            thisMonth: patients.filter(p => {
              const regDate = new Date(p.createdAt);
              const now = new Date();
              return regDate.getMonth() === now.getMonth() && regDate.getFullYear() === now.getFullYear();
            }).length,
            lastMonth: patients.filter(p => {
              const regDate = new Date(p.createdAt);
              const now = new Date();
              const lastMonth = new Date(now.getFullYear(), now.getMonth() - 1);
              return regDate.getMonth() === lastMonth.getMonth() && regDate.getFullYear() === lastMonth.getFullYear();
            }).length,
          } : { thisMonth: 0, lastMonth: 0 },
        }
      ];

      const response = await fetch("http://127.0.0.1:8000/ai/role-query", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          role: "HOSPITAL_ADMIN",
          context_scope: `hospital admin scope for ${hospitalInfo.name}`,
          question: aiQuestion.trim(),
          context_items: contextItems,
        }),
      });

      const data = await response.json();
      if (!response.ok) {
        if (response.status === 503) {
          throw new Error("AI service is temporarily experiencing high demand. Please try again in a moment.");
        } else if (response.status === 429) {
          throw new Error("AI service rate limit exceeded. Please wait a moment and try again.");
        } else {
          throw new Error(data.detail || "Failed to ask hospital admin AI assistant.");
        }
      }

      setAiAnswer(data.answer || "No answer returned.");
    } catch (e: any) {
      console.error("HOSPITAL ADMIN AI QUERY ERROR:", e);
      setError(e?.message || "Failed to ask hospital admin AI assistant.");
    } finally {
      setAskingAi(false);
    }
  };

  const suggestedQuestions = [
    {
      icon: <Users size={16} />,
      text: "Show female patients under 25 registered this month",
      category: "Patients"
    },
    {
      icon: <Building size={16} />,
      text: "Compare department performance by patient outcomes",
      category: "Analytics"
    },
    {
      icon: <TrendingUp size={16} />,
      text: "Predict staffing needs based on patient volume trends",
      category: "Planning"
    },
    {
      icon: <Activity size={16} />,
      text: "Which departments are understaffed during peak hours?",
      category: "Operations"
    }
  ];

  const handleSuggestedQuestion = (question: string) => {
    setAiQuestion(question);
    setError("");
  };

  return (
    <div style={styles.container}>
      <div style={styles.header}>
        <div style={styles.titleSection}>
          <Bot size={20} style={styles.titleIcon} />
          <div>
            <div style={styles.title}>Hospital Admin AI Assistant</div>
            <div style={styles.subtitle}>Hospital operations and staff management insights</div>
          </div>
        </div>
      </div>

      <div style={styles.statsSection}>
        <div style={styles.statCard}>
          <div style={styles.statValue}>{patients.length}</div>
          <div style={styles.statLabel}>Total Patients</div>
        </div>
        <div style={styles.statCard}>
          <div style={styles.statValue}>{workers.length}</div>
          <div style={styles.statLabel}>Total Staff</div>
        </div>
        <div style={styles.statCard}>
          <div style={styles.statValue}>{workers.filter(w => w.status === "ACTIVE").length}</div>
          <div style={styles.statLabel}>Active Staff</div>
        </div>
      </div>

      <div style={styles.questionSection}>
        <div style={styles.sectionTitle}>Ask about hospital operations and staff</div>
        
        <div style={styles.suggestedQuestions}>
          {suggestedQuestions.map((suggestion, index) => (
            <button
              key={index}
              style={styles.suggestionButton}
              onClick={() => handleSuggestedQuestion(suggestion.text)}
            >
              <span style={styles.suggestionIcon}>{suggestion.icon}</span>
              <div>
                <div style={styles.suggestionText}>{suggestion.text}</div>
                <div style={styles.suggestionCategory}>{suggestion.category}</div>
              </div>
            </button>
          ))}
        </div>

        <div style={styles.inputSection}>
          <textarea
            style={styles.questionInput}
            placeholder="Ask about patients, staff, departments, or hospital operations... (e.g., 'How many female patients under 25?', 'Show staff by department', 'What's the patient age distribution?', 'Which departments are understaffed?')"
            value={aiQuestion}
            onChange={(e) => setAiQuestion(e.target.value)}
            disabled={askingAi}
            rows={3}
          />
          <button
            style={{
              ...styles.askButton,
              ...(askingAi ? styles.askButtonDisabled : {}),
              ...(aiQuestion.trim() && !askingAi ? styles.askButtonActive : {}),
            }}
            onClick={askHospitalAdminAI}
            disabled={askingAi || !aiQuestion.trim()}
          >
            {askingAi ? (
              <Loader2 size={16} style={styles.loadingIcon} />
            ) : (
              <Send size={16} />
            )}
            {askingAi ? "Thinking..." : "Ask AI"}
          </button>
        </div>
      </div>

      {error && (
        <div style={styles.errorSection}>
          <AlertCircle size={16} style={styles.errorIcon} />
          <div style={styles.errorContent}>
            <div>{error}</div>
            {(error.includes("high demand") || error.includes("rate limit")) && (
              <button
                style={styles.retryButton}
                onClick={() => {
                  setError("");
                  askHospitalAdminAI();
                }}
              >
                Retry Now
              </button>
            )}
          </div>
        </div>
      )}

      {aiAnswer && (
        <div style={styles.answerSection}>
          <div style={styles.answerHeader}>
            <Bot size={16} style={styles.answerIcon} />
            AI Response
          </div>
          <div style={styles.answerContent}>
            {aiAnswer.split('\n').map((paragraph, index) => (
              <div key={index} style={styles.answerParagraph}>
                {paragraph.trim() && (
                  <>
                    {paragraph.trim().startsWith(' ') ? paragraph.trim() : ` ${paragraph.trim()}`}
                  </>
                )}
              </div>
            ))}
          </div>
        </div>
      )}

      <div style={styles.examplesSection}>
        <div style={styles.examplesTitle}>Advanced natural language queries you can ask:</div>
        <div style={styles.examplesList}>
          <div style={styles.exampleItem}>"Show female patients under 25 with diabetes registered this month"</div>
          <div style={styles.exampleItem}>"Compare patient outcomes between different departments"</div>
          <div style={styles.exampleItem}>"Which age groups have the highest patient satisfaction scores?"</div>
          <div style={styles.exampleItem}>"Analyze staff-to-patient ratios by department and shift"</div>
          <div style={styles.exampleItem}>"Predict patient volume for next month based on historical trends"</div>
          <div style={styles.exampleItem}>"Show registration trends by gender and age group over time"</div>
          <div style={styles.exampleItem}>"Which departments have the longest wait times?"</div>
          <div style={styles.exampleItem}>"Compare staff performance metrics across all departments"</div>
        </div>
      </div>
    </div>
  );
};

const styles: Record<string, React.CSSProperties> = {
  container: {
    background: "white",
    borderRadius: 12,
    border: "1px solid #e5eaf2",
    padding: 20,
    marginBottom: 16,
  },
  header: {
    marginBottom: 20,
  },
  titleSection: {
    display: "flex",
    alignItems: "center",
    gap: 12,
  },
  titleIcon: {
    color: "var(--primary, #4a90e2)",
  },
  title: {
    fontSize: 18,
    fontWeight: 600,
    color: "#1e293b",
    margin: 0,
  },
  subtitle: {
    fontSize: 14,
    color: "#64748b",
    marginTop: 2,
  },
  statsSection: {
    display: "flex",
    gap: 16,
    marginBottom: 24,
  },
  statCard: {
    flex: 1,
    padding: 16,
    background: "#f8fafc",
    borderRadius: 8,
    textAlign: "center",
  },
  statValue: {
    fontSize: 24,
    fontWeight: 700,
    color: "#1e293b",
  },
  statLabel: {
    fontSize: 12,
    color: "#64748b",
    marginTop: 4,
  },
  questionSection: {
    marginBottom: 20,
  },
  sectionTitle: {
    fontSize: 16,
    fontWeight: 600,
    color: "#1e293b",
    marginBottom: 16,
  },
  suggestedQuestions: {
    display: "grid",
    gridTemplateColumns: "repeat(auto-fit, minmax(280px, 1fr))",
    gap: 12,
    marginBottom: 20,
  },
  suggestionButton: {
    display: "flex",
    alignItems: "center",
    gap: 12,
    padding: 12,
    border: "1px solid #e5eaf2",
    borderRadius: 8,
    background: "white",
    cursor: "pointer",
    transition: "all 0.2s ease",
    textAlign: "left",
  },
  suggestionIcon: {
    color: "var(--primary, #4a90e2)",
    flexShrink: 0,
  },
  suggestionText: {
    fontSize: 14,
    fontWeight: 500,
    color: "#1e293b",
    marginBottom: 2,
  },
  suggestionCategory: {
    fontSize: 12,
    color: "#64748b",
  },
  inputSection: {
    display: "flex",
    gap: 12,
    alignItems: "flex-end",
  },
  questionInput: {
    flex: 1,
    padding: 12,
    border: "1px solid #d1d5db",
    borderRadius: 8,
    fontSize: 14,
    resize: "vertical",
    minHeight: 80,
    fontFamily: "inherit",
  },
  askButton: {
    padding: "12px 20px",
    border: "1px solid #d1d5db",
    borderRadius: 8,
    background: "white",
    color: "#64748b",
    cursor: "pointer",
    fontSize: 14,
    fontWeight: 500,
    display: "flex",
    alignItems: "center",
    gap: 8,
    transition: "all 0.2s ease",
    height: "fit-content",
  },
  askButtonActive: {
    background: "var(--primary, #4a90e2)",
    color: "white",
    borderColor: "var(--primary, #4a90e2)",
  },
  askButtonDisabled: {
    opacity: 0.6,
    cursor: "not-allowed",
  },
  loadingIcon: {
    animation: "spin 1s linear infinite",
  },
  errorSection: {
    display: "flex",
    alignItems: "center",
    gap: 8,
    padding: 12,
    background: "#fef2f2",
    border: "1px solid #fecaca",
    borderRadius: 8,
    color: "#dc2626",
    fontSize: 14,
    marginBottom: 16,
  },
  errorIcon: {
    flexShrink: 0,
  },
  errorContent: {
    flex: 1,
  },
  retryButton: {
    marginTop: 8,
    padding: "6px 12px",
    background: "var(--primary, #4a90e2)",
    color: "white",
    border: "none",
    borderRadius: 4,
    fontSize: 12,
    cursor: "pointer",
    transition: "all 0.2s ease",
  },
  answerSection: {
    padding: 16,
    background: "#f0f9ff",
    border: "1px solid #bae6fd",
    borderRadius: 8,
    marginBottom: 16,
  },
  answerHeader: {
    display: "flex",
    alignItems: "center",
    gap: 8,
    fontSize: 14,
    fontWeight: 600,
    color: "#0284c7",
    marginBottom: 12,
  },
  answerIcon: {
    flexShrink: 0,
  },
  answerContent: {
    fontSize: 14,
    lineHeight: 1.6,
    color: "#0c4a6e",
  },
  answerParagraph: {
    marginBottom: 8,
  },
  examplesSection: {
    padding: 16,
    background: "#fafafa",
    borderRadius: 8,
  },
  examplesTitle: {
    fontSize: 14,
    fontWeight: 600,
    color: "#374151",
    marginBottom: 12,
  },
  examplesList: {
    display: "flex",
    flexDirection: "column",
    gap: 8,
  },
  exampleItem: {
    fontSize: 13,
    color: "#6b7280",
    fontStyle: "italic",
  },
};

export default HospitalAdminAIPanel;
