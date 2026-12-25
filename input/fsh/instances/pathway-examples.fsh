// Module pathway: PREVIEW of the chain pathway, workflow, strategy,
// recommendation, activity, questionnaire and case feature of CPG-on-FHIR 2.0.0.
// Steps, names and conditions come from the BPMN models
// lung-cancer-overarching-pathway and lung-cancer-screening-pathway, v0.7.0-rc.3.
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
Description: "Vorschau. Der Ablauf des übergreifenden BPMN-Modells als Ablaufdefinition nach CPG. Bedingungen stehen nur als Text, Rücksprünge fehlen."
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, [["Sequence of the lung cancer patient pathway"]])
* insert Translation(description, en, [["Preview. The sequence of the overarching BPMN model as a CPG workflow definition. Conditions are text only, loops are missing."]])
* url = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-lung-cancer-workflow"
* name = "MiHUB_PD_Pathway_LungCancerWorkflow"
* title = "Ablauf des Patientenpfads Lungenkrebs"
* status = #draft
* experimental = true
* description = "Vorschau. Der Ablauf des übergreifenden BPMN-Modells als Ablaufdefinition nach CPG. Bedingungen stehen nur als Text, Rücksprünge fehlen."
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* extension[+].url = $cpg-partOf
* extension[=].valueCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-lung-cancer"
* action[+].id = "entry"
* action[=].title = "Verdacht ambulant abklären"
* action[=].description = "Zugang über Symptome oder Zufallsbefund."
* action[=].code = $cpg-process#history-and-physical
* action[=].relatedAction[+].actionId = "diagnostic"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "screening"
* action[=].title = "Lungenkrebs-Screening durchführen"
* action[=].description = "Zugang über die Früherkennung."
* action[=].code = $cpg-process#guideline-based-care
* action[=].relatedAction[+].actionId = "diagnostic"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "diagnostic"
* action[=].title = "Diagnostik durchführen"
* action[=].description = "Folgt auf eine gesicherte Diagnose, eine Überweisung aus der Früherkennung oder eine Verweisung in das klinische Setting."
* action[=].code = $cpg-process#diagnostic-testing
* action[=].relatedAction[+].actionId = "planning"
* action[=].relatedAction[=].relationship = #before-start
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
* action[+].id = "treatment"
* action[=].title = "Behandlung durchführen"
* action[=].description = "Folgt auf die Therapieentscheidung zu einer kurativen oder palliativen Tumortherapie."
* action[=].code = $cpg-process#guideline-based-care
* action[=].relatedAction[+].actionId = "discharge"
* action[=].relatedAction[=].relationship = #before-start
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
* action[+].id = "discharge-supportive-care"
* action[=].title = "Entlassungsgespräch ohne tumorgerichtete Therapie durchführen"
* action[=].description = "Folgt, wenn die Behandlungsplanung keine tumorgerichtete Therapie ergibt (Best Supportive Care)."
* action[=].code = $cpg-process#discharge-referral-of-patient
* action[=].relatedAction[+].actionId = "palliative"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "aftercare"
* action[=].title = "Nachsorge durchführen"
* action[=].description = "Folgt, wenn eine kurativ gemeinte Therapie abgeschlossen ist."
* action[=].code = $cpg-process#monitor-and-follow-up-of-patient
* action[+].id = "palliative"
* action[=].title = "Palliativversorgung durchführen"
* action[=].description = "Folgt, wenn keine kurativ gemeinte Therapie abgeschlossen ist oder keine tumorgerichtete Therapie erfolgt."
* action[=].code = $cpg-process#guideline-based-care

Instance: mihub-pd-screening-strategy
InstanceOf: MiHUB_PR_Pathway_StrategyDefinition
Usage: #definition
Title: "Strategie Früherkennung"
Description: "Vorschau. Ausgewählte Schritte des BPMN-Modells der Früherkennung als Strategiedefinition nach CPG. Nur der erste Schritt verweist auf eine Empfehlung."
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, [["Screening strategy"]])
* insert Translation(description, en, [["Preview. Selected steps of the BPMN model of the screening as a CPG strategy definition. Only the first step points to a recommendation."]])
* url = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-screening-strategy"
* name = "MiHUB_PD_Screening_Strategy"
* title = "Strategie Früherkennung"
* status = #draft
* experimental = true
* description = "Vorschau. Ausgewählte Schritte des BPMN-Modells der Früherkennung als Strategiedefinition nach CPG. Nur der erste Schritt verweist auf eine Empfehlung."
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* extension[+].url = $cpg-partOf
* extension[=].valueCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-lung-cancer"
* action[+].id = "eligibility"
* action[=].title = "Zulässigkeitsvoraussetzungen prüfen (§2)"
* action[=].description = "Schritt des BPMN-Modells. Die Raucheranamnese ist eine seiner Datengrundlagen."
* action[=].code = $cpg-process#history-and-physical
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-screening-smoking-history"
* action[=].relatedAction[+].actionId = "counselling"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "smoking-cessation"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "counselling"
* action[=].title = "Aufklärungsgespräch (§2 Abs.1 Nr.4)"
* action[=].description = "Schritt des BPMN-Modells. Folgt, wenn die Voraussetzungen erfüllt sind."
* action[=].code = $cpg-process#provide-counseling
* action[=].relatedAction[+].actionId = "referral"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "smoking-cessation"
* action[=].title = "Über Rauchentwöhnungsprogramm aufklären"
* action[=].description = "Schritt des BPMN-Modells. Läuft parallel zum Aufklärungsgespräch."
* action[=].code = $cpg-process#alerts-reminders-education
* action[=].relatedAction[+].actionId = "referral"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "referral"
* action[=].title = "Überweisung ausstellen"
* action[=].description = "Schritt des BPMN-Modells. Folgt, wenn die versicherte Person teilnehmen möchte."
* action[=].code = $cpg-process#discharge-referral-of-patient
* action[=].relatedAction[+].actionId = "low-dose-ct"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "low-dose-ct"
* action[=].title = "Niedrigdosis-CT durchführen (§4, §5)"
* action[=].description = "Schritt des BPMN-Modells. Folgt, wenn die Radiologie die Anforderungen geprüft hat und die Person die Teilnahme bestätigt."
* action[=].code = $cpg-process#diagnostic-testing
* action[=].relatedAction[+].actionId = "result"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "result"
* action[=].title = "Rückmeldung mit Versichertem besprechen"
* action[=].description = "Schritt des BPMN-Modells. Folgt auf die Rückmeldung der Radiologie."
* action[=].code = $cpg-process#provide-counseling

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
