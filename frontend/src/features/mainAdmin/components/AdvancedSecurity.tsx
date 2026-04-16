import React, { useState, useEffect } from "react";
import { Shield, AlertTriangle, Lock, Eye, RefreshCw, Loader2, CheckCircle, XCircle } from "lucide-react";

interface AdvancedSecurityProps {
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

interface SecurityAlert {
  threatType: string;
  riskLevel: string;
  description: string;
  indicators?: string;
  mitigation?: string;
  prevention?: string;
  vulnerabilities?: string;
  threatActors?: string;
  response?: string;
  resilience?: string;
  protection?: string;
  training?: string;
  compliance?: string;
  enforcement?: string;
  safety?: string;
  containment?: string;
}

const AdvancedSecurity: React.FC<AdvancedSecurityProps> = ({
  hospitals,
  admins,
  userRole,
}) => {
  const [securityAlerts, setSecurityAlerts] = useState<SecurityAlert[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [lastScanned, setLastScanned] = useState<Date | null>(null);
  const [scanMode, setScanMode] = useState<"standard" | "deep" | "comprehensive">("standard");

  const performSecurityScan = async () => {
    setLoading(true);
    setError("");
    setSecurityAlerts([]);

    try {
      const contextItems = [
        {
          scope: "security overview",
          totalHospitals: hospitals.length,
          activeHospitals: hospitals.filter(h => h.status === "ACTIVE").length,
          totalAdmins: admins.length,
          activeAdmins: admins.filter(a => a.status === "ACTIVE").length,
          hospitalsByRegion: hospitals.reduce((acc, h) => {
            const region = h.districtCode || "Unknown";
            acc[region] = (acc[region] || 0) + 1;
            return acc;
          }, {} as Record<string, number>),
          scanMode: scanMode,
          scanDate: new Date().toISOString(),
          securityFramework: "ai-threat-detection-v3.0",
        }
      ];

      const response = await fetch("http://127.0.0.1:8000/ai/security-monitoring", {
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
          throw new Error(data.detail || "Failed to perform security scan.");
        }
      }

      // Parse the AI response into structured security alerts
      const parsedAlerts = parseSecurityAlerts(data.security_alerts);
      setSecurityAlerts(parsedAlerts);
      setLastScanned(new Date());
    } catch (e: any) {
      console.error("SECURITY MONITORING ERROR:", e);
      setError(e?.message || "Failed to perform security scan.");
    } finally {
      setLoading(false);
    }
  };

  const parseSecurityAlerts = (aiResponse: string): SecurityAlert[] => {
    const alerts: SecurityAlert[] = [];
    
    // Simple parsing logic - in production, this would be more sophisticated
    const sections = aiResponse.split(/\d+\.\s*THREAT_TYPE:/i);
    
    sections.forEach((section, index) => {
      if (section.trim()) {
        const typeMatch = section.match(/\[([^\]]+)\]/i);
        const riskMatch = section.match(/RISK_LEVEL:\s*([^\n]+)/i);
        const descriptionMatch = section.match(/DESCRIPTION:\s*([^\n]+)/i);
        const indicatorsMatch = section.match(/INDICATORS:\s*([^\n]+)/i);
        const mitigationMatch = section.match(/MITIGATION:\s*([^\n]+)/i);
        
        if (typeMatch && riskMatch && descriptionMatch) {
          alerts.push({
            threatType: typeMatch[1].trim(),
            riskLevel: riskMatch[1].trim(),
            description: descriptionMatch[1].trim(),
            indicators: indicatorsMatch?.[1]?.trim(),
            mitigation: mitigationMatch?.[1]?.trim(),
          });
        }
      }
    });

    return alerts.slice(0, 6); // Limit to 6 alerts
  };

  useEffect(() => {
    performSecurityScan();
  }, [scanMode, hospitals, admins, userRole]);

  const getThreatIcon = (threatType: string) => {
    if (threatType.includes("DATA") || threatType.includes("PRIVACY")) {
      return <Lock size={16} style={{ color: "#dc2626" }} />;
    } else if (threatType.includes("PHYSICAL") || threatType.includes("SAFETY")) {
      return <Shield size={16} style={{ color: "#f59e0b" }} />;
    } else if (threatType.includes("COMPLIANCE") || threatType.includes("REGULATORY")) {
      return <CheckCircle size={16} style={{ color: "#3b82f6" }} />;
    } else if (threatType.includes("SYSTEM") || threatType.includes("STRATEGIC")) {
      return <Eye size={16} style={{ color: "#8b5cf6" }} />;
    } else {
      return <AlertTriangle size={16} style={{ color: "#6b7280" }} />;
    }
  };

  const getRiskColor = (riskLevel: string) => {
    if (riskLevel.includes("Critical")) {
      return "#dc2626";
    } else if (riskLevel.includes("High")) {
      return "#f59e0b";
    } else if (riskLevel.includes("Medium")) {
      return "#3b82f6";
    } else if (riskLevel.includes("Low")) {
      return "#10b981";
    }
    return "#6b7280";
  };

  const getRiskBgColor = (riskLevel: string) => {
    if (riskLevel.includes("Critical")) {
      return "#fef2f2";
    } else if (riskLevel.includes("High")) {
      return "#fffbeb";
    } else if (riskLevel.includes("Medium")) {
      return "#eff6ff";
    } else if (riskLevel.includes("Low")) {
      return "#f0fdf4";
    }
    return "#f9fafb";
  };

  const getRiskBorderColor = (riskLevel: string) => {
    if (riskLevel.includes("Critical")) {
      return "#fecaca";
    } else if (riskLevel.includes("High")) {
      return "#fed7aa";
    } else if (riskLevel.includes("Medium")) {
      return "#bfdbfe";
    } else if (riskLevel.includes("Low")) {
      return "#bbf7d0";
    }
    return "#e5e7eb";
  };

  const getSecurityScore = () => {
    const criticalCount = securityAlerts.filter(alert => alert.riskLevel.includes("Critical")).length;
    const highCount = securityAlerts.filter(alert => alert.riskLevel.includes("High")).length;
    const mediumCount = securityAlerts.filter(alert => alert.riskLevel.includes("Medium")).length;
    const lowCount = securityAlerts.filter(alert => alert.riskLevel.includes("Low")).length;
    
    if (criticalCount > 0) return { score: "Critical", color: "#dc2626" };
    if (highCount > 2) return { score: "High Risk", color: "#f59e0b" };
    if (highCount > 0) return { score: "Moderate", color: "#f59e0b" };
    if (mediumCount > 3) return { score: "Moderate", color: "#3b82f6" };
    if (mediumCount > 0) return { score: "Good", color: "#3b82f6" };
    return { score: "Secure", color: "#10b981" };
  };

  if (loading && securityAlerts.length === 0) {
    return (
      <div style={styles.container}>
        <div style={styles.header}>
          <div style={styles.titleSection}>
            <Shield size={20} style={styles.titleIcon} />
            <div>
              <div style={styles.title}>Advanced Security</div>
              <div style={styles.subtitle}>AI-powered threat detection</div>
            </div>
          </div>
        </div>
        <div style={styles.loadingContainer}>
          <Shield size={32} style={styles.loadingIcon} />
          <div style={styles.loadingText}>
            Performing comprehensive security scan...
          </div>
          <div style={styles.loadingSubtext}>
            AI is analyzing system vulnerabilities and threats
          </div>
        </div>
      </div>
    );
  }

  const securityScore = getSecurityScore();

  return (
    <div style={styles.container}>
      <div style={styles.header}>
        <div style={styles.titleSection}>
          <Shield size={20} style={styles.titleIcon} />
          <div>
            <div style={styles.title}>Advanced Security</div>
            <div style={styles.subtitle}>AI-powered threat detection</div>
          </div>
        </div>
        <div style={styles.headerActions}>
          <div style={styles.securityScore}>
            <div style={styles.scoreLabel}>Security Status:</div>
            <div style={{ ...styles.scoreValue, color: securityScore.color }}>
              {securityScore.score}
            </div>
          </div>
          <div style={styles.scanModeSelector}>
            <label style={styles.scanModeLabel}>Scan Mode:</label>
            <select
              style={styles.scanModeSelect}
              value={scanMode}
              onChange={(e) => setScanMode(e.target.value as "standard" | "deep" | "comprehensive")}
              disabled={loading}
            >
              <option value="standard">Standard</option>
              <option value="deep">Deep Scan</option>
              <option value="comprehensive">Comprehensive</option>
            </select>
          </div>
          <button
            style={styles.scanButton}
            onClick={performSecurityScan}
            disabled={loading}
          >
            {loading ? (
              <Loader2 size={16} style={styles.loadingIcon} />
            ) : (
              <RefreshCw size={16} style={styles.refreshIcon} />
            )}
            {loading ? "Scanning..." : "Re-scan"}
          </button>
        </div>
      </div>

      {error && (
        <div style={styles.errorSection}>
          <AlertTriangle size={16} style={styles.errorIcon} />
          {error}
        </div>
      )}

      {securityAlerts.length === 0 && !loading ? (
        <div style={styles.emptyState}>
          <CheckCircle size={48} style={styles.emptyIcon} />
          <div style={styles.emptyTitle}>No security threats detected</div>
          <div style={styles.emptyDescription}>
            Your system appears secure. Continue monitoring for potential threats.
          </div>
        </div>
      ) : (
        <div style={styles.alertsList}>
          {securityAlerts.map((alert, index) => (
            <div
              key={index}
              style={{
                ...styles.alertCard,
                background: getRiskBgColor(alert.riskLevel),
                borderColor: getRiskBorderColor(alert.riskLevel),
              }}
            >
              <div style={styles.alertHeader}>
                <div style={styles.alertThreat}>
                  {getThreatIcon(alert.threatType)}
                  <span style={styles.threatType}>{alert.threatType}</span>
                </div>
                <div style={styles.alertRisk}>
                  <span style={{ ...styles.riskLevel, color: getRiskColor(alert.riskLevel) }}>
                    {alert.riskLevel}
                  </span>
                </div>
              </div>
              
              <div style={styles.alertDescription}>
                <div style={styles.descriptionLabel}>Threat Description:</div>
                <div style={styles.descriptionText}>{alert.description}</div>
              </div>
              
              {alert.indicators && (
                <div style={styles.alertSection}>
                  <div style={styles.sectionLabel}>Indicators:</div>
                  <div style={styles.sectionContent}>{alert.indicators}</div>
                </div>
              )}
              
              {alert.mitigation && (
                <div style={styles.alertSection}>
                  <div style={styles.sectionLabel}>Immediate Mitigation:</div>
                  <div style={styles.sectionContent}>{alert.mitigation}</div>
                </div>
              )}
            </div>
          ))}
        </div>
      )}

      <div style={styles.footer}>
        <div style={styles.footerText}>
          Advanced security monitoring uses AI to detect potential threats, vulnerabilities, and compliance issues 
          across your entire system. Regular scans help maintain system integrity and patient data protection.
        </div>
        {lastScanned && (
          <div style={styles.lastScanned}>
            Last scanned: {lastScanned.toLocaleString()}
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
  securityScore: {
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
  scanModeSelector: {
    display: "flex",
    alignItems: "center",
    gap: 8,
  },
  scanModeLabel: {
    fontSize: 14,
    color: "#374151",
    fontWeight: 500,
  },
  scanModeSelect: {
    padding: "6px 12px",
    border: "1px solid #d1d5db",
    borderRadius: 6,
    fontSize: 14,
    background: "white",
    color: "#374151",
  },
  scanButton: {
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
    color: "#10b981",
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
  alertsList: {
    display: "flex",
    flexDirection: "column",
    gap: 16,
  },
  alertCard: {
    padding: 20,
    borderRadius: 8,
    border: "1px solid",
    transition: "all 0.2s ease",
  },
  alertHeader: {
    display: "flex",
    justifyContent: "space-between",
    alignItems: "center",
    marginBottom: 16,
  },
  alertThreat: {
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
  threatType: {
    fontSize: 12,
    fontWeight: 600,
  },
  alertRisk: {
    padding: "4px 8px",
    borderRadius: 4,
    background: "white",
    fontSize: 12,
    fontWeight: 600,
  },
  riskLevel: {
    fontSize: 12,
    fontWeight: 600,
  },
  alertDescription: {
    marginBottom: 16,
  },
  descriptionLabel: {
    fontSize: 13,
    fontWeight: 600,
    color: "#374151",
    marginBottom: 4,
  },
  descriptionText: {
    fontSize: 15,
    color: "#1f2937",
    fontWeight: 500,
    lineHeight: 1.4,
  },
  alertSection: {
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
  lastScanned: {
    fontSize: 11,
    color: "#9ca3af",
    textAlign: "right",
  },
};

export default AdvancedSecurity;
