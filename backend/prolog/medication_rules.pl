% =========================================================
% medication_rules.pl
% Medication Recommendations per Disease
% Format: medication(Disease, Drug, Dose, Route, Class, Notes)
% =========================================================

% =========================================================
% DISCLAIMER
% This file is for clinical decision support ONLY.
% All prescribing decisions must be made by a qualified
% clinician with full clinical context. Drug doses shown
% are general adult references — always verify against
% current formulary, renal/hepatic function, and weight.
% =========================================================

% medication(Disease, DrugName, Dose, Route, DrugClass, Notes).

% --- Common Cold ---
medication(common_cold, 'Paracetamol', '500-1000mg every 4-6 hours PRN', 'Oral', 'Analgesic/Antipyretic', 'Max 4g/24h; symptomatic relief only').
medication(common_cold, 'Ibuprofen', '200-400mg every 6-8 hours PRN', 'Oral', 'NSAID', 'Take with food; avoid if peptic ulcer or renal impairment').
medication(common_cold, 'Pseudoephedrine', '60mg every 4-6 hours PRN', 'Oral', 'Decongestant', 'Avoid in hypertension; short-term use only').
medication(common_cold, 'Saline nasal spray', 'As needed', 'Intranasal', 'Mucolytic / Irrigant', 'Safe; suitable in pregnancy').

% --- Influenza ---
medication(influenza, 'Oseltamivir (Tamiflu)', '75mg twice daily for 5 days', 'Oral', 'Neuraminidase Inhibitor', 'Start within 48 hours of symptom onset; dose adjust for eGFR <30').
medication(influenza, 'Zanamivir', '10mg inhaled twice daily for 5 days', 'Inhaled', 'Neuraminidase Inhibitor', 'Avoid in asthma/COPD; alternative if resistant to oseltamivir').
medication(influenza, 'Paracetamol', '500-1000mg every 4-6 hours PRN', 'Oral', 'Analgesic/Antipyretic', 'Fever and myalgia relief').
medication(influenza, 'Ibuprofen', '400mg every 6-8 hours PRN', 'Oral', 'NSAID', 'Antipyretic and analgesic; avoid in renal impairment').

% --- COVID-19 ---
medication(covid19, 'Nirmatrelvir/Ritonavir (Paxlovid)', '300mg/100mg twice daily for 5 days', 'Oral', 'Antiviral Protease Inhibitor', 'Within 5 days of symptoms; significant drug interactions via CYP3A4').
medication(covid19, 'Remdesivir', '200mg Day 1, then 100mg Days 2-5', 'IV', 'Antiviral RNA Polymerase Inhibitor', 'For hospitalised patients requiring O2; liver monitoring').
medication(covid19, 'Dexamethasone', '6mg daily for up to 10 days', 'Oral/IV', 'Corticosteroid', 'Only if requiring supplemental O2 — harmful if not on O2').
medication(covid19, 'Molnupiravir', '800mg twice daily for 5 days', 'Oral', 'Antiviral Mutagenic Agent', 'Not for use in pregnancy or females of childbearing age without contraception').
medication(covid19, 'Paracetamol', '500-1000mg every 4-6 hours PRN', 'Oral', 'Analgesic/Antipyretic', 'Symptomatic relief; preferred over NSAIDs').

% --- Allergic Rhinitis ---
medication(allergic_rhinitis, 'Cetirizine', '10mg once daily', 'Oral', 'Second-generation antihistamine', 'Non-sedating; preferred for daytime use').
medication(allergic_rhinitis, 'Loratadine', '10mg once daily', 'Oral', 'Second-generation antihistamine', 'Non-sedating; safe in most patients').
medication(allergic_rhinitis, 'Fexofenadine', '120-180mg once daily', 'Oral', 'Second-generation antihistamine', 'Minimal sedation; avoid with grapefruit juice').
medication(allergic_rhinitis, 'Fluticasone nasal spray', '50mcg 2 sprays per nostril once daily', 'Intranasal', 'Intranasal corticosteroid', 'First-line; regular use for persistent symptoms').
medication(allergic_rhinitis, 'Mometasone nasal spray', '100mcg per nostril once daily', 'Intranasal', 'Intranasal corticosteroid', 'Effective for moderate-severe persistent rhinitis').
medication(allergic_rhinitis, 'Azelastine nasal spray', '140mcg per nostril twice daily', 'Intranasal', 'Antihistamine nasal spray', 'Rapid onset; may cause mild sedation').

% --- Sinusitis ---
medication(sinusitis, 'Amoxicillin', '500mg three times daily for 5-7 days', 'Oral', 'Penicillin antibiotic', 'For bacterial sinusitis; most are viral and self-limiting').
medication(sinusitis, 'Co-amoxiclav', '625mg three times daily for 7 days', 'Oral', 'Penicillin/Beta-lactamase inhibitor', 'Use if amoxicillin fails or if high resistance likely').
medication(sinusitis, 'Paracetamol', '500-1000mg every 4-6 hours PRN', 'Oral', 'Analgesic/Antipyretic', 'Symptomatic pain and fever relief').
medication(sinusitis, 'Mometasone nasal spray', '100mcg per nostril twice daily', 'Intranasal', 'Intranasal corticosteroid', 'Reduces mucosal oedema').
medication(sinusitis, 'Saline nasal irrigation', 'Twice daily', 'Intranasal', 'Irrigant', 'Clears mucus; improves drainage').

% --- Pharyngitis / Tonsillitis ---
medication(pharyngitis, 'Phenoxymethylpenicillin', '500mg four times daily for 10 days', 'Oral', 'Penicillin antibiotic', 'First-line for streptococcal pharyngitis').
medication(pharyngitis, 'Amoxicillin', '500mg three times daily for 10 days', 'Oral', 'Penicillin antibiotic', 'Alternative; avoid if suspect mononucleosis — risk of rash').
medication(pharyngitis, 'Clarithromycin', '250-500mg twice daily for 7 days', 'Oral', 'Macrolide', 'For penicillin allergy').
medication(tonsillitis, 'Benzylpenicillin', '1.2g IV 4-6 hourly', 'IV', 'Penicillin antibiotic', 'For severe tonsillitis requiring IV treatment').
medication(tonsillitis, 'Dexamethasone', '10mg single dose', 'Oral/IV', 'Corticosteroid', 'Reduces throat oedema in severe tonsillitis; consider co-prescribing').

% --- Otitis Media ---
medication(otitis_media, 'Amoxicillin', '500mg three times daily for 5-7 days', 'Oral', 'Penicillin antibiotic', 'First-line bacterial OM; watchful waiting in mild cases').
medication(otitis_media, 'Co-amoxiclav', '625mg three times daily for 7 days', 'Oral', 'Penicillin/Beta-lactamase inhibitor', 'Second-line or recurrent OM').
medication(otitis_media, 'Paracetamol', '500-1000mg every 4-6 hours PRN', 'Oral', 'Analgesic/Antipyretic', 'Pain and fever management').

% --- Conjunctivitis ---
medication(conjunctivitis, 'Chloramphenicol eye drops', '1 drop 4 times daily for 5 days', 'Topical', 'Antibiotic eye drop', 'Bacterial conjunctivitis; avoid contact lenses during treatment').
medication(conjunctivitis, 'Fusidic acid eye drops', '1 drop twice daily for 7 days', 'Topical', 'Antibiotic eye drop', 'Alternative for bacterial conjunctivitis; better compliance').
medication(conjunctivitis, 'Sodium cromoglicate eye drops', '1-2 drops 4 times daily', 'Topical', 'Mast cell stabiliser', 'Allergic conjunctivitis').
medication(conjunctivitis, 'Antazoline/xylometazoline', '1-2 drops twice daily', 'Topical', 'Antihistamine/Decongestant eye drop', 'Allergic conjunctivitis; short-term use').

% --- Pneumonia ---
medication(pneumonia, 'Amoxicillin', '500-1000mg three times daily for 5-7 days', 'Oral', 'Penicillin antibiotic', 'Community-acquired low severity; first-line').
medication(pneumonia, 'Doxycycline', '200mg Day 1, then 100mg daily for 5 days', 'Oral', 'Tetracycline antibiotic', 'Atypical cover; for penicillin allergy or severe CAP').
medication(pneumonia, 'Clarithromycin', '500mg twice daily for 5-7 days', 'Oral', 'Macrolide', 'Add to amoxicillin for dual atypical cover in moderate CAP').
medication(pneumonia, 'Benzylpenicillin + Gentamicin', '1.2g QDS + 5mg/kg OD', 'IV', 'Penicillin + Aminoglycoside', 'Severe CAP requiring IV; gentamicin requires drug level monitoring').
medication(pneumonia, 'Co-amoxiclav', '1.2g three times daily', 'IV', 'Penicillin/Beta-lactamase inhibitor', 'Alternative IV broad-spectrum CAP').
medication(pneumonia, 'Piperacillin-Tazobactam', '4.5g three times daily', 'IV', 'Antipseudomonal penicillin', 'HAP/VAP or immunocompromised; guided by microbiology').

% --- Asthma Exacerbation ---
medication(asthma_exacerbation, 'Salbutamol nebulised', '2.5-5mg via nebuliser every 15-20 min', 'Inhaled', 'Short-acting beta-2 agonist', 'First-line; repeat as needed in acute setting').
medication(asthma_exacerbation, 'Ipratropium nebulised', '0.5mg every 20 min x 3 then 4-6 hourly', 'Inhaled', 'Short-acting muscarinic antagonist', 'Add to salbutamol for moderate-severe exacerbation').
medication(asthma_exacerbation, 'Prednisolone', '40-50mg daily for 5 days', 'Oral', 'Corticosteroid', 'Reduces airway inflammation; start promptly').
medication(asthma_exacerbation, 'Hydrocortisone', '100mg IV every 6 hours', 'IV', 'Corticosteroid', 'If unable to take oral steroids').
medication(asthma_exacerbation, 'Magnesium sulphate', '2g IV over 20 minutes', 'IV', 'Bronchodilator / Smooth muscle relaxant', 'Severe/life-threatening acute asthma; one-off dose').
medication(asthma_exacerbation, 'Heliox (helium-oxygen)', 'Titrated delivery', 'Inhaled', 'Gas mixture', 'Reduces work of breathing; adjunct in severe cases').

% --- Tuberculosis ---
medication(tuberculosis, 'Isoniazid', '300mg daily', 'Oral', 'Antitubercular', '2 months initial phase (HRZE); pyridoxine supplementation to prevent neuropathy').
medication(tuberculosis, 'Rifampicin', '600mg daily (>50kg) or 450mg (<50kg)', 'Oral', 'Antitubercular / Rifamycin', '6 months total; orange discolouration of secretions; major drug interactions').
medication(tuberculosis, 'Pyrazinamide', '2g daily', 'Oral', 'Antitubercular', 'Initial 2 months; monitor LFTs; avoid in severe liver disease').
medication(tuberculosis, 'Ethambutol', '15-25mg/kg daily', 'Oral', 'Antitubercular', 'Initial 2 months; monitor visual acuity — risk of optic neuritis').
medication(tuberculosis, 'Pyridoxine', '10-25mg daily', 'Oral', 'Vitamin B6', 'Co-prescribed with isoniazid to prevent peripheral neuropathy').

% --- COPD Exacerbation ---
medication(copd_exacerbation, 'Salbutamol nebulised', '2.5mg every 4-6 hours', 'Inhaled', 'SABA', 'Bronchodilation; caution with hypokalaemia').
medication(copd_exacerbation, 'Ipratropium nebulised', '500mcg every 6-8 hours', 'Inhaled', 'SAMA', 'Add to salbutamol; improve bronchodilation').
medication(copd_exacerbation, 'Prednisolone', '30-40mg daily for 5 days', 'Oral', 'Corticosteroid', 'Reduces exacerbation duration; not for long-term use').
medication(copd_exacerbation, 'Amoxicillin', '500mg three times daily for 5 days', 'Oral', 'Antibiotic', 'If sputum purulent; bacterial exacerbation').
medication(copd_exacerbation, 'Doxycycline', '100mg twice daily for 5 days', 'Oral', 'Tetracycline antibiotic', 'Alternative antibiotic for purulent exacerbations').
medication(copd_exacerbation, 'Controlled O2', 'Target SpO2 88-92%', 'Inhalation', 'Oxygen therapy', 'Avoid high-flow O2 — risk of hypercapnia in COPD').

% --- Gastroenteritis ---
medication(gastroenteritis, 'Oral Rehydration Salts (ORS)', '200-400ml after each loose stool', 'Oral', 'Electrolyte solution', 'First-line; WHO formula; small frequent sips').
medication(gastroenteritis, 'Loperamide', '4mg initial then 2mg after each stool; max 16mg/day', 'Oral', 'Anti-motility agent', 'Avoid in bloody diarrhoea or suspected invasive infection').
medication(gastroenteritis, 'Metronidazole', '400mg three times daily for 5-7 days', 'Oral', 'Nitroimidazole antibiotic', 'For Giardia or C. difficile (if mild); avoid alcohol').
medication(gastroenteritis, 'Ondansetron', '4mg every 6-8 hours PRN', 'Oral/IV', 'Antiemetic 5-HT3 antagonist', 'For nausea/vomiting; caution with QT prolongation').
medication(gastroenteritis, 'Zinc supplementation', '20mg daily for 10-14 days', 'Oral', 'Micronutrient', 'In children in developing countries; reduces duration').

% --- GERD ---
medication(gerd, 'Omeprazole', '20-40mg once daily', 'Oral', 'Proton Pump Inhibitor (PPI)', 'Take 30 min before breakfast; standard first-line').
medication(gerd, 'Lansoprazole', '15-30mg once daily', 'Oral', 'Proton Pump Inhibitor', 'Alternative PPI; generic widely available').
medication(gerd, 'Pantoprazole', '20-40mg once daily', 'Oral', 'Proton Pump Inhibitor', 'IV formulation available for inpatients').
medication(gerd, 'Ranitidine', '150mg twice daily', 'Oral', 'H2 receptor antagonist', 'Milder GERD; second-line to PPIs').
medication(gerd, 'Gaviscon (alginate)', '10-20ml after meals and at bedtime', 'Oral', 'Alginate / Antacid', 'Reduces reflux by forming a raft; safe in pregnancy').
medication(gerd, 'Domperidone', '10mg three times daily before meals', 'Oral', 'Prokinetic', 'Improves gastric emptying; cardiac risk — avoid in elderly').

% --- Appendicitis ---
medication(appendicitis, 'Cefuroxime', '1.5g IV pre-operatively', 'IV', 'Second-generation cephalosporin', 'Surgical prophylaxis; adjust if allergy').
medication(appendicitis, 'Metronidazole', '500mg IV pre-operatively', 'IV', 'Nitroimidazole antibiotic', 'Anaerobic cover; given with cephalosporin').
medication(appendicitis, 'Morphine', '5-10mg IV/IM titrated', 'IV/IM', 'Opioid analgesic', 'Adequate analgesia; does not mask examination findings').
medication(appendicitis, 'Paracetamol', '1g IV/oral every 6 hours', 'IV/Oral', 'Analgesic', 'Co-analgesia; reduces opioid requirement').

% --- Hepatitis ---
medication(hepatitis, 'Tenofovir Disoproxil', '300mg once daily', 'Oral', 'Nucleotide reverse transcriptase inhibitor', 'Hepatitis B; first-line antiviral').
medication(hepatitis, 'Entecavir', '0.5-1mg once daily', 'Oral', 'Nucleoside analogue', 'Hepatitis B; alternative to tenofovir').
medication(hepatitis, 'Sofosbuvir/Velpatasvir', '400mg/100mg once daily for 12 weeks', 'Oral', 'NS5B polymerase + NS5A inhibitor', 'Pan-genotypic Hepatitis C; high cure rates').
medication(hepatitis, 'Glecaprevir/Pibrentasvir', '300mg/120mg once daily for 8 weeks', 'Oral', 'NS3/4A protease + NS5A inhibitor', 'Hepatitis C; 8-week regimen for compensated cirrhosis').
medication(hepatitis, 'Prednisolone', '40-60mg daily tapering over 6 weeks', 'Oral', 'Corticosteroid', 'Autoimmune hepatitis; combined with azathioprine').

% --- UTI ---
medication(uti, 'Trimethoprim', '200mg twice daily for 7 days (F) / 14 days (M)', 'Oral', 'Antifolate antibiotic', 'First-line simple UTI; avoid if high local resistance').
medication(uti, 'Nitrofurantoin', '100mg MR twice daily for 5-7 days', 'Oral', 'Nitrofuran antibiotic', 'Active in lower UTI only; avoid if eGFR <45; safe in pregnancy').
medication(uti, 'Cefalexin', '500mg three times daily for 7 days', 'Oral', 'First-generation cephalosporin', 'Pregnancy UTI; safe in penicillin allergy if low risk').
medication(uti, 'Ciprofloxacin', '500mg twice daily for 7 days', 'Oral', 'Fluoroquinolone', 'Reserve for resistant organisms; tendon damage risk').

% --- Pyelonephritis ---
medication(pyelonephritis, 'Ciprofloxacin', '500mg twice daily for 7-10 days', 'Oral', 'Fluoroquinolone', 'First-line outpatient treatment; guided by sensitivities').
medication(pyelonephritis, 'Co-amoxiclav', '625mg three times daily for 14 days', 'Oral', 'Penicillin/BLI', 'If sensitivities confirmed; broader spectrum').
medication(pyelonephritis, 'Gentamicin', '5mg/kg once daily IV', 'IV', 'Aminoglycoside', 'Severe pyelonephritis or sepsis; monitor trough levels and renal function').
medication(pyelonephritis, 'Ceftriaxone', '2g once daily IV', 'IV', 'Third-generation cephalosporin', 'IV option for moderate-severe; step-down to oral when improving').

% --- Malaria ---
medication(malaria, 'Artemether-Lumefantrine (Coartem)', '4 tablets at 0, 8, 24, 36, 48, 60 hours', 'Oral', 'Artemisinin combination therapy (ACT)', 'First-line uncomplicated P. falciparum; take with fatty food').
medication(malaria, 'Artesunate IV', '2.4mg/kg at 0, 12, 24 hours then daily', 'IV', 'Artemisinin derivative', 'Severe/complicated malaria; gold standard IV treatment').
medication(malaria, 'Quinine + Doxycycline', 'Quinine 10mg/kg TDS + Doxycycline 100mg BD x 7 days', 'Oral', 'Quinoline + Tetracycline', 'Alternative for P. falciparum; second-line or if ACT unavailable').
medication(malaria, 'Chloroquine', '25mg base/kg over 3 days', 'Oral', 'Aminoquinoline', 'Vivax/ovale/malariae; NOT for P. falciparum in most regions').
medication(malaria, 'Primaquine', '0.25-0.5mg/kg daily for 14 days', 'Oral', '8-aminoquinoline', 'Radical cure for P. vivax/ovale; check G6PD before use').

% --- Dengue Fever ---
medication(dengue_fever, 'Paracetamol', '500-1000mg every 4-6 hours', 'Oral', 'Analgesic/Antipyretic', 'Preferred; do NOT use NSAIDs or aspirin — bleeding risk').
medication(dengue_fever, 'IV Normal Saline', '5-10ml/kg/hour, titrated', 'IV', 'IV Fluid', 'For dengue with warning signs; close fluid monitoring').

% --- Typhoid Fever ---
medication(typhoid_fever, 'Azithromycin', '500mg once daily for 7 days', 'Oral', 'Macrolide', 'First-line outpatient; increasingly preferred over fluoroquinolones').
medication(typhoid_fever, 'Ciprofloxacin', '500mg twice daily for 10-14 days', 'Oral', 'Fluoroquinolone', 'Only if sensitive; increasing resistance in South Asia/Africa').
medication(typhoid_fever, 'Ceftriaxone', '2g IV once daily for 10-14 days', 'IV', 'Third-generation cephalosporin', 'Severe typhoid or MDR strains; inpatient setting').

% --- Meningitis ---
medication(meningitis, 'Ceftriaxone', '2g IV twice daily', 'IV', 'Third-generation cephalosporin', 'First-line empirical treatment; do not delay for LP').
medication(meningitis, 'Benzylpenicillin', '2.4g IV every 4 hours', 'IV', 'Penicillin antibiotic', 'If CT and LP confirm pneumococcal and penicillin sensitive').
medication(meningitis, 'Dexamethasone', '0.15mg/kg every 6 hours for 4 days', 'IV', 'Corticosteroid', 'Start before or with antibiotics — reduces deafness and morbidity').
medication(meningitis, 'Aciclovir', '10mg/kg every 8 hours', 'IV', 'Antiviral', 'Add if HSV encephalitis/meningitis suspected').
medication(meningitis, 'Ampicillin', '2g IV every 4 hours', 'IV', 'Penicillin antibiotic', 'Add for Listeria cover in elderly, immunocompromised, or neonates').

% --- Stroke ---
medication(stroke, 'Alteplase (tPA)', '0.9mg/kg IV (max 90mg); 10% bolus then 90% over 60 min', 'IV', 'Thrombolytic', 'Ischaemic stroke within 4.5 hours of onset; exclude haemorrhage first').
medication(stroke, 'Aspirin', '300mg loading then 75mg daily', 'Oral', 'Antiplatelet', 'After haemorrhage excluded; start within 24 hours of thrombolysis or if no thrombolysis').
medication(stroke, 'Heparin (LMWH)', 'As per VTE prophylaxis protocol', 'SC', 'Anticoagulant', 'VTE prophylaxis in immobile stroke patients; not therapeutic in acute ischaemic stroke').
medication(stroke, 'Atorvastatin', '80mg once daily', 'Oral', 'Statin', 'Start promptly for secondary prevention').

% --- Epilepsy Seizure ---
medication(epilepsy_seizure, 'Lorazepam', '4mg IV (0.1mg/kg)', 'IV', 'Benzodiazepine', 'First-line status epilepticus; repeat once after 5-10 min').
medication(epilepsy_seizure, 'Diazepam rectal', '10-20mg PR', 'Rectal', 'Benzodiazepine', 'If no IV access; community use').
medication(epilepsy_seizure, 'Midazolam buccal', '10mg buccal', 'Buccal', 'Benzodiazepine', 'Community first-line; easy to administer').
medication(epilepsy_seizure, 'Levetiracetam', '60mg/kg IV (max 4500mg) over 15 min', 'IV', 'Anticonvulsant', 'Second-line status epilepticus; fewer interactions').
medication(epilepsy_seizure, 'Phenytoin', '20mg/kg IV at 50mg/min (max 2g)', 'IV', 'Anticonvulsant', 'Second-line; cardiac monitoring required during infusion').
medication(epilepsy_seizure, 'Sodium valproate', '40mg/kg IV (max 3g)', 'IV', 'Anticonvulsant', 'Second-line; avoid in women of childbearing age if possible').

% --- Migraine ---
medication(migraine, 'Sumatriptan', '50-100mg at onset; may repeat after 2 hours', 'Oral', 'Triptan / 5-HT1B/1D agonist', 'Abort established migraine; max 200mg/24h; avoid in vascular disease').
medication(migraine, 'Sumatriptan', '6mg SC at onset', 'SC', 'Triptan', 'Faster onset than oral; use if vomiting present').
medication(migraine, 'Naratriptan', '2.5mg at onset', 'Oral', 'Triptan', 'Slower onset, longer duration; fewer adverse effects').
medication(migraine, 'Rizatriptan', '10mg at onset', 'Oral', 'Triptan', 'Fast onset; available as wafer formulation').
medication(migraine, 'Aspirin', '900mg at onset with metoclopramide', 'Oral', 'Analgesic/Antiplatelet', 'Simple effective option; combine with antiemetic').
medication(migraine, 'Metoclopramide', '10mg with analgesic', 'Oral/IV', 'Antiemetic / Prokinetic', 'Treats nausea; improves analgesic absorption').
medication(migraine, 'Topiramate', '25mg daily titrating to 50-100mg twice daily', 'Oral', 'Anticonvulsant / Migraine prophylaxis', 'Prophylaxis; teratogenic — contraindicated in pregnancy').
medication(migraine, 'Propranolol', '40-80mg twice daily', 'Oral', 'Beta-blocker / Migraine prophylaxis', 'Prophylaxis; avoid in asthma').
medication(migraine, 'Amitriptyline', '10-75mg at night', 'Oral', 'Tricyclic antidepressant / Migraine prophylaxis', 'Prophylaxis especially with comorbid depression or tension headache').
medication(migraine, 'Erenumab', '70-140mg monthly SC injection', 'SC', 'CGRP receptor antagonist / Migraine prophylaxis', 'Preventive; for chronic or frequent episodic migraine').

% --- Depression ---
medication(depression, 'Sertraline', '50mg once daily increasing to 100-200mg', 'Oral', 'SSRI', 'First-line; evidence for cardiac safety; anxiety comorbidity').
medication(depression, 'Fluoxetine', '20mg once daily; may increase to 60mg', 'Oral', 'SSRI', 'First-line; long half-life; fewer discontinuation effects').
medication(depression, 'Citalopram', '20mg once daily; max 40mg (20mg if elderly)', 'Oral', 'SSRI', 'QTc monitoring required at higher doses').
medication(depression, 'Escitalopram', '10-20mg once daily', 'Oral', 'SSRI', 'Well-tolerated; few drug interactions').
medication(depression, 'Venlafaxine', '75mg daily increasing to 225mg', 'Oral', 'SNRI', 'Useful in pain comorbidity; discontinuation syndrome common').
medication(depression, 'Mirtazapine', '15-45mg at night', 'Oral', 'NaSSA', 'Useful if poor appetite or insomnia; weight gain and sedation').
medication(depression, 'Amitriptyline', '25-150mg at night', 'Oral', 'Tricyclic antidepressant', 'Older agent; cardiotoxic in overdose; useful for pain').

% --- Anxiety Disorder ---
medication(anxiety_disorder, 'Sertraline', '50mg once daily', 'Oral', 'SSRI', 'First-line GAD/panic disorder; allow 4-6 weeks for effect').
medication(anxiety_disorder, 'Escitalopram', '10-20mg once daily', 'Oral', 'SSRI', 'GAD; fewer interactions').
medication(anxiety_disorder, 'Venlafaxine', '75-225mg daily', 'Oral', 'SNRI', 'GAD; licensed indication').
medication(anxiety_disorder, 'Buspirone', '5mg three times daily titrating to 15-30mg/day', 'Oral', 'Azapirone / Anxiolytic', 'Non-addictive; delayed onset 2-4 weeks; GAD').
medication(anxiety_disorder, 'Diazepam', '2-5mg PRN; short course only', 'Oral', 'Benzodiazepine', 'Short-term only — high dependence risk; avoid long-term').
medication(anxiety_disorder, 'Propranolol', '10-40mg PRN for performance anxiety', 'Oral', 'Beta-blocker', 'Reduces somatic symptoms; situational/performance anxiety').
medication(anxiety_disorder, 'Pregabalin', '25-150mg twice daily', 'Oral', 'Gabapentinoid', 'GAD; also neuropathic pain; abuse potential').

% --- Diabetes / Hyperglycemia (T2DM) ---
medication(diabetes_hyperglycemia, 'Metformin', '500mg twice daily increasing to 1000mg twice daily', 'Oral', 'Biguanide', 'First-line T2DM; weight neutral; withhold if eGFR <30 or contrast').
medication(diabetes_hyperglycemia, 'Empagliflozin', '10-25mg once daily', 'Oral', 'SGLT-2 inhibitor', 'Cardiorenal protective; avoid if eGFR <30; risk of DKA and UTI').
medication(diabetes_hyperglycemia, 'Dapagliflozin', '10mg once daily', 'Oral', 'SGLT-2 inhibitor', 'Heart failure and CKD benefit; sick day rules important').
medication(diabetes_hyperglycemia, 'Semaglutide', '0.5-2mg once weekly SC or 7-14mg oral', 'SC/Oral', 'GLP-1 receptor agonist', 'Weight loss + cardiovascular benefit; nausea common initially').
medication(diabetes_hyperglycemia, 'Sitagliptin', '100mg once daily', 'Oral', 'DPP-4 inhibitor', 'Weight neutral; dose-reduce in renal impairment').
medication(diabetes_hyperglycemia, 'Gliclazide MR', '30-120mg once daily', 'Oral', 'Sulphonylurea', 'Risk of hypoglycaemia; use with caution in elderly').
medication(diabetes_hyperglycemia, 'Insulin glargine', '10 units at bedtime, titrated', 'SC', 'Basal insulin analogue', 'Once-daily basal insulin; titrate to fasting glucose 4-7 mmol/L').
medication(diabetes_hyperglycemia, 'Insulin aspart', 'Variable; with meals', 'SC', 'Rapid-acting insulin analogue', 'Bolus insulin; adjust dose based on carbohydrate intake and glucose').

% --- Hypoglycemia ---
medication(hypoglycemia, 'Oral glucose', '15-20g fast-acting glucose (e.g. glucose tablets, juice)', 'Oral', 'Carbohydrate', 'Conscious patient; recheck in 15 min').
medication(hypoglycemia, 'Dextrose 10%', '200ml IV over 15 minutes', 'IV', 'IV glucose', 'If unable to take oral; preferred over 50% dextrose due to vein irritation').
medication(hypoglycemia, 'Dextrose 50%', '50ml IV', 'IV', 'IV glucose', 'If Dextrose 10% not available; flush line with saline').
medication(hypoglycemia, 'Glucagon', '1mg IM/SC', 'IM/SC', 'Glucagon hormone', 'If no IV access; works by mobilising glycogen — not effective in starvation').

% --- Hypothyroidism ---
medication(hypothyroidism, 'Levothyroxine', '25-50mcg daily increasing by 25mcg every 4-6 weeks', 'Oral', 'Thyroid hormone replacement', 'Take 30-60 min before food; recheck TFTs at 6-8 weeks').
medication(hypothyroidism, 'Levothyroxine (elderly)', '12.5-25mcg daily — start low', 'Oral', 'Thyroid hormone replacement', 'Start very low in elderly or ischaemic heart disease — risk of angina').

% --- Hyperthyroidism ---
medication(hyperthyroidism, 'Carbimazole', '20-40mg daily in divided doses', 'Oral', 'Thionamide / Anti-thyroid drug', 'Block synthesis; FBC monitoring — risk of agranulocytosis').
medication(hyperthyroidism, 'Propylthiouracil', '100-150mg three times daily', 'Oral', 'Thionamide / Anti-thyroid drug', 'Preferred in first trimester pregnancy; blocks conversion T4 to T3').
medication(hyperthyroidism, 'Propranolol', '20-40mg three times daily', 'Oral', 'Beta-blocker', 'Symptomatic control of tremor, palpitations; rapid onset').
medication(hyperthyroidism, 'Radioiodine (I-131)', 'Single oral dose (GBq calculated)', 'Oral', 'Radioactive iodine ablation', 'Definitive treatment; may cause hypothyroidism; avoid in pregnancy').

% --- Hypertensive Urgency ---
medication(hypertensive_urgency, 'Amlodipine', '5-10mg once daily', 'Oral', 'Calcium channel blocker', 'Gradual reduction; do not reduce BP too rapidly').
medication(hypertensive_urgency, 'Labetalol', '100-200mg twice daily', 'Oral', 'Alpha/Beta-blocker', 'Oral for urgency; IV for hypertensive emergency').
medication(hypertensive_urgency, 'Ramipril', '2.5-10mg once daily', 'Oral', 'ACE inhibitor', 'Start after acute management; long-term BP control').
medication(hypertensive_urgency, 'GTN sublingual', '0.4mg SL PRN', 'Sublingual', 'Nitrate', 'If chest pain or acute pulmonary oedema component').
medication(hypertensive_urgency, 'Labetalol IV', '50mg IV bolus over 1 min; infusion 2mg/min', 'IV', 'Alpha/Beta-blocker', 'Hypertensive emergency with end-organ damage; titrate carefully').
medication(hypertensive_urgency, 'Sodium Nitroprusside', '0.3-0.5mcg/kg/min IV titrated', 'IV', 'Vasodilator', 'Hypertensive emergency; short-acting; ICU use; cyanide toxicity risk').

% --- Myocardial Infarction ---
medication(myocardial_infarction, 'Aspirin', '300mg loading dose', 'Oral', 'Antiplatelet', 'ASAP; chewed; follow with 75mg daily lifelong').
medication(myocardial_infarction, 'Ticagrelor', '180mg loading then 90mg twice daily', 'Oral', 'P2Y12 Antiplatelet', 'NSTEMI/STEMI; preferred over clopidogrel; 12 months post-PCI').
medication(myocardial_infarction, 'Clopidogrel', '300-600mg loading then 75mg daily', 'Oral', 'P2Y12 Antiplatelet', 'Alternative to ticagrelor; also used if ticagrelor contraindicated').
medication(myocardial_infarction, 'Morphine', '2-5mg IV titrated PRN', 'IV', 'Opioid analgesic', 'Analgesia; use cautiously — may reduce efficacy of oral antiplatelets').
medication(myocardial_infarction, 'GTN sublingual', '0.4mg SL; repeat up to 3 times', 'SL', 'Nitrate', 'Vasodilation; avoid if SBP <90 or recent PDE5 inhibitor').
medication(myocardial_infarction, 'Metoprolol', '25-50mg IV then oral titrated', 'IV/Oral', 'Beta-1 selective blocker', 'Reduces infarct size; avoid if shock, severe HF, or bradycardia').
medication(myocardial_infarction, 'Atorvastatin', '80mg once daily', 'Oral', 'Statin', 'Commence in-hospital; high-intensity statin lifelong').
medication(myocardial_infarction, 'Ramipril', '2.5-10mg once daily', 'Oral', 'ACE inhibitor', 'Post-MI left ventricular dysfunction; start when haemodynamically stable').
medication(myocardial_infarction, 'Enoxaparin', '1mg/kg SC twice daily', 'SC', 'LMWH anticoagulant', 'NSTEMI anticoagulation; dose adjust for renal impairment and elderly').
medication(myocardial_infarction, 'Tenecteplase', 'Weight-based IV bolus', 'IV', 'Thrombolytic', 'STEMI if primary PCI unavailable within 120 min; confirm no contraindications').

% --- Heart Failure ---
medication(heart_failure_exacerbation, 'Furosemide', '40-80mg IV bolus; titrate by fluid balance', 'IV', 'Loop diuretic', 'Decongestion; monitor electrolytes closely').
medication(heart_failure_exacerbation, 'GTN infusion', '1-10mg/hour IV, titrated', 'IV', 'Nitrate / Venodilator', 'Reduces preload; for acute pulmonary oedema; avoid if SBP <90').
medication(heart_failure_exacerbation, 'Morphine', '2-5mg IV', 'IV', 'Opioid', 'Reduces respiratory distress and anxiety; caution — may reduce respiratory drive').
medication(heart_failure_exacerbation, 'Ramipril', '2.5-10mg once daily', 'Oral', 'ACE inhibitor', 'Cornerstone chronic HFrEF; start when stable').
medication(heart_failure_exacerbation, 'Sacubitril/Valsartan', '24/26mg to 97/103mg twice daily', 'Oral', 'ARNI', 'Superior to ACE inhibitor in stable HFrEF; do not combine with ACEi').
medication(heart_failure_exacerbation, 'Bisoprolol', '1.25-10mg once daily (titrate up)', 'Oral', 'Beta-1 selective blocker', 'HFrEF; start low, go slow; do not initiate in acutely decompensated HF').
medication(heart_failure_exacerbation, 'Spironolactone', '25-50mg once daily', 'Oral', 'Aldosterone antagonist', 'Add in HFrEF EF<35%; monitor K+ and renal function closely').
medication(heart_failure_exacerbation, 'Dapagliflozin', '10mg once daily', 'Oral', 'SGLT-2 inhibitor', 'Reduces hospitalisation and mortality in HFrEF and HFpEF').
medication(heart_failure_exacerbation, 'Dobutamine', '2-20mcg/kg/min IV infusion', 'IV', 'Inotropic sympathomimetic', 'Severe decompensated HF with low output; ICU level care').

% --- Pulmonary Embolism ---
medication(pulmonary_embolism, 'Apixaban', '10mg twice daily for 7 days then 5mg twice daily', 'Oral', 'Direct oral anticoagulant (DOAC)', 'First-line PE; no INR monitoring required').
medication(pulmonary_embolism, 'Rivaroxaban', '15mg twice daily with food for 3 weeks then 20mg daily', 'Oral', 'DOAC', 'Alternative DOAC; good evidence base for VTE').
medication(pulmonary_embolism, 'Enoxaparin', '1.5mg/kg SC once daily', 'SC', 'LMWH', 'Bridge to warfarin or use in pregnancy; dose adjust in renal impairment').
medication(pulmonary_embolism, 'Unfractionated heparin', '80 units/kg bolus then 18 units/kg/hour', 'IV', 'Anticoagulant', 'Massive PE or renal failure; reversible with protamine; APTT monitoring').
medication(pulmonary_embolism, 'Alteplase', '100mg IV over 2 hours', 'IV', 'Thrombolytic', 'Massive PE with haemodynamic compromise; high bleeding risk').
medication(pulmonary_embolism, 'Warfarin', '5-10mg daily, INR-guided', 'Oral', 'Vitamin K antagonist', 'Long-term if DOAC not suitable; target INR 2-3').

% --- Atrial Fibrillation ---
medication(atrial_fibrillation, 'Apixaban', '5mg twice daily (2.5mg if ≥2 risk criteria)', 'Oral', 'DOAC', 'Stroke prophylaxis; CHA2DS2-VASc guided; preferred over warfarin').
medication(atrial_fibrillation, 'Bisoprolol', '2.5-10mg once daily', 'Oral', 'Beta-blocker', 'Rate control; first-line for most patients').
medication(atrial_fibrillation, 'Digoxin', '125-250mcg once daily', 'Oral', 'Cardiac glycoside', 'Rate control; sedentary patients; narrow therapeutic window').
medication(atrial_fibrillation, 'Amiodarone', '200mg three times daily for 1 week then reduce', 'Oral', 'Class III antiarrhythmic', 'Rhythm control; multiple organ toxicities — lung, liver, thyroid').
medication(atrial_fibrillation, 'Flecainide', '50-150mg twice daily', 'Oral', 'Class IC antiarrhythmic', 'Rhythm control in absence of structural heart disease').
medication(atrial_fibrillation, 'DC cardioversion', 'Synchronised 200J biphasic', 'External', 'Electrical cardioversion', 'Haemodynamically unstable AF or rhythm control strategy').

% --- Anaphylaxis ---
medication(anaphylaxis, 'Adrenaline (Epinephrine)', '0.5mg (0.5ml of 1:1000) IM anterolateral thigh', 'IM', 'Sympathomimetic / Alpha + Beta agonist', 'FIRST-LINE; repeat every 5 minutes if no improvement; can use IV in cardiac arrest').
medication(anaphylaxis, 'Chlorphenamine', '10mg slow IV/IM', 'IV/IM', 'First-generation antihistamine', 'Adjunct — reduces urticaria/itching; does NOT replace adrenaline').
medication(anaphylaxis, 'Hydrocortisone', '200mg IV/IM', 'IV/IM', 'Corticosteroid', 'Adjunct — reduces late-phase reaction; does NOT replace adrenaline').
medication(anaphylaxis, 'Salbutamol nebulised', '5mg if bronchospasm persists', 'Inhaled', 'Beta-2 agonist', 'For bronchospasm; adjunct to adrenaline').
medication(anaphylaxis, 'IV Normal Saline', '500-1000ml IV fluid challenge', 'IV', 'Crystalloid', 'Hypotension management; large volume may be required').

% --- Cellulitis ---
medication(cellulitis, 'Flucloxacillin', '500mg-1g four times daily for 5-7 days', 'Oral', 'Penicillinase-resistant penicillin', 'First-line for non-purulent cellulitis; Staph/Strep cover').
medication(cellulitis, 'Co-amoxiclav', '625mg three times daily for 7 days', 'Oral', 'Penicillin/BLI', 'Bite wounds or polymicrobial cellulitis; broader spectrum').
medication(cellulitis, 'Clarithromycin', '500mg twice daily for 7 days', 'Oral', 'Macrolide', 'Penicillin allergy alternative').
medication(cellulitis, 'Flucloxacillin IV', '1-2g IV four times daily', 'IV', 'Penicillinase-resistant penicillin', 'Severe cellulitis, systemically unwell; step-down to oral when improving').
medication(cellulitis, 'Vancomycin', '25-30mg/kg/day IV divided 8-12 hourly', 'IV', 'Glycopeptide', 'MRSA cellulitis; TDM-guided dosing').

% --- Urticaria / Allergic Reaction ---
medication(allergic_reaction, 'Cetirizine', '10mg once daily', 'Oral', 'Antihistamine', 'Mild allergic reaction; pruritus and urticaria').
medication(allergic_reaction, 'Chlorphenamine', '4mg every 4-6 hours', 'Oral', 'Antihistamine', 'Acute mild-moderate allergic reaction; sedating').
medication(allergic_reaction, 'Prednisolone', '30-40mg daily for 3-5 days', 'Oral', 'Corticosteroid', 'Moderate reaction or persistent urticaria').
medication(allergic_reaction, 'Hydroxyzine', '25mg at night increasing to 25mg three times daily', 'Oral', 'Antihistamine', 'Chronic urticaria with pruritus; sedating').

% --- Malaria Prophylaxis ---
medication(malaria, 'Atovaquone-proguanil', '1 adult tab daily from 1-2 days before to 7 days after', 'Oral', 'Antiprotozoal combination', 'Short-course high-efficacy prophylaxis for travellers').
medication(malaria, 'Doxycycline', '100mg once daily from 2 days before to 4 weeks after', 'Oral', 'Tetracycline antibiotic / Antimalarial', 'Broad-spectrum; cheap; photosensitivity risk').
medication(malaria, 'Mefloquine', '250mg weekly from 2-3 weeks before to 4 weeks after', 'Oral', 'Quinoline methanol / Antimalarial', 'Weekly dosing; neuropsychiatric side effects — screen before use').

% --- Gout ---
medication(gout, 'Colchicine', '500mcg two to three times daily for 2-3 days', 'Oral', 'Anti-gout / Microtubule inhibitor', 'Acute gout; start early; GI side effects common').
medication(gout, 'Naproxen', '500mg twice daily for 5-7 days', 'Oral', 'NSAID', 'Acute gout; avoid in renal impairment').
medication(gout, 'Indomethacin', '50mg three times daily for 5-7 days', 'Oral', 'NSAID', 'Highly effective for acute gout; GI side effects').
medication(gout, 'Prednisolone', '30mg daily for 5 days', 'Oral', 'Corticosteroid', 'If NSAIDs/colchicine contraindicated; or polyarticular gout').
medication(gout, 'Allopurinol', '100mg daily increasing to 200-300mg daily', 'Oral', 'Xanthine oxidase inhibitor / Urate-lowering therapy', 'Long-term prevention; start 2-4 weeks after acute episode; titrate to urate <360 mmol/L').
medication(gout, 'Febuxostat', '80-120mg once daily', 'Oral', 'Xanthine oxidase inhibitor', 'Alternative to allopurinol; avoid in cardiovascular disease').

% --- Rheumatoid Arthritis ---
medication(rheumatoid_arthritis, 'Methotrexate', '7.5-25mg once weekly + folic acid 5mg weekly (day after)', 'Oral', 'DMARD / Antimetabolite', 'First-line DMARD; monitor FBC and LFTs monthly; teratogenic').
medication(rheumatoid_arthritis, 'Hydroxychloroquine', '200-400mg daily', 'Oral', 'Antimalarial / DMARD', 'Mild RA; combination DMARD; baseline retinal screen').
medication(rheumatoid_arthritis, 'Sulfasalazine', '500mg daily increasing to 1-3g twice daily', 'Oral', 'DMARD / 5-ASA + sulphapyridine', 'Combination DMARD; FBC monitoring; avoid in sulpha allergy').
medication(rheumatoid_arthritis, 'Etanercept', '50mg SC once weekly', 'SC', 'TNF-alpha inhibitor / Biologic', 'After DMARD failure; screen for TB and hepatitis B before starting').
medication(rheumatoid_arthritis, 'Adalimumab', '40mg SC every 2 weeks', 'SC', 'TNF-alpha inhibitor / Biologic', 'Anti-TNF biologic; biosimilars available; TB screening mandatory').
medication(rheumatoid_arthritis, 'Prednisolone', '5-10mg daily (bridge) or 20-40mg short course', 'Oral', 'Corticosteroid', 'Bridge therapy while DMARDs take effect; avoid long-term high-dose').

% --- Pancreatitis ---
medication(pancreatitis, 'IV Normal Saline or Lactated Ringer', '250-500ml/hour IV titrated', 'IV', 'Crystalloid IV fluid', 'Aggressive fluid resuscitation in first 24-48 hours; Ringer preferred if no hypercalcaemia').
medication(pancreatitis, 'Morphine', '2-5mg IV PRN', 'IV', 'Opioid analgesic', 'Adequate pain relief; does not worsen pancreatitis contrary to old beliefs').
medication(pancreatitis, 'Piperacillin-Tazobactam', '4.5g IV three times daily', 'IV', 'Antipseudomonal antibiotic', 'Infected pancreatic necrosis only; not prophylactic').
medication(pancreatitis, 'Meropenem', '1g IV every 8 hours', 'IV', 'Carbapenem antibiotic', 'Severe infected necrotising pancreatitis; broad-spectrum').
medication(pancreatitis, 'Ondansetron', '4-8mg IV every 6-8 hours', 'IV', 'Antiemetic', 'Nausea and vomiting control').

% --- Renal Failure Acute ---
medication(renal_failure_acute, 'IV Normal Saline', '500ml bolus titrated to response', 'IV', 'Crystalloid', 'Pre-renal AKI; careful fluid resuscitation').
medication(renal_failure_acute, 'Furosemide', '40-120mg IV', 'IV', 'Loop diuretic', 'To establish urine output in oliguric AKI after adequate volume replacement; not curative').
medication(renal_failure_acute, 'Calcium Gluconate', '10ml of 10% IV over 5-10 min', 'IV', 'Cardioprotective', 'Hyperkalaemia with ECG changes; cardiac membrane stabilisation').
medication(renal_failure_acute, 'Insulin + Dextrose', '10 units actrapid in 50ml 50% dextrose IV', 'IV', 'K+ shift therapy', 'Hyperkalaemia; drives K+ intracellularly; monitor glucose').
medication(renal_failure_acute, 'Calcium resonium', '15-30g three times daily', 'Oral', 'K+ binder', 'Hyperkalaemia; removes K+ from gut; constipation risk').
medication(renal_failure_acute, 'Sodium bicarbonate', '50ml of 8.4% IV', 'IV', 'Alkalinising agent', 'Severe metabolic acidosis in AKI; temporary measure').

% --- HIV/AIDS ---
medication(hiv_aids, 'Tenofovir + Emtricitabine + Efavirenz', '1 tablet once daily', 'Oral', 'NRTI + NNRTI combination ART', 'First-line regimen; Efavirenz may cause neuropsychiatric side effects').
medication(hiv_aids, 'Tenofovir + Emtricitabine + Dolutegravir', '1 tablet once daily', 'Oral', 'NRTI + Integrase inhibitor combination ART', 'Preferred first-line; high barrier to resistance; well tolerated').
medication(hiv_aids, 'Bictegravir/Emtricitabine/Tenofovir', '1 tablet once daily', 'Oral', 'NRTI + Integrase inhibitor', 'Single tablet regimen; minimal drug interactions').
medication(hiv_aids, 'Cotrimoxazole', '960mg once daily', 'Oral', 'Antibiotic prophylaxis', 'PCP prophylaxis if CD4 <200; also active against Toxoplasma').
medication(hiv_aids, 'Fluconazole', '150-400mg daily', 'Oral', 'Azole antifungal', 'Oral candidiasis (150mg single dose) or cryptococcal meningitis (800mg induction)').

% --- Tuberculosis (Drug-Resistant) ---
medication(tuberculosis, 'Bedaquiline', '400mg daily for 2 weeks then 200mg three times weekly for 22 weeks', 'Oral', 'Diarylquinoline / ATP synthase inhibitor', 'Drug-resistant TB (MDR-TB); must use with combination regimen').
medication(tuberculosis, 'Linezolid', '600mg daily', 'Oral', 'Oxazolidinone antibiotic', 'MDR-TB component; bone marrow suppression and neuropathy risks').
medication(tuberculosis, 'Delamanid', '100mg twice daily for 24 weeks', 'Oral', 'Nitro-dihydro-imidazooxazole', 'MDR-TB; QTc prolongation — cardiac monitoring required').

% --- Malnutrition ---
medication(kwashiorkor, 'F-75 therapeutic milk', '75 kcal/100ml; small volumes hourly', 'Oral/NGT', 'Therapeutic food — stabilisation', 'Stabilisation phase; prevent refeeding syndrome').
medication(kwashiorkor, 'F-100 therapeutic milk', '100 kcal/100ml; gradually increasing volumes', 'Oral/NGT', 'Therapeutic food — rehabilitation', 'After stabilisation; catch-up growth').
medication(kwashiorkor, 'RUTF (Ready-to-use therapeutic food)', 'As per weight-based protocol', 'Oral', 'Community therapeutic food', 'SAM without complications; home-based treatment').

% --- Beriberi ---
medication(beriberi, 'Thiamine (Vitamin B1)', '100mg IV/IM three times daily for 3-5 days then oral', 'IV/IM/Oral', 'Vitamin B1 replacement', 'High-dose parenteral for Wernicke/wet beriberi; oral maintenance').

% --- Scurvy ---
medication(scurvy, 'Ascorbic acid (Vitamin C)', '250-500mg three times daily for 1 month', 'Oral', 'Vitamin C replacement', 'Symptomatic improvement within days; dietary counselling essential').

% --- Syphilis ---
medication(syphilis, 'Benzathine Benzylpenicillin', '2.4 MU IM single dose (Primary/Secondary); 3 weekly doses for Tertiary', 'IM', 'Penicillin G', 'First-line for all stages; IM only — not IV').
medication(syphilis, 'Doxycycline', '100mg twice daily for 14 days (early) or 28 days (late)', 'Oral', 'Tetracycline', 'Penicillin allergy — non-pregnant patients').
medication(syphilis, 'Ceftriaxone', '1-2g IV/IM daily for 10-14 days', 'IV/IM', 'Third-generation cephalosporin', 'Neurosyphilis; penicillin preferred if desensitisation possible').

% --- Gonorrhoea ---
medication(gonorrhea, 'Ceftriaxone', '500mg IM single dose', 'IM', 'Third-generation cephalosporin', 'First-line; 1g if pharyngeal infection; dual therapy not routinely required now').
medication(gonorrhea, 'Doxycycline', '100mg twice daily for 7 days', 'Oral', 'Tetracycline', 'Add if chlamydia co-infection not excluded').

% --- Chlamydia ---
medication(chlamydia, 'Doxycycline', '100mg twice daily for 7 days', 'Oral', 'Tetracycline antibiotic', 'First-line; superior efficacy to azithromycin for rectal chlamydia').
medication(chlamydia, 'Azithromycin', '1g oral single dose', 'Oral', 'Macrolide antibiotic', 'Alternative; preferred in pregnancy (with caution)').

% --- Chickenpox / Shingles ---
medication(chickenpox, 'Aciclovir', '800mg five times daily for 7 days', 'Oral', 'Antiviral', 'For adults with chickenpox within 24 hours of rash — reduces severity').
medication(shingles, 'Valaciclovir', '1000mg three times daily for 7 days', 'Oral', 'Antiviral prodrug', 'Preferred for shingles; within 72 hours; better bioavailability than aciclovir').
medication(shingles, 'Aciclovir', '800mg five times daily for 7 days', 'Oral', 'Antiviral', 'Within 72 hours of rash onset; reduces severity and post-herpetic neuralgia').
medication(shingles, 'Amitriptyline', '10-75mg at night', 'Oral', 'Tricyclic', 'Post-herpetic neuralgia; also pregabalin or gabapentin').

% --- Carbon Monoxide Poisoning ---
medication(carbon_monoxide_poisoning, 'Oxygen 100%', 'Via non-rebreather mask 15L/min until CoHb <5%', 'Inhaled', 'Oxygen therapy', 'First-line; reduces CO half-life from 5 hours to 90 min').
medication(carbon_monoxide_poisoning, 'Hyperbaric oxygen', 'At 2-3 ATA for 90 min', 'Hyperbaric chamber', 'Hyperbaric O2 therapy', 'If severe (unconscious, neurological signs, pregnancy, CoHb >25%)').

% --- Organophosphate Poisoning ---
medication(organophosphate_poisoning, 'Atropine', '2-4mg IV every 5-10 min until secretions dry', 'IV', 'Muscarinic antagonist', 'Titrate to dry secretions not tachycardia; high doses may be needed').
medication(organophosphate_poisoning, 'Pralidoxime', '1-2g IV over 30 min, then infusion', 'IV', 'Cholinesterase reactivator', 'Reactivates acetylcholinesterase before it "ages"; use within 24-48 hours').
medication(organophosphate_poisoning, 'Diazepam', '5-10mg IV for seizures', 'IV', 'Benzodiazepine', 'For seizures and agitation').

% --- Alcohol Withdrawal ---
medication(alcohol_withdrawal, 'Chlordiazepoxide', '20-30mg four times daily tapering over 5-7 days', 'Oral', 'Benzodiazepine', 'CIWA-guided; prevents and treats withdrawal seizures and delirium tremens').
medication(alcohol_withdrawal, 'Diazepam', '10mg IV for seizures; 10-20mg oral in withdrawal', 'IV/Oral', 'Benzodiazepine', 'Alternative to chlordiazepoxide; longer acting').
medication(alcohol_withdrawal, 'Thiamine (Pabrinex)', '2 pairs IV three times daily for 3-5 days then oral', 'IV', 'Vitamin B1 replacement', 'Prevent Wernicke encephalopathy; MUST give before glucose').
medication(alcohol_withdrawal, 'Lorazepam', '2-4mg IV for active seizures', 'IV', 'Benzodiazepine', 'For breakthrough seizures in delirium tremens').

% --- Opioid Overdose ---
medication(opioid_overdose, 'Naloxone', '400mcg IV/IM/SC; repeat every 2-3 min; max 10mg', 'IV/IM/SC', 'Opioid receptor antagonist', 'Short half-life — repeat dosing or infusion may be needed for long-acting opioids').
medication(opioid_overdose, 'Naloxone intranasal', '4mg per nostril (4mg/0.1ml)', 'Intranasal', 'Opioid receptor antagonist', 'Community first-responder use; take-home naloxone programmes').

% --- Cholera ---
medication(cholera, 'Oral Rehydration Salts', '600ml/hour while diarrhoea continues', 'Oral', 'ORS', 'Cornerstone of management; WHO ORS formula').
medication(cholera, 'IV Lactated Ringer', '100ml/kg over 3-6 hours for severe dehydration', 'IV', 'Crystalloid', 'Severe cholera with inability to drink; rapid rehydration').
medication(cholera, 'Doxycycline', '300mg single dose', 'Oral', 'Tetracycline antibiotic', 'Reduces stool output and duration; single dose for adults').
medication(cholera, 'Azithromycin', '1g single dose', 'Oral', 'Macrolide antibiotic', 'Preferred in children and pregnancy; and if doxycycline resistance').

% --- Heat Stroke ---
medication(heat_stroke, 'IV Normal Saline', '1L over 30-60 min, titrated', 'IV', 'Crystalloid', 'Fluid resuscitation; cooling is primary intervention').
medication(heat_stroke, 'Diazepam', '5-10mg IV if shivering during cooling', 'IV', 'Benzodiazepine', 'Prevent shivering which raises body temperature during cooling').

% --- Peritonitis ---
medication(peritonitis, 'Piperacillin-Tazobactam', '4.5g IV every 8 hours', 'IV', 'Broad-spectrum antibiotic', 'Empirical broad-spectrum cover; de-escalate per cultures').
medication(peritonitis, 'Metronidazole', '500mg IV every 8 hours', 'IV', 'Nitroimidazole', 'Anaerobic cover; add if not already in combination regimen').
medication(peritonitis, 'Meropenem', '1g IV every 8 hours', 'IV', 'Carbapenem', 'Severe peritonitis or community-acquired complicated intra-abdominal infection').
medication(peritonitis, 'Morphine', '2-5mg IV PRN', 'IV', 'Opioid', 'Adequate analgesia pre-operatively; does not mask signs once diagnosis made').

% --- Miscarriage ---
medication(miscarriage, 'Misoprostol', '800mcg vaginally or sublingually', 'Vaginal/SL', 'Prostaglandin E1 analogue', 'Medical management of incomplete or missed miscarriage').
medication(miscarriage, 'Mifepristone', '200mg oral 24-48 hours before misoprostol', 'Oral', 'Antiprogestin', 'Medical management prior to misoprostol; improves efficacy').
medication(miscarriage, 'Anti-D immunoglobulin', '250-500 units IM', 'IM', 'Immunoglobulin', 'Rh-negative women undergoing miscarriage management').

% --- Preeclampsia ---
medication(preeclampsia, 'Magnesium Sulphate', '4g IV loading over 15-20 min then 1g/hour infusion', 'IV', 'Anticonvulsant / Neuroprotective', 'Prevention and treatment of eclamptic seizures; monitor for toxicity').
medication(preeclampsia, 'Labetalol', '200mg oral or 50mg IV bolus titrated', 'Oral/IV', 'Alpha/Beta-blocker', 'Antihypertensive in preeclampsia; target SBP <150 mmHg').
medication(preeclampsia, 'Nifedipine MR', '10-20mg oral twice to three times daily', 'Oral', 'Calcium channel blocker', 'Alternative antihypertensive in pregnancy').
medication(preeclampsia, 'Hydralazine', '5mg IV every 20 min PRN', 'IV', 'Vasodilator', 'Hypertensive emergency in preeclampsia; if labetalol unavailable').

% === API STYLE QUERY ===
result_medication(Disease, Drug, Dose, Route, Class, Notes) :-
    medication(Disease, Drug, Dose, Route, Class, Notes).

% =========================================================
% EXTENDED MEDICATION RULES
% =========================================================

% --- Atrial Fibrillation ---
medication(atrial_fibrillation, 'Bisoprolol', '2.5-10mg once daily', 'Oral', 'Beta-blocker', 'Rate control first-line; titrate to resting HR <80 bpm').
medication(atrial_fibrillation, 'Digoxin', '125-250mcg once daily', 'Oral', 'Cardiac glycoside', 'Rate control; narrow therapeutic window; check levels and renal function').
medication(atrial_fibrillation, 'Diltiazem', '60-120mg three times daily', 'Oral', 'Non-dihydropyridine calcium channel blocker', 'Rate control alternative; avoid in HF with reduced EF').
medication(atrial_fibrillation, 'Apixaban', '5mg twice daily', 'Oral', 'Direct oral anticoagulant (DOAC)', 'Stroke prevention; reduce dose if 2 of: age >=80, weight <=60kg, creatinine >=133').
medication(atrial_fibrillation, 'Rivaroxaban', '20mg once daily with evening meal', 'Oral', 'Direct oral anticoagulant (DOAC)', 'Stroke prevention; 15mg dose if CrCl 15-49 mL/min').
medication(atrial_fibrillation, 'Warfarin', 'Dose adjusted to INR 2.0-3.0', 'Oral', 'Vitamin K antagonist', 'Stroke prevention; numerous interactions; regular INR monitoring required').
medication(atrial_fibrillation, 'Flecainide', '50-150mg twice daily', 'Oral', 'Class IC antiarrhythmic', 'Rhythm control; only in structurally normal heart; avoid in ischaemic heart disease').
medication(atrial_fibrillation, 'Amiodarone', '200mg three times daily for 1 week, then maintenance', 'Oral', 'Class III antiarrhythmic', 'Rhythm control; multiple organ toxicity; monitor TFTs, LFTs, CXR annually').

% --- Pulmonary Embolism ---
medication(pulmonary_embolism, 'Apixaban', '10mg twice daily for 7 days, then 5mg twice daily', 'Oral', 'Direct oral anticoagulant', 'First-line for non-massive PE; minimum 3 months').
medication(pulmonary_embolism, 'Rivaroxaban', '15mg twice daily for 21 days, then 20mg once daily', 'Oral', 'Direct oral anticoagulant', 'First-line alternative to apixaban').
medication(pulmonary_embolism, 'Low molecular weight heparin', '1.5mg/kg once daily (SC)', 'Subcutaneous', 'Anticoagulant', 'Bridge or alternative; dose adjust for renal impairment and obesity').
medication(pulmonary_embolism, 'Unfractionated heparin', '80 units/kg IV bolus then infusion', 'IV', 'Anticoagulant', 'Massive PE or haemodynamic instability; reversible; monitor APTT').
medication(pulmonary_embolism, 'Alteplase', '100mg IV over 2 hours', 'IV', 'Thrombolytic', 'Massive PE with haemodynamic compromise; significant bleeding risk; contraindicated in recent surgery').

% --- Deep Vein Thrombosis ---
medication(deep_vein_thrombosis, 'Apixaban', '10mg twice daily for 7 days then 5mg twice daily', 'Oral', 'Direct oral anticoagulant', 'First-line; minimum 3 months; longer for unprovoked DVT or malignancy').
medication(deep_vein_thrombosis, 'Rivaroxaban', '15mg twice daily for 21 days then 20mg daily', 'Oral', 'Direct oral anticoagulant', 'Alternative first-line DOAC').
medication(deep_vein_thrombosis, 'Dalteparin', 'Weight-based dosing OD', 'Subcutaneous', 'LMWH', 'Preferred in pregnancy and cancer-associated DVT').

% --- Hypothyroidism ---
medication(hypothyroidism, 'Levothyroxine', '50-100mcg once daily, titrated', 'Oral', 'Thyroid hormone replacement', 'Start low in elderly/cardiac disease; aim TSH within reference range; take on empty stomach').

% --- Hyperthyroidism ---
medication(hyperthyroidism, 'Carbimazole', '15-40mg daily in divided doses', 'Oral', 'Antithyroid drug', 'Warn about agranulocytosis; check FBC if sore throat').
medication(hyperthyroidism, 'Propylthiouracil', '100-150mg three times daily', 'Oral', 'Antithyroid drug', 'Preferred in pregnancy first trimester and thyroid storm').
medication(hyperthyroidism, 'Propranolol', '40-80mg three times daily', 'Oral', 'Non-selective beta-blocker', 'Symptomatic control of tremor and palpitations in hyperthyroidism').
medication(thyroid_storm, 'Propylthiouracil', '200-250mg every 4 hours via NG', 'Oral/NG', 'Antithyroid drug', 'Urgent thyroid storm management; inhibits new hormone synthesis and T4-T3 conversion').
medication(thyroid_storm, 'Lugols iodine', '5-10 drops every 8 hours', 'Oral', 'Iodine solution', 'Given 1 hour AFTER PTU; blocks hormone release; Wolff-Chaikoff effect').
medication(thyroid_storm, 'Hydrocortisone', '100mg IV every 8 hours', 'IV', 'Corticosteroid', 'Prevents adrenal crisis complication in thyroid storm').

% --- Diabetic Ketoacidosis ---
medication(diabetic_ketoacidosis, 'IV 0.9% Sodium Chloride', '1 litre over 1 hour initially', 'IV', 'IV fluid resuscitation', 'Fluid replacement per DKA protocol; switch to 0.45% NaCl + 5% dextrose once BG <14 mmol/L').
medication(diabetic_ketoacidosis, 'Insulin infusion', '0.1 units/kg/hour fixed rate', 'IV', 'Short-acting insulin', 'Fixed rate insulin infusion; do NOT stop background insulin; add 10% glucose when BG <14 mmol/L').
medication(diabetic_ketoacidosis, 'Potassium chloride', 'Per sliding scale in IV fluids', 'IV', 'Electrolyte replacement', 'Critical — DKA causes total body K depletion; withhold insulin until K >=3.5 mmol/L').

% --- Hypoglycaemia ---
medication(hypoglycaemia, 'Dextrose 10%', '200mL IV stat', 'IV', 'Glucose supplement', 'For unconscious patient; repeat BG after 15 minutes; recheck every 15 min').
medication(hypoglycaemia, 'Glucagon', '1mg IM/SC', 'IM/SC', 'Glucagon', 'Unconscious hypoglycaemia when IV access not available; less effective in alcohol-related hypoglycaemia').
medication(hypoglycaemia, 'Glucose 15g oral', '15g fast-acting carbohydrate (e.g. 3 glucose tablets)', 'Oral', 'Glucose supplement', 'Conscious patient; follow 15-15 rule; recheck BG in 15 minutes').

% --- Addisons Disease / Adrenal Crisis ---
medication(addisons_disease, 'Hydrocortisone', '20mg AM, 10mg noon, 5mg PM', 'Oral', 'Glucocorticoid replacement', 'Physiological replacement; sick day rules: double dose during illness').
medication(addisons_disease, 'Fludrocortisone', '50-200mcg once daily', 'Oral', 'Mineralocorticoid replacement', 'Essential for salt and water retention; monitor BP and electrolytes').
medication(adrenal_crisis, 'Hydrocortisone', '100mg IV stat, then 50-100mg every 6-8 hours', 'IV', 'Glucocorticoid', 'Life-saving emergency treatment; do not delay for investigations; give with IV saline').
medication(adrenal_crisis, 'IV 0.9% Sodium Chloride', '1 litre stat', 'IV', 'IV fluid', 'Concurrent fluid resuscitation for volume depletion').

% --- Gout ---
medication(gout, 'Indomethacin', '50mg three times daily for 5-7 days', 'Oral', 'NSAID', 'Acute gout first-line; avoid in renal impairment and peptic ulcer disease').
medication(gout, 'Naproxen', '750mg stat then 250mg every 8 hours for 5-7 days', 'Oral', 'NSAID', 'Alternative NSAID for acute gout').
medication(gout, 'Colchicine', '500mcg twice to three times daily', 'Oral', 'Anti-inflammatory / Microtubule inhibitor', 'When NSAIDs contraindicated; GI side effects common; avoid in severe renal/hepatic impairment').
medication(gout, 'Prednisolone', '30-35mg daily for 5 days', 'Oral', 'Corticosteroid', 'When NSAIDs and colchicine contraindicated').
medication(gout, 'Allopurinol', '100mg daily, titrated up to 300mg', 'Oral', 'Xanthine oxidase inhibitor', 'Long-term urate-lowering; do NOT start during acute attack; check HLAB*5801 in some populations').
medication(gout, 'Febuxostat', '80-120mg once daily', 'Oral', 'Xanthine oxidase inhibitor', 'Alternative to allopurinol; avoid in cardiovascular disease; caution in renal impairment').

% --- Rheumatoid Arthritis ---
medication(rheumatoid_arthritis, 'Methotrexate', '7.5-25mg once weekly', 'Oral', 'DMARD', 'First-line DMARD; monitor FBC and LFTs; folic acid 5mg once weekly to reduce side effects; contraindicated in pregnancy').
medication(rheumatoid_arthritis, 'Hydroxychloroquine', '200-400mg daily', 'Oral', 'DMARD', 'Annual ophthalmology review for retinopathy; used in combination therapy').
medication(rheumatoid_arthritis, 'Sulfasalazine', '500mg daily, increasing to 2-3g daily', 'Oral', 'DMARD', 'Combination DMARD therapy; monitor FBC; avoid in sulphonamide allergy').
medication(rheumatoid_arthritis, 'Adalimumab', '40mg every 2 weeks', 'SC', 'Anti-TNF biologic', 'Second-line after DMARD failure; screen for TB and hepatitis B before starting').
medication(rheumatoid_arthritis, 'Etanercept', '50mg once weekly', 'SC', 'Anti-TNF biologic', 'Alternative anti-TNF; lower risk of injection site reactions than adalimumab').
medication(rheumatoid_arthritis, 'Prednisolone', '5-7.5mg daily', 'Oral', 'Corticosteroid', 'Bridge therapy while awaiting DMARD effect; long-term use causes osteoporosis').

% --- Systemic Lupus Erythematosus ---
medication(systemic_lupus_erythematosus, 'Hydroxychloroquine', '200-400mg daily', 'Oral', 'Antimalarial / Immunomodulator', 'Foundation therapy for all SLE patients; reduces flares and mortality; retinal monitoring yearly').
medication(systemic_lupus_erythematosus, 'Prednisolone', 'Dose according to severity (5-60mg daily)', 'Oral', 'Corticosteroid', 'Flare management; minimise dose to prevent long-term complications').
medication(systemic_lupus_erythematosus, 'Mycophenolate mofetil', '1-3g daily in divided doses', 'Oral', 'Immunosuppressant', 'Lupus nephritis first-line; contraindicated in pregnancy — use contraception').
medication(systemic_lupus_erythematosus, 'Azathioprine', '1-3mg/kg daily', 'Oral', 'Immunosuppressant', 'Maintenance therapy; check TPMT enzyme activity before starting').
medication(systemic_lupus_erythematosus, 'Belimumab', '10mg/kg IV every 4 weeks', 'IV', 'Anti-BLyS biologic', 'Active seropositive SLE inadequately controlled on standard therapy').

% --- Malaria ---
medication(malaria, 'Artemether-lumefantrine (Coartem)', '4 tablets at 0, 8, 24, 36, 48, 60 hours', 'Oral', 'Artemisinin combination therapy', 'First-line for uncomplicated falciparum malaria; take with food/fat for absorption').
medication(malaria, 'Quinine + Doxycycline', 'Quinine 600mg every 8h for 7 days + Doxycycline 100mg daily for 7 days', 'Oral', 'Antimalarial', 'Alternative for falciparum malaria; quinine causes cinchonism').
medication(malaria, 'IV Artesunate', '2.4mg/kg at 0, 12, 24 hours then daily', 'IV', 'Artemisinin derivative', 'First-line for severe/complicated malaria; preferred over IV quinine').
medication(malaria, 'Chloroquine', '600mg base, then 300mg at 6, 24, 48 hours', 'Oral', 'Aminoquinoline antimalarial', 'Vivax, ovale, malariae malaria; widespread P. falciparum resistance — do NOT use for falciparum').
medication(malaria, 'Primaquine', '15mg daily for 14 days', 'Oral', 'Hypnozoitocidal antimalarial', 'Radical cure of P. vivax and P. ovale to prevent relapse; check G6PD before prescribing').

% --- Iron Deficiency Anaemia ---
medication(iron_deficiency_anaemia, 'Ferrous sulphate', '200mg (65mg elemental iron) twice to three times daily', 'Oral', 'Iron supplement', 'First-line; take with vitamin C to enhance absorption; separate from antacids, tea, coffee; black stools expected').
medication(iron_deficiency_anaemia, 'Ferrous gluconate', '300mg twice to three times daily', 'Oral', 'Iron supplement', 'Better tolerated GI profile than ferrous sulphate').
medication(iron_deficiency_anaemia, 'IV ferric carboxymaltose', '1000mg IV over 15 minutes', 'IV', 'Parenteral iron', 'When oral iron failed, not tolerated, or rapid repletion needed (e.g. pre-op, IBD)').

% --- Deep Infection / Sepsis ---
medication(septic_arthritis, 'Flucloxacillin', '2g IV every 6 hours', 'IV', 'Penicillinase-resistant penicillin', 'First-line for staphylococcal septic arthritis; duration guided by culture').
medication(septic_arthritis, 'Cefuroxime', '1.5g IV every 8 hours', 'IV', 'Second-generation cephalosporin', 'Alternative for penicillin allergy or suspected gram-negative organism').
medication(osteomyelitis, 'Flucloxacillin', '2g IV every 6 hours for 4-6 weeks', 'IV', 'Penicillinase-resistant penicillin', 'Long course required; switch to oral when improving; guided by bone biopsy culture').
medication(osteomyelitis, 'Rifampicin', 'Adjunct as per microbiology guidance', 'Oral', 'Rifamycin antibiotic', 'Added for biofilm-forming organisms (e.g. Staphylococcus aureus on hardware)').

% --- Hypertensive Crisis ---
medication(hypertensive_crisis, 'Labetalol', '20mg IV over 2 minutes, repeat up to 80mg', 'IV', 'Alpha and beta-blocker', 'Hypertensive emergency with aortic dissection or stroke; rapid onset').
medication(hypertensive_crisis, 'Glyceryl trinitrate', '5-200 mcg/min IV infusion', 'IV', 'Nitrate vasodilator', 'Hypertensive emergency with acute coronary syndrome or pulmonary oedema').
medication(hypertensive_crisis, 'Sodium nitroprusside', '0.25-10 mcg/kg/min IV', 'IV', 'Vasodilator', 'Hypertensive emergency; use only with continuous arterial line monitoring; cyanide toxicity risk in prolonged use').
medication(hypertensive_crisis, 'Nifedipine modified-release', '10-20mg orally', 'Oral', 'Dihydropyridine calcium channel blocker', 'Hypertensive urgency (no end-organ damage); AVOID sublingual nifedipine — unpredictable BP drop').

% --- Multiple Sclerosis ---
medication(multiple_sclerosis, 'Methylprednisolone', '500-1000mg IV daily for 3-5 days', 'IV', 'Corticosteroid', 'Acute relapse; shortens duration but does not alter long-term prognosis').
medication(multiple_sclerosis, 'Interferon beta-1a', '30mcg IM weekly', 'IM', 'Immunomodulator', 'Disease-modifying therapy; reduces relapse rate; injection site reactions common').
medication(multiple_sclerosis, 'Natalizumab', '300mg IV every 4 weeks', 'IV', 'Anti-integrin monoclonal antibody', 'Highly active RRMS; risk of PML (progressive multifocal leukoencephalopathy) — monitor JC virus antibodies').
medication(multiple_sclerosis, 'Ocrelizumab', '300mg IV x2 (2 weeks apart), then 600mg every 6 months', 'IV', 'Anti-CD20 monoclonal antibody', 'Highly effective for RRMS and primary progressive MS; hepatitis B screening before use').
medication(multiple_sclerosis, 'Baclofen', '5mg three times daily, titrated to 60mg daily', 'Oral', 'GABA-B agonist / Antispastic', 'Spasticity management; do not withdraw abruptly').
medication(multiple_sclerosis, 'Amantadine', '100mg twice daily', 'Oral', 'Antiviral / Dopaminergic', 'Fatigue in multiple sclerosis').

% --- Parkinsons Disease ---
medication(parkinsons_disease, 'Co-careldopa (Levodopa + Carbidopa)', '25/100mg three times daily, titrated', 'Oral', 'Dopamine precursor', 'Most effective symptomatic treatment; motor fluctuations and dyskinesia with long-term use').
medication(parkinsons_disease, 'Pramipexole', '0.088mg three times daily, titrated', 'Oral', 'Dopamine agonist', 'Useful in younger patients to delay levodopa; impulse control disorders are significant risk').
medication(parkinsons_disease, 'Ropinirole', '0.25mg three times daily, titrated', 'Oral', 'Dopamine agonist', 'Alternative dopamine agonist; similar impulse control risk to pramipexole').
medication(parkinsons_disease, 'Selegiline', '5mg twice daily', 'Oral', 'MAO-B inhibitor', 'Adjunct or early monotherapy; mild neuroprotective properties uncertain').
medication(parkinsons_disease, 'Entacapone', '200mg with each levodopa dose', 'Oral', 'COMT inhibitor', 'Adjunct to levodopa for end-of-dose wearing off; orange discolouration of urine').

% --- Kawasaki Disease ---
medication(kawasaki_disease, 'IV Immunoglobulin', '2g/kg as single dose IV over 10-12 hours', 'IV', 'Immunoglobulin', 'IVIG given within 10 days of fever onset significantly reduces coronary artery aneurysm risk').
medication(kawasaki_disease, 'Aspirin', '30-50mg/kg/day in 4 doses (acute phase), then 3-5mg/kg/day', 'Oral', 'NSAID / Antiplatelet', 'Acute anti-inflammatory then antiplatelet; rare indication for aspirin in children').

% --- Epilepsy ---
medication(epilepsy_tonic_clonic, 'Sodium valproate', '600mg-2.5g daily in divided doses', 'Oral', 'Antiepileptic', 'Broad spectrum; very effective for generalised seizures; CONTRAINDICATED in females of childbearing potential due to teratogenicity').
medication(epilepsy_tonic_clonic, 'Lamotrigine', '25-400mg daily in two divided doses', 'Oral', 'Antiepileptic', 'Safer in pregnancy; increase slowly to avoid Stevens-Johnson syndrome').
medication(epilepsy_tonic_clonic, 'Levetiracetam', '500mg-3g daily in two doses', 'Oral', 'Antiepileptic', 'Well tolerated; irritability and mood change noted; safe in renal impairment if dose adjusted').
medication(epilepsy_tonic_clonic, 'Carbamazepine', '200-1600mg daily in divided doses', 'Oral', 'Antiepileptic', 'Focal epilepsy first-line; multiple drug interactions; check sodium levels').
medication(status_epilepticus, 'Lorazepam', '4mg IV over 2 minutes, repeat once', 'IV', 'Benzodiazepine', 'First-line for status epilepticus; if no IV access use buccal midazolam 10mg or rectal diazepam 10-20mg').
medication(status_epilepticus, 'Levetiracetam', '60mg/kg IV over 10 minutes (max 4.5g)', 'IV', 'Antiepileptic', 'Second-line if benzodiazepines fail; preferred over phenytoin in many guidelines').
medication(status_epilepticus, 'Phenytoin', '20mg/kg IV at max 50mg/min', 'IV', 'Antiepileptic', 'Second-line; monitor ECG during infusion; many drug interactions; fosphenytoin has fewer infusion reactions').

% --- Psychiatric Conditions (Extended) ---
medication(depression, 'Sertraline', '50-200mg once daily', 'Oral', 'SSRI', 'First-line antidepressant; 50mg starting dose; reassess at 4-6 weeks').
medication(depression, 'Fluoxetine', '20-60mg once daily (morning)', 'Oral', 'SSRI', 'Long half-life; fewer discontinuation symptoms; caution with drug interactions via CYP2D6').
medication(depression, 'Citalopram', '10-40mg once daily', 'Oral', 'SSRI', 'QTc prolongation at higher doses; max 20mg in elderly and hepatic impairment').
medication(depression, 'Mirtazapine', '15-45mg at night', 'Oral', 'NaSSA', 'Promotes sleep and appetite; useful in elderly with insomnia and weight loss; sedating at lower doses').
medication(depression, 'Venlafaxine', '37.5-225mg daily', 'Oral', 'SNRI', 'For depression non-responsive to SSRIs; monitor BP; discontinuation syndrome — taper slowly').
medication(depression, 'Amitriptyline', '25-150mg at night', 'Oral', 'Tricyclic antidepressant', 'Mainly used for neuropathic pain, migraine prophylaxis, IBS; avoid in cardiac disease; dangerous in overdose').

medication(schizophrenia, 'Risperidone', '2-8mg daily in one or two doses', 'Oral', 'Atypical antipsychotic', 'First-line; monitor prolactin; EPSE at higher doses').
medication(schizophrenia, 'Olanzapine', '5-20mg at night', 'Oral', 'Atypical antipsychotic', 'Effective; significant weight gain and metabolic syndrome risk; monitor glucose and lipids').
medication(schizophrenia, 'Quetiapine', '150-750mg daily in divided doses', 'Oral', 'Atypical antipsychotic', 'Also used for bipolar disorder and insomnia; metabolic monitoring required').
medication(schizophrenia, 'Clozapine', '12.5mg daily, titrated to 300-450mg', 'Oral', 'Atypical antipsychotic', 'Treatment-resistant schizophrenia only; mandatory FBC monitoring — risk of fatal agranulocytosis').
medication(schizophrenia, 'Aripiprazole', '10-30mg once daily', 'Oral', 'Partial dopamine agonist', 'Weight-neutral; less metabolic side effects; can cause akathisia').

medication(bipolar_disorder, 'Lithium', '400-2400mg daily, dose adjusted to serum level 0.6-1.0 mmol/L', 'Oral', 'Mood stabiliser', 'Gold standard; narrow therapeutic index; monitor levels, TFT, renal function; teratogenic (Ebstein anomaly)').
medication(bipolar_disorder, 'Sodium valproate', '500mg-2g daily', 'Oral', 'Mood stabiliser / Antiepileptic', 'Effective for mania; CONTRAINDICATED in women of childbearing potential (teratogen, Pregnancy Prevention Programme)').
medication(bipolar_disorder, 'Lamotrigine', '25-200mg daily', 'Oral', 'Mood stabiliser / Antiepileptic', 'Better for bipolar depression than mania; titrate slowly to avoid SJS; safe in pregnancy relative to other mood stabilisers').

% --- Sickle Cell ---
medication(sickle_cell_crisis, 'Morphine', '0.1mg/kg IV/SC every 4 hours', 'IV/SC', 'Opioid analgesic', 'Severe vaso-occlusive crisis; titrate with PCA; do not under-treat pain').
medication(sickle_cell_crisis, 'Paracetamol', '1g every 6 hours', 'Oral/IV', 'Analgesic/Antipyretic', 'Background analgesia alongside opioid; part of WHO pain ladder').
medication(sickle_cell_crisis, 'Ibuprofen', '400mg every 8 hours', 'Oral', 'NSAID', 'If renal function normal and no other contraindications').
medication(sickle_cell_crisis, 'IV fluids', '3-4 litres per day', 'IV', 'IV fluid', 'Hydration reduces sickling and supports renal function; monitor urine output').
medication(sickle_cell_crisis, 'Oxygen', 'Target SpO2 >95%', 'Inhalation', 'Oxygen therapy', 'Only if hypoxic; routine oxygen not indicated for non-hypoxic vaso-occlusive crisis').
medication(sickle_cell_crisis, 'Hydroxycarbamide', '15-35mg/kg daily long term', 'Oral', 'Cytoreductive agent / HbF inducer', 'Disease-modifying; reduces crises frequency; teratogenic — contraception required').

% --- Dengue Fever ---
medication(dengue_fever, 'Oral rehydration solution', 'Ad libitum', 'Oral', 'Fluid replacement', 'Cornerstone of management; monitor platelets and haematocrit closely').
medication(dengue_fever, 'Paracetamol', '500-1000mg every 4-6 hours PRN', 'Oral', 'Analgesic/Antipyretic', 'Only analgesic/antipyretic to use — AVOID aspirin and NSAIDs due to bleeding risk').
medication(dengue_fever, 'IV crystalloid', 'Titrated to clinical response', 'IV', 'IV fluid', 'For dengue with warning signs or severe dengue; careful fluid balance — risk of pulmonary oedema').

% --- Hepatitis ---
medication(hepatitis, 'Tenofovir disoproxil', '245mg once daily', 'Oral', 'Nucleotide reverse transcriptase inhibitor', 'Chronic hepatitis B; monitor renal function and bone density; high barrier to resistance').
medication(hepatitis, 'Entecavir', '0.5mg once daily (1mg if lamivudine-resistant)', 'Oral', 'Nucleoside analogue', 'Chronic hepatitis B; excellent potency and resistance barrier').
medication(hepatitis, 'Sofosbuvir/velpatasvir', '400mg/100mg once daily for 12 weeks', 'Oral', 'Pan-genotypic DAA combination', 'Hepatitis C; >95% cure rates across genotypes; check drug interactions').
medication(hepatitis, 'Glecaprevir/pibrentasvir', '300mg/120mg once daily for 8 weeks', 'Oral', 'Pan-genotypic DAA combination', 'Hepatitis C; 8 weeks for treatment-naive non-cirrhotic; avoid in decompensated cirrhosis').

% --- HIV ---
medication(hiv_aids, 'Bictegravir/emtricitabine/tenofovir alafenamide (Biktarvy)', '1 tablet once daily', 'Oral', 'Integrase inhibitor + NRTI backbone', 'First-line single tablet regimen; high barrier to resistance; minimal drug interactions; monitor renal function').
medication(hiv_aids, 'Dolutegravir + Tenofovir/emtricitabine', '50mg + 245mg/200mg once daily', 'Oral', 'Integrase inhibitor + NRTI backbone', 'Alternative first-line; dolutegravir has very high barrier to resistance; avoid with metformin without monitoring').
medication(pneumocystis_pneumonia, 'Co-trimoxazole', '120mg/kg/day IV in 3-4 divided doses for 21 days', 'IV', 'Antibiotic (SMX/TMP)', 'First-line for PCP; add prednisolone 40mg BD for 5 days if PaO2 <9.3kPa to reduce mortality').
medication(cryptococcal_meningitis, 'Amphotericin B deoxycholate', '0.7-1mg/kg IV once daily for 2 weeks', 'IV', 'Antifungal', 'Induction phase; nephrotoxic — monitor electrolytes and renal function daily; pre-medicate to reduce infusion reactions').
medication(cryptococcal_meningitis, 'Fluconazole', '800mg day 1 then 400mg daily for 8 weeks', 'Oral', 'Azole antifungal', 'Consolidation therapy after amphotericin induction; then maintenance 200mg daily indefinitely until immune reconstitution').

% --- Preeclampsia ---
medication(preeclampsia, 'Labetalol', '200mg twice daily, titrated to 800mg daily', 'Oral', 'Alpha and beta-blocker', 'First-line antihypertensive in preeclampsia; avoid in asthma').
medication(preeclampsia, 'Nifedipine modified-release', '10-20mg twice daily', 'Oral', 'Dihydropyridine calcium channel blocker', 'Alternative to labetalol; headache side effect may mimic preeclampsia symptoms').
medication(preeclampsia, 'Magnesium sulphate', '4g IV loading dose over 5-15 min, then 1g/hour infusion', 'IV', 'Anticonvulsant / Neuroprotective', 'Prevents eclamptic seizures; monitor respiratory rate, reflexes and urine output; antidote is calcium gluconate').
medication(eclampsia, 'Magnesium sulphate', '4g IV loading over 5 minutes, then 1g/hour', 'IV', 'Anticonvulsant', 'First-line for eclamptic seizure; if seizure recurs give further 2-4g IV bolus').

% --- Paediatric Kawasaki / Neonatal ---
medication(neonatal_sepsis, 'Benzylpenicillin', '50mg/kg IV every 12h (under 7 days old)', 'IV', 'Penicillin antibiotic', 'Coverage for Group B Streptococcus and Listeria; combine with gentamicin').
medication(neonatal_sepsis, 'Gentamicin', '4-5mg/kg IV every 36h in term neonates', 'IV', 'Aminoglycoside antibiotic', 'Combined with benzylpenicillin for broad neonatal sepsis coverage; drug level monitoring essential').
medication(bronchiolitis, 'High flow nasal oxygen', 'Titrated to SpO2 >92%', 'Inhalation', 'Respiratory support', 'Main therapy in moderate-severe bronchiolitis; evidence base growing for heated humidified HFNO').

% --- Anticoagulation reversal ---
medication(warfarin_reversal, 'Vitamin K', '5-10mg IV/oral', 'IV/Oral', 'Vitamin K replacement', 'Reversal of warfarin; IV faster onset but anaphylaxis risk; oral for non-urgent reversal').
medication(warfarin_reversal, 'Prothrombin complex concentrate', '25-50 units/kg IV', 'IV', 'Clotting factor concentrate', 'Urgent warfarin reversal e.g. major bleed or emergency surgery; faster than FFP; check INR pre and post').
medication(dabigatran_reversal, 'Idarucizumab (Praxbind)', '5g IV (two 2.5g doses)', 'IV', 'Monoclonal antibody reversal agent', 'Specific reversal for dabigatran; life-threatening bleeding or urgent surgery').
medication(factor_xa_inhibitor_reversal, 'Andexanet alfa', 'Weight and dose based', 'IV', 'Modified factor Xa reversal agent', 'Reverses apixaban and rivaroxaban; approved for life-threatening bleeding').
