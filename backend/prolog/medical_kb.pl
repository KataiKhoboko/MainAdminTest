% =========================================================
% medical_kb.pl
% Shared Medical Knowledge Base
% Symptom definitions, risk factors, vital sign normals,
% drug interactions, body systems, ICD codes, and
% cross-cutting clinical knowledge used by all modules.
% =========================================================

:- dynamic has_symptom/1.
:- dynamic vital/2.
:- dynamic risk_factor/1.
:- dynamic demographic/2.

% =========================================================
% VITAL SIGN NORMAL RANGES
% =========================================================

% vital_normal_range(Parameter, Min, Max, Unit)
vital_normal_range(spo2,            95.0, 100.0, 'percent').
vital_normal_range(temperature_c,   36.1,  37.2, 'degrees_celsius').
vital_normal_range(heart_rate,       60.0,  100.0, 'bpm').
vital_normal_range(sbp,             90.0, 139.0, 'mmHg').
vital_normal_range(dbp,             60.0,  89.0, 'mmHg').
vital_normal_range(map,             70.0, 105.0, 'mmHg').
vital_normal_range(respiratory_rate, 12.0,  20.0, 'breaths_per_min').
vital_normal_range(glucose_mmol,     4.0,  7.8,  'mmol_per_L').
vital_normal_range(potassium_mmol,   3.5,  5.0,  'mmol_per_L').
vital_normal_range(sodium_mmol,    135.0, 145.0, 'mmol_per_L').
vital_normal_range(calcium_mmol,    2.15,  2.55, 'mmol_per_L').
vital_normal_range(urea_mmol,        2.5,  7.5,  'mmol_per_L').
vital_normal_range(creatinine_umol, 60.0, 120.0, 'micromol_per_L').
vital_normal_range(haemoglobin_g,   12.0,  17.5, 'g_per_dL').
vital_normal_range(wcc_x9,           4.0,  11.0, 'x10^9_per_L').
vital_normal_range(platelets_x9,   150.0, 400.0, 'x10^9_per_L').
vital_normal_range(inr,              0.8,   1.2, 'ratio').
vital_normal_range(ph,               7.35,  7.45, 'units').
vital_normal_range(pco2_kpa,         4.7,   6.0, 'kPa').
vital_normal_range(po2_kpa,         11.0,  14.0, 'kPa').
vital_normal_range(bicarbonate,     22.0,  29.0, 'mmol_per_L').

% =========================================================
% CRITICAL VITAL SIGN THRESHOLDS
% =========================================================

% critical_low(Parameter, Value) - values below this are critical
critical_low(spo2,           90.0).
critical_low(sbp,            90.0).
critical_low(heart_rate,     40.0).
critical_low(temperature_c,  35.0).
critical_low(glucose_mmol,    2.5).
critical_low(ph,              7.2).
critical_low(potassium_mmol,  2.5).
critical_low(sodium_mmol,    125.0).
critical_low(haemoglobin_g,   7.0).
critical_low(platelets_x9,   50.0).

% critical_high(Parameter, Value) - values above this are critical
critical_high(spo2,          101.0). % non-applicable sentinel
critical_high(temperature_c,  40.0).
critical_high(heart_rate,    150.0).
critical_high(sbp,           200.0).
critical_high(glucose_mmol,   25.0).
critical_high(potassium_mmol,  6.5).
critical_high(sodium_mmol,   160.0).
critical_high(calcium_mmol,    3.5).
critical_high(ph,              7.55).
critical_high(wcc_x9,         30.0).
critical_high(inr,             4.0).

% =========================================================
% BODY SYSTEMS
% =========================================================

body_system(respiratory).
body_system(cardiovascular).
body_system(neurological).
body_system(gastrointestinal).
body_system(hepatobiliary).
body_system(renal_urological).
body_system(gynaecological_obstetric).
body_system(musculoskeletal).
body_system(dermatological).
body_system(haematological).
body_system(endocrine_metabolic).
body_system(infectious_tropical).
body_system(immunological_autoimmune).
body_system(psychiatric).
body_system(oncological).
body_system(ent_ophthalmology).
body_system(environmental_toxicological).
body_system(nutritional).
body_system(sexual_health).

% =========================================================
% DISEASE TO BODY SYSTEM MAPPING
% =========================================================

disease_system(common_cold, respiratory).
disease_system(influenza, respiratory).
disease_system(covid19, respiratory).
disease_system(allergic_rhinitis, ent_ophthalmology).
disease_system(sinusitis, ent_ophthalmology).
disease_system(pharyngitis, ent_ophthalmology).
disease_system(tonsillitis, ent_ophthalmology).
disease_system(otitis_media, ent_ophthalmology).
disease_system(pneumonia, respiratory).
disease_system(bronchitis, respiratory).
disease_system(asthma_exacerbation, respiratory).
disease_system(tuberculosis, respiratory).
disease_system(whooping_cough, respiratory).
disease_system(diphtheria, respiratory).
disease_system(croup, respiratory).
disease_system(epiglottitis, respiratory).
disease_system(copd_exacerbation, respiratory).
disease_system(pneumothorax, respiratory).
disease_system(pleural_effusion, respiratory).
disease_system(sarcoidosis, respiratory).
disease_system(interstitial_lung_disease, respiratory).
disease_system(sleep_apnea, respiratory).
disease_system(lung_cancer_suspect, oncological).
disease_system(conjunctivitis, ent_ophthalmology).
disease_system(retinal_detachment, ent_ophthalmology).
disease_system(acute_angle_closure_glaucoma, ent_ophthalmology).
disease_system(uveitis, ent_ophthalmology).
disease_system(orbital_cellulitis, ent_ophthalmology).
disease_system(gastroenteritis, gastrointestinal).
disease_system(food_poisoning, gastrointestinal).
disease_system(gastritis, gastrointestinal).
disease_system(gerd, gastrointestinal).
disease_system(appendicitis, gastrointestinal).
disease_system(hepatitis, hepatobiliary).
disease_system(peptic_ulcer, gastrointestinal).
disease_system(ibs, gastrointestinal).
disease_system(crohns_disease, gastrointestinal).
disease_system(ulcerative_colitis, gastrointestinal).
disease_system(bowel_obstruction, gastrointestinal).
disease_system(pancreatitis, hepatobiliary).
disease_system(cholecystitis, hepatobiliary).
disease_system(liver_cirrhosis, hepatobiliary).
disease_system(peritonitis, gastrointestinal).
disease_system(colorectal_cancer_suspect, oncological).
disease_system(uti, renal_urological).
disease_system(pyelonephritis, renal_urological).
disease_system(renal_stone, renal_urological).
disease_system(renal_failure_acute, renal_urological).
disease_system(renal_failure_chronic, renal_urological).
disease_system(nephrotic_syndrome, renal_urological).
disease_system(nephritic_syndrome, renal_urological).
disease_system(testicular_torsion, renal_urological).
disease_system(migraine, neurological).
disease_system(tension_headache, neurological).
disease_system(meningitis, neurological).
disease_system(stroke, neurological).
disease_system(tia, neurological).
disease_system(subarachnoid_hemorrhage, neurological).
disease_system(epilepsy_seizure, neurological).
disease_system(bells_palsy, neurological).
disease_system(guillain_barre, neurological).
disease_system(multiple_sclerosis, neurological).
disease_system(parkinsons, neurological).
disease_system(alzheimers, neurological).
disease_system(vertigo, neurological).
disease_system(peripheral_neuropathy, neurological).
disease_system(sciatica, musculoskeletal).
disease_system(osteoarthritis, musculoskeletal).
disease_system(rheumatoid_arthritis, immunological_autoimmune).
disease_system(gout, musculoskeletal).
disease_system(septic_arthritis, musculoskeletal).
disease_system(osteomyelitis, musculoskeletal).
disease_system(fibromyalgia, musculoskeletal).
disease_system(systemic_lupus, immunological_autoimmune).
disease_system(ankylosing_spondylitis, immunological_autoimmune).
disease_system(vasculitis, immunological_autoimmune).
disease_system(kawasaki_disease, immunological_autoimmune).
disease_system(diabetes_hyperglycemia, endocrine_metabolic).
disease_system(hypoglycemia, endocrine_metabolic).
disease_system(hyperthyroidism, endocrine_metabolic).
disease_system(hypothyroidism, endocrine_metabolic).
disease_system(addisons_disease, endocrine_metabolic).
disease_system(cushings_syndrome, endocrine_metabolic).
disease_system(hyperkalemia, endocrine_metabolic).
disease_system(hyponatremia, endocrine_metabolic).
disease_system(hypocalcemia, endocrine_metabolic).
disease_system(hypercalcemia, endocrine_metabolic).
disease_system(metabolic_acidosis, endocrine_metabolic).
disease_system(anemia, haematological).
disease_system(iron_deficiency_anemia, haematological).
disease_system(vitamin_b12_deficiency, haematological).
disease_system(leukemia_suspect, oncological).
disease_system(lymphoma_suspect, oncological).
disease_system(malaria, infectious_tropical).
disease_system(dengue_fever, infectious_tropical).
disease_system(typhoid_fever, infectious_tropical).
disease_system(cholera, infectious_tropical).
disease_system(measles, infectious_tropical).
disease_system(chickenpox, infectious_tropical).
disease_system(shingles, infectious_tropical).
disease_system(tetanus, infectious_tropical).
disease_system(leptospirosis, infectious_tropical).
disease_system(ebola_suspect, infectious_tropical).
disease_system(cellulitis, dermatological).
disease_system(allergic_reaction, immunological_autoimmune).
disease_system(anaphylaxis, immunological_autoimmune).
disease_system(eczema, dermatological).
disease_system(psoriasis, dermatological).
disease_system(skin_cancer_suspect, oncological).
disease_system(syphilis, sexual_health).
disease_system(gonorrhea, sexual_health).
disease_system(chlamydia, sexual_health).
disease_system(hiv_aids, sexual_health).
disease_system(dehydration, environmental_toxicological).
disease_system(heat_stroke, environmental_toxicological).
disease_system(carbon_monoxide_poisoning, environmental_toxicological).
disease_system(opioid_overdose, environmental_toxicological).
disease_system(serotonin_syndrome, environmental_toxicological).
disease_system(alcohol_withdrawal, environmental_toxicological).
disease_system(kwashiorkor, nutritional).
disease_system(marasmus, nutritional).
disease_system(scurvy, nutritional).
disease_system(beriberi, nutritional).
disease_system(pellagra, nutritional).
disease_system(panic_attack, psychiatric).
disease_system(depression, psychiatric).
disease_system(anxiety_disorder, psychiatric).
disease_system(bipolar_disorder, psychiatric).
disease_system(schizophrenia, psychiatric).
disease_system(ptsd, psychiatric).
disease_system(delirium, neurological).
disease_system(dementia, neurological).
disease_system(acute_psychosis, psychiatric).
disease_system(myocardial_infarction, cardiovascular).
disease_system(heart_failure_exacerbation, cardiovascular).
disease_system(pulmonary_embolism, cardiovascular).
disease_system(dvt, cardiovascular).
disease_system(aortic_dissection, cardiovascular).
disease_system(atrial_fibrillation, cardiovascular).
disease_system(ventricular_tachycardia, cardiovascular).
disease_system(endocarditis, cardiovascular).
disease_system(pericarditis, cardiovascular).
disease_system(hypertensive_urgency, cardiovascular).
disease_system(ectopic_pregnancy, gynaecological_obstetric).
disease_system(preeclampsia, gynaecological_obstetric).
disease_system(miscarriage, gynaecological_obstetric).
disease_system(pelvic_inflammatory_disease, gynaecological_obstetric).
disease_system(endometriosis, gynaecological_obstetric).
disease_system(cervical_cancer_suspect, oncological).
disease_system(breast_cancer_suspect, oncological).

% =========================================================
% SYMPTOM DEFINITIONS
% =========================================================

% symptom_definition(SymptomAtom, 'Plain English Definition')
symptom_definition(fever, 'Body temperature above 37.5°C (99.5°F) indicating immune response to infection or inflammation.').
symptom_definition(cough, 'Forceful expulsion of air from the lungs, which may be dry, productive, or paroxysmal.').
symptom_definition(shortness_of_breath, 'Subjective sensation of difficulty breathing or breathlessness; also called dyspnoea.').
symptom_definition(chest_pain, 'Discomfort in the anterior thorax; may be pleuritic, crushing, burning, or pressure-like.').
symptom_definition(headache, 'Pain or discomfort in the head, scalp, or neck; may be unilateral, bilateral, throbbing or pressure-like.').
symptom_definition(nausea, 'Unpleasant sensation in the upper abdomen with an urge to vomit.').
symptom_definition(vomiting, 'Forceful expulsion of gastric contents through the mouth.').
symptom_definition(diarrhea, 'Passage of loose or watery stools three or more times per day.').
symptom_definition(abdominal_pain, 'Discomfort between the chest and groin; may be acute, chronic, localised, or diffuse.').
symptom_definition(fatigue, 'Persistent tiredness not relieved by rest; may indicate systemic, haematological, or psychiatric cause.').
symptom_definition(weight_loss, 'Unintentional reduction in body weight; >5% in 6 months is clinically significant.').
symptom_definition(night_sweats, 'Drenching sweats occurring during sleep, often soaking bedclothes.').
symptom_definition(jaundice, 'Yellow discolouration of skin and sclerae due to elevated bilirubin (>35 µmol/L).').
symptom_definition(dysphagia, 'Difficulty swallowing; may be oropharyngeal or oesophageal in origin.').
symptom_definition(hemoptysis, 'Coughing up blood or blood-stained sputum from the lower respiratory tract.').
symptom_definition(hematemesis, 'Vomiting blood; red suggests active bleeding, coffee grounds suggest altered blood.').
symptom_definition(blood_in_stool, 'Presence of blood in faeces; bright red suggests lower GI; dark/tarry indicates upper GI.').
symptom_definition(blood_in_urine, 'Blood in urine (haematuria); visible (macroscopic) or detected on dipstick (microscopic).').
symptom_definition(polyuria, 'Passing abnormally large volumes of urine (>3L/day); suggests diabetes mellitus or insipidus.').
symptom_definition(polydipsia, 'Excessive thirst and fluid intake; associated with hyperglycaemia or hypercalcaemia.').
symptom_definition(oliguria, 'Urine output less than 0.5ml/kg/hour or less than 400ml/day in adults.').
symptom_definition(urinary_burning, 'Burning or stinging sensation during micturition; dysuria.').
symptom_definition(palpitations, 'Awareness of heartbeat; may be fast, slow, regular, or irregular.').
symptom_definition(syncope, 'Transient loss of consciousness due to reduced cerebral perfusion; distinguished from seizure.').
symptom_definition(dizziness, 'Sensation of unsteadiness, light-headedness, or spinning (vertigo).').
symptom_definition(confusion, 'Acute or subacute alteration in cognition, orientation, or attention.').
symptom_definition(seizure, 'Abnormal electrical activity in the brain causing involuntary motor, sensory, or cognitive phenomena.').
symptom_definition(neck_stiffness, 'Resistance or pain on passive flexion of the neck; sign of meningeal irritation.').
symptom_definition(rash, 'Skin eruption; may be macular, papular, vesicular, pustular, or petechial.').
symptom_definition(itching, 'Unpleasant skin sensation provoking the urge to scratch; pruritus.').
symptom_definition(swelling, 'Localised or generalised increase in body part size due to oedema, inflammation, or mass.').
symptom_definition(joint_pain, 'Pain in one or more joints; arthralgia; may be inflammatory or mechanical.').
symptom_definition(muscle_pain, 'Myalgia; pain in muscle tissue; may be due to infection, metabolic, or inflammatory cause.').
symptom_definition(back_pain, 'Pain in the lumbar, thoracic, or cervical spine region.').
symptom_definition(neck_pain, 'Pain in the cervical region; may have referred arm pain (radiculopathy).').
symptom_definition(wheezing, 'High-pitched whistling sound during breathing due to bronchial narrowing.').
symptom_definition(stridor, 'High-pitched inspiratory noise indicating upper airway obstruction.').
symptom_definition(hoarseness, 'Altered voice quality due to laryngeal or vocal cord pathology.').
symptom_definition(sore_throat, 'Pain or discomfort in the pharynx or tonsils.').
symptom_definition(runny_nose, 'Rhinorrhoea; excessive nasal mucus discharge.').
symptom_definition(ear_pain, 'Otalgia; pain in the ear; may be primary (otitis) or referred.').
symptom_definition(red_eyes, 'Conjunctival injection or redness; may be allergic, infectious, or traumatic.').
symptom_definition(eye_pain, 'Pain in or around the eye; may indicate serious pathology (glaucoma, uveitis).').
symptom_definition(vision_loss, 'Decrease in visual acuity; may be sudden (emergency) or gradual.').
symptom_definition(photophobia, 'Abnormal sensitivity to light; associated with migraine, meningitis, or uveitis.').
symptom_definition(tremor, 'Rhythmic involuntary muscle movement; resting tremor suggests Parkinson\'s disease.').
symptom_definition(weakness, 'Reduction in muscle strength; may be generalised or focal.').
symptom_definition(numbness, 'Loss or reduction of sensation; may indicate peripheral or central neurological pathology.').
symptom_definition(tingling, 'Paraesthesia; pins-and-needles sensation; suggests nerve compression or neuropathy.').
symptom_definition(leg_swelling, 'Oedema of the lower limb; may be cardiac, hepatic, renal, or venous in origin.').
symptom_definition(calf_pain, 'Pain in the posterior lower leg; may suggest DVT, muscle strain, or arterial disease.').
symptom_definition(lymphadenopathy, 'Enlargement of lymph nodes; localised or generalised; investigate if >1cm or persisting >4 weeks.').
symptom_definition(pallor, 'Abnormal paleness of skin, mucous membranes, or conjunctiva; suggests anaemia.').
symptom_definition(bruising_easily, 'Ecchymoses out of proportion to trauma; suggests coagulopathy or thrombocytopenia.').
symptom_definition(bleeding_gums, 'Gingival bleeding; may suggest vitamin C deficiency, haematological disorder, or poor hygiene.').
symptom_definition(oral_ulcers, 'Painful mucosal erosions in the mouth; recurrent aphthous ulcers or associated with SLE/Crohn\'s.').
symptom_definition(dry_eyes, 'Insufficient tear production or poor quality tears; may be Sjögren\'s syndrome.').
symptom_definition(dry_mouth, 'Xerostomia; reduced saliva; associated with Sjögren\'s, dehydration, or drugs.').
symptom_definition(vaginal_discharge, 'Abnormal fluid from the vagina; character helps identify cause (candida, BV, STI).').
symptom_definition(vaginal_bleeding, 'Bleeding from the vaginal tract outside normal menstruation; may be gynaecological or obstetric.').
symptom_definition(pelvic_pain, 'Pain in the lower abdomen and pelvis in females; gynaecological or urological cause.').
symptom_definition(dysmenorrhea, 'Painful menstruation; primary (no pathology) or secondary (endometriosis, fibroids).').
symptom_definition(scrotal_pain, 'Pain in the scrotum; torsion, epididymitis, or orchitis.').
symptom_definition(urethral_discharge, 'Discharge from the urethra; suggests sexually transmitted infection.').
symptom_definition(constipation, 'Infrequent hard stools, difficulty defecating, or sensation of incomplete evacuation.').
symptom_definition(bloating, 'Sensation of abdominal fullness or distension; may be functional or organic.').
symptom_definition(heartburn, 'Burning retrosternal sensation due to acid reflux into the oesophagus.').
symptom_definition(regurgitation, 'Effortless return of gastric contents into the mouth without nausea.').
symptom_definition(appetite_loss, 'Anorexia; reduced desire to eat; may indicate systemic illness or psychiatric cause.').
symptom_definition(chills, 'Sensation of cold with shivering; often accompanies fever; rigors are severe chills.').
symptom_definition(body_aches, 'Generalised myalgia; common in viral infections (influenza, dengue).').
symptom_definition(sweats, 'Diaphoresis; excessive perspiration; may be autonomic, infective, or hormonal.').
symptom_definition(flank_pain, 'Pain in the lateral abdomen between ribs and hip; renal or musculoskeletal cause.').
symptom_definition(low_back_pain, 'Pain in the lumbar region; mechanical, radicular, or inflammatory.').
symptom_definition(pain_on_defecation, 'Discomfort or pain during bowel movements; anal fissure, haemorrhoids, or proctitis.').
symptom_definition(morning_stiffness, 'Joint stiffness most pronounced after waking; duration distinguishes OA (<30min) from RA (>1h).').
symptom_definition(insomnia, 'Difficulty initiating or maintaining sleep, or non-restorative sleep.').
symptom_definition(hyperthermia, 'Body temperature > 40°C; may be due to infection, heat stroke, or drug toxicity.').
symptom_definition(hypothermia_symptom, 'Core temperature < 35°C; causes impaired cognition, arrhythmias, and coagulopathy.').

% =========================================================
% RISK FACTOR DEFINITIONS
% =========================================================

% risk_factor_definition(Atom, 'Plain English Definition')
risk_factor_definition(smoking, 'Current or ex-smoking; risk factor for COPD, lung cancer, cardiovascular disease, and PVD.').
risk_factor_definition(diabetes, 'Established diagnosis of diabetes mellitus type 1 or 2; increases infection risk and vascular complications.').
risk_factor_definition(hypertension, 'Established high blood pressure; major risk factor for stroke, MI, and renal failure.').
risk_factor_definition(obesity, 'BMI ≥30 kg/m²; associated with T2DM, NAFLD, OSA, cardiovascular disease, and OA.').
risk_factor_definition(alcohol_use, 'Regular or heavy alcohol consumption; liver disease, neuropathy, nutritional deficiency.').
risk_factor_definition(iv_drug_use, 'Intravenous drug use; risk of endocarditis, HIV, hepatitis B/C, and septic emboli.').
risk_factor_definition(high_risk_sexual_behaviour, 'Unprotected sex or multiple partners; risk of HIV, STIs.').
risk_factor_definition(immunosuppression, 'Reduced immune function; HIV, transplant, chemotherapy, or corticosteroids.').
risk_factor_definition(malnutrition, 'Inadequate nutritional intake; impairs immune function and wound healing.').
risk_factor_definition(family_history_cancer, 'First-degree relative with cancer; increases risk for breast, colon, prostate cancers.').
risk_factor_definition(previous_tb, 'Prior TB infection or treatment; reactivation risk.').
risk_factor_definition(animal_exposure, 'Contact with livestock, dogs, bats, or rodents; risk of rabies, brucellosis, leptospirosis.').
risk_factor_definition(water_exposure, 'Contact with fresh water in endemic areas; risk of schistosomiasis or leptospirosis.').
risk_factor_definition(serotonergic_drugs, 'Current use of SSRIs, SNRIs, MAOIs, triptans, tramadol, or linezolid; serotonin syndrome risk.').
risk_factor_definition(antipsychotic_drugs, 'Current use of haloperidol, clozapine, risperidone, or olanzapine; NMS risk.').
risk_factor_definition(thiamine_deficiency, 'Inadequate thiamine intake; alcohol misuse, poor diet; risk of beriberi and Wernicke\'s encephalopathy.').
risk_factor_definition(stimulant_drug_use, 'Use of cocaine, amphetamines, or MDMA; cardiovascular and neurological toxicity.').
risk_factor_definition(chronic_kidney_disease, 'Established CKD; increased infection risk, drug accumulation, and electrolyte disturbances.').
risk_factor_definition(asthma, 'Background asthma; airway hyperresponsiveness; step-up therapy needed in exacerbation.').
risk_factor_definition(atrial_fibrillation, 'Background AF; thromboembolic stroke risk; anticoagulation indication.').
risk_factor_definition(addisons_disease, 'Adrenal insufficiency; adrenal crisis risk under physiological stress.').
risk_factor_definition(pregnancy, 'Current pregnancy; alters pharmacokinetics, immune response, and clinical presentation.').

% =========================================================
% DEMOGRAPHIC FACTS
% =========================================================

% age_group definitions
age_group_definition(neonate, 'Age 0 to 28 days').
age_group_definition(infant, 'Age 1 month to 1 year').
age_group_definition(child, 'Age 1 year to 12 years').
age_group_definition(adolescent, 'Age 13 to 17 years').
age_group_definition(young_adult, 'Age 18 to 35 years').
age_group_definition(adult, 'Age 18 to 64 years').
age_group_definition(middle_aged, 'Age 36 to 64 years').
age_group_definition(middle_aged_or_older, 'Age 45 years and above').
age_group_definition(elderly, 'Age 65 years and above').

% =========================================================
% DRUG CLASS DEFINITIONS
% =========================================================

drug_class_definition('SSRI', 'Selective Serotonin Reuptake Inhibitor; first-line antidepressant; examples: sertraline, fluoxetine.').
drug_class_definition('SNRI', 'Serotonin-Noradrenaline Reuptake Inhibitor; antidepressant and analgesic; examples: venlafaxine, duloxetine.').
drug_class_definition('PPI', 'Proton Pump Inhibitor; reduces gastric acid; examples: omeprazole, lansoprazole.').
drug_class_definition('NSAID', 'Non-Steroidal Anti-Inflammatory Drug; analgesic and anti-inflammatory; examples: ibuprofen, naproxen.').
drug_class_definition('ACE Inhibitor', 'Angiotensin Converting Enzyme Inhibitor; lowers BP and protects kidneys; examples: ramipril, lisinopril.').
drug_class_definition('ARB', 'Angiotensin Receptor Blocker; alternative to ACEi; examples: losartan, candesartan.').
drug_class_definition('Beta-blocker', 'Reduces heart rate and BP; examples: bisoprolol, metoprolol, atenolol.').
drug_class_definition('CCB', 'Calcium Channel Blocker; vasodilator and rate-lowering; examples: amlodipine, diltiazem.').
drug_class_definition('DOAC', 'Direct Oral Anticoagulant; examples: apixaban, rivaroxaban, dabigatran.').
drug_class_definition('LMWH', 'Low Molecular Weight Heparin; subcutaneous anticoagulant; examples: enoxaparin, dalteparin.').
drug_class_definition('ACT', 'Artemisinin Combination Therapy; first-line for malaria; examples: artemether-lumefantrine.').
drug_class_definition('DMARD', 'Disease-Modifying Anti-Rheumatic Drug; examples: methotrexate, hydroxychloroquine.').
drug_class_definition('TNF-inhibitor', 'Tumour Necrosis Factor alpha inhibitor; biologic DMARD; examples: adalimumab, etanercept.').
drug_class_definition('SGLT2i', 'Sodium-Glucose Cotransporter 2 Inhibitor; lowers glucose; cardiorenal protective; examples: dapagliflozin.').
drug_class_definition('GLP1-RA', 'Glucagon-Like Peptide-1 Receptor Agonist; glucose lowering with weight loss; examples: semaglutide.').
drug_class_definition('Loop diuretic', 'Diuretic acting on loop of Henle; examples: furosemide, bumetanide.').
drug_class_definition('Thiazide diuretic', 'Diuretic acting on distal tubule; examples: bendroflumethiazide, indapamide.').
drug_class_definition('Aminoglycoside', 'Bactericidal antibiotic; examples: gentamicin, amikacin; monitoring required.').
drug_class_definition('Fluoroquinolone', 'Broad-spectrum antibiotic; examples: ciprofloxacin, levofloxacin; tendon risk.').
drug_class_definition('Carbapenem', 'Broad-spectrum reserve antibiotic; examples: meropenem, imipenem.').
drug_class_definition('Glycopeptide', 'Reserved for resistant Gram-positive bacteria; examples: vancomycin, teicoplanin.').
drug_class_definition('Triptan', 'Selective serotonin receptor agonist for migraine; examples: sumatriptan, rizatriptan.').
drug_class_definition('NRTI', 'Nucleoside Reverse Transcriptase Inhibitor; antiretroviral; examples: tenofovir, emtricitabine.').
drug_class_definition('Integrase inhibitor', 'Antiretroviral; examples: dolutegravir, bictegravir.').
drug_class_definition('Benzodiazepine', 'CNS depressant; anxiolytic and anticonvulsant; examples: lorazepam, diazepam; dependence risk.').
drug_class_definition('Opioid', 'Analgesic acting on opioid receptors; examples: morphine, fentanyl, codeine; dependence risk.').
drug_class_definition('Corticosteroid', 'Anti-inflammatory and immunosuppressant; examples: prednisolone, dexamethasone.').
drug_class_definition('Macrolide', 'Antibiotic; atypical cover; examples: azithromycin, clarithromycin.').
drug_class_definition('Tetracycline', 'Broad-spectrum antibiotic; examples: doxycycline, tetracycline; avoid in pregnancy.').

% =========================================================
% ICD-10 DISEASE CODES (Selected)
% =========================================================

icd10(common_cold, 'J00').
icd10(influenza, 'J11').
icd10(covid19, 'U07.1').
icd10(allergic_rhinitis, 'J30').
icd10(sinusitis, 'J32').
icd10(pharyngitis, 'J02').
icd10(tonsillitis, 'J03').
icd10(otitis_media, 'H66').
icd10(pneumonia, 'J18').
icd10(bronchitis, 'J20').
icd10(asthma_exacerbation, 'J45').
icd10(tuberculosis, 'A15').
icd10(croup, 'J05.0').
icd10(copd_exacerbation, 'J44').
icd10(pneumothorax, 'J93').
icd10(lung_cancer_suspect, 'C34').
icd10(gastroenteritis, 'K59').
icd10(gerd, 'K21').
icd10(appendicitis, 'K37').
icd10(hepatitis, 'B19').
icd10(peptic_ulcer, 'K27').
icd10(ibs, 'K58').
icd10(crohns_disease, 'K50').
icd10(ulcerative_colitis, 'K51').
icd10(bowel_obstruction, 'K56').
icd10(pancreatitis, 'K85').
icd10(cholecystitis, 'K81').
icd10(liver_cirrhosis, 'K74').
icd10(peritonitis, 'K65').
icd10(colorectal_cancer_suspect, 'C18-C20').
icd10(uti, 'N39.0').
icd10(pyelonephritis, 'N10').
icd10(renal_stone, 'N20').
icd10(renal_failure_acute, 'N17').
icd10(renal_failure_chronic, 'N18').
icd10(nephrotic_syndrome, 'N04').
icd10(testicular_torsion, 'N44').
icd10(ectopic_pregnancy, 'O00').
icd10(preeclampsia, 'O14').
icd10(miscarriage, 'O03').
icd10(migraine, 'G43').
icd10(tension_headache, 'G44').
icd10(meningitis, 'G03').
icd10(stroke, 'I63').
icd10(tia, 'G45').
icd10(subarachnoid_hemorrhage, 'I60').
icd10(epilepsy_seizure, 'G40').
icd10(bells_palsy, 'G51.0').
icd10(guillain_barre, 'G61.0').
icd10(multiple_sclerosis, 'G35').
icd10(parkinsons, 'G20').
icd10(alzheimers, 'G30').
icd10(vertigo, 'H81').
icd10(osteoarthritis, 'M15-M19').
icd10(rheumatoid_arthritis, 'M05').
icd10(gout, 'M10').
icd10(septic_arthritis, 'M00').
icd10(osteomyelitis, 'M86').
icd10(fibromyalgia, 'M79.7').
icd10(systemic_lupus, 'M32').
icd10(ankylosing_spondylitis, 'M45').
icd10(diabetes_hyperglycemia, 'E11').
icd10(hypoglycemia, 'E16.0').
icd10(hyperthyroidism, 'E05').
icd10(hypothyroidism, 'E03').
icd10(addisons_disease, 'E27.1').
icd10(cushings_syndrome, 'E24').
icd10(hyperkalemia, 'E87.5').
icd10(hyponatremia, 'E87.1').
icd10(anemia, 'D64').
icd10(iron_deficiency_anemia, 'D50').
icd10(leukemia_suspect, 'C91-C95').
icd10(lymphoma_suspect, 'C81-C86').
icd10(malaria, 'B54').
icd10(dengue_fever, 'A97').
icd10(typhoid_fever, 'A01.0').
icd10(cholera, 'A00').
icd10(measles, 'B05').
icd10(chickenpox, 'B01').
icd10(shingles, 'B02').
icd10(hiv_aids, 'B20-B24').
icd10(syphilis, 'A53').
icd10(gonorrhea, 'A54').
icd10(chlamydia, 'A56').
icd10(cellulitis, 'L03').
icd10(anaphylaxis, 'T78.2').
icd10(eczema, 'L20').
icd10(psoriasis, 'L40').
icd10(scabies, 'B86').
icd10(dehydration, 'E86').
icd10(heat_stroke, 'T67.0').
icd10(hypothermia, 'T68').
icd10(carbon_monoxide_poisoning, 'T58').
icd10(opioid_overdose, 'T40').
icd10(alcohol_withdrawal, 'F10.3').
icd10(depression, 'F32').
icd10(anxiety_disorder, 'F41').
icd10(schizophrenia, 'F20').
icd10(bipolar_disorder, 'F31').
icd10(ptsd, 'F43.1').
icd10(panic_attack, 'F41.0').
icd10(delirium, 'F05').
icd10(dementia, 'F03').
icd10(myocardial_infarction, 'I21').
icd10(heart_failure_exacerbation, 'I50').
icd10(pulmonary_embolism, 'I26').
icd10(dvt, 'I80').
icd10(aortic_dissection, 'I71.0').
icd10(atrial_fibrillation, 'I48').
icd10(endocarditis, 'I33').
icd10(pericarditis, 'I30').
icd10(hypertensive_urgency, 'I10').
icd10(kwashiorkor, 'E40').
icd10(marasmus, 'E41').
icd10(scurvy, 'E54').
icd10(beriberi, 'E51').
icd10(pellagra, 'E52').

% =========================================================
% DRUG INTERACTIONS (clinically important)
% =========================================================

% drug_interaction(DrugA, DrugB, 'Effect', Severity)
% Severity: critical, major, moderate, minor

drug_interaction('Warfarin', 'Amiodarone', 'Amiodarone inhibits warfarin metabolism — INR markedly raised; reduce warfarin dose', critical).
drug_interaction('Warfarin', 'Clarithromycin', 'CYP2C9 inhibition increases warfarin levels; increased bleeding risk', major).
drug_interaction('Warfarin', 'NSAIDs', 'NSAIDs increase bleeding risk by antiplatelet effect and GI ulceration', major).
drug_interaction('Metformin', 'IV Contrast', 'Hold metformin 48 hours peri-procedure; risk of contrast nephropathy and lactic acidosis', major).
drug_interaction('ACE Inhibitor', 'Potassium-sparing diuretic', 'Both raise potassium; monitor K+ closely', major).
drug_interaction('ACE Inhibitor', 'NSAIDs', 'NSAIDs blunt ACEi antihypertensive effect and may worsen renal function', moderate).
drug_interaction('SSRI', 'Tramadol', 'Serotonin syndrome risk; avoid combination or use minimum effective dose', major).
drug_interaction('SSRI', 'Triptans', 'Serotonin syndrome risk especially with sumatriptan; monitor', moderate).
drug_interaction('SSRI', 'MAOIs', 'Severe serotonin syndrome; do not use within 14 days of MAOI', critical).
drug_interaction('Ciprofloxacin', 'Theophylline', 'CYP1A2 inhibition raises theophylline levels; reduce dose, monitor', major).
drug_interaction('Rifampicin', 'Oral contraceptives', 'Rifampicin induces CYP3A4 — reduces OCP efficacy; use barrier method', major).
drug_interaction('Rifampicin', 'Warfarin', 'Rifampicin induces CYP2C9 — increases warfarin clearance; INR drops', major).
drug_interaction('Lithium', 'NSAIDs', 'NSAIDs reduce renal lithium excretion — lithium toxicity risk', major).
drug_interaction('Lithium', 'Thiazide diuretics', 'Sodium depletion raises lithium levels; toxicity risk', major).
drug_interaction('Methotrexate', 'NSAIDs', 'NSAIDs reduce methotrexate clearance; toxicity risk', major).
drug_interaction('Digoxin', 'Amiodarone', 'Amiodarone raises digoxin levels; reduce digoxin dose by 50%', major).
drug_interaction('Statins', 'Gemfibrozil', 'Increased risk of myopathy and rhabdomyolysis', major).
drug_interaction('Clopidogrel', 'Omeprazole', 'Omeprazole inhibits CYP2C19 — reduces active clopidogrel metabolite', moderate).
drug_interaction('Gentamicin', 'Furosemide', 'Additive ototoxicity and nephrotoxicity', major).
drug_interaction('Carbimazole', 'Warfarin', 'Thyroid hormone normalisation alters warfarin requirements; monitor INR', moderate).
drug_interaction('Alcohol', 'Metronidazole', 'Disulfiram-like reaction: flushing, nausea, palpitations', major).
drug_interaction('Alcohol', 'Paracetamol', 'Chronic heavy alcohol use increases hepatotoxicity risk with paracetamol', moderate).
drug_interaction('Sildenafil', 'GTN / Nitrates', 'Profound hypotension; absolutely contraindicated', critical).
drug_interaction('Sotalol', 'Amiodarone', 'Additive QTc prolongation; risk of torsades de pointes', critical).
drug_interaction('Ceftriaxone', 'Calcium IV', 'Precipitation of calcium-ceftriaxone crystals in neonates; avoid in neonates', critical).
drug_interaction('Fluoroquinolone', 'Corticosteroids', 'Increased risk of tendon rupture', moderate).

% =========================================================
% CLINICAL SCORING SYSTEMS
% =========================================================

% scoring_system(Name, Use, Interpretation)
scoring_system('CURB-65', 'Community-acquired pneumonia severity scoring',
    'Score 0-1: outpatient; 2: hospital; 3-5: ICU. Points: Confusion, Urea>7, RR>=30, BP<90/60, Age>=65').
scoring_system('Wells DVT', 'Pre-test probability of DVT',
    'Score >=2: high probability; 0-1: low. Points for active cancer, paralysis, immobilisation, local tenderness, leg swelling, collateral veins, previous DVT, alternative diagnosis less likely').
scoring_system('Wells PE', 'Pre-test probability of pulmonary embolism',
    'Score >4: high probability. Points for PE/DVT history, tachycardia, recent immobilisation or surgery, DVT signs, alternative diagnosis less likely, haemoptysis, malignancy').
scoring_system('CHA2DS2-VASc', 'AF stroke risk — anticoagulation decision',
    'Males: score>=2 = anticoagulate; females: >=3 = anticoagulate. Points: CCF, Hypertension, Age 65-74 (1pt) or >=75 (2pt), Diabetes, Stroke/TIA (2pt), Vascular disease, Female').
scoring_system('CHADS2', 'Simplified AF stroke risk scoring',
    'Score >=2: anticoagulate. Points: Cardiac failure, Hypertension, Age >=75, Diabetes, Stroke/TIA (2pt)').
scoring_system('SOFA', 'Sequential Organ Failure Assessment — ICU mortality prediction',
    'Points for PaO2/FiO2, Glasgow Coma Scale, MAP, bilirubin, creatinine, platelets. Higher score = higher mortality').
scoring_system('qSOFA', 'Quick SOFA — bedside sepsis screening',
    'Score 2+ indicates likely sepsis. Points: altered mental status, RR>=22, SBP<=100').
scoring_system('Glasgow Coma Scale', 'Level of consciousness assessment',
    'Eye (1-4) + Verbal (1-5) + Motor (1-6) = total 3-15. Score <=8 = severe; 9-12 = moderate; 13-15 = mild').
scoring_system('APGAR', 'Neonatal wellbeing at 1 and 5 minutes',
    'Appearance, Pulse, Grimace, Activity, Respiration. 0-3 severe, 4-6 moderate, 7-10 normal').
scoring_system('NIHSS', 'Neurological Impairment Scale — stroke severity',
    'Score 0 = no stroke; 1-4 = minor; 5-15 = moderate; 16-20 = moderate-severe; 21-42 = severe').
scoring_system('Bishop Score', 'Cervical ripeness for induction of labour',
    'Score 0-13. Score >=8 favourable for induction; <6 unfavourable, consider priming agents').
scoring_system('Alvarado', 'Appendicitis likelihood scoring',
    'Score 7-10: high probability of appendicitis; 5-6: equivocal; 1-4: low. MANTRELS criteria').
scoring_system('GRACE', 'ACS risk in NSTEMI',
    'Predicts in-hospital and 6-month mortality; guides invasive vs conservative management strategy').
scoring_system('TIMI', 'Thrombolysis in Myocardial Infarction risk score',
    'Points: age>=65, CAD risk factors, prior stenosis, ST changes, 2+ anginal events, aspirin use, elevated troponin. Score 0-7').
scoring_system('HAS-BLED', 'Bleeding risk in anticoagulated AF patients',
    'Score >=3 high bleeding risk. Points: Hypertension, Renal/Liver disease, Stroke, Bleeding history, Labile INR, Elderly, Drugs/Alcohol').
scoring_system('MELD', 'Model for End-stage Liver Disease — transplant prioritisation',
    'Calculated from bilirubin, INR, creatinine, sodium. Score 6-40; higher score = higher 90-day mortality').
scoring_system('Child-Pugh', 'Cirrhosis severity and prognosis',
    'Points for bilirubin, albumin, INR, ascites, encephalopathy. Class A (5-6): compensated; B (7-9): moderate; C (10-15): decompensated').

% =========================================================
% INVESTIGATIONS / DIAGNOSTICS
% =========================================================

% key_investigation(Disease, InvestigationName, Purpose)
key_investigation(meningitis, 'Lumbar Puncture (CSF analysis)', 'Confirm diagnosis; identify organism; CSF glucose, protein, cells, culture').
key_investigation(meningitis, 'Non-contrast CT head', 'Exclude raised ICP before LP; not to delay antibiotics').
key_investigation(myocardial_infarction, '12-lead ECG', 'Identify STEMI vs NSTEMI; ST changes, Q waves, LBBB').
key_investigation(myocardial_infarction, 'Troponin I or T (high-sensitivity)', 'Serial measurements at 0 and 3 hours; rule-in/rule-out ACS').
key_investigation(pulmonary_embolism, 'CTPA (CT pulmonary angiography)', 'Gold standard for PE diagnosis').
key_investigation(pulmonary_embolism, 'D-dimer', 'Negative value useful to rule out PE in low pre-test probability').
key_investigation(stroke, 'Non-contrast CT head', 'Differentiate ischaemic from haemorrhagic stroke before thrombolysis').
key_investigation(stroke, 'MRI DWI', 'More sensitive than CT for early ischaemic stroke; TIA evaluation').
key_investigation(tuberculosis, 'Sputum AFB smear x3', 'Screen for acid-fast bacilli; sensitivity ~60%').
key_investigation(tuberculosis, 'Sputum GeneXpert MTB/RIF', 'Rapid TB diagnosis with rifampicin resistance detection').
key_investigation(tuberculosis, 'Chest X-ray', 'Upper lobe infiltrates, cavitation, lymphadenopathy in TB').
key_investigation(malaria, 'Thick and thin blood films', 'Gold standard; species identification and parasite count').
key_investigation(malaria, 'Malaria rapid diagnostic test (RDT)', 'Point-of-care HRP2 antigen detection; fast and practical').
key_investigation(hepatitis, 'Hepatitis B surface antigen (HBsAg)', 'Active HBV infection').
key_investigation(hepatitis, 'Anti-HCV antibody + PCR', 'HCV diagnosis; PCR confirms active viraemia').
key_investigation(renal_failure_acute, 'Urine dipstick and microscopy', 'Casts suggest intrinsic renal cause; protein suggests glomerular disease').
key_investigation(renal_failure_acute, 'Renal ultrasound', 'Exclude obstruction; assess kidney size and echogenicity').
key_investigation(diabetes_hyperglycemia, 'HbA1c', 'Diagnosis (>=48 mmol/mol = T2DM); monitoring of glycaemic control over 3 months').
key_investigation(diabetes_hyperglycemia, 'Fasting plasma glucose', 'Diagnosis: >=7.0 mmol/L; random >=11.1 mmol/L with symptoms').
key_investigation(dvt, 'Doppler ultrasound lower limb', 'First-line non-invasive DVT diagnosis').
key_investigation(appendicitis, 'Ultrasound abdomen', 'First-line especially in children and females; CT if equivocal').
key_investigation(appendicitis, 'CT abdomen pelvis with contrast', 'Definitive imaging; sensitivity >95%').
key_investigation(ectopic_pregnancy, 'Transvaginal ultrasound', 'Confirm intrauterine vs ectopic location of pregnancy').
key_investigation(ectopic_pregnancy, 'Serum beta-hCG', 'Serial measurements; abnormal rise or fall indicates ectopic').
key_investigation(rheumatoid_arthritis, 'Rheumatoid Factor (RF)', 'Positive in ~70% of RA; also positive in other conditions').
key_investigation(rheumatoid_arthritis, 'Anti-CCP antibody', 'More specific for RA; positive predicts erosive disease').
key_investigation(systemic_lupus, 'ANA (antinuclear antibody)', 'Sensitive screen; >95% positive in SLE').
key_investigation(systemic_lupus, 'Anti-dsDNA antibody', 'Specific for SLE; correlates with disease activity').
key_investigation(epilepsy_seizure, 'EEG (electroencephalogram)', 'Detect epileptiform activity; characterise seizure type').
key_investigation(epilepsy_seizure, 'MRI brain with contrast', 'Structural cause of new seizure; lesion, cortical dysplasia').
key_investigation(hypothyroidism, 'TSH (thyroid-stimulating hormone)', 'Raised in primary hypothyroidism; screening test').
key_investigation(hyperthyroidism, 'Free T4 and TSH', 'Suppressed TSH with raised fT4/fT3 confirms hyperthyroidism').

% =========================================================
% NOTIFIABLE DISEASE LIST
% =========================================================

notifiable_disease(cholera).
notifiable_disease(typhoid_fever).
notifiable_disease(tuberculosis).
notifiable_disease(malaria).
notifiable_disease(meningitis).
notifiable_disease(measles).
notifiable_disease(mumps).
notifiable_disease(rubella).
notifiable_disease(whooping_cough).
notifiable_disease(diphtheria).
notifiable_disease(tetanus).
notifiable_disease(ebola_suspect).
notifiable_disease(rabies_exposure).
notifiable_disease(leptospirosis).
notifiable_disease(brucellosis).
notifiable_disease(schistosomiasis).
notifiable_disease(leishmaniasis).
notifiable_disease(trypanosomiasis).
notifiable_disease(covid19).
notifiable_disease(monkeypox).
notifiable_disease(viral_haemorrhagic_fever).
notifiable_disease(dengue_fever).
notifiable_disease(syphilis).
notifiable_disease(gonorrhea).
notifiable_disease(hiv_aids).

% =========================================================
% VACCINE-PREVENTABLE DISEASES
% =========================================================

vaccine_preventable(measles,         'MMR vaccine').
vaccine_preventable(mumps,           'MMR vaccine').
vaccine_preventable(rubella,         'MMR vaccine').
vaccine_preventable(chickenpox,      'Varicella vaccine').
vaccine_preventable(whooping_cough,  'DTaP / Tdap vaccine').
vaccine_preventable(diphtheria,      'DTaP / Tdap vaccine').
vaccine_preventable(tetanus,         'DTaP / Tdap vaccine; wound booster').
vaccine_preventable(hepatitis,       'Hepatitis B vaccine (0, 1, 6 months)').
vaccine_preventable(covid19,         'mRNA or viral vector COVID-19 vaccine').
vaccine_preventable(influenza,       'Annual influenza vaccine').
vaccine_preventable(typhoid_fever,   'Typhoid conjugate vaccine; Vi polysaccharide vaccine').
vaccine_preventable(cholera,         'Oral cholera vaccine (Dukoral, Shanchol)').
vaccine_preventable(hpv_infection,   'HPV bivalent or nonavalent vaccine').
vaccine_preventable(meningitis,      'Meningococcal vaccines (MenACWY, MenB)').
vaccine_preventable(malaria,         'RTS,S/AS01 (Mosquirix); R21/Matrix-M vaccine').

% =========================================================
% CLINICAL DECISION SUPPORT UTILITIES
% =========================================================

% is_vital_abnormal(Parameter, Value, Direction)
% Direction = high or low
is_vital_abnormal(spo2, V, low) :-
    vital_normal_range(spo2, Min, _, _), V < Min.
is_vital_abnormal(temperature_c, V, high) :-
    vital_normal_range(temperature_c, _, Max, _), V > Max.
is_vital_abnormal(temperature_c, V, low) :-
    vital_normal_range(temperature_c, Min, _, _), V < Min.
is_vital_abnormal(heart_rate, V, high) :-
    vital_normal_range(heart_rate, _, Max, _), V > Max.
is_vital_abnormal(heart_rate, V, low) :-
    vital_normal_range(heart_rate, Min, _, _), V < Min.
is_vital_abnormal(sbp, V, high) :-
    vital_normal_range(sbp, _, Max, _), V > Max.
is_vital_abnormal(sbp, V, low) :-
    vital_normal_range(sbp, Min, _, _), V < Min.
is_vital_abnormal(respiratory_rate, V, high) :-
    vital_normal_range(respiratory_rate, _, Max, _), V > Max.
is_vital_abnormal(glucose_mmol, V, high) :-
    vital_normal_range(glucose_mmol, _, Max, _), V > Max.
is_vital_abnormal(glucose_mmol, V, low) :-
    vital_normal_range(glucose_mmol, Min, _, _), V < Min.
is_vital_abnormal(potassium_mmol, V, high) :-
    vital_normal_range(potassium_mmol, _, Max, _), V > Max.
is_vital_abnormal(potassium_mmol, V, low) :-
    vital_normal_range(potassium_mmol, Min, _, _), V < Min.

% patient_is_septic/0 — generic sepsis flag
patient_is_septic :-
    vital(temperature_c, T), (T > 38.3 ; T < 36.0),
    vital(heart_rate, HR), HR > 90,
    vital(respiratory_rate, RR), RR > 20.

% is_paediatric/0
is_paediatric :-
    demographic(age_group, child).
is_paediatric :-
    demographic(age_group, infant).
is_paediatric :-
    demographic(age_group, neonate).
is_paediatric :-
    demographic(age_years, A), number(A), A < 18.

% is_elderly/0
is_elderly :-
    demographic(age_group, elderly).
is_elderly :-
    demographic(age_years, A), number(A), A >= 65.

% is_pregnant/0
is_pregnant :-
    demographic(pregnant, yes).

% has_red_flag/0 — true if any red flag present
has_red_flag :-
    red_flag(_).

% disease_count(-N) — how many likely diseases match
disease_count(N) :-
    findall(D, likely_disease(D), Ds),
    length(Ds, N).

% all_red_flags(-Flags) — collect all triggered red flags
all_red_flags(Flags) :-
    findall(F, red_flag(F), Flags).

% all_diseases(-Diseases) — collect all likely diseases
all_diseases(Diseases) :-
    findall(D, likely_disease(D), Diseases).

% =========================================================
% MODULE LOAD DECLARATIONS
% =========================================================

% Files are loaded explicitly by the Python PrologEngine runner.
% Do not use use_module here — paths are resolved at runtime.

% =========================================================
% EXTENDED MEDICAL KNOWLEDGE BASE
% =========================================================

% --- Extended Disease to Body System Mapping ---
disease_system(atrial_fibrillation, cardiovascular).
disease_system(svt, cardiovascular).
disease_system(ventricular_tachycardia, cardiovascular).
disease_system(complete_heart_block, cardiovascular).
disease_system(cardiac_tamponade, cardiovascular).
disease_system(infective_endocarditis, cardiovascular).
disease_system(hypertrophic_cardiomyopathy, cardiovascular).
disease_system(dilated_cardiomyopathy, cardiovascular).
disease_system(hypertensive_crisis, cardiovascular).
disease_system(deep_vein_thrombosis, cardiovascular).
disease_system(pulmonary_embolism, cardiovascular).
disease_system(peripheral_arterial_disease, cardiovascular).
disease_system(aortic_stenosis, cardiovascular).
disease_system(mitral_regurgitation, cardiovascular).
disease_system(rheumatic_fever, cardiovascular).
disease_system(transient_ischaemic_attack, neurological).
disease_system(subarachnoid_haemorrhage, neurological).
disease_system(subdural_haematoma, neurological).
disease_system(bells_palsy, neurological).
disease_system(guillain_barre_syndrome, neurological).
disease_system(myasthenia_gravis, neurological).
disease_system(multiple_sclerosis, neurological).
disease_system(parkinsons_disease, neurological).
disease_system(motor_neurone_disease, neurological).
disease_system(trigeminal_neuralgia, neurological).
disease_system(cluster_headache, neurological).
disease_system(cauda_equina_syndrome, neurological).
disease_system(idiopathic_intracranial_hypertension, neurological).
disease_system(herpes_simplex_encephalitis, neurological).
disease_system(hypothyroidism, endocrine_metabolic).
disease_system(hyperthyroidism, endocrine_metabolic).
disease_system(thyroid_storm, endocrine_metabolic).
disease_system(addisons_disease, endocrine_metabolic).
disease_system(adrenal_crisis, endocrine_metabolic).
disease_system(cushing_syndrome, endocrine_metabolic).
disease_system(phaeochromocytoma, endocrine_metabolic).
disease_system(diabetic_ketoacidosis, endocrine_metabolic).
disease_system(hyperosmolar_hyperglycaemic_state, endocrine_metabolic).
disease_system(hypoglycaemia, endocrine_metabolic).
disease_system(siadh, endocrine_metabolic).
disease_system(type1_diabetes, endocrine_metabolic).
disease_system(type2_diabetes, endocrine_metabolic).
disease_system(acute_kidney_injury, renal_urological).
disease_system(chronic_kidney_disease, renal_urological).
disease_system(nephrotic_syndrome, renal_urological).
disease_system(urolithiasis, renal_urological).
disease_system(glomerulonephritis, renal_urological).
disease_system(polycystic_kidney_disease, renal_urological).
disease_system(iron_deficiency_anaemia, haematological).
disease_system(vitamin_b12_deficiency, haematological).
disease_system(sickle_cell_crisis, haematological).
disease_system(disseminated_intravascular_coagulation, haematological).
disease_system(acute_leukaemia, haematological).
disease_system(hodgkins_lymphoma, haematological).
disease_system(multiple_myeloma, haematological).
disease_system(thrombotic_thrombocytopenic_purpura, haematological).
disease_system(idiopathic_thrombocytopenic_purpura, haematological).
disease_system(gout, musculoskeletal).
disease_system(septic_arthritis, musculoskeletal).
disease_system(rheumatoid_arthritis, musculoskeletal).
disease_system(ankylosing_spondylitis, musculoskeletal).
disease_system(systemic_lupus_erythematosus, immunological_autoimmune).
disease_system(rhabdomyolysis, musculoskeletal).
disease_system(compartment_syndrome, musculoskeletal).
disease_system(osteoporosis, musculoskeletal).
disease_system(fibromyalgia, musculoskeletal).
disease_system(polymyalgia_rheumatica, musculoskeletal).
disease_system(malaria, infectious_tropical).
disease_system(typhoid, infectious_tropical).
disease_system(dengue_fever, infectious_tropical).
disease_system(leptospirosis, infectious_tropical).
disease_system(rabies, infectious_tropical).
disease_system(tetanus, infectious_tropical).
disease_system(cholera, infectious_tropical).
disease_system(epstein_barr_virus, infectious_tropical).
disease_system(cryptococcal_meningitis, infectious_tropical).
disease_system(pneumocystis_pneumonia, infectious_tropical).
disease_system(preeclampsia, gynaecological_obstetric).
disease_system(eclampsia, gynaecological_obstetric).
disease_system(placental_abruption, gynaecological_obstetric).
disease_system(cord_prolapse, gynaecological_obstetric).
disease_system(postpartum_haemorrhage, gynaecological_obstetric).
disease_system(endometriosis, gynaecological_obstetric).
disease_system(pelvic_inflammatory_disease, gynaecological_obstetric).
disease_system(ovarian_torsion, gynaecological_obstetric).
disease_system(hyperemesis_gravidarum, gynaecological_obstetric).
disease_system(kawasaki_disease, infectious_tropical).
disease_system(intussusception, gastrointestinal).
disease_system(bronchiolitis, respiratory).
disease_system(febrile_convulsion, neurological).
disease_system(neonatal_sepsis, infectious_tropical).
disease_system(pyloric_stenosis, gastrointestinal).

% =========================================================
% DRUG INTERACTION DATABASE
% drug_interaction(Drug1, Drug2, SeverityAtom, Description)
% Severity: major, moderate, minor
% =========================================================

drug_interaction('Warfarin', 'Aspirin', major, 'Combined use significantly increases bleeding risk; avoid unless benefit outweighs risk').
drug_interaction('Warfarin', 'NSAIDs', major, 'NSAIDs displace warfarin from albumin and inhibit platelet function; increased bleeding').
drug_interaction('Warfarin', 'Amiodarone', major, 'Amiodarone inhibits CYP2C9 — warfarin levels double or triple; reduce dose and monitor INR closely').
drug_interaction('Warfarin', 'Rifampicin', major, 'Rifampicin induces CYP enzymes — dramatically reduces warfarin effect; INR will fall').
drug_interaction('Warfarin', 'Fluconazole', major, 'Fluconazole inhibits CYP2C9 — increases warfarin levels; reduce dose and check INR').
drug_interaction('Warfarin', 'Metronidazole', major, 'Inhibits CYP2C9 metabolism of warfarin; INR may increase significantly').
drug_interaction('Methotrexate', 'NSAIDs', major, 'NSAIDs reduce renal methotrexate clearance — risk of severe toxicity including pancytopaenia').
drug_interaction('Methotrexate', 'Co-trimoxazole', major, 'Co-trimoxazole inhibits dihydrofolate reductase — additive antifolate toxicity; severe pancytopaenia').
drug_interaction('Lithium', 'NSAIDs', major, 'NSAIDs reduce renal lithium clearance; lithium toxicity risk; monitor levels closely').
drug_interaction('Lithium', 'ACE inhibitors', major, 'ACE inhibitors reduce renal lithium clearance; lithium levels rise; monitor regularly').
drug_interaction('Lithium', 'Thiazide diuretics', major, 'Thiazides cause sodium depletion and compensatory lithium retention; toxic levels possible').
drug_interaction('MAO inhibitors', 'SSRIs', major, 'Combined serotonergic effect risks serotonin syndrome; 14-day washout required between classes').
drug_interaction('MAO inhibitors', 'Tramadol', major, 'Risk of serotonin syndrome; combination is contraindicated').
drug_interaction('Amiodarone', 'Simvastatin', major, 'Amiodarone inhibits CYP3A4 — statins accumulate; risk of myopathy and rhabdomyolysis; cap simvastatin at 20mg').
drug_interaction('Clarithromycin', 'Simvastatin', major, 'CYP3A4 inhibition increases statin levels; suspend statin during antibiotic course').
drug_interaction('Fluoxetine', 'Tramadol', major, 'CYP2D6 inhibition raises tramadol levels and combined serotonin syndrome risk').
drug_interaction('Clozapine', 'Ciprofloxacin', major, 'CYP1A2 inhibition doubles clozapine levels; risk of toxicity including seizures').
drug_interaction('Digoxin', 'Amiodarone', major, 'Amiodarone raises digoxin levels by 50-100%; reduce digoxin dose and monitor levels').
drug_interaction('Digoxin', 'Verapamil', major, 'Verapamil reduces digoxin clearance; toxic levels may result; avoid combination if possible').
drug_interaction('Carbamazepine', 'Oral contraceptive pill', major, 'CYP3A4 induction reduces OCP efficacy — risk of unintended pregnancy; use barrier contraception').
drug_interaction('Rifampicin', 'Oral contraceptive pill', major, 'Powerful CYP inducer; renders oral contraceptives unreliable; barrier contraception essential').
drug_interaction('Tacrolimus', 'Clarithromycin', major, 'CYP3A4 inhibition raises tacrolimus levels dramatically; risk of nephrotoxicity and toxicity').
drug_interaction('Metformin', 'IV contrast media', moderate, 'Risk of lactic acidosis if AKI develops post-contrast; withhold metformin 48 hours before and after contrast').
drug_interaction('ACE inhibitors', 'Potassium-sparing diuretics', moderate, 'Combined effect on renin-angiotensin-aldosterone system; risk of hyperkalaemia; monitor potassium').
drug_interaction('SSRIs', 'NSAIDs', moderate, 'Both inhibit platelet function; combined use increases GI bleeding risk; consider PPI cover').
drug_interaction('Aspirin', 'Ibuprofen', moderate, 'Ibuprofen may block aspirin binding to COX-1 and reduce antiplatelet effect; dose timing matters').

% =========================================================
% CONTRAINDICATIONS DATABASE
% contraindicated(DrugName, Condition, Reason)
% =========================================================

contraindicated('Metformin', severe_renal_impairment, 'Risk of lactic acidosis when eGFR <30 mL/min; hold at <45 for contrast procedures').
contraindicated('NSAIDs', peptic_ulcer_disease, 'Inhibit prostaglandin synthesis reducing mucosal protection; worsens ulcers and risk of bleeding').
contraindicated('NSAIDs', severe_renal_impairment, 'Reduce renal perfusion via prostaglandin inhibition; may precipitate acute kidney injury').
contraindicated('NSAIDs', pregnancy_third_trimester, 'Risk of premature closure of ductus arteriosus and fetal renal impairment').
contraindicated('Sodium valproate', female_childbearing_potential, 'High teratogenicity risk — neural tube defects, autism, cognitive impairment; Pregnancy Prevention Programme mandatory').
contraindicated('Carbamazepine', acute_porphyria, 'Can precipitate acute porphyric attack').
contraindicated('ACE inhibitors', pregnancy, 'Fetal renal impairment, oligohydramnios, and neonatal death reported; contraindicated in 2nd and 3rd trimesters').
contraindicated('ACE inhibitors', bilateral_renal_artery_stenosis, 'Reduces GFR in kidneys dependent on angiotensin II — risk of acute renal failure').
contraindicated('Beta blockers', asthma, 'Even cardioselective beta-blockers can cause severe bronchospasm in asthmatic patients').
contraindicated('Amiodarone', iodine_allergy, 'High iodine content; cross-reactivity possible').
contraindicated('Amiodarone', thyroid_disease_severe, 'Can precipitate thyrotoxicosis or hypothyroidism; use with extreme caution').
contraindicated('Digoxin', wolff_parkinson_white, 'Enhances conduction via accessory pathway; risk of rapid ventricular response and VF').
contraindicated('Flecainide', structural_heart_disease, 'Pro-arrhythmic; increases mortality post-MI; only use in structurally normal heart').
contraindicated('Morphine', raised_intracranial_pressure, 'CO2 retention from respiratory depression worsens ICP; use with extreme caution').
contraindicated('Suxamethonium', hyperkalaemia, 'Causes K+ release from muscle cells; can precipitate fatal cardiac arrest in hyperkalaemic patients').
contraindicated('Clozapine', history_of_agranulocytosis, 'Absolute contraindication due to risk of fatal agranulocytosis').
contraindicated('Metoclopramide', parkinsons_disease, 'Dopamine antagonism worsens parkinsonian symptoms and may cause extrapyramidal crisis').
contraindicated('Aspirin', children_under_16, 'Risk of Reye syndrome; use paracetamol as antipyretic/analgesic except in Kawasaki disease').
contraindicated('Ciprofloxacin', known_qt_prolongation, 'Prolongs QTc; risk of torsades de pointes; avoid with other QT-prolonging drugs').
contraindicated('Macrolides', known_qt_prolongation, 'Prolongs QTc; use with caution; ECG monitoring recommended in high-risk patients').

% =========================================================
% ALLERGY CROSS-REACTIVITY
% allergy_cross_react(AllergyAtom, AvoidDrugClass, CrossReactivityRate, Notes)
% =========================================================

allergy_cross_react(penicillin_allergy, cephalosporins, low, 'True cross-reactivity ~1-2% with 3rd/4th gen cephalosporins; side-chain similarity matters more than beta-lactam ring').
allergy_cross_react(penicillin_allergy, carbapenems, very_low, 'True cross-reactivity <1%; can usually use imipenem or meropenem if penicillin-allergic').
allergy_cross_react(penicillin_allergy, monobactams, negligible, 'Aztreonam has minimal cross-reactivity with penicillin allergy; safe in most cases').
allergy_cross_react(sulphonamide_allergy, thiazide_diuretics, low, 'Structural similarity; occasional cross-reactivity; clinical significance debated').
allergy_cross_react(sulphonamide_allergy, furosemide, low, 'Contains sulphonamide moiety; cross-reactivity possible but rare in true allergy').
allergy_cross_react(aspirin_allergy, NSAIDs, moderate, 'Cross-reactivity through COX-1 inhibition; avoid all non-selective NSAIDs in aspirin-sensitive patients').
allergy_cross_react(cephalosporin_allergy, penicillin, low, 'Cross-reactivity historically overstated; side-chain similarity between generations more relevant than ring structure').

% =========================================================
% RENAL DOSE ADJUSTMENTS
% renal_dose_adjust(DrugName, EGFRThreshold, Action, Notes)
% =========================================================

renal_dose_adjust('Metformin', 45, 'review_and_halve_dose', 'Reduce dose when eGFR 30-45; stop when eGFR <30; hold for contrast/intercurrent illness').
renal_dose_adjust('Metformin', 30, 'stop', 'Stop metformin; lactic acidosis risk').
renal_dose_adjust('Gentamicin', 60, 'extend_interval_and_monitor', 'Reduce frequency; once-daily dosing with levels; nephrotoxic — monitor creatinine').
renal_dose_adjust('Oseltamivir', 30, 'halve_dose', 'Reduce to 75mg once daily when eGFR 10-30 mL/min').
renal_dose_adjust('Digoxin', 30, 'reduce_dose', 'Renally cleared; halve dose in severe renal impairment; monitor levels').
renal_dose_adjust('Low molecular weight heparin', 30, 'use_UFH_or_monitor_anti_Xa', 'LMWH accumulates in severe renal failure; switch to unfractionated heparin or monitor anti-Xa levels').
renal_dose_adjust('Apixaban', 15, 'avoid', 'Not recommended when eGFR <15 mL/min; use vitamin K antagonist or consult haematology').
renal_dose_adjust('Rivaroxaban', 15, 'avoid', 'Not recommended when eGFR <15 mL/min').
renal_dose_adjust('Gabapentin', 30, 'reduce_dose_significantly', 'Renally cleared; dose reduction required across all severity levels of renal impairment').
renal_dose_adjust('Pregabalin', 30, 'reduce_dose', 'Renally cleared; reduce dose according to eGFR banding').
renal_dose_adjust('Allopurinol', 30, 'reduce_dose', 'Start at 50mg daily; increase cautiously; risk of allopurinol hypersensitivity syndrome higher with renal impairment').
renal_dose_adjust('Aciclovir', 25, 'reduce_dose', 'Renally cleared; dose adjustment required for all indications; IV use requires hydration').

% =========================================================
% HEPATIC DOSE ADJUSTMENTS
% hepatic_dose_adjust(DrugName, ChildPughClass, Action, Notes)
% =========================================================

hepatic_dose_adjust('Paracetamol', c, 'reduce_dose_and_frequency', 'Max 2g/24h in severe hepatic impairment; risk of hepatotoxicity at normal doses').
hepatic_dose_adjust('Metformin', c, 'avoid', 'Increased lactic acidosis risk in hepatic failure; avoid in hepatic impairment').
hepatic_dose_adjust('Statins', c, 'avoid', 'Primarily hepatically metabolised; risk of hepatotoxicity; avoid in active liver disease').
hepatic_dose_adjust('Warfarin', c, 'reduce_dose_monitor_inr', 'Reduced synthesis of clotting factors; INR unpredictable; use with caution').
hepatic_dose_adjust('Rifampicin', c, 'avoid_or_reduce', 'Hepatotoxic; avoid in significant hepatic impairment').
hepatic_dose_adjust('Isoniazid', c, 'avoid_or_reduce', 'Hepatotoxic; monitor LFTs; avoid if pre-existing hepatic impairment').
hepatic_dose_adjust('Sodium valproate', c, 'avoid', 'Hepatotoxic; contraindicated in hepatic disease').
hepatic_dose_adjust('Carbamazepine', c, 'avoid', 'Hepatotoxic; avoid in hepatic failure').
hepatic_dose_adjust('Erythromycin', c, 'reduce_dose', 'Hepatically metabolised and cholestatic; reduce dose in severe hepatic impairment').

% =========================================================
% SYMPTOM SYNONYM MAPPING
% symptom_synonym(CanonicalAtom, SynonymAtom)
% =========================================================

symptom_synonym(shortness_of_breath, dyspnoea).
symptom_synonym(shortness_of_breath, breathlessness).
symptom_synonym(shortness_of_breath, difficulty_breathing).
symptom_synonym(chest_pain, chest_tightness).
symptom_synonym(chest_pain, chest_discomfort).
symptom_synonym(palpitations, racing_heart).
symptom_synonym(palpitations, irregular_heartbeat).
symptom_synonym(headache, head_pain).
symptom_synonym(headache, cephalalgia).
symptom_synonym(nausea, feeling_sick).
symptom_synonym(vomiting, being_sick).
symptom_synonym(vomiting, emesis).
symptom_synonym(diarrhoea, loose_stools).
symptom_synonym(diarrhoea, loose_motions).
symptom_synonym(haemoptysis, coughing_up_blood).
symptom_synonym(haematuria, blood_in_urine).
symptom_synonym(melaena, dark_tarry_stool).
symptom_synonym(syncope, fainting).
symptom_synonym(syncope, blackout).
symptom_synonym(seizure, fit).
symptom_synonym(seizure, convulsion).
symptom_synonym(oedema, swelling).
symptom_synonym(fatigue, tiredness).
symptom_synonym(fatigue, lethargy).
symptom_synonym(fever, pyrexia).
symptom_synonym(fever, high_temperature).
symptom_synonym(tachycardia, fast_heart_rate).
symptom_synonym(bradycardia, slow_heart_rate).
symptom_synonym(dysphagia, difficulty_swallowing).
symptom_synonym(diplopia, double_vision).
symptom_synonym(pruritus, itching).
symptom_synonym(erythema, redness).
symptom_synonym(urticaria, hives).
symptom_synonym(steatorrhoea, fatty_stools).
symptom_synonym(polyuria, passing_too_much_urine).
symptom_synonym(polydipsia, excessive_thirst).
symptom_synonym(haematemesis, vomiting_blood).
symptom_synonym(epistaxis, nosebleed).
symptom_synonym(dyspepsia, indigestion).
symptom_synonym(metrorrhagia, irregular_vaginal_bleeding).
symptom_synonym(dysuria, pain_on_urination).
symptom_synonym(oliguria, reduced_urine_output).
symptom_synonym(anuria, no_urine_output).
symptom_synonym(malaise, generally_unwell).
symptom_synonym(anorexia, loss_of_appetite).
symptom_synonym(cachexia, weight_loss_with_muscle_wasting).
symptom_synonym(diaphoresis, excessive_sweating).
symptom_synonym(rigors, shaking_chills).
symptom_synonym(photophobia, light_sensitivity).
symptom_synonym(phonophobia, sound_sensitivity).
symptom_synonym(paraesthesia, pins_and_needles).
symptom_synonym(paraesthesia, tingling).
symptom_synonym(claudication, calf_pain_on_walking).
symptom_synonym(angina, exertional_chest_pain).

% =========================================================
% INVESTIGATION RECOMMENDATIONS
% investigation(Disease, Test, Priority, Rationale)
% Priority: urgent (within 1h), same_day, routine
% =========================================================

investigation(pulmonary_embolism, ctpa, urgent, 'CT pulmonary angiography is definitive investigation for PE').
investigation(pulmonary_embolism, d_dimer, urgent, 'High sensitivity but low specificity; negative d-dimer rules out PE in low-pre-test probability').
investigation(pulmonary_embolism, ecg, urgent, 'Sinus tachycardia most common; S1Q3T3 pattern in massive PE').
investigation(pulmonary_embolism, echo, urgent, 'RV strain in massive PE; guides decision for thrombolysis').
investigation(myocardial_infarction, ecg, urgent, 'ST elevation or new LBBB mandates immediate reperfusion therapy').
investigation(myocardial_infarction, troponin, urgent, 'High-sensitivity troponin at 0 and 3 hours; rising pattern with symptoms confirms NSTEMI').
investigation(myocardial_infarction, echo, same_day, 'Assess wall motion abnormality, ejection fraction, and complications').
investigation(subarachnoid_haemorrhage, ct_head, urgent, 'Non-contrast CT head; sensitivity ~95% in first 12 hours').
investigation(subarachnoid_haemorrhage, lumbar_puncture, urgent, 'Xanthochromia on CSF spectrophotometry if CT negative; perform >12 hours after headache onset').
investigation(subarachnoid_haemorrhage, ct_angiography, urgent, 'Identifies berry aneurysm or AVM as cause; guides intervention').
investigation(meningitis, lumbar_puncture, urgent, 'CSF analysis for cells, protein, glucose, culture, and PCR; do not delay antibiotics for LP if CT required first').
investigation(meningitis, ct_head, urgent, 'Required before LP if papilloedema, focal neurology, or reduced consciousness').
investigation(meningitis, blood_culture, urgent, 'Take before antibiotics; positive in ~50% of bacterial meningitis').
investigation(sepsis, blood_culture, urgent, 'Minimum two sets from different sites before antibiotics; do not delay treatment').
investigation(sepsis, lactate, urgent, 'Lactate >2 mmol/L indicates tissue hypoperfusion; >4 mmol/L defines septic shock').
investigation(sepsis, urine_culture, urgent, 'Urinary source common; send MC&S immediately').
investigation(diabetic_ketoacidosis, blood_gas, urgent, 'Confirms metabolic acidosis; pH, bicarbonate, base excess, PCO2').
investigation(diabetic_ketoacidosis, blood_ketones, urgent, 'Bedside ketone measurement >3 mmol/L confirms DKA').
investigation(diabetic_ketoacidosis, urea_electrolytes, urgent, 'Potassium critical before starting insulin; sodium corrected for glucose').
investigation(acute_kidney_injury, urea_electrolytes, urgent, 'Potassium, creatinine, urea; assess severity and guide management').
investigation(acute_kidney_injury, urinalysis, urgent, 'Dipstick and microscopy; casts suggest intrinsic renal disease').
investigation(acute_kidney_injury, renal_ultrasound, same_day, 'Excludes obstruction as post-renal cause; bilateral hydronephrosis requires urgent urology').
investigation(hyperkalaemia, ecg, urgent, 'Peaked T waves, wide QRS, sine wave pattern; treat immediately if ECG changes').
investigation(atrial_fibrillation, ecg, urgent, 'Confirms diagnosis; assess rate; look for ischaemia and pre-excitation').
investigation(atrial_fibrillation, echo, same_day, 'Assess structural heart disease, left atrial size, LV function, valve disease').
investigation(atrial_fibrillation, thyroid_function, same_day, 'Hyperthyroidism is a reversible cause of AF; always check TFTs').
investigation(malaria, thick_thin_blood_film, urgent, 'Repeat every 12-24 hours for 3 sets if initial negative; speciation and parasitaemia count essential').
investigation(malaria, rapid_antigen_test, urgent, 'Fast bedside test but cannot replace films; false negatives occur at low parasitaemia').
investigation(malaria, full_blood_count, urgent, 'Thrombocytopaenia common; anaemia in severe malaria; look for haemolysis').
investigation(preeclampsia, urine_protein_creatinine_ratio, urgent, 'Quantifies proteinuria; PCR >=30 mg/mmol confirms significant proteinuria').
investigation(preeclampsia, full_blood_count, urgent, 'Thrombocytopaenia in HELLP syndrome; monitor for haemolysis').
investigation(preeclampsia, liver_function_tests, urgent, 'Elevated transaminases in HELLP syndrome and severe preeclampsia').
investigation(cauda_equina_syndrome, mri_spine, urgent, 'Emergency MRI lumbosacral spine; must be performed same day for surgical planning').
investigation(aortic_dissection, ct_aorta, urgent, 'CT angiography of chest, abdomen, and pelvis identifies extent of dissection').
investigation(aortic_dissection, ecg, urgent, 'Exclude STEMI which would mandate thrombolysis that is contraindicated in dissection').
investigation(aortic_dissection, chest_xray, urgent, 'Widened mediastinum in Type A dissection; not diagnostic alone').

% =========================================================
% SCORING SYSTEMS
% scoring_system(Name, Disease, Variables, MaxScore, Interpretation)
% =========================================================

scoring_system(wells_dvt, deep_vein_thrombosis,
    [active_cancer(1), paralysis_or_immobility(1), bedridden_3_days(1),
     localised_tenderness(1), entire_leg_swollen(1), calf_swelling_3cm(1),
     pitting_oedema(1), collateral_veins(1), previous_dvt(1),
     alternative_diagnosis_as_likely(-2)],
    9, 'Score >=2 high probability; Score <2 low probability — D-dimer if low').

scoring_system(wells_pe, pulmonary_embolism,
    [clinical_signs_dvt(3), no_alternative_diagnosis(3), heart_rate_over_100(1.5),
     immobilisation_or_surgery_4weeks(1.5), previous_dvt_or_pe(1.5),
     haemoptysis(1), malignancy(1)],
    12.5, 'Score >4 PE likely — CTPA; Score <=4 PE unlikely — D-dimer first').

scoring_system(curb65, pneumonia,
    [confusion(1), urea_over_7(1), respiratory_rate_over_30(1),
     sbp_under_90_or_dbp_under_60(1), age_65_or_over(1)],
    5, 'Score 0-1 low risk — outpatient; 2 intermediate — consider admit; >=3 severe — hospital admission and consider ICU').

scoring_system(glasgow_coma_scale, consciousness,
    [eye_opening_1_to_4, verbal_response_1_to_5, motor_response_1_to_6],
    15, 'GCS <=8 severe brain injury — intubation threshold; GCS 9-12 moderate; 13-15 minor').

scoring_system(chads2vasc, atrial_fibrillation_stroke_risk,
    [congestive_heart_failure(1), hypertension(1), age_75_or_over(2),
     diabetes(1), prior_stroke_or_tia(2), vascular_disease(1),
     age_65_to_74(1), female_sex(1)],
    9, 'Score >=2 in males or >=3 in females — anticoagulation recommended; 0 in male low risk; 1 in male — consider anticoagulation').

scoring_system(hasbled, atrial_fibrillation_bleeding_risk,
    [hypertension(1), renal_or_liver_disease(1), stroke_history(1),
     prior_major_bleeding(1), labile_inr(1), elderly_over_65(1),
     drugs_or_alcohol(1)],
    9, 'Score >=3 high bleeding risk — does not preclude anticoagulation; modify reversible risk factors').

scoring_system(rockall_upper_gi_bleed, peptic_ulcer_bleeding,
    [age_under_60(0), age_60_to_79(1), age_over_80(2),
     no_shock(0), tachycardia_only(1), hypotension(2),
     no_comorbidity(0), ischaemic_heart_disease_or_ccf(2), renal_hepatic_metastatic(3)],
    11, 'Pre-endoscopy score >=5 high risk for rebleeding or death; score 0 very low risk — consider early discharge').

scoring_system(bishop_score, labour_induction_cervical_ripeness,
    [dilatation_0(0), dilatation_1_to_2(1), dilatation_3_to_4(2), dilatation_5_plus(3),
     effacement_0_to_30(0), effacement_40_to_50(1), effacement_60_to_70(2), effacement_80_plus(3),
     station_minus3(0), station_minus2(1), station_minus1_to_0(2), station_plus1_plus2(3),
     consistency_firm(0), consistency_medium(1), consistency_soft(2),
     position_posterior(0), position_mid(1), position_anterior(2)],
    13, 'Score >=8 favourable cervix — induction likely successful; <6 consider cervical ripening agent first').

% =========================================================
% PAEDIATRIC AGE-SPECIFIC VITAL SIGN NORMS
% paediatric_vital(AgeGroup, Parameter, NormalMin, NormalMax, Unit)
% =========================================================

paediatric_vital(neonate, heart_rate, 100, 160, bpm).
paediatric_vital(neonate, respiratory_rate, 30, 60, breaths_per_min).
paediatric_vital(neonate, sbp, 60, 90, mmHg).
paediatric_vital(neonate, temperature_c, 36.5, 37.5, degrees_celsius).

paediatric_vital(infant_1_to_12_months, heart_rate, 100, 160, bpm).
paediatric_vital(infant_1_to_12_months, respiratory_rate, 25, 50, breaths_per_min).
paediatric_vital(infant_1_to_12_months, sbp, 70, 100, mmHg).

paediatric_vital(toddler_1_to_2_years, heart_rate, 90, 150, bpm).
paediatric_vital(toddler_1_to_2_years, respiratory_rate, 20, 40, breaths_per_min).
paediatric_vital(toddler_1_to_2_years, sbp, 80, 110, mmHg).

paediatric_vital(child_3_to_5_years, heart_rate, 80, 140, bpm).
paediatric_vital(child_3_to_5_years, respiratory_rate, 20, 30, breaths_per_min).
paediatric_vital(child_3_to_5_years, sbp, 80, 110, mmHg).

paediatric_vital(child_6_to_12_years, heart_rate, 70, 120, bpm).
paediatric_vital(child_6_to_12_years, respiratory_rate, 15, 25, breaths_per_min).
paediatric_vital(child_6_to_12_years, sbp, 85, 120, mmHg).

paediatric_vital(adolescent_12_to_18_years, heart_rate, 60, 100, bpm).
paediatric_vital(adolescent_12_to_18_years, respiratory_rate, 12, 20, breaths_per_min).
paediatric_vital(adolescent_12_to_18_years, sbp, 90, 130, mmHg).

% =========================================================
% PREGNANCY SAFETY CATEGORIES
% drug_pregnancy_safety(DrugName, Category, Notes)
% A=safe, B=probably_safe, C=caution, D=risk_evidence, X=contraindicated
% =========================================================

drug_pregnancy_safety('Paracetamol', b, 'Preferred analgesic/antipyretic in pregnancy; use lowest effective dose for shortest duration').
drug_pregnancy_safety('Ibuprofen', d_third_trimester, 'Avoid after 20 weeks; prostaglandin inhibition causes premature ductus closure and fetal renal impairment').
drug_pregnancy_safety('Aspirin', b_low_dose, 'Low-dose aspirin (75-150mg) used for preeclampsia prevention in high-risk women; full-dose NSAIDs contraindicated third trimester').
drug_pregnancy_safety('Amoxicillin', b, 'Considered safe throughout pregnancy; monitor for candidiasis').
drug_pregnancy_safety('Co-amoxiclav', b, 'Possible risk of neonatal necrotising enterocolitis if given preterm pre-labour rupture of membranes; otherwise generally safe').
drug_pregnancy_safety('Metronidazole', b, 'Safe in second and third trimester; avoid high-dose regimens in first trimester').
drug_pregnancy_safety('Nitrofurantoin', b_avoid_term, 'Safe first and second trimester for UTI; avoid at term — risk of haemolytic anaemia in neonate').
drug_pregnancy_safety('Warfarin', x_first_second_trimester, 'Teratogen (warfarin embryopathy in first trimester); use LMWH throughout pregnancy; warfarin permissible in some heart valve indications').
drug_pregnancy_safety('ACE inhibitors', d, 'Contraindicated from second trimester; fetal renal dysgenesis, oligohydramnios, skull ossification defects').
drug_pregnancy_safety('Metformin', b, 'Used in gestational diabetes and polycystic ovary syndrome; crosses placenta but no teratogenicity shown').
drug_pregnancy_safety('Insulin', a, 'Drug of choice for glycaemic control in pregnancy; does not cross placenta').
drug_pregnancy_safety('Levothyroxine', a, 'Essential in hypothyroidism; dose often needs increasing in pregnancy; safe throughout').
drug_pregnancy_safety('Carbimazole', c, 'Preferred antithyroid drug from second trimester; propylthiouracil preferred first trimester; both cross placenta').
drug_pregnancy_safety('Propylthiouracil', b_first_trimester, 'Preferred in first trimester; hepatotoxicity risk limits long-term use; switch to carbimazole after first trimester').
drug_pregnancy_safety('Heparin_LMWH', b, 'Does not cross placenta; safe throughout pregnancy; preferred anticoagulant').
drug_pregnancy_safety('Fluconazole', d, 'Single low-dose probably safe; prolonged or high doses associated with fetal cardiac malformations; avoid prolonged courses').
drug_pregnancy_safety('Sodium valproate', x, 'Teratogen — neural tube defects, skeletal abnormalities, autism, developmental delay; absolutely contraindicated without specific counselling and Pregnancy Prevention Programme').
drug_pregnancy_safety('Lamotrigine', c, 'Relatively safer antiepileptic; dose may need increasing in pregnancy due to altered pharmacokinetics; folate supplementation essential').
drug_pregnancy_safety('Sertraline', c, 'Most evidence for safety among SSRIs; neonatal adaptation syndrome with third-trimester use; persistent pulmonary hypertension risk low').
drug_pregnancy_safety('Lithium', d, 'Ebstein anomaly (tricuspid valve); risk lower than historically stated but still requires fetal cardiac scan; use alternatives where possible').

% =========================================================
% TRIAGE ADDITIONAL RULES
% =========================================================

% Resuscitation-level red flags from extended rules
triage_extended(resuscitation) :-
    red_flag(septic_shock).
triage_extended(resuscitation) :-
    red_flag(severe_hyperkalaemia),
    red_flag(hyperkalaemia_ecg_changes).
triage_extended(resuscitation) :-
    red_flag(massive_pph).
triage_extended(resuscitation) :-
    red_flag(eclampsia_seizure).
triage_extended(resuscitation) :-
    red_flag(amniotic_fluid_embolism_sign).

triage_extended(emergency) :-
    red_flag(dka_signs).
triage_extended(emergency) :-
    red_flag(adrenal_crisis_sign).
triage_extended(emergency) :-
    red_flag(thyroid_storm_sign).
triage_extended(emergency) :-
    red_flag(limb_ischaemia_acute).
triage_extended(emergency) :-
    red_flag(cauda_equina_emergency).
triage_extended(emergency) :-
    red_flag(neutropenic_sepsis).
triage_extended(emergency) :-
    red_flag(spinal_cord_compression_cancer).
triage_extended(emergency) :-
    red_flag(necrotising_fasciitis_sign).
triage_extended(emergency) :-
    red_flag(epiglottitis_signs).
triage_extended(emergency) :-
    red_flag(orbital_cellulitis_sign).
triage_extended(emergency) :-
    red_flag(acute_visual_loss_sudden).
triage_extended(emergency) :-
    red_flag(giant_cell_arteritis_sign).
triage_extended(emergency) :-
    red_flag(severe_preeclampsia_signs).
triage_extended(emergency) :-
    red_flag(cord_prolapse_sign).
triage_extended(emergency) :-
    red_flag(compartment_syndrome_sign).
triage_extended(emergency) :-
    red_flag(tamponade_triad).
triage_extended(emergency) :-
    red_flag(acute_left_ventricular_failure).
triage_extended(emergency) :-
    red_flag(meningococcaemia_rash).
triage_extended(emergency) :-
    red_flag(broad_complex_tachycardia).

triage_extended(urgent) :-
    red_flag(severe_anaemia).
triage_extended(urgent) :-
    red_flag(critical_thrombocytopaenia).
triage_extended(urgent) :-
    red_flag(severe_hyponatraemia).
triage_extended(urgent) :-
    red_flag(hypercalcaemia_crisis).
triage_extended(urgent) :-
    red_flag(severe_metabolic_acidosis).
triage_extended(urgent) :-
    red_flag(hhs_signs).
triage_extended(urgent) :-
    red_flag(superior_vena_cava_obstruction).
triage_extended(urgent) :-
    red_flag(tumour_lysis_syndrome).
triage_extended(urgent) :-
    red_flag(wernickes_encephalopathy_sign).
triage_extended(urgent) :-
    red_flag(cerebral_venous_thrombosis_sign).
