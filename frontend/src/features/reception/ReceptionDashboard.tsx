import { useState, useEffect, useMemo } from "react";
import './ReceptionDashboard.css';
import {
  loadPatientsByHospital,
  searchPatientsAcrossHospitals,
  createPatientByAdminFirestore,
  createConsultationBill,
  getPatientAccount,
  createPatientAccount,
  addPatientVisit,
  loadTodayVisitsByHospital,
  type PatientRow,
  type PatientVisit,
  type Prescription,
  type PatientAccount,
  type ConsultationBill,
  loadPrescriptionsByHospital,
  subscribeHospitalBills,
} from "../hospitalAdmin/hospitalAdminFirestore";
import { Search, Plus, CheckCircle, Calendar, Clock, Wallet, CreditCard } from "lucide-react";
import ReceptionAIPanel from "./ReceptionAIPanel";

type Props = {
  receptionistId: string;
  hospitalId: string;
};

type Tab = "search" | "register" | "visits" | "payments" | "processing";

export default function ReceptionDashboard({ receptionistId, hospitalId }: Props) {
  const [tab, setTab] = useState<Tab>("search");
  const [searchQuery, setSearchQuery] = useState("");
  const [selectedPatient, setSelectedPatient] = useState<PatientRow | null>(null);
  const [externalPatientResults, setExternalPatientResults] = useState<PatientRow[]>([]);
  const [patients, setPatients] = useState<PatientRow[]>([]);
  const [prescriptions, setPrescriptions] = useState<Prescription[]>([]);
  const [bills, setBills] = useState<ConsultationBill[]>([]);
  const [todayVisitRows, setTodayVisitRows] = useState<PatientVisit[]>([]);
  const [loading, setLoading] = useState(false);
  const [processingPayment, setProcessingPayment] = useState(false);
  const [processingServicePayment, setProcessingServicePayment] = useState(false);
  const [error, setError] = useState("");
  const [success, setSuccess] = useState("");
  const [selectedPrescriptionId, setSelectedPrescriptionId] = useState("");
  const [paymentAmount, setPaymentAmount] = useState("");
  const [paymentMethod, setPaymentMethod] = useState<"ACCOUNT_BALANCE" | "CASH" | "MPESA" | "ECOCASH">("ACCOUNT_BALANCE");
  const [paymentPhone, setPaymentPhone] = useState("");
  const [serviceDescription, setServiceDescription] = useState("Consultation");
  const [serviceCategory, setServiceCategory] = useState<"CONSULTATION" | "ADMISSION" | "OPERATION" | "LAB" | "MEDICATION" | "OTHER">("CONSULTATION");
  const [serviceAmount, setServiceAmount] = useState("15");
  const [serviceMethod, setServiceMethod] = useState<"ACCOUNT_BALANCE" | "CASH" | "MPESA" | "ECOCASH">("CASH");
  const [servicePhone, setServicePhone] = useState("");
  const [patientAccount, setPatientAccount] = useState<PatientAccount | null>(null);
  const [loadingPatientAccount, setLoadingPatientAccount] = useState(false);

  // Registration form state
  const [showRegisterForm, setShowRegisterForm] = useState(false);
  const [formData, setFormData] = useState({
    fullName: "",
    sex: "MALE" as "MALE" | "FEMALE",
    age: "",
    phone: "",
    email: "",
  });

  // Today's visits tracking
  const [todayVisits, setTodayVisits] = useState<string[]>([]);

  const ui = {
    page: { padding: 20, fontFamily: "system-ui, -apple-system, sans-serif" },
    header: { marginBottom: 24, display: "flex", justifyContent: "space-between", alignItems: "center" },
    h1: { fontSize: 28, fontWeight: 1000, margin: 0, color: "#1e293b" },
    sub: { fontSize: 13, opacity: 0.7, marginTop: 4 },
    tabs: { display: "flex", gap: 8, borderBottom: "1px solid #e2e8f0", marginBottom: 24 },
    tab: { padding: "12px 16px", border: "none", background: "none", cursor: "pointer", borderRadius: "8px 8px 0 0", fontSize: 14, fontWeight: 500 },
    tabActive: { padding: "12px 16px", border: "none", background: "var(--primary)", color: "white", cursor: "pointer", borderRadius: "8px 8px 0 0", fontSize: 14, fontWeight: 500 },
    section: { background: "white", borderRadius: 12, padding: 20, marginBottom: 16, border: "1px solid #e2e8f0" },
    sectionTitle: { fontSize: 18, fontWeight: 1000, marginBottom: 6, color: "#000000" },
    sectionSub: { fontSize: 13, opacity: 0.68, fontWeight: 800, color: "#666666" },
    search: { display: "flex", gap: 12, marginBottom: 16 },
    searchInput: { flex: 1, padding: "12px 16px", border: "1px solid #e2e8f0", borderRadius: 8, fontSize: 14 },
    searchBtn: { padding: "12px 20px", background: "var(--primary)", color: "white", border: "none", borderRadius: 8, cursor: "pointer", fontSize: 14, fontWeight: 500 },
    patientCard: { border: "1px solid #e2e8f0", borderRadius: 8, padding: 16, marginBottom: 12 },
    badge: { padding: "4px 10px", fontWeight: 1000, fontSize: 12, borderRadius: 999 },
    badgePaid: { background: "#dcfce7", border: "1px solid #bbf7d0", color: "#000000" },
    badgeNotPaid: { background: "#fff1f2", border: "1px solid #fecdd3", color: "#000000" },
    loading: { textAlign: "center" as const, padding: 40, color: "#666" },
    btn: { padding: "8px 16px", border: "1px solid #cfd7e3", background: "white", borderRadius: 8, cursor: "pointer", fontSize: 14 },
    btnGreen: { border: "1px solid var(--accent-green)", background: "var(--accent-green)", color: "white", fontSize: 14, cursor: "pointer", transition: "all 0.2s" },
    btnDisabled: { background: "#f3f4f6", color: "#9ca3af", cursor: "not-allowed", fontSize: 14 },
    error: { background: "#fee2e2", color: "white", padding: "12px 16px", borderRadius: 8, marginBottom: 16 },
    success: { background: "#10b981", color: "white", padding: "12px 16px", borderRadius: 8, marginBottom: 16 },
  };

  const loadData = async () => {
    setLoading(true);
    try {
      const [patientsData, prescriptionsData, visitsData] = await Promise.all([
        loadPatientsByHospital(hospitalId),
        loadPrescriptionsByHospital(hospitalId),
        loadTodayVisitsByHospital(hospitalId),
      ]);
      setPatients(patientsData);
      setPrescriptions(prescriptionsData);
      setTodayVisitRows(visitsData);
      // Extract patient IDs from today's visits
      setTodayVisits(visitsData.map(visit => visit.patientId));
    } catch (e: any) {
      setError(e?.message || "Failed to load data");
    } finally {
      setLoading(false);
    }
  };

  const reloadPrescriptions = async () => {
    try {
      console.log("=== RELOADING PRESCRIPTIONS FUNCTION ===");
      console.log("Reloading prescriptions...");
      const prescriptionsData = await loadPrescriptionsByHospital(hospitalId);
      console.log("Loaded prescriptions from Firestore:", prescriptionsData);
      
      const paidPrescriptions = prescriptionsData.filter(p => p.paymentStatus === "PAID");
      const notPaidPrescriptions = prescriptionsData.filter(p => p.paymentStatus === "NOT_PAID");
      const preparingPrescriptions = prescriptionsData.filter(p => p.status === "PREPARING");
      
      console.log("Prescription Summary:");
      console.log("- Total prescriptions:", prescriptionsData.length);
      console.log("- Paid prescriptions:", paidPrescriptions.length, paidPrescriptions.map(p => p.id));
      console.log("- Not paid prescriptions:", notPaidPrescriptions.length, notPaidPrescriptions.map(p => p.id));
      console.log("- Preparing prescriptions:", preparingPrescriptions.length, preparingPrescriptions.map(p => p.id));
      
      setPrescriptions(prescriptionsData);
      console.log("Updated local prescriptions state");
      console.log("=== RELOAD PRESCRIPTIONS END ===");
    } catch (e: any) {
      console.error("âŒ Failed to reload prescriptions:", e);
    }
  };

  const processPayment = async (prescriptionId: string) => {
    void prescriptionId;
    setError("Security policy: patients must complete payments from their own dashboard.");
  };

  const filteredPatients = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    if (!q) return patients;
    
    return patients.filter((p) =>
      p.id.toLowerCase().includes(q) ||
      p.fullName.toLowerCase().includes(q) ||
      p.phone.includes(q)
    );
  }, [patients, searchQuery]);

  const visiblePatients = useMemo(() => {
    const merged = [...filteredPatients];

    for (const patient of externalPatientResults) {
      if (!merged.some((existing) => existing.id === patient.id)) {
        merged.unshift(patient);
      }
    }

    return merged;
  }, [filteredPatients, externalPatientResults]);

  const selectedPatientUnpaidPrescriptions = useMemo(() => {
    if (!selectedPatient) return [];
    return prescriptions.filter(
      (p) => p.patientId === selectedPatient.id && p.paymentStatus === "NOT_PAID"
    );
  }, [prescriptions, selectedPatient]);

  const selectedPatientBills = useMemo(() => {
    if (!selectedPatient) return [];
    return bills.filter((bill) => bill.patientId === selectedPatient.id);
  }, [bills, selectedPatient]);

  const selectedPatientPendingServiceBills = useMemo(() => {
    return selectedPatientBills.filter(
      (bill) => bill.billType === "SERVICE" && bill.status !== "PAID"
    );
  }, [selectedPatientBills]);

  const paidHospitalBills = useMemo(() => {
    return bills.filter((bill) => bill.status === "PAID");
  }, [bills]);

  const pendingHospitalBills = useMemo(() => {
    return bills.filter((bill) => bill.status !== "PAID");
  }, [bills]);

  const markVisit = async (patient: PatientRow) => {
    try {
      const patientId = patient.id;

      // Save visit to Firestore
      await addPatientVisit({
        patientId,
        patientName: patient.fullName,
        hospitalId,
        hospitalName: `Hospital ${hospitalId}`,
        receptionistId,
        receptionistName: `Receptionist ${receptionistId}`,
        purpose: "General visit",
        notes: "",
      });

      await createConsultationBill({
        patientId,
        hospitalId,
        amount: 15,
        currency: "LSL",
        description: "Consultation",
        billType: "CONSULTATION",
        billCategory: "CONSULTATION",
        receptionistId,
        receptionistName: `Receptionist ${receptionistId}`,
      });

      // Update local state
      setTodayVisits(prev => [...prev, patientId]);
      setTodayVisitRows((prev) => [
        {
          id: `local-${Date.now()}`,
          patientId: patient.id,
          patientName: patient.fullName,
          hospitalId,
          hospitalName: `Hospital ${hospitalId}`,
          receptionistId,
          receptionistName: `Receptionist ${receptionistId}`,
          visitDate: new Date().toISOString().slice(0, 10),
          visitTimeISO: new Date().toISOString(),
          purpose: "General visit",
          notes: "",
          status: "ACTIVE",
        },
        ...prev,
      ]);
      setSuccess("Patient visit marked successfully!");
    } catch (e: any) {
      setError(e?.message || "Failed to mark visit");
    }
  };

  const handleSearchPatient = async (queryOverride?: string) => {
    const q = (queryOverride ?? searchQuery).trim();
    if (!q) {
      setExternalPatientResults([]);
      return;
    }

    try {
      const found = await searchPatientsAcrossHospitals(q);
      const outsideHospitalPatients = found.filter((patient) => patient.hospitalId !== hospitalId);
      if (outsideHospitalPatients.length > 0) {
        setExternalPatientResults(outsideHospitalPatients);
        setError("");
      } else {
        setExternalPatientResults([]);
      }
    } catch (e: any) {
      setExternalPatientResults([]);
      setError(e?.message || "Failed to search patients");
    }
  };

  const registerPatient = async () => {
    setError("");
    setSuccess("");

    if (!formData.fullName.trim()) {
      setError("Patient full name is required");
      return;
    }

    if (!formData.age || parseInt(formData.age) < 0 || parseInt(formData.age) > 120) {
      setError("Please enter a valid age");
      return;
    }

    if (!formData.phone.trim()) {
      setError("Phone number is required");
      return;
    }

    setLoading(true);
    try {
      await createPatientByAdminFirestore({
        hospitalId,
        hospitalName: `Hospital ${hospitalId}`,
        hospitalCode: "HOSP001",
        districtCode: "DIST001",
        fullName: formData.fullName.trim(),
        sex: formData.sex,
        age: parseInt(formData.age),
        phone: formData.phone.trim(),
        email: formData.email.trim() || undefined,
        password: "temp123",
      });

      // Reset form
      setFormData({
        fullName: "",
        sex: "MALE",
        age: "",
        phone: "",
        email: "",
      });
      setShowRegisterForm(false);

      // Reload patients
      await loadData();
      setSuccess("Patient registered successfully!");
    } catch (e: any) {
      setError(e?.message || "Failed to register patient");
    } finally {
      setLoading(false);
    }
  };

  const hasVisitedToday = (patientId: string) => {
    return todayVisits.includes(patientId);
  };

  const handleSelectPatient = async (patient: PatientRow) => {
    setSelectedPatient(patient);
    setPaymentPhone(patient.phone || "");
    setServicePhone(patient.phone || "");
    setError("");
    setSuccess("");
    setLoadingPatientAccount(true);
    try {
      let account = await getPatientAccount(patient.id, hospitalId);
      if (!account) {
        account = await createPatientAccount(patient.id, hospitalId, `Hospital ${hospitalId}`);
      }
      setPatientAccount(account);
    } catch (e: any) {
      setPatientAccount(null);
      setError(e?.message || "Failed to load patient account");
    } finally {
      setLoadingPatientAccount(false);
    }
  };

  const paySelectedPrescription = async () => {
    setProcessingPayment(true);
    setError("Security policy: patients must complete payments from their own dashboard.");
    setProcessingPayment(false);
  };

  const payHospitalService = async () => {
    if (!selectedPatient) {
      setError("Select a patient first.");
      return;
    }

    const amount = Number(serviceAmount);
    if (!Number.isFinite(amount) || amount <= 0) {
      setError("Enter a valid service amount.");
      return;
    }

    setProcessingServicePayment(true);
    setError("");
    setSuccess("");

    try {
      const normalizedCategory = serviceCategory;
      const normalizedBillType = normalizedCategory === "CONSULTATION" ? "CONSULTATION" : "SERVICE";
      const normalizedDescription =
        normalizedCategory === "CONSULTATION"
          ? "Consultation"
          : serviceDescription.trim() || normalizedCategory;
      const normalizedAmount = normalizedCategory === "CONSULTATION" ? 15 : amount;

      const billId = await createConsultationBill({
        patientId: selectedPatient.id,
        hospitalId,
        amount: normalizedAmount,
        currency: "LSL",
        description: normalizedDescription,
        billType: normalizedBillType,
        billCategory: normalizedCategory,
        receptionistId,
        receptionistName: `Receptionist ${receptionistId}`,
      });
      setSuccess(`Service bill ${billId} created. Patient should complete payment on their dashboard.`);
      setServiceAmount("");
      if (normalizedCategory !== "CONSULTATION") {
        setServiceDescription("");
      }
    } catch (e: any) {
      setError(e?.message || "Failed to create service bill");
    } finally {
      setProcessingServicePayment(false);
    }
  };

  useEffect(() => {
    loadData();
  }, [receptionistId, hospitalId]);

  useEffect(() => {
    const unsubscribe = subscribeHospitalBills(
      hospitalId,
      (nextBills) => {
        setBills(nextBills);
      },
      (e) => {
        setError(e?.message || "Failed to sync hospital bills");
      }
    );

    return () => unsubscribe();
  }, [hospitalId]);

  useEffect(() => {
    if (!selectedPatient) {
      setSelectedPrescriptionId("");
      return;
    }
    const firstUnpaid = selectedPatientUnpaidPrescriptions[0];
    setSelectedPrescriptionId(firstUnpaid ? firstUnpaid.id : "");
  }, [selectedPatient, selectedPatientUnpaidPrescriptions]);

  useEffect(() => {
    if (!searchQuery.trim()) {
      setExternalPatientResults([]);
      return;
    }
    void handleSearchPatient(searchQuery);
  }, [searchQuery]);

  const header = (
    <div style={ui.header}>
      <div>
        <div style={ui.h1}>Reception Dashboard</div>
        <div style={ui.sub}>
          Receptionist ID: <b>{receptionistId}</b> - Hospital: <b>{hospitalId}</b>
        </div>
      </div>
      <div style={ui.tabs}>
        <button
          style={tab === "search" ? ui.tabActive : ui.tab}
          onClick={() => setTab("search")}
        >
          <Search size={16} className="icon-sm" style={{ display: "inline", marginRight: 4 }} />
          Search Patient
        </button>
        <button
          style={tab === "register" ? ui.tabActive : ui.tab}
          onClick={() => setTab("register")}
        >
          <Plus size={16} className="icon-sm" style={{ display: "inline", marginRight: 4 }} />
          Register Patient
        </button>
        <button
          style={tab === "visits" ? ui.tabActive : ui.tab}
          onClick={() => setTab("visits")}
        >
          <Calendar size={16} className="icon-sm" style={{ display: "inline", marginRight: 4 }} />
          Today's Visits
        </button>
        <button
          style={tab === "payments" ? ui.tabActive : ui.tab}
          onClick={() => setTab("payments")}
        >
          <Wallet size={16} className="icon-sm" style={{ display: "inline", marginRight: 4 }} />
          Payments
        </button>
        <button
          style={tab === "processing" ? ui.tabActive : ui.tab}
          onClick={() => setTab("processing")}
        >
          <CreditCard size={16} className="icon-sm" style={{ display: "inline", marginRight: 4 }} />
          Payment Processing
        </button>
      </div>
    </div>
  );

  const searchContent = (
    <div style={ui.section}>
      <div style={ui.sectionTitle}>Search Patient</div>
      <div style={ui.sectionSub}>Search by Patient ID, Name, or Phone Number</div>
      <div style={ui.search}>
        <input
          style={ui.searchInput}
          placeholder="Search patients..."
          value={searchQuery}
          onChange={(e) => setSearchQuery(e.target.value)}
          onKeyDown={(e) => {
            if (e.key === "Enter") {
              void handleSearchPatient(searchQuery);
            }
          }}
        />
        <button
          style={ui.searchBtn}
          onClick={() => {
            void handleSearchPatient(searchQuery);
          }}
        >
          <Search size={16} style={{ display: "inline", marginRight: 4 }} />
          Search
        </button>
      </div>

      {loading ? (
        <div style={ui.loading}>Loading patients...</div>
      ) : visiblePatients.length === 0 ? (
        <div style={ui.loading}>No patients found</div>
      ) : (
        <div>
          {visiblePatients.map((patient) => (
            <div
              key={patient.id}
              style={{
                ...ui.patientCard,
                cursor: "pointer",
                border: selectedPatient?.id === patient.id ? "2px solid var(--primary)" : "1px solid #e2e8f0",
                background: selectedPatient?.id === patient.id ? "#f8fbff" : "white",
              }}
              onClick={() => handleSelectPatient(patient)}
            >
              <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
                <div>
                  <div style={{ fontWeight: 800, fontSize: 14, color: "#000000" }}>
                    {patient.fullName}
                  </div>
                  <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                    ID: {patient.id} - {patient.sex} - {patient.age} years - {patient.phone}
                  </div>
                  {patient.hospitalId !== hospitalId ? (
                    <div style={{ fontSize: 12, marginTop: 4, color: "#0f766e", fontWeight: 800 }}>
                      Registered at: {patient.hospitalName || patient.hospitalId}
                    </div>
                  ) : null}
                </div>
                <div style={{ display: "flex", gap: 8 }}>
                  <button
                    style={hasVisitedToday(patient.id) ? { ...ui.btn, ...ui.btnDisabled } : ui.btnGreen}
                    onClick={(e) => {
                      e.stopPropagation();
                      void markVisit(patient);
                    }}
                    disabled={hasVisitedToday(patient.id) || loading}
                  >
                    {hasVisitedToday(patient.id) ? "Visited" : "Mark Visit"}
                  </button>
                  {hasVisitedToday(patient.id) ? (
                    <span style={{ ...ui.badge, ...ui.badgePaid }}>
                      <CheckCircle size={12} style={{ display: "inline", marginRight: 4 }} />
                      Visited Today
                    </span>
                  ) : null}
                </div>
              </div>
            </div>
          ))}
        </div>
      )}

      {selectedPatient ? (
        <div style={{ ...ui.section, marginTop: 16, border: "1px solid #dbeafe", background: "#f8fbff" }}>
          <div style={{ fontSize: 16, fontWeight: 900, color: "#000000", marginBottom: 6 }}>
            Payment Panel: {selectedPatient.fullName} ({selectedPatient.id})
          </div>
          <div style={{ fontSize: 13, color: "#4b5563", marginBottom: 12 }}>
            Clicked patient is active. Payment actions are restricted to the patient dashboard.
          </div>
          <div style={{ fontSize: 12, color: "#0f766e", marginBottom: 12, fontWeight: 800 }}>
            Registered Hospital: {selectedPatient.hospitalName || selectedPatient.hospitalId}
          </div>

          <div style={{ display: "flex", gap: 12, flexWrap: "wrap", marginBottom: 12 }}>
            <div style={{ minWidth: 220 }}>
              <div style={{ fontSize: 12, color: "#6b7280" }}>Account Balance</div>
              <div style={{ fontSize: 18, fontWeight: 900, color: "#111827" }}>
                {loadingPatientAccount ? "Loading..." : `LSL ${Number(patientAccount?.balance || 0).toFixed(2)}`}
              </div>
            </div>
            <div style={{ minWidth: 220 }}>
              <div style={{ fontSize: 12, color: "#6b7280" }}>Unpaid Prescriptions</div>
              <div style={{ fontSize: 18, fontWeight: 900, color: "#111827" }}>
                {selectedPatientUnpaidPrescriptions.length}
              </div>
            </div>
            <div style={{ minWidth: 220 }}>
              <div style={{ fontSize: 12, color: "#6b7280" }}>Pending Service Bills</div>
              <div style={{ fontSize: 18, fontWeight: 900, color: "#111827" }}>
                {selectedPatientPendingServiceBills.length}
              </div>
            </div>
          </div>

          {selectedPatientUnpaidPrescriptions.length === 0 ? (
            <div style={{ ...ui.loading, padding: 14 }}>No unpaid prescriptions for this patient.</div>
          ) : (
            <div style={{ display: "grid", gap: 10 }}>
              <div>
                <label style={{ display: "block", marginBottom: 4 }}>Prescription</label>
                <select
                  value={selectedPrescriptionId}
                  onChange={(e) => setSelectedPrescriptionId(e.target.value)}
                  style={{ width: "100%", padding: "10px 12px", border: "1px solid #d1d5db", borderRadius: 8 }}
                >
                  {selectedPatientUnpaidPrescriptions.map((rx) => (
                    <option key={rx.id} value={rx.id}>
                      {rx.id} - {rx.doctorName} - {rx.createdAtISO.slice(0, 10)}
                    </option>
                  ))}
                </select>
              </div>

              <div>
                <label style={{ display: "block", marginBottom: 4 }}>Amount (LSL)</label>
                <input
                  type="number"
                  value={paymentAmount}
                  onChange={(e) => setPaymentAmount(e.target.value)}
                  placeholder="Enter amount to charge"
                  style={{ width: "100%", padding: "10px 12px", border: "1px solid #d1d5db", borderRadius: 8 }}
                />
              </div>

              <div>
                <label style={{ display: "block", marginBottom: 4 }}>Payment Method</label>
                <select
                  value={paymentMethod}
                  onChange={(e) => setPaymentMethod(e.target.value as "ACCOUNT_BALANCE" | "CASH" | "MPESA" | "ECOCASH")}
                  style={{ width: "100%", padding: "10px 12px", border: "1px solid #d1d5db", borderRadius: 8 }}
                >
                  <option value="ACCOUNT_BALANCE">Account Balance</option>
                  <option value="CASH">Cash</option>
                  <option value="MPESA">MPESA</option>
                  <option value="ECOCASH">EcoCash</option>
                </select>
              </div>

              {(paymentMethod === "MPESA" || paymentMethod === "ECOCASH") ? (
                <div>
                  <label style={{ display: "block", marginBottom: 4 }}>Phone Number</label>
                  <input
                    type="tel"
                    value={paymentPhone}
                    onChange={(e) => setPaymentPhone(e.target.value)}
                    placeholder="Enter mobile money phone"
                    style={{ width: "100%", padding: "10px 12px", border: "1px solid #d1d5db", borderRadius: 8 }}
                  />
                </div>
              ) : null}

              <button
                style={{ ...ui.btnGreen, padding: "10px 14px", width: "fit-content" }}
                onClick={paySelectedPrescription}
                disabled={processingPayment || true}
              >
                {processingPayment ? "Checking..." : "Patient Pays On Dashboard"}
              </button>
            </div>
          )}

          <div style={{ marginTop: 16, paddingTop: 16, borderTop: "1px solid #dbeafe" }}>
            <div style={{ fontSize: 15, fontWeight: 900, color: "#111827", marginBottom: 10 }}>
              Hospital Service Payment
            </div>
            <div style={{ display: "grid", gap: 10 }}>
              <div>
                <label style={{ display: "block", marginBottom: 4 }}>Service Description</label>
                <select
                  value={serviceCategory}
                  onChange={(e) => {
                    const nextCategory = e.target.value as "CONSULTATION" | "ADMISSION" | "OPERATION" | "LAB" | "MEDICATION" | "OTHER";
                    setServiceCategory(nextCategory);
                    if (nextCategory === "CONSULTATION") {
                      setServiceDescription("Consultation");
                      setServiceAmount("15");
                    } else if (serviceDescription === "Consultation") {
                      setServiceDescription("");
                      setServiceAmount("");
                    }
                  }}
                  style={{ width: "100%", padding: "10px 12px", border: "1px solid #d1d5db", borderRadius: 8, marginBottom: 10 }}
                >
                  <option value="CONSULTATION">Consultation</option>
                  <option value="ADMISSION">Admission</option>
                  <option value="OPERATION">Operation</option>
                  <option value="LAB">Lab</option>
                  <option value="MEDICATION">Medication</option>
                  <option value="OTHER">Other</option>
                </select>
                <input
                  type="text"
                  value={serviceDescription}
                  onChange={(e) => setServiceDescription(e.target.value)}
                  placeholder="e.g. Admission bill, Operation fee, Lab fee"
                  disabled={serviceCategory === "CONSULTATION"}
                  style={{ width: "100%", padding: "10px 12px", border: "1px solid #d1d5db", borderRadius: 8 }}
                />
              </div>
              <div>
                <label style={{ display: "block", marginBottom: 4 }}>Amount (LSL)</label>
                <input
                  type="number"
                  value={serviceAmount}
                  onChange={(e) => setServiceAmount(e.target.value)}
                  placeholder="Enter service amount"
                  disabled={serviceCategory === "CONSULTATION"}
                  style={{ width: "100%", padding: "10px 12px", border: "1px solid #d1d5db", borderRadius: 8 }}
                />
                {serviceCategory === "CONSULTATION" ? (
                  <div style={{ fontSize: 12, color: "#666666", marginTop: 4 }}>
                    Consultation is the same as visit fee and is fixed at LSL 15.00.
                  </div>
                ) : null}
              </div>
              <div>
                <label style={{ display: "block", marginBottom: 4 }}>Payment Method</label>
                <select
                  value={serviceMethod}
                  onChange={(e) => setServiceMethod(e.target.value as "ACCOUNT_BALANCE" | "CASH" | "MPESA" | "ECOCASH")}
                  style={{ width: "100%", padding: "10px 12px", border: "1px solid #d1d5db", borderRadius: 8 }}
                >
                  <option value="CASH">Cash</option>
                  <option value="ACCOUNT_BALANCE">Account Balance</option>
                  <option value="MPESA">MPESA</option>
                  <option value="ECOCASH">EcoCash</option>
                </select>
              </div>
              {(serviceMethod === "MPESA" || serviceMethod === "ECOCASH") ? (
                <div>
                  <label style={{ display: "block", marginBottom: 4 }}>Phone Number</label>
                  <input
                    type="tel"
                    value={servicePhone}
                    onChange={(e) => setServicePhone(e.target.value)}
                    placeholder="Enter mobile money phone"
                    style={{ width: "100%", padding: "10px 12px", border: "1px solid #d1d5db", borderRadius: 8 }}
                  />
                </div>
              ) : null}
              <button
                style={{ ...ui.btnGreen, padding: "10px 14px", width: "fit-content" }}
                onClick={payHospitalService}
                disabled={processingServicePayment}
              >
                {processingServicePayment ? "Creating..." : "Create Service Bill (Patient Pays On Dashboard)"}
              </button>
            </div>
          </div>

          <div style={{ marginTop: 16, paddingTop: 16, borderTop: "1px solid #dbeafe" }}>
            <div style={{ fontSize: 15, fontWeight: 900, color: "#111827", marginBottom: 10 }}>
              Live Service Bill Status
            </div>
            {selectedPatientBills.length === 0 ? (
              <div style={{ ...ui.loading, padding: 14 }}>No bills created for this patient yet.</div>
            ) : (
              <div style={{ display: "grid", gap: 10 }}>
                {selectedPatientBills.slice(0, 5).map((bill) => {
                  const remaining = Math.max(0, Number(bill.amount || 0) - Number(bill.paidAmount || 0));
                  const badgeStyle =
                    bill.status === "PAID"
                      ? { ...ui.badge, ...ui.badgePaid }
                      : { ...ui.badge, ...ui.badgeNotPaid };

                  return (
                    <div key={bill.id} style={{ ...ui.patientCard, marginBottom: 0 }}>
                      <div style={{ display: "flex", justifyContent: "space-between", gap: 12, alignItems: "flex-start" }}>
                        <div>
                          <div style={{ fontWeight: 800, fontSize: 14, color: "#000000" }}>
                            {bill.description}
                          </div>
                          <div style={{ fontSize: 12, color: "#666666", marginTop: 4 }}>
                            {bill.billId} • {bill.billType} • {new Date(bill.createdAtISO).toLocaleString()}
                          </div>
                          <div style={{ fontSize: 12, color: "#666666", marginTop: 4 }}>
                            Total: {bill.currency} {Number(bill.amount || 0).toFixed(2)} • Paid: {bill.currency} {Number(bill.paidAmount || 0).toFixed(2)} • Remaining: {bill.currency} {remaining.toFixed(2)}
                          </div>
                          <div style={{ fontSize: 12, color: "#666666", marginTop: 4 }}>
                            Method: {bill.paymentMethod || "Waiting for patient approval"}
                          </div>
                        </div>
                        <span style={badgeStyle}>
                          {bill.status === "PAID" ? "Paid" : bill.status === "PARTIAL" ? "Part Paid" : "Pending"}
                        </span>
                      </div>
                    </div>
                  );
                })}
              </div>
            )}
          </div>
        </div>
      ) : null}

      <ReceptionAIPanel
        patients={patients}
        prescriptions={prescriptions}
        bills={bills}
        todayVisits={todayVisitRows}
        hospitalId={hospitalId}
        hospitalName={hospitalId}
      />
    </div>
  );

  const registerContent = (
    <div style={ui.section}>
      <div style={{ fontSize: 18, fontWeight: 1000, marginBottom: 6, color: "#000000" }}>
        Register New Patient
      </div>
      <div style={{ fontSize: 13, opacity: 0.68, fontWeight: 800, color: "#666666" }}>
        Add new patient to hospital system
      </div>

      {showRegisterForm ? (
        <div>
          <div style={{ marginBottom: 16 }}>
            <label style={{ display: "block", marginBottom: 4 }}>Full Name</label>
            <input
              style={{ width: "100%", padding: "8px 12px", border: "1px solid #e2e8f0", borderRadius: 8, marginBottom: 8 }}
              value={formData.fullName}
              onChange={(e) => setFormData({ ...formData, fullName: e.target.value })}
              placeholder="Enter patient full name"
            />
          </div>

          <div style={{ marginBottom: 16 }}>
            <label style={{ display: "block", marginBottom: 4 }}>Sex</label>
            <select
              style={{ width: "100%", padding: "8px 12px", border: "1px solid #e2e8f0", borderRadius: 8, marginBottom: 8 }}
              value={formData.sex}
              onChange={(e) => setFormData({ ...formData, sex: e.target.value as "MALE" | "FEMALE" })}
            >
              <option value="MALE">Male</option>
              <option value="FEMALE">Female</option>
            </select>
          </div>

          <div style={{ marginBottom: 16 }}>
            <label style={{ display: "block", marginBottom: 4 }}>Age</label>
            <input
              type="number"
              style={{ width: "100%", padding: "8px 12px", border: "1px solid #e2e8f0", borderRadius: 8, marginBottom: 8 }}
              value={formData.age}
              onChange={(e) => setFormData({ ...formData, age: e.target.value })}
              placeholder="Enter patient age"
            />
          </div>

          <div style={{ marginBottom: 16 }}>
            <label style={{ display: "block", marginBottom: 4 }}>Phone Number</label>
            <input
              style={{ width: "100%", padding: "8px 12px", border: "1px solid #e2e8f0", borderRadius: 8, marginBottom: 8 }}
              value={formData.phone}
              onChange={(e) => setFormData({ ...formData, phone: e.target.value })}
              placeholder="Enter phone number"
            />
          </div>

          <div style={{ marginBottom: 16 }}>
            <label style={{ display: "block", marginBottom: 4 }}>Email (Optional)</label>
            <input
              type="email"
              style={{ width: "100%", padding: "8px 12px", border: "1px solid #e2e8f0", borderRadius: 8, marginBottom: 8 }}
              value={formData.email}
              onChange={(e) => setFormData({ ...formData, email: e.target.value })}
              placeholder="Enter email address"
            />
          </div>

          <div style={{ display: "flex", gap: 12, marginTop: 24 }}>
            <button
              style={ui.btn}
              onClick={() => setShowRegisterForm(false)}
            >
              Cancel
            </button>
            <button
              style={{ ...ui.btnGreen, flex: 1, minWidth: 200, display: "flex", alignItems: "center", justifyContent: "center" }}
              onClick={registerPatient}
              disabled={loading}
            >
              {loading ? "Registering..." : "Register Patient"}
            </button>
          </div>
        </div>
      ) : (
        <button
          style={{ ...ui.btnGreen, padding: "12px 20px", cursor: "pointer" }}
          onClick={() => setShowRegisterForm(true)}
        >
          <Plus size={16} style={{ display: "inline", marginRight: 4 }} />
          Register New Patient
        </button>
      )}
    </div>
   );

  const visitsContent = (
    <div style={ui.section}>
      <div style={{ fontSize: 18, fontWeight: 1000, marginBottom: 6, color: "#000000" }}>
        Today's Visits
      </div>
      <div style={{ fontSize: 13, opacity: 0.68, fontWeight: 800, color: "#666666" }}>
        Patients who have visited hospital today
      </div>

      {loading ? (
        <div style={ui.loading}>Loading visits...</div>
      ) : todayVisitRows.length === 0 ? (
        <div style={ui.loading}>No visits recorded today</div>
      ) : (
        <div>
          {todayVisitRows.map((visit) => (
            <div key={visit.id} style={ui.patientCard}>
              <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
                <div>
                  <div style={{ fontWeight: 800, fontSize: 14, color: "#000000" }}>
                    {visit.patientName}
                  </div>
                  <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                    ID: {visit.patientId} • Time: {new Date(visit.visitTimeISO).toLocaleTimeString()}
                  </div>
                </div>
                <div style={{ display: "flex", flexDirection: "column", gap: 8, alignItems: "flex-end" }}>
                  <span style={{ ...ui.badge, ...ui.badgePaid }}>
                    <Clock size={12} style={{ display: "inline", marginRight: 4 }} />
                    Visited Today
                  </span>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
  const paymentsContent = (
    <div style={ui.section}>
      <div style={{ fontSize: 18, fontWeight: 1000, marginBottom: 6, color: "#000000" }}>
        Payment History
        <button
          onClick={reloadPrescriptions}
          style={{
            marginLeft: 12,
            padding: "4px 8px",
            fontSize: 12,
            background: "var(--primary)",
            color: "white",
            border: "none",
            borderRadius: "6px",
            cursor: "pointer",
            transition: "all 0.2s"
          }}
        >
          Refresh
        </button>
      </div>
      <div style={{ fontSize: 13, opacity: 0.68, fontWeight: 800, color: "#666666" }}>
        Paid prescriptions and hospital service bills
      </div>

      {loading && paidHospitalBills.length === 0 ? (
        <div style={ui.loading}>Loading payments...</div>
      ) : prescriptions.filter(p => p.paymentStatus === "PAID").length === 0 && paidHospitalBills.length === 0 ? (
        <div style={ui.loading}>No paid records found</div>
      ) : (
        <div>
          {paidHospitalBills.map((bill) => (
            <div key={bill.id} style={ui.patientCard}>
              <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
                <div>
                  <div style={{ fontWeight: 800, fontSize: 14, color: "#000000" }}>
                    {bill.description}
                  </div>
                  <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                    Bill: {bill.billId} - Patient ID: {bill.patientId}
                  </div>
                  <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                    Type: {bill.billType} - Amount: {bill.currency} {Number(bill.amount || 0).toFixed(2)}
                  </div>
                  <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                    Paid By Patient: {bill.paymentMethod || "N/A"} {bill.paidAtISO ? `- ${new Date(bill.paidAtISO).toLocaleString()}` : ""}
                  </div>
                </div>
                <div style={{ display: "flex", flexDirection: "column", gap: 8, alignItems: "flex-end" }}>
                  <span style={{ ...ui.badge, ...ui.badgePaid }}>
                    Paid
                  </span>
                </div>
              </div>
            </div>
          ))}
          {prescriptions
            .filter(p => p.paymentStatus === "PAID")
            .map((prescription) => (
              <div key={prescription.id} style={ui.patientCard}>
                <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
                  <div>
                    <div style={{ fontWeight: 800, fontSize: 14, color: "#000000" }}>
                      {prescription.patientName}
                    </div>
                    <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                      RX: {prescription.id} - Patient ID: {prescription.patientId}
                    </div>
                    <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                      Doctor: {prescription.doctorName}
                    </div>
                    <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                      Created: {prescription.createdAtISO.slice(0, 10)}
                    </div>
                  </div>
                  <div style={{ display: "flex", flexDirection: "column", gap: 8, alignItems: "flex-end" }}>
                    <span style={{ ...ui.badge, ...ui.badgePaid }}>
                      Paid
                    </span>
                  </div>
                </div>
              </div>
            ))}
        </div>
      )}
    </div>
  );

  // Payment Processing Content - for unpaid prescriptions
  const paymentProcessingContent = () => {
    return (
    <div style={ui.section}>
      <div style={{ fontSize: 18, fontWeight: 1000, marginBottom: 6, color: "#000000" }}>
        Payment Processing
      </div>
      <div style={{ fontSize: 13, opacity: 0.68, fontWeight: 800, color: "#666666" }}>
        Waiting for patients to complete payment on their own dashboard
      </div>

      {loading && pendingHospitalBills.length === 0 ? (
        <div style={ui.loading}>Loading pending payments...</div>
      ) : prescriptions.filter(p => p.paymentStatus === "NOT_PAID").length === 0 && pendingHospitalBills.length === 0 ? (
        <div style={ui.loading}>No pending payments</div>
      ) : (
        <div>
          {pendingHospitalBills.map((bill) => (
            <div key={bill.id} style={ui.patientCard}>
              <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
                <div>
                  <div style={{ fontWeight: 800, fontSize: 14, color: "#000000" }}>
                    {bill.description}
                  </div>
                  <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                    Bill: {bill.billId} - Patient ID: {bill.patientId}
                  </div>
                  <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                    Type: {bill.billType} - Amount: {bill.currency} {Number(bill.amount || 0).toFixed(2)}
                  </div>
                  <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                    Paid: {bill.currency} {Number(bill.paidAmount || 0).toFixed(2)} - Remaining: {bill.currency} {Math.max(0, Number(bill.amount || 0) - Number(bill.paidAmount || 0)).toFixed(2)}
                  </div>
                </div>
                <div style={{ display: "flex", flexDirection: "column", gap: 8, alignItems: "flex-end" }}>
                  <span style={{ ...ui.badge, ...(bill.status === "PARTIAL" ? ui.badgePaid : ui.badgeNotPaid) }}>
                    {bill.status === "PARTIAL" ? "Part Paid" : "Not Paid"}
                  </span>
                </div>
              </div>
            </div>
          ))}
          {prescriptions
            .filter(p => p.paymentStatus === "NOT_PAID")
            .map((prescription: Prescription) => (
              <div key={prescription.id} style={ui.patientCard}>
                <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
                  <div>
                    <div style={{ fontWeight: 800, fontSize: 14, color: "#000000" }}>
                      {prescription.patientName}
                    </div>
                    <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                      RX: {prescription.id} - Patient ID: {prescription.patientId}
                    </div>
                    <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                      Doctor: {prescription.doctorName}
                    </div>
                    <div style={{ fontSize: 12, opacity: 0.7, marginTop: 2, color: "#666666" }}>
                      Created: {prescription.createdAtISO.slice(0, 10)}
                    </div>
                  </div>
                  <div style={{ display: "flex", flexDirection: "column", gap: 8, alignItems: "flex-end" }}>
                    <span style={{ ...ui.badge, ...ui.badgeNotPaid }}>
                      Not Paid
                    </span>
                    <button
                      style={ui.btnGreen}
                      onClick={() => processPayment(prescription.id)}
                      disabled={true}
                    >
                      <Wallet size={14} style={{ display: "inline", marginRight: 4 }} />
                      Patient Pays On Dashboard
                    </button>
                  </div>
                </div>
              </div>
            ))}
        </div>
      )}
    </div>
    );
  };

  return (
    <div className="reception-dashboard" style={ui.page}>
      {error && <div style={ui.error}>{error}</div>}
      {success && <div style={ui.success}>{success}</div>}

      {header}

      {tab === "search" && searchContent}
      {tab === "register" && registerContent}
      {tab === "visits" && visitsContent}
      {tab === "payments" && paymentsContent}
      {tab === "processing" && paymentProcessingContent()}
    </div>
  );
}




