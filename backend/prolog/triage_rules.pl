% =========================================================
% triage_rules.pl
% Triage Classification: Emergency / Urgent / Routine
% =========================================================

:- use_module(library(lists)).

% =========================================================
% TRIAGE RULES
% Five-level triage: resuscitation, emergency, urgent, semi_urgent, routine
% =========================================================

% ---- RESUSCITATION (Immediate) ----
triage(resuscitation) :-
    vital(spo2, V), number(V), V =< 85, !.
triage(resuscitation) :-
    red_flag(opioid_triad), !.
triage(resuscitation) :-
    red_flag(haemodynamic_instability), !.
triage(resuscitation) :-
    red_flag(septic_shock), !.
triage(resuscitation) :-
    has_symptom(cardiac_arrest), !.
triage(resuscitation) :-
    has_symptom(respiratory_arrest), !.
triage(resuscitation) :-
    has_symptom(unconsciousness),
    \+ has_symptom(alcohol_smell), !.
triage(resuscitation) :-
    has_symptom(status_epilepticus), !.

% ---- EMERGENCY (< 10 min) ----
triage(emergency) :-
    red_flag(low_oxygen), !.
triage(emergency) :-
    red_flag(chest_pain_breathing), !.
triage(emergency) :-
    red_flag(airway_swelling), !.
triage(emergency) :-
    red_flag(meningeal_signs), !.
triage(emergency) :-
    red_flag(thunderclap_headache), !.
triage(emergency) :-
    red_flag(sudden_focal_neurology), !.
triage(emergency) :-
    red_flag(tearing_chest_pain_radiation), !.
triage(emergency) :-
    red_flag(pulsatile_mass_collapse), !.
triage(emergency) :-
    red_flag(broad_complex_tachycardia), !.
triage(emergency) :-
    red_flag(tension_pneumothorax), !.
triage(emergency) :-
    red_flag(peritonism), !.
triage(emergency) :-
    red_flag(upper_gi_bleed), !.
triage(emergency) :-
    red_flag(ectopic_collapse), !.
triage(emergency) :-
    red_flag(preeclampsia_severe), !.
triage(emergency) :-
    red_flag(purpura_fever), !.
triage(emergency) :-
    red_flag(severe_hypoglycemia), !.
triage(emergency) :-
    red_flag(diabetic_ketoacidosis), !.
triage(emergency) :-
    red_flag(adrenal_crisis), !.
triage(emergency) :-
    red_flag(hyperkalaemia_ecg_changes), !.
triage(emergency) :-
    red_flag(necrotising_fasciitis_signs), !.
triage(emergency) :-
    red_flag(testicular_torsion_signs), !.
triage(emergency) :-
    red_flag(stridor_with_fever), !.
triage(emergency) :-
    red_flag(foreign_body_choking), !.
triage(emergency) :-
    red_flag(ludwig_angina_signs), !.
triage(emergency) :-
    red_flag(acute_vision_loss), !.
triage(emergency) :-
    red_flag(proptosis_with_fever), !.
triage(emergency) :-
    red_flag(co_poisoning_signs), !.
triage(emergency) :-
    red_flag(serotonin_toxidrome), !.
triage(emergency) :-
    red_flag(nms_signs), !.
triage(emergency) :-
    red_flag(viral_haemorrhagic_fever), !.
triage(emergency) :-
    red_flag(tetanus_signs), !.
triage(emergency) :-
    red_flag(ruptured_aortic_aneurysm), !.
triage(emergency) :-
    red_flag(ascending_paralysis), !.
triage(emergency) :-
    red_flag(organophosphate_toxidrome), !.
triage(emergency) :-
    red_flag(non_blanching_rash), !.
triage(emergency) :-
    likely_disease(myocardial_infarction), !.
triage(emergency) :-
    likely_disease(pulmonary_embolism), !.
triage(emergency) :-
    likely_disease(anaphylaxis), !.
triage(emergency) :-
    likely_disease(stroke), !.
triage(emergency) :-
    likely_disease(aortic_dissection), !.
triage(emergency) :-
    likely_disease(subarachnoid_hemorrhage), !.
triage(emergency) :-
    likely_disease(epiglottitis), !.
triage(emergency) :-
    likely_disease(heat_stroke), !.
triage(emergency) :-
    likely_disease(opioid_overdose), !.
triage(emergency) :-
    likely_disease(peritonitis), !.
triage(emergency) :-
    likely_disease(mesenteric_ischemia), !.
triage(emergency) :-
    likely_disease(ventricular_tachycardia), !.
triage(emergency) :-
    likely_disease(ebola_suspect), !.
triage(emergency) :-
    likely_disease(rabies_exposure), !.

% ---- URGENT (< 30 min) ----
triage(urgent) :-
    red_flag(very_high_fever), !.
triage(urgent) :-
    red_flag(very_high_heart_rate), !.
triage(urgent) :-
    red_flag(very_low_heart_rate), !.
triage(urgent) :-
    red_flag(very_high_bp), !.
triage(urgent) :-
    red_flag(very_high_respiratory_rate), !.
triage(urgent) :-
    red_flag(severe_dehydration), !.
triage(urgent) :-
    red_flag(possible_sepsis_skin), !.
triage(urgent) :-
    red_flag(right_lower_abdominal_pain), !.
triage(urgent) :-
    red_flag(seizure_in_adult), !.
triage(urgent) :-
    red_flag(altered_consciousness), !.
triage(urgent) :-
    red_flag(sepsis_criteria), !.
triage(urgent) :-
    red_flag(pupils_unequal), !.
triage(urgent) :-
    red_flag(mesenteric_ischaemia_signs), !.
triage(urgent) :-
    red_flag(antepartum_haemorrhage), !.
triage(urgent) :-
    red_flag(spontaneous_bleeding), !.
triage(urgent) :-
    red_flag(thrombocytopenia_signs), !.
triage(urgent) :-
    red_flag(complete_urinary_retention), !.
triage(urgent) :-
    red_flag(infant_high_fever), !.
triage(urgent) :-
    red_flag(bulging_fontanelle), !.
triage(urgent) :-
    red_flag(charcots_triad), !.
triage(urgent) :-
    red_flag(haemoptysis), !.
triage(urgent) :-
    likely_disease(pneumonia), !.
triage(urgent) :-
    likely_disease(pyelonephritis), !.
triage(urgent) :-
    likely_disease(appendicitis), !.
triage(urgent) :-
    likely_disease(malaria), !.
triage(urgent) :-
    likely_disease(meningitis), !.
triage(urgent) :-
    likely_disease(septic_arthritis), !.
triage(urgent) :-
    likely_disease(diabetic_ketoacidosis), !.
triage(urgent) :-
    likely_disease(orbital_cellulitis), !.
triage(urgent) :-
    likely_disease(testicular_torsion), !.
triage(urgent) :-
    likely_disease(compartment_syndrome), !.
triage(urgent) :-
    likely_disease(cholangitis), !.
triage(urgent) :-
    likely_disease(hepatic_abscess), !.
triage(urgent) :-
    likely_disease(hernia_strangulated), !.
triage(urgent) :-
    likely_disease(bowel_obstruction), !.
triage(urgent) :-
    likely_disease(pancreatitis), !.
triage(urgent) :-
    likely_disease(encephalitis), !.
triage(urgent) :-
    likely_disease(subdural_hematoma), !.
triage(urgent) :-
    likely_disease(guillain_barre), !.
triage(urgent) :-
    likely_disease(eclampsia), !.
triage(urgent) :-
    likely_disease(atrial_fibrillation), !.
triage(urgent) :-
    likely_disease(pericarditis), !.
triage(urgent) :-
    likely_disease(myocarditis), !.
triage(urgent) :-
    likely_disease(endocarditis), !.
triage(urgent) :-
    likely_disease(renal_failure_acute), !.
triage(urgent) :-
    likely_disease(nephritic_syndrome), !.
triage(urgent) :-
    likely_disease(ectopic_pregnancy), !.
triage(urgent) :-
    likely_disease(pelvic_inflammatory_disease), !.
triage(urgent) :-
    likely_disease(alcohol_withdrawal), !.
triage(urgent) :-
    likely_disease(dengue_fever), !.
triage(urgent) :-
    likely_disease(typhoid_fever), !.
triage(urgent) :-
    likely_disease(leptospirosis), !.
triage(urgent) :-
    likely_disease(preeclampsia), !.
triage(urgent) :-
    likely_disease(pneumothorax), !.
triage(urgent) :-
    likely_disease(peritonsillar_abscess), !.
triage(urgent) :-
    likely_disease(osteomyelitis), !.
triage(urgent) :-
    has_symptom(shortness_of_breath), !.
triage(urgent) :-
    has_symptom(severe_pain), !.
triage(urgent) :-
    has_symptom(altered_mental_status), !.

% ---- SEMI-URGENT (< 2 hours) ----
triage(semi_urgent) :-
    likely_disease(asthma_exacerbation), !.
triage(semi_urgent) :-
    likely_disease(copd_exacerbation), !.
triage(semi_urgent) :-
    likely_disease(cellulitis), !.
triage(semi_urgent) :-
    likely_disease(hypertensive_urgency), !.
triage(semi_urgent) :-
    likely_disease(heart_failure_exacerbation), !.
triage(semi_urgent) :-
    likely_disease(dvt), !.
triage(semi_urgent) :-
    likely_disease(nephrotic_syndrome), !.
triage(semi_urgent) :-
    likely_disease(renal_stone), !.
triage(semi_urgent) :-
    likely_disease(cholecystitis), !.
triage(semi_urgent) :-
    likely_disease(diverticulitis), !.
triage(semi_urgent) :-
    likely_disease(epilepsy_seizure), !.
triage(semi_urgent) :-
    likely_disease(tia), !.
triage(semi_urgent) :-
    likely_disease(pulmonary_embolism), !.
triage(semi_urgent) :-
    likely_disease(hypoglycemia), !.
triage(semi_urgent) :-
    likely_disease(dehydration), !.
triage(semi_urgent) :-
    likely_disease(acute_psychosis), !.
triage(semi_urgent) :-
    likely_disease(serotonin_syndrome), !.
triage(semi_urgent) :-
    likely_disease(alcohol_intoxication), !.
triage(semi_urgent) :-
    likely_disease(pheochromocytoma), !.
triage(semi_urgent) :-
    likely_disease(stimulant_toxicity), !.
triage(semi_urgent) :-
    likely_disease(placenta_previa), !.
triage(semi_urgent) :-
    likely_disease(miscarriage), !.
triage(semi_urgent) :-
    likely_disease(rhabdomyolysis), !.
triage(semi_urgent) :-
    likely_disease(cholangitis), !.
triage(semi_urgent) :-
    likely_disease(kawasaki_disease), !.
triage(semi_urgent) :-
    red_flag(prolonged_fever_child), !.

% ---- ROUTINE ----
triage(routine).

% =========================================================
% TRIAGE LABEL HELPER
% =========================================================

triage_label(resuscitation, 'Resuscitation — Immediate Life-Saving Intervention Required').
triage_label(emergency, 'Emergency — Seen within 10 minutes').
triage_label(urgent, 'Urgent — Seen within 30 minutes').
triage_label(semi_urgent, 'Semi-Urgent — Seen within 2 hours').
triage_label(routine, 'Routine — Seen within 4 hours').

% =========================================================
% API-STYLE QUERY PREDICATES
% =========================================================

result_triage(Level, Label) :-
    triage(Level),
    triage_label(Level, Label).

% =========================================================
% EXTENDED TRIAGE — PAEDIATRIC SPECIFIC
% =========================================================

triage_paediatric(resuscitation) :-
    vital(heart_rate, HR), number(HR),
    demographic(age_group, infant),
    (HR < 60 ; HR > 180), !.

triage_paediatric(resuscitation) :-
    vital(respiratory_rate, RR), number(RR),
    demographic(age_group, infant),
    RR > 70, !.

triage_paediatric(resuscitation) :-
    has_symptom(apnoea),
    demographic(age_group, infant), !.

triage_paediatric(resuscitation) :-
    has_symptom(status_epilepticus),
    demographic(age_group, child), !.

triage_paediatric(emergency) :-
    has_symptom(stridor),
    demographic(age_group, child), !.

triage_paediatric(emergency) :-
    has_symptom(bulging_fontanelle),
    has_symptom(fever),
    demographic(age_group, neonate), !.

triage_paediatric(emergency) :-
    has_symptom(non_blanching_petechial_rash),
    demographic(age_group, child), !.

triage_paediatric(emergency) :-
    has_symptom(cyanosis),
    demographic(age_group, child), !.

triage_paediatric(emergency) :-
    likely_disease(intussusception), !.

triage_paediatric(urgent) :-
    has_symptom(fever),
    demographic(age_group, neonate), !.

triage_paediatric(urgent) :-
    has_symptom(febrile_seizure),
    \+ has_symptom(status_epilepticus), !.

triage_paediatric(urgent) :-
    has_symptom(poor_feeding),
    demographic(age_group, neonate), !.

triage_paediatric(urgent) :-
    has_symptom(projectile_vomiting),
    demographic(age_group, infant), !.

triage_paediatric(urgent) :-
    likely_disease(kawasaki_disease), !.

% =========================================================
% MODIFIED EARLY WARNING SCORE INTEGRATION
% mews_score(Parameter, Value, Score)
% =========================================================

mews_score(sbp, V, 3) :- number(V), V =< 70.
mews_score(sbp, V, 2) :- number(V), V >= 71, V =< 80.
mews_score(sbp, V, 1) :- number(V), V >= 81, V =< 100.
mews_score(sbp, V, 0) :- number(V), V >= 101, V =< 199.
mews_score(sbp, V, 2) :- number(V), V >= 200.

mews_score(heart_rate, V, 2) :- number(V), V =< 40.
mews_score(heart_rate, V, 1) :- number(V), V >= 41, V =< 50.
mews_score(heart_rate, V, 0) :- number(V), V >= 51, V =< 100.
mews_score(heart_rate, V, 1) :- number(V), V >= 101, V =< 110.
mews_score(heart_rate, V, 2) :- number(V), V >= 111, V =< 129.
mews_score(heart_rate, V, 3) :- number(V), V >= 130.

mews_score(respiratory_rate, V, 2) :- number(V), V < 9.
mews_score(respiratory_rate, V, 1) :- number(V), V >= 9, V =< 14.
mews_score(respiratory_rate, V, 0) :- number(V), V >= 15, V =< 20.
mews_score(respiratory_rate, V, 2) :- number(V), V >= 21, V =< 29.
mews_score(respiratory_rate, V, 3) :- number(V), V >= 30.

mews_score(temperature_c, V, 2) :- number(V), V < 35.0.
mews_score(temperature_c, V, 0) :- number(V), V >= 35.0, V =< 38.4.
mews_score(temperature_c, V, 2) :- number(V), V >= 38.5.

mews_score(consciousness, alert, 0).
mews_score(consciousness, responds_to_voice, 1).
mews_score(consciousness, responds_to_pain, 2).
mews_score(consciousness, unresponsive, 3).

% Compute total MEWS from asserted vitals
compute_mews(Total) :-
    (vital(sbp, SBP) -> mews_score(sbp, SBP, S1) ; S1 = 0),
    (vital(heart_rate, HR) -> mews_score(heart_rate, HR, S2) ; S2 = 0),
    (vital(respiratory_rate, RR) -> mews_score(respiratory_rate, RR, S3) ; S3 = 0),
    (vital(temperature_c, T) -> mews_score(temperature_c, T, S4) ; S4 = 0),
    Total is S1 + S2 + S3 + S4.

mews_action(Total, 'Continue routine monitoring') :- Total =< 1.
mews_action(Total, 'Increase monitoring frequency; notify nurse in charge') :- Total >= 2, Total =< 3.
mews_action(Total, 'Immediate medical review required') :- Total >= 4, Total =< 5.
mews_action(Total, 'Consider urgent HDU/ICU review and intervention') :- Total >= 6.

% =========================================================
% SEPSIS SIX PROTOCOL
% sepsis_six_action(Action, TimeTarget)
% =========================================================

sepsis_six_action('Give high-flow oxygen (target SpO2 94-98%)', 'Within 15 minutes').
sepsis_six_action('Take blood cultures (minimum two sets)', 'Before antibiotics').
sepsis_six_action('Give IV antibiotics per local protocol', 'Within 1 hour of recognition').
sepsis_six_action('Give IV fluid challenge (500mL crystalloid if hypotensive)', 'Within 30 minutes').
sepsis_six_action('Check serum lactate and repeat if elevated', 'Within 30 minutes').
sepsis_six_action('Monitor urine output — insert catheter if needed', 'Hourly measurement target').

sepsis_bundle_required :-
    vital(sbp, SBP), number(SBP), SBP < 90,
    vital(heart_rate, HR), number(HR), HR > 100,
    (vital(temperature_c, T), (T >= 38.3 ; T < 36.0) ; has_symptom(rigors)).

% =========================================================
% DISCHARGE SAFETY NETTING
% safety_net(Disease, Symptom, Action)
% =========================================================

safety_net(common_cold, persisting_fever_5_days, 'Return to healthcare provider — exclude secondary bacterial infection').
safety_net(common_cold, shortness_of_breath, 'Return urgently — may indicate lower respiratory tract infection or pneumonia').
safety_net(gastroenteritis, haematochezia, 'Return urgently — blood in stool may indicate haemolytic uraemic syndrome or invasive pathogen').
safety_net(gastroenteritis, unable_to_keep_fluids_down_24h, 'Return for assessment — IV fluid rehydration may be required').
safety_net(urinary_tract_infection, loin_pain_fever, 'Return urgently — features of upper UTI/pyelonephritis requiring IV antibiotics').
safety_net(deep_vein_thrombosis, sudden_dyspnoea, 'Attend emergency department immediately — may indicate pulmonary embolism').
safety_net(headache, sudden_severe_onset, 'Attend emergency department immediately — exclude subarachnoid haemorrhage').
safety_net(headache, visual_disturbance, 'Return for same-day review — raised intracranial pressure must be excluded').
safety_net(cellulitis, spreading_redness_pain, 'Return same day — rapidly spreading cellulitis may indicate necrotising fasciitis').
safety_net(back_pain, saddle_anaesthesia, 'Attend emergency department immediately — cauda equina syndrome must be excluded').
safety_net(back_pain, bladder_bowel_dysfunction, 'Attend emergency department immediately — cauda equina syndrome emergency').
safety_net(chest_pain, returns_at_rest, 'Attend emergency department — unstable angina requires urgent evaluation').
safety_net(palpitations, syncope_with_palpitations, 'Attend emergency department — syncope with palpitations may indicate dangerous arrhythmia').
safety_net(abdominal_pain, increasing_rigidity, 'Attend emergency department — surgical emergency must be excluded').
safety_net(dizziness, sudden_focal_neurological_signs, 'Attend emergency department immediately — posterior circulation stroke or TIA').
safety_net(preeclampsia, severe_headache_visual_change, 'Attend maternity assessment unit immediately — severe preeclampsia or imminent eclampsia').
safety_net(sickle_cell_crisis, severe_chest_pain_breathlessness, 'Attend emergency department immediately — acute chest syndrome requires urgent management').

% =========================================================
% CLINICAL DECISION RULE: OTTAWA ANKLE RULES
% ottawa_ankle_xray_needed/0 — triggers if bony tenderness in zone of interest plus inability to weight bear
% =========================================================

ottawa_ankle_xray_needed :-
    has_symptom(ankle_injury),
    has_symptom(inability_to_weight_bear_immediately_and_now).

ottawa_ankle_xray_needed :-
    has_symptom(ankle_injury),
    has_symptom(bony_tenderness_posterior_malleolus).

ottawa_midfoot_xray_needed :-
    has_symptom(foot_injury),
    has_symptom(bony_tenderness_navicular_or_5th_metatarsal).

ottawa_midfoot_xray_needed :-
    has_symptom(foot_injury),
    has_symptom(inability_to_weight_bear_immediately_and_now).

% =========================================================
% CHEST PAIN RISK STRATIFICATION — HEART SCORE
% heart_score_component(Variable, Value, Score)
% =========================================================

heart_score_component(history, highly_suspicious, 2).
heart_score_component(history, moderately_suspicious, 1).
heart_score_component(history, slightly_suspicious, 0).

heart_score_component(ecg, significant_st_depression, 2).
heart_score_component(ecg, non_specific_repolarisation, 1).
heart_score_component(ecg, normal, 0).

heart_score_component(age, over_65, 2).
heart_score_component(age, 45_to_65, 1).
heart_score_component(age, under_45, 0).

heart_score_component(risk_factors, three_or_more_or_history_atherosclerosis, 2).
heart_score_component(risk_factors, one_or_two, 1).
heart_score_component(risk_factors, none, 0).

heart_score_component(troponin, over_3x_upper_limit, 2).
heart_score_component(troponin, one_to_3x_upper_limit, 1).
heart_score_component(troponin, within_normal, 0).

heart_score_action(Score, 'Low risk — 0.9 to 1.7% MACE; safe discharge with outpatient follow-up') :- Score =< 3.
heart_score_action(Score, 'Moderate risk — 12 to 16.6% MACE; observe and serial troponins') :- Score >= 4, Score =< 6.
heart_score_action(Score, 'High risk — 50 to 65% MACE; early invasive strategy — cardiology referral') :- Score >= 7.
