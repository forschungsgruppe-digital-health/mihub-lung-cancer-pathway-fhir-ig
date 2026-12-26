// Module diagnostic: workflow of the sub-pathway and one activity per step.
// Steps, branchings, participants and order come from the BPMN model
// lung-cancer-diagnostic-pathway, v0.7.0-rc.3 (CC BY-SA 4.0). Message flows
// between the participants count as order. Inputs and outputs are data
// elements of the catalogue. mappings/catalogue-steps.csv holds its references
// to the model, mappings/step-data-elements.csv the basis of all other entries.
// The direction is a proposal of the AI, see docs/analysis/A4-inputs-and-outputs.md.
// scripts/step-sources.mjs writes the lines with the guidelines and regulations.
// The model is under acceptance (version of 2026-12-03). No clinical review yet.

Instance: mihub-pd-diagnostic-workflow
InstanceOf: MiHUB_PR_Pathway_WorkflowDefinition
Usage: #definition
Title: "Ablauf der Diagnostik"
Description: "Ablauf des Teilpfads Diagnostik von der Akuteinweisung oder Überweisung bis zum Ende der Staging-Diagnostik. Entwurf aus einem BPMN-Modell in Abnahme."
* insert PlanMetadata(mihub-pd-diagnostic-workflow, MiHUB_PD_Diagnostic_Workflow, [["Ablauf der Diagnostik"]], [["Sequence of the diagnostic work-up"]], [["Ablauf des Teilpfads Diagnostik von der Akuteinweisung oder Überweisung bis zum Ende der Staging-Diagnostik. Entwurf aus einem BPMN-Modell in Abnahme."]], [["Sequence of the sub-pathway diagnostic work-up from the emergency admission or the referral to the end of the staging. Draft from a BPMN model under acceptance."]])
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* insert BpmnModel(lung-cancer-diagnostic-pathway)
* insert Step(present-emergency, [["In Notaufnahme vorstellen"]], [["Present to the emergency department"]])
* insert Note([["Beginn: Die Person hat eine Akuteinweisung erhalten."]], [["Start: the person has received an emergency admission."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_0gmr94n)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert StartEvent(Event_013x87v)
* insert Before(emergency-examinations)
* insert Before(patient-has-ct)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-present-emergency"
* insert Branching(emergency-examinations, all, [["Parallele Zweige"]], [["Parallel branches"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_1mespf4)
* insert Actor(practitioner, [[Notaufnahme]], [[Emergency department]])
* insert UnnamedBranch(emergency-examinations-1)
* insert BranchBefore(history-examination)
* insert UnnamedBranch(emergency-examinations-2)
* insert BranchBefore(basic-laboratory)
* insert Branching(patient-has-ct, exactly-one, [["CT-Befund/-Bild dabei?"]], [["CT report or images at hand?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_01xgb2i)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Branch(patient-has-ct-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(patient-suspicion)
* insert BranchSendsTo(assess-nodule)
* insert Branch(patient-has-ct-no, [["Nein"]], [["No"]])
* insert BranchBefore(patient-suspicion)
* insert Step(history-examination, [["Anamnese & körperl. Untersuchung durchführen"]], [["Take the history and perform the physical examination"]])
* insert Note([["Parallel zum Basislabor."]], [["In parallel with the basic laboratory tests."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_0frr8ic)
* insert SourceS3Lung([[Empfehlung 6.1]])
* insert SourceS3Lung([[Empfehlung 3.1]])
* insert ProposedSource
* insert Actor(practitioner, [[Notaufnahme]], [[Emergency department]])
* insert Before(emergency-has-ct)
* insert DataOutput(Entry, ecogPerformanceStatusInitialEntry, Observation, [["ECOG-Status bei erstem Verdacht"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_EcogStatus)
* insert DataOutput(Screening, packYearsCalculated, Observation, [["Packungsjahre"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_PackYears)
* insert DataOutput(Entry, familyHistoryOfCancer, FamilyMemberHistory, [["Familienanamnese bösartiger Erkrankungen"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_FamilyMemberCancer)
* insert DataOutput(Entry, familyHistoryOfCancer, Observation, [["Familienanamnese bösartiger Erkrankungen"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_FamilyHistory)
* insert DataOutput(Entry, occupationalHistory, Observation, [["Arbeitsanamnese"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_OccupationalHistory)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-history-examination"
* insert Step(basic-laboratory, [["Basislabor veranlassen"]], [["Order the basic laboratory tests"]])
* insert Note([["Parallel zu Anamnese und körperlicher Untersuchung."]], [["In parallel with the history and the physical examination."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1joquyp)
* insert SourceS3Lung([[Kapitel 6.2]])
* insert Actor(practitioner, [[Notaufnahme]], [[Emergency department]])
* insert Before(emergency-has-ct)
* insert DataOutput(Entry, baselineLaboratoryPanel, DiagnosticReport, [["Basislabor bei Erstdiagnostik"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_LaboratoryReport)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-basic-laboratory"
* insert Branching(emergency-has-ct, exactly-one, [["Hat Patient:in CT-Befund/-Bild dabei?"]], [["Does the patient bring a CT report or images?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_0bcg2t5)
* insert Actor(practitioner, [[Notaufnahme]], [[Emergency department]])
* insert Branch(emergency-has-ct-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(assess-nodule)
* insert Branch(emergency-has-ct-no, [["Nein"]], [["No"]])
* insert BranchBefore(inform-ct-emergency)
* insert Step(inform-ct-emergency, [["Patient:in aufklären (CT)"]], [["Inform the patient (CT)"]])
* insert Note([["Bedingung: Die Person bringt keinen CT-Befund und keine CT-Bilder mit."]], [["Condition: the person does not bring a CT report or CT images."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_0roel2s)
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(ct-emergency)
* insert Before(patient-suspicion)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-inform-ct-emergency"
* insert Step(ct-emergency, [["CT durchführen Thorax + Oberbauch (EK 6.4), Notaufnahme"]], [["Perform the CT of thorax and upper abdomen (EK 6.4), emergency department"]])
* insert Note([["Bedingung: Die Person bringt keinen CT-Befund und keine CT-Bilder mit. Nur bei Verdacht und absehbarer Therapieoption."]], [["Condition: the person does not bring a CT report or CT images. Only with a suspicion and a foreseeable option for therapy."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_07er6xk)
* insert SourceS3Lung([[Empfehlung 6.4]])
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(assess-nodule)
* insert DataOutput(Entry, ctThoraxInitialEntry, Procedure, [["CT des Thorax bei erstem Verdacht"]])
* insert DataOutput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* insert DataOutput(PrimaryCare, tumorLocalisation, Condition, [["Tumorlokalisation"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-ct-emergency"
* insert Step(assess-nodule, [["Rundherdabklärung durchführen"]], [["Work up the pulmonary nodule"]])
* insert Note([["Grundlage ist das CT des Hauses oder der mitgebrachte Befund."]], [["The basis is the CT of the hospital or the report that the person brings."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1nls1q7)
* insert SourceS3Lung([[Empfehlungen 6.28 bis 6.30]])
* insert ProposedSource
* insert Actor(practitioner, [[Notaufnahme]], [[Emergency department]])
* insert Before(discuss-findings-emergency)
* insert DataInput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-assess-nodule"
* insert Step(discuss-findings-emergency, [["Befundbesprechung mit Patient:in durchführen"]], [["Discuss the findings with the patient"]])
* insert Note([["Ohne Verdacht auf ein Lungenkarzinom verlässt die Person den Lungenkrebspfad."]], [["Without a suspicion of lung cancer the person leaves the lung cancer pathway."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1f66i6o)
* insert Actor(practitioner, [[Notaufnahme]], [[Emergency department]])
* insert Before(emergency-suspicion)
* insert Before(patient-suspicion)
* insert DataInput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-discuss-findings-emergency"
* insert Branching(emergency-suspicion, exactly-one, [["Verdacht auf Lungenkarzinom?"]], [["Suspicion of lung cancer?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_057y4za)
* insert Actor(practitioner, [[Notaufnahme]], [[Emergency department]])
* insert Branch(emergency-suspicion-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(open-suspected)
* insert Branch(emergency-suspicion-possible, [["Möglich"]], [["Possible"]])
* insert BranchBefore(open-possible)
* insert Branch(emergency-suspicion-no, [["Nein"]], [["No"]])
* insert BranchNote([["Ende: Patient:in tritt aus Lungenkrebspfad aus."]], [["End: the patient leaves the lung cancer pathway."]])
* insert Branching(patient-suspicion, exactly-one, [["Verdacht auf Lungenkarzinom?"]], [["Suspicion of lung cancer?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_0bajzr1)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Branch(patient-suspicion-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(arrange-appointments)
* insert Branch(patient-suspicion-possible, [["Möglich"]], [["Possible"]])
* insert BranchBefore(open-possible-patient)
* insert Branch(patient-suspicion-no, [["Nein"]], [["No"]])
* insert BranchNote([["Ende: Austritt aus Lungenkrebspfad."]], [["End: exit from the lung cancer pathway."]])
* insert Step(open-suspected, [["Offene Aufgabe der Notaufnahme bei Verdacht"]], [["Open task of the emergency department with a suspicion"]])
* insert Note([["Bedingung: Es besteht Verdacht auf ein Lungenkarzinom. Das Modell nennt die Aufgabe nur „...?“."]], [["Condition: lung cancer is suspected. The model names the task only “...?”."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1ba3jn8)
* insert Actor(practitioner, [[Notaufnahme]], [[Emergency department]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-open-suspected"
* insert Step(open-possible, [["Offene Aufgabe der Notaufnahme bei möglichem Verdacht"]], [["Open task of the emergency department with a possible suspicion"]])
* insert Note([["Bedingung: Ein Lungenkarzinom ist möglich. Das Modell nennt die Aufgabe nur „...?“ und fragt nach CT-Verlaufskontrolle oder Übergang in die Früherkennung."]], [["Condition: lung cancer is possible. The model names the task only “...?” and asks for a CT control or the transition to screening."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_02qsywk)
* insert Actor(practitioner, [[Notaufnahme]], [[Emergency department]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-open-possible"
* insert Step(open-possible-patient, [["Offene Aufgabe der Person bei möglichem Verdacht"]], [["Open task of the person with a possible suspicion"]])
* insert Note([["Bedingung: Ein Lungenkarzinom ist möglich. Das Modell nennt die Aufgabe nur „...?“ und fragt nach CT-Verlaufskontrolle oder Übergang in die Früherkennung."]], [["Condition: lung cancer is possible. The model names the task only “...?” and asks for a CT control or the transition to screening."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1t2g2mf)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-open-possible-patient"
* insert Step(present-outpatient, [["In Ambulanz vorstellen"]], [["Present to the outpatient clinic"]])
* insert Note([["Beginn: Die Person hat eine Überweisung erhalten."]], [["Start: the person has received a referral."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1x2gu5m)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert StartEvent(Event_1dd49r8)
* insert Before(outpatient-has-ct)
* insert Before(arrange-appointments)
* insert DataInput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-present-outpatient"
* insert Branching(outpatient-has-ct, exactly-one, [["Hat Patient:in CT-Befund/-Bild dabei?"]], [["Does the patient bring a CT report or images?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_03qkjwe)
* insert Actor(practitioner, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])
* insert Branch(outpatient-has-ct-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(region)
* insert Branch(outpatient-has-ct-no, [["Nein"]], [["No"]])
* insert BranchBefore(inform-ct-outpatient)
* insert Step(inform-ct-outpatient, [["Patientenaufklärung (CT)"]], [["Patient information (CT)"]])
* insert Note([["Bedingung: Die Person bringt keinen CT-Befund und keine CT-Bilder mit."]], [["Condition: the person does not bring a CT report or CT images."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_0gzrsm0)
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(ct-outpatient)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-inform-ct-outpatient"
* insert Step(ct-outpatient, [["CT durchführen Thorax + Oberbauch (EK 6.4), Ambulanz"]], [["Perform the CT of thorax and upper abdomen (EK 6.4), outpatient clinic"]])
* insert Note([["Bedingung: Die Person bringt keinen CT-Befund und keine CT-Bilder mit. Nur bei Verdacht und absehbarer Therapieoption."]], [["Condition: the person does not bring a CT report or CT images. Only with a suspicion and a foreseeable option for therapy."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1hdu93w)
* insert SourceS3Lung([[Empfehlung 6.4]])
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(region)
* insert DataOutput(Entry, ctThoraxInitialEntry, Procedure, [["CT des Thorax bei erstem Verdacht"]])
* insert DataOutput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* insert DataOutput(PrimaryCare, tumorLocalisation, Condition, [["Tumorlokalisation"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-ct-outpatient"
* insert Branching(region, exactly-one, [["In welcher Region ist die Klinik bzw. das Zentrum?"]], [["In which region is the hospital or centre?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_1lyd1az)
* insert Actor(practitioner, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])
* insert Branch(region-cottbus, [["Cottbus"]], [["Cottbus"]])
* insert BranchBefore(tumour-board-first)
* insert Branch(region-dresden, [["Dresden"]], [["Dresden"]])
* insert BranchBefore(plan-next-appointments)
* insert Step(tumour-board-first, [["Patient:in im Lungentumorboard besprechen, vor dem Staging"]], [["Discuss the patient in the lung tumour board, before the staging"]])
* insert Note([["Bedingung: Das Modell sieht den Schritt nur für die Region Cottbus vor. In der Region Dresden entfällt er."]], [["Condition: the model holds this step for the region of Cottbus only. In the region of Dresden it is left out."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1sshh3r)
* insert SourceS3Lung([[Empfehlung 6.37]])
* insert ProposedSource
* insert Actor(practitioner, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])
* insert Before(plan-next-appointments)
* insert DataInput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* insert DataOutput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-tumour-board-first"
* insert Step(plan-next-appointments, [["Mit Patient:in die nächsten Termine vereinbaren und Befunde besprechen"]], [["Arrange the next appointments with the patient and discuss the findings"]])
* insert Note([["Ist eine Lokaltherapie notwendig, geht der Ablauf in die Behandlung über. Rücksprung hierher: vom Lungentumorboard, wenn weitere Untersuchungen notwendig sind."]], [["If a local therapy is necessary, the sequence passes to the treatment. Return to this step: from the lung tumour board if further examinations are necessary."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1hn7b67)
* insert Actor(practitioner, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])
* insert Before(next-phase)
* insert Before(arrange-appointments)
* insert DataInput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-plan-next-appointments"
* insert Branching(next-phase, exactly-one, [["Lokaltherapie oder diagnostische Schritte notwendig?"]], [["Local therapy or diagnostic steps necessary?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_01vdkv0)
* insert Actor(practitioner, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])
* insert Branch(next-phase-diagnostics, [["Diagnostische Schritte notwendig"]], [["Diagnostic steps necessary"]])
* insert BranchBefore(staging-examinations)
* insert Branch(next-phase-local-therapy, [["Lokaltherapie notwendig"]], [["Local therapy necessary"]])
* insert BranchNote([["Ende: Übergang in Behandlungsphase."]], [["End: transition to the treatment phase."]])
* insert Branching(staging-examinations, all, [["Parallele Zweige"]], [["Parallel branches"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_0puftyj)
* insert Actor(practitioner, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])
* insert UnnamedBranch(staging-examinations-1)
* insert BranchBefore(outpatient-radiology-arranged)
* insert UnnamedBranch(staging-examinations-2)
* insert BranchBefore(nuclear-medicine-arranged)
* insert UnnamedBranch(staging-examinations-3)
* insert BranchBefore(invasive-staging-necessary)
* insert UnnamedBranch(staging-examinations-4)
* insert BranchBefore(invasive-radiology-arranged)
* insert Branching(outpatient-radiology-arranged, exactly-one, [["Ambulante radiologische Untersuchung vereinbart?"]], [["Outpatient radiological examination arranged?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_1qbd38r)
* insert Actor(practitioner, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])
* insert Branch(outpatient-radiology-arranged-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(imaging-radiology)
* insert Branch(outpatient-radiology-arranged-no, [["Nein"]], [["No"]])
* insert BranchBefore(tumour-board-staging)
* insert Branching(nuclear-medicine-arranged, exactly-one, [["Nuklearmedizinische Untersuchung vereinbart?"]], [["Examination in nuclear medicine arranged?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_187cesz)
* insert Actor(practitioner, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])
* insert Branch(nuclear-medicine-arranged-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(imaging-nuclear-medicine)
* insert Branch(nuclear-medicine-arranged-no, [["Nein"]], [["No"]])
* insert BranchBefore(tumour-board-staging)
* insert Branching(invasive-staging-necessary, exactly-one, [["Invasive Staging-Untersuchung notwendig?"]], [["Invasive examination for the staging necessary?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_1ki45k2)
* insert Actor(practitioner, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])
* insert Branch(invasive-staging-necessary-yes, [["Ja (im Modell ohne Beschriftung)"]], [["Yes (without a label in the model)"]])
* insert BranchBefore(inform-biopsy-pneumology)
* insert Branch(invasive-staging-necessary-no, [["Nein"]], [["No"]])
* insert BranchBefore(tumour-board-staging)
* insert Branching(invasive-radiology-arranged, exactly-one, [["Invasive / stationäre radiologische Untersuchung vereinbart?"]], [["Invasive or inpatient radiological examination arranged?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_1d4f72h)
* insert Actor(practitioner, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])
* insert Branch(invasive-radiology-arranged-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(inform-biopsy-radiology)
* insert Branch(invasive-radiology-arranged-no, [["Nein"]], [["No"]])
* insert BranchBefore(tumour-board-staging)
* insert Step(arrange-appointments, [["Termin(e) vereinbaren"]], [["Arrange the appointment(s)"]])
* insert Note([["Danach wird die hausärztliche Praxis informiert. Ist eine Lokaltherapie notwendig, geht der Ablauf in die Behandlung über. Rücksprung hierher: wenn weitere Diagnoseschritte notwendig sind."]], [["Then the general practice is informed. If a local therapy is necessary, the sequence passes to the treatment. Return to this step: if further diagnostic steps are necessary."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_000woq8)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(patient-next-phase)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-arrange-appointments"
* insert Branching(patient-next-phase, exactly-one, [["Lokaltherapie oder diagnostische Schritte notwendig?"]], [["Local therapy or diagnostic steps necessary?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_0z48rvx)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Branch(patient-next-phase-diagnostics, [["Diagnostische Schritte"]], [["Diagnostic steps"]])
* insert BranchBefore(patient-examinations)
* insert Branch(patient-next-phase-local-therapy, [["Lokaltherapie notwendig"]], [["Local therapy necessary"]])
* insert BranchNote([["Ende: Übergang in Behandlungsphase."]], [["End: transition to the treatment phase."]])
* insert Branching(patient-examinations, all, [["Parallele Zweige"]], [["Parallel branches"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_0d4g8xz)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert UnnamedBranch(patient-examinations-1)
* insert BranchBefore(outpatient-planned)
* insert UnnamedBranch(patient-examinations-2)
* insert BranchBefore(inpatient-planned)
* insert Branching(outpatient-planned, exactly-one, [["Ambulante Untersuchungen geplant?"]], [["Outpatient examinations planned?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_1rrvi2d)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Branch(outpatient-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(attend-outpatient-examination)
* insert Branch(outpatient-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(discuss-results)
* insert Branching(inpatient-planned, exactly-one, [["Stationäre / invasive Untersuchungen geplant?"]], [["Inpatient or invasive examinations planned?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_05bcxqp)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Branch(inpatient-planned-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(hospital-admission)
* insert Branch(inpatient-planned-no, [["Nein"]], [["No"]])
* insert BranchBefore(discuss-results)
* insert Step(attend-outpatient-examination, [["Zur ambulanten Untersuchung gehen"]], [["Attend the outpatient examination"]])
* insert Note([["Bedingung: Ambulante Untersuchungen sind geplant. Der Schritt kann sich laut Modell wiederholen."]], [["Condition: outpatient examinations are planned. According to the model the step can repeat."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1ejefv5)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(discuss-results)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-attend-outpatient-examination"
* insert Step(imaging-radiology, [["Bildgebende Staging-Untersuchungen, Radiologie"]], [["Imaging for the staging, radiology"]])
* insert Note([["Bedingung: Eine ambulante radiologische Untersuchung ist vereinbart. Das Modell nennt volldiagnostisches CT von Thorax und Abdomen, Sonografie des Abdomens und MRT oder CT des Hirnschädels."]], [["Condition: an outpatient radiological examination is arranged. The model names a full diagnostic CT of thorax and abdomen, ultrasound of the abdomen and MRI or CT of the skull."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_0nm0rm6)
* insert SourceS3Lung([[Empfehlungen 6.5, 6.10 und 6.12]])
* insert ProposedSource
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(tumour-board-staging)
* insert DataOutput(PrimaryCare, diagnosticReportDocument, DocumentReference, [["Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)"]])
* insert DataOutput(PrimaryCare, tnmStage, Observation, [["TNM-Stadium / UICC-Stadiengruppe"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-imaging-radiology"
* insert Step(imaging-nuclear-medicine, [["Bildgebende Staging-Untersuchungen, Nuklearmedizin"]], [["Imaging for the staging, nuclear medicine"]])
* insert Note([["Bedingung: Eine nuklearmedizinische Untersuchung ist vereinbart. Das Modell nennt Ganzkörper-FDG-PET/CT oder Ganzkörper-MRT und Knochenszintigrafie."]], [["Condition: an examination in nuclear medicine is arranged. The model names a whole-body FDG-PET/CT or whole-body MRI and bone scintigraphy."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_0d1rr00)
* insert SourceS3Lung([[Empfehlungen 6.6 bis 6.9, 6.11 und 8.154]])
* insert ProposedSource
* insert Actor(practitioner, [[Nuklearmedizin]], [[Nuclear medicine]])
* insert Before(tumour-board-staging)
* insert DataOutput(PrimaryCare, diagnosticReportDocument, DocumentReference, [["Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)"]])
* insert DataOutput(Aftercare, petCtFollowUp, ImagingStudy, [["PET-CT in der Nachsorge"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-imaging-nuclear-medicine"
* insert Step(inform-biopsy-pneumology, [["Patientenaufklärung (Gewebeentnahme), Pneumologie"]], [["Patient information (tissue sampling), pneumology"]])
* insert Note([["Bedingung: Eine invasive Staging-Untersuchung ist notwendig. Bis zur Einweisung liegen mindestens 24 Stunden Bedenkzeit."]], [["Condition: an invasive examination for the staging is necessary. At least 24 hours for reflection lie before the admission."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1gp7wx6)
* insert Actor(practitioner, [[Pneumologie]], [[Pneumology]])
* insert BeforeWithin(hospital-admission, >=, 24, Stunden, h)
* insert Before(biopsy-pneumology)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-inform-biopsy-pneumology"
* insert Step(inform-biopsy-radiology, [["Patientenaufklärung (Gewebeentnahme), Radiologie"]], [["Patient information (tissue sampling), radiology"]])
* insert Note([["Bedingung: Eine invasive oder stationäre radiologische Untersuchung ist vereinbart. Bis zur Einweisung liegen mindestens 24 Stunden Bedenkzeit."]], [["Condition: an invasive or inpatient radiological examination is arranged. At least 24 hours for reflection lie before the admission."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1x169eb)
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert BeforeWithin(hospital-admission, >=, 24, Stunden, h)
* insert Before(biopsy-radiology)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-inform-biopsy-radiology"
* insert Step(hospital-admission, [["Einweisung in Klinik"]], [["Admission to the hospital"]])
* insert Note([["Bedingung: Stationäre oder invasive Untersuchungen sind geplant."]], [["Condition: inpatient or invasive examinations are planned."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1e9m6xd)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(attend-invasive-examination)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-hospital-admission"
* insert Step(attend-invasive-examination, [["Zur invasiven Untersuchung gehen"]], [["Attend the invasive examination"]])
* insert Note([["Bedingung: Stationäre oder invasive Untersuchungen sind geplant. Der Schritt kann sich laut Modell wiederholen."]], [["Condition: inpatient or invasive examinations are planned. According to the model the step can repeat."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_063i32n)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(discuss-results)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-attend-invasive-examination"
* insert Step(biopsy-pneumology, [["Gewebeentnahme durchführen, Pneumologie"]], [["Take the tissue sample, pneumology"]])
* insert Note([["Das Modell nennt Bronchoskopie oder Lungenbiopsie, EBUS-TBNA und EUS-FNA und gegebenenfalls eine Pleurapunktion."]], [["The model names bronchoscopy or lung biopsy, EBUS-TBNA and EUS-FNA and, if necessary, a pleural puncture."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_091fe3d)
* insert SourceS3Lung([[Empfehlungen 6.13 bis 6.18, 6.22, 6.25 und 8.32]])
* insert ProposedSource
* insert Actor(practitioner, [[Pneumologie]], [[Pneumology]])
* insert Before(examine-material)
* insert DataOutput(Screening, invasiveWorkupProcedure, Procedure, [["Invasive Abklärungsmaßnahme"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-biopsy-pneumology"
* insert Step(biopsy-radiology, [["Gewebeentnahme durchführen, Radiologie"]], [["Take the tissue sample, radiology"]])
* insert Note([["Das Modell nennt eine CT-gestützte Punktion oder EBUS."]], [["The model names a CT-guided puncture or EBUS."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_11lo34m)
* insert SourceS3Lung([[Empfehlungen 6.13, 6.16 und 6.22 bis 6.24]])
* insert ProposedSource
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(examine-material)
* insert DataOutput(Screening, invasiveWorkupProcedure, Procedure, [["Invasive Abklärungsmaßnahme"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-biopsy-radiology"
* insert Step(examine-material, [["Material untersuchen"]], [["Examine the material"]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1sdfc6d)
* insert SourceS3Lung([[Empfehlungen 6.20, 6.21, 6.48 bis 6.51 und 6.58 bis 6.64]])
* insert ProposedSource
* insert Actor(practitioner, [[Pathologie]], [[Pathology]])
* insert Before(tumour-board-staging)
* insert DataOutput(PrimaryCare, tumorHistology, Observation, [["Histologie"]])
* insert DataOutput(PrimaryCare, diagnosticReportDocument, DocumentReference, [["Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)"]])
* insert DataOutput(PrimaryCare, cancerDiagnosis, Condition, [["Krebsdiagnose(n)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-examine-material"
* insert Step(tumour-board-staging, [["Patient:in im Lungentumorboard besprechen, nach dem Staging"]], [["Discuss the patient in the lung tumour board, after the staging"]])
* insert Note([["Sind weitere Untersuchungen notwendig, folgt ein Rücksprung zur Vereinbarung der nächsten Termine. Andernfalls endet die Staging-Diagnostik."]], [["If further examinations are necessary, the sequence returns to the arrangement of the next appointments. Otherwise the staging ends."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_1s3kk4u)
* insert SourceS3Lung([[Empfehlungen 6.45, 9.1, 17.1 und 17.2]])
* insert ProposedSource
* insert Actor(practitioner, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])
* insert Before(further-examinations)
* insert SendsTo(discuss-results)
* insert DataInput(PrimaryCare, tumorHistology, Observation, [["Histologie"]])
* insert DataInput(PrimaryCare, diagnosticReportDocument, DocumentReference, [["Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)"]])
* insert DataOutput(PrimaryCare, cancerDiagnosis, Condition, [["Krebsdiagnose(n)"]])
* insert DataOutput(PrimaryCare, comorbidity, Condition, [["Komorbiditäten / weitere Diagnosen"]])
* insert DataOutput(PrimaryCare, tnmStage, Observation, [["TNM-Stadium / UICC-Stadiengruppe"]])
* insert DataOutput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* insert DataOutput(Screening, workupOutcome, Condition, [["Ergebnis der Abklärung eines abklärungsbedürftigen Befunds"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-tumour-board-staging"
* insert Branching(further-examinations, exactly-one, [["Weitere diagnostische Untersuchungen notwendig?"]], [["Further diagnostic examinations necessary?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_0fq75gu)
* insert Actor(practitioner, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])
* insert Branch(further-examinations-yes, [["Ja"]], [["Yes"]])
* insert BranchNote([["Rücksprung: zur Vereinbarung der nächsten Termine."]], [["Return: to the arrangement of the next appointments."]])
* insert Branch(further-examinations-no, [["Nein (im Modell ohne Beschriftung)"]], [["No (without a label in the model)"]])
* insert BranchNote([["Ende: Staging-Diagnostik beendet."]], [["End: diagnostics for the staging completed."]])
* insert Step(discuss-results, [["Befundergebnisse besprechen"]], [["Discuss the results"]])
* insert Note([["Sind weitere Diagnoseschritte notwendig, folgt ein Rücksprung zur Terminvereinbarung. Andernfalls geht der Ablauf in die Behandlungsplanung über."]], [["If further diagnostic steps are necessary, the sequence returns to the arrangement of the appointments. Otherwise it passes to the treatment planning."]])
* insert BpmnTask(lung-cancer-diagnostic-pathway, Activity_0prym4y)
* insert SourceS3Lung([[Empfehlungen 7.1 und 7.3 bis 7.6]])
* insert ProposedSource
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(patient-further-steps)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-diagnostic-discuss-results"
* insert Branching(patient-further-steps, exactly-one, [["Weitere Diagnoseschritte notwendig?"]], [["Further diagnostic steps necessary?"]])
* insert BpmnGateway(lung-cancer-diagnostic-pathway, Gateway_1kkb3ic)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Branch(patient-further-steps-yes, [["Ja"]], [["Yes"]])
* insert BranchNote([["Rücksprung: zur Terminvereinbarung."]], [["Return: to the arrangement of the appointments."]])
* insert Branch(patient-further-steps-no, [["Nein"]], [["No"]])
* insert BranchNote([["Ende: Übergang in Behandlungsplanungsphase."]], [["End: transition to the treatment planning phase."]])

Instance: mihub-ad-diagnostic-present-emergency
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "In Notaufnahme vorstellen"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(diagnostic, Diagnostic, present-emergency, PresentEmergency, [["In Notaufnahme vorstellen"]], [["Present to the emergency department"]], Diagnostik, diagnostic work-up, [[Patient:in]], [[Patient]])

Instance: mihub-ad-diagnostic-history-examination
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Anamnese & körperl. Untersuchung durchführen (Diagnostik)"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Notaufnahme."
* insert StepActivity(diagnostic, Diagnostic, history-examination, HistoryExamination, [["Anamnese & körperl. Untersuchung durchführen (Diagnostik)"]], [["Take the history and perform the physical examination (diagnostic work-up)"]], Diagnostik, diagnostic work-up, [[Notaufnahme]], [[Emergency department]])

Instance: mihub-ad-diagnostic-basic-laboratory
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Basislabor veranlassen (Diagnostik)"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Notaufnahme."
* insert StepActivity(diagnostic, Diagnostic, basic-laboratory, BasicLaboratory, [["Basislabor veranlassen (Diagnostik)"]], [["Order the basic laboratory tests (diagnostic work-up)"]], Diagnostik, diagnostic work-up, [[Notaufnahme]], [[Emergency department]])

Instance: mihub-ad-diagnostic-inform-ct-emergency
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Patient:in aufklären (CT)"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(diagnostic, Diagnostic, inform-ct-emergency, InformCtEmergency, [["Patient:in aufklären (CT)"]], [["Inform the patient (CT)"]], Diagnostik, diagnostic work-up, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-diagnostic-ct-emergency
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "CT durchführen Thorax + Oberbauch (EK 6.4), Notaufnahme"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(diagnostic, Diagnostic, ct-emergency, CtEmergency, [["CT durchführen Thorax + Oberbauch (EK 6.4), Notaufnahme"]], [["Perform the CT of thorax and upper abdomen (EK 6.4), emergency department"]], Diagnostik, diagnostic work-up, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-diagnostic-assess-nodule
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Rundherdabklärung durchführen"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Notaufnahme."
* insert StepActivity(diagnostic, Diagnostic, assess-nodule, AssessNodule, [["Rundherdabklärung durchführen"]], [["Work up the pulmonary nodule"]], Diagnostik, diagnostic work-up, [[Notaufnahme]], [[Emergency department]])

Instance: mihub-ad-diagnostic-discuss-findings-emergency
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Befundbesprechung mit Patient:in durchführen"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Notaufnahme."
* insert StepActivity(diagnostic, Diagnostic, discuss-findings-emergency, DiscussFindingsEmergency, [["Befundbesprechung mit Patient:in durchführen"]], [["Discuss the findings with the patient"]], Diagnostik, diagnostic work-up, [[Notaufnahme]], [[Emergency department]])

Instance: mihub-ad-diagnostic-open-suspected
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Offene Aufgabe der Notaufnahme bei Verdacht"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Notaufnahme."
* insert StepActivity(diagnostic, Diagnostic, open-suspected, OpenSuspected, [["Offene Aufgabe der Notaufnahme bei Verdacht"]], [["Open task of the emergency department with a suspicion"]], Diagnostik, diagnostic work-up, [[Notaufnahme]], [[Emergency department]])

Instance: mihub-ad-diagnostic-open-possible
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Offene Aufgabe der Notaufnahme bei möglichem Verdacht"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Notaufnahme."
* insert StepActivity(diagnostic, Diagnostic, open-possible, OpenPossible, [["Offene Aufgabe der Notaufnahme bei möglichem Verdacht"]], [["Open task of the emergency department with a possible suspicion"]], Diagnostik, diagnostic work-up, [[Notaufnahme]], [[Emergency department]])

Instance: mihub-ad-diagnostic-open-possible-patient
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Offene Aufgabe der Person bei möglichem Verdacht"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(diagnostic, Diagnostic, open-possible-patient, OpenPossiblePatient, [["Offene Aufgabe der Person bei möglichem Verdacht"]], [["Open task of the person with a possible suspicion"]], Diagnostik, diagnostic work-up, [[Patient:in]], [[Patient]])

Instance: mihub-ad-diagnostic-present-outpatient
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "In Ambulanz vorstellen"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(diagnostic, Diagnostic, present-outpatient, PresentOutpatient, [["In Ambulanz vorstellen"]], [["Present to the outpatient clinic"]], Diagnostik, diagnostic work-up, [[Patient:in]], [[Patient]])

Instance: mihub-ad-diagnostic-inform-ct-outpatient
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Patientenaufklärung (CT)"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(diagnostic, Diagnostic, inform-ct-outpatient, InformCtOutpatient, [["Patientenaufklärung (CT)"]], [["Patient information (CT)"]], Diagnostik, diagnostic work-up, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-diagnostic-ct-outpatient
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "CT durchführen Thorax + Oberbauch (EK 6.4), Ambulanz"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(diagnostic, Diagnostic, ct-outpatient, CtOutpatient, [["CT durchführen Thorax + Oberbauch (EK 6.4), Ambulanz"]], [["Perform the CT of thorax and upper abdomen (EK 6.4), outpatient clinic"]], Diagnostik, diagnostic work-up, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-diagnostic-tumour-board-first
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Patient:in im Lungentumorboard besprechen, vor dem Staging"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)."
* insert StepActivity(diagnostic, Diagnostic, tumour-board-first, TumourBoardFirst, [["Patient:in im Lungentumorboard besprechen, vor dem Staging"]], [["Discuss the patient in the lung tumour board, before the staging"]], Diagnostik, diagnostic work-up, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])

Instance: mihub-ad-diagnostic-plan-next-appointments
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Mit Patient:in die nächsten Termine vereinbaren und Befunde besprechen"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)."
* insert StepActivity(diagnostic, Diagnostic, plan-next-appointments, PlanNextAppointments, [["Mit Patient:in die nächsten Termine vereinbaren und Befunde besprechen"]], [["Arrange the next appointments with the patient and discuss the findings"]], Diagnostik, diagnostic work-up, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])

Instance: mihub-ad-diagnostic-arrange-appointments
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Termin(e) vereinbaren"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(diagnostic, Diagnostic, arrange-appointments, ArrangeAppointments, [["Termin(e) vereinbaren"]], [["Arrange the appointment(s)"]], Diagnostik, diagnostic work-up, [[Patient:in]], [[Patient]])

Instance: mihub-ad-diagnostic-attend-outpatient-examination
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zur ambulanten Untersuchung gehen"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(diagnostic, Diagnostic, attend-outpatient-examination, AttendOutpatientExamination, [["Zur ambulanten Untersuchung gehen"]], [["Attend the outpatient examination"]], Diagnostik, diagnostic work-up, [[Patient:in]], [[Patient]])

Instance: mihub-ad-diagnostic-imaging-radiology
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Bildgebende Staging-Untersuchungen, Radiologie"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(diagnostic, Diagnostic, imaging-radiology, ImagingRadiology, [["Bildgebende Staging-Untersuchungen, Radiologie"]], [["Imaging for the staging, radiology"]], Diagnostik, diagnostic work-up, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-diagnostic-imaging-nuclear-medicine
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Bildgebende Staging-Untersuchungen, Nuklearmedizin"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Nuklearmedizin."
* insert StepActivity(diagnostic, Diagnostic, imaging-nuclear-medicine, ImagingNuclearMedicine, [["Bildgebende Staging-Untersuchungen, Nuklearmedizin"]], [["Imaging for the staging, nuclear medicine"]], Diagnostik, diagnostic work-up, [[Nuklearmedizin]], [[Nuclear medicine]])

Instance: mihub-ad-diagnostic-inform-biopsy-pneumology
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Patientenaufklärung (Gewebeentnahme), Pneumologie"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Pneumologie."
* insert StepActivity(diagnostic, Diagnostic, inform-biopsy-pneumology, InformBiopsyPneumology, [["Patientenaufklärung (Gewebeentnahme), Pneumologie"]], [["Patient information (tissue sampling), pneumology"]], Diagnostik, diagnostic work-up, [[Pneumologie]], [[Pneumology]])

Instance: mihub-ad-diagnostic-inform-biopsy-radiology
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Patientenaufklärung (Gewebeentnahme), Radiologie"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(diagnostic, Diagnostic, inform-biopsy-radiology, InformBiopsyRadiology, [["Patientenaufklärung (Gewebeentnahme), Radiologie"]], [["Patient information (tissue sampling), radiology"]], Diagnostik, diagnostic work-up, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-diagnostic-hospital-admission
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Einweisung in Klinik"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(diagnostic, Diagnostic, hospital-admission, HospitalAdmission, [["Einweisung in Klinik"]], [["Admission to the hospital"]], Diagnostik, diagnostic work-up, [[Patient:in]], [[Patient]])

Instance: mihub-ad-diagnostic-attend-invasive-examination
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zur invasiven Untersuchung gehen"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(diagnostic, Diagnostic, attend-invasive-examination, AttendInvasiveExamination, [["Zur invasiven Untersuchung gehen"]], [["Attend the invasive examination"]], Diagnostik, diagnostic work-up, [[Patient:in]], [[Patient]])

Instance: mihub-ad-diagnostic-biopsy-pneumology
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Gewebeentnahme durchführen, Pneumologie"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Pneumologie."
* insert StepActivity(diagnostic, Diagnostic, biopsy-pneumology, BiopsyPneumology, [["Gewebeentnahme durchführen, Pneumologie"]], [["Take the tissue sample, pneumology"]], Diagnostik, diagnostic work-up, [[Pneumologie]], [[Pneumology]])

Instance: mihub-ad-diagnostic-biopsy-radiology
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Gewebeentnahme durchführen, Radiologie"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(diagnostic, Diagnostic, biopsy-radiology, BiopsyRadiology, [["Gewebeentnahme durchführen, Radiologie"]], [["Take the tissue sample, radiology"]], Diagnostik, diagnostic work-up, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-diagnostic-examine-material
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Material untersuchen"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Pathologie."
* insert StepActivity(diagnostic, Diagnostic, examine-material, ExamineMaterial, [["Material untersuchen"]], [["Examine the material"]], Diagnostik, diagnostic work-up, [[Pathologie]], [[Pathology]])

Instance: mihub-ad-diagnostic-tumour-board-staging
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Patient:in im Lungentumorboard besprechen, nach dem Staging"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)."
* insert StepActivity(diagnostic, Diagnostic, tumour-board-staging, TumourBoardStaging, [["Patient:in im Lungentumorboard besprechen, nach dem Staging"]], [["Discuss the patient in the lung tumour board, after the staging"]], Diagnostik, diagnostic work-up, [[zuständige Abteilung (Pneumologie, Rundherdambulanz usw.)]], [[Responsible department (pneumology, pulmonary nodule clinic, etc.)]])

Instance: mihub-ad-diagnostic-discuss-results
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Befundergebnisse besprechen"
Description: "Aktivität im Teilpfad Diagnostik. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(diagnostic, Diagnostic, discuss-results, DiscussResults, [["Befundergebnisse besprechen"]], [["Discuss the results"]], Diagnostik, diagnostic work-up, [[Patient:in]], [[Patient]])
