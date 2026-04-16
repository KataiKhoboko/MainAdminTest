% =========================================================
% red_flag_rules.pl
% Red Flag Detection Rules and Labels
% =========================================================

:- use_module(library(lists)).

% =========================================================
% RED FLAG RULES
% =========================================================

% --- Vital Sign Red Flags ---
red_flag(low_oxygen) :-
    vital(spo2, V), number(V), V =< 92.

red_flag(very_high_fever) :-
    vital(temperature_c, T), number(T), T >= 39.5.

red_flag(very_high_heart_rate) :-
    vital(heart_rate, HR), number(HR), HR >= 130.

red_flag(very_low_heart_rate) :-
    vital(heart_rate, HR), number(HR), HR =< 40.

red_flag(very_high_bp) :-
    vital(sbp, SBP), number(SBP), SBP >= 180.

red_flag(very_low_bp) :-
    vital(sbp, SBP), number(SBP), SBP =< 90.

red_flag(very_low_glucose) :-
    vital(glucose_mmol, G), number(G), G < 3.0.

red_flag(very_high_glucose) :-
    vital(glucose_mmol, G), number(G), G > 25.0.

red_flag(very_high_respiratory_rate) :-
    vital(respiratory_rate, RR), number(RR), RR >= 30.

red_flag(very_low_temperature) :-
    vital(temperature_c, T), number(T), T < 35.0.

% --- Neurological Red Flags ---
red_flag(meningeal_signs) :-
    has_symptom(headache),
    has_symptom(fever),
    has_symptom(neck_stiffness).

red_flag(thunderclap_headache) :-
    has_symptom(thunderclap_headache).

red_flag(sudden_focal_neurology) :-
    has_symptom(sudden_onset),
    (has_symptom(facial_droop) ; has_symptom(arm_weakness) ; has_symptom(speech_difficulty)).

red_flag(seizure_in_adult) :-
    has_symptom(seizure),
    demographic(age_group, adult).

red_flag(altered_consciousness) :-
    (has_symptom(confusion) ; has_symptom(unconsciousness) ; has_symptom(fluctuating_consciousness)).

red_flag(pupils_unequal) :-
    has_symptom(unequal_pupils).

red_flag(ascending_paralysis) :-
    has_symptom(ascending_weakness),
    has_symptom(areflexia).

% --- Airway Red Flags ---
red_flag(airway_swelling) :-
    has_symptom(shortness_of_breath),
    (has_symptom(lip_swelling) ; has_symptom(tongue_swelling) ; has_symptom(throat_swelling)).

red_flag(stridor_with_fever) :-
    has_symptom(stridor),
    has_symptom(fever).

red_flag(foreign_body_choking) :-
    has_symptom(sudden_choking),
    has_symptom(stridor).

red_flag(ludwig_angina_signs) :-
    has_symptom(floor_of_mouth_swelling),
    has_symptom(trismus).

% --- Cardiovascular Red Flags ---
red_flag(chest_pain_breathing) :-
    has_symptom(chest_pain),
    has_symptom(shortness_of_breath).

red_flag(tearing_chest_pain_radiation) :-
    has_symptom(tearing_chest_pain),
    has_symptom(radiates_to_back).

red_flag(haemodynamic_instability) :-
    vital(sbp, SBP), number(SBP), SBP =< 90,
    (has_symptom(rapid_heart_rate) ; has_symptom(cold_extremities)).

red_flag(pulsatile_mass_collapse) :-
    has_symptom(pulsatile_abdominal_mass),
    vital(sbp, SBP), number(SBP), SBP =< 90.

red_flag(broad_complex_tachycardia) :-
    has_symptom(palpitations),
    has_symptom(rapid_heart_rate),
    (has_symptom(loss_of_consciousness) ; has_symptom(chest_pain)).

% --- Respiratory Red Flags ---
red_flag(severe_respiratory_distress) :-
    has_symptom(shortness_of_breath),
    vital(spo2, V), number(V), V =< 92.

red_flag(tension_pneumothorax) :-
    has_symptom(sudden_chest_pain),
    has_symptom(shortness_of_breath),
    has_symptom(tracheal_deviation).

red_flag(haemoptysis_with_weight_loss) :-
    has_symptom(hemoptysis),
    has_symptom(weight_loss).

% --- Abdominal Red Flags ---
red_flag(right_lower_abdominal_pain) :-
    has_symptom(lower_right_abdominal_pain),
    (has_symptom(fever) ; has_symptom(vomiting)).

red_flag(peritonism) :-
    has_symptom(abdominal_rigidity),
    has_symptom(severe_abdominal_pain).

red_flag(upper_gi_bleed) :-
    (has_symptom(hematemesis) ; has_symptom(dark_stool)),
    vital(sbp, SBP), number(SBP), SBP =< 100.

red_flag(ruptured_aortic_aneurysm) :-
    has_symptom(pulsatile_abdominal_mass),
    has_symptom(severe_abdominal_pain),
    has_symptom(hypotension_symptom).

red_flag(charcots_triad) :-
    has_symptom(right_upper_quadrant_pain),
    has_symptom(fever),
    has_symptom(jaundice).

red_flag(mesenteric_ischaemia_signs) :-
    has_symptom(severe_abdominal_pain),
    has_symptom(pain_out_of_proportion).

% --- Obstetric / Gynaecological Red Flags ---
red_flag(ectopic_collapse) :-
    has_symptom(vaginal_bleeding),
    has_symptom(lower_abdominal_pain),
    demographic(pregnant, yes),
    vital(sbp, SBP), number(SBP), SBP =< 90.

red_flag(antepartum_haemorrhage) :-
    has_symptom(vaginal_bleeding),
    demographic(pregnant, yes),
    demographic(gestation_weeks, W), number(W), W >= 20.

red_flag(preeclampsia_severe) :-
    has_symptom(severe_headache),
    has_symptom(visual_disturbances),
    demographic(pregnant, yes).

% --- Haematological Red Flags ---
red_flag(purpura_fever) :-
    has_symptom(purpuric_rash),
    has_symptom(fever).

red_flag(spontaneous_bleeding) :-
    has_symptom(bruising_easily),
    has_symptom(spontaneous_haemorrhage).

red_flag(thrombocytopenia_signs) :-
    has_symptom(petechiae),
    has_symptom(spontaneous_haemorrhage).

% --- Metabolic / Endocrine Red Flags ---
red_flag(severe_dehydration) :-
    has_symptom(dry_mouth),
    has_symptom(dizziness),
    has_symptom(weakness).

red_flag(severe_hypoglycemia) :-
    vital(glucose_mmol, G), number(G), G < 2.5,
    has_symptom(confusion).

red_flag(diabetic_ketoacidosis) :-
    has_symptom(deep_rapid_breathing),
    has_symptom(confusion),
    vital(glucose_mmol, G), number(G), G > 14.

red_flag(adrenal_crisis) :-
    has_symptom(hypotension_symptom),
    has_symptom(confusion),
    risk_factor(addisons_disease).

red_flag(hypercalcaemia_crisis) :-
    vital(calcium_mmol, Ca), number(Ca), Ca > 3.5,
    has_symptom(confusion).

red_flag(hyperkalaemia_ecg_changes) :-
    vital(potassium_mmol, K), number(K), K > 6.5.

% --- Dermatological Red Flags ---
red_flag(possible_sepsis_skin) :-
    has_symptom(skin_redness),
    has_symptom(fever),
    has_symptom(skin_warmth).

red_flag(non_blanching_rash) :-
    has_symptom(purpuric_rash),
    \+ has_symptom(rash_blanches).

red_flag(necrotising_fasciitis_signs) :-
    has_symptom(severe_skin_pain),
    has_symptom(skin_crepitus),
    has_symptom(fever).

% --- Infection / Sepsis Red Flags ---
red_flag(sepsis_criteria) :-
    has_symptom(fever),
    vital(heart_rate, HR), number(HR), HR >= 90,
    vital(respiratory_rate, RR), number(RR), RR >= 20.

red_flag(septic_shock) :-
    vital(sbp, SBP), number(SBP), SBP =< 90,
    has_symptom(fever),
    has_symptom(altered_mental_status).

red_flag(viral_haemorrhagic_fever) :-
    has_symptom(fever),
    has_symptom(bleeding).

red_flag(tetanus_signs) :-
    has_symptom(trismus),
    has_symptom(muscle_spasms).

% --- Ophthalmological Red Flags ---
red_flag(acute_vision_loss) :-
    (has_symptom(sudden_vision_loss) ; has_symptom(curtain_vision_loss)).

red_flag(proptosis_with_fever) :-
    has_symptom(proptosis),
    has_symptom(fever).

% --- Toxicological Red Flags ---
red_flag(opioid_triad) :-
    has_symptom(pinpoint_pupils),
    has_symptom(respiratory_depression).

red_flag(organophosphate_toxidrome) :-
    has_symptom(miosis),
    has_symptom(muscle_fasciculations),
    has_symptom(excessive_secretions).

red_flag(co_poisoning_signs) :-
    has_symptom(headache),
    has_symptom(confusion),
    has_symptom(indoor_environment).

red_flag(serotonin_toxidrome) :-
    has_symptom(hyperthermia),
    has_symptom(agitation),
    has_symptom(tremor),
    risk_factor(serotonergic_drugs).

red_flag(nms_signs) :-
    has_symptom(hyperthermia),
    has_symptom(muscle_rigidity),
    risk_factor(antipsychotic_drugs).

% --- Urological Red Flags ---
red_flag(testicular_torsion_signs) :-
    has_symptom(sudden_scrotal_pain),
    has_symptom(testicular_swelling),
    \+ has_symptom(fever).

red_flag(complete_urinary_retention) :-
    has_symptom(inability_to_urinate),
    has_symptom(suprapubic_pain).

% --- Persistent / Cancer Red Flags ---
red_flag(persistent_weight_loss_cough) :-
    has_symptom(persistent_cough),
    has_symptom(weight_loss).

red_flag(unexplained_weight_loss) :-
    has_symptom(weight_loss),
    \+ has_symptom(fever),
    \+ has_symptom(diarrhea).

red_flag(rectal_bleeding_weight_loss) :-
    has_symptom(blood_in_stool),
    has_symptom(weight_loss).

red_flag(postcoital_bleeding) :-
    has_symptom(postcoital_bleeding),
    demographic(sex, female).

red_flag(haemoptysis) :-
    has_symptom(hemoptysis).

red_flag(dysphagia_weight_loss) :-
    has_symptom(dysphagia),
    has_symptom(weight_loss).

red_flag(bone_pain_weight_loss) :-
    has_symptom(bone_pain),
    has_symptom(weight_loss).

% --- Paediatric Red Flags ---
red_flag(infant_high_fever) :-
    vital(temperature_c, T), number(T), T >= 38.0,
    demographic(age_years, A), number(A), A < 3.

red_flag(bulging_fontanelle) :-
    has_symptom(bulging_fontanelle).

red_flag(prolonged_fever_child) :-
    has_symptom(prolonged_fever),
    demographic(age_group, child).

% =========================================================
% RED FLAG LABELS
% =========================================================

red_flag_label(low_oxygen, 'Low oxygen saturation (SpO2 ≤92%)').
red_flag_label(very_high_fever, 'Very high fever (≥39.5°C)').
red_flag_label(very_high_heart_rate, 'Very high heart rate (≥130 bpm)').
red_flag_label(very_low_heart_rate, 'Very low heart rate (≤40 bpm)').
red_flag_label(very_high_bp, 'Very high blood pressure (SBP ≥180 mmHg)').
red_flag_label(very_low_bp, 'Very low blood pressure (SBP ≤90 mmHg) — possible shock').
red_flag_label(very_low_glucose, 'Critically low blood glucose (<3.0 mmol/L)').
red_flag_label(very_high_glucose, 'Critically high blood glucose (>25 mmol/L)').
red_flag_label(very_high_respiratory_rate, 'Very high respiratory rate (≥30 breaths/min)').
red_flag_label(very_low_temperature, 'Hypothermia (core temperature <35°C)').
red_flag_label(meningeal_signs, 'Possible meningeal signs — meningitis risk').
red_flag_label(thunderclap_headache, 'Thunderclap headache — subarachnoid haemorrhage until proven otherwise').
red_flag_label(sudden_focal_neurology, 'Sudden onset focal neurological deficit — stroke protocol').
red_flag_label(seizure_in_adult, 'New seizure in an adult — urgent investigation required').
red_flag_label(altered_consciousness, 'Altered level of consciousness').
red_flag_label(pupils_unequal, 'Unequal pupils — raised intracranial pressure or brainstem injury').
red_flag_label(ascending_paralysis, 'Ascending paralysis — Guillain-Barré syndrome suspect').
red_flag_label(airway_swelling, 'Airway swelling with breathing difficulty — anaphylaxis or angioedema').
red_flag_label(stridor_with_fever, 'Stridor with fever — epiglottitis or croup').
red_flag_label(foreign_body_choking, 'Foreign body airway obstruction — Heimlich manoeuvre').
red_flag_label(ludwig_angina_signs, 'Ludwig\'s angina — imminent airway loss').
red_flag_label(chest_pain_breathing, 'Chest pain with shortness of breath').
red_flag_label(tearing_chest_pain_radiation, 'Tearing chest pain radiating to back — aortic dissection').
red_flag_label(haemodynamic_instability, 'Haemodynamic instability — shock').
red_flag_label(pulsatile_mass_collapse, 'Ruptured aortic aneurysm — immediate surgery').
red_flag_label(broad_complex_tachycardia, 'Broad complex tachycardia — VT risk').
red_flag_label(severe_respiratory_distress, 'Severe respiratory distress with hypoxia').
red_flag_label(tension_pneumothorax, 'Tension pneumothorax — needle decompression').
red_flag_label(haemoptysis_with_weight_loss, 'Haemoptysis with weight loss — malignancy or TB').
red_flag_label(right_lower_abdominal_pain, 'Right lower abdominal pain — possible appendicitis').
red_flag_label(peritonism, 'Peritonism — surgical emergency').
red_flag_label(upper_gi_bleed, 'Upper GI bleeding with hypotension').
red_flag_label(ruptured_aortic_aneurysm, 'Suspected ruptured aortic aneurysm').
red_flag_label(charcots_triad, 'Charcot\'s triad — cholangitis').
red_flag_label(mesenteric_ischaemia_signs, 'Pain disproportionate to examination — mesenteric ischaemia').
red_flag_label(ectopic_collapse, 'Ectopic pregnancy with haemodynamic compromise').
red_flag_label(antepartum_haemorrhage, 'Antepartum haemorrhage').
red_flag_label(preeclampsia_severe, 'Severe pre-eclampsia features').
red_flag_label(purpura_fever, 'Purpuric rash with fever — meningococcal septicaemia').
red_flag_label(spontaneous_bleeding, 'Spontaneous haemorrhage — coagulopathy or haematological emergency').
red_flag_label(thrombocytopenia_signs, 'Petechiae with spontaneous bleeding — thrombocytopenia').
red_flag_label(severe_dehydration, 'Severe dehydration — IV fluids required').
red_flag_label(severe_hypoglycemia, 'Severe hypoglycaemia with confusion').
red_flag_label(diabetic_ketoacidosis, 'Possible diabetic ketoacidosis').
red_flag_label(adrenal_crisis, 'Adrenal crisis — IV hydrocortisone').
red_flag_label(hypercalcaemia_crisis, 'Hypercalcaemia crisis — IV fluids and bisphosphonates').
red_flag_label(hyperkalaemia_ecg_changes, 'Life-threatening hyperkalaemia — IV calcium gluconate').
red_flag_label(possible_sepsis_skin, 'Severe skin infection — possible sepsis').
red_flag_label(non_blanching_rash, 'Non-blanching petechial or purpuric rash').
red_flag_label(necrotising_fasciitis_signs, 'Necrotising fasciitis signs — surgical emergency').
red_flag_label(sepsis_criteria, 'Sepsis criteria met — sepsis bundle within 1 hour').
red_flag_label(septic_shock, 'Septic shock — ICU level care').
red_flag_label(viral_haemorrhagic_fever, 'Viral haemorrhagic fever — strict isolation protocol').
red_flag_label(tetanus_signs, 'Tetanus signs — intensive care and tetanus immunoglobulin').
red_flag_label(acute_vision_loss, 'Acute vision loss — ophthalmological emergency').
red_flag_label(proptosis_with_fever, 'Proptosis with fever — orbital cellulitis').
red_flag_label(opioid_triad, 'Opioid toxidrome — naloxone required').
red_flag_label(organophosphate_toxidrome, 'Organophosphate poisoning — atropine and pralidoxime').
red_flag_label(co_poisoning_signs, 'Carbon monoxide poisoning — 100% oxygen').
red_flag_label(serotonin_toxidrome, 'Serotonin syndrome — stop offending agent').
red_flag_label(nms_signs, 'Neuroleptic malignant syndrome — stop antipsychotic, dantrolene').
red_flag_label(testicular_torsion_signs, 'Testicular torsion — surgery within 6 hours').
red_flag_label(complete_urinary_retention, 'Complete urinary retention — urethral catheterisation').
red_flag_label(persistent_weight_loss_cough, 'Persistent cough with weight loss — TB or malignancy').
red_flag_label(unexplained_weight_loss, 'Unexplained weight loss — investigate for malignancy').
red_flag_label(rectal_bleeding_weight_loss, 'Rectal bleeding with weight loss — colorectal cancer').
red_flag_label(postcoital_bleeding, 'Postcoital bleeding in female — cervical pathology').
red_flag_label(haemoptysis, 'Haemoptysis — requires investigation').
red_flag_label(dysphagia_weight_loss, 'Dysphagia with weight loss — oesophageal or gastric malignancy').
red_flag_label(bone_pain_weight_loss, 'Bone pain with weight loss — malignancy or metastasis').
red_flag_label(infant_high_fever, 'Fever in infant under 3 years — sepsis risk').
red_flag_label(bulging_fontanelle, 'Bulging fontanelle in infant — meningitis or raised ICP').
red_flag_label(prolonged_fever_child, 'Prolonged fever in child — Kawasaki or occult infection').

% =========================================================
% EXTENDED RED FLAG RULES
% =========================================================

% --- Haematological Red Flags ---
red_flag(severe_anaemia) :-
    vital(haemoglobin_g, Hb), number(Hb), Hb < 7.0.

red_flag(critical_thrombocytopaenia) :-
    vital(platelets_x9, P), number(P), P < 20.

red_flag(very_high_wcc) :-
    vital(wcc_x9, WCC), number(WCC), WCC > 30.

red_flag(critical_inr) :-
    vital(inr, INR), number(INR), INR > 4.0.

% --- Electrolyte Red Flags ---
red_flag(severe_hyperkalaemia) :-
    vital(potassium_mmol, K), number(K), K >= 6.5.

red_flag(severe_hypokalaemia) :-
    vital(potassium_mmol, K), number(K), K < 2.5.

red_flag(severe_hyponatraemia) :-
    vital(sodium_mmol, Na), number(Na), Na < 125.

red_flag(severe_hypernatraemia) :-
    vital(sodium_mmol, Na), number(Na), Na > 160.

red_flag(hypercalcaemia_crisis) :-
    vital(calcium_mmol, Ca), number(Ca), Ca > 3.5.

red_flag(severe_metabolic_acidosis) :-
    vital(ph, PH), number(PH), PH < 7.2.

% --- Cardiac Red Flags ---
red_flag(broad_complex_tachycardia) :-
    has_symptom(broad_complex_rhythm),
    vital(heart_rate, HR), number(HR), HR >= 120.

red_flag(complete_heart_block) :-
    vital(heart_rate, HR), number(HR), HR =< 40,
    has_symptom(syncope).

red_flag(tamponade_triad) :-
    has_symptom(hypotension),
    has_symptom(muffled_heart_sounds),
    has_symptom(jugular_venous_distension).

red_flag(acute_left_ventricular_failure) :-
    has_symptom(acute_dyspnoea),
    has_symptom(pink_frothy_sputum),
    (has_symptom(basal_crepitations) ; has_symptom(tachycardia)).

% --- Obstetric Red Flags ---
red_flag(cord_prolapse_sign) :-
    has_symptom(fetal_bradycardia),
    has_symptom(cord_visible_or_palpable),
    demographic(obstetric, pregnant).

red_flag(massive_pph) :-
    has_symptom(heavy_vaginal_bleeding),
    vital(sbp, SBP), number(SBP), SBP < 90,
    demographic(obstetric, postpartum).

red_flag(severe_preeclampsia_signs) :-
    vital(sbp, SBP), number(SBP), SBP >= 160,
    (has_symptom(severe_headache) ; has_symptom(visual_disturbance) ; has_symptom(epigastric_pain)),
    demographic(obstetric, pregnant).

red_flag(eclampsia_seizure) :-
    has_symptom(tonic_clonic_seizure),
    demographic(obstetric, pregnant).

red_flag(amniotic_fluid_embolism_sign) :-
    has_symptom(sudden_cardiovascular_collapse),
    has_symptom(respiratory_distress),
    demographic(obstetric, labour_or_postpartum).

% --- Surgical Red Flags ---
red_flag(peritonism) :-
    has_symptom(rigid_abdomen),
    has_symptom(rebound_tenderness),
    (has_symptom(fever) ; has_symptom(tachycardia)).

red_flag(cauda_equina_emergency) :-
    has_symptom(saddle_anaesthesia),
    (has_symptom(bladder_retention) ; has_symptom(faecal_incontinence)).

red_flag(limb_ischaemia_acute) :-
    has_symptom(pale_cold_limb),
    has_symptom(absent_distal_pulse),
    has_symptom(pain_at_rest).

red_flag(compartment_syndrome_sign) :-
    has_symptom(pain_out_of_proportion),
    has_symptom(pain_on_passive_stretch),
    has_symptom(tense_compartment).

red_flag(open_fracture_sign) :-
    has_symptom(bone_visible_through_wound),
    has_symptom(traumatic_injury).

% --- Endocrine Red Flags ---
red_flag(dka_signs) :-
    vital(glucose_mmol, G), number(G), G > 11.0,
    has_symptom(vomiting),
    has_symptom(fruity_breath).

red_flag(hhs_signs) :-
    vital(glucose_mmol, G), number(G), G > 30.0,
    has_symptom(confusion),
    \+ has_symptom(fruity_breath).

red_flag(adrenal_crisis_sign) :-
    vital(sbp, SBP), number(SBP), SBP < 90,
    has_symptom(vomiting),
    risk_factor(adrenal_insufficiency).

red_flag(thyroid_storm_sign) :-
    vital(temperature_c, T), number(T), T >= 40.0,
    has_symptom(agitation),
    risk_factor(untreated_hyperthyroidism).

% --- Neurological Red Flags (Extended) ---
red_flag(cauda_equina_emergency) :-
    has_symptom(saddle_anaesthesia),
    has_symptom(bladder_dysfunction).

red_flag(spinal_cord_compression) :-
    has_symptom(bilateral_leg_weakness),
    has_symptom(sensory_level),
    (has_symptom(bladder_dysfunction) ; has_symptom(bowel_dysfunction)).

red_flag(cerebral_venous_thrombosis_sign) :-
    has_symptom(headache),
    has_symptom(focal_neurological_deficit),
    (has_symptom(seizure) ; risk_factor(oral_contraceptive_pill) ; risk_factor(hypercoagulable_state)).

red_flag(wernickes_encephalopathy_sign) :-
    has_symptom(confusion),
    has_symptom(ophthalmoplegia),
    has_symptom(ataxia),
    risk_factor(alcohol_use).

% --- Infectious Red Flags ---
red_flag(septic_shock) :-
    vital(sbp, SBP), number(SBP), SBP < 90,
    vital(heart_rate, HR), number(HR), HR > 100,
    vital(temperature_c, T), number(T),
    (T >= 38.3 ; T < 36.0),
    (has_symptom(altered_consciousness) ; has_symptom(oliguria)).

red_flag(meningococcaemia_rash) :-
    has_symptom(non_blanching_petechial_rash),
    has_symptom(fever).

red_flag(necrotising_fasciitis_sign) :-
    has_symptom(severe_skin_pain),
    has_symptom(rapidly_spreading_erythema),
    has_symptom(skin_necrosis).

red_flag(epiglottitis_signs) :-
    has_symptom(drooling),
    has_symptom(stridor),
    has_symptom(tripod_position),
    has_symptom(high_fever).

% --- Ophthalmic Red Flags ---
red_flag(acute_visual_loss_sudden) :-
    has_symptom(sudden_painless_visual_loss).

red_flag(orbital_cellulitis_sign) :-
    has_symptom(proptosis),
    has_symptom(pain_on_eye_movement),
    has_symptom(periorbital_swelling),
    has_symptom(fever).

red_flag(giant_cell_arteritis_sign) :-
    has_symptom(temporal_headache),
    has_symptom(jaw_claudication),
    has_symptom(visual_disturbance),
    demographic(age_group, elderly).

% --- Renal Red Flags ---
red_flag(hyperkalaemia_ecg_changes) :-
    vital(potassium_mmol, K), number(K), K >= 6.0,
    (has_symptom(peaked_t_waves) ; has_symptom(wide_qrs) ; has_symptom(sine_wave_pattern)).

red_flag(acute_severe_uraemia) :-
    vital(urea_mmol, Urea), number(Urea), Urea > 30,
    (has_symptom(pericarditis_signs) ; has_symptom(encephalopathy)).

% --- Oncological Red Flags ---
red_flag(neutropenic_sepsis) :-
    vital(wcc_x9, WCC), number(WCC), WCC < 0.5,
    (vital(temperature_c, T), number(T), T >= 38.0 ; has_symptom(rigors)),
    risk_factor(chemotherapy).

red_flag(superior_vena_cava_obstruction) :-
    has_symptom(facial_swelling),
    has_symptom(arm_swelling),
    has_symptom(plethora),
    (risk_factor(malignancy) ; risk_factor(central_venous_catheter)).

red_flag(spinal_cord_compression_cancer) :-
    has_symptom(back_pain),
    has_symptom(bilateral_leg_weakness),
    risk_factor(known_malignancy).

red_flag(tumour_lysis_syndrome) :-
    vital(potassium_mmol, K), number(K), K >= 6.0,
    vital(urea_mmol, Urea), number(Urea), Urea > 20,
    risk_factor(chemotherapy_recent).

% =========================================================
% RED FLAG LABELS
% =========================================================

red_flag_label(severe_anaemia, 'Haemoglobin critically low (<7.0 g/dL) — transfusion may be required').
red_flag_label(critical_thrombocytopaenia, 'Platelet count critically low (<20 x10^9/L) — risk of spontaneous bleeding').
red_flag_label(very_high_wcc, 'Very high white cell count — consider leukaemia, severe infection, or sepsis').
red_flag_label(critical_inr, 'INR critically elevated (>4.0) — urgent reversal may be required').
red_flag_label(severe_hyperkalaemia, 'Potassium >=6.5 mmol/L — risk of life-threatening cardiac arrhythmia').
red_flag_label(severe_hypokalaemia, 'Potassium <2.5 mmol/L — risk of cardiac arrhythmia and muscle weakness').
red_flag_label(severe_hyponatraemia, 'Sodium <125 mmol/L — risk of cerebral oedema and seizures').
red_flag_label(severe_hypernatraemia, 'Sodium >160 mmol/L — risk of cerebral dehydration and thrombosis').
red_flag_label(hypercalcaemia_crisis, 'Calcium >3.5 mmol/L — risk of cardiac arrhythmia, confusion, renal failure').
red_flag_label(severe_metabolic_acidosis, 'pH <7.2 — severe acidosis; assess for DKA, sepsis, AKI, lactic acidosis').
red_flag_label(broad_complex_tachycardia, 'Broad complex tachycardia — treat as ventricular tachycardia until proven otherwise').
red_flag_label(complete_heart_block, 'Complete heart block with syncope — requires urgent pacing assessment').
red_flag_label(tamponade_triad, 'Becks triad: hypotension, muffled heart sounds, JVD — consider cardiac tamponade').
red_flag_label(acute_left_ventricular_failure, 'Acute pulmonary oedema — requires urgent oxygen, IV diuretics, positioning').
red_flag_label(cord_prolapse_sign, 'Cord prolapse — obstetric emergency; immediate delivery required').
red_flag_label(massive_pph, 'Massive postpartum haemorrhage with haemodynamic compromise — activate major haemorrhage protocol').
red_flag_label(severe_preeclampsia_signs, 'Severe preeclampsia — deliver if at or near term; start magnesium sulphate').
red_flag_label(eclampsia_seizure, 'Eclamptic seizure — administer IV magnesium sulphate; urgent delivery').
red_flag_label(peritonism, 'Signs of peritonitis — urgent surgical review; nil by mouth; IV access and fluids').
red_flag_label(cauda_equina_emergency, 'Cauda equina syndrome — emergency MRI and urgent neurosurgical review within hours').
red_flag_label(limb_ischaemia_acute, 'Acute limb ischaemia — 6-hour window for revascularisation; immediate vascular surgery referral').
red_flag_label(compartment_syndrome_sign, 'Compartment syndrome — emergency fasciotomy may be required; do not elevate limb').
red_flag_label(dka_signs, 'Features consistent with diabetic ketoacidosis — initiate DKA protocol immediately').
red_flag_label(hhs_signs, 'Features consistent with hyperosmolar hyperglycaemic state — cautious IV fluid rehydration').
red_flag_label(adrenal_crisis_sign, 'Adrenal crisis — give hydrocortisone 100mg IV immediately; do not delay for investigations').
red_flag_label(thyroid_storm_sign, 'Thyroid storm — ICU-level care required; propylthiouracil, iodine, beta-blocker, steroids').
red_flag_label(septic_shock, 'Septic shock — initiate sepsis six within 1 hour; IV fluids, antibiotics, blood cultures, lactate').
red_flag_label(meningococcaemia_rash, 'Non-blanching rash with fever — exclude meningococcal disease; treat empirically immediately').
red_flag_label(necrotising_fasciitis_sign, 'Necrotising fasciitis suspected — emergency surgical debridement; high mortality without urgent surgery').
red_flag_label(epiglottitis_signs, 'Acute epiglottitis — do not examine throat; anaesthetic/ENT team to bedside immediately').
red_flag_label(acute_visual_loss_sudden, 'Sudden painless visual loss — ophthalmic emergency; assess for retinal artery occlusion or retinal detachment').
red_flag_label(orbital_cellulitis_sign, 'Orbital cellulitis — IV antibiotics and urgent ophthalmology/ENT review; CT orbits and sinuses').
red_flag_label(giant_cell_arteritis_sign, 'Giant cell arteritis — start prednisolone 40-60mg immediately to protect vision; urgent ESR and CRP').
red_flag_label(neutropenic_sepsis, 'Neutropenic sepsis — give broad-spectrum IV antibiotics within 1 hour; do not wait for culture results').
red_flag_label(superior_vena_cava_obstruction, 'Superior vena cava obstruction — urgent oncology/radiology review; dexamethasone; stenting or radiotherapy').
red_flag_label(spinal_cord_compression_cancer, 'Malignant spinal cord compression — dexamethasone 16mg stat; urgent MRI spine; oncology review').
red_flag_label(tumour_lysis_syndrome, 'Tumour lysis syndrome — IV fluids, allopurinol; consider rasburicase; cardiac monitoring').
