import React, { useState, useEffect } from "react";
import { FileText, Download, Calendar, TrendingUp, RefreshCw, Loader2, BarChart3, AlertTriangle } from "lucide-react";

interface AutomatedReportsProps {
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

type ReportFrequency = "daily" | "weekly" | "monthly";

const AutomatedReports: React.FC<AutomatedReportsProps> = ({
  hospitals,
  admins,
  userRole,
}) => {
  const [report, setReport] = useState("");
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [frequency, setFrequency] = useState<ReportFrequency>("daily");
  const [lastGenerated, setLastGenerated] = useState<Date | null>(null);

  const generateReport = async () => {
    setLoading(true);
    setError("");
    setReport("");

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
          reportFrequency: frequency,
          reportDate: new Date().toISOString(),
        }
      ];

      const response = await fetch("http://127.0.0.1:8000/ai/automated-reports", {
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
          throw new Error(data.detail || "Failed to generate automated report.");
        }
      }

      setReport(data.report);
      setLastGenerated(new Date());
    } catch (e: any) {
      console.error("AUTOMATED REPORT ERROR:", e);
      setError(e?.message || "Failed to generate automated report.");
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    generateReport();
  }, [frequency, hospitals, admins, userRole]);

  const downloadReport = () => {
    if (!report) return;

    const blob = new Blob([report], { type: "text/plain" });
    const url = window.URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = `${userRole}_${frequency}_report_${new Date().toISOString().split('T')[0]}.txt`;
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
    window.URL.revokeObjectURL(url);
  };

  const formatReportContent = (content: string) => {
    return content.split('\n').map((paragraph, index) => {
      if (paragraph.trim()) {
        // Check if it's a header (all caps or contains "SUMMARY", "OVERVIEW", etc.)
        if (paragraph.trim().match(/^[A-Z\s]+:$/) || 
            paragraph.trim().match(/(SUMMARY|OVERVIEW|METRICS|INSIGHTS|RECOMMENDATIONS|ACTION|QUALITY|FINANCIAL|OPERATIONAL|PATIENT|STAFF|SYSTEM|HOSPITAL|ADMINISTRATION|STRATEGIC|DAILY|WEEKLY|MONTHLY)/i)) {
          return (
            <div key={index} style={styles.reportHeader}>
              {paragraph.trim()}
            </div>
          );
        }
        // Check if it's a numbered or bulleted list item
        else if (paragraph.trim().match(/^(\d+\.|[-*])\s/)) {
          return (
            <div key={index} style={styles.reportListItem}>
              {paragraph.trim()}
            </div>
          );
        }
        // Regular paragraph
        else {
          return (
            <div key={index} style={styles.reportParagraph}>
              {paragraph.trim()}
            </div>
          );
        }
      }
      return <div key={index} style={styles.reportSpacer} />;
    });
  };

  return (
    <div style={styles.container}>
      <div style={styles.header}>
        <div style={styles.titleSection}>
          <FileText size={20} style={styles.titleIcon} />
          <div>
            <div style={styles.title}>Automated Reports</div>
            <div style={styles.subtitle}>AI-generated operational summaries</div>
          </div>
        </div>
        <div style={styles.headerActions}>
          <div style={styles.frequencySelector}>
            <label style={styles.frequencyLabel}>Frequency:</label>
            <select
              style={styles.frequencySelect}
              value={frequency}
              onChange={(e) => setFrequency(e.target.value as ReportFrequency)}
              disabled={loading}
            >
              <option value="daily">Daily</option>
              <option value="weekly">Weekly</option>
              <option value="monthly">Monthly</option>
            </select>
          </div>
          <button
            style={styles.generateButton}
            onClick={generateReport}
            disabled={loading}
          >
            {loading ? (
              <Loader2 size={16} style={styles.loadingIcon} />
            ) : (
              <RefreshCw size={16} style={styles.refreshIcon} />
            )}
            {loading ? "Generating..." : "Regenerate"}
          </button>
          {report && (
            <button
              style={styles.downloadButton}
              onClick={downloadReport}
            >
              <Download size={16} style={styles.downloadIcon} />
              Download
            </button>
          )}
        </div>
      </div>

      {error && (
        <div style={styles.errorSection}>
          <AlertTriangle size={16} style={styles.errorIcon} />
          {error}
        </div>
      )}

      {loading && !report ? (
        <div style={styles.loadingContainer}>
          <Loader2 size={32} style={styles.loadingIconLarge} />
          <div style={styles.loadingText}>
            Generating comprehensive {frequency} report...
          </div>
          <div style={styles.loadingSubtext}>
            AI is analyzing your system data and creating insights
          </div>
        </div>
      ) : report ? (
        <div style={styles.reportContainer}>
          <div style={styles.reportHeader}>
            <div style={styles.reportTitle}>
              {userRole.charAt(0).toUpperCase() + userRole.slice(1)} {frequency.charAt(0).toUpperCase() + frequency.slice(1)} Report
            </div>
            {lastGenerated && (
              <div style={styles.reportTimestamp}>
                Generated: {lastGenerated.toLocaleString()}
              </div>
            )}
          </div>
          
          <div style={styles.reportContent}>
            {formatReportContent(report)}
          </div>
        </div>
      ) : (
        <div style={styles.emptyState}>
          <FileText size={48} style={styles.emptyIcon} />
          <div style={styles.emptyTitle}>No report available</div>
          <div style={styles.emptyDescription}>
            Click "Regenerate" to create a comprehensive {frequency} report.
          </div>
        </div>
      )}

      <div style={styles.footer}>
        <div style={styles.footerText}>
          Automated reports provide data-driven insights to support informed decision-making.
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
  frequencySelector: {
    display: "flex",
    alignItems: "center",
    gap: 8,
  },
  frequencyLabel: {
    fontSize: 14,
    color: "#374151",
    fontWeight: 500,
  },
  frequencySelect: {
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
  downloadButton: {
    display: "flex",
    alignItems: "center",
    gap: 6,
    padding: "8px 16px",
    border: "1px solid #10b981",
    borderRadius: 6,
    background: "#10b981",
    color: "white",
    fontSize: 14,
    cursor: "pointer",
    transition: "all 0.2s ease",
  },
  downloadIcon: {
    color: "white",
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
  loadingIconLarge: {
    color: "var(--primary, #4a90e2)",
    marginBottom: 16,
    animation: "spin 1s linear infinite",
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
  reportContainer: {
    background: "#f8fafc",
    borderRadius: 8,
    border: "1px solid #e2e8f0",
    overflow: "hidden",
  },
  reportHeader: {
    display: "flex",
    justifyContent: "space-between",
    alignItems: "center",
    padding: 16,
    background: "#f1f5f9",
    borderBottom: "1px solid #e2e8f0",
  },
  reportTitle: {
    fontSize: 16,
    fontWeight: 600,
    color: "#1e293b",
  },
  reportTimestamp: {
    fontSize: 12,
    color: "#64748b",
  },
  reportContent: {
    padding: 20,
    maxHeight: 500,
    overflowY: "auto",
  },
  reportListItem: {
    fontSize: 14,
    color: "#374151",
    marginBottom: 8,
    marginLeft: 16,
    lineHeight: 1.5,
  },
  reportParagraph: {
    fontSize: 14,
    color: "#374151",
    marginBottom: 12,
    lineHeight: 1.6,
  },
  reportSpacer: {
    height: 8,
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

export default AutomatedReports;
