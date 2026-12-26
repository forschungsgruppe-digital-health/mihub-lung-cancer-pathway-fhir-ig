// Module treatment: workflow of the sub-pathway and one activity per step.
// Steps, branchings, participants and order come from the BPMN model
// lung-cancer-treatment-pathway, v0.7.0-rc.3 (CC BY-SA 4.0). Message flows
// between the participants count as order. Inputs and outputs are data
// elements of the catalogue. mappings/catalogue-steps.csv holds its references
// to the model, mappings/step-data-elements.csv the basis of all other entries.
// The direction is a proposal of the AI, see docs/analysis/A4-inputs-and-outputs.md.
// scripts/step-sources.mjs writes the lines with the guidelines and regulations.
// The model is under acceptance (version of 2026-12-03). No clinical review yet.

Instance: mihub-pd-treatment-workflow
InstanceOf: MiHUB_PR_Pathway_WorkflowDefinition
Usage: #definition
Title: "Ablauf der Behandlung"
Description: "Ablauf des Teilpfads Behandlung vom Beginn der Behandlungsphase bis zum Übergang in die Nachsorge. Entwurf aus einem BPMN-Modell in Abnahme."
* insert PlanMetadata(mihub-pd-treatment-workflow, MiHUB_PD_Treatment_Workflow, [["Ablauf der Behandlung"]], [["Sequence of the treatment"]], [["Ablauf des Teilpfads Behandlung vom Beginn der Behandlungsphase bis zum Übergang in die Nachsorge. Entwurf aus einem BPMN-Modell in Abnahme."]], [["Sequence of the sub-pathway treatment from the start of the treatment phase to the transition to the aftercare. Draft from a BPMN model under acceptance."]])
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* insert BpmnModel(lung-cancer-treatment-pathway)
* insert Branching(participation-offered, exactly-one, [["Studienteilnahme angeboten?"]], [["Participation in a study offered?"]])
* insert Note([["Beginn der Behandlungsphase für die Person."]], [["Start of the treatment phase for the person."]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Pat_Studie_S)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert StartEvent(Event_Pat_Start)
* insert Branch(participation-offered-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(trial-consent)
* insert Branch(participation-offered-no, [["Nein"]], [["No"]])
* insert BranchBefore(appointments)
* insert Step(trial-consent, [["Einwilligung zur Studienteilnahme erteilen"]], [["Give the consent to the participation in the study"]])
* insert Note([["Bedingung: Eine Studienteilnahme wurde angeboten. Der Austausch mit dem Studieneinschluss ist wechselseitig: Das Angebot geht der Einwilligung voraus."]], [["Condition: a participation in a study was offered. The exchange with the inclusion in the study is mutual: the offer comes before the consent."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_Pat_Einwilligung)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(appointments)
* insert SendsTo(trial-enrolment)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-trial-consent"
* insert Branching(appointments, all, [["Parallele Zweige"]], [["Parallel branches"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Pat_Split)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert UnnamedBranch(appointments-1)
* insert BranchBefore(attend-treatment)
* insert UnnamedBranch(appointments-2)
* insert BranchBefore(attend-monitoring)
* insert Branching(kinds-of-therapy, all, [["Parallele Zweige"]], [["Parallel branches"]])
* insert Note([["Beginn der Behandlungsphase im Zentrum."]], [["Start of the treatment phase in the centre."]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_18pkxio)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert StartEvent(Event_0g57y3w)
* insert UnnamedBranch(kinds-of-therapy-1)
* insert BranchBefore(enrolment-planned)
* insert UnnamedBranch(kinds-of-therapy-2)
* insert BranchBefore(resection-planned)
* insert UnnamedBranch(kinds-of-therapy-3)
* insert BranchBefore(radio-or-systemic-therapy-planned)
* insert UnnamedBranch(kinds-of-therapy-4)
* insert BranchBefore(other-therapy-planned)
* insert UnnamedBranch(kinds-of-therapy-5)
* insert BranchBefore(end-of-life-care-planned)
* insert Branching(enrolment-planned, exactly-one, [["Studieneinschluss in Behandlungsplan vorgesehen?"]], [["Inclusion in a study in the treatment plan?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Studie_S)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(enrolment-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(trial-enrolment)
* insert Branch(enrolment-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(tumour-board)
* insert Branching(resection-planned, exactly-one, [["Resektion in Behandlungsplan vorgesehen?"]], [["Resection in the treatment plan?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Res_S)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(resection-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(resection)
* insert Branch(resection-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(tumour-board)
* insert Branching(radio-or-systemic-therapy-planned, exactly-one, [["Radio-/Systemtherapie in Behandlungsplan vorgesehen?"]], [["Radiotherapy or systemic therapy in the treatment plan?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Blk_S)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(radio-or-systemic-therapy-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(radio-and-systemic-therapies)
* insert Branch(radio-or-systemic-therapy-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(tumour-board)
* insert Branching(radio-and-systemic-therapies, all, [["Parallele Zweige"]], [["Parallel branches"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_SysSplit)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert UnnamedBranch(radio-and-systemic-therapies-1)
* insert BranchBefore(radiotherapy-planned)
* insert UnnamedBranch(radio-and-systemic-therapies-2)
* insert BranchBefore(chemotherapy-planned)
* insert UnnamedBranch(radio-and-systemic-therapies-3)
* insert BranchBefore(immunotherapy-planned)
* insert UnnamedBranch(radio-and-systemic-therapies-4)
* insert BranchBefore(targeted-therapy-planned)
* insert Branching(radiotherapy-planned, exactly-one, [["Radiotherapie in Behandlungsplan vorgesehen?"]], [["Radiotherapy in the treatment plan?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_RT_S)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(radiotherapy-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(radiotherapy)
* insert Branch(radiotherapy-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(controls)
* insert Branching(chemotherapy-planned, exactly-one, [["Chemotherapie in Behandlungsplan vorgesehen?"]], [["Chemotherapy in the treatment plan?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Chemo_S)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(chemotherapy-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(chemotherapy)
* insert Branch(chemotherapy-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(controls)
* insert Branching(immunotherapy-planned, exactly-one, [["Immuntherapie in Behandlungsplan vorgesehen?"]], [["Immunotherapy in the treatment plan?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Immun_S)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(immunotherapy-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(immunotherapy)
* insert Branch(immunotherapy-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(controls)
* insert Branching(targeted-therapy-planned, exactly-one, [["Zielgerichtete Therapie in Behandlungsplan vorgesehen?"]], [["Targeted therapy in the treatment plan?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Target_S)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(targeted-therapy-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(targeted-therapy)
* insert Branch(targeted-therapy-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(controls)
* insert Branching(other-therapy-planned, exactly-one, [["Sonstige Therapie in Behandlungsplan vorgesehen?"]], [["Another therapy in the treatment plan?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Sonst_S)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(other-therapy-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(other-therapy)
* insert Branch(other-therapy-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(tumour-board)
* insert Branching(end-of-life-care-planned, exactly-one, [["Versorgung am Lebensende / BSC in Behandlungsplan vorgesehen?"]], [["End-of-life care / BSC in the treatment plan?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_BSC_S)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(end-of-life-care-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(end-of-life-care)
* insert Branch(end-of-life-care-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(tumour-board)
* insert Step(trial-enrolment, [["Studieneinschluss durchführen"]], [["Perform the inclusion in the study"]])
* insert Note([["Bedingung: Der Behandlungsplan sieht einen Studieneinschluss vor. Allein oder ergänzend zu anderen Therapiearten. Der Austausch mit der Einwilligung ist wechselseitig."]], [["Condition: the treatment plan contains the inclusion in a study. Alone or in addition to other kinds of therapy. The exchange with the consent is mutual."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_Studie)
* insert SourceS3Lung([[Empfehlungen 8.119, 8.128, 8.131, 8.133 und 8.151]])
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(tumour-board)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-trial-enrolment"
* insert Step(resection, [["Resektion durchführen"]], [["Perform the resection"]])
* insert Note([["Bedingung: Der Behandlungsplan sieht eine Resektion vor. Parallel zu den anderen Therapiearten."]], [["Condition: the treatment plan contains a resection. In parallel with the other kinds of therapy."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_1tnk1np)
* insert SourceS3Lung([[Empfehlungen 8.8, 8.9, 8.13 bis 8.17, 8.23, 8.24, 8.46 bis 8.49, 8.54 und 8.58]])
* insert SourceS3Lung([[Empfehlungen 8.35 bis 8.40, 8.56, 8.59, 9.4, 9.5 und 9.22]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(ptnm-staging)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* insert DataOutput(PrimaryCare, cancerTreatmentHistory, Procedure, [["Erfolgte Tumortherapie"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-resection"
* insert Step(ptnm-staging, [["pTNM-Staging durchführen"]], [["Perform the pTNM staging"]])
* insert Note([["Folgt auf die Resektion."]], [["Follows the resection."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_pTNM)
* insert SourceS3Lung([[Empfehlungen 8.16 und 8.38]])
* insert SourceS3Lung([[Empfehlungen 6.45 bis 6.48, 6.52 bis 6.57 und 8.27]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(tumour-board)
* insert DataOutput(PrimaryCare, tnmStage, Observation, [["TNM-Stadium / UICC-Stadiengruppe"]])
* insert DataOutput(PrimaryCare, tumorHistology, Observation, [["Histologie"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-ptnm-staging"
* insert Step(radiotherapy, [["Radiotherapie durchführen [LC SoS 6.1]"]], [["Perform the radiotherapy [LC SoS 6.1]"]])
* insert Note([["Bedingung: Der Behandlungsplan sieht eine Radiotherapie vor. Parallel zu den anderen Therapiearten. Rücksprung hierher: nach den Kontrollen, wenn die Systemtherapie fortgesetzt wird."]], [["Condition: the treatment plan contains a radiotherapy. In parallel with the other kinds of therapy. Return to this step: after the controls, if the systemic therapy goes on."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_0vb4x4m)
* insert SourceS3Lung([[Empfehlungen 8.8, 8.10, 8.11, 8.23, 8.24, 8.51, 8.56, 8.62 und 8.72 bis 8.74]])
* insert SourceS3Lung([[Empfehlungen 8.12, 8.25, 8.52, 8.55, 8.61, 8.63, 8.65 bis 8.67, 8.71, 9.4, 9.7 bis 9.11, 9.13, 9.15 bis 9.17, 9.22, 9.26 bis 9.32 und 9.35 bis 9.37]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(controls)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* insert DataOutput(PrimaryCare, cancerTreatmentHistory, Procedure, [["Erfolgte Tumortherapie"]])
* insert DataOutput(Aftercare, prophylacticCranialIrradiationStatus, Procedure, [["Prophylaktische Schädelbestrahlung (PCI) — Status"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-radiotherapy"
* insert Step(chemotherapy, [["Chemotherapie durchführen"]], [["Perform the chemotherapy"]])
* insert Note([["Bedingung: Der Behandlungsplan sieht eine Chemotherapie vor. Parallel zu den anderen Therapiearten. Rücksprung hierher: nach den Kontrollen, wenn die Systemtherapie fortgesetzt wird."]], [["Condition: the treatment plan contains a chemotherapy. In parallel with the other kinds of therapy. Return to this step: after the controls, if the systemic therapy goes on."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_Chemo)
* insert SourceS3Lung([[Empfehlungen 8.42, 8.46 bis 8.49, 8.54, 8.56 bis 8.58, 8.75, 8.82, 8.85, 8.91, 8.98, 8.104, 8.106, 8.107, 8.109, 8.117, 8.121, 8.122, 8.134, 8.137, 8.141 und 8.148 bis 8.150]])
* insert SourceS3Lung([[Empfehlungen 8.19, 8.20, 8.23 bis 8.25, 8.43 bis 8.45, 8.61, 8.63, 8.64, 8.70, 8.88, 8.89, 8.93, 8.94, 8.96, 8.101, 8.105, 8.155, 9.3, 9.4, 9.6, 9.11, 9.12, 9.15, 9.19 bis 9.21, 9.24, 9.25, 9.33 und 9.34]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(controls)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* insert DataOutput(Treatment, systemicTherapyRegimen, MedicationStatement, [["Aktuelles Systemtherapie-Regime"]])
* insert DataOutput(Treatment, therapyLineNumber, Procedure, [["Therapielinie"]])
* insert DataOutput(PrimaryCare, cancerTreatmentHistory, Procedure, [["Erfolgte Tumortherapie"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-chemotherapy"
* insert Step(immunotherapy, [["Immuntherapie durchführen"]], [["Perform the immunotherapy"]])
* insert Note([["Bedingung: Der Behandlungsplan sieht eine Immuntherapie vor. Parallel zu den anderen Therapiearten. Rücksprung hierher: nach den Kontrollen, wenn die Systemtherapie fortgesetzt wird."]], [["Condition: the treatment plan contains an immunotherapy. In parallel with the other kinds of therapy. Return to this step: after the controls, if the systemic therapy goes on."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_Immun)
* insert SourceS3Lung([[Empfehlungen 8.49, 8.54, 8.58, 8.61, 8.75, 8.82, 8.83, 8.85, 8.98, 8.99, 8.108, 8.121, 8.134, 8.141 und 8.148 bis 8.150]])
* insert SourceS3Lung([[Empfehlungen 8.50, 8.63, 8.68, 8.86, 8.87, 8.90, 8.92, 8.95, 8.97, 8.101 bis 8.103, 8.105, 8.110, 8.155, 9.18 bis 9.20 und 9.23]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(controls)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* insert DataOutput(Treatment, systemicTherapyRegimen, MedicationStatement, [["Aktuelles Systemtherapie-Regime"]])
* insert DataOutput(Treatment, therapyLineNumber, Procedure, [["Therapielinie"]])
* insert DataOutput(PrimaryCare, cancerTreatmentHistory, Procedure, [["Erfolgte Tumortherapie"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-immunotherapy"
* insert Step(targeted-therapy, [["Zielgerichtete Therapie durchführen"]], [["Perform the targeted therapy"]])
* insert Note([["Bedingung: Der Behandlungsplan sieht eine zielgerichtete Therapie vor. Parallel zu den anderen Therapiearten. Rücksprung hierher: nach den Kontrollen, wenn die Systemtherapie fortgesetzt wird."]], [["Condition: the treatment plan contains a targeted therapy. In parallel with the other kinds of therapy. Return to this step: after the controls, if the systemic therapy goes on."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_Target)
* insert SourceS3Lung([[Empfehlungen 8.46 bis 8.48, 8.61, 8.106, 8.107, 8.111 bis 8.117, 8.123, 8.125, 8.126, 8.135, 8.137, 8.141, 8.144, 8.146 und 8.148 bis 8.150]])
* insert SourceS3Lung([[Empfehlungen 8.21, 8.63, 8.69, 8.105, 8.118, 8.121, 8.130, 8.140, 8.142 und 8.155]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(controls)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* insert DataOutput(Treatment, systemicTherapyRegimen, MedicationStatement, [["Aktuelles Systemtherapie-Regime"]])
* insert DataOutput(Treatment, therapyLineNumber, Procedure, [["Therapielinie"]])
* insert DataOutput(PrimaryCare, cancerTreatmentHistory, Procedure, [["Erfolgte Tumortherapie"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-targeted-therapy"
* insert Branching(controls, all, [["Parallele Zweige"]], [["Parallel branches"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_ReSplit)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert UnnamedBranch(controls-1)
* insert BranchBefore(radiological-control-necessary)
* insert UnnamedBranch(controls-2)
* insert BranchBefore(operability-check-necessary)
* insert UnnamedBranch(controls-3)
* insert BranchBefore(monitoring-planned)
* insert Branching(radiological-control-necessary, exactly-one, [["Radiologische Verlaufskontrolle notwendig?"]], [["Radiological control necessary?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Radiol_S)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(radiological-control-necessary-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(radiological-control)
* insert Branch(radiological-control-necessary-no, [["Nein"]], [["No"]])
* insert BranchBefore(continue-systemic-therapy)
* insert Branching(operability-check-necessary, exactly-one, [["Überprüfung der funktionellen Operabilität notwendig?"]], [["Check of the functional operability necessary?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Funkt_S)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(operability-check-necessary-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(operability)
* insert Branch(operability-check-necessary-no, [["Nein"]], [["No"]])
* insert BranchBefore(continue-systemic-therapy)
* insert Branching(monitoring-planned, exactly-one, [["Monitoring in Behandlungsplan vorgesehen?"]], [["Monitoring in the treatment plan?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Monit_S)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(monitoring-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(monitoring)
* insert Branch(monitoring-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(continue-systemic-therapy)
* insert Step(other-therapy, [["Sonstige Therapie durchführen"]], [["Perform another therapy"]])
* insert Note([["Bedingung: Der Behandlungsplan sieht eine sonstige Therapie vor. Das Modell nennt lokale Maßnahmen und lokal ablative Therapie. Parallel zu den anderen Therapiearten."]], [["Condition: the treatment plan contains another therapy. The model names local measures and local ablative therapy. In parallel with the other kinds of therapy."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_1mvnvbc)
* insert SourceS3Lung([[Empfehlungen 8.78, 8.156 und 8.160]])
* insert SourceS3Lung([[Kapitel 10, Empfehlungen 8.129, 8.158, 8.159 und 8.161]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(tumour-board)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* insert DataOutput(PrimaryCare, cancerTreatmentHistory, Procedure, [["Erfolgte Tumortherapie"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-other-therapy"
* insert Step(end-of-life-care, [["Versorgung am Lebensende / Best Supportive Care durchführen"]], [["Provide end-of-life care or best supportive care"]])
* insert Note([["Bedingung: Der Behandlungsplan sieht eine Versorgung am Lebensende oder Best Supportive Care vor. Parallel zu den anderen Therapiearten."]], [["Condition: the treatment plan contains end-of-life care or best supportive care. In parallel with the other kinds of therapy."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_1vyn60u)
* insert SourceS3Lung([[Empfehlungen 8.2 bis 8.6 und 14.1 bis 14.9]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(tumour-board)
* insert SendsTo(practice-palliative-care)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-end-of-life-care"
* insert Step(attend-treatment, [["An Behandlungstermin(en) teilnehmen"]], [["Attend the treatment appointment(s)"]])
* insert Note([["Parallel zu den Kontroll- und Monitoringterminen. Der Schritt kann sich laut Modell wiederholen."]], [["In parallel with the appointments for controls and monitoring. According to the model the step can repeat."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_10yzvbq)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(attend-consultation)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-attend-treatment"
* insert Step(attend-monitoring, [["An Kontroll-/Monitoringtermin(en) teilnehmen"]], [["Attend the appointment(s) for controls and monitoring"]])
* insert Note([["Parallel zu den Behandlungsterminen. Beschwerden gehen auch an die hausärztliche Praxis."]], [["In parallel with the treatment appointments. Complaints also go to the general practice."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_Pat_Beschwerden)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(attend-consultation)
* insert SendsTo(radiological-control)
* insert SendsTo(operability)
* insert SendsTo(monitoring)
* insert SendsTo(practice-co-treatment)
* insert DataInput(Treatment, surveillanceVisit, Encounter, [["Verlaufskontroll-Visite unter Systemtherapie (Anamnese und körperliche Untersuchung)"]])
* insert DataInput(Treatment, consultationModality, Encounter, [["Kontaktform der Verlaufskontrolle (Präsenz / Video / Telefon)"]])
* insert DataInput(Treatment, postInductionEvaluationDate, Encounter, [["Basisevaluation nach Abschluss der Induktionsbehandlung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-attend-monitoring"
* insert Step(radiological-control, [["Radiologische Verlaufskontrolle durchführen"]], [["Perform the radiological control"]])
* insert Note([["Bedingung: Eine radiologische Verlaufskontrolle ist notwendig. Das Modell nennt eine Kontrolle nach 2, spätestens 3 Zyklen. Rücksprung: Wird die Systemtherapie fortgesetzt, folgen Therapien und Kontrollen erneut."]], [["Condition: a radiological control is necessary. The model names a control after 2, at the latest 3 cycles. Return: if the systemic therapy goes on, therapies and controls follow again."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_Radiol)
* insert SourceS3Lung([[Empfehlungen 8.31, 8.84, 8.100, 8.120, 8.132, 8.139, 8.143, 8.145 und 8.147]])
* insert SourceS3Lung([[Empfehlungen 9.26 und 16.9]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(continue-systemic-therapy)
* insert DataOutput(Treatment, restagingImagingDate, Procedure, [["Restaging-Bildgebung Datum"]])
* insert DataOutput(Treatment, recistResponse, Observation, [["RECIST-1.1-Therapieansprechen"]])
* insert DataOutput(Treatment, brainMriUnderTherapy, Procedure, [["Schädel-MRT unter Systemtherapie (Verdacht oder Überwachung)"]])
* insert DataOutput(Aftercare, brainMriFinding, DiagnosticReport, [["Schädel-MRT — Befund"]])
* insert DataOutput(Treatment, postInductionEvaluationDate, Encounter, [["Basisevaluation nach Abschluss der Induktionsbehandlung"]])
* insert DataOutput(PrimaryCare, currentTumorStatus, Observation, [["Aktueller Tumorstatus"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-radiological-control"
* insert Step(operability, [["Funktionelle Operabilität überprüfen"]], [["Check the functional operability"]])
* insert Note([["Bedingung: Eine Überprüfung der funktionellen Operabilität ist notwendig, zum Beispiel vor einer Resektion nach neoadjuvanter Therapie. Rücksprung: Wird die Systemtherapie fortgesetzt, folgen Therapien und Kontrollen erneut."]], [["Condition: a check of the functional operability is necessary, for example before a resection after neoadjuvant therapy. Return: if the systemic therapy goes on, therapies and controls follow again."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_Funkt)
* insert SourceS3Lung([[Empfehlung 8.31]])
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(continue-systemic-therapy)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-operability"
* insert Step(monitoring, [["Monitoring (während Immun-(Kombinations-)Therapie) durchführen"]], [["Perform the monitoring (during immunotherapy, alone or in combination)"]])
* insert Note([["Bedingung: Der Behandlungsplan sieht ein Monitoring vor. Rücksprung: Wird die Systemtherapie fortgesetzt, folgen Therapien und Kontrollen erneut."]], [["Condition: the treatment plan contains a monitoring. Return: if the systemic therapy goes on, therapies and controls follow again."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_Monitoring)
* insert SourceS3Lung([[Empfehlungen 8.87 und 8.102]])
* insert SourceS3Lung([[Empfehlungen 8.103, 16.2 und 16.9]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(continue-systemic-therapy)
* insert DataOutput(Treatment, surveillanceVisit, Encounter, [["Verlaufskontroll-Visite unter Systemtherapie (Anamnese und körperliche Untersuchung)"]])
* insert DataOutput(Treatment, adverseEventCtcae, AdverseEvent, [["Unerwünschtes Ereignis (CTCAE)"]])
* insert DataOutput(Treatment, adverseEventCtcaeGrade, AdverseEvent, [["CTCAE-Grad"]])
* insert DataOutput(Treatment, immuneRelatedAdverseEvent, AdverseEvent, [["Immunvermittelte Nebenwirkung (irAE)"]])
* insert DataOutput(Treatment, laboratoryPanelSurveillance, DiagnosticReport, [["Basislabor unter Systemtherapie"]])
* insert DataOutput(Treatment, ecogPerformanceStatusSurveillance, Observation, [["ECOG Performance Status (Surveillance)"]])
* insert DataOutput(Treatment, consultationModality, Encounter, [["Kontaktform der Verlaufskontrolle (Präsenz / Video / Telefon)"]])
* insert DataOutput(Treatment, postInductionEvaluationDate, Encounter, [["Basisevaluation nach Abschluss der Induktionsbehandlung"]])
* insert DataOutput(Aftercare, physicalExaminationFinding, Observation, [["Körperliche Untersuchung — Befund"]])
* insert DataOutput(Treatment, weightChangePercent, Observation, [["Gewichtsverlust (%)"]])
* insert DataOutput(Treatment, qolEortcQlqC30, Observation, [["EORTC QLQ-C30 Globalskala"]])
* insert DataOutput(PrimaryCare, treatmentSideEffectOrComplication, Condition, [["Nebenwirkung / Komplikation der Tumortherapie (als Diagnose)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-monitoring"
* insert Branching(continue-systemic-therapy, exactly-one, [["Systemtherapie fortsetzen?"]], [["Continue the systemic therapy?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Fortsetzen)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(continue-systemic-therapy-yes, [["Ja"]], [["Yes"]])
* insert BranchNote([["Rücksprung: zu den Radio- und Systemtherapien."]], [["Return: to the radiotherapy and systemic therapies."]])
* insert Branch(continue-systemic-therapy-no, [["Nein"]], [["No"]])
* insert BranchBefore(progression)
* insert Branching(progression, exactly-one, [["Progress unter zielgerichteter Therapie?"]], [["Progression under targeted therapy?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Progress)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(progression-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(resistance-testing)
* insert Branch(progression-no, [["Nein"]], [["No"]])
* insert BranchBefore(tumour-board)
* insert Step(resistance-testing, [["Umfassende Resistenztestung durchführen"]], [["Perform the comprehensive test for resistance"]])
* insert Note([["Bedingung: Die Systemtherapie endet, und die Erkrankung schreitet unter zielgerichteter Therapie fort."]], [["Condition: the systemic therapy ends and the disease progresses under targeted therapy."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_Resistenz)
* insert SourceS3Lung([[Empfehlungen 8.124, 8.127 und 8.136]])
* insert SourceS3Lung([[Empfehlungen 6.65 und 6.66]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(tumour-board)
* insert DataOutput(Treatment, molecularRetestingCtdna, DiagnosticReport, [["Molekulares Retesting (ctDNA / Re-Biopsie)"]])
* insert DataOutput(Treatment, molecularResistanceFinding, Observation, [["Molekulares Resistenzergebnis"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-resistance-testing"
* insert Step(tumour-board, [["Thorax-Onkologisches Tumorboard durchführen"]], [["Hold the thoracic oncology tumour board"]])
* insert Note([["Das Tumorboard bewertet die Ergebnisse und passt den Behandlungsplan an."]], [["The tumour board assesses the results and adapts the treatment plan."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_Tumorboard)
* insert SourceS3Lung([[Empfehlungen 8.18, 8.24, 8.41, 8.62, 8.119, 8.128, 8.131, 8.133, 8.137, 8.138, 8.141, 8.157 und 8.160]])
* insert SourceS3Lung([[Empfehlungen 8.117, 8.120, 8.129, 8.132, 8.139, 8.143, 8.145, 8.147 und 17.2]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(patient-consultation)
* insert DataInput(Treatment, recistResponse, Observation, [["RECIST-1.1-Therapieansprechen"]])
* insert DataInput(Treatment, molecularResistanceFinding, Observation, [["Molekulares Resistenzergebnis"]])
* insert DataOutput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* insert DataOutput(PrimaryCare, currentTumorStatus, Observation, [["Aktueller Tumorstatus"]])
* insert DataOutput(PrimaryCare, treatmentIntent, Procedure, [["Therapieintention"]])
* insert DataOutput(Aftercare, prophylacticCranialIrradiationStatus, Procedure, [["Prophylaktische Schädelbestrahlung (PCI) — Status"]])
* insert DataOutput(Aftercare, brainMetastasisRiskProfile, RiskAssessment, [["Individuelles Risiko für zerebrale Metastasierung"]])
* insert DataOutput(PrimaryCare, recommendationsForPrimaryCare, CarePlan, [["Empfehlungen / weiteres Prozedere für die Hausarztpraxis"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-tumour-board"
* insert Step(patient-consultation, [["Patientengespräch führen"]], [["Hold the patient consultation"]])
* insert Note([["Rücksprung: Folgt eine weitere Therapiephase oder Therapielinie, beginnt der Ablauf erneut mit den Therapiearten. Andernfalls geht er in die Nachsorge über."]], [["Return: if another phase or line of therapy follows, the sequence starts again with the kinds of therapy. Otherwise it passes to the aftercare."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_PatGespr)
* insert SourceS3Lung([[Empfehlungen 8.42, 8.46 bis 8.50 und 8.58]])
* insert SourceS3Lung([[Empfehlungen 7.1, 7.3 bis 7.6, 7.9 und 8.77]])
* insert ProposedSource
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Before(next-phase)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* insert DataOutput(PrimaryCare, treatmentStatus, Observation, [["Therapiestatus"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-patient-consultation"
* insert Branching(next-phase, exactly-one, [["Weitere Therapiephase / -linie?"]], [["Further phase or line of therapy?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Weiter)
* insert Actor(practitioner, [[Klinik/Zentrum]], [[Hospital or centre]])
* insert Branch(next-phase-yes, [["Ja"]], [["Yes"]])
* insert BranchNote([["Rücksprung: zum Beginn mit allen Therapiearten."]], [["Return: to the start with all kinds of therapy."]])
* insert Branch(next-phase-no, [["Nein"]], [["No"]])
* insert BranchNote([["Ende der Behandlungsphase (Übergang in Nachsorge)."]], [["End of the treatment phase (transition to the aftercare)."]])
* insert Step(attend-consultation, [["An Patientengespräch teilnehmen"]], [["Take part in the patient consultation"]])
* insert Note([["Rücksprung: Ist eine weitere Therapiephase oder Therapielinie vereinbart, beginnt der Ablauf der Person erneut. Andernfalls geht er in die Nachsorge über."]], [["Return: if another phase or line of therapy is agreed, the sequence of the person starts again. Otherwise it passes to the aftercare."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_Pat_Gespraech)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(patient-next-phase)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-attend-consultation"
* insert Branching(patient-next-phase, exactly-one, [["Weitere Therapiephase / -linie vereinbart?"]], [["Further phase or line of therapy agreed?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_Pat_Weiter)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Branch(patient-next-phase-yes, [["Ja"]], [["Yes"]])
* insert BranchNote([["Rücksprung: zum Beginn der Behandlungsphase für die Person."]], [["Return: to the start of the treatment phase for the person."]])
* insert Branch(patient-next-phase-no, [["Nein"]], [["No"]])
* insert BranchNote([["Ende: Übergang in Nachsorge."]], [["End: transition to the aftercare."]])
* insert Branching(practice-care, all, [["Parallele Zweige"]], [["Parallel branches"]])
* insert Note([["Beginn der Behandlungsphase in der hausärztlichen Praxis."]], [["Start of the treatment phase in the general practice."]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_HA_Split)
* insert Actor(practitioner, [[Hausärztliche Praxis]], [[General practice]])
* insert StartEvent(Event_HA_Start)
* insert UnnamedBranch(practice-care-1)
* insert BranchBefore(practice-co-treatment)
* insert UnnamedBranch(practice-care-2)
* insert BranchBefore(palliative-care-planned)
* insert Branching(palliative-care-planned, exactly-one, [["Palliativversorgung vorgesehen?"]], [["Palliative care planned?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_HA_Pall_S)
* insert Actor(practitioner, [[Hausärztliche Praxis]], [[General practice]])
* insert Branch(palliative-care-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(practice-palliative-care)
* insert Branch(palliative-care-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(practice-coordination)
* insert Step(practice-co-treatment, [["Hausärztliche Mitbetreuung durchführen"]], [["Provide the co-treatment by the general practice"]])
* insert Note([["Während der gesamten Behandlungsphase."]], [["During the whole treatment phase."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_HA_Mitbetreuung)
* insert Actor(practitioner, [[Hausärztliche Praxis]], [[General practice]])
* insert Before(practice-coordination)
* insert DataInput(PrimaryCare, reasonForEncounter, Encounter, [["Beratungsanlass / Symptome"]])
* insert DataInput(PrimaryCare, currentMedicationPlan, MedicationRequest, [["Aktuelle Medikation / Medikationsplan (BMP/eMP)"]])
* insert DataOutput(PrimaryCare, acuteIntercurrentIllness, Condition, [["Akute (interkurrente) Erkrankung"]])
* insert DataOutput(PrimaryCare, treatmentSideEffectOrComplication, Condition, [["Nebenwirkung / Komplikation der Tumortherapie (als Diagnose)"]])
* insert DataOutput(PrimaryCare, standardizedAssessmentScore, Observation, [["Standardisiertes Assessment (Score)"]])
* insert DataOutput(PrimaryCare, immunizationStatus, Immunization, [["Impfstatus"]])
* insert DataOutput(PrimaryCare, workIncapacityCertificate, Condition, [["Arbeitsunfähigkeit (AU)"]])
* insert DataOutput(PrimaryCare, lastPracticeContactDate, Encounter, [["Letzter Kontakt in der Hausarztpraxis"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-practice-co-treatment"
* insert Step(practice-palliative-care, [["Allgemeine ambulante Palliativversorgung durchführen"]], [["Provide the general outpatient palliative care"]])
* insert Note([["Bedingung: Eine Palliativversorgung ist vorgesehen. Parallel zur Mitbetreuung."]], [["Condition: palliative care is intended. In parallel with the co-treatment."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_HA_AAPV)
* insert SourceS3Palliative([[Empfehlung 5.6]])
* insert ProposedSource
* insert Actor(practitioner, [[Hausärztliche Praxis]], [[General practice]])
* insert Before(practice-coordination)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-practice-palliative-care"
* insert Step(practice-coordination, [["Weiterbetreuung abstimmen"]], [["Coordinate the further care"]])
* insert Note([["Rücksprung: Folgt eine weitere Therapiephase oder Therapielinie, beginnt die Mitbetreuung erneut. Andernfalls geht der Ablauf in die Nachsorge über."]], [["Return: if another phase or line of therapy follows, the co-treatment starts again. Otherwise the sequence passes to the aftercare."]])
* insert BpmnTask(lung-cancer-treatment-pathway, Activity_HA_Arztbrief)
* insert Actor(practitioner, [[Hausärztliche Praxis]], [[General practice]])
* insert Before(practice-next-phase)
* insert DataOutput(PrimaryCare, treatmentStatus, Observation, [["Therapiestatus"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-treatment-practice-coordination"
* insert Branching(practice-next-phase, exactly-one, [["Weitere Therapiephase / -linie?"]], [["Further phase or line of therapy?"]])
* insert BpmnGateway(lung-cancer-treatment-pathway, Gateway_HA_Weiter)
* insert Actor(practitioner, [[Hausärztliche Praxis]], [[General practice]])
* insert Branch(practice-next-phase-yes, [["Ja"]], [["Yes"]])
* insert BranchNote([["Rücksprung: zum Beginn der Behandlungsphase in der hausärztlichen Praxis."]], [["Return: to the start of the treatment phase in the general practice."]])
* insert Branch(practice-next-phase-no, [["Nein"]], [["No"]])
* insert BranchNote([["Ende: Übergang in Nachsorge."]], [["End: transition to the aftercare."]])

Instance: mihub-ad-treatment-trial-consent
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Einwilligung zur Studienteilnahme erteilen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(treatment, Treatment, trial-consent, TrialConsent, [["Einwilligung zur Studienteilnahme erteilen"]], [["Give the consent to the participation in the study"]], Behandlung, treatment, [[Patient:in]], [[Patient]])

Instance: mihub-ad-treatment-trial-enrolment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Studieneinschluss durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, trial-enrolment, TrialEnrolment, [["Studieneinschluss durchführen"]], [["Perform the inclusion in the study"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-resection
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Resektion durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, resection, Resection, [["Resektion durchführen"]], [["Perform the resection"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-ptnm-staging
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "pTNM-Staging durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, ptnm-staging, PtnmStaging, [["pTNM-Staging durchführen"]], [["Perform the pTNM staging"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-radiotherapy
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Radiotherapie durchführen [LC SoS 6.1]"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, radiotherapy, Radiotherapy, [["Radiotherapie durchführen [LC SoS 6.1]"]], [["Perform the radiotherapy [LC SoS 6.1]"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-chemotherapy
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Chemotherapie durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, chemotherapy, Chemotherapy, [["Chemotherapie durchführen"]], [["Perform the chemotherapy"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-immunotherapy
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Immuntherapie durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, immunotherapy, Immunotherapy, [["Immuntherapie durchführen"]], [["Perform the immunotherapy"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-targeted-therapy
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zielgerichtete Therapie durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, targeted-therapy, TargetedTherapy, [["Zielgerichtete Therapie durchführen"]], [["Perform the targeted therapy"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-other-therapy
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Sonstige Therapie durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, other-therapy, OtherTherapy, [["Sonstige Therapie durchführen"]], [["Perform another therapy"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-end-of-life-care
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Versorgung am Lebensende / Best Supportive Care durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, end-of-life-care, EndOfLifeCare, [["Versorgung am Lebensende / Best Supportive Care durchführen"]], [["Provide end-of-life care or best supportive care"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-attend-treatment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "An Behandlungstermin(en) teilnehmen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(treatment, Treatment, attend-treatment, AttendTreatment, [["An Behandlungstermin(en) teilnehmen"]], [["Attend the treatment appointment(s)"]], Behandlung, treatment, [[Patient:in]], [[Patient]])

Instance: mihub-ad-treatment-attend-monitoring
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "An Kontroll-/Monitoringtermin(en) teilnehmen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(treatment, Treatment, attend-monitoring, AttendMonitoring, [["An Kontroll-/Monitoringtermin(en) teilnehmen"]], [["Attend the appointment(s) for controls and monitoring"]], Behandlung, treatment, [[Patient:in]], [[Patient]])

Instance: mihub-ad-treatment-radiological-control
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Radiologische Verlaufskontrolle durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, radiological-control, RadiologicalControl, [["Radiologische Verlaufskontrolle durchführen"]], [["Perform the radiological control"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-operability
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Funktionelle Operabilität überprüfen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, operability, Operability, [["Funktionelle Operabilität überprüfen"]], [["Check the functional operability"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-monitoring
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Monitoring (während Immun-(Kombinations-)Therapie) durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, monitoring, Monitoring, [["Monitoring (während Immun-(Kombinations-)Therapie) durchführen"]], [["Perform the monitoring (during immunotherapy, alone or in combination)"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-resistance-testing
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Umfassende Resistenztestung durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, resistance-testing, ResistanceTesting, [["Umfassende Resistenztestung durchführen"]], [["Perform the comprehensive test for resistance"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-tumour-board
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Thorax-Onkologisches Tumorboard durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, tumour-board, TumourBoard, [["Thorax-Onkologisches Tumorboard durchführen"]], [["Hold the thoracic oncology tumour board"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-patient-consultation
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Patientengespräch führen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Klinik/Zentrum."
* insert StepActivity(treatment, Treatment, patient-consultation, PatientConsultation, [["Patientengespräch führen"]], [["Hold the patient consultation"]], Behandlung, treatment, [[Klinik/Zentrum]], [[Hospital or centre]])

Instance: mihub-ad-treatment-attend-consultation
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "An Patientengespräch teilnehmen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(treatment, Treatment, attend-consultation, AttendConsultation, [["An Patientengespräch teilnehmen"]], [["Take part in the patient consultation"]], Behandlung, treatment, [[Patient:in]], [[Patient]])

Instance: mihub-ad-treatment-practice-co-treatment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Hausärztliche Mitbetreuung durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Hausärztliche Praxis."
* insert StepActivity(treatment, Treatment, practice-co-treatment, PracticeCoTreatment, [["Hausärztliche Mitbetreuung durchführen"]], [["Provide the co-treatment by the general practice"]], Behandlung, treatment, [[Hausärztliche Praxis]], [[General practice]])

Instance: mihub-ad-treatment-practice-palliative-care
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Allgemeine ambulante Palliativversorgung durchführen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Hausärztliche Praxis."
* insert StepActivity(treatment, Treatment, practice-palliative-care, PracticePalliativeCare, [["Allgemeine ambulante Palliativversorgung durchführen"]], [["Provide the general outpatient palliative care"]], Behandlung, treatment, [[Hausärztliche Praxis]], [[General practice]])

Instance: mihub-ad-treatment-practice-coordination
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Weiterbetreuung abstimmen"
Description: "Aktivität im Teilpfad Behandlung. Ausführend im BPMN-Modell: Hausärztliche Praxis."
* insert StepActivity(treatment, Treatment, practice-coordination, PracticeCoordination, [["Weiterbetreuung abstimmen"]], [["Coordinate the further care"]], Behandlung, treatment, [[Hausärztliche Praxis]], [[General practice]])
