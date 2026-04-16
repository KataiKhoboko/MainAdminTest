% =========================================================
% disease_rules.pl
% Disease Registry, Labels, and Likely Disease Rules
% =========================================================

:- dynamic has_symptom/1.
:- dynamic vital/2.
:- dynamic risk_factor/1.
:- dynamic demographic/2.

% =========================================================
% DISEASE REGISTRY
% =========================================================

% --- Respiratory ---
disease(common_cold).
disease(influenza).
disease(covid19).
disease(allergic_rhinitis).
disease(sinusitis).
disease(pharyngitis).
disease(tonsillitis).
disease(otitis_media).
disease(pneumonia).
disease(bronchitis).
disease(asthma_exacerbation).
disease(tuberculosis).
disease(whooping_cough).
disease(diphtheria).
disease(croup).
disease(epiglottitis).
disease(foreign_body_airway).
disease(acute_laryngitis).
disease(copd_exacerbation).
disease(pleural_effusion).
disease(pneumothorax).
disease(hemothorax).
disease(sarcoidosis).
disease(interstitial_lung_disease).
disease(sleep_apnea).
disease(cor_pulmonale).
disease(lung_cancer_suspect).

% --- ENT / Eyes ---
disease(conjunctivitis).
disease(epistaxis_severe).
disease(retinal_detachment).
disease(acute_angle_closure_glaucoma).
disease(uveitis).
disease(corneal_ulcer).
disease(orbital_cellulitis).
disease(dental_abscess).
disease(peritonsillar_abscess).
disease(ludwig_angina).
disease(parotitis).
disease(acoustic_neuroma).
disease(herpes_zoster_ophthalmicus).

% --- Gastrointestinal ---
disease(gastroenteritis).
disease(food_poisoning).
disease(gastritis).
disease(gerd).
disease(appendicitis).
disease(hepatitis).
disease(peptic_ulcer).
disease(ibs).
disease(crohns_disease).
disease(ulcerative_colitis).
disease(bowel_obstruction).
disease(pancreatitis).
disease(cholecystitis).
disease(liver_cirrhosis).
disease(ascites).
disease(hernia_strangulated).
disease(diverticulitis).
disease(rectal_bleeding).
disease(peritonitis).
disease(mesenteric_ischemia).
disease(norovirus).
disease(rotavirus).
disease(hemorrhoids).
disease(anal_fissure).
disease(colorectal_cancer_suspect).
disease(celiac_disease).
disease(functional_dyspepsia).
disease(small_intestine_bacterial_overgrowth).
disease(lactose_intolerance).

% --- Hepatobiliary ---
disease(cholelithiasis).
disease(cholangitis).
disease(hepatic_abscess).
disease(fatty_liver).

% --- Renal & Urological ---
disease(uti).
disease(pyelonephritis).
disease(renal_stone).
disease(renal_failure_acute).
disease(renal_failure_chronic).
disease(nephrotic_syndrome).
disease(nephritic_syndrome).
disease(prostatitis).
disease(epididymitis).
disease(testicular_torsion).
disease(prostate_cancer_suspect).

% --- Gynaecological / Obstetric ---
disease(ovarian_cyst).
disease(ectopic_pregnancy).
disease(pelvic_inflammatory_disease).
disease(endometriosis).
disease(uterine_fibroids).
disease(preeclampsia).
disease(placenta_previa).
disease(miscarriage).
disease(cervical_cancer_suspect).
disease(breast_cancer_suspect).
disease(hyperemesis_gravidarum).
disease(morning_sickness).

% --- Cardiovascular ---
disease(hypertensive_urgency).
disease(heart_failure_exacerbation).
disease(myocardial_infarction).
disease(pulmonary_embolism).
disease(dvt).
disease(aortic_dissection).
disease(aortic_aneurysm).
disease(endocarditis).
disease(pericarditis).
disease(myocarditis).
disease(atrial_fibrillation).
disease(ventricular_tachycardia).
disease(heart_block).
disease(peripheral_arterial_disease).
disease(varicose_veins).

% --- Neurological ---
disease(migraine).
disease(tension_headache).
disease(meningitis).
disease(stroke).
disease(tia).
disease(subarachnoid_hemorrhage).
disease(subdural_hematoma).
disease(encephalitis).
disease(epilepsy_seizure).
disease(bells_palsy).
disease(guillain_barre).
disease(multiple_sclerosis).
disease(parkinsons).
disease(alzheimers).
disease(vertigo).
disease(trigeminal_neuralgia).
disease(carpal_tunnel).
disease(peripheral_neuropathy).
disease(sciatica).
disease(lumbar_disc_herniation).
disease(cervical_spondylosis).
disease(delirium).
disease(dementia).

% --- Musculoskeletal ---
disease(osteoarthritis).
disease(rheumatoid_arthritis).
disease(gout).
disease(pseudogout).
disease(septic_arthritis).
disease(osteomyelitis).
disease(bone_fracture).
disease(rhabdomyolysis).
disease(fibromyalgia).
disease(polymyalgia_rheumatica).
disease(ankylosing_spondylitis).
disease(psoriatic_arthritis).
disease(reactive_arthritis).
disease(compartment_syndrome).
disease(bursitis).
disease(tendinitis).
disease(adhesive_capsulitis).
disease(rotator_cuff_tear).
disease(meniscal_tear).
disease(acl_tear).
disease(plantar_fasciitis).
disease(achilles_tendinopathy).
disease(ganglion_cyst).
disease(trigger_finger).

% --- Autoimmune / Rheumatological ---
disease(systemic_lupus).
disease(sjogrens_syndrome).
disease(scleroderma).
disease(vasculitis).
disease(giant_cell_arteritis).
disease(kawasaki_disease).

% --- Endocrine / Metabolic ---
disease(diabetes_hyperglycemia).
disease(hypoglycemia).
disease(hyperthyroidism).
disease(hypothyroidism).
disease(thyroiditis).
disease(addisons_disease).
disease(cushings_syndrome).
disease(hyperparathyroidism).
disease(hypoparathyroidism).
disease(pheochromocytoma).
disease(acromegaly).
disease(diabetes_insipidus).
disease(siadh).
disease(hypokalemia).
disease(hyperkalemia).
disease(hyponatremia).
disease(hypernatremia).
disease(hypocalcemia).
disease(hypercalcemia).
disease(metabolic_acidosis).
disease(metabolic_alkalosis).

% --- Haematological ---
disease(anemia).
disease(iron_deficiency_anemia).
disease(vitamin_b12_deficiency).
disease(folate_deficiency).
disease(leukemia_suspect).
disease(lymphoma_suspect).

% --- Infectious / Tropical ---
disease(malaria).
disease(dengue_fever).
disease(typhoid_fever).
disease(cholera).
disease(measles).
disease(mumps).
disease(chickenpox).
disease(shingles).
disease(rubella).
disease(tetanus).
disease(leptospirosis).
disease(brucellosis).
disease(schistosomiasis).
disease(leishmaniasis).
disease(trypanosomiasis).
disease(ebola_suspect).
disease(monkeypox).
disease(rabies_exposure).

% --- Dermatological ---
disease(cellulitis).
disease(allergic_reaction).
disease(anaphylaxis).
disease(urticaria_chronic).
disease(eczema).
disease(psoriasis).
disease(rosacea).
disease(acne_vulgaris).
disease(impetigo).
disease(tinea_infections).
disease(scabies).
disease(pediculosis).
disease(molluscum_contagiosum).
disease(warts).
disease(herpes_simplex).
disease(skin_cancer_suspect).
disease(alopecia).

% --- Sexual Health ---
disease(syphilis).
disease(gonorrhea).
disease(chlamydia).
disease(hiv_aids).
disease(hpv_infection).
disease(trichomoniasis).

% --- Nutritional Deficiency ---
disease(scurvy).
disease(rickets_osteomalacia).
disease(pellagra).
disease(beriberi).
disease(kwashiorkor).
disease(marasmus).
disease(dehydration).

% --- Environmental / Toxicological ---
disease(heat_stroke).
disease(heat_exhaustion).
disease(hypothermia).
disease(frostbite).
disease(altitude_sickness).
disease(carbon_monoxide_poisoning).
disease(organophosphate_poisoning).
disease(alcohol_intoxication).
disease(alcohol_withdrawal).
disease(opioid_overdose).
disease(stimulant_toxicity).
disease(serotonin_syndrome).
disease(neuroleptic_malignant_syndrome).
disease(electric_shock).
disease(drowning_near).
disease(sunburn_severe).

% --- Psychiatric ---
disease(panic_attack).
disease(depression).
disease(anxiety_disorder).
disease(bipolar_disorder).
disease(schizophrenia).
disease(ptsd).
disease(ocd).
disease(eating_disorder).
disease(substance_use_disorder).
disease(insomnia_disorder).
disease(attention_deficit_disorder).
disease(acute_psychosis).
disease(burnout_syndrome).
disease(chronic_fatigue_syndrome).

% --- Oncological ---
disease(breast_cancer_suspect).
disease(prostate_cancer_suspect).

% =========================================================
% DISEASE LABELS
% =========================================================

disease_label(common_cold, 'Common Cold').
disease_label(influenza, 'Influenza (Flu)').
disease_label(covid19, 'COVID-19 (Possible)').
disease_label(allergic_rhinitis, 'Allergic Rhinitis').
disease_label(sinusitis, 'Sinusitis').
disease_label(pharyngitis, 'Pharyngitis').
disease_label(tonsillitis, 'Tonsillitis').
disease_label(otitis_media, 'Otitis Media').
disease_label(conjunctivitis, 'Conjunctivitis').
disease_label(pneumonia, 'Pneumonia (Possible)').
disease_label(bronchitis, 'Acute Bronchitis').
disease_label(asthma_exacerbation, 'Asthma Exacerbation').
disease_label(tuberculosis, 'Tuberculosis (Possible)').
disease_label(gastroenteritis, 'Gastroenteritis').
disease_label(food_poisoning, 'Food Poisoning (Possible)').
disease_label(gastritis, 'Gastritis').
disease_label(gerd, 'GERD / Acid Reflux').
disease_label(appendicitis, 'Appendicitis (Possible)').
disease_label(hepatitis, 'Hepatitis (Possible)').
disease_label(uti, 'Urinary Tract Infection (UTI)').
disease_label(pyelonephritis, 'Kidney Infection / Pyelonephritis').
disease_label(renal_stone, 'Renal Stone / Kidney Stone').
disease_label(migraine, 'Migraine').
disease_label(tension_headache, 'Tension Headache').
disease_label(meningitis, 'Meningitis (Red Flag)').
disease_label(cellulitis, 'Cellulitis / Skin Infection').
disease_label(allergic_reaction, 'Allergic Reaction').
disease_label(anaphylaxis, 'Anaphylaxis (Red Flag)').
disease_label(malaria, 'Malaria (Possible)').
disease_label(diabetes_hyperglycemia, 'Diabetes / Hyperglycemia (Possible)').
disease_label(dehydration, 'Dehydration').
disease_label(anemia, 'Anaemia (Possible)').
disease_label(hypertensive_urgency, 'Hypertensive Urgency (Possible)').
disease_label(heart_failure_exacerbation, 'Heart Failure Exacerbation').
disease_label(myocardial_infarction, 'Myocardial Infarction (Possible)').
disease_label(pulmonary_embolism, 'Pulmonary Embolism (Possible)').
disease_label(panic_attack, 'Panic Attack').
disease_label(depression, 'Depression (Possible)').
disease_label(hyperthyroidism, 'Hyperthyroidism (Possible)').
disease_label(hypothyroidism, 'Hypothyroidism (Possible)').
disease_label(dengue_fever, 'Dengue Fever (Possible)').
disease_label(typhoid_fever, 'Typhoid Fever (Possible)').
disease_label(cholera, 'Cholera (Possible)').
disease_label(measles, 'Measles (Possible)').
disease_label(mumps, 'Mumps (Possible)').
disease_label(chickenpox, 'Chickenpox / Varicella').
disease_label(shingles, 'Shingles / Herpes Zoster').
disease_label(rubella, 'Rubella (Possible)').
disease_label(whooping_cough, 'Whooping Cough / Pertussis').
disease_label(diphtheria, 'Diphtheria (Possible)').
disease_label(rabies_exposure, 'Rabies Exposure (Urgent)').
disease_label(tetanus, 'Tetanus (Possible)').
disease_label(leptospirosis, 'Leptospirosis (Possible)').
disease_label(brucellosis, 'Brucellosis (Possible)').
disease_label(schistosomiasis, 'Schistosomiasis (Possible)').
disease_label(leishmaniasis, 'Leishmaniasis (Possible)').
disease_label(trypanosomiasis, 'Trypanosomiasis / Sleeping Sickness').
disease_label(ebola_suspect, 'Viral Haemorrhagic Fever / Ebola Suspect (Red Flag)').
disease_label(monkeypox, 'Mpox / Monkeypox (Possible)').
disease_label(norovirus, 'Norovirus Gastroenteritis').
disease_label(rotavirus, 'Rotavirus Gastroenteritis').
disease_label(peptic_ulcer, 'Peptic Ulcer Disease').
disease_label(ibs, 'Irritable Bowel Syndrome (IBS)').
disease_label(crohns_disease, 'Crohn\'s Disease (Possible)').
disease_label(ulcerative_colitis, 'Ulcerative Colitis (Possible)').
disease_label(bowel_obstruction, 'Bowel Obstruction (Possible)').
disease_label(pancreatitis, 'Pancreatitis (Possible)').
disease_label(cholecystitis, 'Cholecystitis / Gallbladder Inflammation').
disease_label(liver_cirrhosis, 'Liver Cirrhosis (Possible)').
disease_label(ascites, 'Ascites').
disease_label(hernia_strangulated, 'Strangulated Hernia (Red Flag)').
disease_label(diverticulitis, 'Diverticulitis').
disease_label(rectal_bleeding, 'Rectal Bleeding (Investigate)').
disease_label(peritonitis, 'Peritonitis (Red Flag)').
disease_label(mesenteric_ischemia, 'Mesenteric Ischaemia (Red Flag)').
disease_label(stroke, 'Stroke (Red Flag)').
disease_label(tia, 'Transient Ischaemic Attack (TIA)').
disease_label(subarachnoid_hemorrhage, 'Subarachnoid Haemorrhage (Red Flag)').
disease_label(subdural_hematoma, 'Subdural Haematoma (Possible)').
disease_label(encephalitis, 'Encephalitis (Possible)').
disease_label(epilepsy_seizure, 'Epileptic Seizure').
disease_label(bells_palsy, 'Bell\'s Palsy').
disease_label(guillain_barre, 'Guillain-Barré Syndrome (Possible)').
disease_label(multiple_sclerosis, 'Multiple Sclerosis (Possible)').
disease_label(parkinsons, 'Parkinson\'s Disease (Possible)').
disease_label(alzheimers, 'Alzheimer\'s / Dementia (Possible)').
disease_label(vertigo, 'Vertigo / Labyrinthitis').
disease_label(trigeminal_neuralgia, 'Trigeminal Neuralgia').
disease_label(carpal_tunnel, 'Carpal Tunnel Syndrome').
disease_label(peripheral_neuropathy, 'Peripheral Neuropathy').
disease_label(sciatica, 'Sciatica').
disease_label(lumbar_disc_herniation, 'Lumbar Disc Herniation').
disease_label(cervical_spondylosis, 'Cervical Spondylosis').
disease_label(osteoarthritis, 'Osteoarthritis').
disease_label(rheumatoid_arthritis, 'Rheumatoid Arthritis (Possible)').
disease_label(gout, 'Gout').
disease_label(pseudogout, 'Pseudogout').
disease_label(septic_arthritis, 'Septic Arthritis (Possible)').
disease_label(osteomyelitis, 'Osteomyelitis (Possible)').
disease_label(bone_fracture, 'Bone Fracture (Possible)').
disease_label(rhabdomyolysis, 'Rhabdomyolysis').
disease_label(fibromyalgia, 'Fibromyalgia').
disease_label(polymyalgia_rheumatica, 'Polymyalgia Rheumatica').
disease_label(systemic_lupus, 'Systemic Lupus Erythematosus (SLE)').
disease_label(sjogrens_syndrome, 'Sjögren\'s Syndrome (Possible)').
disease_label(scleroderma, 'Scleroderma (Possible)').
disease_label(vasculitis, 'Vasculitis (Possible)').
disease_label(giant_cell_arteritis, 'Giant Cell Arteritis (Possible)').
disease_label(kawasaki_disease, 'Kawasaki Disease (Possible)').
disease_label(reactive_arthritis, 'Reactive Arthritis').
disease_label(ankylosing_spondylitis, 'Ankylosing Spondylitis (Possible)').
disease_label(psoriatic_arthritis, 'Psoriatic Arthritis (Possible)').
disease_label(dvt, 'Deep Vein Thrombosis (DVT)').
disease_label(varicose_veins, 'Varicose Veins').
disease_label(peripheral_arterial_disease, 'Peripheral Arterial Disease').
disease_label(aortic_dissection, 'Aortic Dissection (Red Flag)').
disease_label(aortic_aneurysm, 'Aortic Aneurysm (Possible)').
disease_label(endocarditis, 'Infective Endocarditis (Possible)').
disease_label(pericarditis, 'Pericarditis').
disease_label(myocarditis, 'Myocarditis (Possible)').
disease_label(atrial_fibrillation, 'Atrial Fibrillation').
disease_label(ventricular_tachycardia, 'Ventricular Tachycardia (Red Flag)').
disease_label(heart_block, 'Heart Block (Possible)').
disease_label(hypokalemia, 'Hypokalaemia').
disease_label(hyperkalemia, 'Hyperkalaemia (Possible)').
disease_label(hyponatremia, 'Hyponatraemia').
disease_label(hypernatremia, 'Hypernatraemia').
disease_label(hypocalcemia, 'Hypocalcaemia').
disease_label(hypercalcemia, 'Hypercalcaemia').
disease_label(hypoglycemia, 'Hypoglycaemia').
disease_label(addisons_disease, 'Addison\'s Disease (Possible)').
disease_label(cushings_syndrome, 'Cushing\'s Syndrome (Possible)').
disease_label(hyperparathyroidism, 'Hyperparathyroidism (Possible)').
disease_label(hypoparathyroidism, 'Hypoparathyroidism (Possible)').
disease_label(pheochromocytoma, 'Phaeochromocytoma (Possible)').
disease_label(acromegaly, 'Acromegaly (Possible)').
disease_label(diabetes_insipidus, 'Diabetes Insipidus (Possible)').
disease_label(siadh, 'SIADH (Possible)').
disease_label(renal_failure_acute, 'Acute Kidney Injury (AKI)').
disease_label(renal_failure_chronic, 'Chronic Kidney Disease (CKD)').
disease_label(nephrotic_syndrome, 'Nephrotic Syndrome').
disease_label(nephritic_syndrome, 'Nephritic Syndrome').
disease_label(prostatitis, 'Prostatitis').
disease_label(epididymitis, 'Epididymitis').
disease_label(testicular_torsion, 'Testicular Torsion (Red Flag)').
disease_label(ovarian_cyst, 'Ovarian Cyst').
disease_label(ectopic_pregnancy, 'Ectopic Pregnancy (Red Flag)').
disease_label(pelvic_inflammatory_disease, 'Pelvic Inflammatory Disease (PID)').
disease_label(endometriosis, 'Endometriosis (Possible)').
disease_label(uterine_fibroids, 'Uterine Fibroids').
disease_label(preeclampsia, 'Pre-eclampsia (Red Flag)').
disease_label(placenta_previa, 'Placenta Praevia (Red Flag)').
disease_label(miscarriage, 'Threatened / Actual Miscarriage').
disease_label(cervical_cancer_suspect, 'Cervical Cancer (Investigate)').
disease_label(breast_cancer_suspect, 'Breast Cancer (Investigate)').
disease_label(lung_cancer_suspect, 'Lung Cancer (Investigate)').
disease_label(colorectal_cancer_suspect, 'Colorectal Cancer (Investigate)').
disease_label(lymphoma_suspect, 'Lymphoma (Investigate)').
disease_label(leukemia_suspect, 'Leukaemia (Investigate)').
disease_label(prostate_cancer_suspect, 'Prostate Cancer (Investigate)').
disease_label(skin_cancer_suspect, 'Skin Cancer / Melanoma (Investigate)').
disease_label(copd_exacerbation, 'COPD Exacerbation').
disease_label(pleural_effusion, 'Pleural Effusion').
disease_label(pneumothorax, 'Pneumothorax (Possible)').
disease_label(hemothorax, 'Haemothorax').
disease_label(sarcoidosis, 'Sarcoidosis (Possible)').
disease_label(interstitial_lung_disease, 'Interstitial Lung Disease').
disease_label(sleep_apnea, 'Obstructive Sleep Apnoea').
disease_label(cor_pulmonale, 'Cor Pulmonale').
disease_label(croup, 'Croup (Laryngotracheobronchitis)').
disease_label(epiglottitis, 'Epiglottitis (Red Flag)').
disease_label(foreign_body_airway, 'Foreign Body in Airway (Red Flag)').
disease_label(acute_laryngitis, 'Acute Laryngitis').
disease_label(epistaxis_severe, 'Severe Epistaxis').
disease_label(retinal_detachment, 'Retinal Detachment (Urgent)').
disease_label(acute_angle_closure_glaucoma, 'Acute Angle-Closure Glaucoma (Red Flag)').
disease_label(uveitis, 'Uveitis').
disease_label(corneal_ulcer, 'Corneal Ulcer').
disease_label(orbital_cellulitis, 'Orbital Cellulitis (Red Flag)').
disease_label(dental_abscess, 'Dental Abscess').
disease_label(peritonsillar_abscess, 'Peritonsillar Abscess').
disease_label(ludwig_angina, 'Ludwig\'s Angina (Red Flag)').
disease_label(parotitis, 'Parotitis').
disease_label(thyroiditis, 'Thyroiditis').
disease_label(hyperemesis_gravidarum, 'Hyperemesis Gravidarum').
disease_label(morning_sickness, 'Morning Sickness').
disease_label(iron_deficiency_anemia, 'Iron Deficiency Anaemia').
disease_label(vitamin_b12_deficiency, 'Vitamin B12 Deficiency').
disease_label(folate_deficiency, 'Folate Deficiency').
disease_label(scurvy, 'Scurvy (Vitamin C Deficiency)').
disease_label(rickets_osteomalacia, 'Rickets / Osteomalacia').
disease_label(pellagra, 'Pellagra (Vitamin B3 Deficiency)').
disease_label(beriberi, 'Beriberi (Vitamin B1 Deficiency)').
disease_label(kwashiorkor, 'Kwashiorkor (Protein Deficiency)').
disease_label(marasmus, 'Marasmus (Severe Malnutrition)').
disease_label(heat_stroke, 'Heat Stroke (Red Flag)').
disease_label(heat_exhaustion, 'Heat Exhaustion').
disease_label(hypothermia, 'Hypothermia').
disease_label(frostbite, 'Frostbite').
disease_label(altitude_sickness, 'Altitude Sickness').
disease_label(carbon_monoxide_poisoning, 'Carbon Monoxide Poisoning (Red Flag)').
disease_label(organophosphate_poisoning, 'Organophosphate Poisoning (Red Flag)').
disease_label(alcohol_intoxication, 'Acute Alcohol Intoxication').
disease_label(alcohol_withdrawal, 'Alcohol Withdrawal').
disease_label(opioid_overdose, 'Opioid Overdose (Red Flag)').
disease_label(stimulant_toxicity, 'Stimulant Toxicity').
disease_label(serotonin_syndrome, 'Serotonin Syndrome (Red Flag)').
disease_label(neuroleptic_malignant_syndrome, 'Neuroleptic Malignant Syndrome (Red Flag)').
disease_label(anxiety_disorder, 'Anxiety Disorder').
disease_label(bipolar_disorder, 'Bipolar Disorder (Possible)').
disease_label(schizophrenia, 'Schizophrenia (Possible)').
disease_label(ptsd, 'Post-Traumatic Stress Disorder (PTSD)').
disease_label(ocd, 'Obsessive-Compulsive Disorder').
disease_label(eating_disorder, 'Eating Disorder (Possible)').
disease_label(substance_use_disorder, 'Substance Use Disorder').
disease_label(insomnia_disorder, 'Insomnia Disorder').
disease_label(attention_deficit_disorder, 'ADHD (Possible)').
disease_label(acute_psychosis, 'Acute Psychosis').
disease_label(delirium, 'Delirium').
disease_label(dementia, 'Dementia (Possible)').
disease_label(burnout_syndrome, 'Burnout Syndrome').
disease_label(chronic_fatigue_syndrome, 'Chronic Fatigue Syndrome / ME').
disease_label(celiac_disease, 'Coeliac Disease (Possible)').
disease_label(lactose_intolerance, 'Lactose Intolerance').
disease_label(small_intestine_bacterial_overgrowth, 'SIBO').
disease_label(hemorrhoids, 'Haemorrhoids').
disease_label(anal_fissure, 'Anal Fissure').
disease_label(adhesive_capsulitis, 'Frozen Shoulder').
disease_label(rotator_cuff_tear, 'Rotator Cuff Tear').
disease_label(meniscal_tear, 'Meniscal Tear').
disease_label(acl_tear, 'ACL Tear').
disease_label(plantar_fasciitis, 'Plantar Fasciitis').
disease_label(achilles_tendinopathy, 'Achilles Tendinopathy').
disease_label(compartment_syndrome, 'Compartment Syndrome (Red Flag)').
disease_label(bursitis, 'Bursitis').
disease_label(tendinitis, 'Tendinitis').
disease_label(ganglion_cyst, 'Ganglion Cyst').
disease_label(trigger_finger, 'Trigger Finger').
disease_label(urticaria_chronic, 'Chronic Urticaria').
disease_label(eczema, 'Eczema / Atopic Dermatitis').
disease_label(psoriasis, 'Psoriasis').
disease_label(rosacea, 'Rosacea').
disease_label(acne_vulgaris, 'Acne Vulgaris').
disease_label(impetigo, 'Impetigo').
disease_label(tinea_infections, 'Tinea / Ringworm / Fungal Skin Infection').
disease_label(scabies, 'Scabies').
disease_label(pediculosis, 'Pediculosis / Head Lice').
disease_label(molluscum_contagiosum, 'Molluscum Contagiosum').
disease_label(warts, 'Viral Warts / Verruca').
disease_label(herpes_simplex, 'Herpes Simplex Infection').
disease_label(herpes_zoster_ophthalmicus, 'Herpes Zoster Ophthalmicus (Urgent)').
disease_label(syphilis, 'Syphilis (Possible)').
disease_label(gonorrhea, 'Gonorrhoea (Possible)').
disease_label(chlamydia, 'Chlamydia (Possible)').
disease_label(hiv_aids, 'HIV / AIDS (Possible)').
disease_label(hpv_infection, 'HPV Infection (Possible)').
disease_label(trichomoniasis, 'Trichomoniasis (Possible)').
disease_label(cholelithiasis, 'Cholelithiasis / Gallstones').
disease_label(cholangitis, 'Cholangitis (Red Flag)').
disease_label(hepatic_abscess, 'Hepatic Abscess').
disease_label(fatty_liver, 'Fatty Liver Disease (NAFLD)').
disease_label(metabolic_acidosis, 'Metabolic Acidosis').
disease_label(metabolic_alkalosis, 'Metabolic Alkalosis').
disease_label(acoustic_neuroma, 'Acoustic Neuroma (Possible)').
disease_label(alopecia, 'Alopecia').
disease_label(functional_dyspepsia, 'Functional Dyspepsia').
disease_label(sunburn_severe, 'Severe Sunburn').
disease_label(electric_shock, 'Electric Shock').
disease_label(drowning_near, 'Near-Drowning').

% =========================================================
% LIKELY DISEASE RULES
% =========================================================

% --- Respiratory ---
likely_disease(common_cold) :-
    has_symptom(cough),
    (has_symptom(runny_nose) ; has_symptom(sore_throat)),
    \+ has_symptom(shortness_of_breath),
    \+ has_symptom(fever).

likely_disease(influenza) :-
    has_symptom(fever),
    has_symptom(body_aches),
    (has_symptom(cough) ; has_symptom(fatigue) ; has_symptom(headache)).

likely_disease(covid19) :-
    has_symptom(cough),
    (has_symptom(fever) ; has_symptom(loss_of_taste_smell) ; has_symptom(shortness_of_breath)).

likely_disease(allergic_rhinitis) :-
    has_symptom(runny_nose),
    has_symptom(eye_irritation),
    \+ has_symptom(fever).

likely_disease(sinusitis) :-
    has_symptom(headache),
    has_symptom(runny_nose),
    has_symptom(facial_pain).

likely_disease(pharyngitis) :-
    has_symptom(sore_throat),
    (has_symptom(fever) ; has_symptom(headache)),
    \+ has_symptom(runny_nose).

likely_disease(tonsillitis) :-
    has_symptom(sore_throat),
    has_symptom(fever),
    has_symptom(swollen_tonsils).

likely_disease(pneumonia) :-
    has_symptom(cough),
    has_symptom(fever),
    has_symptom(shortness_of_breath).

likely_disease(bronchitis) :-
    has_symptom(cough),
    (has_symptom(chest_discomfort) ; has_symptom(fatigue)),
    \+ has_symptom(shortness_of_breath).

likely_disease(asthma_exacerbation) :-
    has_symptom(shortness_of_breath),
    (has_symptom(wheezing) ; has_symptom(cough)).

likely_disease(tuberculosis) :-
    has_symptom(persistent_cough),
    has_symptom(weight_loss),
    has_symptom(night_sweats).

likely_disease(whooping_cough) :-
    has_symptom(paroxysmal_cough),
    (has_symptom(whooping_sound) ; has_symptom(post_tussive_vomiting)).

likely_disease(diphtheria) :-
    has_symptom(sore_throat),
    has_symptom(grey_membrane_throat),
    (has_symptom(fever) ; has_symptom(neck_swelling)).

likely_disease(croup) :-
    has_symptom(barking_cough),
    has_symptom(stridor),
    demographic(age_group, child).

likely_disease(epiglottitis) :-
    has_symptom(drooling),
    has_symptom(stridor),
    has_symptom(sore_throat),
    has_symptom(fever).

likely_disease(foreign_body_airway) :-
    has_symptom(sudden_choking),
    has_symptom(stridor),
    \+ has_symptom(fever).

likely_disease(acute_laryngitis) :-
    has_symptom(hoarseness),
    has_symptom(sore_throat),
    \+ has_symptom(stridor).

likely_disease(copd_exacerbation) :-
    has_symptom(shortness_of_breath),
    has_symptom(increased_sputum),
    risk_factor(smoking),
    (has_symptom(wheezing) ; has_symptom(cough)).

likely_disease(pneumothorax) :-
    has_symptom(sudden_chest_pain),
    has_symptom(shortness_of_breath),
    has_symptom(decreased_breath_sounds).

likely_disease(pleural_effusion) :-
    has_symptom(shortness_of_breath),
    has_symptom(dullness_on_percussion),
    \+ has_symptom(fever).

likely_disease(sarcoidosis) :-
    has_symptom(persistent_cough),
    has_symptom(bilateral_hilar_lymphadenopathy),
    (has_symptom(fatigue) ; has_symptom(red_eyes) ; has_symptom(skin_nodules)).

likely_disease(interstitial_lung_disease) :-
    has_symptom(progressive_dyspnoea),
    has_symptom(dry_cough),
    has_symptom(bilateral_crackles).

likely_disease(sleep_apnea) :-
    has_symptom(snoring),
    has_symptom(daytime_sleepiness),
    (has_symptom(witnessed_apnea) ; has_symptom(morning_headache)).

likely_disease(lung_cancer_suspect) :-
    has_symptom(persistent_cough),
    (has_symptom(hemoptysis) ; has_symptom(weight_loss) ; has_symptom(chest_pain)),
    risk_factor(smoking).

% --- ENT / Eyes ---
likely_disease(otitis_media) :-
    has_symptom(ear_pain),
    (has_symptom(fever) ; has_symptom(hearing_loss)).

likely_disease(conjunctivitis) :-
    has_symptom(red_eyes),
    (has_symptom(eye_discharge) ; has_symptom(eye_irritation)).

likely_disease(epistaxis_severe) :-
    has_symptom(heavy_nosebleed),
    has_symptom(blood_in_throat).

likely_disease(retinal_detachment) :-
    has_symptom(flashes_of_light),
    has_symptom(floaters),
    has_symptom(curtain_vision_loss).

likely_disease(acute_angle_closure_glaucoma) :-
    has_symptom(red_eyes),
    has_symptom(severe_eye_pain),
    has_symptom(visual_halos),
    has_symptom(headache).

likely_disease(uveitis) :-
    has_symptom(red_eyes),
    has_symptom(eye_pain),
    has_symptom(photophobia),
    \+ has_symptom(eye_discharge).

likely_disease(corneal_ulcer) :-
    has_symptom(red_eyes),
    has_symptom(eye_pain),
    has_symptom(eye_discharge),
    has_symptom(contact_lens_use).

likely_disease(orbital_cellulitis) :-
    has_symptom(periorbital_swelling),
    has_symptom(fever),
    has_symptom(eye_pain),
    has_symptom(proptosis).

likely_disease(dental_abscess) :-
    has_symptom(tooth_pain),
    has_symptom(facial_swelling),
    (has_symptom(fever) ; has_symptom(gum_swelling)).

likely_disease(peritonsillar_abscess) :-
    has_symptom(severe_sore_throat),
    has_symptom(uvula_deviation),
    (has_symptom(trismus) ; has_symptom(fever) ; has_symptom(drooling)).

likely_disease(ludwig_angina) :-
    has_symptom(floor_of_mouth_swelling),
    has_symptom(trismus),
    (has_symptom(fever) ; has_symptom(stridor) ; has_symptom(drooling)).

likely_disease(parotitis) :-
    has_symptom(parotid_swelling),
    (has_symptom(fever) ; has_symptom(jaw_pain)).

likely_disease(acoustic_neuroma) :-
    has_symptom(unilateral_hearing_loss),
    has_symptom(tinnitus),
    has_symptom(dizziness).

likely_disease(herpes_zoster_ophthalmicus) :-
    has_symptom(unilateral_vesicular_rash),
    has_symptom(forehead_rash),
    has_symptom(red_eyes).

% --- Gastrointestinal ---
likely_disease(gastroenteritis) :-
    has_symptom(vomiting),
    (has_symptom(diarrhea) ; has_symptom(nausea) ; has_symptom(abdominal_pain)).

likely_disease(food_poisoning) :-
    has_symptom(vomiting),
    has_symptom(diarrhea),
    has_symptom(abdominal_pain).

likely_disease(gastritis) :-
    has_symptom(epigastric_pain),
    (has_symptom(nausea) ; has_symptom(heartburn)).

likely_disease(gerd) :-
    has_symptom(heartburn),
    (has_symptom(chest_burning) ; has_symptom(sore_throat) ; has_symptom(regurgitation)).

likely_disease(appendicitis) :-
    has_symptom(lower_right_abdominal_pain),
    (has_symptom(fever) ; has_symptom(nausea) ; has_symptom(vomiting)).

likely_disease(hepatitis) :-
    has_symptom(jaundice),
    (has_symptom(fatigue) ; has_symptom(abdominal_pain) ; has_symptom(nausea)).

likely_disease(peptic_ulcer) :-
    has_symptom(epigastric_pain),
    (has_symptom(blood_in_stool) ; has_symptom(dark_stool) ; has_symptom(hematemesis)).

likely_disease(ibs) :-
    has_symptom(abdominal_pain),
    has_symptom(bloating),
    (has_symptom(diarrhea) ; has_symptom(constipation)),
    \+ has_symptom(fever),
    \+ has_symptom(blood_in_stool).

likely_disease(crohns_disease) :-
    has_symptom(abdominal_pain),
    has_symptom(diarrhea),
    (has_symptom(weight_loss) ; has_symptom(blood_in_stool) ; has_symptom(perianal_pain)).

likely_disease(ulcerative_colitis) :-
    has_symptom(bloody_diarrhea),
    has_symptom(abdominal_pain),
    (has_symptom(urgency_defecation) ; has_symptom(mucus_in_stool)).

likely_disease(bowel_obstruction) :-
    has_symptom(abdominal_distension),
    has_symptom(vomiting),
    has_symptom(absent_bowel_sounds).

likely_disease(pancreatitis) :-
    has_symptom(severe_epigastric_pain),
    has_symptom(radiates_to_back),
    (has_symptom(vomiting) ; has_symptom(nausea)).

likely_disease(cholecystitis) :-
    has_symptom(right_upper_quadrant_pain),
    has_symptom(fever),
    (has_symptom(nausea) ; has_symptom(vomiting) ; has_symptom(fat_meal_trigger)).

likely_disease(cholelithiasis) :-
    has_symptom(right_upper_quadrant_pain),
    has_symptom(fat_meal_trigger),
    \+ has_symptom(fever).

likely_disease(cholangitis) :-
    has_symptom(right_upper_quadrant_pain),
    has_symptom(fever),
    has_symptom(jaundice).

likely_disease(liver_cirrhosis) :-
    has_symptom(jaundice),
    has_symptom(ascites_symptom),
    (has_symptom(spider_nevi) ; has_symptom(palmar_erythema) ; has_symptom(fatigue)).

likely_disease(ascites) :-
    has_symptom(abdominal_distension),
    has_symptom(fluid_wave),
    \+ has_symptom(absent_bowel_sounds).

likely_disease(hernia_strangulated) :-
    has_symptom(groin_lump),
    has_symptom(severe_pain),
    has_symptom(vomiting).

likely_disease(diverticulitis) :-
    has_symptom(left_lower_abdominal_pain),
    has_symptom(fever),
    (has_symptom(constipation) ; has_symptom(diarrhea)).

likely_disease(rectal_bleeding) :-
    has_symptom(blood_in_stool),
    \+ has_symptom(fever),
    \+ has_symptom(abdominal_pain).

likely_disease(peritonitis) :-
    has_symptom(abdominal_rigidity),
    has_symptom(severe_abdominal_pain),
    has_symptom(fever).

likely_disease(mesenteric_ischemia) :-
    has_symptom(severe_abdominal_pain),
    has_symptom(pain_out_of_proportion),
    (has_symptom(vomiting) ; has_symptom(diarrhea)).

likely_disease(norovirus) :-
    has_symptom(vomiting),
    has_symptom(diarrhea),
    \+ has_symptom(blood_in_stool).

likely_disease(rotavirus) :-
    has_symptom(watery_diarrhea),
    has_symptom(vomiting),
    demographic(age_group, child).

likely_disease(hemorrhoids) :-
    has_symptom(rectal_bleeding),
    has_symptom(anal_pain),
    \+ has_symptom(fever).

likely_disease(anal_fissure) :-
    has_symptom(anal_pain),
    has_symptom(rectal_bleeding),
    has_symptom(pain_on_defecation).

likely_disease(colorectal_cancer_suspect) :-
    has_symptom(blood_in_stool),
    has_symptom(change_in_bowel_habit),
    (has_symptom(weight_loss) ; demographic(age_group, elderly)).

likely_disease(celiac_disease) :-
    has_symptom(diarrhea),
    has_symptom(bloating),
    has_symptom(weight_loss),
    has_symptom(gluten_trigger).

likely_disease(functional_dyspepsia) :-
    has_symptom(epigastric_pain),
    has_symptom(early_satiety),
    \+ has_symptom(blood_in_stool),
    \+ has_symptom(weight_loss).

likely_disease(lactose_intolerance) :-
    has_symptom(bloating),
    has_symptom(diarrhea),
    has_symptom(dairy_trigger).

likely_disease(fatty_liver) :-
    has_symptom(right_upper_quadrant_discomfort),
    risk_factor(obesity),
    \+ has_symptom(jaundice).

likely_disease(hepatic_abscess) :-
    has_symptom(right_upper_quadrant_pain),
    has_symptom(fever),
    has_symptom(rigors).

% --- Renal / Urological ---
likely_disease(uti) :-
    has_symptom(urinary_burning),
    has_symptom(frequent_urination).

likely_disease(pyelonephritis) :-
    has_symptom(urinary_burning),
    has_symptom(fever),
    has_symptom(back_pain).

likely_disease(renal_stone) :-
    has_symptom(flank_pain),
    (has_symptom(blood_in_urine) ; has_symptom(severe_pain) ; has_symptom(nausea)).

likely_disease(renal_failure_acute) :-
    has_symptom(oliguria),
    (has_symptom(confusion) ; has_symptom(leg_swelling) ; has_symptom(nausea)).

likely_disease(renal_failure_chronic) :-
    has_symptom(fatigue),
    has_symptom(oliguria),
    (has_symptom(leg_swelling) ; has_symptom(pale_skin) ; has_symptom(nausea)),
    demographic(duration, chronic).

likely_disease(nephrotic_syndrome) :-
    has_symptom(leg_swelling),
    has_symptom(frothy_urine),
    has_symptom(periorbital_edema).

likely_disease(nephritic_syndrome) :-
    has_symptom(blood_in_urine),
    has_symptom(leg_swelling),
    has_symptom(hypertension_symptom).

likely_disease(prostatitis) :-
    has_symptom(perineal_pain),
    has_symptom(urinary_frequency),
    demographic(sex, male),
    (has_symptom(fever) ; has_symptom(urinary_burning)).

likely_disease(epididymitis) :-
    has_symptom(scrotal_pain),
    has_symptom(testicular_swelling),
    has_symptom(fever).

likely_disease(testicular_torsion) :-
    has_symptom(sudden_scrotal_pain),
    has_symptom(testicular_swelling),
    \+ has_symptom(fever).

% --- Gynaecological / Obstetric ---
likely_disease(ovarian_cyst) :-
    has_symptom(lower_abdominal_pain),
    has_symptom(bloating),
    demographic(sex, female),
    \+ has_symptom(fever).

likely_disease(ectopic_pregnancy) :-
    has_symptom(lower_abdominal_pain),
    has_symptom(vaginal_bleeding),
    demographic(sex, female),
    has_symptom(missed_period).

likely_disease(pelvic_inflammatory_disease) :-
    has_symptom(lower_abdominal_pain),
    has_symptom(vaginal_discharge),
    has_symptom(fever),
    demographic(sex, female).

likely_disease(endometriosis) :-
    has_symptom(dysmenorrhea),
    has_symptom(deep_dyspareunia),
    demographic(sex, female),
    \+ has_symptom(fever).

likely_disease(uterine_fibroids) :-
    has_symptom(heavy_menstrual_bleeding),
    has_symptom(pelvic_pressure),
    demographic(sex, female).

likely_disease(preeclampsia) :-
    has_symptom(severe_headache),
    has_symptom(visual_disturbances),
    has_symptom(leg_swelling),
    demographic(pregnant, yes).

likely_disease(placenta_previa) :-
    has_symptom(painless_vaginal_bleeding),
    demographic(pregnant, yes).

likely_disease(miscarriage) :-
    has_symptom(vaginal_bleeding),
    has_symptom(lower_abdominal_pain),
    demographic(pregnant, yes).

likely_disease(hyperemesis_gravidarum) :-
    has_symptom(severe_vomiting),
    has_symptom(weight_loss),
    demographic(pregnant, yes).

likely_disease(morning_sickness) :-
    has_symptom(nausea),
    has_symptom(vomiting),
    demographic(pregnant, yes),
    \+ has_symptom(weight_loss).

likely_disease(cervical_cancer_suspect) :-
    has_symptom(postcoital_bleeding),
    has_symptom(irregular_vaginal_bleeding),
    demographic(sex, female).

likely_disease(breast_cancer_suspect) :-
    has_symptom(breast_lump),
    (has_symptom(nipple_discharge) ; has_symptom(skin_dimpling) ; has_symptom(breast_pain)),
    demographic(sex, female).

% --- Cardiovascular ---
likely_disease(hypertensive_urgency) :-
    has_symptom(severe_headache),
    (has_symptom(blurred_vision) ; has_symptom(chest_pain)).

likely_disease(heart_failure_exacerbation) :-
    has_symptom(shortness_of_breath),
    has_symptom(leg_swelling),
    (has_symptom(fatigue) ; has_symptom(orthopnea)).

likely_disease(myocardial_infarction) :-
    has_symptom(chest_pain),
    (has_symptom(shortness_of_breath) ; has_symptom(nausea) ; has_symptom(sweats)).

likely_disease(pulmonary_embolism) :-
    has_symptom(shortness_of_breath),
    has_symptom(chest_pain),
    (has_symptom(dizziness) ; has_symptom(leg_swelling) ; has_symptom(rapid_heart_rate)).

likely_disease(dvt) :-
    has_symptom(leg_swelling),
    has_symptom(calf_pain),
    has_symptom(leg_warmth),
    \+ has_symptom(shortness_of_breath).

likely_disease(aortic_dissection) :-
    has_symptom(tearing_chest_pain),
    has_symptom(radiates_to_back),
    (has_symptom(sudden_onset) ; has_symptom(pulse_difference)).

likely_disease(aortic_aneurysm) :-
    has_symptom(pulsatile_abdominal_mass),
    (has_symptom(back_pain) ; has_symptom(abdominal_pain)),
    \+ has_symptom(fever).

likely_disease(endocarditis) :-
    has_symptom(fever),
    has_symptom(heart_murmur),
    (has_symptom(fatigue) ; has_symptom(splinter_hemorrhages) ; risk_factor(iv_drug_use)).

likely_disease(pericarditis) :-
    has_symptom(chest_pain),
    has_symptom(pleuritic_pain_worse_lying),
    (has_symptom(fever) ; has_symptom(recent_viral_illness)).

likely_disease(myocarditis) :-
    has_symptom(chest_pain),
    has_symptom(palpitations),
    has_symptom(recent_viral_illness).

likely_disease(atrial_fibrillation) :-
    has_symptom(palpitations),
    has_symptom(irregular_pulse),
    (has_symptom(dizziness) ; has_symptom(fatigue) ; has_symptom(shortness_of_breath)).

likely_disease(ventricular_tachycardia) :-
    has_symptom(palpitations),
    has_symptom(rapid_heart_rate),
    (has_symptom(chest_pain) ; has_symptom(loss_of_consciousness)).

likely_disease(heart_block) :-
    has_symptom(bradycardia_symptom),
    (has_symptom(dizziness) ; has_symptom(syncope) ; has_symptom(fatigue)).

likely_disease(peripheral_arterial_disease) :-
    has_symptom(intermittent_claudication),
    has_symptom(cold_feet),
    risk_factor(smoking).

% --- Neurological ---
likely_disease(migraine) :-
    has_symptom(headache),
    has_symptom(photophobia),
    (has_symptom(nausea) ; has_symptom(visual_aura)).

likely_disease(tension_headache) :-
    has_symptom(headache),
    (has_symptom(stress) ; has_symptom(neck_pain)),
    \+ has_symptom(fever).

likely_disease(meningitis) :-
    has_symptom(headache),
    has_symptom(fever),
    has_symptom(neck_stiffness).

likely_disease(stroke) :-
    (has_symptom(facial_droop) ; has_symptom(arm_weakness) ; has_symptom(speech_difficulty)),
    has_symptom(sudden_onset).

likely_disease(tia) :-
    (has_symptom(facial_droop) ; has_symptom(arm_weakness) ; has_symptom(speech_difficulty)),
    has_symptom(resolved_within_24h).

likely_disease(subarachnoid_hemorrhage) :-
    has_symptom(thunderclap_headache),
    (has_symptom(neck_stiffness) ; has_symptom(vomiting) ; has_symptom(photophobia)).

likely_disease(subdural_hematoma) :-
    has_symptom(headache),
    has_symptom(head_trauma),
    (has_symptom(confusion) ; has_symptom(drowsiness)).

likely_disease(encephalitis) :-
    has_symptom(fever),
    has_symptom(confusion),
    (has_symptom(seizure) ; has_symptom(headache) ; has_symptom(neck_stiffness)).

likely_disease(epilepsy_seizure) :-
    has_symptom(seizure),
    (has_symptom(loss_of_consciousness) ; has_symptom(post_ictal_confusion)).

likely_disease(bells_palsy) :-
    has_symptom(unilateral_facial_weakness),
    \+ has_symptom(limb_weakness),
    \+ has_symptom(fever).

likely_disease(guillain_barre) :-
    has_symptom(ascending_weakness),
    has_symptom(areflexia),
    (has_symptom(recent_infection) ; has_symptom(tingling_feet)).

likely_disease(multiple_sclerosis) :-
    has_symptom(relapsing_neurological_symptoms),
    (has_symptom(vision_loss) ; has_symptom(limb_weakness) ; has_symptom(fatigue)).

likely_disease(parkinsons) :-
    has_symptom(resting_tremor),
    has_symptom(bradykinesia),
    (has_symptom(rigidity) ; has_symptom(shuffling_gait)).

likely_disease(alzheimers) :-
    has_symptom(memory_loss),
    has_symptom(confusion),
    demographic(age_group, elderly).

likely_disease(vertigo) :-
    has_symptom(dizziness),
    has_symptom(spinning_sensation),
    (has_symptom(nausea) ; has_symptom(nystagmus)).

likely_disease(trigeminal_neuralgia) :-
    has_symptom(facial_pain),
    has_symptom(electric_shock_sensation),
    \+ has_symptom(fever).

likely_disease(carpal_tunnel) :-
    has_symptom(hand_tingling),
    has_symptom(wrist_pain),
    has_symptom(nocturnal_symptoms).

likely_disease(peripheral_neuropathy) :-
    has_symptom(tingling_feet),
    has_symptom(numbness),
    (risk_factor(diabetes) ; risk_factor(alcohol_use) ; has_symptom(burning_feet)).

likely_disease(sciatica) :-
    has_symptom(back_pain),
    has_symptom(radiating_leg_pain),
    (has_symptom(tingling_leg) ; has_symptom(numbness_leg)).

likely_disease(lumbar_disc_herniation) :-
    has_symptom(back_pain),
    has_symptom(leg_weakness),
    has_symptom(radiating_leg_pain).

likely_disease(cervical_spondylosis) :-
    has_symptom(neck_pain),
    has_symptom(arm_tingling),
    demographic(age_group, middle_aged_or_older).

likely_disease(delirium) :-
    has_symptom(acute_confusion),
    has_symptom(fluctuating_consciousness),
    (has_symptom(fever) ; has_symptom(medications) ; has_symptom(dehydration_signs)).

likely_disease(dementia) :-
    has_symptom(memory_loss),
    has_symptom(personality_change),
    demographic(age_group, elderly),
    \+ has_symptom(fever).

% --- Musculoskeletal ---
likely_disease(osteoarthritis) :-
    has_symptom(joint_pain),
    has_symptom(morning_stiffness_brief),
    demographic(age_group, elderly).

likely_disease(rheumatoid_arthritis) :-
    has_symptom(joint_pain),
    has_symptom(joint_swelling),
    has_symptom(morning_stiffness_prolonged),
    has_symptom(symmetrical_joints).

likely_disease(gout) :-
    has_symptom(joint_pain),
    has_symptom(joint_redness),
    has_symptom(big_toe_involvement).

likely_disease(pseudogout) :-
    has_symptom(joint_pain),
    has_symptom(joint_swelling),
    demographic(age_group, elderly),
    \+ has_symptom(big_toe_involvement).

likely_disease(septic_arthritis) :-
    has_symptom(joint_pain),
    has_symptom(joint_swelling),
    has_symptom(fever),
    has_symptom(hot_joint).

likely_disease(osteomyelitis) :-
    has_symptom(bone_pain),
    has_symptom(fever),
    has_symptom(local_swelling).

likely_disease(rhabdomyolysis) :-
    has_symptom(muscle_pain),
    has_symptom(dark_urine),
    has_symptom(weakness).

likely_disease(fibromyalgia) :-
    has_symptom(widespread_pain),
    has_symptom(fatigue),
    has_symptom(tender_points),
    \+ has_symptom(fever).

likely_disease(polymyalgia_rheumatica) :-
    has_symptom(shoulder_girdle_pain),
    has_symptom(morning_stiffness_prolonged),
    demographic(age_group, elderly).

likely_disease(ankylosing_spondylitis) :-
    has_symptom(back_pain),
    has_symptom(morning_stiffness_prolonged),
    demographic(age_group, young_adult),
    has_symptom(improves_with_exercise).

likely_disease(reactive_arthritis) :-
    has_symptom(joint_pain),
    has_symptom(recent_infection),
    (has_symptom(urethral_discharge) ; has_symptom(red_eyes) ; has_symptom(skin_rash)).

likely_disease(compartment_syndrome) :-
    has_symptom(severe_limb_pain),
    has_symptom(tense_swelling),
    has_symptom(pain_on_passive_stretch).

likely_disease(bursitis) :-
    has_symptom(joint_pain),
    has_symptom(local_swelling),
    \+ has_symptom(fever).

likely_disease(plantar_fasciitis) :-
    has_symptom(heel_pain),
    has_symptom(morning_first_step_pain),
    \+ has_symptom(fever).

likely_disease(achilles_tendinopathy) :-
    has_symptom(heel_pain),
    has_symptom(posterior_heel_swelling),
    has_symptom(activity_related_pain).

likely_disease(rotator_cuff_tear) :-
    has_symptom(shoulder_pain),
    has_symptom(weakness_raising_arm),
    demographic(age_group, middle_aged_or_older).

likely_disease(adhesive_capsulitis) :-
    has_symptom(shoulder_pain),
    has_symptom(restricted_shoulder_movement),
    \+ has_symptom(fever).

% --- Autoimmune / Rheumatological ---
likely_disease(systemic_lupus) :-
    has_symptom(butterfly_rash),
    has_symptom(joint_pain),
    (has_symptom(fatigue) ; has_symptom(photosensitivity) ; has_symptom(oral_ulcers)).

likely_disease(sjogrens_syndrome) :-
    has_symptom(dry_eyes),
    has_symptom(dry_mouth),
    has_symptom(joint_pain).

likely_disease(scleroderma) :-
    has_symptom(skin_thickening),
    has_symptom(raynauds_phenomenon),
    (has_symptom(dysphagia) ; has_symptom(shortness_of_breath)).

likely_disease(vasculitis) :-
    has_symptom(purpuric_rash),
    has_symptom(fever),
    (has_symptom(joint_pain) ; has_symptom(blood_in_urine)).

likely_disease(giant_cell_arteritis) :-
    has_symptom(temporal_headache),
    has_symptom(jaw_claudication),
    demographic(age_group, elderly).

likely_disease(kawasaki_disease) :-
    has_symptom(prolonged_fever),
    has_symptom(strawberry_tongue),
    (has_symptom(rash) ; has_symptom(conjunctival_injection) ; has_symptom(hand_foot_swelling)),
    demographic(age_group, child).

% --- Endocrine / Metabolic ---
likely_disease(diabetes_hyperglycemia) :-
    has_symptom(polyuria),
    has_symptom(polydipsia),
    (has_symptom(weight_loss) ; has_symptom(blurred_vision) ; has_symptom(fatigue)).

likely_disease(hypoglycemia) :-
    has_symptom(sweating),
    has_symptom(tremor),
    has_symptom(confusion),
    risk_factor(diabetes).

likely_disease(hyperthyroidism) :-
    has_symptom(weight_loss),
    (has_symptom(palpitations) ; has_symptom(anxiety) ; has_symptom(tremor)).

likely_disease(hypothyroidism) :-
    has_symptom(fatigue),
    (has_symptom(weight_gain) ; has_symptom(cold_intolerance) ; has_symptom(constipation)).

likely_disease(thyroiditis) :-
    has_symptom(anterior_neck_pain),
    has_symptom(fever),
    (has_symptom(hyperthyroidism_symptoms) ; has_symptom(hypothyroidism_symptoms)).

likely_disease(addisons_disease) :-
    has_symptom(fatigue),
    has_symptom(weight_loss),
    has_symptom(hyperpigmentation),
    has_symptom(low_blood_pressure).

likely_disease(cushings_syndrome) :-
    has_symptom(weight_gain),
    has_symptom(moon_face),
    (has_symptom(striae) ; has_symptom(hypertension_symptom) ; has_symptom(buffalo_hump)).

likely_disease(pheochromocytoma) :-
    has_symptom(hypertensive_crisis),
    has_symptom(sweating),
    has_symptom(palpitations),
    has_symptom(severe_headache).

likely_disease(hyperparathyroidism) :-
    has_symptom(bone_pain),
    has_symptom(kidney_stones),
    (has_symptom(fatigue) ; has_symptom(depression_symptom) ; has_symptom(constipation)).

likely_disease(hypoparathyroidism) :-
    has_symptom(muscle_cramps),
    has_symptom(tingling_perioral),
    has_symptom(carpopedal_spasm).

likely_disease(acromegaly) :-
    has_symptom(enlarged_hands_feet),
    has_symptom(coarsened_facial_features),
    (has_symptom(headache) ; has_symptom(joint_pain)).

likely_disease(diabetes_insipidus) :-
    has_symptom(polyuria),
    has_symptom(polydipsia),
    \+ has_symptom(blurred_vision),
    \+ has_symptom(weight_loss).

likely_disease(siadh) :-
    has_symptom(confusion),
    has_symptom(nausea),
    has_symptom(headache),
    \+ has_symptom(dehydration_signs).

likely_disease(hypokalemia) :-
    has_symptom(muscle_weakness),
    has_symptom(cramps),
    has_symptom(palpitations).

likely_disease(hyperkalemia) :-
    has_symptom(muscle_weakness),
    has_symptom(palpitations),
    has_symptom(bradycardia_symptom).

likely_disease(hyponatremia) :-
    has_symptom(confusion),
    has_symptom(nausea),
    has_symptom(headache).

likely_disease(hypocalcemia) :-
    has_symptom(tingling_perioral),
    has_symptom(muscle_cramps),
    has_symptom(carpopedal_spasm).

likely_disease(hypercalcemia) :-
    has_symptom(fatigue),
    has_symptom(constipation),
    has_symptom(polyuria),
    (has_symptom(bone_pain) ; has_symptom(confusion)).

likely_disease(metabolic_acidosis) :-
    has_symptom(deep_rapid_breathing),
    has_symptom(confusion),
    (risk_factor(diabetes) ; has_symptom(vomiting) ; has_symptom(diarrhea)).

% --- Haematological ---
likely_disease(anemia) :-
    has_symptom(fatigue),
    (has_symptom(dizziness) ; has_symptom(pale_skin) ; has_symptom(shortness_of_breath)),
    \+ has_symptom(fever).

likely_disease(iron_deficiency_anemia) :-
    has_symptom(fatigue),
    has_symptom(pale_skin),
    (has_symptom(pica) ; has_symptom(brittle_nails) ; has_symptom(angular_stomatitis)).

likely_disease(vitamin_b12_deficiency) :-
    has_symptom(fatigue),
    has_symptom(tingling_feet),
    (has_symptom(pale_skin) ; has_symptom(memory_loss) ; has_symptom(glossitis)).

likely_disease(folate_deficiency) :-
    has_symptom(fatigue),
    has_symptom(pale_skin),
    has_symptom(glossitis).

likely_disease(leukemia_suspect) :-
    has_symptom(fatigue),
    has_symptom(bruising_easily),
    (has_symptom(recurrent_infections) ; has_symptom(bone_pain) ; has_symptom(pale_skin)).

likely_disease(lymphoma_suspect) :-
    has_symptom(lymphadenopathy),
    has_symptom(night_sweats),
    has_symptom(weight_loss).

% --- Infectious / Tropical ---
likely_disease(malaria) :-
    has_symptom(fever),
    has_symptom(chills),
    (has_symptom(body_aches) ; has_symptom(headache) ; has_symptom(sweats)).

likely_disease(dengue_fever) :-
    has_symptom(fever),
    has_symptom(severe_headache),
    (has_symptom(retro_orbital_pain) ; has_symptom(rash) ; has_symptom(joint_pain)),
    \+ has_symptom(neck_stiffness).

likely_disease(typhoid_fever) :-
    has_symptom(fever),
    has_symptom(abdominal_pain),
    (has_symptom(constipation) ; has_symptom(diarrhea) ; has_symptom(rose_spots)).

likely_disease(cholera) :-
    has_symptom(profuse_watery_diarrhea),
    has_symptom(vomiting),
    has_symptom(dehydration_signs).

likely_disease(measles) :-
    has_symptom(fever),
    has_symptom(maculopapular_rash),
    has_symptom(cough),
    has_symptom(red_eyes),
    has_symptom(runny_nose).

likely_disease(mumps) :-
    has_symptom(parotid_swelling),
    (has_symptom(fever) ; has_symptom(jaw_pain)).

likely_disease(chickenpox) :-
    has_symptom(vesicular_rash),
    has_symptom(itching),
    (has_symptom(fever) ; has_symptom(fatigue)).

likely_disease(shingles) :-
    has_symptom(unilateral_vesicular_rash),
    has_symptom(dermatomal_pain),
    (has_symptom(burning_sensation) ; has_symptom(tingling)).

likely_disease(rubella) :-
    has_symptom(maculopapular_rash),
    has_symptom(lymphadenopathy),
    \+ has_symptom(koplik_spots).

likely_disease(tetanus) :-
    has_symptom(trismus),
    has_symptom(muscle_spasms),
    (has_symptom(neck_stiffness) ; has_symptom(opisthotonus)).

likely_disease(leptospirosis) :-
    has_symptom(fever),
    has_symptom(muscle_pain),
    (has_symptom(jaundice) ; has_symptom(red_eyes) ; has_symptom(water_exposure)).

likely_disease(brucellosis) :-
    has_symptom(undulant_fever),
    has_symptom(night_sweats),
    (has_symptom(joint_pain) ; has_symptom(animal_exposure)).

likely_disease(schistosomiasis) :-
    has_symptom(blood_in_urine),
    has_symptom(water_exposure),
    \+ has_symptom(flank_pain).

likely_disease(leishmaniasis) :-
    has_symptom(prolonged_fever),
    has_symptom(splenomegaly),
    has_symptom(weight_loss).

likely_disease(trypanosomiasis) :-
    has_symptom(fever),
    has_symptom(extreme_fatigue),
    (has_symptom(sleep_disturbance) ; has_symptom(lymphadenopathy)).

likely_disease(ebola_suspect) :-
    has_symptom(fever),
    has_symptom(bleeding),
    (has_symptom(vomiting) ; has_symptom(diarrhea) ; has_symptom(rash)).

likely_disease(monkeypox) :-
    has_symptom(vesicular_rash),
    has_symptom(lymphadenopathy),
    (has_symptom(fever) ; has_symptom(body_aches)).

likely_disease(rabies_exposure) :-
    has_symptom(animal_bite),
    (has_symptom(wound) ; has_symptom(local_pain)).

% --- Dermatological ---
likely_disease(cellulitis) :-
    has_symptom(skin_redness),
    has_symptom(skin_warmth),
    (has_symptom(skin_pain) ; has_symptom(fever)).

likely_disease(allergic_reaction) :-
    has_symptom(rash),
    (has_symptom(itching) ; has_symptom(hives) ; has_symptom(eye_irritation)),
    \+ has_symptom(fever).

likely_disease(anaphylaxis) :-
    (has_symptom(lip_swelling) ; has_symptom(tongue_swelling)),
    has_symptom(shortness_of_breath).

likely_disease(eczema) :-
    has_symptom(itching),
    has_symptom(dry_skin),
    has_symptom(eczematous_rash).

likely_disease(psoriasis) :-
    has_symptom(scaly_plaques),
    has_symptom(skin_redness),
    (has_symptom(joint_pain) ; has_symptom(nail_pitting)).

likely_disease(impetigo) :-
    has_symptom(honey_crusted_lesions),
    has_symptom(skin_redness),
    demographic(age_group, child).

likely_disease(tinea_infections) :-
    has_symptom(circular_scaly_rash),
    (has_symptom(itching) ; has_symptom(nail_changes)).

likely_disease(scabies) :-
    has_symptom(nocturnal_itching),
    has_symptom(burrow_tracks),
    has_symptom(widespread_rash).

likely_disease(herpes_simplex) :-
    has_symptom(vesicular_lesions),
    has_symptom(burning_sensation),
    (has_symptom(lip_lesions) ; has_symptom(genital_lesions)).

likely_disease(urticaria_chronic) :-
    has_symptom(hives),
    has_symptom(itching),
    \+ has_symptom(fever).

likely_disease(skin_cancer_suspect) :-
    has_symptom(changing_mole),
    (has_symptom(irregular_border) ; has_symptom(multicoloured_lesion) ; has_symptom(bleeding_lesion)).

% --- Sexual Health ---
likely_disease(syphilis) :-
    has_symptom(painless_genital_ulcer),
    (has_symptom(rash) ; has_symptom(lymphadenopathy)).

likely_disease(gonorrhea) :-
    has_symptom(urethral_discharge),
    (has_symptom(urinary_burning) ; has_symptom(pelvic_pain)).

likely_disease(chlamydia) :-
    has_symptom(urethral_discharge),
    \+ has_symptom(urinary_burning),
    (has_symptom(pelvic_pain) ; has_symptom(vaginal_discharge)).

likely_disease(hiv_aids) :-
    has_symptom(recurrent_infections),
    has_symptom(weight_loss),
    (has_symptom(lymphadenopathy) ; has_symptom(oral_thrush) ; risk_factor(high_risk_sexual_behaviour)).

likely_disease(trichomoniasis) :-
    has_symptom(vaginal_discharge),
    has_symptom(vaginal_itching),
    demographic(sex, female).

% --- Nutritional / Environmental ---
likely_disease(dehydration) :-
    (has_symptom(dry_mouth) ; has_symptom(dizziness)),
    (has_symptom(vomiting) ; has_symptom(diarrhea) ; has_symptom(weakness)).

likely_disease(scurvy) :-
    has_symptom(bleeding_gums),
    has_symptom(joint_pain),
    has_symptom(poor_wound_healing).

likely_disease(pellagra) :-
    has_symptom(dermatitis),
    has_symptom(diarrhea),
    has_symptom(dementia_symptoms).

likely_disease(beriberi) :-
    has_symptom(peripheral_neuropathy_symptoms),
    has_symptom(heart_failure_signs),
    risk_factor(thiamine_deficiency).

likely_disease(kwashiorkor) :-
    has_symptom(oedema),
    has_symptom(distended_abdomen),
    has_symptom(skin_changes),
    demographic(age_group, child).

likely_disease(marasmus) :-
    has_symptom(severe_weight_loss),
    has_symptom(muscle_wasting),
    demographic(age_group, child).

likely_disease(heat_stroke) :-
    has_symptom(hyperthermia),
    has_symptom(confusion),
    has_symptom(hot_dry_skin).

likely_disease(heat_exhaustion) :-
    has_symptom(dizziness),
    has_symptom(heavy_sweating),
    has_symptom(weakness),
    \+ has_symptom(confusion).

likely_disease(hypothermia) :-
    has_symptom(low_body_temperature),
    has_symptom(shivering),
    (has_symptom(confusion) ; has_symptom(weakness)).

likely_disease(altitude_sickness) :-
    has_symptom(headache),
    has_symptom(nausea),
    has_symptom(dizziness),
    has_symptom(recent_altitude_change).

likely_disease(carbon_monoxide_poisoning) :-
    has_symptom(headache),
    has_symptom(confusion),
    has_symptom(indoor_environment),
    (has_symptom(cherry_red_skin) ; has_symptom(nausea)).

likely_disease(organophosphate_poisoning) :-
    has_symptom(miosis),
    has_symptom(excessive_secretions),
    has_symptom(muscle_fasciculations).

likely_disease(alcohol_intoxication) :-
    has_symptom(slurred_speech),
    has_symptom(ataxia),
    has_symptom(alcohol_smell).

likely_disease(alcohol_withdrawal) :-
    has_symptom(tremor),
    has_symptom(anxiety),
    risk_factor(alcohol_use),
    (has_symptom(sweating) ; has_symptom(seizure) ; has_symptom(hallucinations)).

likely_disease(opioid_overdose) :-
    has_symptom(pinpoint_pupils),
    has_symptom(respiratory_depression),
    (has_symptom(unconsciousness) ; has_symptom(cyanosis)).

likely_disease(stimulant_toxicity) :-
    has_symptom(agitation),
    has_symptom(rapid_heart_rate),
    has_symptom(hyperthermia),
    risk_factor(stimulant_drug_use).

likely_disease(serotonin_syndrome) :-
    has_symptom(agitation),
    has_symptom(tremor),
    has_symptom(hyperthermia),
    risk_factor(serotonergic_drugs).

likely_disease(neuroleptic_malignant_syndrome) :-
    has_symptom(hyperthermia),
    has_symptom(muscle_rigidity),
    has_symptom(altered_consciousness),
    risk_factor(antipsychotic_drugs).

% --- Psychiatric ---
likely_disease(panic_attack) :-
    has_symptom(chest_pain),
    has_symptom(shortness_of_breath),
    has_symptom(anxiety),
    \+ has_symptom(fever).

likely_disease(depression) :-
    has_symptom(depressed_mood),
    (has_symptom(insomnia) ; has_symptom(fatigue) ; has_symptom(loss_of_interest)).

likely_disease(anxiety_disorder) :-
    has_symptom(anxiety),
    has_symptom(palpitations),
    (has_symptom(sweating) ; has_symptom(insomnia) ; has_symptom(muscle_tension)),
    \+ has_symptom(chest_pain).

likely_disease(bipolar_disorder) :-
    has_symptom(depressed_mood),
    has_symptom(manic_episodes),
    (has_symptom(grandiosity) ; has_symptom(decreased_sleep_need)).

likely_disease(schizophrenia) :-
    has_symptom(hallucinations),
    has_symptom(delusions),
    has_symptom(social_withdrawal),
    \+ has_symptom(fever).

likely_disease(ptsd) :-
    has_symptom(flashbacks),
    has_symptom(nightmares),
    (has_symptom(hypervigilance) ; has_symptom(emotional_numbing)).

likely_disease(ocd) :-
    has_symptom(obsessive_thoughts),
    has_symptom(compulsive_behaviours),
    \+ has_symptom(fever).

likely_disease(eating_disorder) :-
    has_symptom(extreme_weight_loss),
    (has_symptom(food_restriction) ; has_symptom(purging_behaviour) ; has_symptom(distorted_body_image)).

likely_disease(insomnia_disorder) :-
    has_symptom(difficulty_sleeping),
    has_symptom(daytime_fatigue),
    \+ has_symptom(fever).

likely_disease(acute_psychosis) :-
    has_symptom(hallucinations),
    (has_symptom(delusions) ; has_symptom(disorganised_speech)).

likely_disease(burnout_syndrome) :-
    has_symptom(emotional_exhaustion),
    has_symptom(depersonalisation),
    has_symptom(reduced_work_efficacy).

likely_disease(chronic_fatigue_syndrome) :-
    has_symptom(fatigue),
    has_symptom(post_exertional_malaise),
    (has_symptom(cognitive_impairment) ; has_symptom(sleep_disturbance)),
    \+ has_symptom(fever).

likely_disease(delirium) :-
    has_symptom(acute_confusion),
    has_symptom(fluctuating_consciousness),
    (has_symptom(fever) ; has_symptom(medications) ; has_symptom(dehydration_signs)).

% =========================================================
% EXTENDED DISEASE REGISTRY — Additional Conditions
% =========================================================

% --- Cardiovascular (Extended) ---
disease(atrial_fibrillation).
disease(svt).
disease(ventricular_tachycardia).
disease(complete_heart_block).
disease(sick_sinus_syndrome).
disease(wolff_parkinson_white).
disease(hypertrophic_cardiomyopathy).
disease(dilated_cardiomyopathy).
disease(restrictive_cardiomyopathy).
disease(cardiac_tamponade).
disease(infective_endocarditis).
disease(rheumatic_fever).
disease(mitral_regurgitation).
disease(aortic_stenosis).
disease(aortic_regurgitation).
disease(mitral_stenosis).
disease(tricuspid_regurgitation).
disease(pericardial_effusion).
disease(hypertensive_crisis).
disease(peripheral_arterial_disease).
disease(deep_vein_thrombosis).
disease(pulmonary_embolism).
disease(raynaud_phenomenon).
disease(vasculitis_giant_cell).
disease(takayasu_arteritis).
disease(buerger_disease).

% --- Neurological (Extended) ---
disease(transient_ischaemic_attack).
disease(subarachnoid_haemorrhage).
disease(subdural_haematoma).
disease(extradural_haematoma).
disease(brain_abscess).
disease(encephalitis).
disease(cerebral_venous_thrombosis).
disease(normal_pressure_hydrocephalus).
disease(essential_tremor).
disease(parkinsons_disease).
disease(huntingtons_disease).
disease(motor_neurone_disease).
disease(multiple_sclerosis).
disease(guillain_barre_syndrome).
disease(myasthenia_gravis).
disease(bells_palsy).
disease(trigeminal_neuralgia).
disease(cluster_headache).
disease(tension_headache).
disease(chronic_migraine).
disease(idiopathic_intracranial_hypertension).
disease(syringomyelia).
disease(cauda_equina_syndrome).
disease(cervical_myelopathy).
disease(peripheral_neuropathy).
disease(carpal_tunnel_syndrome).
disease(narcolepsy).
disease(restless_legs_syndrome).

% --- Endocrine (Extended) ---
disease(hypothyroidism).
disease(hyperthyroidism).
disease(thyroid_storm).
disease(myxoedema_coma).
disease(primary_hyperaldosteronism).
disease(phaeochromocytoma).
disease(cushing_syndrome).
disease(addisons_disease).
disease(adrenal_crisis).
disease(acromegaly).
disease(prolactinoma).
disease(central_diabetes_insipidus).
disease(nephrogenic_diabetes_insipidus).
disease(siadh).
disease(hyperparathyroidism).
disease(hypoparathyroidism).
disease(carcinoid_syndrome).
disease(multiple_endocrine_neoplasia).
disease(type1_diabetes).
disease(type2_diabetes).
disease(gestational_diabetes).
disease(hypoglycaemia).
disease(diabetic_ketoacidosis).
disease(hyperosmolar_hyperglycaemic_state).

% --- Renal (Extended) ---
disease(acute_kidney_injury).
disease(chronic_kidney_disease).
disease(glomerulonephritis).
disease(nephrotic_syndrome).
disease(nephritic_syndrome).
disease(renal_artery_stenosis).
disease(renal_tubular_acidosis).
disease(polycystic_kidney_disease).
disease(urolithiasis).
disease(hydronephrosis).
disease(renal_cell_carcinoma_suspect).
disease(bladder_cancer_suspect).
disease(vesicoureteral_reflux).
disease(interstitial_nephritis).

% --- Haematological (Extended) ---
disease(iron_deficiency_anaemia).
disease(vitamin_b12_deficiency).
disease(folate_deficiency).
disease(haemolytic_anaemia).
disease(aplastic_anaemia).
disease(sickle_cell_crisis).
disease(thalassaemia).
disease(polycythaemia_vera).
disease(essential_thrombocythaemia).
disease(myelofibrosis).
disease(acute_leukaemia).
disease(chronic_lymphocytic_leukaemia).
disease(chronic_myeloid_leukaemia).
disease(hodgkins_lymphoma).
disease(non_hodgkins_lymphoma).
disease(multiple_myeloma).
disease(disseminated_intravascular_coagulation).
disease(haemophilia).
disease(von_willebrand_disease).
disease(idiopathic_thrombocytopenic_purpura).
disease(thrombotic_thrombocytopenic_purpura).
disease(heparin_induced_thrombocytopaenia).

% --- Musculoskeletal (Extended) ---
disease(gout).
disease(pseudogout).
disease(rheumatoid_arthritis).
disease(ankylosing_spondylitis).
disease(psoriatic_arthritis).
disease(reactive_arthritis).
disease(systemic_lupus_erythematosus).
disease(sjogren_syndrome).
disease(systemic_sclerosis).
disease(polymyalgia_rheumatica).
disease(polymyositis).
disease(dermatomyositis).
disease(fibromyalgia).
disease(osteoporosis).
disease(osteomalacia).
disease(rickets).
disease(paget_disease_bone).
disease(osteomyelitis).
disease(septic_arthritis).
disease(osteoarthritis).
disease(lumbar_disc_prolapse).
disease(spinal_stenosis).
disease(compartment_syndrome).
disease(rhabdomyolysis).
disease(rotator_cuff_tear).
disease(achilles_tendon_rupture).
disease(plantar_fasciitis).

% --- Infectious / Tropical (Extended) ---
disease(malaria).
disease(typhoid).
disease(cholera).
disease(dengue_fever).
disease(leptospirosis).
disease(brucellosis).
disease(rabies).
disease(tetanus).
disease(botulism).
disease(anthrax).
disease(plague).
disease(ebola).
disease(leishmaniasis).
disease(trypanosomiasis).
disease(schistosomiasis).
disease(filariasis).
disease(hookworm).
disease(ascariasis).
disease(cryptosporidiosis).
disease(giardiasis).
disease(amoebiasis).
disease(candidiasis_systemic).
disease(aspergillosis).
disease(cryptococcal_meningitis).
disease(pneumocystis_pneumonia).
disease(cytomegalovirus_infection).
disease(epstein_barr_virus).
disease(varicella_zoster).
disease(herpes_simplex_encephalitis).
disease(mumps).
disease(measles).
disease(rubella).
disease(poliomyelitis).
disease(west_nile_virus).
disease(zika_virus).
disease(chikungunya).

% --- Gynaecological / Obstetric (Extended) ---
disease(preeclampsia).
disease(eclampsia).
disease(hellp_syndrome).
disease(placenta_praevia).
disease(placental_abruption).
disease(cord_prolapse).
disease(uterine_rupture).
disease(postpartum_haemorrhage).
disease(amniotic_fluid_embolism).
disease(endometriosis).
disease(polycystic_ovary_syndrome).
disease(ovarian_torsion).
disease(ovarian_cyst).
disease(ovarian_cancer_suspect).
disease(cervical_cancer_suspect).
disease(uterine_fibroids).
disease(pelvic_inflammatory_disease).
disease(premature_labour).
disease(hyperemesis_gravidarum).
disease(miscarriage).

% --- Paediatric (Extended) ---
disease(kawasaki_disease).
disease(intussusception).
disease(pyloric_stenosis).
disease(hirschsprung_disease).
disease(neonatal_sepsis).
disease(bronchiolitis).
disease(febrile_convulsion).
disease(congenital_heart_disease).
disease(developmental_dysplasia_hip).
disease(perthes_disease).
disease(slipped_capital_femoral_epiphysis).
disease(child_abuse_suspect).

% =========================================================
% EXTENDED LIKELY_DISEASE RULES
% =========================================================

% --- Cardiovascular ---
likely_disease(atrial_fibrillation) :-
    has_symptom(palpitations),
    has_symptom(irregularly_irregular_pulse),
    (has_symptom(dyspnoea) ; has_symptom(fatigue) ; has_symptom(dizziness)).

likely_disease(svt) :-
    has_symptom(palpitations),
    has_symptom(sudden_onset),
    has_symptom(rapid_regular_pulse),
    \+ has_symptom(chest_pain).

likely_disease(ventricular_tachycardia) :-
    vital(heart_rate, HR), number(HR), HR >= 150,
    has_symptom(broad_complex_rhythm),
    (has_symptom(syncope) ; has_symptom(chest_pain) ; has_symptom(haemodynamic_compromise)).

likely_disease(complete_heart_block) :-
    vital(heart_rate, HR), number(HR), HR =< 40,
    has_symptom(syncope),
    has_symptom(cannon_a_waves).

likely_disease(cardiac_tamponade) :-
    has_symptom(hypotension),
    has_symptom(muffled_heart_sounds),
    has_symptom(jugular_venous_distension),
    has_symptom(dyspnoea).

likely_disease(infective_endocarditis) :-
    has_symptom(fever),
    has_symptom(new_cardiac_murmur),
    (has_symptom(splinter_haemorrhages) ; has_symptom(osler_nodes) ; risk_factor(intravenous_drug_use)).

likely_disease(hypertrophic_cardiomyopathy) :-
    has_symptom(exertional_dyspnoea),
    has_symptom(syncope_on_exertion),
    (has_symptom(family_history_sudden_death) ; has_symptom(systolic_murmur)).

likely_disease(hypertensive_crisis) :-
    vital(sbp, SBP), number(SBP), SBP >= 180,
    (has_symptom(headache) ; has_symptom(visual_disturbance) ; has_symptom(chest_pain) ; has_symptom(confusion)).

likely_disease(deep_vein_thrombosis) :-
    has_symptom(unilateral_leg_swelling),
    has_symptom(calf_tenderness),
    (risk_factor(immobility) ; risk_factor(malignancy) ; risk_factor(oral_contraceptive_pill)).

likely_disease(pulmonary_embolism) :-
    has_symptom(sudden_dyspnoea),
    has_symptom(pleuritic_chest_pain),
    (has_symptom(haemoptysis) ; risk_factor(dvt) ; risk_factor(immobility) ; risk_factor(malignancy)).

likely_disease(rheumatic_fever) :-
    has_symptom(migratory_polyarthritis),
    has_symptom(fever),
    (has_symptom(carditis) ; has_symptom(chorea) ; has_symptom(subcutaneous_nodules) ; has_symptom(erythema_marginatum)).

% --- Neurological ---
likely_disease(transient_ischaemic_attack) :-
    has_symptom(focal_neurological_deficit),
    has_symptom(complete_resolution),
    \+ has_symptom(headache).

likely_disease(subarachnoid_haemorrhage) :-
    has_symptom(thunderclap_headache),
    (has_symptom(neck_stiffness) ; has_symptom(photophobia) ; has_symptom(vomiting)).

likely_disease(subdural_haematoma) :-
    has_symptom(headache),
    has_symptom(progressive_confusion),
    (risk_factor(head_trauma) ; risk_factor(anticoagulation) ; demographic(age_group, elderly)).

likely_disease(bells_palsy) :-
    has_symptom(unilateral_facial_weakness),
    has_symptom(sudden_onset),
    \+ has_symptom(ear_vesicles),
    \+ has_symptom(limb_weakness).

likely_disease(guillain_barre_syndrome) :-
    has_symptom(ascending_weakness),
    has_symptom(areflexia),
    (has_symptom(recent_viral_infection) ; has_symptom(recent_gastroenteritis)).

likely_disease(myasthenia_gravis) :-
    has_symptom(fatigable_weakness),
    has_symptom(ptosis),
    (has_symptom(diplopia) ; has_symptom(dysphagia) ; has_symptom(proximal_limb_weakness)).

likely_disease(multiple_sclerosis) :-
    has_symptom(relapsing_remitting_symptoms),
    (has_symptom(visual_loss_one_eye) ; has_symptom(limb_weakness) ; has_symptom(sensory_disturbance)),
    demographic(age_group, young_adult).

likely_disease(parkinsons_disease) :-
    has_symptom(resting_tremor),
    has_symptom(bradykinesia),
    (has_symptom(rigidity) ; has_symptom(postural_instability)).

likely_disease(motor_neurone_disease) :-
    has_symptom(progressive_weakness),
    has_symptom(fasciculations),
    has_symptom(dysarthria),
    \+ has_symptom(sensory_loss).

likely_disease(trigeminal_neuralgia) :-
    has_symptom(severe_unilateral_facial_pain),
    has_symptom(electric_shock_pain),
    has_symptom(trigger_zone_sensitivity).

likely_disease(cluster_headache) :-
    has_symptom(unilateral_periorbital_pain),
    has_symptom(lacrimation),
    has_symptom(rhinorrhoea),
    demographic(sex, male).

likely_disease(idiopathic_intracranial_hypertension) :-
    has_symptom(headache),
    has_symptom(visual_disturbance),
    has_symptom(pulsatile_tinnitus),
    demographic(bmi, obese),
    demographic(sex, female).

likely_disease(cauda_equina_syndrome) :-
    has_symptom(saddle_anaesthesia),
    (has_symptom(bladder_dysfunction) ; has_symptom(bowel_dysfunction)),
    has_symptom(bilateral_leg_weakness).

likely_disease(normal_pressure_hydrocephalus) :-
    has_symptom(gait_disturbance),
    has_symptom(urinary_incontinence),
    has_symptom(cognitive_decline),
    demographic(age_group, elderly).

% --- Endocrine ---
likely_disease(hypothyroidism) :-
    has_symptom(fatigue),
    has_symptom(weight_gain),
    has_symptom(cold_intolerance),
    (has_symptom(constipation) ; has_symptom(dry_skin) ; has_symptom(bradycardia)).

likely_disease(hyperthyroidism) :-
    has_symptom(weight_loss),
    has_symptom(palpitations),
    has_symptom(heat_intolerance),
    (has_symptom(tremor) ; has_symptom(diarrhoea) ; has_symptom(exophthalmos)).

likely_disease(thyroid_storm) :-
    has_symptom(hyperthermia),
    has_symptom(tachycardia),
    has_symptom(agitation),
    risk_factor(untreated_hyperthyroidism).

likely_disease(myxoedema_coma) :-
    has_symptom(hypothermia),
    has_symptom(reduced_consciousness),
    has_symptom(bradycardia),
    risk_factor(untreated_hypothyroidism).

likely_disease(addisons_disease) :-
    has_symptom(fatigue),
    has_symptom(weight_loss),
    has_symptom(postural_hypotension),
    has_symptom(hyperpigmentation).

likely_disease(adrenal_crisis) :-
    has_symptom(hypotension),
    has_symptom(vomiting),
    has_symptom(severe_abdominal_pain),
    risk_factor(adrenal_insufficiency).

likely_disease(cushing_syndrome) :-
    has_symptom(central_obesity),
    has_symptom(purple_striae),
    has_symptom(proximal_myopathy),
    (has_symptom(hypertension) ; has_symptom(hyperglycaemia)).

likely_disease(phaeochromocytoma) :-
    has_symptom(paroxysmal_hypertension),
    has_symptom(palpitations),
    has_symptom(headache),
    has_symptom(sweating).

likely_disease(diabetic_ketoacidosis) :-
    has_symptom(polyuria),
    has_symptom(polydipsia),
    has_symptom(fruity_breath),
    (has_symptom(vomiting) ; vital(glucose_mmol, G), number(G), G > 11.0),
    risk_factor(type1_diabetes).

likely_disease(hyperosmolar_hyperglycaemic_state) :-
    has_symptom(polyuria),
    has_symptom(polydipsia),
    has_symptom(confusion),
    vital(glucose_mmol, G), number(G), G > 30.0,
    \+ has_symptom(fruity_breath).

likely_disease(hypoglycaemia) :-
    vital(glucose_mmol, G), number(G), G < 3.0,
    (has_symptom(sweating) ; has_symptom(tremor) ; has_symptom(confusion) ; has_symptom(palpitations)).

likely_disease(siadh) :-
    vital(sodium_mmol, Na), number(Na), Na < 130,
    \+ has_symptom(oedema),
    \+ has_symptom(dehydration_signs).

likely_disease(primary_hyperaldosteronism) :-
    has_symptom(hypertension),
    vital(potassium_mmol, K), number(K), K < 3.5,
    \+ risk_factor(diuretic_use).

% --- Renal ---
likely_disease(acute_kidney_injury) :-
    vital(creatinine_umol, Cr), number(Cr), Cr > 150,
    (has_symptom(oliguria) ; has_symptom(anuria) ; has_symptom(oedema)).

likely_disease(nephrotic_syndrome) :-
    has_symptom(oedema),
    has_symptom(frothy_urine),
    has_symptom(hypoalbuminaemia).

likely_disease(urolithiasis) :-
    has_symptom(loin_to_groin_pain),
    has_symptom(haematuria),
    has_symptom(colicky_pain).

likely_disease(glomerulonephritis) :-
    has_symptom(haematuria),
    has_symptom(hypertension),
    has_symptom(oedema),
    \+ has_symptom(colicky_pain).

% --- Haematological ---
likely_disease(iron_deficiency_anaemia) :-
    has_symptom(fatigue),
    has_symptom(pallor),
    (has_symptom(pica) ; has_symptom(koilonychia) ; risk_factor(menorrhagia) ; risk_factor(poor_diet)).

likely_disease(vitamin_b12_deficiency) :-
    has_symptom(fatigue),
    has_symptom(pallor),
    has_symptom(peripheral_neuropathy_symptoms),
    (risk_factor(vegan_diet) ; risk_factor(pernicious_anaemia)).

likely_disease(sickle_cell_crisis) :-
    has_symptom(severe_bone_pain),
    has_symptom(acute_onset),
    risk_factor(sickle_cell_disease).

likely_disease(disseminated_intravascular_coagulation) :-
    has_symptom(bleeding_multiple_sites),
    has_symptom(petechiae),
    (risk_factor(sepsis) ; risk_factor(obstetric_emergency) ; risk_factor(malignancy)).

likely_disease(thrombotic_thrombocytopenic_purpura) :-
    has_symptom(microangiopathic_haemolytic_anaemia),
    has_symptom(thrombocytopaenia),
    has_symptom(neurological_signs),
    has_symptom(fever).

% --- Musculoskeletal ---
likely_disease(gout) :-
    has_symptom(hot_swollen_joint),
    has_symptom(podagra),
    (risk_factor(hyperuricaemia) ; risk_factor(alcohol_use) ; risk_factor(diuretic_use)).

likely_disease(septic_arthritis) :-
    has_symptom(hot_swollen_joint),
    has_symptom(fever),
    has_symptom(restricted_joint_movement),
    \+ has_symptom(podagra).

likely_disease(rheumatoid_arthritis) :-
    has_symptom(symmetrical_joint_pain),
    has_symptom(morning_stiffness),
    has_symptom(small_joint_involvement),
    \+ has_symptom(podagra).

likely_disease(ankylosing_spondylitis) :-
    has_symptom(lower_back_pain),
    has_symptom(morning_stiffness),
    has_symptom(improves_with_exercise),
    demographic(sex, male),
    demographic(age_group, young_adult).

likely_disease(systemic_lupus_erythematosus) :-
    has_symptom(butterfly_rash),
    has_symptom(photosensitivity),
    (has_symptom(joint_pain) ; has_symptom(renal_involvement) ; has_symptom(serositis)).

likely_disease(rhabdomyolysis) :-
    has_symptom(myalgia),
    has_symptom(dark_urine),
    (risk_factor(statin_use) ; risk_factor(extreme_exercise) ; risk_factor(crush_injury)).

likely_disease(compartment_syndrome) :-
    has_symptom(severe_limb_pain),
    has_symptom(pain_on_passive_stretch),
    has_symptom(tight_compartment),
    (risk_factor(fracture) ; risk_factor(cast_application)).

likely_disease(osteoporosis) :-
    has_symptom(fragility_fracture),
    (demographic(sex, female) ; risk_factor(corticosteroid_use)),
    demographic(age_group, elderly).

likely_disease(fibromyalgia) :-
    has_symptom(widespread_musculoskeletal_pain),
    has_symptom(fatigue),
    has_symptom(sleep_disturbance),
    \+ has_symptom(joint_swelling),
    \+ has_symptom(fever).

% --- Infectious / Tropical ---
likely_disease(malaria) :-
    has_symptom(cyclical_fever),
    has_symptom(rigors),
    (risk_factor(travel_endemic_area) ; has_symptom(splenomegaly)).

likely_disease(typhoid) :-
    has_symptom(step_ladder_fever),
    has_symptom(relative_bradycardia),
    (has_symptom(rose_spots) ; has_symptom(splenomegaly)),
    risk_factor(travel_developing_world).

likely_disease(dengue_fever) :-
    has_symptom(fever),
    has_symptom(retro_orbital_pain),
    has_symptom(severe_myalgia),
    (has_symptom(rash) ; vital(platelets_x9, P), number(P), P < 100),
    risk_factor(travel_endemic_area).

likely_disease(leptospirosis) :-
    has_symptom(fever),
    has_symptom(severe_myalgia),
    has_symptom(conjunctival_suffusion),
    risk_factor(water_animal_exposure).

likely_disease(rabies) :-
    has_symptom(hydrophobia),
    has_symptom(aerophobia),
    has_symptom(agitation),
    risk_factor(animal_bite).

likely_disease(tetanus) :-
    has_symptom(trismus),
    has_symptom(opisthotonus),
    has_symptom(muscle_spasms),
    risk_factor(unvaccinated).

likely_disease(cholera) :-
    has_symptom(rice_water_diarrhoea),
    has_symptom(rapid_dehydration),
    \+ has_symptom(fever).

likely_disease(epstein_barr_virus) :-
    has_symptom(pharyngitis),
    has_symptom(cervical_lymphadenopathy),
    has_symptom(splenomegaly),
    demographic(age_group, young_adult).

likely_disease(cryptococcal_meningitis) :-
    has_symptom(headache),
    has_symptom(fever),
    has_symptom(neck_stiffness),
    risk_factor(hiv_aids).

likely_disease(pneumocystis_pneumonia) :-
    has_symptom(dyspnoea),
    has_symptom(dry_cough),
    has_symptom(fever),
    risk_factor(hiv_aids).

% --- Gynaecological / Obstetric ---
likely_disease(preeclampsia) :-
    vital(sbp, SBP), number(SBP), SBP >= 140,
    has_symptom(proteinuria),
    demographic(obstetric, pregnant).

likely_disease(eclampsia) :-
    has_symptom(seizure),
    demographic(obstetric, pregnant),
    (vital(sbp, SBP), number(SBP), SBP >= 140 ; has_symptom(proteinuria)).

likely_disease(placental_abruption) :-
    has_symptom(painful_vaginal_bleeding),
    has_symptom(rigid_tender_uterus),
    demographic(obstetric, pregnant).

likely_disease(cord_prolapse) :-
    has_symptom(fetal_bradycardia),
    has_symptom(ruptured_membranes),
    demographic(obstetric, pregnant).

likely_disease(postpartum_haemorrhage) :-
    has_symptom(heavy_vaginal_bleeding),
    demographic(obstetric, postpartum),
    (has_symptom(uterine_atony) ; has_symptom(retained_placenta)).

likely_disease(endometriosis) :-
    has_symptom(dysmenorrhoea),
    has_symptom(deep_dyspareunia),
    (has_symptom(infertility) ; has_symptom(chronic_pelvic_pain)).

likely_disease(pelvic_inflammatory_disease) :-
    has_symptom(pelvic_pain),
    has_symptom(fever),
    has_symptom(cervical_motion_tenderness),
    demographic(sex, female).

likely_disease(ovarian_torsion) :-
    has_symptom(sudden_severe_pelvic_pain),
    has_symptom(nausea),
    has_symptom(vomiting),
    demographic(sex, female).

likely_disease(hyperemesis_gravidarum) :-
    has_symptom(severe_vomiting),
    has_symptom(weight_loss),
    demographic(obstetric, pregnant),
    \+ has_symptom(fever).

% --- Paediatric ---
likely_disease(kawasaki_disease) :-
    has_symptom(fever),
    has_symptom(strawberry_tongue),
    (has_symptom(bilateral_conjunctivitis) ; has_symptom(cervical_lymphadenopathy) ; has_symptom(periungual_desquamation)),
    demographic(age_group, child).

likely_disease(intussusception) :-
    has_symptom(episodic_abdominal_pain),
    has_symptom(redcurrant_jelly_stool),
    has_symptom(palpable_abdominal_mass),
    demographic(age_group, child).

likely_disease(bronchiolitis) :-
    has_symptom(wheeze),
    has_symptom(cough),
    has_symptom(tachypnoea),
    demographic(age_group, infant).

likely_disease(febrile_convulsion) :-
    has_symptom(seizure),
    has_symptom(fever),
    demographic(age_group, child),
    \+ has_symptom(neck_stiffness).

likely_disease(neonatal_sepsis) :-
    has_symptom(poor_feeding),
    has_symptom(temperature_instability),
    (has_symptom(bulging_fontanelle) ; has_symptom(apnoea)),
    demographic(age_group, neonate).

likely_disease(pyloric_stenosis) :-
    has_symptom(projectile_vomiting),
    has_symptom(hungry_after_vomiting),
    demographic(age_group, infant),
    demographic(sex, male).
