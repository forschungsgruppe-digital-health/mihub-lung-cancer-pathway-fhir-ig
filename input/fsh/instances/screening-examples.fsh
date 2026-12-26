// Synthetic examples of the screening. Never use real patient data. Those of the
// eligibility check hold the answers of mihub-exa-screening-eligibility-response as
// single resources. After it the person has the CT on 2026-11-16, the finding needs a
// work-up, and the screening ends with the conversation on 2026-11-19.
RuleSet: ScreeningObservationExample(system, code, display)
* status = #final
* subject = Reference(mihub-exa-base-patient)
* effectiveDateTime = "2026-11-02"
* performer.display = "Ärztliche Praxis (synthetisch)"
* valueCodeableConcept = {system}#{code} {display}
* derivedFrom[+] = Reference(mihub-exa-screening-eligibility-response)

RuleSet: ScreeningProcedureExample
* status = #completed
* subject = Reference(mihub-exa-base-patient)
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
* subject = Reference(mihub-exa-base-patient)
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
* patient = Reference(mihub-exa-base-patient)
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
* subject = Reference(mihub-exa-base-patient)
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

RuleSet: ScreeningMessageExample(sender, time)
* status = #completed
* subject = Reference(mihub-exa-base-patient)
* recipient = Reference(mihub-exa-base-patient)
* sender.display = {sender}
* sent = {time}

RuleSet: RadiologyProcedureExample(time)
* status = #completed
* subject = Reference(mihub-exa-base-patient)
* performedDateTime = {time}
* performer.actor.display = "Erstbefunder:in (synthetisch)"

Instance: mihub-exa-screening-invitation
InstanceOf: MiHUB_PR_Screening_Invitation
Usage: #example
Title: "Erster Hinweis auf die Früherkennung"
Description: "Synthetisches Beispiel für einen Brief der Praxis."
* insert ScreeningMessageExample([["Ärztliche Praxis (synthetisch)"]], "2026-10-12")
* medium = http://terminology.hl7.org/CodeSystem/v3-ParticipationMode#MAILWRIT
* medium.text = "Brief"
* reasonCode = MiHUB_CS_Screening_InvitationReason#first-notice "Erster Hinweis"

Instance: mihub-exa-screening-prior-chest-ct
InstanceOf: MiHUB_PR_Screening_PriorChestCt
Usage: #example
Title: "Letzte geeignete CT: März 2024"
Description: "Synthetisches Beispiel: Die Person berichtet von einer CT aus einem anderen Anlass. Bekannt ist nur der Monat."
* code.text = "CT des Thorax"
* subject = Reference(mihub-exa-base-patient)
* performedDateTime = "2024-03"
* asserter = Reference(mihub-exa-base-patient)
* reasonCode.text = "Lungenentzündung"

Instance: mihub-exa-screening-episode-ended
InstanceOf: MiHUB_PR_Screening_Episode
Usage: #example
Title: "Teilnahme beendet: konkreter Verdacht"
Description: "Synthetisches Beispiel für den Stand nach dem Gespräch am 19.11.2026: Der Befund ist abklärungsbedürftig, die Person wechselt in die kurative Versorgung."
* extension[statusReason].valueCodeableConcept = MiHUB_CS_Screening_EpisodeEndReason#lung-cancer-or-suspicion "Lungenkrebs oder konkreter Verdacht"
* status = #finished
* statusHistory.status = #active
* statusHistory.period.start = "2026-11-02"
* statusHistory.period.end = "2026-11-19"
* patient = Reference(mihub-exa-base-patient)
* period.start = "2026-11-02"
* period.end = "2026-11-19"

Instance: mihub-exa-screening-data-use-consent-research
InstanceOf: MiHUB_PR_Screening_DataUseConsent
Usage: #example
Title: "Einwilligung in die Forschung: erteilt"
Description: "Synthetisches Beispiel: Die Person willigt ein, dass ihre Daten für die Forschung genutzt werden."
* status = #active
* scope = http://terminology.hl7.org/CodeSystem/consentscope#research
* patient = Reference(mihub-exa-base-patient)
* dateTime = "2026-11-02T10:20:00+01:00"
* organization.display = "Ärztliche Praxis (synthetisch)"
* sourceReference.display = "Unterschriebene Einwilligung (synthetisch)"
* policy.uri = "urn:uuid:77c6d6f8-2404-4780-a5b6-f77f7d3b1842"
* provision.type = #permit
* provision.purpose = http://terminology.hl7.org/CodeSystem/v3-ActReason#HRESCH

Instance: mihub-exa-screening-justifying-indication
InstanceOf: MiHUB_PR_Screening_JustifyingIndication
Usage: #example
Title: "Rechtfertigende Indikation: gestellt"
Description: "Synthetisches Beispiel für die Entscheidung vor der Niedrigdosis-CT."
* insert RadiologyProcedureExample("2026-11-16T08:30:00+01:00")
* outcome = MiHUB_CS_Screening_JustifyingIndication#gestellt "Rechtfertigende Indikation gestellt"

Instance: mihub-exa-screening-ct-consent
InstanceOf: MiHUB_PR_Screening_CtConsent
Usage: #example
Title: "Einwilligung in die Niedrigdosis-CT: erteilt"
Description: "Synthetisches Beispiel: Die Person willigt nach der Aufklärung durch die Radiologie ein."
* insert RadiologyProcedureExample("2026-11-16T08:40:00+01:00")
* outcome = MiHUB_CS_Screening_CtConsent#erteilt "Einwilligung erteilt"
* report.display = "Unterschriebener Aufklärungsbogen (synthetisch)"

Instance: mihub-exa-screening-result-discussion
InstanceOf: MiHUB_PR_Screening_ResultDiscussion
Usage: #example
Title: "Gespräch über einen abklärungsbedürftigen Befund"
Description: "Synthetisches Beispiel für ein persönliches Gespräch vor dem schriftlichen Bericht."
* insert ScreeningMessageExample([["Erstbefunder:in (synthetisch)"]], "2026-11-19T15:00:00+01:00")
* medium = http://terminology.hl7.org/CodeSystem/v3-ParticipationMode#FACE
* medium.text = "persönlich"
* reasonReference.display = "Abschließendes Ergebnis: abklärungsbedürftig (synthetisch)"
* about.display = "Strukturierter Befundbericht (synthetisch)"
* payload.contentString = "Die Person wurde über spezialisierte Einrichtungen informiert."

Instance: mihub-exa-screening-clarification-referral
InstanceOf: MiHUB_PR_Screening_ClarificationReferral
Usage: #example
Title: "Überweisung zur Abklärung mit zwei Vorschlägen"
Description: "Synthetisches Beispiel: Die Überweisung schlägt zwei spezialisierte Einrichtungen vor."
* status = #active
* subject = Reference(mihub-exa-base-patient)
* authoredOn = "2026-11-19"
* requester.display = "Radiologische Praxis (synthetisch)"
* performer[+].display = "Lungenkrebszentrum A (synthetisch)"
* performer[+].display = "Lungenkrebszentrum B (synthetisch)"
* reasonReference.display = "Abschließendes Ergebnis: abklärungsbedürftig (synthetisch)"

Instance: mihub-exa-screening-result-communication
InstanceOf: MiHUB_PR_Screening_ResultCommunication
Usage: #example
Title: "Befundbericht an die Person geschickt"
Description: "Synthetisches Beispiel: Der Bericht geht vier Tage nach der Aufnahme als Brief an die Person."
* insert ScreeningMessageExample([["Radiologische Praxis (synthetisch)"]], "2026-11-20")
* medium = http://terminology.hl7.org/CodeSystem/v3-ParticipationMode#MAILWRIT
* medium.text = "Brief"
* about.display = "Niedrigdosis-CT vom 16.11.2026 (synthetisch)"
* payload.contentReference.display = "Strukturierter Befundbericht (synthetisch)"
