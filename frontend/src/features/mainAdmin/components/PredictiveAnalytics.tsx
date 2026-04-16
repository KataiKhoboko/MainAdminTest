import React, { useState, useEffect } from "react";
import { TrendingUp, Brain, AlertTriangle, Target, RefreshCw, Loader2, BarChart3, Calendar } from "lucide-react";

interface PredictiveAnalyticsProps {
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
  userRole: string;
}

interface Prediction {
  type: string;
  forecast: string;
  confidence: string;
  factors?: string;
  recommendations?: string;
  impact?: string;
  drivers?: string;
  actionItems?: string;
  businessImpact?: string;
  indicators?: string;
  strategicActions?: string;
  systemImpact?: string;
  patterns?: string;
  preparation?: string;
  operationalImpact?: string;
  riskFactors?: string;
  mitigation?: string;
  patientSafety?: string;
}

const PredictiveAnalytics: React.FC<PredictiveAnalyticsProps> = ({
  hospitals,
  admins,
  userRole,
}) => {
  const [predictions, setPredictions] = useState<Prediction[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [lastAnalyzed, setLastAnalyzed] = useState<Date | null>(null);
  const [timeHorizon, setTimeHorizon] = useState<"short" | "medium" | "long">("medium");

  const generatePredictions = async () => {
    setLoading(true);
    setError("");
    setPredictions([]);

    try {
      const contextItems = [
        {
          scope: "system overview",
          totalHospitals: hospitals.length,
          activeHospitals: hospitals.filter(h => h.status === "ACTIVE").length,
          inactiveHospitals: hospitals.filter(h => h.status === "DISABLED").length,
          totalAdmins: admins.length,
          activeAdmins: admins.filter(a => a.status === "ACTIVE").length,
          inactiveAdmins: admins.filter(a => a.status === "DISABLED").length,
          hospitalsByRegion: hospitals.reduce((acc, h) => {
            const region = h.districtCode || "Unknown";
            acc[region] = (acc[region] || 0) + 1;
            return acc;
          }, {} as Record<string, number>),
          timeHorizon: timeHorizon,
          analysisDate: new Date().toISOString(),
          predictiveModel: "advanced-ai-forecasting-v2.0",
        }
      ];

      const response = await fetch("http://127.0.0.1:8000/ai/predictive-analytics", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          role: userRole.toUpperCase(),
          context_items: contextItems,
        }),
      });

      const data = await response.json();
      if (!response.ok) {
        if (response.status === 503) {
          throw new Error("AI service is temporarily experiencing high demand. Please try again in a moment.");
        } else {
          throw new Error(data.detail || "Failed to generate predictive analytics.");
        }
      }

      // Parse the AI response into structured predictions
      const parsedPredictions = parsePredictions(data.predictions);
      setPredictions(parsedPredictions);
      setLastAnalyzed(new Date());
    } catch (e: any) {
      console.error("PREDICTIVE ANALYTICS ERROR:", e);
      setError(e?.message || "Failed to generate predictive analytics.");
    } finally {
      setLoading(false);
    }
  };

  const parsePredictions = (aiResponse: string): Prediction[] => {
    const predictions: Prediction[] = [];
    
    // Simple parsing logic - in production, this would be more sophisticated
    const sections = aiResponse.split(/\d+\.\s*PREDICTION TYPE:/i);
    
    sections.forEach((section, index) => {
      if (section.trim()) {
        const typeMatch = section.match(/\[([^\]]+)\]/i);
        const forecastMatch = section.match(/FORECAST:\s*([^\n]+)/i);
        const confidenceMatch = section.match(/CONFIDENCE:\s*([^\n]+)/i);
        const factorsMatch = section.match(/FACTORS:\s*([^\n]+)/i);
        const recommendationsMatch = section.match(/RECOMMENDATIONS:\s*([^\n]+)/i);
        
        if (typeMatch && forecastMatch && confidenceMatch) {
          predictions.push({
            type: typeMatch[1].trim(),
            forecast: forecastMatch[1].trim(),
            confidence: confidenceMatch[1].trim(),
            factors: factorsMatch?.[1]?.trim(),
            recommendations: recommendationsMatch?.[1]?.trim(),
          });
        }
      }
    });

    return predictions.slice(0, 5); // Limit to 5 predictions
  };

  useEffect(() => {
    generatePredictions();
  }, [timeHorizon, hospitals, admins, userRole]);

  const getPredictionIcon = (type: string) => {
    if (type.includes("OUTCOME") || type.includes("CLINICAL")) {
      return <Brain size={16} style={{ color: "#8b5cf6" }} />;
    } else if (type.includes("OPERATIONAL") || type.includes("RESOURCE")) {
      return <BarChart3 size={16} style={{ color: "#3b82f6" }} />;
    } else if (type.includes("FINANCIAL") || type.includes("GROWTH")) {
      return <TrendingUp size={16} style={{ color: "#10b981" }} />;
    } else if (type.includes("RISK") || type.includes("STRATEGIC")) {
      return <AlertTriangle size={16} style={{ color: "#f59e0b" }} />;
    } else {
      return <Target size={16} style={{ color: "#6b7280" }} />;
    }
  };

  const getConfidenceColor = (confidence: string) => {
    if (confidence.includes("High")) {
      return "#10b981";
    } else if (confidence.includes("Medium")) {
      return "#f59e0b";
    } else if (confidence.includes("Low")) {
      return "#ef4444";
    }
    return "#6b7280";
  };

  const getPredictionColor = (type: string) => {
    if (type.includes("OUTCOME") || type.includes("CLINICAL")) {
      return "#f3f0ff";
    } else if (type.includes("OPERATIONAL") || type.includes("RESOURCE")) {
      return "#eff6ff";
    } else if (type.includes("FINANCIAL") || type.includes("GROWTH")) {
      return "#f0fdf4";
    } else if (type.includes("RISK") || type.includes("STRATEGIC")) {
      return "#fffbeb";
    } else {
      return "#f9fafb";
    }
  };

  const getPredictionBorderColor = (type: string) => {
    if (type.includes("OUTCOME") || type.includes("CLINICAL")) {
      return "#d8b4fe";
    } else if (type.includes("OPERATIONAL") || type.includes("RESOURCE")) {
      return "#bfdbfe";
    } else if (type.includes("FINANCIAL") || type.includes("GROWTH")) {
      return "#bbf7d0";
    } else if (type.includes("RISK") || type.includes("STRATEGIC")) {
      return "#fed7aa";
    } else {
      return "#e5e7eb";
    }
  };

  if (loading && predictions.length === 0) {
    return (
      <div style={styles.container}>
        <div style={styles.header}>
          <div style={styles.titleSection}>
            <Brain size={20} style={styles.titleIcon} />
            <div>
              <div style={styles.title}>Predictive Analytics</div>
              <div style={styles.subtitle}>AI-powered health trend forecasting</div>
            </div>
          </div>
        </div>
        <div style={styles.loadingContainer}>
          <Brain size={32} style={styles.loadingIcon} />
          <div style={styles.loadingText}>
            Analyzing trends and generating predictions...
          </div>
          <div style={styles.loadingSubtext}>
            AI is forecasting future trends and outcomes
          </div>
        </div>
      </div>
    );
  }

  return (
    <div style={styles.container}>
      <div style={styles.header}>
        <div style={styles.titleSection}>
          <Brain size={20} style={styles.titleIcon} />
          <div>
            <div style={styles.title}>Predictive Analytics</div>
            <div style={styles.subtitle}>AI-powered health trend forecasting</div>
          </div>
        </div>
        <div style={styles.headerActions}>
          <div style={styles.timeHorizonSelector}>
            <label style={styles.timeHorizonLabel}>Time Horizon:</label>
            <select
              style={styles.timeHorizonSelect}
              value={timeHorizon}
              onChange={(e) => setTimeHorizon(e.target.value as "short" | "medium" | "long")}
              disabled={loading}
            >
              <option value="short">Short-term (3 months)</option>
              <option value="medium">Medium-term (6 months)</option>
              <option value="long">Long-term (12 months)</option>
            </select>
          </div>
          <button
            style={styles.analyzeButton}
            onClick={generatePredictions}
            disabled={loading}
          >
            {loading ? (
              <Loader2 size={16} style={styles.loadingIcon} />
            ) : (
              <RefreshCw size={16} style={styles.refreshIcon} />
            )}
            {loading ? "Analyzing..." : "Re-analyze"}
          </button>
        </div>
      </div>

      {error && (
        <div style={styles.errorSection}>
          <AlertTriangle size={16} style={styles.errorIcon} />
          {error}
        </div>
      )}

      {predictions.length === 0 && !loading ? (
        <div style={styles.emptyState}>
          <Brain size={48} style={styles.emptyIcon} />
          <div style={styles.emptyTitle}>No predictions available</div>
          <div style={styles.emptyDescription}>
            Not enough historical data available for accurate predictions. Check back as more data accumulates.
          </div>
        </div>
      ) : (
        <div style={styles.predictionsList}>
          {predictions.map((prediction, index) => (
            <div
              key={index}
              style={{
                ...styles.predictionCard,
                background: getPredictionColor(prediction.type),
                borderColor: getPredictionBorderColor(prediction.type),
              }}
            >
              <div style={styles.predictionHeader}>
                <div style={styles.predictionType}>
                  {getPredictionIcon(prediction.type)}
                  <span style={styles.typeText}>{prediction.type}</span>
                </div>
                <div style={styles.confidenceBadge}>
                  <span style={{ ...styles.confidenceText, color: getConfidenceColor(prediction.confidence) }}>
                    {prediction.confidence}
                  </span>
                </div>
              </div>
              
              <div style={styles.predictionForecast}>
                <div style={styles.forecastLabel}>Forecast:</div>
                <div style={styles.forecastText}>{prediction.forecast}</div>
              </div>
              
              {prediction.factors && (
                <div style={styles.predictionSection}>
                  <div style={styles.sectionLabel}>Key Factors:</div>
                  <div style={styles.sectionContent}>{prediction.factors}</div>
                </div>
              )}
              
              {prediction.recommendations && (
                <div style={styles.predictionSection}>
                  <div style={styles.sectionLabel}>Recommendations:</div>
                  <div style={styles.sectionContent}>{prediction.recommendations}</div>
                </div>
              )}
            </div>
          ))}
        </div>
      )}

      <div style={styles.footer}>
        <div style={styles.footerText}>
          Predictive analytics use historical data and AI algorithms to forecast future trends and outcomes. 
          Accuracy improves with more data over time.
        </div>
        {lastAnalyzed && (
          <div style={styles.lastAnalyzed}>
            Last analyzed: {lastAnalyzed.toLocaleString()}
          </div>
        )}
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
    display: "flex",
    justifyContent: "space-between",
    alignItems: "center",
    marginBottom: 20,
    flexWrap: "wrap",
    gap: 16,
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
  headerActions: {
    display: "flex",
    alignItems: "center",
    gap: 12,
    flexWrap: "wrap",
  },
  timeHorizonSelector: {
    display: "flex",
    alignItems: "center",
    gap: 8,
  },
  timeHorizonLabel: {
    fontSize: 14,
    color: "#374151",
    fontWeight: 500,
  },
  timeHorizonSelect: {
    padding: "6px 12px",
    border: "1px solid #d1d5db",
    borderRadius: 6,
    fontSize: 14,
    background: "white",
    color: "#374151",
  },
  analyzeButton: {
    display: "flex",
    alignItems: "center",
    gap: 6,
    padding: "8px 16px",
    border: "1px solid #d1d5db",
    borderRadius: 6,
    background: "white",
    color: "#64748b",
    fontSize: 14,
    cursor: "pointer",
    transition: "all 0.2s ease",
  },
  refreshIcon: {
    color: "var(--primary, #4a90e2)",
  },
  loadingIcon: {
    color: "var(--primary, #4a90e2)",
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
  loadingContainer: {
    display: "flex",
    flexDirection: "column",
    alignItems: "center",
    padding: 60,
  },
  loadingText: {
    fontSize: 16,
    color: "#374151",
    marginBottom: 8,
  },
  loadingSubtext: {
    fontSize: 14,
    color: "#64748b",
  },
  emptyState: {
    display: "flex",
    flexDirection: "column",
    alignItems: "center",
    padding: 60,
  },
  emptyIcon: {
    color: "#64748b",
    marginBottom: 16,
  },
  emptyTitle: {
    fontSize: 16,
    fontWeight: 600,
    color: "#1e293b",
    marginBottom: 8,
  },
  emptyDescription: {
    fontSize: 14,
    color: "#64748b",
    textAlign: "center",
  },
  predictionsList: {
    display: "flex",
    flexDirection: "column",
    gap: 16,
  },
  predictionCard: {
    padding: 20,
    borderRadius: 8,
    border: "1px solid",
    transition: "all 0.2s ease",
  },
  predictionHeader: {
    display: "flex",
    justifyContent: "space-between",
    alignItems: "center",
    marginBottom: 16,
  },
  predictionType: {
    display: "flex",
    alignItems: "center",
    gap: 6,
    padding: "6px 12px",
    borderRadius: 6,
    background: "white",
    fontSize: 12,
    fontWeight: 600,
    flexShrink: 0,
  },
  typeText: {
    fontSize: 12,
    fontWeight: 600,
  },
  confidenceBadge: {
    padding: "4px 8px",
    borderRadius: 4,
    background: "white",
    fontSize: 12,
    fontWeight: 600,
  },
  confidenceText: {
    fontSize: 12,
    fontWeight: 600,
  },
  predictionForecast: {
    marginBottom: 16,
  },
  forecastLabel: {
    fontSize: 13,
    fontWeight: 600,
    color: "#374151",
    marginBottom: 4,
  },
  forecastText: {
    fontSize: 15,
    color: "#1f2937",
    fontWeight: 500,
    lineHeight: 1.4,
  },
  predictionSection: {
    marginBottom: 12,
  },
  sectionLabel: {
    fontSize: 13,
    fontWeight: 600,
    color: "#374151",
    marginBottom: 4,
  },
  sectionContent: {
    fontSize: 14,
    color: "#4b5563",
    lineHeight: 1.5,
  },
  footer: {
    marginTop: 20,
    paddingTop: 16,
    borderTop: "1px solid #e5eaf2",
  },
  footerText: {
    fontSize: 12,
    color: "#64748b",
    marginBottom: 8,
  },
  lastAnalyzed: {
    fontSize: 11,
    color: "#9ca3af",
    textAlign: "right",
  },
};

export default PredictiveAnalytics;
