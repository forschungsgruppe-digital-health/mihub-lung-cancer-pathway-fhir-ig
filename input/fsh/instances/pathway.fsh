// Module pathway: the pathway as a list of its sub-pathways, and its sequence.
// Steps, participants and order come from the BPMN model
// lung-cancer-overarching-pathway, v0.7.0-rc.3 (CC BY-SA 4.0). Message flows
// between the participants count as order. Inputs and outputs are data
// elements of the catalogue. mappings/catalogue-steps.csv holds its references
// to the model, mappings/step-data-elements.csv the basis of all other entries.
// The direction is a proposal of the AI, see docs/analysis/A4-inputs-and-outputs.md.
// scripts/step-sources.mjs writes the lines with the guidelines and regulations.
// No clinical review yet.
// The model names only the care network as the participant, so the steps of the
// overarching sequence have none. The waiting time of less than two weeks is a
// timer event of the model.

Instance: mihub-pd-pathway-lung-cancer
InstanceOf: MiHUB_PR_Pathway_PathwayDefinition
Usage: #definition
Title: "Patientenpfad Lungenkrebs"
Description: "Der Patientenpfad Lungenkrebs als Liste seiner acht Teilpfade. Jeder Teilpfad verweist auf seinen Ablauf."
* insert PlanMetadata(mihub-pd-pathway-lung-cancer, MiHUB_PD_Pathway_LungCancer, [["Patientenpfad Lungenkrebs"]], [["Lung cancer patient pathway"]], [["Der Patientenpfad Lungenkrebs als Liste seiner acht Teilpfade. Jeder Teilpfad verweist auf seinen Ablauf."]], [["The lung cancer patient pathway as the list of its eight sub-pathways. Every sub-pathway points to its sequence."]])
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#clinical-protocol
* insert BpmnModel(lung-cancer-overarching-pathway)
* relatedArtifact[+].type = #composed-of
* relatedArtifact[=].display = "Ablauf des Patientenpfads Lungenkrebs"
* relatedArtifact[=].resource = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-lung-cancer-workflow"
* insert Step(entry, [["Einstieg"]], [["Initial entry"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-entry-workflow"
* insert Step(screening, [["Früherkennung"]], [["Screening"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-screening-workflow"
* insert Step(diagnostic, [["Diagnostik"]], [["Diagnostic work-up"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-diagnostic-workflow"
* insert Step(planning, [["Behandlungsplanung"]], [["Treatment planning"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-planning-workflow"
* insert Step(treatment, [["Behandlung"]], [["Treatment"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-treatment-workflow"
* insert Step(study-inclusion, [["Studieneinschluss"]], [["Study inclusion"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-study-inclusion-workflow"
* insert Step(aftercare, [["Nachsorge"]], [["Aftercare"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-aftercare-workflow"
* insert Step(palliative, [["Palliativversorgung"]], [["Palliative care"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-palliative-workflow"

Instance: mihub-pd-pathway-lung-cancer-workflow
InstanceOf: MiHUB_PR_Pathway_WorkflowDefinition
Usage: #definition
Title: "Ablauf des Patientenpfads Lungenkrebs"
Description: "Der übergreifende Ablauf vom Zugang zur Versorgung bis zu Nachsorge oder Palliativversorgung. Jeder Teilpfad verweist auf seinen eigenen Ablauf."
* insert PlanMetadata(mihub-pd-pathway-lung-cancer-workflow, MiHUB_PD_Pathway_LungCancerWorkflow, [["Ablauf des Patientenpfads Lungenkrebs"]], [["Sequence of the lung cancer patient pathway"]], [["Der übergreifende Ablauf vom Zugang zur Versorgung bis zu Nachsorge oder Palliativversorgung. Jeder Teilpfad verweist auf seinen eigenen Ablauf."]], [["The overarching sequence from the access to care to aftercare or palliative care. Every sub-pathway points to its own sequence."]])
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* insert BpmnModel(lung-cancer-overarching-pathway)
* insert Step(entry, [["Verdacht ambulant abklären"]], [["Work up the suspicion in outpatient care"]])
* insert Note([["Zugang über Symptome oder Zufallsbefund. Wird die Person nicht ins klinische Setting oder an ein Lungenzentrum verwiesen, endet die Versorgung."]], [["Access through symptoms or an incidental finding. If the person is not referred to the clinical setting or a lung centre, the care ends."]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_Vorschau_Einstieg)
* insert SourceS3Lung([[Kapitel 6.1 bis 6.4]])
* insert BeforeWithin(diagnostic, <, 2, Wochen, wk)
* insert DataOutput(Entry, presentingSymptom, Observation, [["Symptome bei Erstvorstellung"]])
* insert DataOutput(Entry, familyHistoryOfCancer, FamilyMemberHistory, [["Familienanamnese bösartiger Erkrankungen"]])
* insert DataOutput(Entry, occupationalHistory, Observation, [["Arbeitsanamnese"]])
* insert DataOutput(Entry, occupationalCarcinogenExposure, Observation, [["Berufliche Belastung mit Lungenkarzinogenen"]])
* insert DataOutput(Entry, initialClinicalEvaluation, Observation, [["Klinische Erstevaluation"]])
* insert DataOutput(Entry, baselineLaboratoryPanel, DiagnosticReport, [["Basislabor bei Erstdiagnostik"]])
* insert DataOutput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* insert DataOutput(PrimaryCare, currentMedicationPlan, MedicationRequest, [["Aktuelle Medikation / Medikationsplan (BMP/eMP)"]])
* insert DataOutput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* insert DataOutput(Entry, pathwayEntryRoute, Observation, [["Zugangsweg in den Lungenkrebs-Pfad"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-entry-workflow"
* insert Step(screening, [["Lungenkrebs-Screening durchführen"]], [["Perform the lung cancer screening"]])
* insert Note([["Zugang über die Früherkennung. Ohne Überweisung zur weiteren Behandlung endet der Screeningzyklus."]], [["Access through early detection. Without a referral to further treatment the screening cycle ends."]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_09q6006)
* insert SourceLuKrFruehErkV(BJNR0A20A0024, [[gesamte Verordnung]])
* insert SourceKfeRl([[Abschnitt D. III]])
* insert SourceS3Lung([[Kapitel 5 und 5.1]])
* insert BeforeWithin(diagnostic, <, 2, Wochen, wk)
* insert DataOutput(Screening, structuredScreeningReport, DocumentReference, [["Strukturierter Befundbericht"]])
* insert DataOutput(Screening, clarificationReferral, ServiceRequest, [["Überweisung zur Abklärung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-screening-workflow"
* insert Step(diagnostic, [["Diagnostik durchführen"]], [["Perform the diagnostic work-up"]])
* insert Note([["Zugang auch mit gesicherter Diagnose. Rücksprung hierher: aus der Behandlungsplanung, wenn weitere Diagnostik erforderlich ist, und aus der Nachsorge bei Verdacht auf Metastasen oder Rezidiv."]], [["Access also with a confirmed diagnosis. Return to this step: from treatment planning if further diagnostics are necessary, and from aftercare if metastases or a recurrence are suspected."]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_16oze6f)
* insert SourceS3Lung([[Kapitel 6.2, 6.3 und 6.5 bis 6.7 (6.7 in Version 5.1 ausgesetzt)]])
* insert Before(planning)
* insert DataInput(Entry, presentingSymptom, Observation, [["Symptome bei Erstvorstellung"]])
* insert DataInput(Entry, familyHistoryOfCancer, FamilyMemberHistory, [["Familienanamnese bösartiger Erkrankungen"]])
* insert DataInput(Entry, occupationalHistory, Observation, [["Arbeitsanamnese"]])
* insert DataInput(Entry, occupationalCarcinogenExposure, Observation, [["Berufliche Belastung mit Lungenkarzinogenen"]])
* insert DataInput(Entry, initialClinicalEvaluation, Observation, [["Klinische Erstevaluation"]])
* insert DataInput(Entry, baselineLaboratoryPanel, DiagnosticReport, [["Basislabor bei Erstdiagnostik"]])
* insert DataInput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* insert DataInput(PrimaryCare, currentMedicationPlan, MedicationRequest, [["Aktuelle Medikation / Medikationsplan (BMP/eMP)"]])
* insert DataInput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* insert DataInput(Screening, structuredScreeningReport, DocumentReference, [["Strukturierter Befundbericht"]])
* insert DataInput(Screening, clarificationReferral, ServiceRequest, [["Überweisung zur Abklärung"]])
* insert DataOutput(PrimaryCare, cancerDiagnosis, Condition, [["Krebsdiagnose(n)"]])
* insert DataOutput(PrimaryCare, comorbidity, Condition, [["Komorbiditäten / weitere Diagnosen"]])
* insert DataOutput(PrimaryCare, tnmStage, Observation, [["TNM-Stadium / UICC-Stadiengruppe"]])
* insert DataOutput(PrimaryCare, diagnosticReportDocument, DocumentReference, [["Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)"]])
* insert DataOutput(Screening, workupOutcome, Condition, [["Ergebnis der Abklärung eines abklärungsbedürftigen Befunds"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-diagnostic-workflow"
* insert Step(planning, [["Behandlung planen"]], [["Plan the treatment"]])
* insert Note([["Bedingung: Das Lungenkarzinom ist gesichert. Laut Modell liegt die Zeit bis zur Mitteilung der Diagnose unter einer Woche."]], [["Condition: the lung cancer is confirmed. According to the model the diagnosis is communicated in less than one week."]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_07ykmjo)
* insert SourceS3Lung([[Kapitel 7, 7.2 und 7.3, Empfehlungen 8.117, 8.137, 8.138, 8.141, 8.151 und 17.1]])
* insert Before(treatment)
* insert Before(supportive)
* insert Before(study-inclusion)
* insert Before(rehabilitation)
* insert Before(palliative-early)
* insert Before(discharge-supportive-care)
* insert DataInput(PrimaryCare, cancerDiagnosis, Condition, [["Krebsdiagnose(n)"]])
* insert DataInput(PrimaryCare, comorbidity, Condition, [["Komorbiditäten / weitere Diagnosen"]])
* insert DataInput(PrimaryCare, tnmStage, Observation, [["TNM-Stadium / UICC-Stadiengruppe"]])
* insert DataInput(PrimaryCare, diagnosticReportDocument, DocumentReference, [["Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)"]])
* insert DataOutput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-planning-workflow"
* insert Step(treatment, [["Behandlung durchführen"]], [["Perform the treatment"]])
* insert Note([["Folgt auf die Entscheidung für eine kurative oder palliative Tumortherapie."]], [["Follows the decision for a curative or palliative tumour therapy."]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_00jcqor)
* insert SourceS3Lung([[Kapitel 8.1, 8.3 bis 8.6, 9.4 bis 9.6 und 10]])
* insert Before(discharge)
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* insert DataOutput(PrimaryCare, cancerTreatmentHistory, Procedure, [["Erfolgte Tumortherapie"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-treatment-workflow"
* insert Step(supportive, [["Supportive und psychosoziale Versorgung einbinden"]], [["Involve supportive and psychosocial care"]])
* insert Note([["Folgt auf die Entscheidung für eine kurative oder palliative Tumortherapie. Parallel zur Behandlung."]], [["Follows the decision for a curative or palliative tumour therapy. In parallel with the treatment."]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_04dz2ib)
* insert SourceS3Lung([[Kapitel 11 und 12]])
* insert SourceS3Lung([[Empfehlung 8.77]])
* insert ProposedSource
* insert Before(discharge)
* insert DataOutput(PrimaryCare, psychoOncologyContact, Procedure, [["Psychoonkologische Gespräche / Unterstützung"]])
* insert Step(study-inclusion, [["Patient:in in klinische Studie einschließen"]], [["Include the patient in a clinical study"]])
* insert Note([["Folgt auf die Entscheidung für eine kurative oder palliative Tumortherapie. Bedingung: Eine klinische Studie ist angezeigt."]], [["Follows the decision for a curative or palliative tumour therapy. Condition: a clinical study is indicated."]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_1bp1ni9)
* insert SourceS3Lung([[Empfehlung 8.151]])
* insert Before(discharge)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-study-inclusion-workflow"
* insert Step(rehabilitation, [["Rehabilitation durchführen"]], [["Perform the rehabilitation"]])
* insert Note([["Folgt auf die Entscheidung für eine kurative oder palliative Tumortherapie. Bedingung: Eine Rehabilitation ist angezeigt."]], [["Follows the decision for a curative or palliative tumour therapy. Condition: rehabilitation is indicated."]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_0d6f9vx)
* insert SourceS3Lung([[Kapitel 15 (in Version 5.1 ausgesetzt)]])
* insert Before(discharge)
* insert DataOutput(Aftercare, rehabilitationMeasure, ServiceRequest, [["Rehabilitationsmaßnahme (Setting, onkologischer Schwerpunkt)"]])
* insert Step(palliative-early, [["Palliativversorgung frühzeitig einbinden"]], [["Involve palliative care early"]])
* insert Note([["Folgt auf die Entscheidung für eine kurative oder palliative Tumortherapie. Bedingung: Die Erkrankung ist nicht heilbar."]], [["Follows the decision for a curative or palliative tumour therapy. Condition: the disease is not curable."]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_150mwao)
* insert SourceS3Lung([[Kapitel 8.2]])
* insert SourceS3Lung([[Empfehlungen 8.2 bis 8.7]])
* insert ProposedSource
* insert SourceS3Palliative([[Empfehlung 5.32]])
* insert ProposedSource
* insert Before(discharge)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-palliative-workflow"
* insert Step(discharge, [["Entlassungsgespräch durchführen"]], [["Hold the discharge consultation"]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_1bivdpi)
* insert SourceS3Lung([[Empfehlungen 16.1 und 16.2]])
* insert Before(aftercare)
* insert Before(palliative)
* insert DataOutput(Aftercare, structuredFollowUpPlan, CarePlan, [["Strukturierter Nachsorgeplan vorhanden"]])
* insert DataOutput(PrimaryCare, dischargeOrVisitReport, DocumentReference, [["Entlassbrief / Arztbrief"]])
* insert DataOutput(Aftercare, followUpInterval, CarePlan, [["Nachsorgeintervall"]])
* insert DataOutput(Aftercare, brainMetastasisRiskProfile, RiskAssessment, [["Individuelles Risiko für zerebrale Metastasierung"]])
* insert DataOutput(Aftercare, curativeTreatmentModality, Procedure, [["Kurative Therapiemodalität (Eingangsgröße des Nachsorgeplans)"]])
* insert DataOutput(PrimaryCare, cancerTreatmentHistory, Procedure, [["Erfolgte Tumortherapie"]])
* insert DataOutput(PrimaryCare, recommendationsForPrimaryCare, CarePlan, [["Empfehlungen / weiteres Prozedere für die Hausarztpraxis"]])
* insert DataOutput(Aftercare, rehabilitationAndSocialCounselling, Procedure, [["Information/Beratung zu Rehabilitation und sozialrechtlichen Ansprüchen"]])
* insert Step(discharge-supportive-care, [["Entlassungsgespräch durchführen (Best Supportive Care)"]], [["Hold the discharge consultation (best supportive care)"]])
* insert Note([["Bedingung: Die Behandlungsplanung ergibt keine tumorgerichtete Therapie."]], [["Condition: the treatment planning results in no tumour-directed therapy."]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_08dp53e)
* insert Before(palliative)
* insert DataOutput(PrimaryCare, dischargeOrVisitReport, DocumentReference, [["Entlassbrief / Arztbrief"]])
* insert DataOutput(PrimaryCare, recommendationsForPrimaryCare, CarePlan, [["Empfehlungen / weiteres Prozedere für die Hausarztpraxis"]])
* insert Step(aftercare, [["Nachsorge durchführen"]], [["Perform the aftercare"]])
* insert Note([["Bedingung: Die kurativ gemeinte Therapie ist abgeschlossen."]], [["Condition: the therapy with curative intent is completed."]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_1lzf9md)
* insert SourceS3Lung([[Kapitel 16]])
* insert DataInput(Aftercare, structuredFollowUpPlan, CarePlan, [["Strukturierter Nachsorgeplan vorhanden"]])
* insert DataInput(PrimaryCare, dischargeOrVisitReport, DocumentReference, [["Entlassbrief / Arztbrief"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-aftercare-workflow"
* insert Step(palliative, [["Palliativversorgung durchführen"]], [["Perform the palliative care"]])
* insert Note([["Bedingung: Es ist keine kurativ gemeinte Therapie abgeschlossen, oder es erfolgt keine tumorgerichtete Therapie."]], [["Condition: no therapy with curative intent is completed, or there is no tumour-directed therapy."]])
* insert BpmnTask(lung-cancer-overarching-pathway, Activity_1dixsrq)
* insert SourceS3Lung([[Kapitel 14]])
* insert SourceS3Palliative([[gesamte Leitlinie]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-palliative-workflow"
