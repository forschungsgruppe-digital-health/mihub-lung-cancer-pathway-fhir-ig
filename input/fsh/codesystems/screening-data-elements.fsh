// Codes for the data elements of the eligibility check. The catalogue of data
// elements v0.3.0-rc.1 found no standard code for the first two. For the others it
// names codes of SNOMED CT that are not in the Global Patient Set release of
// 2025-07-01. The code is the name of the element in the catalogue, so the guide
// adds no identifier of its own. A standard code can be added to an instance
// at any time, because the profiles fix a pattern and not the whole concept.

CodeSystem: MiHUB_CS_Screening_DataElement
Id: mihub-cs-screening-data-element
Title: "Angaben zur Zulässigkeitsprüfung der Früherkennung"
Description: "Codes für Angaben, für die noch kein geprüfter Standardcode vorliegt. Der Code ist der Name des Datenelements im Katalog der Datenelemente Lungenkrebs."
* insert ScreeningArtifact([["Items of the eligibility check of the screening"]], [["Codes for items without a checked standard code. The code is the name of the data element in the catalogue of lung cancer data elements."]])
* ^caseSensitive = true
* #symptomAndLungCancerCareStatus "Symptomfreiheit und kein laufender Behandlungskontext" "Angabe, ob die Person keine Symptome von Lungenkrebs hat und nicht wegen Lungenkrebs behandelt oder nachbehandelt wird."
* #medicalSuitabilityProfile "Medizinisches Eignungsprofil" "Ärztliche Beurteilung, ob die Person gesundheitlich für die Früherkennung und für eine mögliche Behandlung von Lungenkrebs geeignet ist."
* #eligibilityCheckResult "Ergebnis der Zulässigkeitsprüfung" "Ergebnis der Prüfung, ob alle Voraussetzungen für die Früherkennungsuntersuchung erfüllt sind."
* #participationDecision "Teilnahmeentscheidung" "Entscheidung der Person nach der Information, ob sie an der Lungenkrebs-Früherkennung teilnehmen möchte."
* #screeningInformationConsultation "Informationsgespräch (Erstberatung)" "Mündliches Gespräch über Nutzen, Grenzen und Risiken der Untersuchung vor der Lungenkrebs-Früherkennung."
* #patientInformationLeafletProvided "Aushändigung der Versicherteninformation" "Übergabe der Versicherteninformation des Gemeinsamen Bundesausschusses zur Lungenkrebs-Früherkennung."
* #tobaccoCessationOfferScreening "Information und Angebot zur Tabakentwöhnung" "Information der Person über die Möglichkeiten der Tabakentwöhnung und ihre Reaktion auf ein Angebot."
* insert ConceptTranslation(#symptomAndLungCancerCareStatus, [["No symptoms and no ongoing care because of lung cancer"]], [["States whether the person has no symptoms of lung cancer and is not in treatment or aftercare because of it."]])
* insert ConceptTranslation(#medicalSuitabilityProfile, [["Medical suitability profile"]], [["Assessment by a physician whether the person is medically suitable for the screening and for a possible treatment of lung cancer."]])
* insert ConceptTranslation(#eligibilityCheckResult, [["Result of the eligibility check"]], [["Result of the check whether all requirements for the screening examination are met."]])
* insert ConceptTranslation(#participationDecision, [["Decision on participation"]], [["Decision of the person after the information whether to take part in the lung cancer screening."]])
* insert ConceptTranslation(#screeningInformationConsultation, [["Information consultation (first consultation)"]], [["Conversation about benefit, limits and risks of the examination before the lung cancer screening."]])
* insert ConceptTranslation(#patientInformationLeafletProvided, [["Handover of the information for insured persons"]], [["Handover of the information of the Federal Joint Committee on the lung cancer screening."]])
* insert ConceptTranslation(#tobaccoCessationOfferScreening, [["Information and offer on tobacco cessation"]], [["Information of the person about the options of tobacco cessation and the response to an offer."]])

// The requirements in the words of the questionnaire of the eligibility check.
CodeSystem: MiHUB_CS_Screening_EligibilityCriterion
Id: mihub-cs-screening-eligibility-criterion
Title: "Voraussetzungen der Früherkennung"
Description: "Einzelne Voraussetzungen, die vor der Früherkennungsuntersuchung geprüft werden (LuKrFrühErkV, § 2 Abs. 1 und KFE-RL, Paragraf 38)."
* insert ScreeningArtifact([["Requirements of the screening"]], [["Single requirements that are checked before the screening examination (LuKrFrühErkV section 2 (1) and KFE-RL section 38)."]])
* ^caseSensitive = true
* #age "Alter" "50. Lebensjahr vollendet und 76. Lebensjahr noch nicht vollendet."
* #smoking-duration "Rauchdauer" "Mindestens 25 anrechenbare Jahre Zigarettenrauchen."
* #pack-years "Packungsjahre" "Mindestens 15 Packungsjahre."
* #ct-interval "Abstand zur letzten CT" "Letzte geeignete CT der Lunge mindestens zwölf Monate her oder letzter Befund kontrollbedürftig."
* #medical-suitability "Eignungsprofil" "Medizinisches Eignungsprofil liegt vor."
* #information "Information" "Mündlich und in Textform informiert."
* #no-suspicion "Kein Anlass für kurative Versorgung" "Kein konkreter Verdacht auf Lungenkrebs, keine Behandlung oder Nachbehandlung deswegen."
* insert ConceptTranslation(#age, [["Age"]], [["50th year of life completed and 76th year of life not yet completed."]])
* insert ConceptTranslation(#smoking-duration, [["Smoking duration"]], [["At least 25 creditable years of cigarette smoking."]])
* insert ConceptTranslation(#pack-years, [["Pack-years"]], [["At least 15 pack-years."]])
* insert ConceptTranslation(#ct-interval, [["Interval to the last CT"]], [["Last suitable CT of the lung at least twelve months ago, or the last finding needs a control."]])
* insert ConceptTranslation(#medical-suitability, [["Suitability profile"]], [["Medical suitability profile is available."]])
* insert ConceptTranslation(#information, [["Information"]], [["Informed orally and in text form."]])
* insert ConceptTranslation(#no-suspicion, [["No reason for curative care"]], [["No concrete suspicion of lung cancer, no treatment or aftercare because of it."]])

CodeSystem: MiHUB_CS_Screening_ReportSection
Id: mihub-cs-screening-report-section
Title: "Abschnitte des Berichts der zuweisenden Praxis"
Description: "Abschnitte des ärztlichen Berichts vor der Früherkennung (KFE-RL, § 39 Nr. 1 und Paragraf 40)."
* insert ScreeningArtifact([["Sections of the report of the referring practice"]], [["Sections of the medical report before the screening (KFE-RL sections 39 no. 1 and 40)."]])
* ^caseSensitive = true
* #smoking "Zigarettenkonsum" "Anrechenbare Rauchdauer und Packungsjahre."
* #suitability "Medizinisches Eignungsprofil" "Urteil zur Eignung mit der dafür wichtigen Anamnese."
* #information "Bestätigung der Information" "Bestätigung, dass die Person mündlich, in Textform und zur Tabakentwöhnung informiert wurde."
* #qualification "Selbsterklärung zur Qualifikation" "Erklärung der berichtenden Person zur eigenen Qualifikation."
* insert ConceptTranslation(#smoking, [["Cigarette consumption"]], [["Creditable smoking duration and pack-years."]])
* insert ConceptTranslation(#suitability, [["Medical suitability profile"]], [["Judgement on the suitability with the relevant medical history."]])
* insert ConceptTranslation(#information, [["Confirmation of the information"]], [["Confirmation that the person was informed orally, in text form and about tobacco cessation."]])
* insert ConceptTranslation(#qualification, [["Self-declaration on the qualification"]], [["Declaration of the reporting person on their own qualification."]])
