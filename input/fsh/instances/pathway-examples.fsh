// Module pathway: PREVIEW of the chain pathway, workflow, strategy,
// recommendation, activity, questionnaire and case feature of CPG-on-FHIR 2.0.0.
// Steps, names and conditions come from the BPMN model
// lung-cancer-overarching-pathway, v0.7.0-rc.3. The workflow of the screening is
// in screening-workflow.fsh. Inputs and outputs are data elements of the
// catalogue v0.3.0-rc.1. Data objects of the model without a data element are
// missing here and listed on the page cpg-data.md.
// The codes of the common processes are a provisional choice and not reviewed.
// The content makes no clinical statement. Never use real patient data.

Instance: mihub-pd-pathway-lung-cancer
InstanceOf: MiHUB_PR_Pathway_PathwayDefinition
Usage: #definition
Title: "Patientenpfad Lungenkrebs"
Description: "Vorschau. Die acht Teilpfade des übergreifenden BPMN-Modells als Pfaddefinition nach CPG, ohne Reihenfolge."
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, [["Lung cancer patient pathway"]])
* insert Translation(description, en, [["Preview. The eight sub-pathways of the overarching BPMN model as a CPG pathway definition, without an order."]])
* url = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-lung-cancer"
* name = "MiHUB_PD_Pathway_LungCancer"
* title = "Patientenpfad Lungenkrebs"
* status = #draft
* experimental = true
* description = "Vorschau. Die acht Teilpfade des übergreifenden BPMN-Modells als Pfaddefinition nach CPG, ohne Reihenfolge."
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#clinical-protocol
* relatedArtifact[+].type = #composed-of
* relatedArtifact[=].display = "Ablauf des Patientenpfads Lungenkrebs"
* relatedArtifact[=].resource = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-lung-cancer-workflow"
* action[+].id = "entry"
* action[=].title = "Verdacht ambulant abklären"
* action[=].description = "Teilpfad Einstieg. Zugang über Symptome oder Zufallsbefund."
* action[=].code = $cpg-process#history-and-physical
* action[+].id = "screening"
* action[=].title = "Lungenkrebs-Screening durchführen"
* action[=].description = "Teilpfad Früherkennung. Zugang über die Früherkennung."
* action[=].code = $cpg-process#guideline-based-care
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-screening-strategy"
* action[+].id = "diagnostic"
* action[=].title = "Diagnostik durchführen"
* action[=].description = "Teilpfad Diagnostik. Er endet mit der Frage, ob ein Lungenkarzinom gesichert ist."
* action[=].code = $cpg-process#diagnostic-testing
* action[+].id = "planning"
* action[=].title = "Behandlung planen"
* action[=].description = "Teilpfad Behandlungsplanung."
* action[=].code = $cpg-process#guideline-based-care
* action[+].id = "treatment"
* action[=].title = "Behandlung durchführen"
* action[=].description = "Teilpfad Behandlung."
* action[=].code = $cpg-process#guideline-based-care
* action[+].id = "study-inclusion"
* action[=].title = "Patient:in in klinische Studie einschließen"
* action[=].description = "Teilpfad Studieneinschluss."
* action[=].code.text = "Studieneinschluss"
* action[+].id = "aftercare"
* action[=].title = "Nachsorge durchführen"
* action[=].description = "Teilpfad Nachsorge."
* action[=].code = $cpg-process#monitor-and-follow-up-of-patient
* action[+].id = "palliative"
* action[=].title = "Palliativversorgung durchführen"
* action[=].description = "Teilpfad Palliativversorgung. Das Modell ruft ihn auch früh und begleitend zur Behandlung auf."
* action[=].code = $cpg-process#guideline-based-care

Instance: mihub-pd-pathway-lung-cancer-workflow
InstanceOf: MiHUB_PR_Pathway_WorkflowDefinition
Usage: #definition
Title: "Ablauf des Patientenpfads Lungenkrebs"
Description: "Vorschau. Der Ablauf des übergreifenden BPMN-Modells als Ablaufdefinition nach CPG. Mit Eingaben und Ausgaben je Schritt. Bedingungen stehen nur als Text, Rücksprünge fehlen."
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, [["Sequence of the lung cancer patient pathway"]])
* insert Translation(description, en, [["Preview. The sequence of the overarching BPMN model as a CPG workflow definition. With inputs and outputs per step. Conditions are text only, loops are missing."]])
* url = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-lung-cancer-workflow"
* name = "MiHUB_PD_Pathway_LungCancerWorkflow"
* title = "Ablauf des Patientenpfads Lungenkrebs"
* status = #draft
* experimental = true
* description = "Vorschau. Der Ablauf des übergreifenden BPMN-Modells als Ablaufdefinition nach CPG. Mit Eingaben und Ausgaben je Schritt. Bedingungen stehen nur als Text, Rücksprünge fehlen."
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* extension[+].url = $cpg-partOf
* extension[=].valueCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-lung-cancer"
* action[+].id = "entry"
* action[=].title = "Verdacht ambulant abklären"
* action[=].description = "Zugang über Symptome oder Zufallsbefund."
* action[=].code = $cpg-process#history-and-physical
* action[=].relatedAction[+].actionId = "diagnostic"
* action[=].relatedAction[=].relationship = #before-start
* insert DataOutput(Entry, presentingSymptom, Observation, [["Symptome bei Erstvorstellung"]])
* insert DataOutput(Entry, familyHistoryOfCancer, FamilyMemberHistory, [["Familienanamnese bösartiger Erkrankungen"]])
* insert DataOutput(Entry, occupationalHistory, Observation, [["Arbeitsanamnese"]])
* insert DataOutput(Entry, occupationalCarcinogenExposure, Observation, [["Berufliche Belastung mit Lungenkarzinogenen"]])
* insert DataOutput(Entry, initialClinicalEvaluation, Observation, [["Klinische Erstevaluation"]])
* insert DataOutput(Entry, baselineLaboratoryPanel, DiagnosticReport, [["Basislabor bei Erstdiagnostik"]])
* insert DataOutput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* insert DataOutput(PrimaryCare, currentMedicationPlan, MedicationRequest, [["Aktuelle Medikation / Medikationsplan (BMP/eMP)"]])
* insert DataOutput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* action[+].id = "screening"
* action[=].title = "Lungenkrebs-Screening durchführen"
* action[=].description = "Zugang über die Früherkennung."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-screening-workflow"
* action[=].code = $cpg-process#guideline-based-care
* action[=].relatedAction[+].actionId = "diagnostic"
* action[=].relatedAction[=].relationship = #before-start
* insert DataOutput(Screening, clarificationReferral, ServiceRequest, [["Überweisung zur Abklärung"]])
* insert DataOutput(Screening, structuredScreeningReport, DocumentReference, [["Strukturierter Befundbericht"]])
* action[+].id = "diagnostic"
* action[=].title = "Diagnostik durchführen"
* action[=].description = "Folgt auf eine gesicherte Diagnose, eine Überweisung aus der Früherkennung oder eine Verweisung in das klinische Setting."
* action[=].code = $cpg-process#diagnostic-testing
* action[=].relatedAction[+].actionId = "planning"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Entry, presentingSymptom, Observation, [["Symptome bei Erstvorstellung"]])
* insert DataInput(Entry, familyHistoryOfCancer, FamilyMemberHistory, [["Familienanamnese bösartiger Erkrankungen"]])
* insert DataInput(Entry, occupationalHistory, Observation, [["Arbeitsanamnese"]])
* insert DataInput(Entry, occupationalCarcinogenExposure, Observation, [["Berufliche Belastung mit Lungenkarzinogenen"]])
* insert DataInput(Entry, initialClinicalEvaluation, Observation, [["Klinische Erstevaluation"]])
* insert DataInput(Entry, baselineLaboratoryPanel, DiagnosticReport, [["Basislabor bei Erstdiagnostik"]])
* insert DataInput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* insert DataInput(PrimaryCare, currentMedicationPlan, MedicationRequest, [["Aktuelle Medikation / Medikationsplan (BMP/eMP)"]])
* insert DataInput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* insert DataInput(Screening, clarificationReferral, ServiceRequest, [["Überweisung zur Abklärung"]])
* insert DataInput(Screening, structuredScreeningReport, DocumentReference, [["Strukturierter Befundbericht"]])
* insert DataOutput(PrimaryCare, cancerDiagnosis, Condition, [["Krebsdiagnose(n)"]])
* insert DataOutput(PrimaryCare, comorbidity, Condition, [["Komorbiditäten / weitere Diagnosen"]])
* insert DataOutput(PrimaryCare, tnmStage, Observation, [["TNM-Stadium / UICC-Stadiengruppe"]])
* insert DataOutput(PrimaryCare, diagnosticReportDocument, DocumentReference, [["Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)"]])
* action[+].id = "planning"
* action[=].title = "Behandlung planen"
* action[=].description = "Folgt, wenn das Lungenkarzinom gesichert ist."
* action[=].code = $cpg-process#guideline-based-care
* action[=].relatedAction[+].actionId = "treatment"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "supportive"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "rehabilitation"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "study-inclusion"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "palliative-early"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "discharge-supportive-care"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(PrimaryCare, cancerDiagnosis, Condition, [["Krebsdiagnose(n)"]])
* insert DataInput(PrimaryCare, comorbidity, Condition, [["Komorbiditäten / weitere Diagnosen"]])
* insert DataInput(PrimaryCare, tnmStage, Observation, [["TNM-Stadium / UICC-Stadiengruppe"]])
* insert DataInput(PrimaryCare, diagnosticReportDocument, DocumentReference, [["Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)"]])
* insert DataOutput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* action[+].id = "treatment"
* action[=].title = "Behandlung durchführen"
* action[=].description = "Folgt auf die Therapieentscheidung zu einer kurativen oder palliativen Tumortherapie."
* action[=].code = $cpg-process#guideline-based-care
* action[=].relatedAction[+].actionId = "discharge"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(PrimaryCare, tumorBoardDecision, CarePlan, [["Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)"]])
* action[+].id = "supportive"
* action[=].title = "Supportive und psychosoziale Versorgung einbinden"
* action[=].description = "Folgt auf die Therapieentscheidung zu einer kurativen oder palliativen Tumortherapie. Läuft parallel zur Behandlung."
* action[=].code = $cpg-process#guideline-based-care
* action[=].relatedAction[+].actionId = "discharge"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "rehabilitation"
* action[=].title = "Rehabilitation durchführen"
* action[=].description = "Folgt auf die Therapieentscheidung zu einer kurativen oder palliativen Tumortherapie, wenn eine Rehabilitation angezeigt ist."
* action[=].code = $cpg-process#guideline-based-care
* action[=].relatedAction[+].actionId = "discharge"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "study-inclusion"
* action[=].title = "Patient:in in klinische Studie einschließen"
* action[=].description = "Folgt auf die Therapieentscheidung zu einer kurativen oder palliativen Tumortherapie, wenn eine klinische Studie angezeigt ist."
* action[=].code.text = "Studieneinschluss"
* action[=].relatedAction[+].actionId = "discharge"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "palliative-early"
* action[=].title = "Palliativversorgung frühzeitig einbinden"
* action[=].description = "Folgt auf die Therapieentscheidung zu einer kurativen oder palliativen Tumortherapie, wenn die Erkrankung nicht heilbar ist."
* action[=].code = $cpg-process#guideline-based-care
* action[=].relatedAction[+].actionId = "discharge"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "discharge"
* action[=].title = "Entlassungsgespräch durchführen"
* action[=].description = "Folgt auf das Ende der Behandlung und der begleitenden Schritte."
* action[=].code = $cpg-process#discharge-referral-of-patient
* action[=].relatedAction[+].actionId = "aftercare"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "palliative"
* action[=].relatedAction[=].relationship = #before-start
* insert DataOutput(Aftercare, structuredFollowUpPlan, CarePlan, [["Strukturierter Nachsorgeplan vorhanden"]])
* insert DataOutput(PrimaryCare, dischargeOrVisitReport, DocumentReference, [["Entlassbrief / Arztbrief"]])
* action[+].id = "discharge-supportive-care"
* action[=].title = "Entlassungsgespräch ohne tumorgerichtete Therapie durchführen"
* action[=].description = "Folgt, wenn die Behandlungsplanung keine tumorgerichtete Therapie ergibt (Best Supportive Care)."
* action[=].code = $cpg-process#discharge-referral-of-patient
* action[=].relatedAction[+].actionId = "palliative"
* action[=].relatedAction[=].relationship = #before-start
* insert DataOutput(PrimaryCare, dischargeOrVisitReport, DocumentReference, [["Entlassbrief / Arztbrief"]])
* action[+].id = "aftercare"
* action[=].title = "Nachsorge durchführen"
* action[=].description = "Folgt, wenn eine kurativ gemeinte Therapie abgeschlossen ist."
* action[=].code = $cpg-process#monitor-and-follow-up-of-patient
* insert DataInput(Aftercare, structuredFollowUpPlan, CarePlan, [["Strukturierter Nachsorgeplan vorhanden"]])
* insert DataInput(PrimaryCare, dischargeOrVisitReport, DocumentReference, [["Entlassbrief / Arztbrief"]])
* insert DataOutput(Aftercare, survivorshipCarePlan, DocumentReference, [["Survivorship Care Plan / Onkologischer Abschlussbericht"]])
* action[+].id = "palliative"
* action[=].title = "Palliativversorgung durchführen"
* action[=].description = "Folgt, wenn keine kurativ gemeinte Therapie abgeschlossen ist oder keine tumorgerichtete Therapie erfolgt."
* action[=].code = $cpg-process#guideline-based-care
* insert DataOutput(Palliative, treatmentDecisionDocumentation, DocumentReference, [["Dokumentation der Entscheidungen und Maßnahmen zur Behandlung"]])

Instance: mihub-pd-screening-strategy
InstanceOf: MiHUB_PR_Pathway_StrategyDefinition
Usage: #definition
Title: "Strategie Früherkennung"
Description: "Vorschau. Bündel der Empfehlungen zur Früherkennung als Strategiedefinition nach CPG. Bisher liegt nur ein Beispiel einer Empfehlung vor. Die Schritte stehen im Ablauf der Früherkennung."
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, [["Screening strategy"]])
* insert Translation(description, en, [["Preview. Group of the recommendations on the screening as a CPG strategy definition. So far there is only one example of a recommendation. The steps are in the workflow of the screening."]])
* url = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-screening-strategy"
* name = "MiHUB_PD_Screening_Strategy"
* title = "Strategie Früherkennung"
* status = #draft
* experimental = true
* description = "Vorschau. Bündel der Empfehlungen zur Früherkennung als Strategiedefinition nach CPG. Bisher liegt nur ein Beispiel einer Empfehlung vor. Die Schritte stehen im Ablauf der Früherkennung."
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* extension[+].url = $cpg-partOf
* extension[=].valueCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-lung-cancer"
* action[+].id = "smoking-history"
* action[=].title = "Raucheranamnese für die Zulässigkeitsprüfung erheben"
* action[=].description = "Beispiel einer Empfehlung. Sie gehört im Ablauf zum Schritt „Zulässigkeitsvoraussetzungen prüfen (§2)“."
* action[=].code = $cpg-process#history-and-physical
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-screening-smoking-history"

Instance: mihub-pd-screening-smoking-history
InstanceOf: MiHUB_PR_Pathway_RecommendationDefinition
Usage: #definition
Title: "Raucheranamnese für die Zulässigkeitsprüfung erheben"
Description: "Vorschau. Beispiel einer Empfehlungsdefinition nach CPG. Bedingung, Empfehlungsgrad und Evidenz fehlen, weil keine geprüfte Quelle hinterlegt ist."
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, [["Collect the smoking history for the eligibility check"]])
* insert Translation(description, en, [["Preview. Example of a CPG recommendation definition. Condition, strength of recommendation and evidence are missing, because no reviewed source is recorded."]])
* url = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-screening-smoking-history"
* name = "MiHUB_PD_Screening_SmokingHistory"
* title = "Raucheranamnese für die Zulässigkeitsprüfung erheben"
* status = #draft
* experimental = true
* description = "Vorschau. Beispiel einer Empfehlungsdefinition nach CPG. Bedingung, Empfehlungsgrad und Evidenz fehlen, weil keine geprüfte Quelle hinterlegt ist."
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#eca-rule
* extension[+].url = $cpg-partOf
* extension[=].valueCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-screening-strategy"
* action[+].id = "collect-smoking-history"
* action[=].title = "Raucheranamnese erheben"
* action[=].description = "Raucherstatus und Packungsjahre mit dem Fragebogen erheben."
* action[=].code = $cpg-process#history-and-physical
* action[=].extension[directionOfRecommendation].valueCodeableConcept = $cpg-direction#for
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-smoking-collect-history"

Instance: mihub-ad-smoking-collect-history
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Aktivität Raucheranamnese erheben"
Description: "Vorschau. Aktivität nach CPG, die Angaben mit einem Fragebogen erhebt."
* meta.profile[+] = "http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-collectinformationactivity"
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, "Activity collect smoking history")
* insert Translation(description, en, "Preview. CPG activity that collects information with a questionnaire.")
* extension[+].url = $cpg-collectWith
* extension[=].valueCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/Questionnaire/mihub-qst-smoking-history"
* url = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-smoking-collect-history"
* name = "MiHUB_AD_Smoking_CollectHistory"
* title = "Aktivität Raucheranamnese erheben"
* status = #draft
* experimental = true
* description = "Vorschau. Aktivität nach CPG, die Angaben mit einem Fragebogen erhebt."
* kind = #Task
* profile = "http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-questionnairetask"
* code = $cpg-activity#collect-information
* intent = #proposal
* doNotPerform = false

Instance: mihub-qst-smoking-history
InstanceOf: http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-computablequestionnaire
Usage: #definition
Title: "Fragebogen Raucheranamnese"
Description: "Vorschau. Kurzer Fragebogen zu Raucherstatus und Packungsjahren. Er bildet die Profile des Moduls Raucheranamnese ab und ist kein validiertes Instrument."
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, "Smoking history questionnaire")
* insert Translation(description, en, [["Preview. Short questionnaire on smoking status and pack-years. It follows the profiles of the module smoking and is not a validated instrument."]])
* url = "https://mihub.digital/fhir/lung-cancer-pathway/Questionnaire/mihub-qst-smoking-history"
* name = "MiHUB_QST_Smoking_History"
* title = "Fragebogen Raucheranamnese"
* status = #draft
* experimental = true
* description = "Vorschau. Kurzer Fragebogen zu Raucherstatus und Packungsjahren. Er bildet die Profile des Moduls Raucheranamnese ab und ist kein validiertes Instrument."
* subjectType = #Patient
* item[+].linkId = "status"
* item[=].text = "Raucherstatus"
* insert Translation(item[=].text, en, "Smoking status")
* item[=].type = #choice
* item[=].answerValueSet = "https://gematik.de/fhir/isik/ValueSet/current-smoking-status-uv-ips"
* item[+].linkId = "pack-years"
* item[=].text = "Packungsjahre, nur Zigaretten"
* insert Translation(item[=].text, en, [["Pack-years, cigarettes only"]])
* item[=].type = #decimal
* item[+].linkId = "pack-years-method"
* item[=].text = "Rechenweg der Packungsjahre"
* insert Translation(item[=].text, en, "Method of calculating the pack-years")
* item[=].type = #choice
* item[=].answerValueSet = Canonical(MiHUB_VS_Smoking_PackYearsMethod)

Instance: mihub-exa-pathway-care-plan
InstanceOf: MiHUB_PR_Pathway_CarePlan
Usage: #example
Title: "Beispiel: Pfadinstanz"
Description: "Synthetisches Beispiel eines laufenden Pfads mit einer Aufgabe."
* instantiatesCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-lung-cancer"
* status = #active
* intent = #plan
* category.text = "Patientenpfad"
* title = "Patientenpfad Lungenkrebs"
* subject = Reference(mihub-exa-core-example-patient)
* period.start = "2026-11-02"
* activity.reference = Reference(mihub-exa-pathway-task)

Instance: mihub-exa-pathway-task
InstanceOf: MiHUB_PR_Pathway_Task
Usage: #example
Title: "Beispiel: Pfadaufgabe"
Description: "Synthetisches Beispiel einer Aufgabe, die einen Fragebogen ausgibt."
* meta.profile[+] = "http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-questionnairetask"
* instantiatesCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-smoking-collect-history"
* basedOn = Reference(mihub-exa-pathway-care-plan)
* status = #requested
* intent = #order
* code = $cpg-activity#collect-information
* for = Reference(mihub-exa-core-example-patient)
* authoredOn = "2026-11-02"
* input.type = $cpg-activity#collect-information
* input.valueCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/Questionnaire/mihub-qst-smoking-history"
