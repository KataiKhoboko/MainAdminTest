import React, { useEffect, useMemo, useState } from "react";
import "./DoctorDashboard.css";
import {
  addPatientNoteFirestore,
  createPrescriptionFirestore,
  loadPatientNotes,
  loadPrescriptionsByPatient,
  loadPatientsByHospital,
  searchPatientsAcrossHospitals,
  createLabRequest,
  loadClinicalAlertsByTarget,
  runTreatmentFailureAlertCheck,
  type ClinicalAlert,
  type PatientNoteRow,
  type PatientRow,
  type PrescriptionItem,
  type LabTest,
} from "../hospitalAdmin/hospitalAdminFirestore";

type Props = {
  doctorId: string;
  hospitalId: string;
};

type AiSummary = {
  patient_overview: string;
  main_conditions: string[];
  current_or_recent_medications: string[];
  repeated_symptoms: string[];
  repeated_medications:
    | {
        medication: string;
        times_seen?: number;
        comment?: string;
      }[]
    | string[];
  possible_non_response_flags: string[];
  important_tests_already_done_or_ordered: string[];
  doctor_attention_points: string[];
};

const DoctorDashboard: React.FC<Props> = ({ doctorId, hospitalId }) => {
  const [patients, setPatients] = useState<PatientRow[]>([]);
  const [loadingPatients, setLoadingPatients] = useState(true);

  const [selectedPatient, setSelectedPatient] = useState<PatientRow | null>(null);
  const [notes, setNotes] = useState<PatientNoteRow[]>([]);
  const [patientPrescriptions, setPatientPrescriptions] = useState<any[]>([]);
  const [loadingNotes, setLoadingNotes] = useState(false);

  const [search, setSearch] = useState("");
  const [crossHospitalSearch, setCrossHospitalSearch] = useState("");
  const [showCrossHospitalSearch, setShowCrossHospitalSearch] = useState(false);
  const [crossHospitalPatients, setCrossHospitalPatients] = useState<PatientRow[]>([]);
  const [loadingCrossHospital, setLoadingCrossHospital] = useState(false);
  const [title, setTitle] = useState("");
  const [note, setNote] = useState("");
  const [saving, setSaving] = useState(false);

  const [aiSummary, setAiSummary] = useState<AiSummary | null>(null);
  const [loadingSummary, setLoadingSummary] = useState(false);
  const [doctorAlerts, setDoctorAlerts] = useState<ClinicalAlert[]>([]);
  const [aiQuestion, setAiQuestion] = useState("");
  const [aiAnswer, setAiAnswer] = useState("");
  const [askingAi, setAskingAi] = useState(false);

  const [error, setError] = useState("");
  const [success, setSuccess] = useState("");

  const [showPrescriptionForm, setShowPrescriptionForm] = useState(false);
  const [prescriptionItems, setPrescriptionItems] = useState<PrescriptionItem[]>([]);
  const [prescriptionNotes, setPrescriptionNotes] = useState("");
  const [savingPrescription, setSavingPrescription] = useState(false);

  const [showLabRequestForm, setShowLabRequestForm] = useState(false);
  const [labTests, setLabTests] = useState<LabTest[]>([]);
  const [labPriority, setLabPriority] = useState<"ROUTINE" | "URGENT" | "STAT">("ROUTINE");
  const [labClinicalNotes, setLabClinicalNotes] = useState("");
  const [savingLabRequest, setSavingLabRequest] = useState(false);

  const [showPatientHistory, setShowPatientHistory] = useState(false);
  const [currentNoteIndex, setCurrentNoteIndex] = useState(0);

  useEffect(() => {
    const run = async () => {
      setLoadingPatients(true);
      setError("");

      try {
        if (!hospitalId) {
          setError("Doctor hospital ID is missing.");
          setPatients([]);
          return;
        }

        const rows = await loadPatientsByHospital(hospitalId);
        setPatients(rows);
      } catch (e: any) {
        console.error("LOAD DOCTOR PATIENTS ERROR:", e);
        setError(e?.message || "Failed to load patients.");
      } finally {
        setLoadingPatients(false);
      }
    };

    run();
  }, [hospitalId]);

  useEffect(() => {
    const run = async () => {
      if (!selectedPatient) {
        setNotes([]);
        setPatientPrescriptions([]);
        setAiSummary(null);
        return;
      }

      setLoadingNotes(true);
      setError("");
      setSuccess("");

      try {
        const [rows, prescriptions] = await Promise.all([
          loadPatientNotes(selectedPatient.id),
          loadPrescriptionsByPatient(selectedPatient.id),
        ]);
        setNotes(rows);
        setPatientPrescriptions(prescriptions);
        setAiSummary(null);
      } catch (e: any) {
        console.error("LOAD PATIENT NOTES ERROR:", e);
        setError(e?.message || "Failed to load notes.");
      } finally {
        setLoadingNotes(false);
      }
    };

    run();
  }, [selectedPatient]);

  useEffect(() => {
    const run = async () => {
      try {
        const alerts = await loadClinicalAlertsByTarget("DOCTOR", hospitalId);
        setDoctorAlerts(alerts.filter((alert) => alert.doctorId === doctorId));
      } catch (e) {
        console.error("LOAD DOCTOR ALERTS ERROR:", e);
      }
    };

    void run();
  }, [doctorId, hospitalId, selectedPatient, notes.length]);

  const filteredPatients = useMemo(() => {
    const q = search.trim().toLowerCase();
    if (!q) return patients;

    return patients.filter((p) => {
      return p.id.toLowerCase().includes(q) || p.fullName.toLowerCase().includes(q);
    });
  }, [patients, search]);

  const doctorName = useMemo(() => `Doctor ${doctorId}`, [doctorId]);

  const saveNote = async () => {
    if (!selectedPatient) {
      setError("Please select a patient first.");
      return;
    }

    setError("");
    setSuccess("");

    if (!title.trim()) {
      setError("Note title is required.");
      return;
    }

    if (!note.trim()) {
      setError("Note body is required.");
      return;
    }

    setSaving(true);

    try {
      await addPatientNoteFirestore({
        patientId: selectedPatient.id,
        hospitalId,
        doctorId,
        doctorName,
        title,
        note,
      });

      const rows = await loadPatientNotes(selectedPatient.id);
      setNotes(rows);
      setTitle("");
      setNote("");
      setAiSummary(null);
      await runTreatmentFailureAlertCheck({
        patientId: selectedPatient.id,
        patientName: selectedPatient.fullName,
        hospitalId,
        hospitalName: `Hospital ${hospitalId}`,
        doctorId,
        doctorName,
      });
      setSuccess("Patient note saved successfully.");
    } catch (e: any) {
      console.error("SAVE PATIENT NOTE ERROR:", e);
      setError(e?.message || "Failed to save note.");
    } finally {
      setSaving(false);
    }
  };

  const generateSummary = async () => {
    if (!selectedPatient) {
      setError("Please select a patient first.");
      return;
    }

    if (notes.length === 0) {
      setError("This patient has no notes yet.");
      return;
    }

    setLoadingSummary(true);
    setError("");
    setSuccess("");

    try {
      const response = await fetch("http://127.0.0.1:8000/ai/patient-summary", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          patient_id: selectedPatient.id,
          notes: notes.map((n) => {
            return [
              `Title: ${n.title}`,
              `Doctor: ${n.doctorName}`,
              `Date: ${n.createdAtISO}`,
              `Note: ${n.note}`,
            ].join("\n");
          }),
        }),
      });

      const data = await response.json();

      if (!response.ok) {
        throw new Error(data.detail || "Failed to generate AI summary.");
      }

      setAiSummary(data as AiSummary);
      setSuccess("AI summary generated successfully.");
    } catch (e: any) {
      console.error("AI SUMMARY ERROR:", e);
      setError(e?.message || "Failed to generate AI summary.");
    } finally {
      setLoadingSummary(false);
    }
  };

  const handleCrossHospitalSearch = async () => {
    if (!crossHospitalSearch.trim()) {
      setCrossHospitalPatients([]);
      return;
    }

    setLoadingCrossHospital(true);
    setError("");

    try {
      const results = await searchPatientsAcrossHospitals(crossHospitalSearch.trim());
      setCrossHospitalPatients(results);
    } catch (e: any) {
      console.error("CROSS-HOSPITAL SEARCH ERROR:", e);
      setError(e?.message || "Failed to search patients across hospitals.");
    } finally {
      setLoadingCrossHospital(false);
    }
  };

  useEffect(() => {
    const timeoutId = setTimeout(() => {
      if (crossHospitalSearch.trim()) {
        handleCrossHospitalSearch();
      } else {
        setCrossHospitalPatients([]);
      }
    }, 500);

    return () => clearTimeout(timeoutId);
  }, [crossHospitalSearch]);

  const renderRepeatedMedications = () => {
    if (!aiSummary?.repeated_medications || aiSummary.repeated_medications.length === 0) {
      return <li>None detected</li>;
    }

    return aiSummary.repeated_medications.map((item, i) => {
      if (typeof item === "string") {
        return <li key={i}>{item}</li>;
      }

      return (
        <li key={i}>
          <b>{item.medication}</b>
          {typeof item.times_seen === "number" ? ` — seen ${item.times_seen} times` : ""}
          {item.comment ? ` — ${item.comment}` : ""}
        </li>
      );
    });
  };

  const addPrescriptionItem = () => {
    setPrescriptionItems([
      ...prescriptionItems,
      { drugName: "", dosage: "", frequency: "", days: 1 },
    ]);
  };

  const updatePrescriptionItem = (index: number, field: keyof PrescriptionItem, value: string | number) => {
    const updated = [...prescriptionItems];
    updated[index] = { ...updated[index], [field]: value };
    setPrescriptionItems(updated);
  };

  const removePrescriptionItem = (index: number) => {
    setPrescriptionItems(prescriptionItems.filter((_, i) => i !== index));
  };

  const createPrescription = async () => {
    if (!selectedPatient) {
      setError("Please select a patient first.");
      return;
    }

    if (prescriptionItems.length === 0) {
      setError("Please add at least one medication.");
      return;
    }

    const validItems = prescriptionItems.filter(
      (item) => item.drugName.trim() && item.dosage.trim() && item.frequency.trim() && item.days > 0
    );

    if (validItems.length === 0) {
      setError("Please fill in all medication details.");
      return;
    }

    setSavingPrescription(true);

    try {
      await createPrescriptionFirestore({
        patientId: selectedPatient.id,
        patientName: selectedPatient.fullName,
        doctorId,
        doctorName,
        hospitalId,
        hospitalName: `Hospital ${hospitalId}`,
        items: validItems,
        notes: prescriptionNotes,
      });

      setPrescriptionItems([]);
      setPrescriptionNotes("");
      setShowPrescriptionForm(false);
      await runTreatmentFailureAlertCheck({
        patientId: selectedPatient.id,
        patientName: selectedPatient.fullName,
        hospitalId,
        hospitalName: `Hospital ${hospitalId}`,
        doctorId,
        doctorName,
      });

      setSuccess("Prescription sent to pharmacy successfully!");
    } catch (e: any) {
      console.error("CREATE PRESCRIPTION ERROR:", e);
      setError(e?.message || "Failed to create prescription.");
    } finally {
      setSavingPrescription(false);
    }
  };

  const addLabTest = () => {
    const newTest: LabTest = {
      id: `TEST-${Date.now()}`,
      testName: "",
      category: "Blood",
      description: "",
      instructions: "",
    };
    setLabTests([...labTests, newTest]);
  };

  const removeLabTest = (index: number) => {
    setLabTests(labTests.filter((_, i) => i !== index));
  };

  const updateLabTest = (index: number, field: keyof LabTest, value: string) => {
    const updatedTests = [...labTests];
    updatedTests[index] = {
      ...updatedTests[index],
      [field]: value,
    };
    setLabTests(updatedTests);
  };

  const sendLabRequest = async () => {
    if (!selectedPatient) {
      setError("Please select a patient first.");
      return;
    }

    if (labTests.length === 0 || labTests.every((t) => !t.testName.trim())) {
      setError("Please add at least one test with a name.");
      return;
    }

    const validTests = labTests.filter((t) => t.testName.trim());

    setSavingLabRequest(true);

    try {
      await createLabRequest({
        patientId: selectedPatient.id,
        patientName: selectedPatient.fullName,
        doctorId,
        doctorName,
        hospitalId,
        hospitalName: `Hospital ${hospitalId}`,
        tests: validTests,
        priority: labPriority,
        clinicalNotes: labClinicalNotes,
      });

      setLabTests([]);
      setLabPriority("ROUTINE");
      setLabClinicalNotes("");
      setShowLabRequestForm(false);

      setSuccess("Lab request sent successfully! Patient can now go to the laboratory.");
    } catch (e: any) {
      console.error("CREATE LAB REQUEST ERROR:", e);
      setError(e?.message || "Failed to send lab request.");
    } finally {
      setSavingLabRequest(false);
    }
  };

  const askDoctorAi = async () => {
    if (!selectedPatient) {
      setError("Select a patient first.");
      return;
    }

    if (!aiQuestion.trim()) {
      setError("Enter a question for the AI assistant.");
      return;
    }

    setAskingAi(true);
    setError("");
    setAiAnswer("");

    try {
      const response = await fetch("http://127.0.0.1:8000/ai/role-query", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          role: "DOCTOR",
          context_scope: "selected patient clinical context",
          question: aiQuestion.trim(),
          context_items: [
            {
              patientName: selectedPatient.fullName,
              sex: selectedPatient.sex,
              age: selectedPatient.age,
              hospitalName: selectedPatient.hospitalName,
              notes: notes.map((item) => ({
                title: item.title,
                note: item.note,
                doctorName: item.doctorName,
                createdAtISO: item.createdAtISO,
              })),
              prescriptions: patientPrescriptions.map((item) => ({
                doctorName: item.doctorName,
                createdAtISO: item.createdAtISO,
                status: item.status,
                paymentStatus: item.paymentStatus,
                items: item.items,
                notes: item.notes,
              })),
              activeAlerts: doctorAlerts
                .filter((alert) => alert.patientName === selectedPatient.fullName)
                .map((alert) => ({
                  title: alert.title,
                  summary: alert.summary,
                  severity: alert.severity,
                })),
            },
          ],
        }),
      });

      const data = await response.json();
      if (!response.ok) {
        throw new Error(data.detail || "Failed to ask doctor AI assistant.");
      }

      setAiAnswer(data.answer || "No answer returned.");
    } catch (e: any) {
      console.error("DOCTOR AI QUERY ERROR:", e);
      setError(e?.message || "Failed to ask doctor AI assistant.");
    } finally {
      setAskingAi(false);
    }
  };

  return (
    <div className="doctor-dashboard" style={styles.page}>
      <div>
        <div style={styles.h1}>Doctor Dashboard</div>
        <div style={styles.sub}>
          Doctor ID: <b>{doctorId || "—"}</b> • Hospital: <b>{hospitalId || "—"}</b>
        </div>
      </div>

      {error ? <div style={styles.error}>{error}</div> : null}
      {success ? <div style={styles.success}>{success}</div> : null}

      <div style={styles.grid}>
        <div style={styles.panel}>
          <div style={styles.panelTitle}>Patients</div>
          <div style={styles.panelSub}>Search patients from your hospital or all hospitals.</div>

          <div style={styles.searchSection}>
            <div style={styles.searchToggle}>
              <button
                style={!showCrossHospitalSearch ? styles.searchToggleActive : styles.searchToggleInactive}
                onClick={() => setShowCrossHospitalSearch(false)}
              >
                My Hospital
              </button>
              <button
                style={showCrossHospitalSearch ? styles.searchToggleActive : styles.searchToggleInactive}
                onClick={() => setShowCrossHospitalSearch(true)}
              >
                All Hospitals
              </button>
            </div>

            {!showCrossHospitalSearch ? (
              <input
                style={styles.searchInput}
                value={search}
                onChange={(e) => setSearch(e.target.value)}
                placeholder="Search patient by ID or name..."
              />
            ) : (
              <input
                style={styles.searchInput}
                value={crossHospitalSearch}
                onChange={(e) => setCrossHospitalSearch(e.target.value)}
                placeholder="Search patients across all hospitals by ID, name, phone, or hospital..."
              />
            )}
          </div>

          {!showCrossHospitalSearch && (
            <>
              {loadingPatients ? (
                <div style={styles.loading}>Loading patients...</div>
              ) : filteredPatients.length === 0 ? (
                <div style={styles.loading}>No patients found for this hospital.</div>
              ) : (
                <div style={styles.list}>
                  {filteredPatients.map((p) => (
                    <button
                      key={p.id}
                      style={{
                        ...styles.patientBtn,
                        ...(selectedPatient?.id === p.id ? styles.patientBtnActive : {}),
                      }}
                      onClick={() => setSelectedPatient(p)}
                    >
                      <div style={styles.patientName}>{p.fullName}</div>
                      <div style={styles.patientMeta}>
                        {p.id} • {p.sex} • {p.age} years
                      </div>
                    </button>
                  ))}
                </div>
              )}
            </>
          )}

          {showCrossHospitalSearch && (
            <>
              {loadingCrossHospital ? (
                <div style={styles.loading}>Searching across all hospitals...</div>
              ) : crossHospitalSearch.trim() && crossHospitalPatients.length === 0 ? (
                <div style={styles.loading}>No patients found across all hospitals.</div>
              ) : crossHospitalSearch.trim() && crossHospitalPatients.length > 0 ? (
                <div style={styles.list}>
                  {crossHospitalPatients.map((p) => (
                    <button
                      key={p.id}
                      style={{
                        ...styles.patientBtn,
                        ...(selectedPatient?.id === p.id ? styles.patientBtnActive : {}),
                        ...(p.hospitalId !== hospitalId ? styles.crossHospitalPatient : {}),
                      }}
                      onClick={() => setSelectedPatient(p)}
                    >
                      <div style={styles.patientName}>
                        {p.fullName}
                        {p.hospitalId !== hospitalId && <span style={styles.hospitalBadge}>🏥 {p.hospitalName}</span>}
                      </div>
                      <div style={styles.patientMeta}>
                        {p.id} • {p.sex} • {p.age} years
                        {p.hospitalId !== hospitalId && (
                          <span style={styles.crossHospitalIndicator}>External Patient</span>
                        )}
                      </div>
                    </button>
                  ))}
                </div>
              ) : (
                <div style={styles.loading}>Enter a search term to find patients across all hospitals.</div>
              )}
            </>
          )}
        </div>

        <div style={styles.panel}>
          <div style={styles.panelTitle}>Consultation Notes</div>
          <div style={styles.panelSub}>
            {selectedPatient ? `Write and review notes for ${selectedPatient.fullName}` : "Select a patient first."}
          </div>

          {selectedPatient && (
            <div style={styles.buttonRow}>
              <button style={styles.secondaryBtn} onClick={() => setShowPrescriptionForm(true)}>
                📝 Send Prescription to Pharmacy
              </button>
              <button style={styles.secondaryBtn} onClick={() => setShowLabRequestForm(true)}>
                🧪 Send to Laboratory
              </button>
              <button style={styles.historyBtn} onClick={() => setShowPatientHistory(true)}>
                📖 View Patient History
              </button>
            </div>
          )}

          {selectedPatient ? (
            <>
              {doctorAlerts.filter((alert) => !selectedPatient || alert.patientId === selectedPatient.id).length > 0 ? (
                <div style={styles.alertCard}>
                  <div style={styles.panelTitleSmall}>Clinical Alerts For This Patient</div>
                  {doctorAlerts
                    .filter((alert) => !selectedPatient || alert.patientId === selectedPatient.id)
                    .slice(0, 3)
                    .map((alert) => (
                      <div key={alert.id} style={styles.alertItem}>
                        <div style={styles.alertTitle}>{alert.title}</div>
                        <div style={styles.alertText}>{alert.summary}</div>
                      </div>
                    ))}
                </div>
              ) : null}

              <div style={styles.aiAssistantCard}>
                <div style={styles.panelTitleSmall}>Doctor AI Assistant</div>
                <div style={styles.panelSub}>
                  Ask clinical questions about the selected patient. The assistant hides internal IDs and answers only from doctor-scoped context.
                </div>
                <textarea
                  style={styles.textarea}
                  value={aiQuestion}
                  onChange={(e) => setAiQuestion(e.target.value)}
                  placeholder="e.g. Why might this patient not be improving, and what should I review next?"
                />
                <div style={styles.buttonRow}>
                  <button style={styles.secondaryBtn} onClick={askDoctorAi} disabled={askingAi}>
                    {askingAi ? "Thinking..." : "Ask Doctor AI"}
                  </button>
                </div>
                {aiAnswer ? <div style={styles.aiAnswerBox}>{aiAnswer}</div> : null}
              </div>

              <div style={styles.form}>
                <label style={styles.label}>
                  Note Title
                  <input
                    style={styles.input}
                    value={title}
                    onChange={(e) => setTitle(e.target.value)}
                    placeholder="e.g. Consultation Summary"
                    disabled={saving}
                  />
                </label>

                <label style={styles.label}>
                  Note
                  <textarea
                    style={styles.textarea}
                    value={note}
                    onChange={(e) => setNote(e.target.value)}
                    placeholder="Write symptoms, findings, diagnosis, treatment plan..."
                    disabled={saving}
                  />
                </label>

                <div style={styles.buttonRow}>
                  <button style={styles.primaryBtn} onClick={saveNote} disabled={saving}>
                    {saving ? "Saving..." : "Save Note"}
                  </button>

                  <button
                    style={styles.secondaryBtn}
                    onClick={generateSummary}
                    disabled={loadingSummary || notes.length === 0}
                  >
                    {loadingSummary ? "Generating..." : "Generate AI Summary"}
                  </button>
                </div>
              </div>

              {aiSummary && (
                <div style={styles.aiCard}>
                  <div style={styles.panelTitleSmall}>AI Patient History Summary</div>

                  <div style={styles.aiSection}>
                    <div style={styles.aiLabel}>Overview</div>
                    <div style={styles.aiText}>{aiSummary.patient_overview || "No overview available."}</div>
                  </div>

                  <div style={styles.aiSection}>
                    <div style={styles.aiLabel}>Main Conditions</div>
                    <ul style={styles.ul}>
                      {(aiSummary.main_conditions || []).length > 0 ? (
                        aiSummary.main_conditions.map((item, i) => <li key={i}>{item}</li>)
                      ) : (
                        <li>None identified</li>
                      )}
                    </ul>
                  </div>

                  <div style={styles.aiSection}>
                    <div style={styles.aiLabel}>Current or Recent Medications</div>
                    <ul style={styles.ul}>
                      {(aiSummary.current_or_recent_medications || []).length > 0 ? (
                        aiSummary.current_or_recent_medications.map((item, i) => <li key={i}>{item}</li>)
                      ) : (
                        <li>None identified</li>
                      )}
                    </ul>
                  </div>

                  <div style={styles.aiSection}>
                    <div style={styles.aiLabel}>Repeated Symptoms</div>
                    <ul style={styles.ul}>
                      {(aiSummary.repeated_symptoms || []).length > 0 ? (
                        aiSummary.repeated_symptoms.map((item, i) => <li key={i}>{item}</li>)
                      ) : (
                        <li>None identified</li>
                      )}
                    </ul>
                  </div>

                  <div style={styles.aiSection}>
                    <div style={styles.aiLabel}>Repeated Medications</div>
                    <ul style={styles.ul}>{renderRepeatedMedications()}</ul>
                  </div>

                  <div style={styles.aiSection}>
                    <div style={styles.aiLabel}>Possible Non-Response Flags</div>
                    <ul style={styles.ul}>
                      {(aiSummary.possible_non_response_flags || []).length > 0 ? (
                        aiSummary.possible_non_response_flags.map((item, i) => <li key={i}>{item}</li>)
                      ) : (
                        <li>None identified</li>
                      )}
                    </ul>
                  </div>

                  <div style={styles.aiSection}>
                    <div style={styles.aiLabel}>Important Tests Already Done or Ordered</div>
                    <ul style={styles.ul}>
                      {(aiSummary.important_tests_already_done_or_ordered || []).length > 0 ? (
                        aiSummary.important_tests_already_done_or_ordered.map((item, i) => <li key={i}>{item}</li>)
                      ) : (
                        <li>None identified</li>
                      )}
                    </ul>
                  </div>

                  <div style={styles.aiSection}>
                    <div style={styles.aiLabel}>Doctor Attention Points</div>
                    <ul style={styles.ul}>
                      {(aiSummary.doctor_attention_points || []).length > 0 ? (
                        aiSummary.doctor_attention_points.map((item, i) => <li key={i}>{item}</li>)
                      ) : (
                        <li>None identified</li>
                      )}
                    </ul>
                  </div>
                </div>
              )}

              <div style={{ marginTop: 18 }}>
                {loadingNotes ? (
                  <div style={styles.loading}>Loading notes...</div>
                ) : notes.length === 0 ? (
                  <div style={styles.loading}>No notes saved for this patient yet.</div>
                ) : (
                  <></>
                )}
              </div>
            </>
          ) : (
            <div style={styles.loading}>Choose a patient from the left side.</div>
          )}
        </div>

        {showPrescriptionForm && selectedPatient && (
          <div style={styles.overlay} onClick={() => !savingPrescription && setShowPrescriptionForm(false)}>
            <div style={styles.modal} onClick={(e) => e.stopPropagation()}>
              <div style={styles.modalHeader}>
                <h2 style={{ margin: 0 }}>Send Prescription to Pharmacy</h2>
                <button
                  style={styles.closeBtn}
                  onClick={() => !savingPrescription && setShowPrescriptionForm(false)}
                >
                  ✕
                </button>
              </div>

              <div style={{ marginBottom: 16 }}>
                <div style={{ fontWeight: 1000, marginBottom: 8 }}>
                  Patient: <b>{selectedPatient.fullName}</b> ({selectedPatient.id})
                </div>
                <div style={{ fontWeight: 1000, marginBottom: 8 }}>
                  Hospital: <b>{selectedPatient.hospitalName}</b>
                </div>
              </div>

              <div style={styles.form}>
                <label style={styles.label}>
                  Prescription Notes (Optional)
                  <textarea
                    style={styles.textarea}
                    value={prescriptionNotes}
                    onChange={(e) => setPrescriptionNotes(e.target.value)}
                    placeholder="Additional instructions for pharmacist..."
                    disabled={savingPrescription}
                  />
                </label>

                <div style={{ marginBottom: 16 }}>
                  <div style={{ fontWeight: 1000, marginBottom: 12 }}>Medications</div>

                  {prescriptionItems.map((item, index) => (
                    <div
                      key={index}
                      style={{ border: "1px solid #e5eaf2", borderRadius: 12, padding: 12, marginBottom: 12 }}
                    >
                      <div
                        style={{
                          display: "grid",
                          gridTemplateColumns: "2fr 1fr 80px 80px",
                          gap: 8,
                          alignItems: "center",
                        }}
                      >
                        <input
                          style={styles.input}
                          placeholder="Drug name"
                          value={item.drugName}
                          onChange={(e) => updatePrescriptionItem(index, "drugName", e.target.value)}
                          disabled={savingPrescription}
                        />
                        <input
                          style={styles.input}
                          placeholder="Dosage"
                          value={item.dosage}
                          onChange={(e) => updatePrescriptionItem(index, "dosage", e.target.value)}
                          disabled={savingPrescription}
                        />
                        <input
                          style={styles.input}
                          placeholder="Frequency"
                          value={item.frequency}
                          onChange={(e) => updatePrescriptionItem(index, "frequency", e.target.value)}
                          disabled={savingPrescription}
                        />
                        <input
                          style={styles.input}
                          type="number"
                          placeholder="Days"
                          min="1"
                          value={item.days}
                          onChange={(e) => updatePrescriptionItem(index, "days", parseInt(e.target.value) || 1)}
                          disabled={savingPrescription}
                        />
                        <button
                          style={{ ...styles.deleteBtn, padding: "8px 12px" }}
                          onClick={() => removePrescriptionItem(index)}
                          disabled={savingPrescription}
                        >
                          Remove
                        </button>
                      </div>
                    </div>
                  ))}

                  <button
                    style={{ ...styles.secondaryBtn, marginTop: 12 }}
                    onClick={addPrescriptionItem}
                    disabled={savingPrescription}
                  >
                    + Add Medication
                  </button>
                </div>

                <div style={styles.buttonRow}>
                  <button style={styles.primaryBtn} onClick={createPrescription} disabled={savingPrescription}>
                    {savingPrescription ? "Sending..." : "Send to Pharmacy"}
                  </button>
                  <button
                    style={{ ...styles.secondaryBtn, background: "#6b7280" }}
                    onClick={() => setShowPrescriptionForm(false)}
                    disabled={savingPrescription}
                  >
                    Cancel
                  </button>
                </div>
              </div>
            </div>
          </div>
        )}

        {showLabRequestForm && selectedPatient && (
          <div style={styles.overlay} onClick={() => !savingLabRequest && setShowLabRequestForm(false)}>
            <div style={styles.modal} onClick={(e) => e.stopPropagation()}>
              <div style={styles.modalHeader}>
                <h2 style={{ margin: 0 }}>Send to Laboratory</h2>
                <button
                  style={styles.closeBtn}
                  onClick={() => !savingLabRequest && setShowLabRequestForm(false)}
                >
                  ✕
                </button>
              </div>

              <div style={{ marginBottom: 16 }}>
                <div style={{ fontWeight: 1000, marginBottom: 8 }}>
                  Patient: <b>{selectedPatient.fullName}</b> ({selectedPatient.id})
                </div>
                <div style={{ fontWeight: 1000, marginBottom: 8 }}>
                  Hospital: <b>{selectedPatient.hospitalName}</b>
                </div>
              </div>

              <div style={styles.form}>
                <label style={styles.label}>
                  Priority
                  <select
                    style={styles.input}
                    value={labPriority}
                    onChange={(e) => setLabPriority(e.target.value as "ROUTINE" | "URGENT" | "STAT")}
                    disabled={savingLabRequest}
                  >
                    <option value="ROUTINE">Routine</option>
                    <option value="URGENT">Urgent</option>
                    <option value="STAT">Stat (Emergency)</option>
                  </select>
                </label>

                <label style={styles.label}>
                  Clinical Notes (Optional)
                  <textarea
                    style={styles.textarea}
                    value={labClinicalNotes}
                    onChange={(e) => setLabClinicalNotes(e.target.value)}
                    placeholder="Additional clinical information for laboratory..."
                    disabled={savingLabRequest}
                  />
                </label>

                <div style={{ marginBottom: 16 }}>
                  <div style={{ fontWeight: 1000, marginBottom: 12 }}>Requested Tests</div>

                  {labTests.map((test, index) => (
                    <div
                      key={index}
                      style={{ border: "1px solid #e5eaf2", borderRadius: 12, padding: 12, marginBottom: 12 }}
                    >
                      <div style={{ display: "grid", gridTemplateColumns: "1fr 1fr", gap: 8, marginBottom: 8 }}>
                        <div>
                          <label
                            style={{ fontSize: 12, fontWeight: 600, display: "block", marginBottom: 4 }}
                          >
                            Test Name
                          </label>
                          <input
                            style={styles.input}
                            value={test.testName}
                            onChange={(e) => updateLabTest(index, "testName", e.target.value)}
                            placeholder="e.g., Complete Blood Count"
                            disabled={savingLabRequest}
                          />
                        </div>
                        <div>
                          <label
                            style={{ fontSize: 12, fontWeight: 600, display: "block", marginBottom: 4 }}
                          >
                            Category
                          </label>
                          <select
                            style={styles.input}
                            value={test.category}
                            onChange={(e) => updateLabTest(index, "category", e.target.value)}
                            disabled={savingLabRequest}
                          >
                            <option value="Blood">Blood</option>
                            <option value="Urine">Urine</option>
                            <option value="Imaging">Imaging</option>
                            <option value="Other">Other</option>
                          </select>
                        </div>
                      </div>
                      <div style={{ marginBottom: 8 }}>
                        <label style={{ fontSize: 12, fontWeight: 600, display: "block", marginBottom: 4 }}>
                          Description (Optional)
                        </label>
                        <textarea
                          style={{ ...styles.textarea, minHeight: 60 }}
                          value={test.description}
                          onChange={(e) => updateLabTest(index, "description", e.target.value)}
                          placeholder="Test description or details..."
                          disabled={savingLabRequest}
                        />
                      </div>
                      <div>
                        <label style={{ fontSize: 12, fontWeight: 600, display: "block", marginBottom: 4 }}>
                          Instructions (Optional)
                        </label>
                        <textarea
                          style={{ ...styles.textarea, minHeight: 60 }}
                          value={test.instructions}
                          onChange={(e) => updateLabTest(index, "instructions", e.target.value)}
                          placeholder="Special instructions for laboratory..."
                          disabled={savingLabRequest}
                        />
                      </div>
                      <button
                        style={{ ...styles.deleteBtn, marginTop: 8 }}
                        onClick={() => removeLabTest(index)}
                        disabled={savingLabRequest}
                      >
                        Remove Test
                      </button>
                    </div>
                  ))}
                </div>

                <div style={{ marginTop: 12 }}>
                  <button style={styles.secondaryBtn} onClick={addLabTest} disabled={savingLabRequest}>
                    + Add Test
                  </button>
                </div>
              </div>

              <div style={{ display: "flex", gap: 12, marginTop: 16 }}>
                <button
                  style={styles.secondaryBtn}
                  onClick={() => setShowLabRequestForm(false)}
                  disabled={savingLabRequest}
                >
                  Cancel
                </button>
                <button style={styles.primaryBtn} onClick={sendLabRequest} disabled={savingLabRequest}>
                  {savingLabRequest ? "Sending..." : "Send to Laboratory"}
                </button>
              </div>
            </div>
          </div>
        )}

        {showPatientHistory && selectedPatient && notes.length > 0 && (
          <div style={styles.overlay} onClick={() => setShowPatientHistory(false)}>
            <div style={styles.historyModal} onClick={(e) => e.stopPropagation()}>
              <div style={styles.modalHeader}>
                <h2 style={{ margin: 0 }}>📖 Patient History - {selectedPatient.fullName}</h2>
                <button style={styles.closeBtn} onClick={() => setShowPatientHistory(false)}>
                  ✕
                </button>
              </div>

              <div style={styles.historyBook}>
                <div style={styles.historyPage}>
                  <div style={styles.pageNumber}>
                    Page {currentNoteIndex + 1} of {notes.length}
                  </div>
                  <div style={styles.pageDate}>
                    {new Date(notes[currentNoteIndex].createdAtISO).toLocaleDateString("en-US", {
                      weekday: "long",
                      year: "numeric",
                      month: "long",
                      day: "numeric",
                    })}
                  </div>
                  <div style={styles.noteContent}>
                    <div style={styles.historyNoteTitle}>{notes[currentNoteIndex].title}</div>
                    <div style={styles.historyNoteMeta}>
                      Dr. {notes[currentNoteIndex].doctorName} •{" "}
                      {notes[currentNoteIndex].createdAtISO.replace("T", " ").slice(0, 16)}
                    </div>
                    <div style={styles.historyNoteBody}>{notes[currentNoteIndex].note}</div>
                  </div>
                </div>

                <div style={styles.bookControls}>
                  <button
                    style={styles.bookNavBtn}
                    onClick={() => setCurrentNoteIndex(Math.max(0, currentNoteIndex - 1))}
                    disabled={currentNoteIndex === 0}
                  >
                    ← Previous
                  </button>
                  <div style={styles.pageIndicator}>
                    {currentNoteIndex + 1} / {notes.length}
                  </div>
                  <button
                    style={styles.bookNavBtn}
                    onClick={() => setCurrentNoteIndex(Math.min(notes.length - 1, currentNoteIndex + 1))}
                    disabled={currentNoteIndex === notes.length - 1}
                  >
                    Next →
                  </button>
                </div>
              </div>
            </div>
          </div>
        )}
      </div>
    </div>
  );
};

const styles: Record<string, React.CSSProperties> = {
  page: { padding: 18, minHeight: "100vh" },
  topCard: {
    background: "white",
    border: "1px solid #e5eaf2",
    borderRadius: 14,
    padding: 16,
    boxShadow: "0 8px 26px rgba(15,23,42,0.06)",
    marginBottom: 14,
  },
  h1: { fontSize: 22, fontWeight: 1000, color: "#000000" },
  sub: { marginTop: 4, fontSize: 13, opacity: 0.75, fontWeight: 800 },
  error: {
    marginBottom: 14,
    background: "#fff1f2",
    border: "1px solid #ffd3d3",
    color: "#b42318",
    padding: "10px 12px",
    borderRadius: 10,
    fontWeight: 700,
  },
  success: {
    marginBottom: 14,
    background: "#ecfdf3",
    border: "1px solid #abefc6",
    color: "#067647",
    padding: "10px 12px",
    borderRadius: 10,
    fontWeight: 700,
  },
  grid: {
    display: "grid",
    gridTemplateColumns: "320px 1fr",
    gap: 14,
  },
  panel: {
    background: "white",
    border: "1px solid #e5eaf2",
    borderRadius: 14,
    padding: 16,
    boxShadow: "0 8px 26px rgba(15,23,42,0.06)",
    minHeight: 520,
  },
  panelTitle: { fontSize: 18, fontWeight: 1000, color: "#0f172a" },
  panelTitleSmall: { fontSize: 15, fontWeight: 1000, color: "#0f172a" },
  panelSub: { marginTop: 6, opacity: 0.75, fontWeight: 700, fontSize: 13 },
  searchSection: { marginTop: 12 },
  searchToggle: {
    display: "flex",
    gap: 2,
    marginBottom: 12,
    background: "#f1f5f9",
    padding: 4,
    borderRadius: 12,
  },
  searchToggleActive: {
    border: "none",
    background: "white",
    borderRadius: 10,
    padding: "8px 12px",
    cursor: "pointer",
    fontWeight: 900,
    boxShadow: "0 1px 3px rgba(0,0,0,0.1)",
  },
  searchToggleInactive: {
    border: "none",
    background: "transparent",
    borderRadius: 10,
    padding: "8px 12px",
    cursor: "pointer",
    fontWeight: 900,
    color: "#64748b",
  },
  searchInput: {
    width: "100%",
    border: "1px solid #cfd7e3",
    borderRadius: 12,
    padding: "10px 12px",
    outline: "none",
    fontWeight: 800,
    marginTop: 0,
  },
  loading: {
    marginTop: 12,
    border: "1px solid #e5eaf2",
    background: "#f8fafc",
    borderRadius: 12,
    padding: 12,
    fontWeight: 800,
  },
  list: { display: "grid", gap: 10, marginTop: 12 },
  patientBtn: {
    textAlign: "left",
    border: "1px solid #e5eaf2",
    background: "white",
    borderRadius: 12,
    padding: 12,
    cursor: "pointer",
  },
  patientBtnActive: {
    border: "1px solid #1f7ae0",
    background: "#eef5ff",
  },
  crossHospitalPatient: {
    border: "1px solid #dbeafe",
    background: "#f8fbff",
  },
  patientName: { fontWeight: 1000, color: "#0f172a" },
  hospitalBadge: {
    fontSize: 11,
    opacity: 0.8,
    color: "#1d4ed8",
    marginLeft: 8,
    fontWeight: 700,
  },
  crossHospitalIndicator: {
    fontSize: 10,
    opacity: 0.7,
    color: "#64748b",
    marginLeft: 8,
    fontWeight: 700,
    background: "#f1f5f9",
    padding: "2px 6px",
    borderRadius: 4,
  },
  patientMeta: { marginTop: 4, fontSize: 12, opacity: 0.75, fontWeight: 800 },
  alertCard: {
    marginTop: 12,
    padding: 14,
    borderRadius: 12,
    background: "#fff7ed",
    border: "1px solid #fed7aa",
    display: "grid",
    gap: 10,
  },
  alertItem: {
    padding: 10,
    borderRadius: 10,
    background: "rgba(255,255,255,0.7)",
    border: "1px solid #fdba74",
  },
  alertTitle: {
    fontSize: 13,
    fontWeight: 900,
    color: "#9a3412",
  },
  alertText: {
    marginTop: 4,
    fontSize: 12,
    lineHeight: 1.55,
    color: "#7c2d12",
    fontWeight: 700,
  },
  aiAssistantCard: {
    marginTop: 12,
    padding: 14,
    borderRadius: 12,
    background: "#f8fbff",
    border: "1px solid #dbeafe",
    display: "grid",
    gap: 10,
  },
  aiAnswerBox: {
    padding: 12,
    borderRadius: 10,
    background: "white",
    border: "1px solid #dbeafe",
    color: "#0f172a",
    fontSize: 13,
    lineHeight: 1.7,
    whiteSpace: "pre-wrap",
    fontWeight: 600,
  },
  form: { display: "grid", gap: 12, marginTop: 12 },
  label: { display: "grid", gap: 6, fontWeight: 900, color: "#0f172a" },
  input: {
    border: "1px solid #cfd7e3",
    borderRadius: 12,
    padding: "10px 12px",
    outline: "none",
    fontWeight: 800,
  },
  textarea: {
    minHeight: 160,
    border: "1px solid #cfd7e3",
    borderRadius: 12,
    padding: "10px 12px",
    outline: "none",
    fontWeight: 800,
    resize: "vertical",
  },
  buttonRow: {
    display: "flex",
    gap: 10,
    flexWrap: "wrap",
  },
  primaryBtn: {
    border: "none",
    background: "#1f7ae0",
    color: "white",
    borderRadius: 12,
    padding: "10px 14px",
    cursor: "pointer",
    fontWeight: 1000,
    width: "fit-content",
  },
  secondaryBtn: {
    border: "none",
    background: "#10b981",
    color: "white",
    borderRadius: 12,
    padding: 14,
    cursor: "pointer",
    fontWeight: 1000,
    width: "fit-content",
  },
  historyBtn: {
    border: "none",
    background: "#8b5cf6",
    color: "white",
    borderRadius: 12,
    padding: "10px 14px",
    cursor: "pointer",
    fontWeight: 1000,
    width: "fit-content",
  },
  aiCard: {
    marginTop: 18,
    border: "1px solid #e5eaf2",
    borderRadius: 12,
    padding: 14,
    background: "#fbfdff",
  },
  aiSection: {
    marginTop: 12,
  },
  aiLabel: {
    fontWeight: 1000,
    color: "#0f172a",
    marginBottom: 6,
  },
  aiText: {
    fontWeight: 700,
    color: "#334155",
    lineHeight: 1.5,
  },
  ul: {
    margin: 0,
    paddingLeft: 18,
    color: "#334155",
    fontWeight: 700,
    lineHeight: 1.5,
  },
  notesList: { display: "grid", gap: 10, marginTop: 12 },
  noteCard: {
    border: "1px solid #e5eaf2",
    borderRadius: 12,
    padding: 12,
    background: "#fbfdff",
  },
  noteTitle: { fontWeight: 1000, color: "#0f172a" },
  noteMeta: { marginTop: 4, fontSize: 12, opacity: 0.75, fontWeight: 800 },
  noteBody: { marginTop: 10, whiteSpace: "pre-wrap", fontWeight: 700, lineHeight: 1.5 },
  overlay: {
    position: "fixed",
    inset: 0,
    background: "rgba(0,0,0,0.45)",
    display: "flex",
    alignItems: "center",
    justifyContent: "center",
    padding: 16,
    zIndex: 1200,
  },
  modal: {
    width: "100%",
    maxWidth: 800,
    maxHeight: "90vh",
    background: "white",
    borderRadius: 16,
    padding: 16,
    boxShadow: "0 20px 60px rgba(0,0,0,0.25)",
    overflowY: "auto",
  },
  modalHeader: {
    display: "flex",
    justifyContent: "space-between",
    alignItems: "center",
    marginBottom: 16,
  },
  closeBtn: {
    background: "none",
    border: "none",
    fontSize: 20,
    cursor: "pointer",
    padding: 4,
  },
  deleteBtn: {
    border: "none",
    background: "#ef4444",
    color: "white",
    borderRadius: 8,
    cursor: "pointer",
    fontWeight: 800,
    width: "fit-content",
  },
  historyModal: {
    width: "100%",
    maxWidth: 900,
    maxHeight: "90vh",
    background: "white",
    borderRadius: 16,
    padding: 20,
    boxShadow: "0 20px 60px rgba(0,0,0,0.25)",
    overflowY: "auto",
  },
  historyBook: {
    display: "flex",
    flexDirection: "column",
    gap: 20,
  },
  historyPage: {
    background: "#fefefe",
    border: "2px solid #ddd",
    borderRadius: 8,
    padding: 24,
    minHeight: 400,
    boxShadow: "0 4px 12px rgba(0,0,0,0.1)",
    position: "relative",
  },
  pageNumber: {
    position: "absolute",
    top: 12,
    right: 16,
    fontSize: 11,
    fontWeight: 600,
    color: "#666",
    background: "#f0f0f0",
    padding: "4px 8px",
    borderRadius: 4,
  },
  pageDate: {
    fontSize: 14,
    fontWeight: 1000,
    color: "#374151",
    marginBottom: 16,
    textAlign: "center",
  },
  noteContent: {
    fontSize: 15,
    lineHeight: 1.6,
    color: "#1f2937",
  },
  historyNoteTitle: {
    fontSize: 18,
    fontWeight: 1000,
    color: "#111827",
    marginBottom: 12,
  },
  historyNoteMeta: {
    fontSize: 12,
    color: "#6b7280",
    marginBottom: 16,
  },
  historyNoteBody: {
    fontSize: 15,
    lineHeight: 1.7,
    color: "#374151",
    whiteSpace: "pre-wrap",
  },
  bookControls: {
    display: "flex",
    justifyContent: "center",
    alignItems: "center",
    gap: 20,
    marginTop: 20,
  },
  bookNavBtn: {
    border: "1px solid #d1d5db",
    background: "#8b5cf6",
    color: "white",
    borderRadius: 8,
    padding: "10px 16px",
    cursor: "pointer",
    fontWeight: 800,
    fontSize: 14,
  },
  pageIndicator: {
    fontSize: 14,
    fontWeight: 1000,
    color: "#374151",
    background: "#f3f4f6",
    padding: "8px 16px",
    borderRadius: 6,
  },
};

export default DoctorDashboard;
