import React, { useState, useEffect } from "react";
import { Cpu, Zap, Settings, Workflow, RefreshCw, Loader2, Rocket, Target, BarChart3, AlertTriangle } from "lucide-react";

interface FullAutomationProps {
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

interface AutomationStrategy {
  type: string;
  workflow?: string;
  technology?: string;
  integration?: string;
  efficiency?: string;
  quality?: string;
  process?: string;
  systems?: string;
  roi?: string;
  riskMitigation?: string;
  scalability?: string;
  framework?: string;
  technologyArchitecture?: string;
  implementation?: string;
  benefits?: string;
  transformation?: string;
  tools?: string;
  patientExperience?: string;
  staffImpact?: string;
  equipment?: string;
  accuracy?: string;
  turnaround?: string;
  compliance?: string;
}

const FullAutomation: React.FC<FullAutomationProps> = ({
  hospitals,
  admins,
  userRole,
}) => {
  const [automationStrategies, setAutomationStrategies] = useState<AutomationStrategy[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [lastAnalyzed, setLastAnalyzed] = useState<Date | null>(null);
  const [automationScope, setAutomationScope] = useState<"operational" | "strategic" | "comprehensive">("operational");

  const generateAutomationStrategies = async () => {
    setLoading(true);
    setError("");
    setAutomationStrategies([]);

    try {
      const contextItems = [
        {
          scope: "automation overview",
          totalHospitals: hospitals.length,
          activeHospitals: hospitals.filter(h => h.status === "ACTIVE").length,
          totalAdmins: admins.length,
          activeAdmins: admins.filter(a => a.status === "ACTIVE").length,
          hospitalsByRegion: hospitals.reduce((acc, h) => {
            const region = h.districtCode || "Unknown";
            acc[region] = (acc[region] || 0) + 1;
            return acc;
          }, {} as Record<string, number>),
          automationScope: automationScope,
          analysisDate: new Date().toISOString(),
          automationFramework: "ai-workflow-automation-v3.0",
        }
      ];

      const response = await fetch("http://127.0.0.1:8000/ai/workflow-automation", {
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
          throw new Error(data.detail || "Failed to generate automation strategies.");
        }
      }

      // Parse the AI response into structured strategies
      const parsedStrategies = parseAutomationStrategies(data.automation_strategies);
      setAutomationStrategies(parsedStrategies);
      setLastAnalyzed(new Date());
    } catch (e: any) {
      console.error("WORKFLOW AUTOMATION ERROR:", e);
      setError(e?.message || "Failed to generate automation strategies.");
    } finally {
      setLoading(false);
    }
  };

  const parseAutomationStrategies = (aiResponse: string): AutomationStrategy[] => {
    const strategies: AutomationStrategy[] = [];
    
    // Simple parsing logic - in production, this would be more sophisticated
    const sections = aiResponse.split(/\d+\.\s*AUTOMATION_TYPE:/i);
    
    sections.forEach((section) => {
      if (section.trim()) {
        const typeMatch = section.match(/\[([^\]]+)\]/i);
        const workflowMatch = section.match(/WORKFLOW:\s*([^\n]+)/i);
        const technologyMatch = section.match(/TECHNOLOGY:\s*([^\n]+)/i);
        const efficiencyMatch = section.match(/EFFICIENCY:\s*([^\n]+)/i);
        const qualityMatch = section.match(/QUALITY:\s*([^\n]+)/i);
        
        if (typeMatch && workflowMatch) {
          strategies.push({
            type: typeMatch[1].trim(),
            workflow: workflowMatch[1].trim(),
            technology: technologyMatch?.[1]?.trim(),
            efficiency: efficiencyMatch?.[1]?.trim(),
            quality: qualityMatch?.[1]?.trim(),
          });
        }
      }
    });

    return strategies.slice(0, 5); // Limit to 5 strategies
  };

  useEffect(() => {
    generateAutomationStrategies();
  }, [automationScope, hospitals, admins, userRole]);

  const getAutomationIcon = (type: string) => {
    if (type.includes("DECISION_SUPPORT") || type.includes("CLINICAL")) {
      return <Cpu size={16} style={{ color: "#8b5cf6" }} />;
    } else if (type.includes("OPERATIONAL") || type.includes("FINANCIAL")) {
      return <BarChart3 size={16} style={{ color: "#3b82f6" }} />;
    } else if (type.includes("COMPLIANCE") || type.includes("GOVERNANCE")) {
      return <Settings size={16} style={{ color: "#f59e0b" }} />;
    } else if (type.includes("INTEGRATION") || type.includes("STRATEGIC")) {
      return <Rocket size={16} style={{ color: "#10b981" }} />;
    } else if (type.includes("COMMUNICATION") || type.includes("PATIENT")) {
      return <Workflow size={16} style={{ color: "#ef4444" }} />;
    } else {
      return <Zap size={16} style={{ color: "#6b7280" }} />;
    }
  };

  const getAutomationColor = (type: string) => {
    if (type.includes("DECISION_SUPPORT") || type.includes("CLINICAL")) {
      return "#f3f0ff";
    } else if (type.includes("OPERATIONAL") || type.includes("FINANCIAL")) {
      return "#eff6ff";
    } else if (type.includes("COMPLIANCE") || type.includes("GOVERNANCE")) {
      return "#fffbeb";
    } else if (type.includes("INTEGRATION") || type.includes("STRATEGIC")) {
      return "#f0fdf4";
    } else if (type.includes("COMMUNICATION") || type.includes("PATIENT")) {
      return "#fef2f2";
    } else {
      return "#f9fafb";
    }
  };

  const getAutomationBorderColor = (type: string) => {
    if (type.includes("DECISION_SUPPORT") || type.includes("CLINICAL")) {
      return "#d8b4fe";
    } else if (type.includes("OPERATIONAL") || type.includes("FINANCIAL")) {
      return "#bfdbfe";
    } else if (type.includes("COMPLIANCE") || type.includes("GOVERNANCE")) {
      return "#fed7aa";
    } else if (type.includes("INTEGRATION") || type.includes("STRATEGIC")) {
      return "#bbf7d0";
    } else if (type.includes("COMMUNICATION") || type.includes("PATIENT")) {
      return "#fecaca";
    } else {
      return "#e5e7eb";
    }
  };

  const getAutomationScore = () => {
    if (automationStrategies.length === 0) return { score: "Not Analyzed", color: "#6b7280" };
    
    const highImpactCount = automationStrategies.filter(s => 
      s.efficiency?.includes("High") || s.quality?.includes("Significant")
    ).length;
    
    if (highImpactCount >= 3) return { score: "High Potential", color: "#10b981" };
    if (highImpactCount >= 2) return { score: "Moderate Potential", color: "#f59e0b" };
    return { score: "Limited Potential", color: "#6b7280" };
  };

  if (loading && automationStrategies.length === 0) {
    return (
      <div style={styles.container}>
        <div style={styles.header}>
          <div style={styles.titleSection}>
            <Cpu size={20} style={styles.titleIcon} />
            <div>
              <div style={styles.title}>Full Automation</div>
              <div style={styles.subtitle}>End-to-end workflow optimization</div>
            </div>
          </div>
        </div>
        <div style={styles.loadingContainer}>
          <Cpu size={32} style={styles.loadingIcon} />
          <div style={styles.loadingText}>
            Analyzing workflows and automation opportunities...
          </div>
          <div style={styles.loadingSubtext}>
            AI is identifying processes that can be optimized and automated
          </div>
        </div>
      </div>
    );
  }

  const automationScore = getAutomationScore();

  return (
    <div style={styles.container}>
      <div style={styles.header}>
        <div style={styles.titleSection}>
          <Cpu size={20} style={styles.titleIcon} />
          <div>
            <div style={styles.title}>Full Automation</div>
            <div style={styles.subtitle}>End-to-end workflow optimization</div>
          </div>
        </div>
        <div style={styles.headerActions}>
          <div style={styles.automationScore}>
            <div style={styles.scoreLabel}>Automation Potential:</div>
            <div style={{ ...styles.scoreValue, color: automationScore.color }}>
              {automationScore.score}
            </div>
          </div>
          <div style={styles.scopeSelector}>
            <label style={styles.scopeLabel}>Scope:</label>
            <select
              style={styles.scopeSelect}
              value={automationScope}
              onChange={(e) => setAutomationScope(e.target.value as "operational" | "strategic" | "comprehensive")}
              disabled={loading}
            >
              <option value="operational">Operational</option>
              <option value="strategic">Strategic</option>
              <option value="comprehensive">Comprehensive</option>
            </select>
          </div>
          <button
            style={styles.analyzeButton}
            onClick={generateAutomationStrategies}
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

      {automationStrategies.length === 0 && !loading ? (
        <div style={styles.emptyState}>
          <Cpu size={48} style={styles.emptyIcon} />
          <div style={styles.emptyTitle}>No automation opportunities identified</div>
          <div style={styles.emptyDescription}>
            Current workflows appear optimized. Consider expanding scope for deeper analysis.
          </div>
        </div>
      ) : (
        <div style={styles.strategiesList}>
          {automationStrategies.map((strategy, index) => (
            <div
              key={index}
              style={{
                ...styles.strategyCard,
                background: getAutomationColor(strategy.type),
                borderColor: getAutomationBorderColor(strategy.type),
              }}
            >
              <div style={styles.strategyHeader}>
                <div style={styles.strategyType}>
                  {getAutomationIcon(strategy.type)}
                  <span style={styles.typeText}>{strategy.type}</span>
                </div>
              </div>
              
              <div style={styles.strategyWorkflow}>
                <div style={styles.workflowLabel}>Workflow Automation:</div>
                <div style={styles.workflowText}>{strategy.workflow}</div>
              </div>
              
              {strategy.technology && (
                <div style={styles.strategySection}>
                  <div style={styles.sectionLabel}>Technology Requirements:</div>
                  <div style={styles.sectionContent}>{strategy.technology}</div>
                </div>
              )}
              
              {strategy.efficiency && (
                <div style={styles.strategySection}>
                  <div style={styles.sectionLabel}>Expected Efficiency Gains:</div>
                  <div style={styles.sectionContent}>{strategy.efficiency}</div>
                </div>
              )}
              
              {strategy.quality && (
                <div style={styles.strategySection}>
                  <div style={styles.sectionLabel}>Quality Impact:</div>
                  <div style={styles.sectionContent}>{strategy.quality}</div>
                </div>
              )}
            </div>
          ))}
        </div>
      )}

      <div style={styles.footer}>
        <div style={styles.footerText}>
          Full automation analyzes end-to-end workflows to identify opportunities for AI-powered optimization. 
          These strategies can significantly improve efficiency, reduce costs, and enhance quality of care.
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
  automationScore: {
    display: "flex",
    alignItems: "center",
    gap: 8,
    padding: "6px 12px",
    borderRadius: 6,
    background: "#f8fafc",
    border: "1px solid #e2e8f0",
  },
  scoreLabel: {
    fontSize: 12,
    color: "#64748b",
    fontWeight: 500,
  },
  scoreValue: {
    fontSize: 14,
    fontWeight: 600,
  },
  scopeSelector: {
    display: "flex",
    alignItems: "center",
    gap: 8,
  },
  scopeLabel: {
    fontSize: 14,
    color: "#374151",
    fontWeight: 500,
  },
  scopeSelect: {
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
  strategyWorkflow: {
    marginBottom: 16,
  },
  workflowLabel: {
    fontSize: 13,
    fontWeight: 600,
    color: "#374151",
    marginBottom: 4,
  },
  workflowText: {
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
  lastAnalyzed: {
    fontSize: 11,
    color: "#9ca3af",
    textAlign: "right",
  },
};

export default FullAutomation;
