import React, { useState, useEffect } from "react";
import { Bell, AlertTriangle, CheckCircle, Clock, TrendingUp, Users, Activity, RefreshCw } from "lucide-react";

interface SmartNotificationsProps {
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

interface Notification {
  priority: "HIGH" | "MEDIUM" | "LOW";
  title: string;
  description: string;
  action: string;
  impact?: string;
  scope?: string;
  timing?: string;
  safety?: string;
  patientCount?: number;
}

const SmartNotifications: React.FC<SmartNotificationsProps> = ({
  hospitals,
  admins,
  userRole,
}) => {
  const [notifications, setNotifications] = useState<Notification[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [lastRefresh, setLastRefresh] = useState<Date | null>(null);

  const fetchSmartNotifications = async () => {
    setLoading(true);
    setError("");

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
        }
      ];

      const response = await fetch("http://127.0.0.1:8000/ai/smart-notifications", {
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
          throw new Error(data.detail || "Failed to fetch smart notifications.");
        }
      }

      // Parse the AI response into structured notifications
      const parsedNotifications = parseNotifications(data.notifications);
      setNotifications(parsedNotifications);
      setLastRefresh(new Date());
    } catch (e: any) {
      console.error("SMART NOTIFICATIONS ERROR:", e);
      setError(e?.message || "Failed to fetch smart notifications.");
    } finally {
      setLoading(false);
    }
  };

  const parseNotifications = (aiResponse: string): Notification[] => {
    const notifications: Notification[] = [];
    
    // Simple parsing logic - in production, this would be more sophisticated
    const sections = aiResponse.split(/\d+\.\s*PRIORITY:/i);
    
    sections.forEach((section, index) => {
      if (section.trim()) {
        const priorityMatch = section.match(/\[(HIGH|MEDIUM|LOW)\]/i);
        const titleMatch = section.match(/TITLE:\s*([^\n]+)/i);
        const descriptionMatch = section.match(/DESCRIPTION:\s*([^\n]+)/i);
        const actionMatch = section.match(/ACTION:\s*([^\n]+)/i);
        
        if (priorityMatch && titleMatch && descriptionMatch && actionMatch) {
          notifications.push({
            priority: priorityMatch[1] as "HIGH" | "MEDIUM" | "LOW",
            title: titleMatch[1].trim(),
            description: descriptionMatch[1].trim(),
            action: actionMatch[1].trim(),
          });
        }
      }
    });

    return notifications.slice(0, 5); // Limit to 5 notifications
  };

  useEffect(() => {
    fetchSmartNotifications();
  }, [hospitals, admins, userRole]);

  const getPriorityIcon = (priority: string) => {
    switch (priority) {
      case "HIGH":
        return <AlertTriangle size={16} style={{ color: "#dc2626" }} />;
      case "MEDIUM":
        return <Clock size={16} style={{ color: "#f59e0b" }} />;
      case "LOW":
        return <CheckCircle size={16} style={{ color: "#10b981" }} />;
      default:
        return <Bell size={16} style={{ color: "#6b7280" }} />;
    }
  };

  const getPriorityColor = (priority: string) => {
    switch (priority) {
      case "HIGH":
        return "#fef2f2";
      case "MEDIUM":
        return "#fffbeb";
      case "LOW":
        return "#f0fdf4";
      default:
        return "#f9fafb";
    }
  };

  const getPriorityBorderColor = (priority: string) => {
    switch (priority) {
      case "HIGH":
        return "#fecaca";
      case "MEDIUM":
        return "#fed7aa";
      case "LOW":
        return "#bbf7d0";
      default:
        return "#e5e7eb";
    }
  };

  if (loading && notifications.length === 0) {
    return (
      <div style={styles.container}>
        <div style={styles.header}>
          <div style={styles.titleSection}>
            <Bell size={20} style={styles.titleIcon} />
            <div>
              <div style={styles.title}>Smart Notifications</div>
              <div style={styles.subtitle}>AI-powered proactive alerts</div>
            </div>
          </div>
        </div>
        <div style={styles.loadingContainer}>
          <RefreshCw size={24} style={styles.loadingIcon} />
          <div style={styles.loadingText}>Generating smart notifications...</div>
        </div>
      </div>
    );
  }

  return (
    <div style={styles.container}>
      <div style={styles.header}>
        <div style={styles.titleSection}>
          <Bell size={20} style={styles.titleIcon} />
          <div>
            <div style={styles.title}>Smart Notifications</div>
            <div style={styles.subtitle}>AI-powered proactive alerts</div>
          </div>
        </div>
        <div style={styles.headerActions}>
          {lastRefresh && (
            <div style={styles.lastRefresh}>
              Last refreshed: {lastRefresh.toLocaleTimeString()}
            </div>
          )}
          <button
            style={styles.refreshButton}
            onClick={fetchSmartNotifications}
            disabled={loading}
          >
            <RefreshCw size={16} style={{ 
              ...styles.refreshIcon,
              animation: loading ? "spin 1s linear infinite" : "none"
            }} />
            Refresh
          </button>
        </div>
      </div>

      {error && (
        <div style={styles.errorSection}>
          <AlertTriangle size={16} style={styles.errorIcon} />
          {error}
        </div>
      )}

      {notifications.length === 0 && !loading ? (
        <div style={styles.emptyState}>
          <CheckCircle size={48} style={styles.emptyIcon} />
          <div style={styles.emptyTitle}>No alerts at this time</div>
          <div style={styles.emptyDescription}>
            Your system is running smoothly. Check back later for proactive alerts.
          </div>
        </div>
      ) : (
        <div style={styles.notificationsList}>
          {notifications.map((notification, index) => (
            <div
              key={index}
              style={{
                ...styles.notificationCard,
                background: getPriorityColor(notification.priority),
                borderColor: getPriorityBorderColor(notification.priority),
              }}
            >
              <div style={styles.notificationHeader}>
                <div style={styles.notificationPriority}>
                  {getPriorityIcon(notification.priority)}
                  <span style={styles.priorityText}>{notification.priority}</span>
                </div>
                <div style={styles.notificationTitle}>{notification.title}</div>
              </div>
              
              <div style={styles.notificationDescription}>
                {notification.description}
              </div>
              
              <div style={styles.notificationAction}>
                <strong>Recommended Action:</strong> {notification.action}
              </div>
              
              {notification.impact && (
                <div style={styles.notificationImpact}>
                  <strong>Impact:</strong> {notification.impact}
                </div>
              )}
              
              {notification.scope && (
                <div style={styles.notificationScope}>
                  <strong>Scope:</strong> {notification.scope}
                </div>
              )}
            </div>
          ))}
        </div>
      )}

      <div style={styles.footer}>
        <div style={styles.footerText}>
          Smart notifications analyze your system data to identify issues before they become problems.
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
  lastRefresh: {
    fontSize: 12,
    color: "#64748b",
  },
  refreshButton: {
    display: "flex",
    alignItems: "center",
    gap: 6,
    padding: "6px 12px",
    border: "1px solid #d1d5db",
    borderRadius: 6,
    background: "white",
    color: "#64748b",
    fontSize: 12,
    cursor: "pointer",
    transition: "all 0.2s ease",
  },
  refreshIcon: {
    color: "var(--primary, #4a90e2)",
  },
  loadingContainer: {
    display: "flex",
    flexDirection: "column",
    alignItems: "center",
    padding: 40,
  },
  loadingIcon: {
    color: "var(--primary, #4a90e2)",
    marginBottom: 12,
    animation: "spin 1s linear infinite",
  },
  loadingText: {
    color: "#64748b",
    fontSize: 14,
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
  emptyState: {
    display: "flex",
    flexDirection: "column",
    alignItems: "center",
    padding: 40,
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
  notificationsList: {
    display: "flex",
    flexDirection: "column",
    gap: 12,
  },
  notificationCard: {
    padding: 16,
    borderRadius: 8,
    border: "1px solid",
    transition: "all 0.2s ease",
  },
  notificationHeader: {
    display: "flex",
    alignItems: "center",
    gap: 12,
    marginBottom: 12,
  },
  notificationPriority: {
    display: "flex",
    alignItems: "center",
    gap: 6,
    padding: "4px 8px",
    borderRadius: 4,
    background: "white",
    fontSize: 12,
    fontWeight: 600,
  },
  priorityText: {
    fontSize: 12,
    fontWeight: 600,
  },
  notificationTitle: {
    fontSize: 16,
    fontWeight: 600,
    color: "#1e293b",
    flex: 1,
  },
  notificationDescription: {
    fontSize: 14,
    color: "#374151",
    marginBottom: 12,
    lineHeight: 1.5,
  },
  notificationAction: {
    fontSize: 13,
    color: "#1f2937",
    marginBottom: 8,
  },
  notificationImpact: {
    fontSize: 13,
    color: "#6b7280",
    marginBottom: 4,
  },
  notificationScope: {
    fontSize: 13,
    color: "#6b7280",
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

export default SmartNotifications;
