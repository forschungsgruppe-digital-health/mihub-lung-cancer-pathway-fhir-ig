// Codes for the data elements of the screening. The catalogue of data elements found
// no standard code for symptomAndLungCancerCareStatus, medicalSuitabilityProfile and
// justifyingIndication. For the others it names codes of SNOMED CT that are not in
// terminology/snomed-gps-allowlist.txt yet. The code is the name of the element in the
// catalogue, so the guide adds no identifier of its own. A standard code can be added
// to an instance at any time, because the profiles fix a pattern and not the whole
// concept.

CodeSystem: MiHUB_CS_Screening_DataElement
Id: mihub-cs-screening-data-element
Title: "Angaben zur Früherkennung"
Description: "Codes für Angaben, für die noch kein geprüfter Standardcode vorliegt. Der Code ist der Name des Datenelements im Katalog der Datenelemente Lungenkrebs."
* insert DraftArtifact([["Items of the screening"]], [["Codes for items without a checked standard code. The code is the name of the data element in the catalogue of lung cancer data elements."]])
* ^caseSensitive = true
* #screeningInvitation "Hinweis oder Erinnerung zur Früherkennung" "Freiwillige Mitteilung, die auf die Früherkennung hinweist oder an eine fällige Untersuchung erinnert."
* #otherTobaccoNicotineProductUse "Weitere Tabak- und Nikotinprodukte" "Tabak- oder Nikotinprodukte außer Zigaretten, die die Person nutzt."
* #symptomAndLungCancerCareStatus "Symptomfreiheit und kein laufender Behandlungskontext" "Angabe, ob die Person keine Symptome von Lungenkrebs hat und nicht wegen Lungenkrebs behandelt oder nachbehandelt wird."
* #medicalSuitabilityProfile "Medizinisches Eignungsprofil" "Ärztliche Beurteilung, ob die Person gesundheitlich für die Früherkennung und für eine mögliche Behandlung von Lungenkrebs geeignet ist."
* #eligibilityCheckResult "Ergebnis der Zulässigkeitsprüfung" "Ergebnis der Prüfung, ob alle Voraussetzungen für die Früherkennungsuntersuchung erfüllt sind."
* #screeningEpisode "Teilnahme an der Früherkennung (Episode)" "Alle Untersuchungsrunden einer Person in der Lungenkrebs-Früherkennung."
* #participationDecision "Teilnahmeentscheidung" "Entscheidung der Person nach der Information, ob sie an der Lungenkrebs-Früherkennung teilnehmen möchte."
* #screeningInformationConsultation "Informationsgespräch (Erstberatung)" "Mündliches Gespräch über Nutzen, Grenzen und Risiken der Untersuchung vor der Lungenkrebs-Früherkennung."
* #patientInformationLeafletProvided "Aushändigung der Versicherteninformation" "Übergabe der Versicherteninformation des Gemeinsamen Bundesausschusses zur Lungenkrebs-Früherkennung."
* #tobaccoCessationOfferScreening "Information und Angebot zur Tabakentwöhnung" "Information der Person über die Möglichkeiten der Tabakentwöhnung und ihre Reaktion auf ein Angebot."
* #justifyingIndication "Rechtfertigende Indikation" "Entscheidung vor der Untersuchung, ob die Niedrigdosis-CT bei dieser Person gerechtfertigt ist."
* #ldctInformedConsent "Aufklärung und Einwilligung in die CT" "Aufklärung durch die Radiologie und Entscheidung der Person über die Niedrigdosis-CT."
* #resultCommunicationToPatient "Übermittlung des Befundberichts" "Übermittlung des strukturierten Befundberichts an die Person oder an die berichtende Praxis."
* #abnormalResultDiscussion "Besprechung eines abklärungsbedürftigen Befunds" "Gespräch mit der Person über einen abklärungsbedürftigen Befund und die nötigen Schritte."
* #clarificationReferral "Überweisung zur Abklärung" "Überweisung, mit der nach einem abklärungsbedürftigen Ergebnis die weitere Abklärung beginnt."
* insert ConceptTranslation(#screeningInvitation, [["Notice or reminder about the screening"]], [["Voluntary message that points out the screening or reminds of an examination that is due."]])
* insert ConceptTranslation(#otherTobaccoNicotineProductUse, [["Other tobacco and nicotine products"]], [["Tobacco or nicotine products other than cigarettes that the person uses."]])
* insert ConceptTranslation(#symptomAndLungCancerCareStatus, [["No symptoms and no ongoing care because of lung cancer"]], [["States whether the person has no symptoms of lung cancer and is not in treatment or aftercare because of it."]])
* insert ConceptTranslation(#medicalSuitabilityProfile, [["Medical suitability profile"]], [["Assessment by a physician whether the person is medically suitable for the screening and for a possible treatment of lung cancer."]])
* insert ConceptTranslation(#eligibilityCheckResult, [["Result of the eligibility check"]], [["Result of the check whether all requirements for the screening examination are met."]])
* insert ConceptTranslation(#screeningEpisode, [["Participation in the screening (episode)"]], [["All examination rounds of a person in the lung cancer screening."]])
* insert ConceptTranslation(#participationDecision, [["Decision on participation"]], [["Decision of the person after the information whether to take part in the lung cancer screening."]])
* insert ConceptTranslation(#screeningInformationConsultation, [["Information consultation (first consultation)"]], [["Conversation about benefit, limits and risks of the examination before the lung cancer screening."]])
* insert ConceptTranslation(#patientInformationLeafletProvided, [["Handover of the information for insured persons"]], [["Handover of the information of the Federal Joint Committee on the lung cancer screening."]])
* insert ConceptTranslation(#tobaccoCessationOfferScreening, [["Information and offer on tobacco cessation"]], [["Information of the person about the options of tobacco cessation and the response to an offer."]])
* insert ConceptTranslation(#justifyingIndication, [["Justifying indication"]], [["Decision before the examination whether the low-dose CT is justified for this person."]])
* insert ConceptTranslation(#ldctInformedConsent, [["Information and consent on the CT"]], [["Information by radiology and decision of the person on the low-dose CT."]])
* insert ConceptTranslation(#resultCommunicationToPatient, [["Transmission of the report of the findings"]], [["Transmission of the structured report of the findings to the person or to the reporting practice."]])
* insert ConceptTranslation(#abnormalResultDiscussion, [["Discussion of a finding that needs a work-up"]], [["Conversation with the person about a finding that needs a work-up and the necessary steps."]])
* insert ConceptTranslation(#clarificationReferral, [["Referral to the work-up"]], [["Referral that starts the work-up after a result that needs one."]])

// The requirements in the words of the questionnaire of the eligibility check.
CodeSystem: MiHUB_CS_Screening_EligibilityCriterion
Id: mihub-cs-screening-eligibility-criterion
Title: "Voraussetzungen der Früherkennung"
Description: "Einzelne Voraussetzungen, die vor der Früherkennungsuntersuchung geprüft werden (LuKrFrühErkV, § 2 Abs. 1 und KFE-RL, Paragraf 38)."
* insert DraftArtifact([["Requirements of the screening"]], [["Single requirements that are checked before the screening examination (LuKrFrühErkV section 2 (1) and KFE-RL section 38)."]])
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
* insert DraftArtifact([["Sections of the report of the referring practice"]], [["Sections of the medical report before the screening (KFE-RL sections 39 no. 1 and 40)."]])
* ^caseSensitive = true
* #smoking "Zigarettenkonsum" "Anrechenbare Rauchdauer und Packungsjahre."
* #suitability "Medizinisches Eignungsprofil" "Urteil zur Eignung mit der dafür wichtigen Anamnese."
* #information "Bestätigung der Information" "Bestätigung, dass die Person mündlich, in Textform und zur Tabakentwöhnung informiert wurde."
* #qualification "Selbsterklärung zur Qualifikation" "Erklärung der berichtenden Person zur eigenen Qualifikation."
* insert ConceptTranslation(#smoking, [["Cigarette consumption"]], [["Creditable smoking duration and pack-years."]])
* insert ConceptTranslation(#suitability, [["Medical suitability profile"]], [["Judgement on the suitability with the relevant medical history."]])
* insert ConceptTranslation(#information, [["Confirmation of the information"]], [["Confirmation that the person was informed orally, in text form and about tobacco cessation."]])
* insert ConceptTranslation(#qualification, [["Self-declaration on the qualification"]], [["Declaration of the reporting person on their own qualification."]])

// The catalogue names the reasons and has no standard code for them (issue I4 of
// screeningInvitation).
CodeSystem: MiHUB_CS_Screening_InvitationReason
Id: mihub-cs-screening-invitation-reason
Title: "Anlässe einer Mitteilung zur Früherkennung"
Description: "Anlässe, aus denen eine Praxis oder Radiologie eine Person auf die Früherkennung anspricht. Die Liste ist fachlich zu bestätigen."
* insert DraftArtifact([["Reasons for a message about the screening"]], [["Reasons for which a practice or radiology addresses a person about the screening. The list needs clinical confirmation."]])
* ^caseSensitive = true
* #first-notice "Erster Hinweis" "Die Person wird zum ersten Mal auf die Früherkennung hingewiesen."
* #annual-examination "Jährliche Untersuchung" "Die nächste reguläre Untersuchung ist fällig."
* #control-examination "Kontrolluntersuchung" "Nach einem kontrollbedürftigen Befund ist eine vorgezogene Untersuchung fällig."
* #suitability-review "Erneute Prüfung der medizinischen Eignung" "Die medizinische Eignung ist erneut zu prüfen."
* insert ConceptTranslation(#first-notice, [["First notice"]], [["The person is told about the screening for the first time."]])
* insert ConceptTranslation(#annual-examination, [["Annual examination"]], [["The next regular examination is due."]])
* insert ConceptTranslation(#control-examination, [["Control examination"]], [["An earlier examination is due after a finding that needs a control."]])
* insert ConceptTranslation(#suitability-review, [["Review of the medical suitability"]], [["The medical suitability has to be checked again."]])

// The catalogue derives these reasons from the regulation and the KFE-RL and adds the
// wish of the person. It has standard codes for single reasons only.
CodeSystem: MiHUB_CS_Screening_EpisodeEndReason
Id: mihub-cs-screening-episode-end-reason
Title: "Gründe für das Ende der Teilnahme"
Description: "Gründe, aus denen die Teilnahme an der Früherkennung endet. Bis auf den Wunsch der Person sind sie aus LuKrFrühErkV und KFE-RL abgeleitet. Die Liste ist fachlich zu bestätigen."
* insert DraftArtifact([["Reasons for the end of the participation"]], [["Reasons for which the participation in the screening ends. Except for the wish of the person they are derived from LuKrFrühErkV and KFE-RL. The list needs clinical confirmation."]])
* ^caseSensitive = true
* #age-limit "Altersgrenze erreicht" "Das 76. Lebensjahr ist vollendet."
* #smoking-criteria-not-met "Voraussetzungen zum Zigarettenkonsum nicht mehr erfüllt" "Rauchdauer oder Packungsjahre reichen nach der Zählregel nicht mehr aus."
* #not-suitable "Medizinische Eignung nicht mehr gegeben" "Die Person ist gesundheitlich nicht mehr für die Früherkennung geeignet."
* #lung-cancer-or-suspicion "Lungenkrebs oder konkreter Verdacht" "Die Person wechselt in die kurative Versorgung."
* #own-wish "Wunsch der Person" "Die Person möchte nicht weiter teilnehmen."
* insert ConceptTranslation(#age-limit, [["Age limit reached"]], [["The 76th year of life is completed."]])
* insert ConceptTranslation(#smoking-criteria-not-met, [["Requirements on cigarette consumption no longer met"]], [["Smoking duration or pack-years are no longer sufficient according to the counting rule."]])
* insert ConceptTranslation(#not-suitable, [["No longer medically suitable"]], [["The person is no longer medically suitable for the screening."]])
* insert ConceptTranslation(#lung-cancer-or-suspicion, [["Lung cancer or concrete suspicion"]], [["The person moves to curative care."]])
* insert ConceptTranslation(#own-wish, [["Wish of the person"]], [["The person does not want to take part any longer."]])

// The purposes come from recommendation 5.13 of the S3 guideline. Research has a code
// of HL7, see MiHUB_VS_Screening_DataUsePurpose.
CodeSystem: MiHUB_CS_Screening_DataUsePurpose
Id: mihub-cs-screening-data-use-purpose
Title: "Zwecke der weiteren Datennutzung ohne Standardcode"
Description: "Zwecke, für die eine Person in die weitere Nutzung ihrer Daten einwilligen kann und für die es keinen Standardcode gibt."
* insert DraftArtifact([["Purposes of the further use of data without a standard code"]], [["Purposes for which a person can consent to the further use of their data and for which there is no standard code."]])
* ^caseSensitive = true
* #central-storage "Zentrale Speicherung" "Zentrale Speicherung der Daten aus der Früherkennung und der Behandlung danach."
* #registry-comparison "Abgleich mit Registern" "Abgleich mit Einwohnermeldeämtern und Krebsregistern."
* insert ConceptTranslation(#central-storage, [["Central storage"]], [["Central storage of the data from the screening and the treatment after it."]])
* insert ConceptTranslation(#registry-comparison, [["Comparison with registries"]], [["Comparison with residents' registration offices and cancer registries."]])

CodeSystem: MiHUB_CS_Screening_JustifyingIndication
Id: mihub-cs-screening-justifying-indication
Title: "Ergebnis der rechtfertigenden Indikation"
Description: "Antworten zum Datenelement justifyingIndication des Katalogs der Datenelemente Lungenkrebs."
* insert DraftArtifact([["Result of the justifying indication"]], [["Answers for the data element justifyingIndication of the catalogue of lung cancer data elements."]])
* ^caseSensitive = true
* #gestellt "Rechtfertigende Indikation gestellt" "Die Niedrigdosis-CT ist bei dieser Person gerechtfertigt."
* #nicht-gestellt "Rechtfertigende Indikation nicht gestellt" "Die Niedrigdosis-CT ist bei dieser Person nicht gerechtfertigt."
* insert ConceptTranslation(#gestellt, [["Justifying indication given"]], [["The low-dose CT is justified for this person."]])
* insert ConceptTranslation(#nicht-gestellt, [["Justifying indication not given"]], [["The low-dose CT is not justified for this person."]])

// The catalogue names codes of SNOMED CT for the first two. They are not in the
// allowlist yet. It has no standard code for the withdrawal.
CodeSystem: MiHUB_CS_Screening_CtConsent
Id: mihub-cs-screening-ct-consent
Title: "Entscheidung über die Niedrigdosis-CT"
Description: "Antworten zum Datenelement ldctInformedConsent des Katalogs der Datenelemente Lungenkrebs."
* insert DraftArtifact([["Decision on the low-dose CT"]], [["Answers for the data element ldctInformedConsent of the catalogue of lung cancer data elements."]])
* ^caseSensitive = true
* #erteilt "Einwilligung erteilt" "Die Person willigt in die Untersuchung ein."
* #abgelehnt "Einwilligung abgelehnt" "Die Person lehnt die Untersuchung ab."
* #widerrufen "Einwilligung widerrufen" "Die Person widerruft eine früher erteilte Einwilligung."
* insert ConceptTranslation(#erteilt, [["Consent given"]], [["The person consents to the examination."]])
* insert ConceptTranslation(#abgelehnt, [["Consent refused"]], [["The person refuses the examination."]])
* insert ConceptTranslation(#widerrufen, [["Consent withdrawn"]], [["The person withdraws a consent given earlier."]])
