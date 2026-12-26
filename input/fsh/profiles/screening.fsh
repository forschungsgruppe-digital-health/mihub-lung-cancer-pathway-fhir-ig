// Module screening: data of the eligibility check, from the first question to the
// report of the referring practice. Draft. Definitions, cardinalities and target
// resources follow the catalogue of data elements, see docs/source-versions.md.
// Pack-years, smoking status and consumption periods have profiles in the
// module smoking.
// No profile of ISiK 6.0.0 is the parent: ISiKLebensZustand demands a LOINC code
// that the catalogue leaves open, ISiKProzedur a code of SNOMED CT or OPS.

// 228487000 "Total time smoked" is an approximation according to the catalogue.
// It means the time really smoked. The creditable duration also counts short
// interruptions. That is why the method is mandatory. The code was checked on
// 2026-12-25 as an active member of the Global Patient Set release of 2025-07-01.
Profile: MiHUB_PR_Screening_SmokingDuration
Parent: Observation
Id: mihub-pr-screening-smoking-duration
Title: "Anrechenbare Rauchdauer"
Description: "Dauer des Zigarettenrauchens in Jahren nach der Zählregel der Lungenkrebs-Früherkennungs-Verordnung."
* insert ScreeningArtifact([["Creditable smoking duration"]], [["Duration of cigarette smoking in years according to the counting rule of the regulation on lung cancer screening."]])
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
* insert ScreeningArtifact([["No symptoms and no ongoing care because of lung cancer"]], [["States whether the person has no symptoms of lung cancer and is not in treatment or aftercare because of it."]])
* insert ScreeningObservation(symptomAndLungCancerCareStatus, MiHUB_VS_Screening_SymptomStatus, required)

Profile: MiHUB_PR_Screening_MedicalSuitability
Parent: Observation
Id: mihub-pr-screening-medical-suitability
Title: "Medizinisches Eignungsprofil"
Description: "Ärztliche Beurteilung, ob die Person gesundheitlich für die Früherkennung und für eine mögliche Behandlung von Lungenkrebs geeignet ist. Die zugrunde liegenden Befunde stehen in derivedFrom oder als Text in note."
* insert ScreeningArtifact([["Medical suitability profile"]], [["Assessment by a physician whether the person is medically suitable for the screening and for a possible treatment of lung cancer. The findings behind it are in derivedFrom or as text in note."]])
* insert ScreeningObservation(medicalSuitabilityProfile, MiHUB_VS_Screening_MedicalSuitability, extensible)
* note MS

// One Observation per check. The practice and the first reader check one after the
// other. Each states its own result, so neither overwrites the other.
Profile: MiHUB_PR_Screening_EligibilityResult
Parent: Observation
Id: mihub-pr-screening-eligibility-result
Title: "Ergebnis der Zulässigkeitsprüfung"
Description: "Ergebnis der Prüfung, ob alle Voraussetzungen für die Früherkennungsuntersuchung erfüllt sind, insgesamt und je Voraussetzung. Praxis und Radiologie halten ihr Ergebnis getrennt fest."
* insert ScreeningArtifact([["Result of the eligibility check"]], [["Result of the check whether all requirements for the screening examination are met, in total and for each requirement. The practice and radiology each state their own result."]])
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

Profile: MiHUB_PR_Screening_ParticipationDecision
Parent: Observation
Id: mihub-pr-screening-participation-decision
Title: "Teilnahmeentscheidung"
Description: "Entscheidung der Person nach der Information, ob sie an der Lungenkrebs-Früherkennung teilnehmen möchte. Eine geänderte Entscheidung ist ein neuer Eintrag."
* insert ScreeningArtifact([["Decision on participation"]], [["Decision of the person after the information whether to take part in the lung cancer screening. A changed decision is a new entry."]])
* insert ScreeningObservation(participationDecision, MiHUB_VS_Screening_ParticipationDecision, extensible)

Profile: MiHUB_PR_Screening_Information
Parent: Procedure
Id: mihub-pr-screening-information
Title: "Information vor der Früherkennung"
Description: "Informationsgespräch oder Aushändigung der Versicherteninformation vor der Früherkennung. Beides ist Voraussetzung der Untersuchung und je ein eigener Eintrag."
* insert ScreeningArtifact([["Information before the screening"]], [["Information consultation or handover of the information for insured persons before the screening. Both are requirements of the examination and an entry of their own."]])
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
* insert ScreeningArtifact([["Tobacco cessation: information and offer"]], [["Information of the person about the options of tobacco cessation or the response to an offer. Information and response are an entry of their own."]])
* insert ScreeningProcedure
* code = MiHUB_CS_Screening_DataElement#tobaccoCessationOfferScreening
* outcome 1..1 MS
* outcome from MiHUB_VS_Screening_CessationOffer (extensible)

// Main target of the catalogue: given is permit, refused is deny, withdrawn is the
// status inactive. The module Consent of the MII is made for research.
Profile: MiHUB_PR_Screening_TransmissionConsent
Parent: Consent
Id: mihub-pr-screening-transmission-consent
Title: "Einwilligung in die Befundübermittlung an die Praxis"
Description: "Einwilligung der Person, dass die Radiologie den Befundbericht auch an die berichtende Praxis schickt. Erteilt ist permit, verweigert ist deny, widerrufen ist der Status inactive."
* insert ScreeningArtifact([["Consent to the transmission of the findings to the practice"]], [["Consent of the person that radiology also sends the report of the findings to the reporting practice. Given is permit, refused is deny, withdrawn is the status inactive."]])
* insert LoincLicense
* status MS
* scope = http://terminology.hl7.org/CodeSystem/consentscope#patient-privacy
* category MS
* category = $loinc#64292-6
* patient 1..1 MS
* dateTime 1..1 MS
* organization MS
* organization ^short = "Stelle, die die Einwilligung einholt"
* insert Translation(organization ^short, en, "Body that obtains the consent")
* source[x] MS
* policy 1..* MS
* policy.uri 1..1 MS
* provision 1..1 MS
* provision.type 1..1 MS
* provision.actor 1..1 MS
* provision.actor ^short = "Praxis, die den Befundbericht erhält"
* insert Translation(provision.actor ^short, en, "Practice that receives the report of the findings")
* provision.actor.role = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#IRCP
* provision.actor.reference only Reference(Practitioner or PractitionerRole or Organization)

// LOINC 75492-9 is the international counterpart that the catalogue names. None of
// the codes of KDL and LOINC fits exactly. The choice of a KDL code is open (issue
// I5 of eligibilityReport), so the type stays open for further codes.
Profile: MiHUB_PR_Screening_EligibilityReport
Parent: Composition
Id: mihub-pr-screening-eligibility-report
Title: "Bericht der zuweisenden Praxis"
Description: "Ärztlicher Bericht vor der Früherkennung mit Zigarettenkonsum, medizinischem Eignungsprofil und Bestätigung der Information (LuKrFrühErkV, § 2 Abs. 1 Satz 1 Nr. 3 und KFE-RL, Paragrafen 39 und 40)."
* insert ScreeningArtifact([["Report of the referring practice"]], [["Medical report before the screening with cigarette consumption, medical suitability profile and confirmation of the information (LuKrFrühErkV section 2 (1) sentence 1 no. 3 and KFE-RL sections 39 and 40)."]])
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
