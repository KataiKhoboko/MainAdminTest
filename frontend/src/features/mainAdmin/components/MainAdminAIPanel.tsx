import React, { useState } from "react";
import { Send, Loader2, Bot, AlertCircle, TrendingUp, Users, Activity } from "lucide-react";

interface MainAdminAIPanelProps {
  hospitals: Array<{
    id: string;
    name: string;
    status: string;
    location: string;
    districtCode: string;
  }>;
  admins: Array<{
    id: string;
    fullName: string;
    email: string;
    hospitalName: string;
    status: string;
  }>;
}

const MainAdminAIPanel: React.FC<MainAdminAIPanelProps> = ({
  hospitals,
  admins,
}) => {
  const [aiQuestion, setAiQuestion] = useState("");
  const [aiAnswer, setAiAnswer] = useState("");
  const [askingAi, setAskingAi] = useState(false);
  const [error, setError] = useState("");
  const [showSuggestions, setShowSuggestions] = useState(false);

  const smartQuerySuggestions = [
    "Compare hospital performance by region",
    "Show admin distribution across hospitals",
    "Which hospitals need intervention?",
    "Predict resource needs for next quarter",
    "Analyze hospital activation trends",
    "Compare admin efficiency scores",
    "Show hospitals by patient capacity",
    "Identify understaffed hospitals"
  ];

  const askMainAdminAI = async () => {
    if (!aiQuestion.trim()) {
      setError("Enter a question for the AI assistant.");
      return;
    }

    setAskingAi(true);
    setError("");
    setAiAnswer("");

    try {
      // Prepare comprehensive context for Main Admin
      const contextItems = [
        {
          scope: "cross-hospital overview",
          hospitals: hospitals.map(h => ({
            id: h.id,
            name: h.name,
            status: h.status,
            location: h.location,
            districtCode: h.districtCode
          })),
          totalHospitals: hospitals.length,
          activeHospitals: hospitals.filter(h => h.status === "ACTIVE").length,
          inactiveHospitals: hospitals.filter(h => h.status === "INACTIVE").length,
        },
        {
          scope: "hospital admins overview",
          admins: admins.map(a => ({
            fullName: a.fullName,
            hospitalName: a.hospitalName,
            status: a.status
          })),
          totalAdmins: admins.length,
          activeAdmins: admins.filter(a => a.status === "ACTIVE").length,
          inactiveAdmins: admins.filter(a => a.status === "DISABLED").length,
        }
      ];

      const response = await fetch("http://127.0.0.1:8000/ai/role-query", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          role: "MAIN_ADMIN",
          context_scope: "cross-hospital system administration",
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
          throw new Error(data.detail || "Failed to ask main admin AI assistant.");
        }
      }

      setAiAnswer(data.answer || "No answer returned.");
    } catch (e: any) {
      console.error("MAIN ADMIN AI QUERY ERROR:", e);
      setError(e?.message || "Failed to ask main admin AI assistant.");
    } finally {
      setAskingAi(false);
    }
  };

  const suggestedQuestions = [
    {
      icon: <TrendingUp size={16} />,
      text: "Compare hospital performance by region and size",
      category: "Analytics"
    },
    {
      icon: <Users size={16} />,
      text: "Which hospitals show declining admin efficiency?",
      category: "Operations"
    },
    {
      icon: <Activity size={16} />,
      text: "Predict resource needs for next quarter",
      category: "Planning"
    },
    {
      icon: <AlertCircle size={16} />,
      text: "Identify hospitals needing intervention based on metrics",
      category: "Alerts"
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
            <div style={styles.title}>Main Admin AI Assistant</div>
            <div style={styles.subtitle}>Cross-hospital insights and system administration</div>
          </div>
        </div>
      </div>

      <div style={styles.statsSection}>
        <div style={styles.statCard}>
          <div style={styles.statValue}>{hospitals.length}</div>
          <div style={styles.statLabel}>Total Hospitals</div>
        </div>
        <div style={styles.statCard}>
          <div style={styles.statValue}>{admins.length}</div>
          <div style={styles.statLabel}>Total Admins</div>
        </div>
        <div style={styles.statCard}>
          <div style={styles.statValue}>
            {hospitals.filter(h => h.status === "ACTIVE").length}
          </div>
          <div style={styles.statLabel}>Active Hospitals</div>
        </div>
      </div>

      <div style={styles.questionSection}>
        <div style={styles.sectionTitle}>Ask about your hospital system</div>
        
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
          <div style={styles.inputWrapper}>
            <textarea
              style={styles.questionInput}
              placeholder="Ask complex questions about your hospital system... (e.g., 'Compare hospital performance by region and size', 'Which hospitals show declining admin efficiency?', 'Predict resource needs for next quarter')"
              value={aiQuestion}
              onChange={(e) => {
                setAiQuestion(e.target.value);
                setShowSuggestions(e.target.value.length > 2);
              }}
              onFocus={() => setShowSuggestions(aiQuestion.length > 2)}
              onBlur={() => setTimeout(() => setShowSuggestions(false), 200)}
              disabled={askingAi}
              rows={3}
            />
            {showSuggestions && (
              <div style={styles.suggestionsDropdown}>
                {smartQuerySuggestions
                  .filter(suggestion => 
                    suggestion.toLowerCase().includes(aiQuestion.toLowerCase())
                  )
                  .slice(0, 5)
                  .map((suggestion, index) => (
                    <div
                      key={index}
                      style={styles.suggestionItem}
                      onClick={() => {
                        setAiQuestion(suggestion);
                        setShowSuggestions(false);
                      }}
                    >
                      {suggestion}
                    </div>
                  ))}
              </div>
            )}
          </div>
          <button
            style={{
              ...styles.askButton,
              ...(askingAi ? styles.askButtonDisabled : {}),
              ...(aiQuestion.trim() && !askingAi ? styles.askButtonActive : {}),
            }}
            onClick={askMainAdminAI}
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
                  askMainAdminAI();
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
          <div style={styles.exampleItem}>"Compare hospital performance metrics across all regions"</div>
          <div style={styles.exampleItem}>"Which hospitals have the highest admin-to-patient ratios?"</div>
          <div style={styles.exampleItem}>"Show trends in hospital activation rates over the past 6 months"</div>
          <div style={styles.exampleItem}>"Identify hospitals with declining staff efficiency scores"</div>
          <div style={styles.exampleItem}>"Predict which hospitals will need additional resources next quarter"</div>
          <div style={styles.exampleItem}>"Analyze admin workload distribution by hospital size and location"</div>
          <div style={styles.exampleItem}>"Which hospitals show the best patient satisfaction trends?"</div>
          <div style={styles.exampleItem}>"Compare operational costs between active and inactive hospitals"</div>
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
  inputWrapper: {
    flex: 1,
    position: "relative",
  },
  suggestionsDropdown: {
    position: "absolute",
    top: "100%",
    left: 0,
    right: 0,
    background: "white",
    border: "1px solid #d1d5db",
    borderRadius: 8,
    boxShadow: "0 4px 6px -1px rgba(0, 0, 0, 0.1)",
    zIndex: 1000,
    maxHeight: 200,
    overflowY: "auto",
  },
  suggestionItem: {
    padding: "10px 12px",
    cursor: "pointer",
    fontSize: 14,
    color: "#374151",
    borderBottom: "1px solid #f3f4f6",
    transition: "background-color 0.2s ease",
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

export default MainAdminAIPanel;
