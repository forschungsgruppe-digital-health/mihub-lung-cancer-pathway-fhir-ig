// Module screening: data from the first notice to the referral after the screening.
// Draft. Definitions, cardinalities and target resources follow the catalogue of
// data elements, see docs/source-versions.md. The data of the examination, the
// findings and the recommendation wait for the imaging module 2027.0.0 of the MII.
// The smoking history has profiles in the module smoking.
// No profile of ISiK 6.0.0 is the parent: ISiKLebensZustand demands a LOINC code
// that the catalogue leaves open, ISiKProzedur a code of SNOMED CT or OPS.

Profile: MiHUB_PR_Screening_Invitation
Parent: Communication
Id: mihub-pr-screening-invitation
Title: "Hinweis oder Erinnerung zur Früherkennung"
Description: "Freiwillige Mitteilung, mit der eine Praxis oder Radiologie eine Person auf die Früherkennung hinweist oder an eine fällige Untersuchung erinnert."
* insert DraftArtifact([["Notice or reminder about the screening"]], [["Voluntary message with which a practice or radiology points out the screening to a person or reminds them of an examination that is due."]])
* insert ScreeningCommunication(screeningInvitation)
* recipient only Reference(Patient)
* reasonCode MS
* reasonCode from MiHUB_VS_Screening_InvitationReason (extensible)
* reasonCode ^short = "Anlass der Mitteilung"
* insert Translation(reasonCode ^short, en, "Reason for the message")

// 228487000 "Total time smoked" is an approximation according to the catalogue.
// It means the time really smoked. The creditable duration also counts short
// interruptions. That is why the method is mandatory. The code was checked on
// 2026-12-25 as an active member of the Global Patient Set release of 2025-07-01.
Profile: MiHUB_PR_Screening_SmokingDuration
Parent: Observation
Id: mihub-pr-screening-smoking-duration
Title: "Anrechenbare Rauchdauer"
Description: "Dauer des Zigarettenrauchens in Jahren nach der Zählregel der Lungenkrebs-Früherkennungs-Verordnung."
* insert DraftArtifact([["Creditable smoking duration"]], [["Duration of cigarette smoking in years according to the counting rule of the regulation on lung cancer screening."]])
* insert SnomedLicense
* status MS
* category 1..* MS
* category = http://terminology.hl7.org/CodeSystem/observation-category#social-history
* code MS
* code = $sct#228487000
* subject 1..1 MS
* subject only Reference(Patient)
* effective[x] 1..1 MS
* effective[x] only dateTime
* effective[x] ^short = "Stichtag der Berechnung"
* insert Translation(effective[x] ^short, en, "Reference date of the calculation")
* performer MS
* performer only Reference(Patient or Practitioner or PractitionerRole or Organization)
* value[x] 1..1 MS
* value[x] only Quantity
* valueQuantity.value 1..1 MS
* valueQuantity.system 1..1
* valueQuantity.system = $ucum
* valueQuantity.code 1..1
* valueQuantity.code = #a
* method 1..1 MS
* method.text 1..1 MS
* method.text ^short = "Zählregel, nach der die Dauer berechnet ist"
* insert Translation(method.text ^short, en, "Rule by which the duration was calculated")
* derivedFrom MS
* derivedFrom only Reference(MiHUB_PR_Smoking_ConsumptionPeriod or QuestionnaireResponse)

Profile: MiHUB_PR_Screening_SymptomStatus
Parent: Observation
Id: mihub-pr-screening-symptom-status
Title: "Symptomfreiheit und kein laufender Behandlungskontext"
Description: "Angabe, ob die Person keine Symptome von Lungenkrebs hat und nicht wegen Lungenkrebs behandelt oder nachbehandelt wird."
* insert DraftArtifact([["No symptoms and no ongoing care because of lung cancer"]], [["States whether the person has no symptoms of lung cancer and is not in treatment or aftercare because of it."]])
* insert ScreeningObservation(symptomAndLungCancerCareStatus, MiHUB_VS_Screening_SymptomStatus, required)

Profile: MiHUB_PR_Screening_MedicalSuitability
Parent: Observation
Id: mihub-pr-screening-medical-suitability
Title: "Medizinisches Eignungsprofil"
Description: "Ärztliche Beurteilung, ob die Person gesundheitlich für die Früherkennung und für eine mögliche Behandlung von Lungenkrebs geeignet ist. Die zugrunde liegenden Befunde stehen in derivedFrom oder als Text in note."
* insert DraftArtifact([["Medical suitability profile"]], [["Assessment by a physician whether the person is medically suitable for the screening and for a possible treatment of lung cancer. The findings behind it are in derivedFrom or as text in note."]])
* insert ScreeningObservation(medicalSuitabilityProfile, MiHUB_VS_Screening_MedicalSuitability, extensible)
* note MS

// The catalogue names LOINC 24627-2 as a code of the CT. FHIR has no element for the
// quality of the scan. The definition of the profile says that only a suitable scan
// is recorded.
Profile: MiHUB_PR_Screening_PriorChestCt
Parent: Procedure
Id: mihub-pr-screening-prior-chest-ct
Title: "Letzte geeignete CT der Lunge"
Description: "Jüngste frühere CT der Lunge, deren Qualität für die Beurteilung auf Lungenkrebs ausreicht, gleich aus welchem Anlass. Von ihrem Datum hängt ab, wann die nächste Früherkennungsuntersuchung zulässig ist."
* insert DraftArtifact([["Last suitable CT of the lung"]], [["Most recent earlier CT of the lung with a quality that is sufficient to assess it for lung cancer, whatever the reason for it. Its date decides when the next screening examination is permitted."]])
* insert LoincLicense
* status MS
* status = #completed
* code 1..1 MS
* code = $loinc#24627-2
* subject 1..1 MS
* subject only Reference(Patient)
* performed[x] 1..1 MS
* performed[x] only dateTime
* performed[x] ^short = "Datum der CT. Der Monat genügt, wenn der Tag nicht bekannt ist"
* insert Translation(performed[x] ^short, en, "Date of the CT. The month is enough if the day is not known")
* asserter MS
* asserter ^short = "Quelle der Angabe, zum Beispiel die Person selbst"
* insert Translation(asserter ^short, en, [["Source of the statement, for example the person"]])
* reasonCode MS
* reasonCode ^short = "Anlass der CT, zum Beispiel Früherkennung"
* insert Translation(reasonCode ^short, en, [["Reason for the CT, for example the screening"]])
* report MS
* report ^short = "Befund der CT, soweit er vorliegt"
* insert Translation(report ^short, en, [["Report of the CT, if available"]])

// One Observation per check. The practice and the first reader check one after the
// other. Each states its own result, so neither overwrites the other.
Profile: MiHUB_PR_Screening_EligibilityResult
Parent: Observation
Id: mihub-pr-screening-eligibility-result
Title: "Ergebnis der Zulässigkeitsprüfung"
Description: "Ergebnis der Prüfung, ob alle Voraussetzungen für die Früherkennungsuntersuchung erfüllt sind, insgesamt und je Voraussetzung. Praxis und Radiologie halten ihr Ergebnis getrennt fest."
* insert DraftArtifact([["Result of the eligibility check"]], [["Result of the check whether all requirements for the screening examination are met, in total and for each requirement. The practice and radiology each state their own result."]])
* insert ScreeningObservation(eligibilityCheckResult, MiHUB_VS_Screening_EligibilityResult, extensible)
* component MS
* component ^short = "Ergebnis je Voraussetzung"
* insert Translation(component ^short, en, "Result for each requirement")
* component.code MS
// Extensible: statutory health insurance is a further requirement for the payment.
* component.code from MiHUB_VS_Screening_EligibilityCriterion (extensible)
* component.value[x] 1..1 MS
* component.value[x] only CodeableConcept
* component.valueCodeableConcept from MiHUB_VS_Screening_EligibilityResult (extensible)
* obeys mihub-eligibility-1

Invariant: mihub-eligibility-1
Description: "Das Gesamtergebnis ist nur dann „erfüllt“, wenn jede angegebene Voraussetzung erfüllt ist."
* insert Translation(human, en, [["The overall result is met only when every stated requirement is met."]])
* severity = #error
* expression = "value.ofType(CodeableConcept).coding.where(system = 'https://mihub.digital/fhir/lung-cancer-pathway/CodeSystem/mihub-cs-screening-eligibility-result' and code = 'criteria-met').exists() implies component.all(value.ofType(CodeableConcept).coding.where(system = 'https://mihub.digital/fhir/lung-cancer-pathway/CodeSystem/mihub-cs-screening-eligibility-result' and code = 'criteria-met').exists())"

// FHIR R4 has no element for the reason of the end. workflow-statusReason of HL7 fits,
// so the guide needs no extension of its own. SUSHI and the publisher load the
// package of these extensions for every guide, see docs/source-versions.md.
Profile: MiHUB_PR_Screening_Episode
Parent: EpisodeOfCare
Id: mihub-pr-screening-episode
Title: "Teilnahme an der Früherkennung"
Description: "Alle Untersuchungsrunden einer Person in der Früherkennung mit Beginn, Ende und Status. Nimmt die Person nach einem Ende wieder teil, beginnt ein neuer Eintrag."
* insert DraftArtifact([["Participation in the screening"]], [["All examination rounds of a person in the screening with start, end and status. When the person takes part again after an end, a new entry starts."]])
* extension contains http://hl7.org/fhir/StructureDefinition/workflow-statusReason named statusReason 0..1 MS
* extension[statusReason] ^short = "Grund für das Ende der Teilnahme"
* insert Translation(extension[statusReason] ^short, en, "Reason for the end of the participation")
* extension[statusReason].value[x] from MiHUB_VS_Screening_EpisodeEndReason (extensible)
* status MS
* status from MiHUB_VS_Screening_EpisodeStatus (required)
* statusHistory MS
* type 1..* MS
* type = MiHUB_CS_Screening_DataElement#screeningEpisode
* patient MS
* period 1..1 MS
* period.start 1..1 MS
* period.end MS
* obeys mihub-episode-1

Invariant: mihub-episode-1
Description: "Eine beendete Teilnahme hat ein Enddatum."
* insert Translation(human, en, [["A participation that has ended has an end date."]])
* severity = #error
* expression = "status = 'finished' implies period.end.exists()"

Profile: MiHUB_PR_Screening_ParticipationDecision
Parent: Observation
Id: mihub-pr-screening-participation-decision
Title: "Teilnahmeentscheidung"
Description: "Entscheidung der Person nach der Information, ob sie an der Lungenkrebs-Früherkennung teilnehmen möchte. Eine geänderte Entscheidung ist ein neuer Eintrag."
* insert DraftArtifact([["Decision on participation"]], [["Decision of the person after the information whether to take part in the lung cancer screening. A changed decision is a new entry."]])
* insert ScreeningObservation(participationDecision, MiHUB_VS_Screening_ParticipationDecision, extensible)

Profile: MiHUB_PR_Screening_Information
Parent: Procedure
Id: mihub-pr-screening-information
Title: "Information vor der Früherkennung"
Description: "Informationsgespräch oder Aushändigung der Versicherteninformation vor der Früherkennung. Beides ist Voraussetzung der Untersuchung und je ein eigener Eintrag."
* insert DraftArtifact([["Information before the screening"]], [["Information consultation or handover of the information for insured persons before the screening. Both are requirements of the examination and an entry of their own."]])
* insert ScreeningProcedure
* code from MiHUB_VS_Screening_InformationType (required)

// 225323000 "Smoking cessation education" covers the information and not the
// offer. It is an additional code of the example. The code was checked on
// 2026-12-25 as an active member of the Global Patient Set release of 2025-07-01.
Profile: MiHUB_PR_Screening_CessationOffer
Parent: Procedure
Id: mihub-pr-screening-cessation-offer
Title: "Tabakentwöhnung: Information und Angebot"
Description: "Information der Person über die Möglichkeiten der Tabakentwöhnung oder ihre Reaktion auf ein Angebot. Information und Reaktion sind je ein eigener Eintrag."
* insert DraftArtifact([["Tobacco cessation: information and offer"]], [["Information of the person about the options of tobacco cessation or the response to an offer. Information and response are an entry of their own."]])
* insert ScreeningProcedure
* code = MiHUB_CS_Screening_DataElement#tobaccoCessationOfferScreening
* outcome 1..1 MS
* outcome from MiHUB_VS_Screening_CessationOffer (extensible)

Profile: MiHUB_PR_Screening_TransmissionConsent
Parent: Consent
Id: mihub-pr-screening-transmission-consent
Title: "Einwilligung in die Befundübermittlung an die Praxis"
Description: "Einwilligung der Person, dass die Radiologie den Befundbericht auch an die berichtende Praxis schickt. Erteilt ist permit, verweigert ist deny, widerrufen ist der Status inactive."
* insert DraftArtifact([["Consent to the transmission of the findings to the practice"]], [["Consent of the person that radiology also sends the report of the findings to the reporting practice. Given is permit, refused is deny, withdrawn is the status inactive."]])
* insert LoincLicense
* insert ScreeningConsent
* scope = http://terminology.hl7.org/CodeSystem/consentscope#patient-privacy
* category = $loinc#64292-6
* provision.actor 1..1 MS
* provision.actor ^short = "Praxis, die den Befundbericht erhält"
* insert Translation(provision.actor ^short, en, "Practice that receives the report of the findings")
* provision.actor.role = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#IRCP
* provision.actor.reference only Reference(Practitioner or PractitionerRole or Organization)

// The catalogue asks for one Consent per purpose. Legal basis, text and receiving
// body are open, so the profile leaves them open too.
Profile: MiHUB_PR_Screening_DataUseConsent
Parent: Consent
Id: mihub-pr-screening-data-use-consent
Title: "Einwilligung in die weitere Nutzung der Daten"
Description: "Freiwillige Einwilligung der Person, dass ihre Daten aus der Früherkennung über die eigene Versorgung hinaus genutzt werden. Zentrale Speicherung, Abgleich mit Registern und Forschung haben je einen eigenen Eintrag. Erteilt ist permit, verweigert ist deny, widerrufen ist der Status inactive."
* insert DraftArtifact([["Consent to the further use of the data"]], [["Voluntary consent of the person that their data from the screening are used beyond their own care. Central storage, comparison with registries and research have an entry of their own each. Given is permit, refused is deny, withdrawn is the status inactive."]])
* insert LoincLicense
* insert ScreeningConsent
* scope MS
* scope ^short = "research für die Forschung, sonst patient-privacy"
* insert Translation(scope ^short, en, [["research for research, otherwise patient-privacy"]])
* category = $loinc#59284-0
* policy.uri ^short = "Adresse der Fassung des Einwilligungstextes"
* insert Translation(policy.uri ^short, en, "Address of the version of the consent text")
* provision.purpose 1..1 MS
* provision.purpose from MiHUB_VS_Screening_DataUsePurpose (extensible)

// LOINC 75492-9 is the international counterpart that the catalogue names. None of
// the codes of KDL and LOINC fits exactly. The choice of a KDL code is open (issue
// I5 of eligibilityReport), so the type stays open for further codes.
Profile: MiHUB_PR_Screening_EligibilityReport
Parent: Composition
Id: mihub-pr-screening-eligibility-report
Title: "Bericht der zuweisenden Praxis"
Description: "Ärztlicher Bericht vor der Früherkennung mit Zigarettenkonsum, medizinischem Eignungsprofil und Bestätigung der Information (LuKrFrühErkV, § 2 Abs. 1 Satz 1 Nr. 3 und KFE-RL, Paragrafen 39 und 40)."
* insert DraftArtifact([["Report of the referring practice"]], [["Medical report before the screening with cigarette consumption, medical suitability profile and confirmation of the information (LuKrFrühErkV section 2 (1) sentence 1 no. 3 and KFE-RL sections 39 and 40)."]])
* insert LoincLicense
* status MS
* type MS
* type = $loinc#75492-9
* subject 1..1 MS
* subject only Reference(Patient)
* date MS
* author MS
* author only Reference(Practitioner or PractitionerRole or Organization)
* title MS
* section 3..* MS
* section ^slicing.discriminator.type = #pattern
* section ^slicing.discriminator.path = "code"
* section ^slicing.rules = #open
* section contains smoking 1..1 MS and suitability 1..1 MS and information 1..1 MS and qualification 0..1 MS
* section[smoking]
  * insert ReportSection(smoking)
* section[smoking].entry 1..*
* section[smoking].entry only Reference(MiHUB_PR_Screening_SmokingDuration or MiHUB_PR_Smoking_PackYears or MiHUB_PR_Smoking_Status or MiHUB_PR_Smoking_ConsumptionPeriod)
* section[suitability]
  * insert ReportSection(suitability)
* section[suitability].entry 1..*
* section[suitability].entry only Reference(MiHUB_PR_Screening_MedicalSuitability or MiHUB_PR_Screening_SymptomStatus or Condition or Observation)
* section[information]
  * insert ReportSection(information)
* section[information].entry 1..*
* section[information].entry only Reference(MiHUB_PR_Screening_Information or MiHUB_PR_Screening_CessationOffer)
* section[qualification]
  * insert ReportSection(qualification)

// The catalogue has no standard code for the justifying indication. The procedure
// profile of the MII demands a code of SNOMED CT or OPS, so the parent is Procedure.
Profile: MiHUB_PR_Screening_JustifyingIndication
Parent: Procedure
Id: mihub-pr-screening-justifying-indication
Title: "Rechtfertigende Indikation"
Description: "Entscheidung der erstbefundenden Ärzt:in vor jeder Niedrigdosis-CT, ob der gesundheitliche Nutzen das Strahlenrisiko überwiegt (LuKrFrühErkV, § 3 Nr. 2)."
* insert DraftArtifact([["Justifying indication"]], [["Decision of the first reader before every low-dose CT whether the health benefit outweighs the radiation risk (LuKrFrühErkV section 3 no. 2)."]])
* insert ScreeningProcedure
* code = MiHUB_CS_Screening_DataElement#justifyingIndication
* partOf MS
* partOf ^short = "Niedrigdosis-CT, für die die Indikation gilt"
* insert Translation(partOf ^short, en, "Low-dose CT that the indication applies to")
* performed[x] ^short = "Zeitpunkt der Entscheidung"
* insert Translation(performed[x] ^short, en, "Time of the decision")
* performer.actor only Reference(Practitioner or PractitionerRole)
* outcome 1..1 MS
* outcome from MiHUB_VS_Screening_JustifyingIndication (extensible)

// Procedure is the main target of the catalogue. Whether a Consent replaces or
// completes it is open (issue I1 of ldctInformedConsent). A Procedure has one time.
// The time of the consent is in the signed document.
Profile: MiHUB_PR_Screening_CtConsent
Parent: Procedure
Id: mihub-pr-screening-ct-consent
Title: "Aufklärung und Einwilligung in die Niedrigdosis-CT"
Description: "Aufklärung der Person durch die Radiologie mit ihrer Entscheidung über die Untersuchung. Ein Widerruf ist ein neuer Eintrag. Je Untersuchung gilt der jüngste Eintrag."
* insert DraftArtifact([["Information and consent on the low-dose CT"]], [["Information of the person by radiology with their decision on the examination. A withdrawal is a new entry. The most recent entry per examination applies."]])
* insert ScreeningProcedure
* code = MiHUB_CS_Screening_DataElement#ldctInformedConsent
* performed[x] ^short = "Zeitpunkt der Aufklärung oder des Widerrufs"
* insert Translation(performed[x] ^short, en, "Time of the information or of the withdrawal")
* performer.actor only Reference(Practitioner or PractitionerRole)
* outcome 1..1 MS
* outcome from MiHUB_VS_Screening_CtConsent (extensible)
* report MS
* report only Reference(DocumentReference)
* report ^short = "Unterschriebene Unterlagen"
* insert Translation(report ^short, en, "Signed documents")

Profile: MiHUB_PR_Screening_ResultCommunication
Parent: Communication
Id: mihub-pr-screening-result-communication
Title: "Übermittlung des Befundberichts"
Description: "Übermittlung des strukturierten Befundberichts an die Person oder, mit ihrer Einwilligung, an die berichtende Praxis. Je Empfänger gibt es einen Eintrag. Der Zeitpunkt zeigt, ob die Frist von 14 Tagen nach der Aufnahme eingehalten ist."
* insert DraftArtifact([["Transmission of the report of the findings"]], [["Transmission of the structured report of the findings to the person or, with their consent, to the reporting practice. There is one entry per recipient. The time shows whether the limit of 14 days after the scan was met."]])
* insert ScreeningCommunication(resultCommunicationToPatient)
* about MS
* about ^short = "Niedrigdosis-CT, über die der Bericht geht"
* insert Translation(about ^short, en, "Low-dose CT that the report is about")
* sent ^short = "Zeitpunkt der Übermittlung, nicht der Freigabe des Berichts"
* insert Translation(sent ^short, en, [["Time of the transmission, not of the release of the report"]])
* recipient 1..1
* recipient only Reference(Patient or Practitioner or PractitionerRole or Organization)
* payload 1..* MS
* payload.content[x] only Reference(DiagnosticReport or DocumentReference or Composition)
* payload.content[x] ^short = "Befundbericht"
* insert Translation(payload.content[x] ^short, en, "Report of the findings")

// Communication is the leading target of the catalogue. Who leads the conversation
// is open (issue I1 of abnormalResultDiscussion).
Profile: MiHUB_PR_Screening_ResultDiscussion
Parent: Communication
Id: mihub-pr-screening-result-discussion
Title: "Besprechung eines abklärungsbedürftigen Befunds"
Description: "Gespräch mit der Person über einen abklärungsbedürftigen Befund und die nötigen Schritte zur Abklärung, persönlich, am Telefon oder per Video (KFE-RL, § 42 Abs. 3 Nr. 2)."
* insert DraftArtifact([["Discussion of a finding that needs a work-up"]], [["Conversation with the person about a finding that needs a work-up and the necessary steps, in person, by telephone or by video (KFE-RL section 42 (3) no. 2)."]])
* insert ScreeningCommunication(abnormalResultDiscussion)
* medium 1..1
* medium from MiHUB_VS_Screening_ConversationMode (extensible)
* about MS
* about ^short = "Strukturierter Befundbericht"
* insert Translation(about ^short, en, "Structured report of the findings")
* sent ^short = "Zeitpunkt des Gesprächs"
* insert Translation(sent ^short, en, "Time of the conversation")
* recipient only Reference(Patient)
* reasonReference 1..* MS
* reasonReference only Reference(Observation)
* reasonReference ^short = "Abschließendes Ergebnis der Früherkennung"
* insert Translation(reasonReference ^short, en, "Final result of the screening")
* payload MS
* payload ^short = "Inhalt, zum Beispiel ob über spezialisierte Einrichtungen informiert wurde"
* insert Translation(payload ^short, en, [["Content, for example whether the person was informed about specialised facilities"]])

// FHIR reads several performers as alternatives without an order. That fits the
// several facilities that the G-BA wants to be proposed to the person.
Profile: MiHUB_PR_Screening_ClarificationReferral
Parent: ServiceRequest
Id: mihub-pr-screening-clarification-referral
Title: "Überweisung zur Abklärung"
Description: "Überweisung, mit der nach einem abklärungsbedürftigen Ergebnis der Früherkennung die weitere Abklärung beginnt. Schlägt sie mehrere Einrichtungen vor, steht jede als eigener performer darin."
* insert DraftArtifact([["Referral to the work-up"]], [["Referral that starts the work-up after a result of the screening that needs one. If it proposes several facilities, each is a performer of its own."]])
* status MS
* intent MS
* intent = #order
* code 1..1 MS
* code = MiHUB_CS_Screening_DataElement#clarificationReferral
* subject 1..1 MS
* subject only Reference(Patient)
* authoredOn 1..1 MS
* authoredOn ^short = "Datum der Veranlassung"
* insert Translation(authoredOn ^short, en, "Date of the referral")
* requester 1..1 MS
* requester only Reference(Practitioner or PractitionerRole or Organization)
* performer MS
* performer only Reference(Practitioner or PractitionerRole or Organization or HealthcareService)
* performer ^short = "Vorgeschlagene Einrichtung, in der Regel auf Lungenkrebs spezialisiert"
* insert Translation(performer ^short, en, [["Proposed facility, usually specialised in lung cancer"]])
* reasonReference 1..* MS
* reasonReference only Reference(Observation)
* reasonReference ^short = "Abschließendes Ergebnis der Früherkennung"
* insert Translation(reasonReference ^short, en, "Final result of the screening")
