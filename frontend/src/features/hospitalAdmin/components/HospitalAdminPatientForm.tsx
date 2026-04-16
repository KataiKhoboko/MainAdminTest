import React, { useEffect, useState } from "react";

type PatientFormValue = {
  id?: string;
  fullName: string;
  sex: "MALE" | "FEMALE";
  age: number;
  phone: string;
  email?: string;
  status: "ACTIVE" | "DISABLED";
};

type Props = {
  mode: "create" | "edit";
  hospitalId: string;
  hospitalName: string;
  hospitalCode: string;
  districtCode: string;
  initialValue?: PatientFormValue;
  onCancel: () => void;
  onSubmit: (payload: {
    hospitalId: string;
    hospitalName: string;
    hospitalCode: string;
    districtCode: string;
    fullName: string;
    sex: "MALE" | "FEMALE";
    age: number;
    phone: string;
    email?: string;
    status: "ACTIVE" | "DISABLED";
    password: string;
  }) => Promise<void> | void;
  saving?: boolean;
};

const HospitalAdminPatientForm: React.FC<Props> = ({
  mode,
  hospitalId,
  hospitalName,
  hospitalCode,
  districtCode,
  initialValue,
  onCancel,
  onSubmit,
  saving = false,
}) => {
  const [fullName, setFullName] = useState("");
  const [sex, setSex] = useState<"MALE" | "FEMALE">("FEMALE");
  const [age, setAge] = useState<number>(18);
  const [phone, setPhone] = useState("");
  const [email, setEmail] = useState("");
  const [status, setStatus] = useState<"ACTIVE" | "DISABLED">("ACTIVE");
  const [password, setPassword] = useState("");
  const [error, setError] = useState("");

  useEffect(() => {
    if (!initialValue) return;
    setFullName(initialValue.fullName);
    setSex(initialValue.sex);
    setAge(initialValue.age);
    setPhone(initialValue.phone);
    setEmail(initialValue.email || "");
    setStatus(initialValue.status);
    setPassword("");
  }, [initialValue]);

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError("");

    if (!fullName.trim()) return setError("Full name is required.");
    if (!phone.trim()) return setError("Phone is required.");
    if (!Number.isFinite(age) || age < 0 || age > 130) return setError("Age is invalid.");
    if (mode === "create" && password.trim().length < 4) {
      return setError("Password must be at least 4 characters.");
    }

    try {
      await onSubmit({
        hospitalId,
        hospitalName,
        hospitalCode,
        districtCode,
        fullName: fullName.trim(),
        sex,
        age,
        phone: phone.trim(),
        email: email.trim(),
        status,
        password: password.trim(),
      });
    } catch (e: any) {
      setError(e?.message || "Failed to save patient.");
    }
  };

  return (
    <form onSubmit={submit} style={styles.form}>
      <div style={styles.infoBox}>
        <div style={styles.infoTitle}>Hospital</div>
        <div style={styles.infoText}>
          {hospitalName} — {districtCode}-{hospitalCode}
        </div>
      </div>

      <label style={styles.label}>
        Full Name
        <input style={styles.input} value={fullName} onChange={(e) => setFullName(e.target.value)} disabled={saving} />
      </label>

      <div style={styles.grid2}>
        <label style={styles.label}>
          Sex
          <select style={styles.input} value={sex} onChange={(e) => setSex(e.target.value as any)} disabled={saving}>
            <option value="MALE">MALE</option>
            <option value="FEMALE">FEMALE</option>
          </select>
        </label>

        <label style={styles.label}>
          Age
          <input
            style={styles.input}
            type="number"
            value={age}
            min={0}
            max={130}
            onChange={(e) => setAge(Number(e.target.value))}
            disabled={saving}
          />
        </label>
      </div>

      <label style={styles.label}>
        Phone
        <input style={styles.input} value={phone} onChange={(e) => setPhone(e.target.value)} disabled={saving} />
      </label>

      <label style={styles.label}>
        Email (optional)
        <input style={styles.input} value={email} onChange={(e) => setEmail(e.target.value)} disabled={saving} />
      </label>

      <label style={styles.label}>
        Status
        <select style={styles.input} value={status} onChange={(e) => setStatus(e.target.value as any)} disabled={saving}>
          <option value="ACTIVE">ACTIVE</option>
          <option value="DISABLED">DISABLED</option>
        </select>
      </label>

      <label style={styles.label}>
        {mode === "create" ? "Password" : "New Password (optional)"}
        <input
          style={styles.input}
          type="password"
          value={password}
          onChange={(e) => setPassword(e.target.value)}
          disabled={saving}
          placeholder={mode === "create" ? "Enter patient password" : "Leave blank to keep current password"}
        />
      </label>

      {error ? <div style={styles.error}>{error}</div> : null}

      <div style={styles.actions}>
        <button type="button" style={styles.btnGhost} onClick={onCancel} disabled={saving}>
          Cancel
        </button>
        <button type="submit" style={styles.btnPrimary} disabled={saving}>
          {saving ? "Saving..." : mode === "create" ? "Create Patient" : "Update Patient"}
        </button>
      </div>
    </form>
  );
};

const styles: Record<string, React.CSSProperties> = {
  form: { display: "grid", gap: 12 },
  infoBox: {
    background: "#f8fafc",
    border: "1px solid #e5eaf2",
    borderRadius: 12,
    padding: 12,
  },
  infoTitle: { fontSize: 12, opacity: 0.75, fontWeight: 800 },
  infoText: { marginTop: 4, fontWeight: 1000, color: "#0f172a" },
  grid2: { display: "grid", gridTemplateColumns: "repeat(auto-fit, minmax(220px, 1fr))", gap: 12 },
  label: { display: "grid", gap: 6, fontWeight: 900, color: "#0f172a" },
  input: {
    border: "1px solid #cfd7e3",
    borderRadius: 12,
    padding: "10px 12px",
    outline: "none",
    fontWeight: 800,
  },
  error: {
    background: "#fff1f2",
    border: "1px solid #ffd3d3",
    color: "#b42318",
    padding: "10px 12px",
    borderRadius: 10,
    fontWeight: 700,
  },
  actions: { display: "flex", justifyContent: "flex-end", gap: 10, marginTop: 6 },
  btnPrimary: {
    border: "none",
    padding: "10px 14px",
    borderRadius: 10,
    cursor: "pointer",
    background: "#10b981",
    color: "white",
    fontWeight: 800,
  },
  btnGhost: {
    border: "1px solid #cfd7e3",
    padding: "10px 14px",
    borderRadius: 10,
    cursor: "pointer",
    background: "white",
    color: "#0f172a",
    fontWeight: 800,
  },
};

export default HospitalAdminPatientForm;