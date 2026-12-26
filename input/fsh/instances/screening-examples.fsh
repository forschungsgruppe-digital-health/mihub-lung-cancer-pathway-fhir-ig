// Synthetic examples of the eligibility check. Never use real patient data. They
// hold the answers of mihub-exa-screening-eligibility-response as single resources.
RuleSet: ScreeningObservationExample(system, code, display)
* status = #final
* subject = Reference(mihub-exa-core-example-patient)
* effectiveDateTime = "2026-11-02"
* performer.display = "Ärztliche Praxis (synthetisch)"
* valueCodeableConcept = {system}#{code} {display}
* derivedFrom[+] = Reference(mihub-exa-screening-eligibility-response)

RuleSet: ScreeningProcedureExample
* status = #completed
* subject = Reference(mihub-exa-core-example-patient)
* performedDateTime = "2026-11-02T10:00:00+01:00"
* performer.actor.display = "Ärztliche Praxis (synthetisch)"

RuleSet: CriterionMet(code, display)
* component[+].code = MiHUB_CS_Screening_EligibilityCriterion#{code} {display}
* component[=].valueCodeableConcept = MiHUB_CS_Screening_EligibilityResult#criteria-met "Erfüllt"

// 1990 to 2004 are 15 years, the interruption from 2005 to 2007 lasted three years
// and counts, 2008 to 2017 are 10 years. The sum is 28.
Instance: mihub-exa-screening-smoking-duration-28
InstanceOf: MiHUB_PR_Screening_SmokingDuration
Usage: #example
Title: "Anrechenbare Rauchdauer: 28 Jahre"
Description: "Synthetisches Beispiel für 28 anrechenbare Jahre aus zwei Konsumabschnitten und einer kurzen Rauchunterbrechung."
* status = #final
* code = $sct#228487000 "Total time smoked"
* subject = Reference(mihub-exa-core-example-patient)
* effectiveDateTime = "2026-11-02"
* performer.display = "Ärztliche Praxis (synthetisch)"
* valueQuantity = 28 'a' "Jahre"
* method.text = "Zählregel nach LuKrFrühErkV, § 1 Abs. 2. Die Zeit seit dem Rauchstopp zählt nicht."
* derivedFrom[+] = Reference(mihub-exa-smoking-consumption-1990-2004)
* derivedFrom[+] = Reference(mihub-exa-smoking-interruption-2005-2007)
* derivedFrom[+] = Reference(mihub-exa-smoking-consumption-2008-2017)

Instance: mihub-exa-screening-symptom-status
InstanceOf: MiHUB_PR_Screening_SymptomStatus
Usage: #example
Title: "Keine Symptome, keine Behandlung wegen Lungenkrebs"
Description: "Synthetisches Beispiel: Die Person kann an der Früherkennung teilnehmen."
* insert ScreeningObservationExample(MiHUB_CS_Screening_SymptomStatus, asymptomatic-no-lung-cancer-care, [["Keine Symptome, keine Behandlung oder Nachbehandlung wegen Lungenkrebs"]])

Instance: mihub-exa-screening-medical-suitability
InstanceOf: MiHUB_PR_Screening_MedicalSuitability
Usage: #example
Title: "Medizinisches Eignungsprofil: geeignet"
Description: "Synthetisches Beispiel für das Urteil der Praxis."
* insert ScreeningObservationExample(MiHUB_CS_Screening_MedicalSuitability, suitable, "Geeignet")
* note.text = "Keine schweren Begleiterkrankungen bekannt."

Instance: mihub-exa-screening-eligibility-result
InstanceOf: MiHUB_PR_Screening_EligibilityResult
Usage: #example
Title: "Zulässigkeitsprüfung: alle Voraussetzungen erfüllt"
Description: "Synthetisches Beispiel für das Ergebnis der Praxis mit den sieben Voraussetzungen."
* insert ScreeningObservationExample(MiHUB_CS_Screening_EligibilityResult, criteria-met, "Erfüllt")
* derivedFrom[+] = Reference(mihub-exa-screening-smoking-duration-28)
* derivedFrom[+] = Reference(mihub-exa-smoking-pack-years-30)
* derivedFrom[+] = Reference(mihub-exa-screening-symptom-status)
* derivedFrom[+] = Reference(mihub-exa-screening-medical-suitability)
* insert CriterionMet(age, "Alter")
* insert CriterionMet(smoking-duration, "Rauchdauer")
* insert CriterionMet(pack-years, "Packungsjahre")
* insert CriterionMet(ct-interval, "Abstand zur letzten CT")
* insert CriterionMet(medical-suitability, "Eignungsprofil")
* insert CriterionMet(information, "Information")
* insert CriterionMet(no-suspicion, "Kein Anlass für kurative Versorgung")

Instance: mihub-exa-screening-participation-decision
InstanceOf: MiHUB_PR_Screening_ParticipationDecision
Usage: #example
Title: "Teilnahmeentscheidung: Teilnahme"
Description: "Synthetisches Beispiel: Die Person möchte teilnehmen."
* insert ScreeningObservationExample(MiHUB_CS_Screening_ParticipationDecision, angenommen, "Teilnahme")

Instance: mihub-exa-screening-consultation
InstanceOf: MiHUB_PR_Screening_Information
Usage: #example
Title: "Informationsgespräch"
Description: "Synthetisches Beispiel für das mündliche Informationsgespräch."
* insert ScreeningProcedureExample
* code = MiHUB_CS_Screening_DataElement#screeningInformationConsultation "Informationsgespräch (Erstberatung)"

Instance: mihub-exa-screening-leaflet
InstanceOf: MiHUB_PR_Screening_Information
Usage: #example
Title: "Aushändigung der Versicherteninformation"
Description: "Synthetisches Beispiel für die Information in Textform."
* insert ScreeningProcedureExample
* code = MiHUB_CS_Screening_DataElement#patientInformationLeafletProvided "Aushändigung der Versicherteninformation"
* note.text = "Versicherteninformation nach Anlage I der KFE-RL, gedruckt."

Instance: mihub-exa-screening-cessation-information
InstanceOf: MiHUB_PR_Screening_CessationOffer
Usage: #example
Title: "Über Tabakentwöhnung informiert"
Description: "Synthetisches Beispiel für den Pflichtteil der Information. SNOMED CT ist als weiterer Code angegeben."
* insert ScreeningProcedureExample
* code.coding[+] = MiHUB_CS_Screening_DataElement#tobaccoCessationOfferScreening "Information und Angebot zur Tabakentwöhnung"
* code.coding[+] = $sct#225323000 "Smoking cessation education"
* outcome = MiHUB_CS_Screening_CessationOffer#informiert "Über Tabakentwöhnung informiert"

Instance: mihub-exa-screening-transmission-consent
InstanceOf: MiHUB_PR_Screening_TransmissionConsent
Usage: #example
Title: "Einwilligung in die Befundübermittlung: erteilt"
Description: "Synthetisches Beispiel: Die Radiologie darf den Befundbericht an die Praxis schicken."
* status = #active
* patient = Reference(mihub-exa-core-example-patient)
* dateTime = "2026-11-02T10:15:00+01:00"
* organization.display = "Ärztliche Praxis (synthetisch)"
* sourceReference = Reference(mihub-exa-screening-eligibility-response)
* policy.uri = "https://www.g-ba.de/downloads/62-492-4074/KFE-RL_2025-12-18_iK-2026-03-12.pdf"
* provision.type = #permit
* provision.actor.reference.display = "Ärztliche Praxis (synthetisch)"

Instance: mihub-exa-screening-eligibility-report
InstanceOf: MiHUB_PR_Screening_EligibilityReport
Usage: #example
Title: "Bericht vor der Niedrigdosis-CT"
Description: "Synthetisches Beispiel für den Bericht vor der Niedrigdosis-CT."
* status = #final
* subject = Reference(mihub-exa-core-example-patient)
* date = "2026-11-02T10:30:00+01:00"
* author.display = "Ärztliche Praxis (synthetisch)"
* title = "Bericht zur Lungenkrebs-Früherkennung"
* section[smoking].title = "Zigarettenkonsum"
* section[smoking].entry[+] = Reference(mihub-exa-screening-smoking-duration-28)
* section[smoking].entry[+] = Reference(mihub-exa-smoking-pack-years-30)
* section[suitability].title = "Medizinisches Eignungsprofil"
* section[suitability].entry[+] = Reference(mihub-exa-screening-medical-suitability)
* section[suitability].entry[+] = Reference(mihub-exa-screening-symptom-status)
* section[information].title = "Bestätigung der Information"
* section[information].entry[+] = Reference(mihub-exa-screening-consultation)
* section[information].entry[+] = Reference(mihub-exa-screening-leaflet)
* section[information].entry[+] = Reference(mihub-exa-screening-cessation-information)
* section[qualification].title = "Selbsterklärung zur Qualifikation"
* section[qualification].text.status = #additional
* section[qualification].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><div lang=\"de\" xml:lang=\"de\">Die Anforderungen nach LuKrFrühErkV, § 6 Abs. 3 sind erfüllt (synthetische Angabe).</div><div lang=\"en\" xml:lang=\"en\">The requirements of LuKrFrühErkV, section 6 (3) are met (synthetic statement).</div></div>"
