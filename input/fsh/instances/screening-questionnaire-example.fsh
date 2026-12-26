// Synthetic answers of the example patient. The periods are those of the
// examples of the module smoking: 1990 to 2004 with 20 cigarettes per day, 2005 to
// 2007 without, 2008 to 2017 with 30 cigarettes per day. The person has not smoked
// since 2018. 15 + 3 + 10 years give 28 creditable years, 15 + 15 give 30 pack-years.
// No profile of SDC: the validator 6.5.7 cannot load sdc-questionnaireresponse
// 4.0.0 and reports every instance as an error (tested on 2026-12-25). It checks
// the answers against the Questionnaire all the same.
Instance: mihub-exa-screening-eligibility-response
InstanceOf: QuestionnaireResponse
Usage: #example
Title: "Ausgefüllter Erhebungsbogen zur Früherkennung"
Description: "Synthetisches Beispiel: Alle Voraussetzungen der Früherkennung sind erfüllt."
* questionnaire = "https://mihub.digital/fhir/lung-cancer-pathway/Questionnaire/mihub-qst-screening-eligibility"
* status = #completed
* subject = Reference(mihub-exa-base-patient)
* authored = "2026-11-02T10:15:00+01:00"
* author.display = "Ärztliche Praxis (synthetisch)"
* item[+]
  * linkId = "person"
  * item[+]
    * linkId = "person.birth-date"
    * answer.valueDate = "1970-01-01"
  * item[+]
    * linkId = "person.check-date"
    * answer.valueDate = "2026-11-02"
* item[+]
  * linkId = "smoking"
  * item[+]
    * linkId = "smoking.status"
    * answer.valueCoding = $loinc#LA15920-4 "Former smoker"
  * item[+]
    * linkId = "smoking.period"
    * item[+]
      * linkId = "smoking.period.start-year"
      * answer.valueInteger = 1990
    * item[+]
      * linkId = "smoking.period.end-year"
      * answer.valueInteger = 2004
    * item[+]
      * linkId = "smoking.period.cigarettes"
      * answer.valueDecimal = 20
  * item[+]
    * linkId = "smoking.period"
    * item[+]
      * linkId = "smoking.period.start-year"
      * answer.valueInteger = 2008
    * item[+]
      * linkId = "smoking.period.end-year"
      * answer.valueInteger = 2017
    * item[+]
      * linkId = "smoking.period.cigarettes"
      * answer.valueDecimal = 30
  * item[+]
    * linkId = "smoking.interruption"
    * item[+]
      * linkId = "smoking.interruption.start-year"
      * answer.valueInteger = 2005
    * item[+]
      * linkId = "smoking.interruption.end-year"
      * answer.valueInteger = 2007
  * item[+]
    * linkId = "smoking.interruption"
    * item[+]
      * linkId = "smoking.interruption.start-year"
      * answer.valueInteger = 2018
  * item[+]
    * linkId = "smoking.other-products"
    * answer.valueString = "E-Zigarette mit Nikotin"
  * item[+]
    * linkId = "smoking.duration"
    * answer.valueDecimal = 28
  * item[+]
    * linkId = "smoking.pack-years"
    * answer.valueDecimal = 30
* item[+]
  * linkId = "ct"
  * item[+]
    * linkId = "ct.known"
    * answer.valueBoolean = true
  * item[+]
    * linkId = "ct.last-date"
    * answer.valueDate = "2024-03"
  * item[+]
    * linkId = "ct.control-needed"
    * answer.valueBoolean = false
* item[+]
  * linkId = "health"
  * item[+]
    * linkId = "health.symptom-status"
    * answer.valueCoding = MiHUB_CS_Screening_SymptomStatus#asymptomatic-no-lung-cancer-care "Keine Symptome, keine Behandlung oder Nachbehandlung wegen Lungenkrebs"
  * item[+]
    * linkId = "health.suitability"
    * answer.valueCoding = MiHUB_CS_Screening_MedicalSuitability#suitable "Geeignet"
* item[+]
  * linkId = "information"
  * item[+]
    * linkId = "information.consultation"
    * answer.valueDateTime = "2026-11-02T10:00:00+01:00"
  * item[+]
    * linkId = "information.leaflet"
    * answer.valueDateTime = "2026-11-02T10:00:00+01:00"
  * item[+]
    * linkId = "information.cessation"
    * answer.valueCoding = MiHUB_CS_Screening_CessationOffer#informiert "Über Tabakentwöhnung informiert"
  * item[+]
    * linkId = "information.decision"
    * answer.valueCoding = MiHUB_CS_Screening_ParticipationDecision#angenommen "Teilnahme"
  * item[+]
    * linkId = "information.result-consent"
    * answer.valueBoolean = true
* item[+]
  * linkId = "result"
  * item[+]
    * linkId = "result.overall"
    * answer.valueCoding = MiHUB_CS_Screening_EligibilityResult#criteria-met "Erfüllt"
