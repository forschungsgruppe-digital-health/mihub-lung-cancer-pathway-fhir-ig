// Module planning: workflow of the sub-pathway and one activity per step.
// Steps, participants and order come from the BPMN model
// lung-cancer-treatment-planning-pathway, v0.7.0-rc.3 (CC BY-SA 4.0). Message flows
// between the participants count as order. Inputs and outputs are data
// elements of the catalogue. mappings/catalogue-steps.csv holds its references
// to the model, mappings/step-data-elements.csv the basis of all other entries.
// The direction is a proposal of the AI, see docs/analysis/A4-inputs-and-outputs.md.
// scripts/step-sources.mjs writes the lines with the guidelines and regulations.
// The model is under acceptance (version of 2026-12-03). No clinical review yet.

Instance: mihub-pd-planning-workflow
InstanceOf: MiHUB_PR_Pathway_WorkflowDefinition
Usage: #definition
Title: "Ablauf der Behandlungsplanung"
Description: "Ablauf des Teilpfads Behandlungsplanung von der gesicherten Diagnose bis zum Übergang in die Behandlung oder zurück in die Diagnostik. Entwurf aus einem BPMN-Modell in Abnahme."
* insert PlanMetadata(mihub-pd-planning-workflow, MiHUB_PD_Planning_Workflow, [["Ablauf der Behandlungsplanung"]], [["Sequence of the treatment planning"]], [["Ablauf des Teilpfads Behandlungsplanung von der gesicherten Diagnose bis zum Übergang in die Behandlung oder zurück in die Diagnostik. Entwurf aus einem BPMN-Modell in Abnahme."]], [["Sequence of the sub-pathway treatment planning from the confirmed diagnosis to the transition to the treatment or back to the diagnostic work-up. Draft from a BPMN model under acceptance."]])
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* insert BpmnModel(lung-cancer-treatment-planning-pathway)
* insert Step(request-documents, [["Dokumente bei hausärztlicher Praxis anfordern"]], [["Request documents from the general practice"]])
* insert Note([["Beginn: Die Person ist klinisch stabil. Bedingung: Zusätzliche Dokumente werden benötigt."]], [["Start: the person is clinically stable. Condition: additional documents are needed."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_0dokanf)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(assess-comorbidities)
* insert Before(send-documents)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-request-documents"
* insert Step(send-documents, [["Dokumente (an Klinik/Zentrum) senden"]], [["Send the documents (to the hospital or centre)"]])
* insert Note([["Bedingung: Klinik oder Zentrum haben Dokumente angefordert."]], [["Condition: the hospital or centre has requested documents."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_162kadf)
* insert Actor(practitioner, [[Hausärztliche Praxis]], [[General practice]])
* insert Before(assess-comorbidities)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-send-documents"
* insert Step(assess-comorbidities, [["Komorbiditäten klinisch bewerten"]], [["Assess the comorbidities clinically"]])
* insert Note([["Das Modell nennt EKG und gegebenenfalls geriatrisches Basisassessment, Echokardiografie und Sonografie der Halsgefäße."]], [["The model names an ECG and, if necessary, a basic geriatric assessment, echocardiography and ultrasound of the carotid arteries."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_0oitch6)
* insert SourceS3Lung([[Empfehlung 6.67 (in Version 5.1 ausgesetzt)]])
* insert SourceS3Lung([[Empfehlungen 6.72 bis 6.74, 8.1, 8.34, 8.80 und 9.2 (6.72 bis 6.74 in Version 5.1 ausgesetzt)]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(treat-comorbidities)
* insert Before(lung-function)
* insert DataOutput(PrimaryCare, comorbidity, Condition, [["Komorbiditäten / weitere Diagnosen"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-assess-comorbidities"
* insert Step(treat-comorbidities, [["Komorbiditäten abklären und behandeln"]], [["Work up and treat the comorbidities"]])
* insert Note([["Bedingung: Komorbiditäten liegen vor."]], [["Condition: there are comorbidities."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_1k23nx7)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(assess-resection-risk)
* insert DataInput(PrimaryCare, comorbidity, Condition, [["Komorbiditäten / weitere Diagnosen"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-treat-comorbidities"
* insert Step(assess-resection-risk, [["Risiko für Resektion bewerten"]], [["Assess the risk of the resection"]])
* insert Note([["Bedingung: Komorbiditäten liegen vor. Bei hohem Risiko folgt direkt das Tumorboard, sonst die Lungenfunktionsdiagnostik."]], [["Condition: there are comorbidities. With a high risk the tumour board follows directly, otherwise the lung function diagnostics."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_16uhp3o)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(tumour-board)
* insert Before(lung-function)
* insert DataInput(PrimaryCare, comorbidity, Condition, [["Komorbiditäten / weitere Diagnosen"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-assess-resection-risk"
* insert Step(arrange-appointments, [["Termin(e) vereinbaren"]], [["Arrange the appointment(s)"]])
* insert Note([["Beginn: Die Person hat eine Diagnose."]], [["Start: the person has a diagnosis."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_1m5b21k)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(attend-comorbidity-examination)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-arrange-appointments"
* insert Step(attend-comorbidity-examination, [["Zur Untersuchung von Komorbiditäten gehen"]], [["Attend the examination of the comorbidities"]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_08lo00z)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(arrange-lung-function)
* insert Before(discuss-with-practice)
* insert Before(comorbidity-treatment)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-attend-comorbidity-examination"
* insert Step(comorbidity-treatment, [["Behandlung der Komorbiditäten"]], [["Treatment of the comorbidities"]])
* insert Note([["Bedingung: Eine Behandlung der Komorbiditäten ist notwendig."]], [["Condition: a treatment of the comorbidities is necessary."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_193xoxv)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(arrange-lung-function)
* insert Before(discuss-with-practice)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-comorbidity-treatment"
* insert Step(arrange-lung-function, [["Termin(e) für Lungenfunktionsdiagnostik vereinbaren"]], [["Arrange the appointment(s) for the lung function diagnostics"]])
* insert Note([["Bedingung: Eine Lungenfunktionsdiagnostik ist notwendig."]], [["Condition: lung function diagnostics are necessary."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_0ym3r0b)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(attend-lung-function)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-arrange-lung-function"
* insert Step(attend-lung-function, [["Zur Lungenfunktionsdiagnostik gehen"]], [["Attend the lung function diagnostics"]])
* insert Note([["Bedingung: Eine Lungenfunktionsdiagnostik ist notwendig."]], [["Condition: lung function diagnostics are necessary."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_0oz9hb4)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(discuss-with-practice)
* insert Before(lung-function)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-attend-lung-function"
* insert Step(lung-function, [["Lungenfunktionsdiagnostik durchführen"]], [["Perform the lung function diagnostics"]])
* insert Note([["Bedingung: Es liegen keine Komorbiditäten vor, oder das Risiko für die Resektion ist nicht hoch. Das Modell nennt Spirometrie und CO-Transferfaktor, gegebenenfalls weitere Verfahren."]], [["Condition: there are no comorbidities, or the risk of the resection is not high. The model names spirometry and the CO transfer factor and, if necessary, further methods."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_1m0w71y)
* insert SourceS3Lung([[Empfehlungen 6.68 bis 6.71 (in Version 5.1 ausgesetzt)]])
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(tumour-board)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-lung-function"
* insert Step(tumour-board, [["Tumorboard"]], [["Tumour board"]])
* insert Note([["Beteiligt sind laut Modell Pneumologie, Thoraxchirurgie, Onkologie und Strahlentherapie."]], [["According to the model pneumology, thoracic surgery, oncology and radiotherapy take part."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_00xhxml)
* insert SourceS3Lung([[Kapitel 6.7 (in Version 5.1 ausgesetzt)]])
* insert SourceS3Lung([[Empfehlungen 6.2, 8.7, 8.22, 8.26, 8.28 bis 8.30, 8.33, 8.53, 8.59, 8.60, 8.79, 8.81 und 17.1 bis 17.4]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(patient-consultation)
* insert Before(molecular-tumour-board)
* insert DataInput(PrimaryCare, cancerDiagnosis, Condition, [["Krebsdiagnose(n)"]])
* insert DataInput(PrimaryCare, tnmStage, Observation, [["TNM-Stadium / UICC-Stadiengruppe"]])
* insert DataInput(PrimaryCare, comorbidity, Condition, [["Komorbiditäten / weitere Diagnosen"]])
* insert DataOutput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* insert DataOutput(PrimaryCare, treatmentIntent, Procedure, [["Therapieintention"]])
* insert DataOutput(Aftercare, curativeRecurrencePotential, Observation, [["Kuratives Potenzial bei Rezidiv / Zweitkarzinom"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-tumour-board"
* insert Step(molecular-tumour-board, [["Molekulares Tumorboard"]], [["Molecular tumour board"]])
* insert Note([["Bedingung: Metastasen sind vorhanden."]], [["Condition: there are metastases."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_114o8ft)
* insert SourceS3Lung([[Empfehlungen 8.117, 8.137, 8.138, 8.141 und 8.151]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(patient-consultation)
* insert DataOutput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-molecular-tumour-board"
* insert Step(patient-consultation, [["Patientengespräch (Diagnosestellung)"]], [["Patient consultation (diagnosis)"]])
* insert Note([["Bedingung: Es ist keine weitere Diagnostik notwendig. Andernfalls geht der Ablauf zurück in die Diagnostik. Das Modell versieht „Diagnosestellung“ mit einem Fragezeichen."]], [["Condition: no further diagnostics are necessary. Otherwise the sequence goes back to the diagnostic work-up. The model puts a question mark after “diagnosis”."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_03l52fk)
* insert SourceS3Lung([[Empfehlungen 7.1, 7.3 bis 7.6 und 7.9]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(discuss-with-practice)
* insert Before(document-decision)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* insert DataInput(PrimaryCare, currentMedicationPlan, MedicationRequest, [["Aktuelle Medikation / Medikationsplan (BMP/eMP)"]])
* insert DataInput(PrimaryCare, diagnosticReportDocument, DocumentReference, [["Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)"]])
* insert DataInput(PrimaryCare, dischargeOrVisitReport, DocumentReference, [["Entlassbrief / Arztbrief"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-patient-consultation"
* insert Step(discuss-with-practice, [["Gespräch mit hausärztlicher Praxis führen"]], [["Talk to the general practice"]])
* insert Note([["Inhalt sind die Diagnose und die Behandlungsoptionen."]], [["The content is the diagnosis and the options for the treatment."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_0yxhtc6)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(treatment-decision)
* insert DataOutput(PrimaryCare, patientGoalsAndPreferences, Goal, [["Zielsetzungen und Wünsche der Patient:in"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-discuss-with-practice"
* insert Step(treatment-decision, [["Behandlungsentscheidung treffen"]], [["Make the treatment decision"]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_0az48so)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(document-decision)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-treatment-decision"
* insert Step(document-decision, [["Patientenentscheidung dokumentieren"]], [["Document the decision of the patient"]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_18ch6ne)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(issue-referral)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-document-decision"
* insert Step(issue-referral, [["Überweisungsschein ausstellen"]], [["Issue the referral"]])
* insert Note([["Danach geht der Ablauf in die Behandlung über."]], [["Then the sequence passes to the treatment."]])
* insert BpmnTask(lung-cancer-treatment-planning-pathway, Activity_1ep8d6u)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert DataOutput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-planning-issue-referral"

Instance: mihub-ad-planning-request-documents
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Dokumente bei hausärztlicher Praxis anfordern"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(planning, Planning, request-documents, RequestDocuments, [["Dokumente bei hausärztlicher Praxis anfordern"]], [["Request documents from the general practice"]], Behandlungsplanung, treatment planning, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-planning-send-documents
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Dokumente (an Klinik/Zentrum) senden"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Hausärztliche Praxis."
* insert StepActivity(planning, Planning, send-documents, SendDocuments, [["Dokumente (an Klinik/Zentrum) senden"]], [["Send the documents (to the hospital or centre)"]], Behandlungsplanung, treatment planning, [[Hausärztliche Praxis]], [[General practice]])

Instance: mihub-ad-planning-assess-comorbidities
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Komorbiditäten klinisch bewerten"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(planning, Planning, assess-comorbidities, AssessComorbidities, [["Komorbiditäten klinisch bewerten"]], [["Assess the comorbidities clinically"]], Behandlungsplanung, treatment planning, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-planning-treat-comorbidities
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Komorbiditäten abklären und behandeln"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(planning, Planning, treat-comorbidities, TreatComorbidities, [["Komorbiditäten abklären und behandeln"]], [["Work up and treat the comorbidities"]], Behandlungsplanung, treatment planning, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-planning-assess-resection-risk
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Risiko für Resektion bewerten"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(planning, Planning, assess-resection-risk, AssessResectionRisk, [["Risiko für Resektion bewerten"]], [["Assess the risk of the resection"]], Behandlungsplanung, treatment planning, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-planning-arrange-appointments
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Termin(e) vereinbaren (Behandlungsplanung)"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(planning, Planning, arrange-appointments, ArrangeAppointments, [["Termin(e) vereinbaren (Behandlungsplanung)"]], [["Arrange the appointment(s) (treatment planning)"]], Behandlungsplanung, treatment planning, [[Patient:in]], [[Patient]])

Instance: mihub-ad-planning-attend-comorbidity-examination
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zur Untersuchung von Komorbiditäten gehen"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(planning, Planning, attend-comorbidity-examination, AttendComorbidityExamination, [["Zur Untersuchung von Komorbiditäten gehen"]], [["Attend the examination of the comorbidities"]], Behandlungsplanung, treatment planning, [[Patient:in]], [[Patient]])

Instance: mihub-ad-planning-comorbidity-treatment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Behandlung der Komorbiditäten"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(planning, Planning, comorbidity-treatment, ComorbidityTreatment, [["Behandlung der Komorbiditäten"]], [["Treatment of the comorbidities"]], Behandlungsplanung, treatment planning, [[Patient:in]], [[Patient]])

Instance: mihub-ad-planning-arrange-lung-function
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Termin(e) für Lungenfunktionsdiagnostik vereinbaren"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(planning, Planning, arrange-lung-function, ArrangeLungFunction, [["Termin(e) für Lungenfunktionsdiagnostik vereinbaren"]], [["Arrange the appointment(s) for the lung function diagnostics"]], Behandlungsplanung, treatment planning, [[Patient:in]], [[Patient]])

Instance: mihub-ad-planning-attend-lung-function
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zur Lungenfunktionsdiagnostik gehen"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(planning, Planning, attend-lung-function, AttendLungFunction, [["Zur Lungenfunktionsdiagnostik gehen"]], [["Attend the lung function diagnostics"]], Behandlungsplanung, treatment planning, [[Patient:in]], [[Patient]])

Instance: mihub-ad-planning-lung-function
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Lungenfunktionsdiagnostik durchführen"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(planning, Planning, lung-function, LungFunction, [["Lungenfunktionsdiagnostik durchführen"]], [["Perform the lung function diagnostics"]], Behandlungsplanung, treatment planning, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-planning-tumour-board
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Tumorboard"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(planning, Planning, tumour-board, TumourBoard, [["Tumorboard"]], [["Tumour board"]], Behandlungsplanung, treatment planning, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-planning-molecular-tumour-board
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Molekulares Tumorboard"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(planning, Planning, molecular-tumour-board, MolecularTumourBoard, [["Molekulares Tumorboard"]], [["Molecular tumour board"]], Behandlungsplanung, treatment planning, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-planning-patient-consultation
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Patientengespräch (Diagnosestellung)"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(planning, Planning, patient-consultation, PatientConsultation, [["Patientengespräch (Diagnosestellung)"]], [["Patient consultation (diagnosis)"]], Behandlungsplanung, treatment planning, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-planning-discuss-with-practice
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Gespräch mit hausärztlicher Praxis führen"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(planning, Planning, discuss-with-practice, DiscussWithPractice, [["Gespräch mit hausärztlicher Praxis führen"]], [["Talk to the general practice"]], Behandlungsplanung, treatment planning, [[Patient:in]], [[Patient]])

Instance: mihub-ad-planning-treatment-decision
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Behandlungsentscheidung treffen"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(planning, Planning, treatment-decision, TreatmentDecision, [["Behandlungsentscheidung treffen"]], [["Make the treatment decision"]], Behandlungsplanung, treatment planning, [[Patient:in]], [[Patient]])

Instance: mihub-ad-planning-document-decision
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Patientenentscheidung dokumentieren"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(planning, Planning, document-decision, DocumentDecision, [["Patientenentscheidung dokumentieren"]], [["Document the decision of the patient"]], Behandlungsplanung, treatment planning, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-planning-issue-referral
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Überweisungsschein ausstellen"
Description: "Aktivität im Teilpfad Behandlungsplanung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(planning, Planning, issue-referral, IssueReferral, [["Überweisungsschein ausstellen"]], [["Issue the referral"]], Behandlungsplanung, treatment planning, [[Klinik/Zentrum]], [[Hospital or centre]])
