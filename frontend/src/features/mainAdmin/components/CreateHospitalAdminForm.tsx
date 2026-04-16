import React, { useEffect, useMemo, useState } from "react";
import type { HospitalRow } from "./HospitalTable";
import type { HospitalAdminRow } from "./HospitalAdminsTable";

export type HospitalAdminStatus = "ACTIVE" | "DISABLED";

export type CreateHospitalAdminPayload = Omit<HospitalAdminRow, "createdAt"> & {
  password: string;
};

type Props = {
  hospitals: HospitalRow[];
  existingAdmins: HospitalAdminRow[];
  maxAdminsPerHospital: number;
  allowedCountryCodes: string[];
  onCancel: () => void;
  onCreate: (admin: CreateHospitalAdminPayload) => void | Promise<void>;
  saving?: boolean;
  initialData?: HospitalAdminRow;
  isEditMode?: boolean;
};

const COUNTRY_CODE_META: Record<string, { country: string }> = {
  "+1": { country: "United States/Canada" },
  "+27": { country: "South Africa" },
  "+33": { country: "France" },
  "+44": { country: "United Kingdom" },
  "+266": { country: "Lesotho" },
};

function makeAdminId() {
  const rand = Math.floor(1000 + Math.random() * 9000);
  return `ADMIN-${rand}`;
}

function formatCountryCodeLabel(code: string) {
  const meta = COUNTRY_CODE_META[code];
  if (!meta) return code;
  return `${meta.country} (${code})`;
}

function digitsOnly(value: string) {
  return value.replace(/\D/g, "");
}

const CreateHospitalAdminForm: React.FC<Props> = ({
  hospitals,
  existingAdmins,
  maxAdminsPerHospital,
  allowedCountryCodes,
  onCancel,
  onCreate,
  saving = false,
  initialData,
  isEditMode = false,
}) => {
  const [fullName, setFullName] = useState("");
  const [email, setEmail] = useState("");
  const [countryCode, setCountryCode] = useState(allowedCountryCodes[0] || "+266");
  const [phone, setPhone] = useState("");
  const [selectedHospitalIds, setSelectedHospitalIds] = useState<string[]>([]);
  const [status, setStatus] = useState<HospitalAdminStatus>("ACTIVE");
  const [password, setPassword] = useState("1234");
  const [confirmPassword, setConfirmPassword] = useState("1234");
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (!initialData) return;

    setFullName(initialData.fullName);
    setEmail(initialData.email);

    const phoneParts = initialData.phone.split(" ");
    if (phoneParts.length > 1) {
      setCountryCode(phoneParts[0]);
      setPhone(phoneParts.slice(1).join(" "));
    } else {
      setPhone(initialData.phone);
    }

    const initialIds =
      initialData.hospitalIds && initialData.hospitalIds.length > 0
        ? initialData.hospitalIds
        : initialData.hospitalId
          ? [initialData.hospitalId]
          : [];
    setSelectedHospitalIds(initialIds);
    setStatus(initialData.status);

    if (isEditMode) {
      setPassword("");
      setConfirmPassword("");
    }
  }, [initialData, isEditMode]);

  const selectedHospitals = useMemo(
    () => hospitals.filter((h) => selectedHospitalIds.includes(h.id)),
    [hospitals, selectedHospitalIds]
  );

  const activeCountByHospital = useMemo(() => {
    const map = new Map<string, number>();
    for (const hospital of hospitals) {
      const count = existingAdmins.filter((a) => {
        if (a.status !== "ACTIVE") return false;
        if (isEditMode && a.id === initialData?.id) return false;
        const ids = a.hospitalIds && a.hospitalIds.length > 0 ? a.hospitalIds : [a.hospitalId];
        return ids.includes(hospital.id);
      }).length;
      map.set(hospital.id, count);
    }
    return map;
  }, [existingAdmins, hospitals, isEditMode, initialData?.id]);

  const selectedHospitalsAtLimit = useMemo(
    () =>
      selectedHospitalIds.filter((id) => (activeCountByHospital.get(id) || 0) >= maxAdminsPerHospital),
    [activeCountByHospital, maxAdminsPerHospital, selectedHospitalIds]
  );

  const toggleHospital = (hospitalId: string) => {
    setSelectedHospitalIds((prev) =>
      prev.includes(hospitalId) ? prev.filter((id) => id !== hospitalId) : [...prev, hospitalId]
    );
  };

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);

    const cleanName = fullName.trim();
    const cleanEmail = email.trim().toLowerCase();
    const cleanPhone = phone.trim();
    const cleanPassword = password.trim();

    if (!cleanName) return setError("Full name is required.");
    if (!cleanEmail) return setError("Email is required.");
    if (!cleanPhone) return setError("Phone number is required.");
    if (countryCode === "+266" && digitsOnly(cleanPhone).length !== 8) {
      return setError("Invalid phone number for the selected country code. Lesotho numbers should have 8 digits.");
    }
    if (selectedHospitalIds.length === 0) return setError("Please select at least one hospital.");
    if (selectedHospitalsAtLimit.length > 0 && !isEditMode) {
      return setError(`Some selected hospitals already reached the limit of ${maxAdminsPerHospital} active admins.`);
    }

    if (!isEditMode) {
      if (!cleanPassword) return setError("Password is required.");
      if (cleanPassword.length < 4) return setError("Password must be at least 4 characters.");
      if (cleanPassword !== confirmPassword.trim()) return setError("Passwords do not match.");
    }

    if (!isEditMode) {
      const duplicateEmail = existingAdmins.some((a) => a.email.trim().toLowerCase() === cleanEmail);
      if (duplicateEmail) return setError("An admin with this email already exists.");

      const normalizedPhone = `${countryCode}${cleanPhone}`.replace(/\s+/g, "");
      const duplicatePhone = existingAdmins.some((a) => a.phone.replace(/\s+/g, "") === normalizedPhone);
      if (duplicatePhone) return setError("An admin with this phone already exists.");
    }

    const hospitalNames = selectedHospitals.map((h) => h.name);
    const primaryHospitalId = selectedHospitals[0]?.id || "";
    const primaryHospitalName = selectedHospitals[0]?.name || "";

    try {
      await onCreate({
        id: initialData?.id || makeAdminId(),
        fullName: cleanName,
        email: cleanEmail,
        phone: `${countryCode} ${cleanPhone}`,
        hospitalId: primaryHospitalId,
        hospitalName: primaryHospitalName,
        hospitalIds: selectedHospitalIds,
        hospitalNames,
        status,
        password: isEditMode ? "" : cleanPassword,
      });

      if (!isEditMode) {
        setFullName("");
        setEmail("");
        setCountryCode(allowedCountryCodes[0] || "+266");
        setPhone("");
        setSelectedHospitalIds([]);
        setStatus("ACTIVE");
        setPassword("1234");
        setConfirmPassword("1234");
      }
    } catch (e: any) {
      setError(e?.message || "Failed to save hospital admin.");
    }
  };

  return (
    <form onSubmit={submit} style={styles.form}>
      <div style={styles.row}>
        <label style={styles.label}>Full Name</label>
        <input
          style={styles.input}
          value={fullName}
          onChange={(e) => setFullName(e.target.value)}
          placeholder="e.g. Thabiso Mokhele"
          disabled={saving}
        />
      </div>

      <div style={styles.row}>
        <label style={styles.label}>Email</label>
        <input
          style={styles.input}
          type="email"
          value={email}
          onChange={(e) => setEmail(e.target.value)}
          placeholder="e.g. admin@hospital.org"
          disabled={saving}
        />
      </div>

      <div style={styles.grid2}>
        <div style={styles.row}>
          <label style={styles.label}>Country Code</label>
          <select
            style={styles.input}
            value={countryCode}
            onChange={(e) => setCountryCode(e.target.value)}
            disabled={saving}
          >
            {allowedCountryCodes.map((code) => (
              <option key={code} value={code}>
                {formatCountryCodeLabel(code)}
              </option>
            ))}
          </select>
        </div>

        <div style={styles.row}>
          <label style={styles.label}>Phone Number</label>
          <input
            style={styles.input}
            value={phone}
            onChange={(e) => setPhone(e.target.value)}
            placeholder={countryCode === "+266" ? "e.g. 59990304" : "Enter phone number"}
            maxLength={countryCode === "+266" ? 8 : undefined}
            disabled={saving}
          />
        </div>
      </div>

      <div style={styles.row}>
        <label style={styles.label}>Hospitals (select one or more)</label>
        <div style={styles.multiSelect}>
          {hospitals.map((h) => {
            const selected = selectedHospitalIds.includes(h.id);
            const activeCount = activeCountByHospital.get(h.id) || 0;
            const isAtLimit = activeCount >= maxAdminsPerHospital;
            return (
              <label key={h.id} style={{ ...styles.hospitalOption, ...(selected ? styles.hospitalOptionSelected : {}) }}>
                <input
                  type="checkbox"
                  checked={selected}
                  onChange={() => toggleHospital(h.id)}
                  disabled={saving}
                />
                <span>
                  {h.name} ({h.location}) - Active admins: {activeCount}/{maxAdminsPerHospital}
                  {isAtLimit ? " (limit reached)" : ""}
                </span>
              </label>
            );
          })}
        </div>
        <div style={styles.hint}>
          Selected: <b>{selectedHospitals.length}</b> hospital(s). First selected hospital becomes primary for legacy compatibility.
        </div>
      </div>

      {!isEditMode && (
        <div style={styles.grid2}>
          <div style={styles.row}>
            <label style={styles.label}>Password</label>
            <input
              style={styles.input}
              type="password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              disabled={saving}
            />
          </div>

          <div style={styles.row}>
            <label style={styles.label}>Confirm Password</label>
            <input
              style={styles.input}
              type="password"
              value={confirmPassword}
              onChange={(e) => setConfirmPassword(e.target.value)}
              disabled={saving}
            />
          </div>
        </div>
      )}

      <div style={styles.row}>
        <label style={styles.label}>Status</label>
        <select
          style={styles.input}
          value={status}
          onChange={(e) => setStatus(e.target.value as HospitalAdminStatus)}
          disabled={saving}
        >
          <option value="ACTIVE">ACTIVE</option>
          <option value="DISABLED">DISABLED</option>
        </select>
      </div>

      {error ? <div style={styles.error}>{error}</div> : null}

      <div style={styles.actions}>
        <button type="button" style={styles.btnGhost} onClick={onCancel} disabled={saving}>
          Cancel
        </button>
        <button type="submit" style={styles.btnPrimary} disabled={saving}>
          {saving ? "Saving..." : isEditMode ? "Update Hospital Admin" : "Save Hospital Admin"}
        </button>
      </div>
    </form>
  );
};

const styles: Record<string, React.CSSProperties> = {
  form: { display: "grid", gap: 12 },
  row: { display: "grid", gap: 6 },
  grid2: { display: "grid", gridTemplateColumns: "repeat(auto-fit, minmax(220px, 1fr))", gap: 12 },
  label: { fontWeight: 800, fontSize: 13, color: "#000000" },
  input: {
    padding: "10px 12px",
    borderRadius: 10,
    border: "1px solid #cfd7e3",
    outline: "none",
    fontSize: 14,
  },
  multiSelect: {
    border: "1px solid #cfd7e3",
    borderRadius: 10,
    padding: 10,
    display: "grid",
    gap: 8,
    maxHeight: 220,
    overflowY: "auto",
  },
  hospitalOption: {
    display: "flex",
    alignItems: "center",
    gap: 10,
    fontSize: 13,
    padding: "6px 8px",
    borderRadius: 8,
    border: "1px solid transparent",
  },
  hospitalOptionSelected: {
    background: "#eef5ff",
    borderColor: "#bfd3ff",
  },
  hint: { fontSize: 12, opacity: 0.75 },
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
    color: "#000000",
    fontWeight: 800,
  },
};

export default CreateHospitalAdminForm;
