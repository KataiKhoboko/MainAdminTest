import React, { useState, useEffect } from "react";
import { Heart, Users, MessageCircle, Award, RefreshCw, Loader2, Sparkles, Target, AlertTriangle } from "lucide-react";

interface PatientEngagementProps {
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

interface EngagementStrategy {
  type: string;
  personalization?: string;
  content?: string;
  delivery?: string;
  metrics?: string;
  impact?: string;
  strategy?: string;
  implementation?: string;
  resources?: string;
  roi?: string;
  framework?: string;
  scalability?: string;
  technology?: string;
  strategicValue?: string;
  technique?: string;
  training?: string;
  tools?: string;
  outcomes?: string;
  satisfaction?: string;
  counseling?: string;
  counselingApproach?: string;
  counselingContent?: string;
  followUp?: string;
  approach?: string;
  materials?: string;
  communication?: string;
}

const PatientEngagement: React.FC<PatientEngagementProps> = ({
  hospitals,
  admins,
  userRole,
}) => {
  const [engagementStrategies, setEngagementStrategies] = useState<EngagementStrategy[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [lastGenerated, setLastGenerated] = useState<Date | null>(null);
  const [engagementFocus, setEngagementFocus] = useState<"communication" | "experience" | "outcomes" | "technology">("experience");

  const generateEngagementStrategies = async () => {
    setLoading(true);
    setError("");
    setEngagementStrategies([]);

    try {
      const contextItems = [
        {
          scope: "patient engagement overview",
          totalHospitals: hospitals.length,
          activeHospitals: hospitals.filter(h => h.status === "ACTIVE").length,
          totalAdmins: admins.length,
          activeAdmins: admins.filter(a => a.status === "ACTIVE").length,
          hospitalsByRegion: hospitals.reduce((acc, h) => {
            const region = h.districtCode || "Unknown";
            acc[region] = (acc[region] || 0) + 1;
            return acc;
          }, {} as Record<string, number>),
          engagementFocus: engagementFocus,
          analysisDate: new Date().toISOString(),
          engagementFramework: "ai-patient-engagement-v2.0",
        }
      ];

      const response = await fetch("http://127.0.0.1:8000/ai/patient-engagement", {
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
          throw new Error(data.detail || "Failed to generate engagement strategies.");
        }
      }

      // Parse the AI response into structured strategies
      const parsedStrategies = parseEngagementStrategies(data.engagement_strategies);
      setEngagementStrategies(parsedStrategies);
      setLastGenerated(new Date());
    } catch (e: any) {
      console.error("PATIENT ENGAGEMENT ERROR:", e);
      setError(e?.message || "Failed to generate engagement strategies.");
    } finally {
      setLoading(false);
    }
  };

  const parseEngagementStrategies = (aiResponse: string): EngagementStrategy[] => {
    const strategies: EngagementStrategy[] = [];
    
    // Simple parsing logic - in production, this would be more sophisticated
    const sections = aiResponse.split(/\d+\.\s*ENGAGEMENT_TYPE:/i);
    
    sections.forEach((section) => {
      if (section.trim()) {
        const typeMatch = section.match(/\[([^\]]+)\]/i);
        const personalizationMatch = section.match(/PERSONALIZATION:\s*([^\n]+)/i);
        const contentMatch = section.match(/CONTENT:\s*([^\n]+)/i);
        const deliveryMatch = section.match(/DELIVERY:\s*([^\n]+)/i);
        const metricsMatch = section.match(/METRICS:\s*([^\n]+)/i);
        
        if (typeMatch && personalizationMatch) {
          strategies.push({
            type: typeMatch[1].trim(),
            personalization: personalizationMatch[1].trim(),
            content: contentMatch?.[1]?.trim(),
            delivery: deliveryMatch?.[1]?.trim(),
            metrics: metricsMatch?.[1]?.trim(),
          });
        }
      }
    });

    return strategies.slice(0, 5); // Limit to 5 strategies
  };

  useEffect(() => {
    generateEngagementStrategies();
  }, [engagementFocus, hospitals, admins, userRole]);

  const getEngagementIcon = (type: string) => {
    if (type.includes("COMMUNICATION")) {
      return <MessageCircle size={16} style={{ color: "#3b82f6" }} />;
    } else if (type.includes("ADHERENCE") || type.includes("EDUCATION")) {
      return <Award size={16} style={{ color: "#10b981" }} />;
    } else if (type.includes("EXPERIENCE") || type.includes("SERVICE")) {
      return <Heart size={16} style={{ color: "#ef4444" }} />;
    } else if (type.includes("DIGITAL") || type.includes("TECHNOLOGY")) {
      return <Sparkles size={16} style={{ color: "#8b5cf6" }} />;
    } else if (type.includes("WELCOME") || type.includes("FOLLOW_UP")) {
      return <Users size={16} style={{ color: "#f59e0b" }} />;
    } else {
      return <Target size={16} style={{ color: "#6b7280" }} />;
    }
  };

  const getEngagementColor = (type: string) => {
    if (type.includes("COMMUNICATION")) {
      return "#eff6ff";
    } else if (type.includes("ADHERENCE") || type.includes("EDUCATION")) {
      return "#f0fdf4";
    } else if (type.includes("EXPERIENCE") || type.includes("SERVICE")) {
      return "#fef2f2";
    } else if (type.includes("DIGITAL") || type.includes("TECHNOLOGY")) {
      return "#f3f0ff";
    } else if (type.includes("WELCOME") || type.includes("FOLLOW_UP")) {
      return "#fffbeb";
    } else {
      return "#f9fafb";
    }
  };

  const getEngagementBorderColor = (type: string) => {
    if (type.includes("COMMUNICATION")) {
      return "#bfdbfe";
    } else if (type.includes("ADHERENCE") || type.includes("EDUCATION")) {
      return "#bbf7d0";
    } else if (type.includes("EXPERIENCE") || type.includes("SERVICE")) {
      return "#fecaca";
    } else if (type.includes("DIGITAL") || type.includes("TECHNOLOGY")) {
      return "#d8b4fe";
    } else if (type.includes("WELCOME") || type.includes("FOLLOW_UP")) {
      return "#fed7aa";
    } else {
      return "#e5e7eb";
    }
  };

  if (loading && engagementStrategies.length === 0) {
    return (
      <div style={styles.container}>
        <div style={styles.header}>
          <div style={styles.titleSection}>
            <Heart size={20} style={styles.titleIcon} />
            <div>
              <div style={styles.title}>Patient Engagement</div>
              <div style={styles.subtitle}>Personalized health assistant strategies</div>
            </div>
          </div>
        </div>
        <div style={styles.loadingContainer}>
          <Heart size={32} style={styles.loadingIcon} />
          <div style={styles.loadingText}>
            Generating personalized engagement strategies...
          </div>
          <div style={styles.loadingSubtext}>
            AI is creating patient-centered engagement approaches
          </div>
        </div>
      </div>
    );
  }

  return (
    <div style={styles.container}>
      <div style={styles.header}>
        <div style={styles.titleSection}>
          <Heart size={20} style={styles.titleIcon} />
          <div>
            <div style={styles.title}>Patient Engagement</div>
            <div style={styles.subtitle}>Personalized health assistant strategies</div>
          </div>
        </div>
        <div style={styles.headerActions}>
          <div style={styles.focusSelector}>
            <label style={styles.focusLabel}>Focus Area:</label>
            <select
              style={styles.focusSelect}
              value={engagementFocus}
              onChange={(e) => setEngagementFocus(e.target.value as "communication" | "experience" | "outcomes" | "technology")}
              disabled={loading}
            >
              <option value="communication">Communication</option>
              <option value="experience">Patient Experience</option>
              <option value="outcomes">Health Outcomes</option>
              <option value="technology">Digital Engagement</option>
            </select>
          </div>
          <button
            style={styles.generateButton}
            onClick={generateEngagementStrategies}
            disabled={loading}
          >
            {loading ? (
              <Loader2 size={16} style={styles.loadingIcon} />
            ) : (
              <RefreshCw size={16} style={styles.refreshIcon} />
            )}
            {loading ? "Generating..." : "Regenerate"}
          </button>
        </div>
      </div>

      {error && (
        <div style={styles.errorSection}>
          <AlertTriangle size={16} style={styles.errorIcon} />
          {error}
        </div>
      )}

      {engagementStrategies.length === 0 && !loading ? (
        <div style={styles.emptyState}>
          <Heart size={48} style={styles.emptyIcon} />
          <div style={styles.emptyTitle}>No engagement strategies available</div>
          <div style={styles.emptyDescription}>
            Unable to generate engagement strategies at this time. Please try again later.
          </div>
        </div>
      ) : (
        <div style={styles.strategiesList}>
          {engagementStrategies.map((strategy, index) => (
            <div
              key={index}
              style={{
                ...styles.strategyCard,
                background: getEngagementColor(strategy.type),
                borderColor: getEngagementBorderColor(strategy.type),
              }}
            >
              <div style={styles.strategyHeader}>
                <div style={styles.strategyType}>
                  {getEngagementIcon(strategy.type)}
                  <span style={styles.typeText}>{strategy.type}</span>
                </div>
              </div>
              
              <div style={styles.strategyPersonalization}>
                <div style={styles.personalizationLabel}>Personalization Approach:</div>
                <div style={styles.personalizationText}>{strategy.personalization}</div>
              </div>
              
              {strategy.content && (
                <div style={styles.strategySection}>
                  <div style={styles.sectionLabel}>Key Content:</div>
                  <div style={styles.sectionContent}>{strategy.content}</div>
                </div>
              )}
              
              {strategy.delivery && (
                <div style={styles.strategySection}>
                  <div style={styles.sectionLabel}>Delivery Method:</div>
                  <div style={styles.sectionContent}>{strategy.delivery}</div>
                </div>
              )}
              
              {strategy.metrics && (
                <div style={styles.strategySection}>
                  <div style={styles.sectionLabel}>Success Metrics:</div>
                  <div style={styles.sectionContent}>{strategy.metrics}</div>
                </div>
              )}
              
              {strategy.impact && (
                <div style={styles.strategySection}>
                  <div style={styles.sectionLabel}>Expected Impact:</div>
                  <div style={styles.sectionContent}>{strategy.impact}</div>
                </div>
              )}
            </div>
          ))}
        </div>
      )}

      <div style={styles.footer}>
        <div style={styles.footerText}>
          Patient engagement strategies use AI to create personalized approaches that improve health outcomes, 
          patient satisfaction, and care coordination. These strategies are tailored to your specific role and context.
        </div>
        {lastGenerated && (
          <div style={styles.lastGenerated}>
            Last generated: {lastGenerated.toLocaleString()}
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
  focusSelector: {
    display: "flex",
    alignItems: "center",
    gap: 8,
  },
  focusLabel: {
    fontSize: 14,
    color: "#374151",
    fontWeight: 500,
  },
  focusSelect: {
    padding: "6px 12px",
    border: "1px solid #d1d5db",
    borderRadius: 6,
    fontSize: 14,
    background: "white",
    color: "#374151",
  },
  generateButton: {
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
  strategiesList: {
    display: "flex",
    flexDirection: "column",
    gap: 16,
  },
  strategyCard: {
    padding: 20,
    borderRadius: 8,
    border: "1px solid",
    transition: "all 0.2s ease",
  },
  strategyHeader: {
    display: "flex",
    alignItems: "center",
    gap: 12,
    marginBottom: 16,
  },
  strategyType: {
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
  strategyPersonalization: {
    marginBottom: 16,
  },
  personalizationLabel: {
    fontSize: 13,
    fontWeight: 600,
    color: "#374151",
    marginBottom: 4,
  },
  personalizationText: {
    fontSize: 15,
    color: "#1f2937",
    fontWeight: 500,
    lineHeight: 1.4,
  },
  strategySection: {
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
  lastGenerated: {
    fontSize: 11,
    color: "#9ca3af",
    textAlign: "right",
  },
};

export default PatientEngagement;
