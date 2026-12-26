// Module aftercare: workflow of the sub-pathway and one activity per step.
// Steps, branchings, participants and order come from the BPMN model
// lung-cancer-aftercare-pathway, v0.7.0-rc.3 (CC BY-SA 4.0). Message flows
// between the participants count as order. Inputs and outputs are data
// elements of the catalogue. mappings/catalogue-steps.csv holds its references
// to the model, mappings/step-data-elements.csv the basis of all other entries.
// The direction is a proposal of the AI, see docs/analysis/A4-inputs-and-outputs.md.
// scripts/step-sources.mjs writes the lines with the guidelines and regulations.
// The model has no acceptance yet (version of 2026-12-15). No clinical review yet.

Instance: mihub-pd-aftercare-workflow
InstanceOf: MiHUB_PR_Pathway_WorkflowDefinition
Usage: #definition
Title: "Ablauf der Nachsorge"
Description: "Ablauf des Teilpfads Nachsorge vom Ende der kurativen Therapie bis zum Abschluss der Nachsorge oder zur Vorstellung in der Tumorkonferenz. Entwurf aus einem BPMN-Modell ohne Abnahme."
* insert PlanMetadata(mihub-pd-aftercare-workflow, MiHUB_PD_Aftercare_Workflow, [["Ablauf der Nachsorge"]], [["Sequence of the aftercare"]], [["Ablauf des Teilpfads Nachsorge vom Ende der kurativen Therapie bis zum Abschluss der Nachsorge oder zur Vorstellung in der Tumorkonferenz. Entwurf aus einem BPMN-Modell ohne Abnahme."]], [["Sequence of the sub-pathway aftercare from the end of the curative therapy to the end of the aftercare or the presentation in the tumour conference. Draft from a BPMN model without acceptance."]])
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* insert BpmnModel(lung-cancer-aftercare-pathway)
* insert Step(first-appointment, [["Ersten Nachsorgetermin vereinbaren"]], [["Arrange the first aftercare appointment"]])
* insert Note([["Beginn: Die kurative Therapie ist beendet, und das behandelnde Krankenhaus hat den Arztbrief mit Nachsorgeplan übergeben. Der erste Termin liegt innerhalb von 8 Wochen nach Therapieende."]], [["Start: the curative therapy has ended and the treating hospital has handed over the letter with the aftercare plan. The first appointment is within 8 weeks after the end of the therapy."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_1n9pq6v)
* insert SourceS3Lung([[Empfehlungen 16.4 und 16.5]])
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert StartEvent(Event_0tfriws)
* insert Before(arrange-appointment)
* insert DataInput(PrimaryCare, dischargeOrVisitReport, DocumentReference, [["Entlassbrief / Arztbrief"]])
* insert DataInput(Aftercare, structuredFollowUpPlan, CarePlan, [["Strukturierter Nachsorgeplan vorhanden"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-first-appointment"
* insert Step(arrange-appointment, [["Nachsorgetermin vereinbaren"]], [["Arrange the aftercare appointment"]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_1cqoaw6)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(wait-for-appointment)
* insert DataOutput(PrimaryCare, plannedFollowUpAppointment, Appointment, [["Geplante Wiedervorstellung / Verlaufskontrolle"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-arrange-appointment"
* insert Branching(wait-for-appointment, exactly-one, [["Warten auf eines von mehreren Ereignissen"]], [["Wait for one of several events"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_vs_ebg)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(wait-for-appointment-interval, [["Intervallbasiert"]], [["At the interval"]])
* insert BranchEvent(Event_1lwreze)
* insert BranchBefore(first-visit)
* insert Branch(wait-for-appointment-symptom, [["Symptomorientiert"]], [["Symptom-oriented"]])
* insert BranchEvent(Event_vs_sym)
* insert BranchBefore(early-appointment)
* insert Branching(first-visit, exactly-one, [["Erster Nachsorgetermin?"]], [["First aftercare appointment?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_1wtdudc)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(first-visit-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(take-over)
* insert Branch(first-visit-no, [["Nein"]], [["No"]])
* insert BranchBefore(history)
* insert Step(take-over, [["Patient:in in Nachsorge übernehmen"]], [["Take the patient into the aftercare"]])
* insert Note([["Bedingung: Es ist der erste Nachsorgetermin."]], [["Condition: it is the first aftercare appointment."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_10xvgu6)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(history)
* insert DataInput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* insert DataInput(PrimaryCare, dischargeOrVisitReport, DocumentReference, [["Entlassbrief / Arztbrief"]])
* insert DataInput(Aftercare, structuredFollowUpPlan, CarePlan, [["Strukturierter Nachsorgeplan vorhanden"]])
* insert DataInput(PrimaryCare, currentMedicationPlan, MedicationRequest, [["Aktuelle Medikation / Medikationsplan (BMP/eMP)"]])
* insert DataInput(Aftercare, curativeTreatmentModality, Procedure, [["Kurative Therapiemodalität (Eingangsgröße des Nachsorgeplans)"]])
* insert DataOutput(Aftercare, firstFollowUpVisitDate, Encounter, [["Datum Erstvorstellung in der Nachsorge"]])
* insert DataOutput(Aftercare, rehabilitationAndSocialCounselling, Procedure, [["Information/Beratung zu Rehabilitation und sozialrechtlichen Ansprüchen"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-take-over"
* insert Step(history, [["Anamnese durchführen"]], [["Take the history"]])
* insert Note([["Zum vereinbarten Termin."]], [["At the arranged appointment."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_0nwl5wt)
* insert SourceS3Lung([[Empfehlung 16.7]])
* insert SourceS3Lung([[Empfehlung 4.2]])
* insert ProposedSource
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(physical-examination-necessary)
* insert DataInput(PrimaryCare, currentMedicationPlan, MedicationRequest, [["Aktuelle Medikation / Medikationsplan (BMP/eMP)"]])
* insert DataInput(PrimaryCare, dischargeOrVisitReport, DocumentReference, [["Entlassbrief / Arztbrief"]])
* insert DataInput(Aftercare, structuredFollowUpPlan, CarePlan, [["Strukturierter Nachsorgeplan vorhanden"]])
* insert DataOutput(Aftercare, followUpVisitDate, Encounter, [["Nachsorgetermin — Datum (Anamnese und körperliche Untersuchung)"]])
* insert DataOutput(Aftercare, followUpHistoryFinding, Observation, [["Nachsorge-Anamnese — Befund"]])
* insert DataOutput(Aftercare, smokingStatus, Observation, [["Rauchstatus"]])
* insert DataOutput(Aftercare, postTherapyComplication, Procedure, [["Posttherapeutische Komplikation"]])
* insert DataOutput(PrimaryCare, reasonForEncounter, Encounter, [["Beratungsanlass / Symptome"]])
* insert DataOutput(PrimaryCare, historyTakingPrimaryCare, Observation, [["Hausärztliche Anamnese"]])
* insert DataOutput(PrimaryCare, treatmentSideEffectOrComplication, Condition, [["Nebenwirkung / Komplikation der Tumortherapie (als Diagnose)"]])
* insert DataOutput(Aftercare, ecogPerformanceStatus, Observation, [["ECOG Performance Status"]])
* insert DataOutput(Aftercare, distressThermometerScore, Observation, [["Distress-Thermometer Gesamtscore"]])
* insert DataOutput(PrimaryCare, mentalHealthStatus, Observation, [["Mentale und psychische Situation"]])
* insert DataOutput(PrimaryCare, comorbidity, Condition, [["Komorbiditäten / weitere Diagnosen"]])
* insert DataOutput(PrimaryCare, riskFactorAndAlert, AllergyIntolerance, [["Risikofaktoren / Warnhinweise"]])
* insert DataOutput(PrimaryCare, immunizationStatus, Immunization, [["Impfstatus"]])
* insert DataOutput(PrimaryCare, socialSituation, Observation, [["Soziale Situation"]])
* insert DataOutput(PrimaryCare, ongoingSupportiveServices, ServiceRequest, [["Laufende Therapien und Anbindungen (Physio, Ergo, Pflegedienst, SAPV …)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-history"
* insert Branching(physical-examination-necessary, exactly-one, [["Körperliche Untersuchung erforderlich?"]], [["Physical examination necessary?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_0jb99j6)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(physical-examination-necessary-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(physical-examination)
* insert Branch(physical-examination-necessary-no, [["Nein"]], [["No"]])
* insert BranchBefore(high-risk)
* insert Step(physical-examination, [["Körperliche Untersuchung durchführen"]], [["Perform the physical examination"]])
* insert Note([["Bedingung: Eine körperliche Untersuchung ist erforderlich. Laut Modell ist das eine individuelle Entscheidung, die Leitlinie sieht sie bei jedem Termin vor."]], [["Condition: a physical examination is necessary. According to the model this is an individual decision, the guideline provides for it at every appointment."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_0m3qr65)
* insert SourceS3Lung([[Empfehlung 16.7]])
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(high-risk)
* insert DataOutput(Aftercare, physicalExaminationFinding, Observation, [["Körperliche Untersuchung — Befund"]])
* insert DataOutput(Aftercare, followUpVisitDate, Encounter, [["Nachsorgetermin — Datum (Anamnese und körperliche Untersuchung)"]])
* insert DataOutput(PrimaryCare, bodyMassIndex, Observation, [["Body-Mass-Index (BMI)"]])
* insert DataOutput(Aftercare, postTherapyComplication, Procedure, [["Posttherapeutische Komplikation"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-physical-examination"
* insert Branching(high-risk, exactly-one, [["Hohes Risiko vorhanden (z. B. aktiver Raucher)?"]], [["High risk (for example active smoker)?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_15vcx2u)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(high-risk-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(lifestyle-counselling)
* insert Branch(high-risk-no, [["Nein"]], [["No"]])
* insert BranchBefore(scope-of-examination)
* insert Step(lifestyle-counselling, [["Lebensstilberatung durchführen"]], [["Provide the lifestyle counselling"]])
* insert Note([["Bedingung: Es besteht ein hohes Risiko, zum Beispiel aktives Rauchen."]], [["Condition: there is a high risk, for example active smoking."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_1u0e88d)
* insert SourceS3Lung([[Empfehlung 16.3]])
* insert SourceS3Lung([[Empfehlungen 4.3 und 4.4]])
* insert ProposedSource
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(scope-of-examination)
* insert DataInput(Aftercare, smokingStatus, Observation, [["Rauchstatus"]])
* insert DataOutput(Aftercare, tobaccoCessationCounselling, Procedure, [["Raucherentwöhnungsangebot"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-lifestyle-counselling"
* insert Step(scope-of-examination, [["Untersuchungsumfang bestimmen"]], [["Determine the scope of the examination"]])
* insert Note([["Das Schema steht im Nachsorgeplan."]], [["The schedule is in the aftercare plan."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_umf)
* insert SourceS3Lung([[Kapitel 16.3.4, Empfehlungen 16.6 bis 16.8, Tabelle 44]])
* insert SourceOnkopediaNsclc([[Tabelle 12]])
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(requests)
* insert DataInput(Aftercare, structuredFollowUpPlan, CarePlan, [["Strukturierter Nachsorgeplan vorhanden"]])
* insert DataInput(PrimaryCare, tumorHistology, Observation, [["Histologie"]])
* insert DataInput(PrimaryCare, tnmStage, Observation, [["TNM-Stadium / UICC-Stadiengruppe"]])
* insert DataInput(Aftercare, brainMetastasisRiskProfile, RiskAssessment, [["Individuelles Risiko für zerebrale Metastasierung"]])
* insert DataRequest(output, Aftercare, bronchoscopyFollowUp, [["Bronchoskopie in der Nachsorge"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-scope-of-examination"
* insert Branching(requests, all, [["Parallele Zweige"]], [["Parallel branches"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_0fz5j0x)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert UnnamedBranch(requests-1)
* insert BranchBefore(laboratory-necessary)
* insert UnnamedBranch(requests-2)
* insert BranchBefore(imaging-necessary)
* insert UnnamedBranch(requests-3)
* insert BranchBefore(lung-function-necessary)
* insert UnnamedBranch(requests-4)
* insert BranchBefore(prescription-necessary)
* insert Branching(laboratory-necessary, exactly-one, [["Labordiagnostik erforderlich?"]], [["Laboratory diagnostics necessary?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_vs_lab1)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(laboratory-necessary-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(request-laboratory)
* insert Branch(laboratory-necessary-no, [["Nein"]], [["No"]])
* insert BranchBefore(diagnostics-requested)
* insert Branching(imaging-necessary, exactly-one, [["Bildgebung erforderlich?"]], [["Imaging necessary?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_vs_bild1)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(imaging-necessary-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(request-imaging)
* insert Branch(imaging-necessary-no, [["Nein"]], [["No"]])
* insert BranchBefore(diagnostics-requested)
* insert Branching(lung-function-necessary, exactly-one, [["Lungenfunktionsprüfung erforderlich?"]], [["Lung function test necessary?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_vs_lufu1)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(lung-function-necessary-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(request-lung-function)
* insert Branch(lung-function-necessary-no, [["Nein"]], [["No"]])
* insert BranchBefore(diagnostics-requested)
* insert Branching(prescription-necessary, exactly-one, [["Therapieverordnung erforderlich?"]], [["Prescription of a therapy necessary?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_vs_tvo1)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(prescription-necessary-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(prescribe-therapy)
* insert Branch(prescription-necessary-no, [["Nein"]], [["No"]])
* insert BranchBefore(diagnostics-requested)
* insert Step(request-laboratory, [["Labordiagnostik anfordern"]], [["Request the laboratory diagnostics"]])
* insert Note([["Bedingung: Labordiagnostik ist erforderlich. Teil von „Anforderungen und Verordnungen“, parallel zu den anderen Anforderungen."]], [["Condition: laboratory diagnostics are necessary. Part of “requests and prescriptions”, in parallel with the other requests."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_12dmwaz)
* insert SourceS3Lung([[Kapitel 16.3.4, Tabelle 44]])
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(diagnostics-requested)
* insert DataRequest(output, Aftercare, laboratoryTestFollowUp, [["Laborparameter in der Nachsorge"]])
* insert DataRequest(output, PrimaryCare, laboratoryResultsReport, [["Laborbefund (inkl. Auffälligkeiten)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-request-laboratory"
* insert Step(request-imaging, [["Bildgebung anfordern"]], [["Request the imaging"]])
* insert Note([["Bedingung: Bildgebung ist erforderlich. Teil von „Anforderungen und Verordnungen“, parallel zu den anderen Anforderungen."]], [["Condition: imaging is necessary. Part of “requests and prescriptions”, in parallel with the other requests."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_07zq8po)
* insert SourceS3Lung([[Empfehlung 16.7, Tabelle 44]])
* insert SourceOnkopediaNsclc([[Tabelle 12]])
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(diagnostics-requested)
* insert DataOutput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* insert DataRequest(output, Aftercare, chestXRayFollowUp, [["Röntgen Thorax in der Nachsorge"]])
* insert DataRequest(output, Aftercare, ctThoraxScan, [["CT Thorax in der Nachsorge"]])
* insert DataRequest(output, Aftercare, ctAbdomenFollowUp, [["CT Abdomen in der Nachsorge"]])
* insert DataRequest(output, Aftercare, abdominalUltrasoundFollowUp, [["Sonografie Abdomen in der Nachsorge"]])
* insert DataRequest(output, Aftercare, brainMriHighRisk, [["Schädel-MRT in der Nachsorge"]])
* insert DataRequest(output, Aftercare, petCtFollowUp, [["PET-CT in der Nachsorge"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-request-imaging"
* insert Step(request-lung-function, [["Lungenfunktionsprüfung anfordern"]], [["Request the lung function test"]])
* insert Note([["Bedingung: Eine Lungenfunktionsprüfung ist erforderlich. Teil von „Anforderungen und Verordnungen“, parallel zu den anderen Anforderungen."]], [["Condition: a lung function test is necessary. Part of “requests and prescriptions”, in parallel with the other requests."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_lufu)
* insert SourceS3Lung([[Tabelle 44]])
* insert SourceOnkopediaNsclc([[Tabelle 12]])
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(diagnostics-requested)
* insert DataOutput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* insert DataRequest(output, Aftercare, pulmonaryFunctionTest, [["Lungenfunktionsprüfung in der Nachsorge"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-request-lung-function"
* insert Step(prescribe-therapy, [["Therapie verordnen"]], [["Prescribe a therapy"]])
* insert Note([["Bedingung: Eine Therapieverordnung ist erforderlich, zum Beispiel Atemtherapie, psychoonkologische Therapie oder häusliche Krankenpflege. Teil von „Anforderungen und Verordnungen“, parallel zu den anderen Anforderungen."]], [["Condition: the prescription of a therapy is necessary, for example respiratory therapy, psycho-oncological therapy or home nursing. Part of “requests and prescriptions”, in parallel with the other requests."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_tvo)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(diagnostics-requested)
* insert DataOutput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* insert DataOutput(PrimaryCare, ongoingSupportiveServices, ServiceRequest, [["Laufende Therapien und Anbindungen (Physio, Ergo, Pflegedienst, SAPV …)"]])
* insert DataOutput(Aftercare, psychoOncologyReferral, ServiceRequest, [["Psychoonkologische Anbindung"]])
* insert DataRequest(output, PrimaryCare, psychoOncologyContact, [["Psychoonkologische Gespräche / Unterstützung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-prescribe-therapy"
* insert Step(early-appointment, [["Vorgezogenen Termin vereinbaren"]], [["Arrange an earlier appointment"]])
* insert Note([["Bedingung: Ein neues oder verändertes Symptom tritt vor dem Nachsorgetermin auf."]], [["Condition: a new or changed symptom occurs before the aftercare appointment."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_vt)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(symptom-workup)
* insert DataOutput(PrimaryCare, plannedFollowUpAppointment, Appointment, [["Geplante Wiedervorstellung / Verlaufskontrolle"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-early-appointment"
* insert Branching(symptom-workup, all, [["Parallele Zweige"]], [["Parallel branches"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_vs_ps)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert UnnamedBranch(symptom-workup-1)
* insert BranchBefore(symptom-history)
* insert UnnamedBranch(symptom-workup-2)
* insert BranchBefore(symptom-examination)
* insert Step(symptom-history, [["Symptomanamnese durchführen"]], [["Take the history of the symptoms"]])
* insert Note([["Teil der Symptomabklärung. Parallel zur symptombezogenen Untersuchung."]], [["Part of the symptom work-up. In parallel with the examination of the symptoms."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_san)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(compatible-with-recurrence)
* insert DataOutput(Aftercare, followUpHistoryFinding, Observation, [["Nachsorge-Anamnese — Befund"]])
* insert DataOutput(PrimaryCare, reasonForEncounter, Encounter, [["Beratungsanlass / Symptome"]])
* insert DataOutput(PrimaryCare, historyTakingPrimaryCare, Observation, [["Hausärztliche Anamnese"]])
* insert DataOutput(Aftercare, postTherapyComplication, Procedure, [["Posttherapeutische Komplikation"]])
* insert DataOutput(Aftercare, ecogPerformanceStatus, Observation, [["ECOG Performance Status"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-symptom-history"
* insert Step(symptom-examination, [["Symptombezogene Untersuchung durchführen"]], [["Perform the examination of the symptoms"]])
* insert Note([["Teil der Symptomabklärung. Parallel zur Symptomanamnese."]], [["Part of the symptom work-up. In parallel with the history of the symptoms."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_sun)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(compatible-with-recurrence)
* insert DataOutput(Aftercare, physicalExaminationFinding, Observation, [["Körperliche Untersuchung — Befund"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-symptom-examination"
* insert Branching(compatible-with-recurrence, exactly-one, [["Mit Rezidiv oder Neubildung vereinbar?"]], [["Compatible with a recurrence or a new tumour?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_vs_g1)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(compatible-with-recurrence-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(request-symptom-diagnostics)
* insert Branch(compatible-with-recurrence-no, [["Nein"]], [["No"]])
* insert BranchBefore(treat-symptoms)
* insert Step(request-symptom-diagnostics, [["Symptombezogene Diagnostik anfordern"]], [["Request the diagnostics for the symptoms"]])
* insert Note([["Teil der Symptomabklärung. Bedingung: Die Symptome sind mit einem Rezidiv oder einer Neubildung vereinbar."]], [["Part of the symptom work-up. Condition: the symptoms are compatible with a recurrence or a new tumour."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_sda)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(diagnostics-requested)
* insert DataInput(Aftercare, followUpHistoryFinding, Observation, [["Nachsorge-Anamnese — Befund"]])
* insert DataInput(Aftercare, physicalExaminationFinding, Observation, [["Körperliche Untersuchung — Befund"]])
* insert DataInput(PrimaryCare, reasonForEncounter, Encounter, [["Beratungsanlass / Symptome"]])
* insert DataOutput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* insert DataRequest(output, Aftercare, ctAbdomenFollowUp, [["CT Abdomen in der Nachsorge"]])
* insert DataRequest(output, Aftercare, brainMriHighRisk, [["Schädel-MRT in der Nachsorge"]])
* insert DataRequest(output, Aftercare, bronchoscopyFollowUp, [["Bronchoskopie in der Nachsorge"]])
* insert DataRequest(output, Aftercare, laboratoryTestFollowUp, [["Laborparameter in der Nachsorge"]])
* insert DataRequest(output, PrimaryCare, laboratoryResultsReport, [["Laborbefund (inkl. Auffälligkeiten)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-request-symptom-diagnostics"
* insert Step(treat-symptoms, [["Symptome behandeln"]], [["Treat the symptoms"]])
* insert Note([["Teil der Symptomabklärung. Bedingung: Die Symptome sind nicht mit einem Rezidiv oder einer Neubildung vereinbar."]], [["Part of the symptom work-up. Condition: the symptoms are not compatible with a recurrence or a new tumour."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_sbh)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(diagnostics-requested)
* insert DataInput(Aftercare, followUpHistoryFinding, Observation, [["Nachsorge-Anamnese — Befund"]])
* insert DataInput(Aftercare, physicalExaminationFinding, Observation, [["Körperliche Untersuchung — Befund"]])
* insert DataInput(PrimaryCare, reasonForEncounter, Encounter, [["Beratungsanlass / Symptome"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-treat-symptoms"
* insert Branching(diagnostics-requested, exactly-one, [["Diagnostik angefordert?"]], [["Diagnostics requested?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_vs_dia)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(diagnostics-requested-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(diagnostics)
* insert Branch(diagnostics-requested-no, [["Nein"]], [["No"]])
* insert BranchBefore(document-aftercare)
* insert Step(diagnostics, [["Diagnostik durchführen und befunden"]], [["Perform the diagnostics and report the findings"]])
* insert Note([["Bedingung: Diagnostik ist angefordert. Rücksprung hierher: wenn die Praxis Bestätigungsdiagnostik anfordert."]], [["Condition: diagnostics are requested. Return to this step: if the practice requests confirmatory diagnostics."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_diag)
* insert Actor(practitioner, [[Mitbehandelnde Einrichtungen (Radiologie, Pneumologie, Nuklearmedizin, Labor)]], [[Co-treating facilities (radiology, pneumology, nuclear medicine, laboratory)]])
* insert Before(discuss-findings)
* insert DataInput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* insert DataRequest(input, Aftercare, laboratoryTestFollowUp, [["Laborparameter in der Nachsorge"]])
* insert DataOutput(Aftercare, chestXRayFollowUp, ImagingStudy, [["Röntgen Thorax in der Nachsorge"]])
* insert DataOutput(Aftercare, ctThoraxScan, ImagingStudy, [["CT Thorax in der Nachsorge"]])
* insert DataOutput(Aftercare, ctThoraxFinding, DiagnosticReport, [["CT Thorax — radiologischer Befund"]])
* insert DataOutput(Aftercare, ctAbdomenFollowUp, ImagingStudy, [["CT Abdomen in der Nachsorge"]])
* insert DataOutput(Aftercare, abdominalUltrasoundFollowUp, ImagingStudy, [["Sonografie Abdomen in der Nachsorge"]])
* insert DataOutput(Aftercare, brainMriHighRisk, ImagingStudy, [["Schädel-MRT in der Nachsorge"]])
* insert DataOutput(Aftercare, brainMriFinding, DiagnosticReport, [["Schädel-MRT — Befund"]])
* insert DataOutput(Aftercare, petCtFollowUp, ImagingStudy, [["PET-CT in der Nachsorge"]])
* insert DataOutput(Aftercare, bronchoscopyFollowUp, Procedure, [["Bronchoskopie in der Nachsorge"]])
* insert DataOutput(Aftercare, pulmonaryFunctionTest, Procedure, [["Lungenfunktionsprüfung in der Nachsorge"]])
* insert DataOutput(Aftercare, fev1PercentPredicted, Observation, [["FEV1 (% vom Soll)"]])
* insert DataOutput(Aftercare, dlcoPercentPredicted, Observation, [["DLCO (% vom Soll)"]])
* insert DataOutput(Aftercare, laboratoryTestFollowUp, Observation, [["Laborparameter in der Nachsorge"]])
* insert DataOutput(PrimaryCare, laboratoryResultsReport, DiagnosticReport, [["Laborbefund (inkl. Auffälligkeiten)"]])
* insert DataOutput(PrimaryCare, diagnosticReportDocument, DocumentReference, [["Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-diagnostics"
* insert Step(discuss-findings, [["Befunde besprechen"]], [["Discuss the findings"]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_bef)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(complication-present)
* insert DataInput(Aftercare, ctThoraxFinding, DiagnosticReport, [["CT Thorax — radiologischer Befund"]])
* insert DataInput(Aftercare, brainMriFinding, DiagnosticReport, [["Schädel-MRT — Befund"]])
* insert DataInput(Aftercare, fev1PercentPredicted, Observation, [["FEV1 (% vom Soll)"]])
* insert DataInput(Aftercare, dlcoPercentPredicted, Observation, [["DLCO (% vom Soll)"]])
* insert DataInput(Aftercare, laboratoryTestFollowUp, Observation, [["Laborparameter in der Nachsorge"]])
* insert DataInput(PrimaryCare, diagnosticReportDocument, DocumentReference, [["Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)"]])
* insert DataInput(PrimaryCare, laboratoryResultsReport, DiagnosticReport, [["Laborbefund (inkl. Auffälligkeiten)"]])
* insert DataOutput(Aftercare, recurrenceOrSecondPrimary, Condition, [["Rezidiv oder Zweittumor"]])
* insert DataOutput(Aftercare, postTherapyComplication, Procedure, [["Posttherapeutische Komplikation"]])
* insert DataOutput(PrimaryCare, treatmentSideEffectOrComplication, Condition, [["Nebenwirkung / Komplikation der Tumortherapie (als Diagnose)"]])
* insert DataOutput(PrimaryCare, currentTumorStatus, Observation, [["Aktueller Tumorstatus"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-discuss-findings"
* insert Branching(complication-present, exactly-one, [["Komplikation oder Toxizität vorhanden?"]], [["Complication or toxicity present?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_vs_k1)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(complication-present-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(treat-complication)
* insert Branch(complication-present-no, [["Nein"]], [["No"]])
* insert BranchBefore(imaging-abnormal)
* insert Step(treat-complication, [["Komplikation oder Toxizität behandeln"]], [["Treat the complication or toxicity"]])
* insert Note([["Bedingung: Eine Komplikation oder Toxizität liegt vor."]], [["Condition: there is a complication or toxicity."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_kb)
* insert SourceS3Lung([[Empfehlungen 16.4 und 16.5]])
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(imaging-abnormal)
* insert DataInput(Aftercare, postTherapyComplication, Procedure, [["Posttherapeutische Komplikation"]])
* insert DataInput(PrimaryCare, treatmentSideEffectOrComplication, Condition, [["Nebenwirkung / Komplikation der Tumortherapie (als Diagnose)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-treat-complication"
* insert Branching(imaging-abnormal, exactly-one, [["Bildgebung auffällig?"]], [["Imaging abnormal?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_vs_g2)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(imaging-abnormal-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(request-confirmation)
* insert Branch(imaging-abnormal-no, [["Nein"]], [["No"]])
* insert BranchBefore(recurrence-present)
* insert Branching(recurrence-present, exactly-one, [["Rezidiv oder Neubildung vorhanden?"]], [["Recurrence or new tumour present?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_00xe8zn)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(recurrence-present-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(order-further-treatment)
* insert Branch(recurrence-present-no, [["Nein"]], [["No"]])
* insert BranchBefore(document-aftercare)
* insert Step(request-confirmation, [["Bestätigungsdiagnostik anfordern"]], [["Request the confirmatory diagnostics"]])
* insert Note([["Bedingung: Die Bildgebung ist auffällig. Es folgt ein Rücksprung zur Diagnostik."]], [["Condition: the imaging is abnormal. The sequence returns to the diagnostics."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_best)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert DataInput(Aftercare, ctThoraxFinding, DiagnosticReport, [["CT Thorax — radiologischer Befund"]])
* insert DataInput(Aftercare, brainMriFinding, DiagnosticReport, [["Schädel-MRT — Befund"]])
* insert DataOutput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* insert DataRequest(output, Aftercare, petCtFollowUp, [["PET-CT in der Nachsorge"]])
* insert DataRequest(output, Aftercare, ctAbdomenFollowUp, [["CT Abdomen in der Nachsorge"]])
* insert DataRequest(output, Aftercare, bronchoscopyFollowUp, [["Bronchoskopie in der Nachsorge"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-request-confirmation"
* insert Step(order-further-treatment, [["Weiterbehandlung anordnen"]], [["Order the further treatment"]])
* insert Note([["Bedingung: Ein Rezidiv oder eine Neubildung liegt vor."]], [["Condition: there is a recurrence or a new tumour."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_1xmk697)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(document-completion)
* insert DataInput(Aftercare, recurrenceOrSecondPrimary, Condition, [["Rezidiv oder Zweittumor"]])
* insert DataInput(PrimaryCare, currentTumorStatus, Observation, [["Aktueller Tumorstatus"]])
* insert DataOutput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* insert DataOutput(PrimaryCare, dischargeOrVisitReport, DocumentReference, [["Entlassbrief / Arztbrief"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-order-further-treatment"
* insert Step(document-completion, [["Abschluss der Nachsorge dokumentieren"]], [["Document the end of the aftercare"]])
* insert Note([["Danach veranlasst die Praxis die Vorstellung in der Tumorkonferenz."]], [["Then the practice initiates the presentation in the tumour conference."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_dok2)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-document-completion"
* insert Step(document-aftercare, [["Nachsorge dokumentieren"]], [["Document the aftercare"]])
* insert Note([["Bedingung: Es wurde keine Diagnostik angefordert, oder es liegt kein Rezidiv und keine Neubildung vor. Ab 60 Monaten Nachsorge endet der Ablauf."]], [["Condition: no diagnostics were requested, or there is no recurrence and no new tumour. From 60 months of aftercare on the sequence ends."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_dok)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(duration)
* insert DataOutput(Aftercare, structuredFollowUpPlan, CarePlan, [["Strukturierter Nachsorgeplan vorhanden"]])
* insert DataOutput(Aftercare, survivorshipCarePlan, DocumentReference, [["Survivorship Care Plan / Onkologischer Abschlussbericht"]])
* insert DataOutput(PrimaryCare, lastPracticeContactDate, Encounter, [["Letzter Kontakt in der Hausarztpraxis"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-document-aftercare"
* insert Branching(duration, exactly-one, [["Aktuelle Dauer der Nachsorge?"]], [["Current duration of the aftercare?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_06y9iu2)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(duration-below-60-months, [["unter 60 Monate (innerhalb der Nachsorge)"]], [["below 60 months (within the aftercare)"]])
* insert BranchBefore(next-interval)
* insert Branch(duration-from-60-months, [["mindestens 60 Monate (außerhalb der Nachsorge)"]], [["at least 60 months (outside the aftercare)"]])
* insert BranchBefore(further-treatment-necessary)
* insert Branching(further-treatment-necessary, exactly-one, [["Weiterbehandlung (Rezidiv, Neubildung) notwendig?"]], [["Further treatment (recurrence, new tumour) necessary?"]])
* insert BpmnGateway(lung-cancer-aftercare-pathway, Gateway_0cyhyvt)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Branch(further-treatment-necessary-yes, [["Ja"]], [["Yes"]])
* insert BranchNote([["Ende: Screening und Versorgung Langzeitüberlebender."]], [["End: screening and care of long-term survivors."]])
* insert Branch(further-treatment-necessary-no, [["Nein"]], [["No"]])
* insert BranchNote([["Ende: Abschluss der spezialfachärztlichen Nachsorge und Übergang in die ausschließlich primärärztliche Versorgung."]], [["End: completion of the specialist aftercare and transition to primary care only."]])
* insert Step(next-interval, [["Nächsten Nachsorgetermin bestimmen"]], [["Determine the next aftercare appointment"]])
* insert Note([["Bedingung: Die Nachsorge dauert weniger als 60 Monate. Das Intervall steht im Nachsorgeplan."]], [["Condition: the aftercare has lasted less than 60 months. The interval is in the aftercare plan."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_vs_int)
* insert SourceS3Lung([[Empfehlungen 16.1 und 16.7]])
* insert SourceOnkopediaNsclc([[Tabelle 12]])
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert Before(follow-up-appointment)
* insert DataInput(Aftercare, structuredFollowUpPlan, CarePlan, [["Strukturierter Nachsorgeplan vorhanden"]])
* insert DataOutput(Aftercare, followUpInterval, CarePlan, [["Nachsorgeintervall"]])
* insert DataOutput(PrimaryCare, plannedFollowUpAppointment, Appointment, [["Geplante Wiedervorstellung / Verlaufskontrolle"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-next-interval"
* insert Step(follow-up-appointment, [["Folgetermin vereinbaren"]], [["Arrange the follow-up appointment"]])
* insert Note([["Danach wartet der Ablauf auf den Termin oder ein neues Symptom. Es folgt ein Rücksprung zur Anamnese oder zum vorgezogenen Termin."]], [["Then the sequence waits for the appointment or a new symptom. It returns to the history or to the earlier appointment."]])
* insert BpmnTask(lung-cancer-aftercare-pathway, Activity_1oo5nju)
* insert Actor(practitioner, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
* insert DataInput(Aftercare, followUpInterval, CarePlan, [["Nachsorgeintervall"]])
* insert DataOutput(PrimaryCare, plannedFollowUpAppointment, Appointment, [["Geplante Wiedervorstellung / Verlaufskontrolle"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-aftercare-follow-up-appointment"

Instance: mihub-ad-aftercare-first-appointment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Ersten Nachsorgetermin vereinbaren"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(aftercare, Aftercare, first-appointment, FirstAppointment, [["Ersten Nachsorgetermin vereinbaren"]], [["Arrange the first aftercare appointment"]], Nachsorge, aftercare, [[Patient:in]], [[Patient]])

Instance: mihub-ad-aftercare-arrange-appointment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Nachsorgetermin vereinbaren"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, arrange-appointment, ArrangeAppointment, [["Nachsorgetermin vereinbaren"]], [["Arrange the aftercare appointment"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-take-over
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Patient:in in Nachsorge übernehmen"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, take-over, TakeOver, [["Patient:in in Nachsorge übernehmen"]], [["Take the patient into the aftercare"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-history
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Anamnese durchführen"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, history, History, [["Anamnese durchführen"]], [["Take the history"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-physical-examination
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Körperliche Untersuchung durchführen"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, physical-examination, PhysicalExamination, [["Körperliche Untersuchung durchführen"]], [["Perform the physical examination"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-lifestyle-counselling
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Lebensstilberatung durchführen"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, lifestyle-counselling, LifestyleCounselling, [["Lebensstilberatung durchführen"]], [["Provide the lifestyle counselling"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-scope-of-examination
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Untersuchungsumfang bestimmen"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, scope-of-examination, ScopeOfExamination, [["Untersuchungsumfang bestimmen"]], [["Determine the scope of the examination"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-request-laboratory
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Labordiagnostik anfordern"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, request-laboratory, RequestLaboratory, [["Labordiagnostik anfordern"]], [["Request the laboratory diagnostics"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-request-imaging
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Bildgebung anfordern"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, request-imaging, RequestImaging, [["Bildgebung anfordern"]], [["Request the imaging"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-request-lung-function
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Lungenfunktionsprüfung anfordern"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, request-lung-function, RequestLungFunction, [["Lungenfunktionsprüfung anfordern"]], [["Request the lung function test"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-prescribe-therapy
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Therapie verordnen"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, prescribe-therapy, PrescribeTherapy, [["Therapie verordnen"]], [["Prescribe a therapy"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-early-appointment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Vorgezogenen Termin vereinbaren"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(aftercare, Aftercare, early-appointment, EarlyAppointment, [["Vorgezogenen Termin vereinbaren"]], [["Arrange an earlier appointment"]], Nachsorge, aftercare, [[Patient:in]], [[Patient]])

Instance: mihub-ad-aftercare-symptom-history
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Symptomanamnese durchführen"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, symptom-history, SymptomHistory, [["Symptomanamnese durchführen"]], [["Take the history of the symptoms"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-symptom-examination
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Symptombezogene Untersuchung durchführen"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, symptom-examination, SymptomExamination, [["Symptombezogene Untersuchung durchführen"]], [["Perform the examination of the symptoms"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-request-symptom-diagnostics
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Symptombezogene Diagnostik anfordern"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, request-symptom-diagnostics, RequestSymptomDiagnostics, [["Symptombezogene Diagnostik anfordern"]], [["Request the diagnostics for the symptoms"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-treat-symptoms
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Symptome behandeln"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, treat-symptoms, TreatSymptoms, [["Symptome behandeln"]], [["Treat the symptoms"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-diagnostics
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Diagnostik durchführen und befunden"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Mitbehandelnde Einrichtungen (Radiologie, Pneumologie, Nuklearmedizin, Labor)."
* insert StepActivity(aftercare, Aftercare, diagnostics, Diagnostics, [["Diagnostik durchführen und befunden"]], [["Perform the diagnostics and report the findings"]], Nachsorge, aftercare, [[Mitbehandelnde Einrichtungen (Radiologie, Pneumologie, Nuklearmedizin, Labor)]], [[Co-treating facilities (radiology, pneumology, nuclear medicine, laboratory)]])

Instance: mihub-ad-aftercare-discuss-findings
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Befunde besprechen"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, discuss-findings, DiscussFindings, [["Befunde besprechen"]], [["Discuss the findings"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-treat-complication
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Komplikation oder Toxizität behandeln"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, treat-complication, TreatComplication, [["Komplikation oder Toxizität behandeln"]], [["Treat the complication or toxicity"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-request-confirmation
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Bestätigungsdiagnostik anfordern"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, request-confirmation, RequestConfirmation, [["Bestätigungsdiagnostik anfordern"]], [["Request the confirmatory diagnostics"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-order-further-treatment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Weiterbehandlung anordnen"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, order-further-treatment, OrderFurtherTreatment, [["Weiterbehandlung anordnen"]], [["Order the further treatment"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-document-completion
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Abschluss der Nachsorge dokumentieren"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, document-completion, DocumentCompletion, [["Abschluss der Nachsorge dokumentieren"]], [["Document the end of the aftercare"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-document-aftercare
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Nachsorge dokumentieren"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, document-aftercare, DocumentAftercare, [["Nachsorge dokumentieren"]], [["Document the aftercare"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-next-interval
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Nächsten Nachsorgetermin bestimmen"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, next-interval, NextInterval, [["Nächsten Nachsorgetermin bestimmen"]], [["Determine the next aftercare appointment"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])

Instance: mihub-ad-aftercare-follow-up-appointment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Folgetermin vereinbaren"
Description: "Aktivität im Teilpfad Nachsorge. Ausführend im BPMN-Modell: Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)."
* insert StepActivity(aftercare, Aftercare, follow-up-appointment, FollowUpAppointment, [["Folgetermin vereinbaren"]], [["Arrange the follow-up appointment"]], Nachsorge, aftercare, [[Koordinierende nachsorgende Praxis (hausärztlich, pneumologisch, onkologisch)]], [[Coordinating aftercare practice (general practice, pneumology, oncology)]])
