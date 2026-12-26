// Module screening: workflow of the sub-pathway and one activity per step.
// Steps, branchings, participants and order come from the BPMN model
// lung-cancer-screening-pathway, v0.7.0-rc.3 (CC BY-SA 4.0). Message flows
// between the participants count as order. Inputs and outputs are data
// elements of the catalogue. mappings/catalogue-steps.csv holds its references
// to the model, mappings/step-data-elements.csv the basis of all other entries.
// The direction is a proposal of the AI, see docs/analysis/A4-inputs-and-outputs.md.
// scripts/step-sources.mjs writes the lines with the guidelines and regulations.
// No clinical review yet.
// Two titles hold one section sign instead of two, see SourceLuKrFruehErkV.

Instance: mihub-pd-screening-workflow
InstanceOf: MiHUB_PR_Pathway_WorkflowDefinition
Usage: #definition
Title: "Ablauf der Früherkennung"
Description: "Ablauf des Teilpfads Früherkennung von der Aufforderung oder dem eigenen Interesse bis zum Ende des Screeningzyklus oder zur Überweisung."
* insert PlanMetadata(mihub-pd-screening-workflow, MiHUB_PD_Screening_Workflow, [["Ablauf der Früherkennung"]], [["Sequence of the screening"]], [["Ablauf des Teilpfads Früherkennung von der Aufforderung oder dem eigenen Interesse bis zum Ende des Screeningzyklus oder zur Überweisung."]], [["Sequence of the sub-pathway screening from the invitation or the own interest to the end of the screening cycle or the referral."]])
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* insert BpmnModel(lung-cancer-screening-pathway)
* insert Step(invite, [["Versicherte Person zu LKS auffordern"]], [["Ask the insured person to consider lung cancer screening"]])
* insert Note([["Beginn: Die Praxis hat eine Person mit Risikofaktoren identifiziert. Einmal jährlich."]], [["Start: the practice has identified a person with risk factors. Once a year."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_0o694d5)
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert StartEvent(Event_1uilxb6)
* insert Before(contact-practice)
* insert DataOutput(Screening, screeningInvitation, Communication, [["Hinweis oder Erinnerung zur Früherkennung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_Invitation)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-invite"
* insert Step(contact-practice, [["Arztpraxis kontaktieren"]], [["Contact the medical practice"]])
* insert Note([["Beginn: Die Person hat eine Aufforderung erhalten oder ist aus eigener Initiative interessiert. Einmal jährlich."]], [["Start: the person has received an invitation or is interested on their own initiative. Once a year."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_00yhsqy)
* insert Actor(patient, [[Versicherte / Zu untersuchende Person]], [[Insured person / person to be examined]])
* insert StartEvent(Event_1hd295c)
* insert Before(wait-for-referral)
* insert Before(eligibility)
* insert DataInput(Screening, screeningInvitation, Communication, [["Hinweis oder Erinnerung zur Früherkennung"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_Invitation)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-contact-practice"
* insert Branching(wait-for-referral, exactly-one, [["Warten auf eines von mehreren Ereignissen"]], [["Wait for one of several events"]])
* insert BpmnGateway(lung-cancer-screening-pathway, Gateway_1rf44ls)
* insert Actor(patient, [[Versicherte / Zu untersuchende Person]], [[Insured person / person to be examined]])
* insert Branch(wait-for-referral-received, [["Überweisung und Bericht eingegangen"]], [["Referral and report received"]])
* insert BranchEvent(Event_1hwpffc)
* insert BranchBefore(present-referral)
* insert Branch(wait-for-referral-feedback, [["Rückmeldung erhalten"]], [["Feedback received"]])
* insert BranchNote([["Ende: keine Teilnahme."]], [["End: no participation."]])
* insert BranchEvent(Event_0i87qsx)
* insert Step(eligibility, [["Zulässigkeitsvoraussetzungen prüfen (§2)"]], [["Check the conditions for participation (section 2)"]])
* insert Note([["Sind die Voraussetzungen nicht erfüllt, endet der Ablauf mit einer Rückmeldung an die versicherte Person."]], [["If the conditions are not met, the sequence ends with a message to the insured person."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_0ya2ob0)
* insert SourceLuKrFruehErkV(__2, [[§ 2 Abs. 1]])
* insert SourceKfeRl([[§ 38]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlungen 5.2 und 5.4 bis 5.6]])
* insert ProposedSource
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert Before(conditions-met)
* insert DataOutput(Screening, smokingStatusScreening, Observation, [["Raucherstatus bei Anspruchsprüfung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_Status)
* insert DataOutput(Screening, cigaretteConsumptionPeriod, Observation, [["Konsumabschnitt Zigarettenrauchen"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_ConsumptionPeriod)
* insert DataOutput(Screening, cigarettesPerDayInPeriod, Observation, [["Zigaretten pro Tag je Konsumabschnitt"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_ConsumptionPeriod)
* insert DataOutput(Screening, smokingInterruptionPeriod, Observation, [["Vollständige Rauchunterbrechung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_ConsumptionPeriod)
* insert DataOutput(Screening, creditableSmokingDurationYears, Observation, [["Anrechenbare Rauchdauer (Jahre)"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_SmokingDuration)
* insert DataOutput(Screening, packYearsCalculated, Observation, [["Packungsjahre"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_PackYears)
* insert DataOutput(Screening, otherTobaccoNicotineProductUse, Observation, [["Weitere Tabak- und Nikotinprodukte"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_OtherProduct)
* insert DataOutput(Screening, medicalSuitabilityProfile, Observation, [["Medizinisches Eignungsprofil"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_MedicalSuitability)
* insert DataOutput(Screening, symptomAndLungCancerCareStatus, Observation, [["Symptomfreiheit und kein laufender Behandlungskontext"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_SymptomStatus)
* insert DataOutput(Screening, lastQualifyingChestCtDate, Procedure, [["Datum der letzten geeigneten Thorax-CT"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_PriorChestCt)
* insert DataOutput(Screening, eligibilityCheckResult, Observation, [["Ergebnis der Zulässigkeitsprüfung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_EligibilityResult)
* insert DataOutput(Screening, screeningEpisode, EpisodeOfCare, [["Teilnahme an der Früherkennung (Episode)"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_Episode)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-eligibility"
* insert Branching(conditions-met, exactly-one, [["Voraussetzungen erfüllt?"]], [["Conditions met?"]])
* insert BpmnGateway(lung-cancer-screening-pathway, Gateway_1whuu15)
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert Branch(conditions-met-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(information)
* insert Branch(conditions-met-no, [["Nein"]], [["No"]])
* insert BranchNote([["Ende: Teilnahme nicht möglich."]], [["End: participation not possible."]])
* insert BranchBefore(wait-for-referral-feedback)
* insert Branching(information, all, [["Parallele Zweige"]], [["Parallel branches"]])
* insert BpmnGateway(lung-cancer-screening-pathway, Gateway_1aronx8)
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert UnnamedBranch(information-1)
* insert BranchBefore(counselling)
* insert UnnamedBranch(information-2)
* insert BranchBefore(smoking-cessation)
* insert Step(counselling, [["Aufklärungsgespräch (§2 Abs.1 Nr.4)"]], [["Information consultation (section 2 (1) no. 4)"]])
* insert Note([["Bedingung: Die Voraussetzungen sind erfüllt. Parallel zur Aufklärung über Rauchentwöhnung."]], [["Condition: the conditions for participation are met. In parallel with the information about smoking cessation."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_0e82ewp)
* insert SourceLuKrFruehErkV(__2, [[§ 2 Abs. 1 Satz 1 Nr. 4]])
* insert SourceKfeRl([[§ 40]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlung 5.13]])
* insert ProposedSource
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert Before(participation-wanted)
* insert DataInput(Screening, eligibilityCheckResult, Observation, [["Ergebnis der Zulässigkeitsprüfung"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_EligibilityResult)
* insert DataInput(Screening, symptomAndLungCancerCareStatus, Observation, [["Symptomfreiheit und kein laufender Behandlungskontext"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_SymptomStatus)
* insert DataOutput(Screening, screeningInformationConsultation, Procedure, [["Informationsgespräch (Erstberatung)"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_Information)
* insert DataOutput(Screening, patientInformationLeafletProvided, Procedure, [["Aushändigung der Versicherteninformation"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_Information)
* insert DataOutput(Screening, participationDecision, Observation, [["Teilnahmeentscheidung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_ParticipationDecision)
* insert DataOutput(Screening, screeningDataUseConsent, Consent, [["Einwilligung in zentrale Speicherung, Registerabgleich und Forschung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_DataUseConsent)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-counselling"
* insert Step(smoking-cessation, [["Über Rauchentwöhnungsprogramm aufklären"]], [["Inform about a smoking cessation programme"]])
* insert Note([["Bedingung: Die Voraussetzungen sind erfüllt. Parallel zum Aufklärungsgespräch."]], [["Condition: the conditions for participation are met. In parallel with the information consultation."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_0f2lkuk)
* insert SourceKfeRl([[§ 40]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlungen 4.5 und 5.7]])
* insert ProposedSource
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert Before(participation-wanted)
* insert DataInput(Screening, eligibilityCheckResult, Observation, [["Ergebnis der Zulässigkeitsprüfung"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_EligibilityResult)
* insert DataInput(Screening, symptomAndLungCancerCareStatus, Observation, [["Symptomfreiheit und kein laufender Behandlungskontext"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_SymptomStatus)
* insert DataOutput(Screening, tobaccoCessationOfferScreening, Procedure, [["Information und Angebot zur Tabakentwöhnung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_CessationOffer)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-smoking-cessation"
* insert Branching(participation-wanted, exactly-one, [["Versicherte Person möchte teilnehmen?"]], [["Insured person wants to take part?"]])
* insert BpmnGateway(lung-cancer-screening-pathway, Gateway_17aqk72)
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert Branch(participation-wanted-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(result-consent)
* insert Branch(participation-wanted-no, [["Nein"]], [["No"]])
* insert BranchNote([["Ende: keine Teilnahme (Entscheidung dokumentiert)."]], [["End: no participation (decision documented)."]])
* insert BranchBefore(wait-for-referral-feedback)
* insert Step(result-consent, [["Einwilligung zur Befundübermittlung einholen"]], [["Obtain consent to the transmission of the findings"]])
* insert Note([["Bedingung: Die versicherte Person möchte teilnehmen. Andernfalls endet der Ablauf, und die Entscheidung wird dokumentiert."]], [["Condition: the insured person wants to take part. Otherwise the sequence ends and the decision is documented."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_1w6kqds)
* insert SourceKfeRl([[§ 42 Abs. 2]])
* insert ProposedSource
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert Before(report)
* insert DataInput(Screening, participationDecision, Observation, [["Teilnahmeentscheidung"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_ParticipationDecision)
* insert DataOutput(Screening, resultTransmissionConsentReferrer, Consent, [["Einwilligung in die Befundübermittlung an die Praxis"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_TransmissionConsent)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-result-consent"
* insert Step(report, [["Bericht erstellen (§2 Abs.1 Nr.3)"]], [["Write the report (section 2 (1) no. 3)"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_1npn3bx)
* insert SourceLuKrFruehErkV(__2, [[§ 2 Abs. 1 Satz 1 Nr. 3]])
* insert SourceLuKrFruehErkV(__6, [[§ 6 Abs. 3]])
* insert SourceKfeRl([[§ 39]])
* insert ProposedSource
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert Before(referral)
* insert DataInput(Screening, creditableSmokingDurationYears, Observation, [["Anrechenbare Rauchdauer (Jahre)"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_SmokingDuration)
* insert DataInput(Screening, packYearsCalculated, Observation, [["Packungsjahre"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Smoking_PackYears)
* insert DataInput(Screening, medicalSuitabilityProfile, Observation, [["Medizinisches Eignungsprofil"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_MedicalSuitability)
* insert DataOutput(Screening, eligibilityReport, Composition, [["Bericht der zuweisenden Praxis"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_EligibilityReport)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-report"
* insert Step(referral, [["Überweisung ausstellen"]], [["Issue the referral"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_0pzxtmn)
* insert SourceLuKrFruehErkV(__2, [[§ 2 Abs. 2]])
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert Before(transmit)
* insert DataOutput(Screening, ldctReferral, ServiceRequest, [["Überweisung zur Niedrigdosis-CT"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-referral"
* insert Step(transmit, [["Überweisung und Bericht übermitteln"]], [["Transmit the referral and the report"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_17m122u)
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert Before(wait-for-referral-received)
* insert Before(discuss-result)
* insert DataInput(Screening, ldctReferral, ServiceRequest, [["Überweisung zur Niedrigdosis-CT"]])
* insert DataInput(Screening, eligibilityReport, Composition, [["Bericht der zuweisenden Praxis"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_EligibilityReport)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-transmit"
* insert Step(present-referral, [["Überweisung der Radiologie vorlegen"]], [["Present the referral to radiology"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_16eirv7)
* insert Actor(patient, [[Versicherte / Zu untersuchende Person]], [[Insured person / person to be examined]])
* insert Before(check-report)
* insert Before(discuss-report)
* insert DataInput(Screening, ldctReferral, ServiceRequest, [["Überweisung zur Niedrigdosis-CT"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-present-referral"
* insert Step(check-report, [["Bericht lesen und Zulässigkeit prüfen"]], [["Read the report and check the eligibility"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_1rd4qnc)
* insert SourceLuKrFruehErkV(__3, [[§ 3]])
* insert ProposedSource
* insert SourceKfeRl([[§ 41 Abs. 1]])
* insert ProposedSource
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Before(indication)
* insert DataInput(Screening, ldctReferral, ServiceRequest, [["Überweisung zur Niedrigdosis-CT"]])
* insert DataInput(Screening, eligibilityReport, Composition, [["Bericht der zuweisenden Praxis"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_EligibilityReport)
* insert DataInput(Screening, lastQualifyingChestCtDate, Procedure, [["Datum der letzten geeigneten Thorax-CT"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_PriorChestCt)
* insert DataOutput(Screening, eligibilityCheckResult, Observation, [["Ergebnis der Zulässigkeitsprüfung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_EligibilityResult)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-check-report"
* insert Step(indication, [["Rechtfertigende Indikation stellen und Voruntersuchung prüfen (§3 und 4 Abs.2)"]], [["Establish the justifying indication and check prior examinations (sections 3 and 4 (2))"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_0l9ecr6)
* insert SourceLuKrFruehErkV(__3, [[§ 3]])
* insert SourceLuKrFruehErkV(__4, [[§ 4 Abs. 2]])
* insert SourceKfeRl([[§ 41 Abs. 1]])
* insert ProposedSource
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Before(requirements-met)
* insert DataInput(Screening, lastQualifyingChestCtDate, Procedure, [["Datum der letzten geeigneten Thorax-CT"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_PriorChestCt)
* insert DataInput(Screening, symptomAndLungCancerCareStatus, Observation, [["Symptomfreiheit und kein laufender Behandlungskontext"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_SymptomStatus)
* insert DataOutput(Screening, justifyingIndication, Procedure, [["Rechtfertigende Indikation"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_JustifyingIndication)
* insert DataOutput(Screening, priorScreeningImagesAvailability, ImagingStudy, [["Vorliegen von Voraufnahmen"]])
* insert DataOutput(Screening, screeningExaminationType, Procedure, [["Art der Früherkennungsuntersuchung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-indication"
* insert Branching(requirements-met, exactly-one, [["Anforderungen erfüllt?"]], [["Requirements met?"]])
* insert BpmnGateway(lung-cancer-screening-pathway, Gateway_0ofbhg1)
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Branch(requirements-met-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(ct-consent)
* insert Branch(requirements-met-no, [["Nein"]], [["No"]])
* insert BranchBefore(send-feedback)
* insert Step(ct-consent, [["Aufklärung Niedrigdosis-CT durchführen"]], [["Inform about the low-dose CT"]])
* insert Note([["Bedingung: Die Anforderungen sind erfüllt. Andernfalls folgt die Rückmeldung."]], [["Condition: the requirements are met. Otherwise the feedback follows."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_1uptzny)
* insert SourceKfeRl([[§ 41 Abs. 2]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlung 5.13]])
* insert ProposedSource
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Before(participation-confirmed)
* insert DataInput(Screening, eligibilityCheckResult, Observation, [["Ergebnis der Zulässigkeitsprüfung"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_EligibilityResult)
* insert DataOutput(Screening, ldctInformedConsent, Procedure, [["Aufklärung und Einwilligung in die CT"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_CtConsent)
* insert DataOutput(Screening, screeningDataUseConsent, Consent, [["Einwilligung in zentrale Speicherung, Registerabgleich und Forschung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_DataUseConsent)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-ct-consent"
* insert Branching(participation-confirmed, exactly-one, [["Teilnahme durch Versicherte bestätigt?"]], [["Participation confirmed by the insured person?"]])
* insert BpmnGateway(lung-cancer-screening-pathway, Gateway_0jgpvd3)
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Branch(participation-confirmed-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(ldct)
* insert Branch(participation-confirmed-no, [["Nein"]], [["No"]])
* insert BranchBefore(send-feedback)
* insert Step(ldct, [["Niedrigdosis-CT durchführen (§4, 5)"]], [["Perform the low-dose CT (sections 4 and 5)"]])
* insert Note([["Bedingung: Die versicherte Person bestätigt die Teilnahme. Andernfalls folgt die Rückmeldung. Grundsätzlich alle 12 Monate, nach einem kontrollbedürftigen Befund auch früher. Das Ergebnis soll innerhalb von 14 Tagen übermittelt werden."]], [["Condition: the insured person confirms the participation. Otherwise the feedback follows. As a rule every 12 months, after a finding that needs a control also earlier. The result should be transmitted within 14 days."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_12qrin2)
* insert SourceLuKrFruehErkV(__4, [[§ 4 Abs. 1]])
* insert SourceKfeRl([[§ 38 Abs. 1]])
* insert ProposedSource
* insert SourceKfeRl([[§ 41 Abs. 3]])
* insert ProposedSource
* insert SourceKfeRl([[§ 42 Abs. 2]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlung 5.2]])
* insert ProposedSource
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Before(first-reading)
* insert BeforeWithin(send-feedback, <=, 14, Tage, d)
// Every 12 months, KFE-RL section 38 (1) sentence 1. An earlier control is text.
* action[=].timingTiming.repeat.frequency = 1
* action[=].timingTiming.repeat.period = 12
* action[=].timingTiming.repeat.periodUnit = #mo
// KFE-RL section 42 (2) sentence 1, a target and no hard limit.
* insert DataInput(Screening, ldctInformedConsent, Procedure, [["Aufklärung und Einwilligung in die CT"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_CtConsent)
* insert DataInput(Screening, screeningExaminationType, Procedure, [["Art der Früherkennungsuntersuchung"]])
* insert DataOutput(Screening, ldctExamination, Procedure, [["Niedrigdosis-CT zur Früherkennung"]])
* insert DataOutput(Screening, ctdiVol, ImagingStudy, [["CT-Dosisindex (CTDIvol)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-ldct"
* insert Step(first-reading, [["Erstbefundung ohne CAD-Software (§5 Abs.1) durchführen"]], [["First reading without CAD software (section 5 (1))"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_1tdikdp)
* insert SourceLuKrFruehErkV(__5, [[§ 5 Abs. 1]])
* insert SourceLuKrFruehErkV(__6, [[§ 6 Abs. 1]])
* insert SourceKfeRl([[§ 42 Abs. 1]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlung 5.8]])
* insert ProposedSource
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Before(first-reading-cad)
* insert DataInput(Screening, ldctExamination, Procedure, [["Niedrigdosis-CT zur Früherkennung"]])
* insert DataOutput(Screening, screeningReadingEvent, Procedure, [["Befundungsvorgang"]])
* insert DataOutput(Screening, pulmonaryNoduleFinding, Observation, [["Lungenrundherd (Einzelbefund)"]])
* insert DataOutput(Screening, coronaryArteryCalcification, Observation, [["Koronarkalk (visuelle Einschätzung)"]])
* insert DataOutput(Screening, emphysemaSeverity, Observation, [["Lungenemphysem (Ausdehnung im CT)"]])
* insert DataOutput(Screening, incidentalFinding, Observation, [["Klinisch relevanter Nebenbefund"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-first-reading"
* insert Step(first-reading-cad, [["Erstbefundung mit CAD-Software (§5 Abs.1) durchführen"]], [["First reading with CAD software (section 5 (1))"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_1mvivag)
* insert SourceLuKrFruehErkV(__1, [[§ 1 Abs. 3]])
* insert SourceLuKrFruehErkV(__5, [[§ 5 Abs. 1]])
* insert SourceKfeRl([[§ 42 Abs. 1]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlung 5.8]])
* insert ProposedSource
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Before(finding-needs-action)
* insert DataOutput(Screening, screeningReadingEvent, Procedure, [["Befundungsvorgang"]])
* insert DataOutput(Screening, cadAnalysisReport, ImagingStudy, [["Gespeicherte CAD-Auswertung"]])
* insert DataOutput(Screening, pulmonaryNoduleFinding, Observation, [["Lungenrundherd (Einzelbefund)"]])
* insert DataOutput(Screening, noduleSizeMeasurement, Observation, [["Rundherdgröße"]])
* insert DataOutput(Screening, noduleVolumeDoublingTime, Observation, [["Volumenverdopplungszeit"]])
* insert DataOutput(Screening, lungRadsCategory, Observation, [["Lung-RADS-Kategorie"]])
* insert DataOutput(Screening, readerAssessmentCategory, DiagnosticReport, [["Befundkategorie je Befunder:in"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-first-reading-cad"
* insert Branching(finding-needs-action, exactly-one, [["Kontroll- oder abklärungsbedürftiger Befund?"]], [["Finding that needs a control or a work-up?"]])
* insert BpmnGateway(lung-cancer-screening-pathway, Gateway_0mk0bmb)
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Branch(finding-needs-action-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(order-second-reading)
* insert Branch(finding-needs-action-no, [["Nein"]], [["No"]])
* insert BranchBefore(quality-data)
* insert Step(order-second-reading, [["Zweitbefundung anordnen (§5 Abs.2)"]], [["Order the second reading (section 5 (2))"]])
* insert Note([["Bedingung: Der Erstbefund ist kontroll- oder abklärungsbedürftig. Andernfalls folgen Qualitätsdaten und Rückmeldung."]], [["Condition: the first reading needs a control or a work-up. Otherwise quality data and feedback follow."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_1rsqdi6)
* insert SourceLuKrFruehErkV(__5, [[§ 5 Abs. 2]])
* insert SourceKfeRl([[§ 42 Abs. 1]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlung 5.8]])
* insert ProposedSource
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Before(second-reading)
* insert DataInput(Screening, readerAssessmentCategory, DiagnosticReport, [["Befundkategorie je Befunder:in"]])
* insert DataOutput(Screening, secondReadingRequest, ServiceRequest, [["Veranlassung der Zweitbefundung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-order-second-reading"
* insert Step(second-reading, [["Zweitbefundung ohne CAD (§5 Abs.2) durchführen"]], [["Second reading without CAD (section 5 (2))"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_1ww2vbt)
* insert SourceLuKrFruehErkV(__5, [[§ 5 Abs. 2]])
* insert SourceLuKrFruehErkV(__6, [[§ 6 Abs. 2]])
* insert SourceKfeRl([[§ 42 Abs. 1]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlung 5.8]])
* insert ProposedSource
* insert Actor(practitioner, [[Zweitbefunder (Radiologe)]], [[Second reader (radiologist)]])
* insert Before(second-reading-cad)
* insert DataInput(Screening, ldctExamination, Procedure, [["Niedrigdosis-CT zur Früherkennung"]])
* insert DataInput(Screening, secondReadingRequest, ServiceRequest, [["Veranlassung der Zweitbefundung"]])
* insert DataOutput(Screening, screeningReadingEvent, Procedure, [["Befundungsvorgang"]])
* insert DataOutput(Screening, pulmonaryNoduleFinding, Observation, [["Lungenrundherd (Einzelbefund)"]])
* insert DataOutput(Screening, incidentalFinding, Observation, [["Klinisch relevanter Nebenbefund"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-second-reading"
* insert Step(second-reading-cad, [["Zweitbefundung mit CAD-Software (§5 Abs.2) durchführen"]], [["Second reading with CAD software (section 5 (2))"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_0mx6d87)
* insert SourceLuKrFruehErkV(__5, [[§ 5 Abs. 2]])
* insert SourceKfeRl([[§ 42 Abs. 1]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlung 5.8]])
* insert ProposedSource
* insert Actor(practitioner, [[Zweitbefunder (Radiologe)]], [[Second reader (radiologist)]])
* insert Before(joint-assessment)
* insert DataOutput(Screening, screeningReadingEvent, Procedure, [["Befundungsvorgang"]])
* insert DataOutput(Screening, cadAnalysisReport, ImagingStudy, [["Gespeicherte CAD-Auswertung"]])
* insert DataOutput(Screening, pulmonaryNoduleFinding, Observation, [["Lungenrundherd (Einzelbefund)"]])
* insert DataOutput(Screening, noduleSizeMeasurement, Observation, [["Rundherdgröße"]])
* insert DataOutput(Screening, noduleVolumeDoublingTime, Observation, [["Volumenverdopplungszeit"]])
* insert DataOutput(Screening, lungRadsCategory, Observation, [["Lung-RADS-Kategorie"]])
* insert DataOutput(Screening, readerAssessmentCategory, DiagnosticReport, [["Befundkategorie je Befunder:in"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-second-reading-cad"
* insert Step(joint-assessment, [["Gemeinsame Beurteilung vornehmen (§5 Abs.3)"]], [["Joint assessment (section 5 (3))"]])
* insert Note([["Das Modell enthält die Aufgabe zweimal, je einmal für Erst- und Zweitbefunder."]], [["The model holds this task twice, once for the first and once for the second reader."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_10riunt)
* insert BpmnTask(lung-cancer-screening-pathway, Activity_0gyncma)
* insert SourceLuKrFruehErkV(__1, [[§ 1 Abs. 4 und 5]])
* insert SourceLuKrFruehErkV(__5, [[§ 5 Abs. 3]])
* insert SourceKfeRl([[§ 42 Abs. 1]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlung 5.9]])
* insert ProposedSource
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Actor(practitioner, [[Zweitbefunder (Radiologe)]], [[Second reader (radiologist)]])
* insert Before(finding-category)
* insert DataInput(Screening, readerAssessmentCategory, DiagnosticReport, [["Befundkategorie je Befunder:in"]])
* insert DataOutput(Screening, lungRadsCategory, Observation, [["Lung-RADS-Kategorie"]])
* insert DataOutput(Screening, noduleMalignancyProbability, Observation, [["Malignitätswahrscheinlichkeit des Rundherds"]])
* insert DataOutput(Screening, screeningResultCategory, Observation, [["Abschließendes Ergebnis der Früherkennung"]])
* insert DataOutput(Screening, recommendedManagement, CarePlan, [["Empfehlung zum weiteren Vorgehen"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-joint-assessment"
* insert Branching(finding-category, exactly-one, [["Befundkategorie?"]], [["Category of the finding?"]])
* insert BpmnGateway(lung-cancer-screening-pathway, Gateway_10udrva)
* insert Actor(practitioner, [[Zweitbefunder (Radiologe)]], [[Second reader (radiologist)]])
* insert Branch(finding-category-normal, [["Unauffällig"]], [["No abnormality"]])
* insert BranchBefore(quality-data)
* insert Branch(finding-category-control, [["Kontrollbedürftig"]], [["Needs a control"]])
* insert BranchBefore(recommend-interval)
* insert Branch(finding-category-workup, [["Abklärungsbedürftig"]], [["Needs a work-up"]])
* insert BranchBefore(initiate-workup)
* insert Step(recommend-interval, [["Empfehlung für (Zeitpunkt der) nächsten Untersuchung abgeben (§5 Abs.3)"]], [["Recommend the (time of the) next examination (section 5 (3))"]])
* insert Note([["Bedingung: Der Befund ist kontrollbedürftig."]], [["Condition: the finding needs a control."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_07i9gmj)
* insert SourceLuKrFruehErkV(__5, [[§ 5 Abs. 3]])
* insert SourceKfeRl([[§ 42 Abs. 3]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlung 5.9]])
* insert ProposedSource
* insert Actor(practitioner, [[Zweitbefunder (Radiologe)]], [[Second reader (radiologist)]])
* insert Before(quality-data)
* insert DataInput(Screening, lungRadsCategory, Observation, [["Lung-RADS-Kategorie"]])
* insert DataInput(Screening, screeningResultCategory, Observation, [["Abschließendes Ergebnis der Früherkennung"]])
* insert DataInput(Screening, recommendedManagement, CarePlan, [["Empfehlung zum weiteren Vorgehen"]])
* insert DataOutput(Screening, recommendedControlInterval, CarePlan, [["Empfohlenes Kontrollintervall"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-recommend-interval"
* insert Step(initiate-workup, [["Klinische Abklärung einleiten"]], [["Initiate the clinical work-up"]])
* insert Note([["Bedingung: Der Befund ist abklärungsbedürftig."]], [["Condition: the finding needs a work-up."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_0es6xoa)
* insert SourceKfeRl([[§ 42 Abs. 3]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlungen 5.11 und 5.12]])
* insert ProposedSource
* insert Actor(practitioner, [[Zweitbefunder (Radiologe)]], [[Second reader (radiologist)]])
* insert Before(quality-data)
* insert DataInput(Screening, lungRadsCategory, Observation, [["Lung-RADS-Kategorie"]])
* insert DataInput(Screening, screeningResultCategory, Observation, [["Abschließendes Ergebnis der Früherkennung"]])
* insert DataInput(Screening, recommendedManagement, CarePlan, [["Empfehlung zum weiteren Vorgehen"]])
* insert DataOutput(Screening, abnormalResultDiscussion, Communication, [["Besprechung eines abklärungsbedürftigen Befunds"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_ResultDiscussion)
* insert DataOutput(Screening, clarificationReferral, ServiceRequest, [["Überweisung zur Abklärung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_ClarificationReferral)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-initiate-workup"
* insert Step(quality-data, [["Qualitätsdaten erheben und dokumentieren (§7)"]], [["Collect and document quality data (section 7)"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_14vmlwn)
* insert SourceLuKrFruehErkV(__7, [[§ 7]])
* insert SourceKfeRl([[§ 44]])
* insert ProposedSource
* insert SourceS3Lung([[Empfehlung 5.13]])
* insert ProposedSource
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Before(send-feedback)
* insert DataInput(Screening, ctdiVol, ImagingStudy, [["CT-Dosisindex (CTDIvol)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-quality-data"
* insert Step(send-feedback, [["Rückmeldung übermitteln"]], [["Transmit the feedback"]])
* insert Note([["An die überweisende Praxis nur, wenn die versicherte Person eingewilligt hat."]], [["To the referring practice only if the insured person has given consent."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_12ef5s1)
* insert SourceKfeRl([[§ 42 Abs. 2]])
* insert ProposedSource
* insert Actor(practitioner, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])
* insert Before(discuss-result)
* insert Before(discuss-report)
* insert DataInput(Screening, structuredScreeningReport, DocumentReference, [["Strukturierter Befundbericht"]])
* insert DataInput(Screening, incidentalFinding, Observation, [["Klinisch relevanter Nebenbefund"]])
* insert DataOutput(Screening, resultCommunicationToPatient, Communication, [["Übermittlung des Befundberichts"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Screening_ResultCommunication)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-send-feedback"
* insert Step(discuss-result, [["Rückmeldung mit Versichertem besprechen"]], [["Discuss the feedback with the insured person"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_1ta6sej)
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert Before(document)
* insert SendsTo(discuss-report)
* insert DataInput(Screening, resultCommunicationToPatient, Communication, [["Übermittlung des Befundberichts"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_ResultCommunication)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-discuss-result"
* insert Step(discuss-report, [["Befundbericht besprechen und Entscheidung treffen"]], [["Discuss the report and decide"]])
* insert Note([["Danach endet der Screeningzyklus, oder die Person geht der Überweisung zur weiteren Behandlung nach."]], [["After this the screening cycle ends, or the person follows the referral to further treatment."]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_0io1wvp)
* insert Actor(patient, [[Versicherte / Zu untersuchende Person]], [[Insured person / person to be examined]])
* insert Before(continue-treatment)
* insert DataInput(Screening, resultCommunicationToPatient, Communication, [["Übermittlung des Befundberichts"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Screening_ResultCommunication)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-discuss-report"
* insert Branching(continue-treatment, exactly-one, [["Behandlung fortsetzen?"]], [["Continue the treatment?"]])
* insert BpmnGateway(lung-cancer-screening-pathway, Gateway_1dj77wn)
* insert Actor(patient, [[Versicherte / Zu untersuchende Person]], [[Insured person / person to be examined]])
* insert Branch(continue-treatment-yes, [["Ja"]], [["Yes"]])
* insert BranchNote([["Ende: Überweisung zur weiteren Behandlung wird nachgegangen."]], [["End: the person follows the referral to further treatment."]])
* insert Branch(continue-treatment-no, [["Nein"]], [["No"]])
* insert BranchNote([["Ende: Screeningzyklus beendet (ggf. nach 12 Monaten wiederholen)."]], [["End: screening cycle ended (repeat after 12 months if applicable)."]])
* insert Step(document, [["Termin und Ergebnis dokumentieren"]], [["Document the appointment and the result"]])
* insert BpmnTask(lung-cancer-screening-pathway, Activity_0ben6cb)
* insert Actor(practitioner, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-document"

Instance: mihub-ad-screening-invite
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Versicherte Person zu LKS auffordern"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(screening, Screening, invite, Invite, [["Versicherte Person zu LKS auffordern"]], [["Ask the insured person to consider lung cancer screening"]], Früherkennung, screening, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])

Instance: mihub-ad-screening-contact-practice
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Arztpraxis kontaktieren"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Versicherte / Zu untersuchende Person."
* insert StepActivity(screening, Screening, contact-practice, ContactPractice, [["Arztpraxis kontaktieren"]], [["Contact the medical practice"]], Früherkennung, screening, [[Versicherte / Zu untersuchende Person]], [[Insured person / person to be examined]])

Instance: mihub-ad-screening-eligibility
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zulässigkeitsvoraussetzungen prüfen (§2)"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(screening, Screening, eligibility, Eligibility, [["Zulässigkeitsvoraussetzungen prüfen (§2)"]], [["Check the conditions for participation (section 2)"]], Früherkennung, screening, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert CollectWith(mihub-qst-screening-eligibility, "Erhebungsbogen")

Instance: mihub-ad-screening-counselling
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Aufklärungsgespräch (§2 Abs.1 Nr.4)"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(screening, Screening, counselling, Counselling, [["Aufklärungsgespräch (§2 Abs.1 Nr.4)"]], [["Information consultation (section 2 (1) no. 4)"]], Früherkennung, screening, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert CollectWith(mihub-qst-screening-eligibility, "Erhebungsbogen")

Instance: mihub-ad-screening-smoking-cessation
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Über Rauchentwöhnungsprogramm aufklären"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(screening, Screening, smoking-cessation, SmokingCessation, [["Über Rauchentwöhnungsprogramm aufklären"]], [["Inform about a smoking cessation programme"]], Früherkennung, screening, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert CollectWith(mihub-qst-screening-eligibility, "Erhebungsbogen")

Instance: mihub-ad-screening-result-consent
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Einwilligung zur Befundübermittlung einholen"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(screening, Screening, result-consent, ResultConsent, [["Einwilligung zur Befundübermittlung einholen"]], [["Obtain consent to the transmission of the findings"]], Früherkennung, screening, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
* insert CollectWith(mihub-qst-screening-eligibility, "Erhebungsbogen")

Instance: mihub-ad-screening-report
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Bericht erstellen (§2 Abs.1 Nr.3)"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(screening, Screening, report, Report, [["Bericht erstellen (§2 Abs.1 Nr.3)"]], [["Write the report (section 2 (1) no. 3)"]], Früherkennung, screening, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])

Instance: mihub-ad-screening-referral
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Überweisung ausstellen"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(screening, Screening, referral, Referral, [["Überweisung ausstellen"]], [["Issue the referral"]], Früherkennung, screening, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])

Instance: mihub-ad-screening-transmit
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Überweisung und Bericht übermitteln"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(screening, Screening, transmit, Transmit, [["Überweisung und Bericht übermitteln"]], [["Transmit the referral and the report"]], Früherkennung, screening, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])

Instance: mihub-ad-screening-present-referral
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Überweisung der Radiologie vorlegen"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Versicherte / Zu untersuchende Person."
* insert StepActivity(screening, Screening, present-referral, PresentReferral, [["Überweisung der Radiologie vorlegen"]], [["Present the referral to radiology"]], Früherkennung, screening, [[Versicherte / Zu untersuchende Person]], [[Insured person / person to be examined]])

Instance: mihub-ad-screening-check-report
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Bericht lesen und Zulässigkeit prüfen"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Erstbefunder (Radiologe)."
* insert StepActivity(screening, Screening, check-report, CheckReport, [["Bericht lesen und Zulässigkeit prüfen"]], [["Read the report and check the eligibility"]], Früherkennung, screening, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])

Instance: mihub-ad-screening-indication
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Rechtfertigende Indikation stellen und Voruntersuchung prüfen (§3 und 4 Abs.2)"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Erstbefunder (Radiologe)."
* insert StepActivity(screening, Screening, indication, Indication, [["Rechtfertigende Indikation stellen und Voruntersuchung prüfen (§3 und 4 Abs.2)"]], [["Establish the justifying indication and check prior examinations (sections 3 and 4 (2))"]], Früherkennung, screening, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])

Instance: mihub-ad-screening-ct-consent
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Aufklärung Niedrigdosis-CT durchführen"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Erstbefunder (Radiologe)."
* insert StepActivity(screening, Screening, ct-consent, CtConsent, [["Aufklärung Niedrigdosis-CT durchführen"]], [["Inform about the low-dose CT"]], Früherkennung, screening, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])

Instance: mihub-ad-screening-ldct
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Niedrigdosis-CT durchführen (§4, 5)"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Erstbefunder (Radiologe)."
* insert StepActivity(screening, Screening, ldct, Ldct, [["Niedrigdosis-CT durchführen (§4, 5)"]], [["Perform the low-dose CT (sections 4 and 5)"]], Früherkennung, screening, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])

Instance: mihub-ad-screening-first-reading
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Erstbefundung ohne CAD-Software (§5 Abs.1) durchführen"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Erstbefunder (Radiologe)."
* insert StepActivity(screening, Screening, first-reading, FirstReading, [["Erstbefundung ohne CAD-Software (§5 Abs.1) durchführen"]], [["First reading without CAD software (section 5 (1))"]], Früherkennung, screening, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])

Instance: mihub-ad-screening-first-reading-cad
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Erstbefundung mit CAD-Software (§5 Abs.1) durchführen"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Erstbefunder (Radiologe)."
* insert StepActivity(screening, Screening, first-reading-cad, FirstReadingCad, [["Erstbefundung mit CAD-Software (§5 Abs.1) durchführen"]], [["First reading with CAD software (section 5 (1))"]], Früherkennung, screening, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])

Instance: mihub-ad-screening-order-second-reading
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zweitbefundung anordnen (§5 Abs.2)"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Erstbefunder (Radiologe)."
* insert StepActivity(screening, Screening, order-second-reading, OrderSecondReading, [["Zweitbefundung anordnen (§5 Abs.2)"]], [["Order the second reading (section 5 (2))"]], Früherkennung, screening, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])

Instance: mihub-ad-screening-second-reading
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zweitbefundung ohne CAD (§5 Abs.2) durchführen"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Zweitbefunder (Radiologe)."
* insert StepActivity(screening, Screening, second-reading, SecondReading, [["Zweitbefundung ohne CAD (§5 Abs.2) durchführen"]], [["Second reading without CAD (section 5 (2))"]], Früherkennung, screening, [[Zweitbefunder (Radiologe)]], [[Second reader (radiologist)]])

Instance: mihub-ad-screening-second-reading-cad
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zweitbefundung mit CAD-Software (§5 Abs.2) durchführen"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Zweitbefunder (Radiologe)."
* insert StepActivity(screening, Screening, second-reading-cad, SecondReadingCad, [["Zweitbefundung mit CAD-Software (§5 Abs.2) durchführen"]], [["Second reading with CAD software (section 5 (2))"]], Früherkennung, screening, [[Zweitbefunder (Radiologe)]], [[Second reader (radiologist)]])

Instance: mihub-ad-screening-joint-assessment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Gemeinsame Beurteilung vornehmen (§5 Abs.3)"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Erstbefunder (Radiologe) und Zweitbefunder (Radiologe)."
* insert StepActivity(screening, Screening, joint-assessment, JointAssessment, [["Gemeinsame Beurteilung vornehmen (§5 Abs.3)"]], [["Joint assessment (section 5 (3))"]], Früherkennung, screening, [[Erstbefunder (Radiologe) und Zweitbefunder (Radiologe)]], [[First reader (radiologist) and Second reader (radiologist)]])

Instance: mihub-ad-screening-recommend-interval
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Empfehlung für (Zeitpunkt der) nächsten Untersuchung abgeben (§5 Abs.3)"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Zweitbefunder (Radiologe)."
* insert StepActivity(screening, Screening, recommend-interval, RecommendInterval, [["Empfehlung für (Zeitpunkt der) nächsten Untersuchung abgeben (§5 Abs.3)"]], [["Recommend the (time of the) next examination (section 5 (3))"]], Früherkennung, screening, [[Zweitbefunder (Radiologe)]], [[Second reader (radiologist)]])

Instance: mihub-ad-screening-initiate-workup
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Klinische Abklärung einleiten"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Zweitbefunder (Radiologe)."
* insert StepActivity(screening, Screening, initiate-workup, InitiateWorkup, [["Klinische Abklärung einleiten"]], [["Initiate the clinical work-up"]], Früherkennung, screening, [[Zweitbefunder (Radiologe)]], [[Second reader (radiologist)]])

Instance: mihub-ad-screening-quality-data
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Qualitätsdaten erheben und dokumentieren (§7)"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Erstbefunder (Radiologe)."
* insert StepActivity(screening, Screening, quality-data, QualityData, [["Qualitätsdaten erheben und dokumentieren (§7)"]], [["Collect and document quality data (section 7)"]], Früherkennung, screening, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])

Instance: mihub-ad-screening-send-feedback
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Rückmeldung übermitteln"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Erstbefunder (Radiologe)."
* insert StepActivity(screening, Screening, send-feedback, SendFeedback, [["Rückmeldung übermitteln"]], [["Transmit the feedback"]], Früherkennung, screening, [[Erstbefunder (Radiologe)]], [[First reader (radiologist)]])

Instance: mihub-ad-screening-discuss-result
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Rückmeldung mit Versichertem besprechen"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(screening, Screening, discuss-result, DiscussResult, [["Rückmeldung mit Versichertem besprechen"]], [["Discuss the feedback with the insured person"]], Früherkennung, screening, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])

Instance: mihub-ad-screening-discuss-report
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Befundbericht besprechen und Entscheidung treffen"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Versicherte / Zu untersuchende Person."
* insert StepActivity(screening, Screening, discuss-report, DiscussReport, [["Befundbericht besprechen und Entscheidung treffen"]], [["Discuss the report and decide"]], Früherkennung, screening, [[Versicherte / Zu untersuchende Person]], [[Insured person / person to be examined]])

Instance: mihub-ad-screening-document
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Termin und Ergebnis dokumentieren"
Description: "Aktivität im Teilpfad Früherkennung. Ausführend im BPMN-Modell: Arbeitsmedizin / Allgemeinmedizin / Innere Medizin."
* insert StepActivity(screening, Screening, document, Document, [["Termin und Ergebnis dokumentieren"]], [["Document the appointment and the result"]], Früherkennung, screening, [[Arbeitsmedizin / Allgemeinmedizin / Innere Medizin]], [[Occupational medicine / general practice / internal medicine]])
