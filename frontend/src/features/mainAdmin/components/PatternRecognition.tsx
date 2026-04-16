import React, { useState, useEffect } from "react";
import { Brain, TrendingUp, AlertTriangle, BarChart3, RefreshCw, Loader2, Target, Activity } from "lucide-react";

interface PatternRecognitionProps {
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

interface Pattern {
  type: string;
  description: string;
  evidence?: string;
  implications?: string;
  recommendations?: string;
  metrics?: string;
  scope?: string;
  timing?: string;
  frequency?: string;
  impact?: string;
}

const PatternRecognition: React.FC<PatternRecognitionProps> = ({
  hospitals,
  admins,
  userRole,
}) => {
  const [patterns, setPatterns] = useState<Pattern[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [lastAnalyzed, setLastAnalyzed] = useState<Date | null>(null);

  const analyzePatterns = async () => {
    setLoading(true);
    setError("");
    setPatterns([]);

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
          hospitalsByStatus: hospitals.reduce((acc, h) => {
            acc[h.status] = (acc[h.status] || 0) + 1;
            return acc;
          }, {} as Record<string, number>),
          adminDistribution: admins.reduce((acc, a) => {
            acc[a.hospitalName] = (acc[a.hospitalName] || 0) + 1;
            return acc;
          }, {} as Record<string, number>),
          analysisDate: new Date().toISOString(),
        }
      ];

      const response = await fetch("http://127.0.0.1:8000/ai/pattern-recognition", {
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
          throw new Error(data.detail || "Failed to analyze patterns.");
        }
      }

      // Parse the AI response into structured patterns
      const parsedPatterns = parsePatterns(data.patterns);
      setPatterns(parsedPatterns);
      setLastAnalyzed(new Date());
    } catch (e: any) {
      console.error("PATTERN RECOGNITION ERROR:", e);
      setError(e?.message || "Failed to analyze patterns.");
    } finally {
      setLoading(false);
    }
  };

  const parsePatterns = (aiResponse: string): Pattern[] => {
    const patterns: Pattern[] = [];
    
    // Simple parsing logic - in production, this would be more sophisticated
    const sections = aiResponse.split(/\d+\.\s*PATTERN TYPE:/i);
    
    sections.forEach((section) => {
      if (section.trim()) {
        const typeMatch = section.match(/\[([^\]]+)\]/i);
        const descriptionMatch = section.match(/DESCRIPTION:\s*([^\n]+)/i);
        const evidenceMatch = section.match(/EVIDENCE:\s*([^\n]+)/i);
        const implicationsMatch = section.match(/IMPLICATIONS:\s*([^\n]+)/i);
        const recommendationsMatch = section.match(/RECOMMENDATIONS:\s*([^\n]+)/i);
        
        if (typeMatch && descriptionMatch) {
          patterns.push({
            type: typeMatch[1].trim(),
            description: descriptionMatch[1].trim(),
            evidence: evidenceMatch?.[1]?.trim(),
            implications: implicationsMatch?.[1]?.trim(),
            recommendations: recommendationsMatch?.[1]?.trim(),
          });
        }
      }
    });

    return patterns.slice(0, 5); // Limit to 5 patterns
  };

  useEffect(() => {
    analyzePatterns();
  }, [hospitals, admins, userRole]);

  const getPatternIcon = (type: string) => {
    if (type.includes("SYSTEM") || type.includes("ADMINISTRATIVE")) {
      return <Brain size={16} style={{ color: "#8b5cf6" }} />;
    } else if (type.includes("GROWTH") || type.includes("STRATEGIC")) {
      return <TrendingUp size={16} style={{ color: "#10b981" }} />;
    } else if (type.includes("RISK") || type.includes("OPERATIONAL")) {
      return <AlertTriangle size={16} style={{ color: "#f59e0b" }} />;
    } else if (type.includes("FINANCIAL") || type.includes("QUALITY")) {
      return <BarChart3 size={16} style={{ color: "#3b82f6" }} />;
    } else {
      return <Activity size={16} style={{ color: "#6b7280" }} />;
    }
  };

  const getPatternColor = (type: string) => {
    if (type.includes("SYSTEM") || type.includes("ADMINISTRATIVE")) {
      return "#f3f0ff";
    } else if (type.includes("GROWTH") || type.includes("STRATEGIC")) {
      return "#f0fdf4";
    } else if (type.includes("RISK") || type.includes("OPERATIONAL")) {
      return "#fffbeb";
    } else if (type.includes("FINANCIAL") || type.includes("QUALITY")) {
      return "#eff6ff";
    } else {
      return "#f9fafb";
    }
  };

  const getPatternBorderColor = (type: string) => {
    if (type.includes("SYSTEM") || type.includes("ADMINISTRATIVE")) {
      return "#d8b4fe";
    } else if (type.includes("GROWTH") || type.includes("STRATEGIC")) {
      return "#bbf7d0";
    } else if (type.includes("RISK") || type.includes("OPERATIONAL")) {
      return "#fed7aa";
    } else if (type.includes("FINANCIAL") || type.includes("QUALITY")) {
      return "#bfdbfe";
    } else {
      return "#e5e7eb";
    }
  };

  if (loading && patterns.length === 0) {
    return (
      <div style={styles.container}>
        <div style={styles.header}>
          <div style={styles.titleSection}>
            <Brain size={20} style={styles.titleIcon} />
            <div>
              <div style={styles.title}>Pattern Recognition</div>
              <div style={styles.subtitle}>AI-powered trend analysis</div>
            </div>
          </div>
        </div>
        <div style={styles.loadingContainer}>
          <Brain size={32} style={styles.loadingIcon} />
          <div style={styles.loadingText}>Analyzing patterns in your data...</div>
          <div style={styles.loadingSubtext}>
            AI is identifying trends, correlations, and insights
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
            <div style={styles.title}>Pattern Recognition</div>
            <div style={styles.subtitle}>AI-powered trend analysis</div>
          </div>
        </div>
        <div style={styles.headerActions}>
          {lastAnalyzed && (
            <div style={styles.lastAnalyzed}>
              Last analyzed: {lastAnalyzed.toLocaleTimeString()}
            </div>
          )}
          <button
            style={styles.analyzeButton}
            onClick={analyzePatterns}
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

      {patterns.length === 0 && !loading ? (
        <div style={styles.emptyState}>
          <Target size={48} style={styles.emptyIcon} />
          <div style={styles.emptyTitle}>No patterns detected</div>
          <div style={styles.emptyDescription}>
            Not enough data available to identify meaningful patterns. Check back as more data accumulates.
          </div>
        </div>
      ) : (
        <div style={styles.patternsList}>
          {patterns.map((pattern, index) => (
            <div
              key={index}
              style={{
                ...styles.patternCard,
                background: getPatternColor(pattern.type),
                borderColor: getPatternBorderColor(pattern.type),
              }}
            >
              <div style={styles.patternHeader}>
                <div style={styles.patternType}>
                  {getPatternIcon(pattern.type)}
                  <span style={styles.typeText}>{pattern.type}</span>
                </div>
                <div style={styles.patternTitle}>{pattern.description}</div>
              </div>
              
              {pattern.evidence && (
                <div style={styles.patternSection}>
                  <div style={styles.sectionLabel}>Evidence:</div>
                  <div style={styles.sectionContent}>{pattern.evidence}</div>
                </div>
              )}
              
              {pattern.implications && (
                <div style={styles.patternSection}>
                  <div style={styles.sectionLabel}>Implications:</div>
                  <div style={styles.sectionContent}>{pattern.implications}</div>
                </div>
              )}
              
              {pattern.recommendations && (
                <div style={styles.patternSection}>
                  <div style={styles.sectionLabel}>Recommendations:</div>
                  <div style={styles.sectionContent}>{pattern.recommendations}</div>
                </div>
              )}
              
              {pattern.metrics && (
                <div style={styles.patternSection}>
                  <div style={styles.sectionLabel}>Metrics:</div>
                  <div style={styles.sectionContent}>{pattern.metrics}</div>
                </div>
              )}
            </div>
          ))}
        </div>
      )}

      <div style={styles.footer}>
        <div style={styles.footerText}>
          Pattern recognition identifies trends and correlations that may not be immediately visible, enabling proactive decision-making.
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
    display: "flex",
    justifyContent: "space-between",
    alignItems: "center",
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
  headerActions: {
    display: "flex",
    alignItems: "center",
    gap: 12,
  },
  lastAnalyzed: {
    fontSize: 12,
    color: "#64748b",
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
  loadingIcon: {
    color: "var(--primary, #4a90e2)",
    marginBottom: 16,
    animation: "pulse 2s cubic-bezier(0.4, 0, 0.6, 1) infinite",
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
  patternsList: {
    display: "flex",
    flexDirection: "column",
    gap: 16,
  },
  patternCard: {
    padding: 20,
    borderRadius: 8,
    border: "1px solid",
    transition: "all 0.2s ease",
  },
  patternHeader: {
    display: "flex",
    alignItems: "flex-start",
    gap: 12,
    marginBottom: 16,
  },
  patternType: {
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
  patternTitle: {
    fontSize: 16,
    fontWeight: 600,
    color: "#1e293b",
    flex: 1,
    lineHeight: 1.4,
  },
  patternSection: {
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
    textAlign: "center",
  },
};

export default PatternRecognition;
