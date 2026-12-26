// Answers of the questionnaire of the eligibility check. Codes and German texts
// follow the value lists of the catalogue of data elements v0.3.0-rc.1, which found
// no standard code for them. They are provisional and not reviewed clinically.
// participationDecision: the catalogue names a SNOMED CT code for "no participation".
// It is not in the allowlist yet, so "abgelehnt" stands in for it.

CodeSystem: MiHUB_CS_Screening_SymptomStatus
Id: mihub-cs-screening-symptom-status
Title: "Symptome und Behandlung wegen Lungenkrebs"
Description: "Antworten zum Datenelement symptomAndLungCancerCareStatus des Katalogs der Datenelemente Lungenkrebs."
* insert Publisher
* insert Translation(^title, en, [["Symptoms and treatment because of lung cancer"]])
* insert Translation(^description, en, "Answers for the data element symptomAndLungCancerCareStatus of the catalogue of lung cancer data elements.")
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* #asymptomatic-no-lung-cancer-care "Keine Symptome, keine Behandlung oder Nachbehandlung wegen Lungenkrebs" "Die Person kann an der Früherkennung teilnehmen."
* #symptoms-or-suspicion "Symptome oder konkreter Verdacht auf Lungenkrebs" "Die Abklärung gehört in die kurative Versorgung."
* #lung-cancer-treatment-or-aftercare "In Behandlung oder Nachbehandlung wegen Lungenkrebs" "Hat Vorrang, wenn zugleich Symptome bestehen."
* insert ConceptTranslation(#asymptomatic-no-lung-cancer-care, [["No symptoms, no treatment or aftercare because of lung cancer"]], [["The person can take part in the screening."]])
* insert ConceptTranslation(#symptoms-or-suspicion, [["Symptoms or concrete suspicion of lung cancer"]], [["The work-up belongs to curative care."]])
* insert ConceptTranslation(#lung-cancer-treatment-or-aftercare, [["In treatment or aftercare because of lung cancer"]], [["Takes precedence when there are symptoms as well."]])

CodeSystem: MiHUB_CS_Screening_MedicalSuitability
Id: mihub-cs-screening-medical-suitability
Title: "Medizinische Eignung für die Früherkennung"
Description: "Antworten zum Datenelement medicalSuitabilityProfile des Katalogs der Datenelemente Lungenkrebs."
* insert Publisher
* insert Translation(^title, en, [["Medical suitability for the screening"]])
* insert Translation(^description, en, "Answers for the data element medicalSuitabilityProfile of the catalogue of lung cancer data elements.")
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* #suitable "Geeignet" "Gesundheitlich geeignet für die Früherkennung und eine mögliche Behandlung."
* #suitable-with-overdiagnosis-risk "Geeignet, mit Hinweis auf erhöhtes Risiko von Überdiagnose und Übertherapie" "Geeignet. Die Person wurde auf das erhöhte Risiko hingewiesen."
* #not-suitable "Nicht geeignet" "Gesundheitlich nicht geeignet für die Früherkennung oder eine mögliche Behandlung."
* insert ConceptTranslation(#suitable, [["Suitable"]], [["Medically suitable for the screening and a possible treatment."]])
* insert ConceptTranslation(#suitable-with-overdiagnosis-risk, [["Suitable, with a note on a higher risk of overdiagnosis and overtreatment"]], [["Suitable. The person was informed about the higher risk."]])
* insert ConceptTranslation(#not-suitable, [["Not suitable"]], [["Medically not suitable for the screening or a possible treatment."]])

CodeSystem: MiHUB_CS_Screening_CessationOffer
Id: mihub-cs-screening-cessation-offer
Title: "Information und Angebot zur Tabakentwöhnung"
Description: "Antworten zum Datenelement tobaccoCessationOfferScreening des Katalogs der Datenelemente Lungenkrebs."
* insert Publisher
* insert Translation(^title, en, [["Information on and offer of smoking cessation"]])
* insert Translation(^description, en, "Answers for the data element tobaccoCessationOfferScreening of the catalogue of lung cancer data elements.")
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* #informiert "Über Tabakentwöhnung informiert" "Die Person wurde über die Möglichkeiten der Tabakentwöhnung informiert."
* #angenommen "Angebot angenommen" "Die Person nimmt ein Angebot zur Entwöhnung an."
* #abgelehnt "Angebot abgelehnt" "Die Person lehnt ein Angebot zur Entwöhnung ab."
* #spaeter "Entscheidung später" "Die Person entscheidet später über ein Angebot."
* insert ConceptTranslation(#informiert, [["Informed about smoking cessation"]], [["The person was informed about the options for smoking cessation."]])
* insert ConceptTranslation(#angenommen, [["Offer accepted"]], [["The person accepts an offer of smoking cessation."]])
* insert ConceptTranslation(#abgelehnt, [["Offer declined"]], [["The person declines an offer of smoking cessation."]])
* insert ConceptTranslation(#spaeter, [["Decision later"]], [["The person decides on an offer later."]])

CodeSystem: MiHUB_CS_Screening_ParticipationDecision
Id: mihub-cs-screening-participation-decision
Title: "Entscheidung zur Teilnahme an der Früherkennung"
Description: "Antworten zum Datenelement participationDecision des Katalogs der Datenelemente Lungenkrebs."
* insert Publisher
* insert Translation(^title, en, [["Decision on taking part in the screening"]])
* insert Translation(^description, en, "Answers for the data element participationDecision of the catalogue of lung cancer data elements.")
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* #angenommen "Teilnahme" "Die Person möchte teilnehmen."
* #abgelehnt "Keine Teilnahme" "Die Person möchte nicht teilnehmen."
* #unentschieden "Noch unentschieden (Bedenkzeit)" "Die Person hat noch nicht entschieden."
* insert ConceptTranslation(#angenommen, [["Participation"]], [["The person wants to take part."]])
* insert ConceptTranslation(#abgelehnt, [["No participation"]], [["The person does not want to take part."]])
* insert ConceptTranslation(#unentschieden, [["Still undecided (time to think)"]], [["The person has not decided yet."]])

CodeSystem: MiHUB_CS_Screening_EligibilityResult
Id: mihub-cs-screening-eligibility-result
Title: "Ergebnis je Voraussetzung der Früherkennung"
Description: "Antworten zum Datenelement eligibilityCheckResult des Katalogs der Datenelemente Lungenkrebs."
* insert Publisher
* insert Translation(^title, en, [["Result for each condition of the screening"]])
* insert Translation(^description, en, "Answers for the data element eligibilityCheckResult of the catalogue of lung cancer data elements.")
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* #criteria-met "Erfüllt" "Die Voraussetzung ist erfüllt."
* #criteria-not-met "Nicht erfüllt" "Die Voraussetzung ist nicht erfüllt."
* #evidence-incomplete "Nachweis unvollständig" "Die Angaben reichen für eine Entscheidung nicht aus."
* insert ConceptTranslation(#criteria-met, [["Met"]], [["The condition is met."]])
* insert ConceptTranslation(#criteria-not-met, [["Not met"]], [["The condition is not met."]])
* insert ConceptTranslation(#evidence-incomplete, [["Evidence incomplete"]], [["The information is not sufficient for a decision."]])
