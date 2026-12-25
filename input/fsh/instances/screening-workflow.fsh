// Module screening: PREVIEW. The BPMN model lung-cancer-screening-pathway,
// v0.7.0-rc.3, as a workflow definition of CPG-on-FHIR 2.0.0 with one activity
// per step. Steps and order come from the model. Message flows between the
// participants count as order. Inputs and outputs are data elements of the
// catalogue v0.3.0-rc.1, assigned by its trigger, role and data flow columns.
// The assignment is provisional and not reviewed. No clinical statement.
// Two titles hold one section sign instead of two. The IG Publisher takes the
// text between two of them for a conformance statement and drops the signs.

Instance: mihub-pd-screening-workflow
InstanceOf: MiHUB_PR_Pathway_WorkflowDefinition
Usage: #definition
Title: "Ablauf der Früherkennung"
Description: "Vorschau. Die Schritte des BPMN-Modells der Früherkennung als Ablaufdefinition nach CPG, mit Aktivitäten, Eingaben und Ausgaben. Bedingungen stehen nur als Text."
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, "Sequence of the screening")
* insert Translation(description, en, [["Preview. The steps of the BPMN model of the screening as a CPG workflow definition with activities, inputs and outputs. Conditions are text only."]])
* url = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-screening-workflow"
* name = "MiHUB_PD_Screening_Workflow"
* title = "Ablauf der Früherkennung"
* status = #draft
* experimental = true
* description = "Vorschau. Die Schritte des BPMN-Modells der Früherkennung als Ablaufdefinition nach CPG, mit Aktivitäten, Eingaben und Ausgaben. Bedingungen stehen nur als Text."
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* extension[+].url = $cpg-partOf
* extension[=].valueCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/mihub-pd-pathway-lung-cancer"
* action[+].id = "invite"
* action[=].title = "Versicherte Person zu LKS auffordern"
* action[=].description = "Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin. Beginn, wenn die Praxis eine Person mit Risikofaktoren erkennt."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-invite"
* action[=].relatedAction[+].actionId = "contact-practice"
* action[=].relatedAction[=].relationship = #before-start
* insert DataOutput(Screening, screeningInvitation, Communication, [["Hinweis oder Erinnerung zur Früherkennung"]])
* action[+].id = "contact-practice"
* action[=].title = "Arztpraxis kontaktieren"
* action[=].description = "Ausführend im Modell: Versicherte Person."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-contact-practice"
* action[=].relatedAction[+].actionId = "eligibility"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, screeningInvitation, Communication, [["Hinweis oder Erinnerung zur Früherkennung"]])
* action[+].id = "eligibility"
* action[=].title = "Zulässigkeitsvoraussetzungen prüfen (§2)"
* action[=].description = "Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-eligibility"
* action[=].relatedAction[+].actionId = "counselling"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "smoking-cessation"
* action[=].relatedAction[=].relationship = #before-start
* insert DataOutput(Screening, smokingStatusScreening, Observation, [["Raucherstatus bei Anspruchsprüfung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_Status)
* insert DataOutput(Screening, cigaretteConsumptionPeriod, Observation, [["Konsumabschnitt Zigarettenrauchen"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_ConsumptionPeriod)
* insert DataOutput(Screening, cigarettesPerDayInPeriod, Observation, [["Zigaretten pro Tag je Konsumabschnitt"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_ConsumptionPeriod)
* insert DataOutput(Screening, smokingInterruptionPeriod, Observation, [["Vollständige Rauchunterbrechung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_ConsumptionPeriod)
* insert DataOutput(Screening, creditableSmokingDurationYears, Observation, [["Anrechenbare Rauchdauer (Jahre)"]])
* insert DataOutput(Screening, packYearsCalculated, Observation, [["Packungsjahre"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_PackYears)
* insert DataOutput(Screening, otherTobaccoNicotineProductUse, Observation, [["Weitere Tabak- und Nikotinprodukte"]])
* insert DataOutput(Screening, medicalSuitabilityProfile, Observation, [["Medizinisches Eignungsprofil"]])
* insert DataOutput(Screening, symptomAndLungCancerCareStatus, Observation, [["Symptomfreiheit und kein laufender Behandlungskontext"]])
* insert DataOutput(Screening, lastQualifyingChestCtDate, Procedure, [["Datum der letzten geeigneten Thorax-CT"]])
* insert DataOutput(Screening, eligibilityCheckResult, Observation, [["Ergebnis der Zulässigkeitsprüfung"]])
* insert DataOutput(Screening, screeningEpisode, EpisodeOfCare, [["Teilnahme an der Früherkennung (Episode)"]])
* action[+].id = "counselling"
* action[=].title = "Aufklärungsgespräch (§2 Abs.1 Nr.4)"
* action[=].description = "Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin. Folgt, wenn die Voraussetzungen erfüllt sind."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-counselling"
* action[=].relatedAction[+].actionId = "result-consent"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, decisionAidResponse, QuestionnaireResponse, [["Entscheidungshilfe der Versicherteninformation (Antworten)"]])
* insert DataOutput(Screening, screeningInformationConsultation, Procedure, [["Informationsgespräch (Erstberatung)"]])
* insert DataOutput(Screening, patientInformationLeafletProvided, Procedure, [["Aushändigung der Versicherteninformation"]])
* insert DataOutput(Screening, participationDecision, Observation, [["Teilnahmeentscheidung"]])
* insert DataOutput(Screening, screeningDataUseConsent, Consent, [["Einwilligung in zentrale Speicherung, Registerabgleich und Forschung"]])
* action[+].id = "smoking-cessation"
* action[=].title = "Über Rauchentwöhnungsprogramm aufklären"
* action[=].description = "Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin. Folgt, wenn die Voraussetzungen erfüllt sind. Läuft parallel zum Aufklärungsgespräch."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-smoking-cessation"
* action[=].relatedAction[+].actionId = "result-consent"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, smokingStatusScreening, Observation, [["Raucherstatus bei Anspruchsprüfung"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Smoking_Status)
* insert DataInput(Screening, otherTobaccoNicotineProductUse, Observation, [["Weitere Tabak- und Nikotinprodukte"]])
* insert DataOutput(Screening, tobaccoCessationOfferScreening, Procedure, [["Information und Angebot zur Tabakentwöhnung"]])
* action[+].id = "result-consent"
* action[=].title = "Einwilligung zur Befundübermittlung einholen"
* action[=].description = "Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin. Folgt, wenn die versicherte Person teilnehmen möchte."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-result-consent"
* action[=].relatedAction[+].actionId = "report"
* action[=].relatedAction[=].relationship = #before-start
* insert DataOutput(Screening, resultTransmissionConsentReferrer, DocumentReference, [["Einwilligung in die Befundübermittlung an die Praxis"]])
* action[+].id = "report"
* action[=].title = "Bericht erstellen (§2 Abs.1 Nr.3)"
* action[=].description = "Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-report"
* action[=].relatedAction[+].actionId = "referral"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, cigaretteConsumptionPeriod, Observation, [["Konsumabschnitt Zigarettenrauchen"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Smoking_ConsumptionPeriod)
* insert DataInput(Screening, cigarettesPerDayInPeriod, Observation, [["Zigaretten pro Tag je Konsumabschnitt"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Smoking_ConsumptionPeriod)
* insert DataInput(Screening, creditableSmokingDurationYears, Observation, [["Anrechenbare Rauchdauer (Jahre)"]])
* insert DataInput(Screening, packYearsCalculated, Observation, [["Packungsjahre"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Smoking_PackYears)
* insert DataInput(Screening, medicalSuitabilityProfile, Observation, [["Medizinisches Eignungsprofil"]])
* insert DataOutput(Screening, eligibilityReport, DocumentReference, [["Bericht der zuweisenden Praxis"]])
* action[+].id = "referral"
* action[=].title = "Überweisung ausstellen"
* action[=].description = "Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-referral"
* action[=].relatedAction[+].actionId = "transmit"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, eligibilityCheckResult, Observation, [["Ergebnis der Zulässigkeitsprüfung"]])
* insert DataInput(Screening, participationDecision, Observation, [["Teilnahmeentscheidung"]])
* insert DataOutput(Screening, ldctReferral, ServiceRequest, [["Überweisung zur Niedrigdosis-CT"]])
* action[+].id = "transmit"
* action[=].title = "Überweisung und Bericht übermitteln"
* action[=].description = "Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-transmit"
* action[=].relatedAction[+].actionId = "present-referral"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, ldctReferral, ServiceRequest, [["Überweisung zur Niedrigdosis-CT"]])
* insert DataInput(Screening, eligibilityReport, DocumentReference, [["Bericht der zuweisenden Praxis"]])
* action[+].id = "present-referral"
* action[=].title = "Überweisung der Radiologie vorlegen"
* action[=].description = "Ausführend im Modell: Versicherte Person."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-present-referral"
* action[=].relatedAction[+].actionId = "check-report"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, ldctReferral, ServiceRequest, [["Überweisung zur Niedrigdosis-CT"]])
* action[+].id = "check-report"
* action[=].title = "Bericht lesen und Zulässigkeit prüfen"
* action[=].description = "Ausführend im Modell: Radiologie, Erstbefunder."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-check-report"
* action[=].relatedAction[+].actionId = "indication"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, eligibilityReport, DocumentReference, [["Bericht der zuweisenden Praxis"]])
* insert DataInput(Screening, creditableSmokingDurationYears, Observation, [["Anrechenbare Rauchdauer (Jahre)"]])
* insert DataInput(Screening, packYearsCalculated, Observation, [["Packungsjahre"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Smoking_PackYears)
* insert DataInput(Screening, medicalSuitabilityProfile, Observation, [["Medizinisches Eignungsprofil"]])
* insert DataInput(Screening, symptomAndLungCancerCareStatus, Observation, [["Symptomfreiheit und kein laufender Behandlungskontext"]])
* insert DataInput(Screening, lastQualifyingChestCtDate, Procedure, [["Datum der letzten geeigneten Thorax-CT"]])
* insert DataOutput(Screening, eligibilityCheckResult, Observation, [["Ergebnis der Zulässigkeitsprüfung"]])
* action[+].id = "indication"
* action[=].title = "Rechtfertigende Indikation stellen und Voruntersuchung prüfen (§3 und 4 Abs.2)"
* action[=].description = "Ausführend im Modell: Radiologie, Erstbefunder."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-indication"
* action[=].relatedAction[+].actionId = "ct-consent"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "send-feedback"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, eligibilityCheckResult, Observation, [["Ergebnis der Zulässigkeitsprüfung"]])
* insert DataOutput(Screening, justifyingIndication, Procedure, [["Rechtfertigende Indikation"]])
* insert DataOutput(Screening, screeningExaminationType, Procedure, [["Art der Früherkennungsuntersuchung"]])
* insert DataOutput(Screening, priorScreeningImagesAvailability, ImagingStudy, [["Vorliegen von Voraufnahmen"]])
* action[+].id = "ct-consent"
* action[=].title = "Aufklärung Niedrigdosis-CT durchführen"
* action[=].description = "Ausführend im Modell: Radiologie, Erstbefunder. Folgt, wenn die Anforderungen erfüllt sind."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-ct-consent"
* action[=].relatedAction[+].actionId = "ldct"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "send-feedback"
* action[=].relatedAction[=].relationship = #before-start
* insert DataOutput(Screening, ldctInformedConsent, Procedure, [["Aufklärung und Einwilligung in die CT"]])
* action[+].id = "ldct"
* action[=].title = "Niedrigdosis-CT durchführen (§4 und 5)"
* action[=].description = "Ausführend im Modell: Radiologie, Erstbefunder. Folgt, wenn die versicherte Person die Teilnahme bestätigt."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-ldct"
* action[=].relatedAction[+].actionId = "first-reading"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, justifyingIndication, Procedure, [["Rechtfertigende Indikation"]])
* insert DataInput(Screening, ldctInformedConsent, Procedure, [["Aufklärung und Einwilligung in die CT"]])
* insert DataInput(Screening, screeningExaminationType, Procedure, [["Art der Früherkennungsuntersuchung"]])
* insert DataOutput(Screening, ldctExamination, Procedure, [["Niedrigdosis-CT zur Früherkennung"]])
* insert DataOutput(Screening, ctdiVol, ImagingStudy, [["CT-Dosisindex (CTDIvol)"]])
* action[+].id = "first-reading"
* action[=].title = "Erstbefundung ohne CAD-Software (§5 Abs.1) durchführen"
* action[=].description = "Ausführend im Modell: Radiologie, Erstbefunder."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-first-reading"
* action[=].relatedAction[+].actionId = "first-reading-cad"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, ldctExamination, Procedure, [["Niedrigdosis-CT zur Früherkennung"]])
* insert DataInput(Screening, priorScreeningImagesAvailability, ImagingStudy, [["Vorliegen von Voraufnahmen"]])
* insert DataOutput(Screening, screeningReadingEvent, Procedure, [["Befundungsvorgang"]])
* insert DataOutput(Screening, pulmonaryNoduleFinding, Observation, [["Lungenrundherd (Einzelbefund)"]])
* insert DataOutput(Screening, noduleSizeMeasurement, Observation, [["Rundherdgröße"]])
* insert DataOutput(Screening, noduleVolumeDoublingTime, Observation, [["Volumenverdopplungszeit"]])
* insert DataOutput(Screening, noduleMalignancyProbability, Observation, [["Malignitätswahrscheinlichkeit des Rundherds"]])
* insert DataOutput(Screening, coronaryArteryCalcification, Observation, [["Koronarkalk (visuelle Einschätzung)"]])
* insert DataOutput(Screening, emphysemaSeverity, Observation, [["Lungenemphysem (Ausdehnung im CT)"]])
* insert DataOutput(Screening, incidentalFinding, Observation, [["Klinisch relevanter Nebenbefund"]])
* action[+].id = "first-reading-cad"
* action[=].title = "Erstbefundung mit CAD-Software (§5 Abs.1) durchführen"
* action[=].description = "Ausführend im Modell: Radiologie, Erstbefunder."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-first-reading-cad"
* action[=].relatedAction[+].actionId = "order-second-reading"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "quality-data"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, ldctExamination, Procedure, [["Niedrigdosis-CT zur Früherkennung"]])
* insert DataOutput(Screening, cadAnalysisReport, ImagingStudy, [["Gespeicherte CAD-Auswertung"]])
* insert DataOutput(Screening, lungRadsCategory, Observation, [["Lung-RADS-Kategorie"]])
* insert DataOutput(Screening, readerAssessmentCategory, DiagnosticReport, [["Befundkategorie je Befunder:in"]])
* action[+].id = "order-second-reading"
* action[=].title = "Zweitbefundung anordnen (§5 Abs.2)"
* action[=].description = "Ausführend im Modell: Radiologie, Erstbefunder. Folgt, wenn der Erstbefund kontroll- oder abklärungsbedürftig ist."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-order-second-reading"
* action[=].relatedAction[+].actionId = "second-reading"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, readerAssessmentCategory, DiagnosticReport, [["Befundkategorie je Befunder:in"]])
* insert DataOutput(Screening, secondReadingRequest, ServiceRequest, [["Veranlassung der Zweitbefundung"]])
* action[+].id = "second-reading"
* action[=].title = "Zweitbefundung ohne CAD (§5 Abs.2) durchführen"
* action[=].description = "Ausführend im Modell: Radiologie, Zweitbefunder."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-second-reading"
* action[=].relatedAction[+].actionId = "second-reading-cad"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, secondReadingRequest, ServiceRequest, [["Veranlassung der Zweitbefundung"]])
* insert DataInput(Screening, ldctExamination, Procedure, [["Niedrigdosis-CT zur Früherkennung"]])
* insert DataOutput(Screening, screeningReadingEvent, Procedure, [["Befundungsvorgang"]])
* insert DataOutput(Screening, pulmonaryNoduleFinding, Observation, [["Lungenrundherd (Einzelbefund)"]])
* insert DataOutput(Screening, noduleSizeMeasurement, Observation, [["Rundherdgröße"]])
* insert DataOutput(Screening, noduleVolumeDoublingTime, Observation, [["Volumenverdopplungszeit"]])
* insert DataOutput(Screening, noduleMalignancyProbability, Observation, [["Malignitätswahrscheinlichkeit des Rundherds"]])
* insert DataOutput(Screening, incidentalFinding, Observation, [["Klinisch relevanter Nebenbefund"]])
* action[+].id = "second-reading-cad"
* action[=].title = "Zweitbefundung mit CAD-Software (§5 Abs.2) durchführen"
* action[=].description = "Ausführend im Modell: Radiologie, Zweitbefunder."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-second-reading-cad"
* action[=].relatedAction[+].actionId = "joint-assessment"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, ldctExamination, Procedure, [["Niedrigdosis-CT zur Früherkennung"]])
* insert DataOutput(Screening, cadAnalysisReport, ImagingStudy, [["Gespeicherte CAD-Auswertung"]])
* insert DataOutput(Screening, lungRadsCategory, Observation, [["Lung-RADS-Kategorie"]])
* insert DataOutput(Screening, readerAssessmentCategory, DiagnosticReport, [["Befundkategorie je Befunder:in"]])
* action[+].id = "joint-assessment"
* action[=].title = "Gemeinsame Beurteilung vornehmen (§5 Abs.3)"
* action[=].description = "Ausführend im Modell: Radiologie, Erst- und Zweitbefunder."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-joint-assessment"
* action[=].relatedAction[+].actionId = "recommend-interval"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "initiate-workup"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "quality-data"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, readerAssessmentCategory, DiagnosticReport, [["Befundkategorie je Befunder:in"]])
* insert DataOutput(Screening, lungRadsCategory, Observation, [["Lung-RADS-Kategorie"]])
* insert DataOutput(Screening, screeningResultCategory, Observation, [["Abschließendes Ergebnis der Früherkennung"]])
* action[+].id = "recommend-interval"
* action[=].title = "Empfehlung für (Zeitpunkt der) nächsten Untersuchung abgeben (§5 Abs.3)"
* action[=].description = "Ausführend im Modell: Radiologie, Zweitbefunder. Folgt, wenn der Befund kontrollbedürftig ist."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-recommend-interval"
* action[=].relatedAction[+].actionId = "quality-data"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, screeningResultCategory, Observation, [["Abschließendes Ergebnis der Früherkennung"]])
* insert DataOutput(Screening, recommendedManagement, CarePlan, [["Empfehlung zum weiteren Vorgehen"]])
* insert DataOutput(Screening, recommendedControlInterval, CarePlan, [["Empfohlenes Kontrollintervall"]])
* action[+].id = "initiate-workup"
* action[=].title = "Klinische Abklärung einleiten"
* action[=].description = "Ausführend im Modell: Radiologie, Zweitbefunder. Folgt, wenn der Befund abklärungsbedürftig ist."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-initiate-workup"
* action[=].relatedAction[+].actionId = "quality-data"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, screeningResultCategory, Observation, [["Abschließendes Ergebnis der Früherkennung"]])
* insert DataOutput(Screening, recommendedManagement, CarePlan, [["Empfehlung zum weiteren Vorgehen"]])
* insert DataOutput(Screening, abnormalResultDiscussion, Encounter, [["Besprechung eines abklärungsbedürftigen Befunds"]])
* insert DataOutput(Screening, clarificationReferral, ServiceRequest, [["Überweisung zur Abklärung"]])
* action[+].id = "quality-data"
* action[=].title = "Qualitätsdaten erheben und dokumentieren (§7)"
* action[=].description = "Ausführend im Modell: Radiologie, Erstbefunder."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-quality-data"
* action[=].relatedAction[+].actionId = "send-feedback"
* action[=].relatedAction[=].relationship = #before-start
* action[+].id = "send-feedback"
* action[=].title = "Rückmeldung übermitteln"
* action[=].description = "Ausführend im Modell: Radiologie, Erstbefunder."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-send-feedback"
* action[=].relatedAction[+].actionId = "discuss-result"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "discuss-report"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, structuredScreeningReport, DocumentReference, [["Strukturierter Befundbericht"]])
* insert DataInput(Screening, resultTransmissionConsentReferrer, DocumentReference, [["Einwilligung in die Befundübermittlung an die Praxis"]])
* insert DataOutput(Screening, resultCommunicationToPatient, Communication, [["Übermittlung des Befundberichts"]])
* action[+].id = "discuss-result"
* action[=].title = "Rückmeldung mit Versichertem besprechen"
* action[=].description = "Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-discuss-result"
* action[=].relatedAction[+].actionId = "document"
* action[=].relatedAction[=].relationship = #before-start
* action[=].relatedAction[+].actionId = "discuss-report"
* action[=].relatedAction[=].relationship = #before-start
* insert DataInput(Screening, structuredScreeningReport, DocumentReference, [["Strukturierter Befundbericht"]])
* action[+].id = "discuss-report"
* action[=].title = "Befundbericht besprechen und Entscheidung treffen"
* action[=].description = "Ausführend im Modell: Versicherte Person."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-discuss-report"
* insert DataInput(Screening, structuredScreeningReport, DocumentReference, [["Strukturierter Befundbericht"]])
* action[+].id = "document"
* action[=].title = "Termin und Ergebnis dokumentieren"
* action[=].description = "Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-document"

Instance: mihub-ad-screening-invite
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Versicherte Person zu LKS auffordern"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(invite, Invite, [["Versicherte Person zu LKS auffordern"]], [["Ask the insured person to consider lung cancer screening"]], [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine, general practice, internal medicine]], CommunicationRequest)
* code = $cpg-activity#send-message

Instance: mihub-ad-screening-contact-practice
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Arztpraxis kontaktieren"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Versicherte Person."
* insert StepActivity(contact-practice, ContactPractice, [["Arztpraxis kontaktieren"]], [["Contact the medical practice"]], [[Versicherte Person]], [[Insured person]], Task)

Instance: mihub-ad-screening-eligibility
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zulässigkeitsvoraussetzungen prüfen (§2)"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(eligibility, Eligibility, [["Zulässigkeitsvoraussetzungen prüfen (§2)"]], [["Check the conditions for participation (section 2)"]], [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine, general practice, internal medicine]], Task)

Instance: mihub-ad-screening-counselling
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Aufklärungsgespräch (§2 Abs.1 Nr.4)"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(counselling, Counselling, [["Aufklärungsgespräch (§2 Abs.1 Nr.4)"]], [["Information consultation (section 2 (1) no. 4)"]], [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine, general practice, internal medicine]], Task)

Instance: mihub-ad-screening-smoking-cessation
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Über Rauchentwöhnungsprogramm aufklären"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(smoking-cessation, SmokingCessation, [["Über Rauchentwöhnungsprogramm aufklären"]], [["Inform about a smoking cessation programme"]], [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine, general practice, internal medicine]], Task)

Instance: mihub-ad-screening-result-consent
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Einwilligung zur Befundübermittlung einholen"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(result-consent, ResultConsent, [["Einwilligung zur Befundübermittlung einholen"]], [["Obtain consent to the transmission of the findings"]], [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine, general practice, internal medicine]], Task)

Instance: mihub-ad-screening-report
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Bericht erstellen (§2 Abs.1 Nr.3)"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(report, Report, [["Bericht erstellen (§2 Abs.1 Nr.3)"]], [["Write the report (section 2 (1) no. 3)"]], [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine, general practice, internal medicine]], Task)

Instance: mihub-ad-screening-referral
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Überweisung ausstellen"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(referral, Referral, [["Überweisung ausstellen"]], [["Issue the referral"]], [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine, general practice, internal medicine]], ServiceRequest)
* code = $cpg-activity#order-service

Instance: mihub-ad-screening-transmit
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Überweisung und Bericht übermitteln"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(transmit, Transmit, [["Überweisung und Bericht übermitteln"]], [["Transmit the referral and the report"]], [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine, general practice, internal medicine]], Task)

Instance: mihub-ad-screening-present-referral
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Überweisung der Radiologie vorlegen"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Versicherte Person."
* insert StepActivity(present-referral, PresentReferral, [["Überweisung der Radiologie vorlegen"]], [["Present the referral to radiology"]], [[Versicherte Person]], [[Insured person]], Task)

Instance: mihub-ad-screening-check-report
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Bericht lesen und Zulässigkeit prüfen"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Erstbefunder."
* insert StepActivity(check-report, CheckReport, [["Bericht lesen und Zulässigkeit prüfen"]], [["Read the report and check the eligibility"]], [[Radiologie, Erstbefunder]], [[Radiology, first reader]], Task)

Instance: mihub-ad-screening-indication
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Rechtfertigende Indikation stellen und Voruntersuchung prüfen (§3 und 4 Abs.2)"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Erstbefunder."
* insert StepActivity(indication, Indication, [["Rechtfertigende Indikation stellen und Voruntersuchung prüfen (§3 und 4 Abs.2)"]], [["Establish the justifying indication and check prior examinations (sections 3 and 4 (2))"]], [[Radiologie, Erstbefunder]], [[Radiology, first reader]], Task)

Instance: mihub-ad-screening-ct-consent
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Aufklärung Niedrigdosis-CT durchführen"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Erstbefunder."
* insert StepActivity(ct-consent, CtConsent, [["Aufklärung Niedrigdosis-CT durchführen"]], [["Inform about the low-dose CT"]], [[Radiologie, Erstbefunder]], [[Radiology, first reader]], Task)

Instance: mihub-ad-screening-ldct
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Niedrigdosis-CT durchführen (§4 und 5)"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Erstbefunder."
* insert StepActivity(ldct, Ldct, [["Niedrigdosis-CT durchführen (§4 und 5)"]], [["Perform the low-dose CT (sections 4 and 5)"]], [[Radiologie, Erstbefunder]], [[Radiology, first reader]], ServiceRequest)
* code = $cpg-activity#order-service

Instance: mihub-ad-screening-first-reading
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Erstbefundung ohne CAD-Software (§5 Abs.1) durchführen"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Erstbefunder."
* insert StepActivity(first-reading, FirstReading, [["Erstbefundung ohne CAD-Software (§5 Abs.1) durchführen"]], [["First reading without CAD software (section 5 (1))"]], [[Radiologie, Erstbefunder]], [[Radiology, first reader]], Task)

Instance: mihub-ad-screening-first-reading-cad
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Erstbefundung mit CAD-Software (§5 Abs.1) durchführen"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Erstbefunder."
* insert StepActivity(first-reading-cad, FirstReadingCad, [["Erstbefundung mit CAD-Software (§5 Abs.1) durchführen"]], [["First reading with CAD software (section 5 (1))"]], [[Radiologie, Erstbefunder]], [[Radiology, first reader]], Task)

Instance: mihub-ad-screening-order-second-reading
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zweitbefundung anordnen (§5 Abs.2)"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Erstbefunder."
* insert StepActivity(order-second-reading, OrderSecondReading, [["Zweitbefundung anordnen (§5 Abs.2)"]], [["Order the second reading (section 5 (2))"]], [[Radiologie, Erstbefunder]], [[Radiology, first reader]], ServiceRequest)
* code = $cpg-activity#order-service

Instance: mihub-ad-screening-second-reading
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zweitbefundung ohne CAD (§5 Abs.2) durchführen"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Zweitbefunder."
* insert StepActivity(second-reading, SecondReading, [["Zweitbefundung ohne CAD (§5 Abs.2) durchführen"]], [["Second reading without CAD (section 5 (2))"]], [[Radiologie, Zweitbefunder]], [[Radiology, second reader]], Task)

Instance: mihub-ad-screening-second-reading-cad
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zweitbefundung mit CAD-Software (§5 Abs.2) durchführen"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Zweitbefunder."
* insert StepActivity(second-reading-cad, SecondReadingCad, [["Zweitbefundung mit CAD-Software (§5 Abs.2) durchführen"]], [["Second reading with CAD software (section 5 (2))"]], [[Radiologie, Zweitbefunder]], [[Radiology, second reader]], Task)

Instance: mihub-ad-screening-joint-assessment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Gemeinsame Beurteilung vornehmen (§5 Abs.3)"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Erst- und Zweitbefunder."
* insert StepActivity(joint-assessment, JointAssessment, [["Gemeinsame Beurteilung vornehmen (§5 Abs.3)"]], [["Joint assessment (section 5 (3))"]], [[Radiologie, Erst- und Zweitbefunder]], [[Radiology, first and second reader]], Task)

Instance: mihub-ad-screening-recommend-interval
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Empfehlung für (Zeitpunkt der) nächsten Untersuchung abgeben (§5 Abs.3)"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Zweitbefunder."
* insert StepActivity(recommend-interval, RecommendInterval, [["Empfehlung für (Zeitpunkt der) nächsten Untersuchung abgeben (§5 Abs.3)"]], [["Recommend the (time of the) next examination (section 5 (3))"]], [[Radiologie, Zweitbefunder]], [[Radiology, second reader]], Task)

Instance: mihub-ad-screening-initiate-workup
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Klinische Abklärung einleiten"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Zweitbefunder."
* insert StepActivity(initiate-workup, InitiateWorkup, [["Klinische Abklärung einleiten"]], [["Initiate the clinical work-up"]], [[Radiologie, Zweitbefunder]], [[Radiology, second reader]], ServiceRequest)
* code = $cpg-activity#order-service

Instance: mihub-ad-screening-quality-data
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Qualitätsdaten erheben und dokumentieren (§7)"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Erstbefunder."
* insert StepActivity(quality-data, QualityData, [["Qualitätsdaten erheben und dokumentieren (§7)"]], [["Collect and document quality data (section 7)"]], [[Radiologie, Erstbefunder]], [[Radiology, first reader]], Task)

Instance: mihub-ad-screening-send-feedback
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Rückmeldung übermitteln"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Radiologie, Erstbefunder."
* insert StepActivity(send-feedback, SendFeedback, [["Rückmeldung übermitteln"]], [["Transmit the feedback"]], [[Radiologie, Erstbefunder]], [[Radiology, first reader]], CommunicationRequest)
* code = $cpg-activity#send-message

Instance: mihub-ad-screening-discuss-result
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Rückmeldung mit Versichertem besprechen"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(discuss-result, DiscussResult, [["Rückmeldung mit Versichertem besprechen"]], [["Discuss the feedback with the insured person"]], [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine, general practice, internal medicine]], Task)

Instance: mihub-ad-screening-discuss-report
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Befundbericht besprechen und Entscheidung treffen"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Versicherte Person."
* insert StepActivity(discuss-report, DiscussReport, [["Befundbericht besprechen und Entscheidung treffen"]], [["Discuss the report and decide"]], [[Versicherte Person]], [[Insured person]], Task)

Instance: mihub-ad-screening-document
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Termin und Ergebnis dokumentieren"
Description: "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(document, Document, [["Termin und Ergebnis dokumentieren"]], [["Document the appointment and the result"]], [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine, general practice, internal medicine]], Task)
