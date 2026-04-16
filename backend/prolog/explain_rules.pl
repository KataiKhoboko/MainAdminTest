% =========================================================
% explain_rules.pl
% Disease Explanations / Clinical Reasoning Justifications
% =========================================================

:- use_module(library(lists)).

% because(DiseaseAtom, 'Explanation string').

% --- Respiratory ---
because(common_cold, 'Cough with runny nose or sore throat without fever or respiratory distress suggests a self-limiting upper respiratory viral illness.').
because(influenza, 'Fever with body aches and systemic illness pattern — more severe onset than common cold.').
because(covid19, 'Respiratory symptoms with fever, loss of taste/smell, or shortness of breath suggest COVID-19.').
because(allergic_rhinitis, 'Persistent runny nose with eye irritation and no fever indicates allergic rather than infectious aetiology.').
because(sinusitis, 'Headache with facial pain and nasal symptoms suggests inflammation of the paranasal sinuses.').
because(pharyngitis, 'Sore throat with fever or headache and no nasal symptoms suggests bacterial or viral pharyngeal infection.').
because(tonsillitis, 'Sore throat with fever and swollen tonsils; consider streptococcal cause.').
because(otitis_media, 'Ear pain with fever or hearing loss suggests middle ear infection, common in children.').
because(pneumonia, 'Fever, productive cough, and shortness of breath indicate lower respiratory tract infection.').
because(bronchitis, 'Cough with chest discomfort or fatigue without significant hypoxia suggests bronchial inflammation.').
because(asthma_exacerbation, 'Wheeze and shortness of breath are hallmarks of reversible airway obstruction.').
because(tuberculosis, 'Persistent cough with weight loss and night sweats in a high-risk region is TB until proven otherwise.').
because(whooping_cough, 'Paroxysmal cough with inspiratory whoop or post-tussive vomiting; notifiable disease.').
because(diphtheria, 'Grey pharyngeal membrane with fever and neck swelling carries risk of airway compromise and toxin-mediated cardiac complications.').
because(croup, 'Barking cough with inspiratory stridor in a young child following viral URTI.').
because(epiglottitis, 'Drooling, stridor, severe sore throat, and fever; do not attempt oral examination — airway emergency.').
because(foreign_body_airway, 'Sudden choking with stridor in the absence of fever suggests mechanical obstruction.').
because(acute_laryngitis, 'Hoarseness with sore throat and no stridor suggests vocal cord inflammation.').
because(copd_exacerbation, 'Worsening dyspnoea with increased purulent sputum in a smoker with known or suspected COPD.').
because(pneumothorax, 'Sudden pleuritic chest pain with decreased breath sounds and dyspnoea; consider spontaneous in tall young males.').
because(pleural_effusion, 'Dullness on percussion with diminished breath sounds and dyspnoea suggests fluid in the pleural space.').
because(sarcoidosis, 'Bilateral hilar lymphadenopathy with persistent cough, fatigue, and systemic features; biopsy shows non-caseating granulomata.').
because(interstitial_lung_disease, 'Progressive dyspnoea with bilateral basal crackles and dry cough; multiple causes including fibrosis.').
because(sleep_apnea, 'Witnessed apnoeas with snoring and daytime somnolence; risk of cardiovascular complications.').
because(lung_cancer_suspect, 'Persistent cough with haemoptysis or weight loss in a smoker demands urgent investigation for malignancy.').
because(cor_pulmonale, 'Right heart failure secondary to chronic lung disease; presents with dyspnoea and leg swelling.').

% --- ENT / Eyes ---
because(conjunctivitis, 'Red eyes with discharge or irritation; bacterial, viral, or allergic aetiology.').
because(epistaxis_severe, 'Heavy nosebleed with blood tracking into the throat may require anterior or posterior packing.').
because(retinal_detachment, 'Flashes, floaters, and curtain-like visual field loss are classic features; ophthalmic emergency.').
because(acute_angle_closure_glaucoma, 'Red painful eye with visual halos and raised intraocular pressure; urgent pressure reduction required.').
because(uveitis, 'Painful red eye with photophobia and no discharge; associated with autoimmune conditions.').
because(corneal_ulcer, 'Painful red eye with discharge in a contact lens wearer; risk of vision loss.').
because(orbital_cellulitis, 'Post-septal cellulitis with proptosis, pain on eye movement, and reduced vision is a sight and life-threatening emergency.').
because(dental_abscess, 'Tooth pain with periapical or periodontal abscess formation; risk of spreading to deep neck spaces.').
because(peritonsillar_abscess, 'Uvula deviated away from abscess side with hot potato voice and trismus; requires drainage.').
because(ludwig_angina, 'Bilateral submandibular space infection with floor of mouth swelling and risk of rapid airway loss.').
because(parotitis, 'Parotid gland swelling with fever; consider mumps, bacterial, or obstructive cause.').
because(acoustic_neuroma, 'Unilateral progressive sensorineural hearing loss with tinnitus and dysequilibrium; MRI required.').
because(herpes_zoster_ophthalmicus, 'Unilateral vesicular rash in the ophthalmic division of cranial nerve V with eye involvement; risk of keratitis and vision loss.').

% --- Gastrointestinal ---
because(gastroenteritis, 'Vomiting with diarrhoea and abdominal pain; usually viral or bacterial; ensure hydration.').
because(food_poisoning, 'Acute vomiting, diarrhoea, and abdominal pain following food ingestion; rapid onset suggests toxin-mediated.').
because(gastritis, 'Epigastric discomfort with nausea or heartburn; Helicobacter pylori, NSAIDs, or alcohol common causes.').
because(gerd, 'Burning epigastric or retrosternal pain worsened by lying down or large meals; acid regurgitation.').
because(appendicitis, 'Periumbilical pain migrating to right iliac fossa with fever and nausea; surgical emergency.').
because(hepatitis, 'Jaundice with hepatic tenderness and fatigue; viral, toxic, or autoimmune cause.').
because(peptic_ulcer, 'Epigastric pain with dark stool or haematemesis indicates upper GI bleeding until proven otherwise.').
because(ibs, 'Recurrent abdominal pain with bloating and altered bowel habit without alarm features; diagnosis of exclusion.').
because(crohns_disease, 'Transmural granulomatous inflammation; abdominal pain, diarrhoea, weight loss, and skip lesions on imaging.').
because(ulcerative_colitis, 'Bloody diarrhoea with urgency and mucus; colonic mucosal inflammation from rectum upwards.').
because(bowel_obstruction, 'Absolute constipation, vomiting, and abdominal distension; surgical cause must be excluded.').
because(pancreatitis, 'Severe epigastric pain radiating to the back with raised amylase/lipase; gallstones and alcohol are common causes.').
because(cholecystitis, 'Right upper quadrant pain with fever after fatty meals; positive Murphy sign; gallbladder infection.').
because(cholelithiasis, 'Colicky right upper quadrant pain triggered by fat without fever; gallstones on ultrasound.').
because(cholangitis, 'Charcot\'s triad: fever, jaundice, and right upper quadrant pain; sepsis is a real risk.').
because(liver_cirrhosis, 'Jaundice with ascites and stigmata of chronic liver disease; portal hypertension complications.').
because(ascites, 'Abdominal distension with shifting dullness and fluid wave; cardiac, hepatic, or malignant cause.').
because(hernia_strangulated, 'Irreducible painful lump at hernia site with vomiting; bowel ischaemia risk — urgent surgery required.').
because(diverticulitis, 'Left iliac fossa pain with fever and altered bowel habit; inflamed colonic diverticula.').
because(rectal_bleeding, 'Fresh rectal bleeding without pain or fever requires colonoscopic investigation to exclude malignancy.').
because(peritonitis, 'Generalised abdominal rigidity with fever and rebound tenderness — surgical emergency.').
because(mesenteric_ischemia, 'Severe abdominal pain disproportionate to examination in a patient with atrial fibrillation or vascular disease.').
because(norovirus, 'Acute self-limiting vomiting and diarrhoea; highly contagious; supportive treatment.').
because(rotavirus, 'Watery diarrhoea in an infant or young child; prevented by vaccination.').
because(hemorrhoids, 'Bright red rectal bleeding with anal discomfort; external or internal haemorrhoids.').
because(anal_fissure, 'Severe anal pain on defecation with bright red blood; look for posterior midline tear.').
because(colorectal_cancer_suspect, 'Change in bowel habit, rectal bleeding, and weight loss especially in elderly warrants urgent endoscopy.').
because(celiac_disease, 'Malabsorption with bloating, diarrhoea, and weight loss triggered by gluten; anti-tTG antibodies.').
because(functional_dyspepsia, 'Epigastric discomfort with early satiety, no alarm features; Rome IV criteria.').
because(lactose_intolerance, 'Bloating and diarrhoea after dairy ingestion; due to lactase deficiency.').
because(fatty_liver, 'Right upper quadrant discomfort with obesity; elevated liver enzymes; NAFLD spectrum.').
because(hepatic_abscess, 'Fever with right upper quadrant pain and rigors; amoebic or pyogenic cause; ultrasound confirms.').

% --- Renal / Urological ---
because(uti, 'Burning on micturition with frequency; most commonly E. coli; females more susceptible.').
because(pyelonephritis, 'Urinary symptoms with fever, rigors, and loin pain; upper urinary tract infection.').
because(renal_stone, 'Severe loin-to-groin colicky pain with haematuria; calculi obstruct the ureter.').
because(renal_failure_acute, 'Oliguria with rising urea and creatinine; pre-renal, renal, or post-renal cause.').
because(renal_failure_chronic, 'Progressive decline in renal function with anaemia, fluid overload, and uraemia.').
because(nephrotic_syndrome, 'Massive proteinuria causing hypoalbuminaemia and oedema; frothy urine is characteristic.').
because(nephritic_syndrome, 'Haematuria with hypertension and proteinuria; immune-mediated glomerular disease.').
because(prostatitis, 'Perineal pain with voiding symptoms; acute bacterial prostatitis presents with fever.').
because(epididymitis, 'Scrotal pain and swelling with fever; may follow sexually transmitted or urinary infection.').
because(testicular_torsion, 'Sudden severe scrotal pain in a young male without fever; twisting of the spermatic cord — surgical emergency within 6 hours.').

% --- Gynaecological / Obstetric ---
because(ovarian_cyst, 'Lower abdominal pain with bloating in a female; most are benign; torsion is a complication.').
because(ectopic_pregnancy, 'Abdominal pain with vaginal bleeding and missed period; implantation outside uterus — risk of rupture and haemorrhage.').
because(pelvic_inflammatory_disease, 'Lower abdominal pain, vaginal discharge, and cervical motion tenderness in a sexually active female.').
because(endometriosis, 'Cyclical pelvic pain with dyspareunia; endometrial tissue outside the uterus.').
because(uterine_fibroids, 'Heavy menstrual bleeding with pelvic pressure; benign uterine smooth muscle tumours.').
because(preeclampsia, 'Hypertension with proteinuria in pregnancy; severe features include headache, visual changes, and epigastric pain.').
because(placenta_previa, 'Painless antepartum haemorrhage; placenta overlies the cervical os on ultrasound.').
because(miscarriage, 'Vaginal bleeding and cramping in early pregnancy; most are inevitable or complete.').
because(hyperemesis_gravidarum, 'Severe intractable vomiting in pregnancy causing weight loss and electrolyte disturbance.').
because(morning_sickness, 'Nausea and vomiting in first trimester; self-limiting; distinguish from hyperemesis by absence of weight loss.').
because(cervical_cancer_suspect, 'Postcoital or irregular vaginal bleeding demands cervical examination and smear; HPV association.').
because(breast_cancer_suspect, 'Breast lump especially with skin changes, nipple discharge, or axillary lymphadenopathy warrants urgent imaging and biopsy.').

% --- Cardiovascular ---
because(hypertensive_urgency, 'Severely elevated blood pressure with severe headache or visual changes; organ damage must be excluded.').
because(heart_failure_exacerbation, 'Dyspnoea, orthopnea, and bilateral leg swelling suggest decompensated cardiac failure.').
because(myocardial_infarction, 'Crushing chest pain with radiation and diaphoresis; 12-lead ECG and troponin are essential.').
because(pulmonary_embolism, 'Pleuritic chest pain and dyspnoea with risk factors like DVT or immobility; D-dimer and CTPA.').
because(dvt, 'Unilateral calf swelling with warmth and tenderness; Wells score and Doppler ultrasound.').
because(aortic_dissection, 'Sudden tearing chest pain radiating to the back with pulse differential; CT angiography is diagnostic.').
because(aortic_aneurysm, 'Pulsatile abdominal mass with back pain; risk of rupture — haemodynamic collapse is a red flag.').
because(endocarditis, 'Fever with new murmur, embolic events, and vegetations on echocardiography; Duke criteria.').
because(pericarditis, 'Sharp chest pain worse lying supine, improved by leaning forward; friction rub on auscultation.').
because(myocarditis, 'Chest pain, palpitations, and dyspnoea following viral illness in young patient; troponin may be elevated.').
because(atrial_fibrillation, 'Irregularly irregular pulse with palpitations and dyspnoea; risk of thromboembolic stroke.').
because(ventricular_tachycardia, 'Broad complex tachycardia with chest pain or syncope; risk of degeneration to ventricular fibrillation.').
because(heart_block, 'Bradycardia with dizziness or syncope suggests atrioventricular conduction defect.').
because(peripheral_arterial_disease, 'Calf pain on walking relieved by rest; ABPI and Doppler assessment.').
because(dvt, 'Calf pain with unilateral swelling and warmth; anticoagulation required after confirmation.').

% --- Neurological ---
because(migraine, 'Unilateral throbbing headache with photophobia, nausea, and possible aura; recurrent pattern.').
because(tension_headache, 'Bilateral pressure-like headache associated with stress or neck pain; no neurological features.').
because(meningitis, 'Headache with fever and neck stiffness; Kernig and Brudzinski signs; lumbar puncture if no contraindication.').
because(stroke, 'FAST criteria: facial droop, arm weakness, speech difficulty — emergency thrombolysis window.').
because(tia, 'Transient focal neurological deficit resolving within 24 hours; high early stroke risk — urgent assessment.').
because(subarachnoid_hemorrhage, 'Thunderclap headache (worst-ever) with neck stiffness; non-contrast CT then LP if negative.').
because(subdural_hematoma, 'Headache with confusion or drowsiness after head injury; may present days to weeks later.').
because(encephalitis, 'Fever with confusion and seizure; CSF PCR for HSV; IV aciclovir empirically.').
because(epilepsy_seizure, 'Seizure with post-ictal drowsiness; consider first seizure workup including EEG and MRI.').
because(bells_palsy, 'Sudden unilateral lower motor neurone facial palsy; usually idiopathic; steroids within 72 hours.').
because(guillain_barre, 'Ascending flaccid weakness with loss of reflexes following infection; respiratory monitoring essential.').
because(multiple_sclerosis, 'Relapsing remitting neurological episodes disseminated in time and space; MRI white matter lesions.').
because(parkinsons, 'Resting tremor, bradykinesia, rigidity, and postural instability; dopaminergic deficit.').
because(alzheimers, 'Insidious progressive memory loss and executive dysfunction in elderly; exclude reversible causes.').
because(vertigo, 'Spinning dizziness with nausea and nystagmus; BPPV, vestibular neuritis, or Menière\'s disease.').
because(trigeminal_neuralgia, 'Electric shock-like facial pain triggered by touch, eating, or wind in CN V distribution.').
because(carpal_tunnel, 'Median nerve compression causing hand tingling and thenar wasting, worse at night.').
because(peripheral_neuropathy, 'Distal sensorimotor deficits in a diabetic or heavy drinker; length-dependent pattern.').
because(sciatica, 'Lumbosacral radiculopathy with pain radiating below the knee; SLR positive.').
because(lumbar_disc_herniation, 'Back pain with dermatomal leg pain, weakness, and sensory loss; MRI confirmation.').
because(cervical_spondylosis, 'Neck pain with radiculopathy or myelopathy in middle-aged or older patient.').
because(delirium, 'Acute fluctuating confusion with inattention; precipitated by infection, drugs, or metabolic disturbance.').
because(dementia, 'Gradually progressive global cognitive decline in elderly; exclude reversible causes.').

% --- Musculoskeletal ---
because(osteoarthritis, 'Degenerative joint disease with use-related pain and brief morning stiffness; X-ray shows joint space loss.').
because(rheumatoid_arthritis, 'Symmetrical small joint synovitis with prolonged morning stiffness; RF and anti-CCP positive.').
because(gout, 'Acute monoarthritis of MTP joint with hyperuricaemia; needle-shaped crystals in joint aspirate.').
because(pseudogout, 'Acute crystal arthropathy in large joints; chondrocalcinosis on X-ray; calcium pyrophosphate crystals.').
because(septic_arthritis, 'Hot red swollen joint with fever; joint aspirate is the diagnostic gold standard; surgical washout required.').
because(osteomyelitis, 'Bone pain and local swelling with fever; MRI is the most sensitive imaging modality.').
because(rhabdomyolysis, 'Severe muscle pain with dark urine (myoglobinuria) and markedly elevated CK; IV hydration essential.').
because(fibromyalgia, 'Chronic widespread pain with tender points, fatigue, and sleep disturbance; diagnosis of exclusion.').
because(polymyalgia_rheumatica, 'Proximal shoulder and hip girdle stiffness and pain in elderly; dramatic response to steroids; exclude GCA.').
because(ankylosing_spondylitis, 'Inflammatory back pain in young adults worse at rest and improved by exercise; HLA-B27 association.').
because(reactive_arthritis, 'Arthritis following gastrointestinal or genitourinary infection; classic triad with urethritis and conjunctivitis.').
because(compartment_syndrome, 'Severe limb pain with tense swelling and pain on passive stretch after injury; fasciotomy required.').
because(bursitis, 'Localised swelling and tenderness over a bursa from overuse or trauma; no systemic features.').
because(plantar_fasciitis, 'Inferior heel pain worst on first steps in the morning; insertion tendinopathy.').
because(achilles_tendinopathy, 'Posterior heel pain and swelling related to activity; insertional or mid-portion.').
because(rotator_cuff_tear, 'Shoulder pain with weakness on abduction; ultrasound or MRI for diagnosis.').
because(adhesive_capsulitis, 'Global restriction of shoulder movement in all planes; progressive onset without trauma.').
because(compartment_syndrome, 'The 5 Ps: Pain, Pallor, Paraesthesia, Paralysis, Pulselessness; orthopaedic emergency.').

% --- Autoimmune / Rheumatological ---
because(systemic_lupus, 'Multisystem autoimmune disease with butterfly rash, joint pain, photosensitivity; ANA and anti-dsDNA.').
because(sjogrens_syndrome, 'Dry eyes and dry mouth with fatigue and arthralgia; anti-Ro and anti-La antibodies.').
because(scleroderma, 'Skin thickening with Raynaud\'s phenomenon, dysphagia, and pulmonary fibrosis; anti-Scl-70.').
because(vasculitis, 'Purpuric rash with systemic features; biopsy required; ANCA-associated or immune-complex-mediated.').
because(giant_cell_arteritis, 'Temporal headache, jaw claudication in elderly; temporal artery biopsy; high-dose steroids to prevent blindness.').
because(kawasaki_disease, 'Prolonged fever in child with strawberry tongue, conjunctival injection, and coronary artery aneurysm risk.').

% --- Endocrine / Metabolic ---
because(diabetes_hyperglycemia, 'Polyuria, polydipsia, and fatigue; random glucose >11.1 mmol/L or HbA1c ≥48 mmol/mol.').
because(hypoglycemia, 'Sweating, tremor, and confusion in a diabetic; blood glucose < 3.9 mmol/L; give oral or IV glucose.').
because(hyperthyroidism, 'Weight loss with palpitations, anxiety, and fine tremor; TSH suppressed, free T4/T3 raised.').
because(hypothyroidism, 'Fatigue, weight gain, cold intolerance; TSH raised, free T4 low.').
because(thyroiditis, 'Anterior neck tenderness with fever and thyroid function abnormality; de Quervain\'s is the most common.').
because(addisons_disease, 'Primary adrenal insufficiency with fatigue, hyperpigmentation, and postural hypotension; short synacthen test.').
because(cushings_syndrome, 'Cortisol excess with central obesity, moon face, striae, and hypertension; 24-hour urinary cortisol.').
because(pheochromocytoma, 'Episodic hypertension with headache, sweating, and palpitations; urinary catecholamines.').
because(hyperparathyroidism, 'Bones, stones, moans, groans: hypercalcaemia with bone pain, renal stones, and depression.').
because(hypoparathyroidism, 'Hypocalcaemia causing perioral tingling, muscle cramps, and Chvostek and Trousseau signs.').
because(acromegaly, 'Growth hormone excess with enlarged extremities and facial features; IGF-1 and pituitary MRI.').
because(diabetes_insipidus, 'Polyuria and polydipsia with dilute urine; central or nephrogenic; water deprivation test.').
because(siadh, 'Hyponatraemia with euvolaemia and concentrated urine in excess of plasma osmolality.').
because(hypokalemia, 'Muscle weakness and cramps with ECG changes (U waves, flat T waves); causes include vomiting and diuretics.').
because(hyperkalemia, 'Muscle weakness and ECG changes (peaked T waves, wide QRS); cardiac arrest risk; IV calcium if severe.').
because(hyponatremia, 'Confusion, headache, and nausea; seizures in severe cases; correct slowly to avoid central pontine myelinolysis.').
because(hypocalcemia, 'Perioral tingling, Chvostek sign, and carpopedal spasm; check PTH and vitamin D.').
because(hypercalcemia, 'Fatigue, constipation, polyuria, bone pain, and confusion; causes include malignancy and hyperparathyroidism.').
because(metabolic_acidosis, 'Low pH with raised anion gap; causes include DKA, lactic acidosis, renal failure; Kussmaul breathing.').

% --- Haematological ---
because(anemia, 'Fatigue, pallor, and dyspnoea; full blood count with indices to classify and identify cause.').
because(iron_deficiency_anemia, 'Microcytic hypochromic anaemia with depleted ferritin; dietary cause, blood loss, or malabsorption.').
because(vitamin_b12_deficiency, 'Macrocytic anaemia with subacute combined degeneration of cord; associated with pernicious anaemia.').
because(folate_deficiency, 'Macrocytic anaemia without neurological features; poor diet or pregnancy demand.').
because(leukemia_suspect, 'Fatigue with bruising, recurrent infections, and bone pain; urgent FBC with differential and blood film.').
because(lymphoma_suspect, 'Painless lymphadenopathy with B symptoms (night sweats, weight loss, fever); lymph node biopsy.').

% --- Infectious / Tropical ---
because(malaria, 'Cyclical fever with chills and rigors in traveller from endemic region; thick and thin blood films.').
because(dengue_fever, 'High fever with severe headache, retro-orbital pain, and rash in tropical traveller; thrombocytopenia.').
because(typhoid_fever, 'Sustained fever with relative bradycardia, rose spots, and abdominal symptoms; blood/stool cultures.').
because(cholera, 'Profuse rice-water diarrhoea with rapid dehydration; Vibrio cholerae in endemic areas.').
because(measles, 'Prodromal cough, coryza, conjunctivitis, then maculopapular rash; Koplik spots pathognomonic.').
because(mumps, 'Bilateral or unilateral parotid swelling with fever; complications include orchitis and meningitis.').
because(chickenpox, 'Itchy vesicular rash in crops at different stages with low fever; VZV infection.').
because(shingles, 'Dermatomal vesicular rash with severe pain; VZV reactivation; anti-virals within 72 hours.').
because(rubella, 'Maculopapular rash with posterior cervical lymphadenopathy; teratogenic in first trimester.').
because(tetanus, 'Trismus, opisthotonus, and muscle spasms following wound; prevention by vaccination.').
because(leptospirosis, 'Fever with muscle pain, conjunctival suffusion, and jaundice; water or animal exposure history.').
because(brucellosis, 'Undulant fever with arthralgia and night sweats; contact with livestock or unpasteurised dairy.').
because(schistosomiasis, 'Haematuria or hepatosplenomegaly; freshwater exposure in sub-Saharan Africa; eosinophilia.').
because(leishmaniasis, 'Prolonged fever, splenomegaly, and weight loss in kala-azar; amastigotes on bone marrow biopsy.').
because(trypanosomiasis, 'Sleeping sickness in sub-Saharan Africa: fever, lymphadenopathy, and progressive neurological decline.').
because(ebola_suspect, 'Haemorrhagic fever with high mortality; strict isolation required; contact tracing essential.').
because(monkeypox, 'Vesicular rash with prominent lymphadenopathy distinguishes Mpox from chickenpox.').
because(rabies_exposure, 'Any animal bite in a rabies-endemic area requires urgent post-exposure prophylaxis; once symptomatic, fatal.').

% --- Dermatological ---
because(cellulitis, 'Spreading erythema, warmth, and pain without clear margin; systemic antibiotics.').
because(allergic_reaction, 'Urticarial rash with itching following allergen exposure; mild to moderate without airway compromise.').
because(anaphylaxis, 'Severe systemic allergic reaction with airway, breathing, or circulation compromise; IM adrenaline immediately.').
because(eczema, 'Chronic itchy eczematous rash with dry skin; often atopic; emollients and topical steroids.').
because(psoriasis, 'Well-demarcated scaly plaques on extensor surfaces; nail pitting and arthritis may coexist.').
because(impetigo, 'Honey-crusted lesions in a child; highly contagious; topical or oral antibiotics.').
because(tinea_infections, 'Circular scaly pruritic rash; antifungal topical treatment; tinea capitis needs systemic treatment.').
because(scabies, 'Intense nocturnal itching with burrow tracks in web spaces; treat all household contacts.').
because(herpes_simplex, 'Vesicular lesions with burning; oral or genital; antiviral treatment reduces duration.').
because(urticaria_chronic, 'Recurrent wheals lasting more than 6 weeks; often idiopathic; antihistamines.').
because(skin_cancer_suspect, 'Changing lesion with ABCDE criteria (asymmetry, border, colour, diameter, evolution); urgent dermatology referral.').

% --- Sexual Health ---
because(syphilis, 'Painless genital ulcer (chancre) in primary stage; rash on palms and soles in secondary.').
because(gonorrhea, 'Urethral or cervical discharge with dysuria; high antibiotic resistance; culture and sensitivity.').
because(chlamydia, 'Often asymptomatic; mucopurulent discharge; screen sexually active young people.').
because(hiv_aids, 'Recurrent opportunistic infections with weight loss; CD4 count and viral load for staging.').
because(trichomoniasis, 'Frothy yellow-green vaginal discharge with offensive odour; protozoan infection.').

% --- Nutritional / Deficiency ---
because(dehydration, 'Dry mouth, dizziness, and weakness following fluid loss; oral rehydration first line.').
because(scurvy, 'Vitamin C deficiency with bleeding gums, perifollicular haemorrhages, and poor healing.').
because(pellagra, 'Niacin deficiency with the 4 Ds: dermatitis, diarrhoea, dementia, and death.').
because(beriberi, 'Thiamine deficiency; wet beriberi causes heart failure; dry beriberi causes neuropathy; common with alcohol misuse.').
because(kwashiorkor, 'Protein deficiency in children; oedema, distended abdomen, and depigmented skin.').
because(marasmus, 'Severe caloric malnutrition in children; wasting, growth failure, and immune deficiency.').

% --- Environmental / Toxicological ---
because(heat_stroke, 'Core temperature >40°C with confusion and absent sweating; rapid cooling essential.').
because(heat_exhaustion, 'Dizziness and heavy sweating in heat without confusion; move to cool environment, oral fluids.').
because(hypothermia, 'Core temperature <35°C with shivering and confusion; active rewarming.').
because(altitude_sickness, 'Headache and dizziness at high altitude; descent or supplemental oxygen.').
because(carbon_monoxide_poisoning, 'Headache and confusion in enclosed space; CO binds haemoglobin; 100% O2 via non-rebreather mask.').
because(organophosphate_poisoning, 'SLUDGE: Salivation, Lacrimation, Urination, Defecation, GI distress, Emesis; miosis; atropine antidote.').
because(alcohol_intoxication, 'Slurred speech, ataxia, and disinhibition following alcohol ingestion; supportive care.').
because(alcohol_withdrawal, 'Tremor, sweating, and anxiety in heavy drinker; risk of seizures and delirium tremens.').
because(opioid_overdose, 'Triad of coma, miosis, and respiratory depression; naloxone reversal.').
because(stimulant_toxicity, 'Agitation, hyperthermia, and tachycardia after amphetamine or cocaine use.').
because(serotonin_syndrome, 'Agitation, clonus, and hyperthermia on serotonergic drugs; cyproheptadine.').
because(neuroleptic_malignant_syndrome, 'Hyperthermia with lead-pipe rigidity and altered consciousness on antipsychotics; stop drug; dantrolene.').

% --- Psychiatric ---
because(panic_attack, 'Chest pain and dyspnoea with anxiety; no cardiac or respiratory pathology; reassurance and CBT.').
because(depression, 'Pervasive low mood with anhedonia, sleep disturbance, and fatigue; PHQ-9 screening.').
because(anxiety_disorder, 'Persistent excessive anxiety with somatic symptoms; GAD-7 screening; CBT first-line.').
because(bipolar_disorder, 'Episodes of mania and depression; mood stabilisers required.').
because(schizophrenia, 'Positive symptoms (hallucinations, delusions) and negative symptoms (flat affect, withdrawal); antipsychotics.').
because(ptsd, 'Flashbacks, nightmares, and hypervigilance after trauma; EMDR and trauma-focused CBT.').
because(ocd, 'Intrusive obsessive thoughts and compulsive rituals; CBT with exposure and response prevention.').
because(eating_disorder, 'Distorted body image with restrictive eating or purging; risk of electrolyte imbalance and cardiac arrhythmia.').
because(insomnia_disorder, 'Difficulty initiating or maintaining sleep; CBT-I first-line; sleep hygiene.').
because(acute_psychosis, 'Acute onset hallucinations and delusions; rule out organic cause; antipsychotics.').
because(burnout_syndrome, 'Occupational exhaustion with depersonalisation and reduced efficacy; work-life boundary intervention.').
because(chronic_fatigue_syndrome, 'Post-exertional fatigue with cognitive impairment; no diagnostic test; graded management.').
because(delirium, 'Acute brain dysfunction with fluctuating attention; find and treat the underlying cause.').

% =========================================================
% EXTENDED EXPLAIN RULES
% =========================================================

% --- Cardiovascular ---
because(atrial_fibrillation, 'Palpitations with an irregularly irregular pulse are the hallmark of atrial fibrillation; stroke risk assessment and anticoagulation are priorities.').
because(svt, 'Sudden-onset rapid regular palpitations in a young patient with no structural disease suggest supraventricular tachycardia.').
because(ventricular_tachycardia, 'Broad complex tachycardia must be assumed to be ventricular tachycardia until proven otherwise.').
because(complete_heart_block, 'Syncope with a very slow heart rate and cannon A waves suggests complete atrioventricular block requiring urgent pacing assessment.').
because(cardiac_tamponade, 'Becks triad — hypotension, muffled heart sounds, and raised JVP — indicates fluid accumulation in the pericardial space compromising cardiac output.').
because(infective_endocarditis, 'Fever with a new cardiac murmur and embolic phenomena should raise immediate suspicion of infective endocarditis; blood cultures before antibiotics are essential.').
because(hypertrophic_cardiomyopathy, 'Exertional syncope or sudden death in a young person with a systolic murmur worsened by Valsalva suggests hypertrophic cardiomyopathy.').
because(hypertensive_crisis, 'Severely elevated blood pressure (>=180 mmHg) with evidence of end-organ damage constitutes a hypertensive emergency requiring controlled IV therapy.').
because(deep_vein_thrombosis, 'Unilateral calf tenderness and swelling with risk factors such as immobility or malignancy should prompt Doppler ultrasound to exclude deep vein thrombosis.').
because(pulmonary_embolism, 'Sudden onset dyspnoea, pleuritic chest pain, and haemoptysis in a patient with DVT risk factors warrants urgent investigation for pulmonary embolism.').
because(rheumatic_fever, 'Migratory polyarthritis, carditis, and Sydenham chorea following streptococcal throat infection are the Jones criteria for rheumatic fever.').
because(peripheral_arterial_disease, 'Calf pain reproducibly brought on by walking and relieved by rest indicates intermittent claudication from peripheral arterial insufficiency.').
because(aortic_stenosis, 'Exertional dyspnoea, angina, and syncope combined with a harsh ejection systolic murmur radiating to the carotids suggest severe aortic stenosis.').
because(dilated_cardiomyopathy, 'Global cardiac dilation with reduced ejection fraction presenting as biventricular heart failure in the absence of coronary or valve disease.').

% --- Neurological ---
because(transient_ischaemic_attack, 'Complete resolution of focal neurological deficit within 24 hours defines a TIA; same-day specialist assessment is required to prevent early stroke.').
because(subarachnoid_haemorrhage, 'A thunderclap headache — maximal at onset — with meningism requires lumbar puncture if CT head is normal to exclude subarachnoid haemorrhage.').
because(subdural_haematoma, 'Progressive cognitive decline and headache in an elderly patient on anticoagulants following even trivial head injury may represent a chronic subdural haematoma.').
because(bells_palsy, 'Unilateral lower motor neurone facial weakness of acute onset without ear vesicles, limb weakness, or parotid mass is consistent with Bells palsy.').
because(guillain_barre_syndrome, 'Ascending flaccid paralysis with areflexia following a recent viral or Campylobacter infection is Guillain-Barre syndrome until proven otherwise.').
because(myasthenia_gravis, 'Fatigable ptosis and diplopia that worsen with sustained activity and improve with rest are the hallmark of neuromuscular junction impairment in myasthenia gravis.').
because(multiple_sclerosis, 'Relapsing and remitting focal neurological episodes in a young adult — particularly optic neuritis or internuclear ophthalmoplegia — are characteristic of multiple sclerosis.').
because(parkinsons_disease, 'Resting pill-rolling tremor, bradykinesia, and cogwheel rigidity with a positive response to levodopa confirm a clinical diagnosis of Parkinsons disease.').
because(motor_neurone_disease, 'Progressive weakness with fasciculations, absent sensory deficit, and mixed upper and lower motor neurone signs point to motor neurone disease.').
because(trigeminal_neuralgia, 'Brief electric-shock facial pain triggered by light touch in the distribution of the trigeminal nerve is diagnostic of trigeminal neuralgia.').
because(cluster_headache, 'Severe unilateral periorbital pain with ipsilateral lacrimation, rhinorrhoea, and ptosis occurring in clusters is characteristic of cluster headache.').
because(cauda_equina_syndrome, 'Saddle anaesthesia with bladder or bowel dysfunction and bilateral leg weakness constitutes a surgical emergency requiring same-day MRI.').
because(idiopathic_intracranial_hypertension, 'Headache with pulsatile tinnitus and papilloedema in an obese young woman should raise suspicion of raised intracranial pressure without space-occupying lesion.').
because(normal_pressure_hydrocephalus, 'The clinical triad of gait apraxia, urinary incontinence, and cognitive decline in an elderly patient may represent treatable normal pressure hydrocephalus.').
because(cerebral_venous_thrombosis, 'Headache with focal deficits or seizure in a woman on the oral contraceptive pill may indicate cerebral venous sinus thrombosis.').
because(herpes_simplex_encephalitis, 'Fever, seizures, and temporal lobe signs (e.g. dysphasia, behavioural change) should prompt empirical aciclovir and urgent MRI brain.').

% --- Endocrine ---
because(hypothyroidism, 'Fatigue, weight gain, cold intolerance, and bradycardia indicate reduced thyroid hormone effect; TSH will be elevated in primary hypothyroidism.').
because(hyperthyroidism, 'Weight loss, heat intolerance, tremor, and tachycardia are typical manifestations of excess thyroid hormone; TSH will be suppressed.').
because(thyroid_storm, 'Extreme hyperthermia with cardiovascular instability and agitation in a patient with untreated hyperthyroidism constitutes a life-threatening thyroid storm.').
because(myxoedema_coma, 'Profound hypothermia, bradycardia, and reduced consciousness in an undiagnosed hypothyroid patient represents decompensated myxoedema.').
because(addisons_disease, 'Fatigue, weight loss, postural hypotension, and skin hyperpigmentation in flexures indicate primary adrenal cortical insufficiency.').
because(adrenal_crisis, 'Hypotension, vomiting, and abdominal pain in a patient with known or suspected adrenal insufficiency is an adrenal crisis until proven otherwise.').
because(cushing_syndrome, 'Central obesity with purple striae, proximal myopathy, and hypertension indicate prolonged cortisol excess.').
because(phaeochromocytoma, 'Paroxysmal hypertension with headache, sweating, and palpitations suggests a catecholamine-secreting tumour; 24-hour urinary metadrenalines for screening.').
because(diabetic_ketoacidosis, 'Hyperglycaemia, ketonaemia, and metabolic acidosis with fruity breath and vomiting in a type 1 diabetic requires urgent IV insulin and fluid protocol.').
because(hyperosmolar_hyperglycaemic_state, 'Markedly raised blood glucose (>30 mmol/L) with profound dehydration and confusion but without significant ketonaemia in a type 2 diabetic.').
because(hypoglycaemia, 'Tremor, sweating, confusion, and a blood glucose <3.0 mmol/L indicate hypoglycaemia; identify and treat the underlying cause after correction.').
because(siadh, 'Hyponatraemia without oedema or hypovolaemia in a patient on certain drugs or with intracranial pathology suggests syndrome of inappropriate ADH secretion.').
because(primary_hyperaldosteronism, 'Hypertension with hypokalaemia not explained by diuretic use should prompt investigation for primary hyperaldosteronism; aldosterone:renin ratio is the screening test.').

% --- Renal ---
because(acute_kidney_injury, 'Oliguria with a rising creatinine requires urgent identification and treatment of the underlying cause — pre-renal, intrinsic, or post-renal.').
because(nephrotic_syndrome, 'Generalised oedema with frothy urine and hypoalbuminaemia indicates heavy proteinuria; renal biopsy is required to determine the underlying glomerular pathology.').
because(urolithiasis, 'Loin-to-groin colicky pain with haematuria is the classic presentation of ureteric colic; CT KUB is the investigation of choice.').
because(glomerulonephritis, 'Haematuria with proteinuria, hypertension, and oedema without infection indicates glomerular inflammation; urological malignancy must be excluded.').
because(polycystic_kidney_disease, 'Flank pain, haematuria, and palpable renal masses with family history should prompt renal ultrasound for polycystic kidney disease.').
because(renal_artery_stenosis, 'Refractory hypertension in a young woman (fibromuscular dysplasia) or an elderly smoker with flash pulmonary oedema raises suspicion of renal artery stenosis.').

% --- Haematological ---
because(iron_deficiency_anaemia, 'Fatigue with pallor and a microcytic hypochromic anaemia; identify and treat the source of iron loss before supplementing.').
because(vitamin_b12_deficiency, 'Macrocytic anaemia with peripheral neuropathy and subacute combined degeneration of the cord indicates vitamin B12 deficiency.').
because(sickle_cell_crisis, 'Severe acute bone pain in a patient with known sickle cell disease represents a vaso-occlusive crisis requiring prompt analgesia and hydration.').
because(disseminated_intravascular_coagulation, 'Simultaneous bleeding and thrombosis with abnormal clotting, low fibrinogen, and raised D-dimer is the haematological hallmark of DIC.').
because(acute_leukaemia, 'Pancytopaenia with constitutional symptoms and bone marrow blasts on blood film represents acute leukaemia; urgent haematology referral is required.').
because(thrombotic_thrombocytopenic_purpura, 'Microangiopathic haemolytic anaemia, thrombocytopaenia, neurological signs, fever, and renal impairment — the pentad of TTP — requires urgent plasma exchange.').
because(hodgkins_lymphoma, 'Painless rubbery cervical lymphadenopathy with B symptoms (fever, night sweats, weight loss) in a young adult should prompt urgent biopsy for lymphoma.').
because(multiple_myeloma, 'Bone pain with hypercalcaemia, anaemia, and renal failure in an older patient warrants protein electrophoresis and bone marrow biopsy for myeloma.').
because(idiopathic_thrombocytopenic_purpura, 'Isolated thrombocytopaenia with easy bruising and petechiae in an otherwise well patient without other cytopenias is typical of immune thrombocytopaenia.').

% --- Musculoskeletal ---
because(gout, 'Acute onset of excruciating pain, swelling, and redness of the first metatarsophalangeal joint is pathognomonic of acute gout.').
because(septic_arthritis, 'Hot, swollen, and exquisitely tender joint with fever must be treated as septic arthritis until joint aspiration confirms otherwise.').
because(rheumatoid_arthritis, 'Symmetrical small joint synovitis with morning stiffness exceeding one hour and RF or anti-CCP positivity indicates seropositive rheumatoid arthritis.').
because(ankylosing_spondylitis, 'Inflammatory back pain in a young male — improving with exercise, worsening with rest, and worse at night — requires investigation for ankylosing spondylitis.').
because(systemic_lupus_erythematosus, 'A malar butterfly rash with photosensitivity, arthralgia, and positive ANA in a young woman indicates systemic lupus erythematosus; assess for organ involvement.').
because(rhabdomyolysis, 'Muscle pain, weakness, and dark urine following extreme exertion, crush injury, or statin use indicates rhabdomyolysis; urgent CK and renal function required.').
because(compartment_syndrome, 'Pain out of proportion to injury, especially on passive stretch, with a tense compartment indicates compartment syndrome; emergency fasciotomy must not be delayed.').
because(osteoporosis, 'Low-trauma fragility fracture in a postmenopausal woman or patient on long-term steroids requires DEXA scan and bone protection therapy.').
because(fibromyalgia, 'Widespread musculoskeletal pain with fatigue and sleep disturbance in the absence of joint swelling or systemic inflammation suggests fibromyalgia.').
because(polymyalgia_rheumatica, 'Bilateral shoulder and hip girdle pain with morning stiffness and a dramatically elevated ESR in a patient over 50 years suggests polymyalgia rheumatica.').

% --- Infectious / Tropical ---
because(malaria, 'Cyclical fever with rigors in a patient returning from an endemic area must be treated as malaria until thick and thin blood films are negative on three occasions.').
because(typhoid, 'Step-ladder fever with relative bradycardia, rose spots, and splenomegaly in a traveller from a low-income country is typhoid fever until proven otherwise.').
because(dengue_fever, 'Fever with severe myalgia, retro-orbital pain, and thrombocytopaenia in a traveller from a tropical region is consistent with dengue haemorrhagic fever.').
because(leptospirosis, 'Fever, severe myalgia, and conjunctival suffusion following flooding or animal contact should prompt consideration of leptospirosis.').
because(rabies, 'Hydrophobia, aerophobia, and agitation following an animal bite in a rabies-endemic country is a clinical diagnosis of rabies; outcome is almost universally fatal once symptomatic.').
because(tetanus, 'Trismus, opisthotonus, and spasms in an unvaccinated patient following a wound or skin breach indicate tetanus; intensive care support is essential.').
because(cholera, 'Massive painless watery rice-water diarrhoea causing rapid dehydration in a cholera-endemic region requires immediate oral or intravenous rehydration.').
because(epstein_barr_virus, 'Pharyngitis, cervical lymphadenopathy, and splenomegaly in a young adult with a heterophile antibody test positive is infectious mononucleosis due to EBV.').
because(cryptococcal_meningitis, 'Subacute meningitis with raised intracranial pressure in an HIV-positive patient with low CD4 count is cryptococcal meningitis until proven otherwise.').
because(pneumocystis_pneumonia, 'Progressive dyspnoea, dry cough, and hypoxia disproportionate to CXR changes in an HIV patient with CD4 <200 suggests Pneumocystis jirovecii pneumonia.').

% --- Gynaecological / Obstetric ---
because(preeclampsia, 'New hypertension with proteinuria after 20 weeks of pregnancy with or without symptoms constitutes preeclampsia; delivery is the only cure.').
because(eclampsia, 'Tonic-clonic seizure in a pregnant or recently delivered woman is eclampsia until proven otherwise; administer magnesium sulphate immediately.').
because(placental_abruption, 'Painful vaginal bleeding with a woody-hard uterus and fetal distress in pregnancy suggests placental abruption; may be concealed.').
because(cord_prolapse, 'Prolapse of the umbilical cord past the presenting part causes acute fetal hypoxia; emergency delivery is required to prevent fetal death.').
because(postpartum_haemorrhage, 'Blood loss exceeding 500mL after vaginal delivery or 1000mL after caesarean section requires rapid assessment for uterine atony, retained products, or trauma.').
because(endometriosis, 'Severe cyclical pelvic pain, dyspareunia, and infertility in a woman of reproductive age may indicate endometriosis confirmed by laparoscopy.').
because(pelvic_inflammatory_disease, 'Lower abdominal pain with cervical motion tenderness and fever in a sexually active woman indicates pelvic inflammatory disease; treat empirically to prevent tubal damage.').
because(ovarian_torsion, 'Sudden severe unilateral pelvic pain with nausea and vomiting in a woman with an ovarian cyst is torsion until proven otherwise; urgent surgical review required.').
because(hyperemesis_gravidarum, 'Intractable vomiting with weight loss and ketonaemia in early pregnancy is hyperemesis gravidarum; IV fluids, thiamine, and antiemetics required.').

% --- Paediatric ---
because(kawasaki_disease, 'Fever for five or more days with strawberry tongue, conjunctivitis, lymphadenopathy, and periungual desquamation is Kawasaki disease; IVIG within 10 days prevents coronary aneurysms.').
because(intussusception, 'Episodic colicky abdominal pain with redcurrant jelly stool and a sausage-shaped mass in a young child is intussusception; air enema is both diagnostic and therapeutic.').
because(bronchiolitis, 'Wheeze, tachypnoea, and hyperinflation in an infant under 2 years following viral URTI is bronchiolitis; supportive management and monitoring of feeding.').
because(febrile_convulsion, 'A brief generalised seizure with fever in a child aged 6 months to 5 years without meningism or altered consciousness is a simple febrile convulsion.').
because(neonatal_sepsis, 'A neonate presenting with poor feeding, temperature instability, or bulging fontanelle must be evaluated for neonatal sepsis with blood cultures and urgent antibiotics.').
because(pyloric_stenosis, 'Projectile non-bilious vomiting in a male infant aged 2-8 weeks with visible gastric peristalsis and a palpable olive-shaped mass indicates pyloric stenosis.').

% --- Psychiatric ---
because(acute_psychosis, 'Hallucinations with disorganised speech and behaviour without fever or metabolic cause require urgent psychiatric assessment and antipsychotic therapy.').
because(delirium, 'Acute fluctuating confusion with disturbed sleep-wake cycle in a hospitalised or elderly patient is delirium; identify and treat precipitants systematically.').
because(bipolar_disorder, 'Periods of depressed mood alternating with elevated or irritable mood with grandiosity and decreased sleep requirement indicate bipolar affective disorder.').
because(ptsd, 'Intrusive flashbacks, nightmares, hypervigilance, and emotional numbing following a traumatic event constitute post-traumatic stress disorder.').
because(burnout_syndrome, 'Emotional exhaustion, depersonalisation, and reduced work efficacy in the absence of a formal psychiatric disorder suggests occupational burnout.').
because(chronic_fatigue_syndrome, 'Disabling fatigue with post-exertional malaise lasting more than 6 months, not explained by another diagnosis, meets criteria for myalgic encephalomyelitis/CFS.').
because(eating_disorder, 'Extreme dietary restriction or purging behaviour with distorted body image and significant physical complications requires multidisciplinary management.').
