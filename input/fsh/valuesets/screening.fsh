// One value set per code system of the screening and three selections from code
// systems of HL7.

ValueSet: MiHUB_VS_Screening_SymptomStatus
Id: mihub-vs-screening-symptom-status
Title: "Auswahl zu Symptomen und Behandlung"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_SymptomStatus."
* insert DraftArtifact([["Selection for symptoms and treatment"]], [["All codes of the CodeSystem MiHUB_CS_Screening_SymptomStatus."]])
* include codes from system MiHUB_CS_Screening_SymptomStatus

ValueSet: MiHUB_VS_Screening_MedicalSuitability
Id: mihub-vs-screening-medical-suitability
Title: "Auswahl zur medizinischen Eignung"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_MedicalSuitability."
* insert DraftArtifact([["Selection for medical suitability"]], [["All codes of the CodeSystem MiHUB_CS_Screening_MedicalSuitability."]])
* include codes from system MiHUB_CS_Screening_MedicalSuitability

ValueSet: MiHUB_VS_Screening_EligibilityResult
Id: mihub-vs-screening-eligibility-result
Title: "Auswahl zum Ergebnis der Zulässigkeitsprüfung"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_EligibilityResult."
* insert DraftArtifact([["Selection for the result of the eligibility check"]], [["All codes of the CodeSystem MiHUB_CS_Screening_EligibilityResult."]])
* include codes from system MiHUB_CS_Screening_EligibilityResult

ValueSet: MiHUB_VS_Screening_EligibilityCriterion
Id: mihub-vs-screening-eligibility-criterion
Title: "Auswahl der Voraussetzungen"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_EligibilityCriterion."
* insert DraftArtifact([["Selection of the requirements"]], [["All codes of the CodeSystem MiHUB_CS_Screening_EligibilityCriterion."]])
* include codes from system MiHUB_CS_Screening_EligibilityCriterion

ValueSet: MiHUB_VS_Screening_ParticipationDecision
Id: mihub-vs-screening-participation-decision
Title: "Auswahl zur Teilnahmeentscheidung"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_ParticipationDecision."
* insert DraftArtifact([["Selection for the decision on participation"]], [["All codes of the CodeSystem MiHUB_CS_Screening_ParticipationDecision."]])
* include codes from system MiHUB_CS_Screening_ParticipationDecision

ValueSet: MiHUB_VS_Screening_CessationOffer
Id: mihub-vs-screening-cessation-offer
Title: "Auswahl zum Angebot der Tabakentwöhnung"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_CessationOffer."
* insert DraftArtifact([["Selection for the offer on tobacco cessation"]], [["All codes of the CodeSystem MiHUB_CS_Screening_CessationOffer."]])
* include codes from system MiHUB_CS_Screening_CessationOffer

ValueSet: MiHUB_VS_Screening_InformationType
Id: mihub-vs-screening-information-type
Title: "Auswahl der Art der Information"
Description: "Informationsgespräch oder Aushändigung der Versicherteninformation."
* insert DraftArtifact([["Selection of the kind of information"]], [["Information consultation or handover of the information for insured persons."]])
* MiHUB_CS_Screening_DataElement#screeningInformationConsultation
* MiHUB_CS_Screening_DataElement#patientInformationLeafletProvided

ValueSet: MiHUB_VS_Screening_InvitationReason
Id: mihub-vs-screening-invitation-reason
Title: "Auswahl der Anlässe einer Mitteilung"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_InvitationReason."
* insert DraftArtifact([["Selection of the reasons for a message"]], [["All codes of the CodeSystem MiHUB_CS_Screening_InvitationReason."]])
* include codes from system MiHUB_CS_Screening_InvitationReason

// The catalogue uses three values of the status list of FHIR.
ValueSet: MiHUB_VS_Screening_EpisodeStatus
Id: mihub-vs-screening-episode-status
Title: "Auswahl des Status der Teilnahme"
Description: "Aktiv, ausgesetzt oder beendet. Die Codes stammen aus der Statusliste von FHIR."
* insert DraftArtifact([["Selection of the status of the participation"]], [["Active, on hold or finished. The codes come from the status list of FHIR."]])
* http://hl7.org/fhir/episode-of-care-status#active
* http://hl7.org/fhir/episode-of-care-status#onhold
* http://hl7.org/fhir/episode-of-care-status#finished

ValueSet: MiHUB_VS_Screening_EpisodeEndReason
Id: mihub-vs-screening-episode-end-reason
Title: "Auswahl der Gründe für das Ende"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_EpisodeEndReason."
* insert DraftArtifact([["Selection of the reasons for the end"]], [["All codes of the CodeSystem MiHUB_CS_Screening_EpisodeEndReason."]])
* include codes from system MiHUB_CS_Screening_EpisodeEndReason

ValueSet: MiHUB_VS_Screening_DataUsePurpose
Id: mihub-vs-screening-data-use-purpose
Title: "Auswahl der Zwecke der weiteren Datennutzung"
Description: "Zentrale Speicherung, Abgleich mit Registern oder Forschung. Die Forschung trägt den Code HRESCH aus v3-ActReason."
* insert DraftArtifact([["Selection of the purposes of the further use of data"]], [["Central storage, comparison with registries or research. Research carries the code HRESCH of v3-ActReason."]])
* include codes from system MiHUB_CS_Screening_DataUsePurpose
* http://terminology.hl7.org/CodeSystem/v3-ActReason#HRESCH

ValueSet: MiHUB_VS_Screening_JustifyingIndication
Id: mihub-vs-screening-justifying-indication
Title: "Auswahl zur rechtfertigenden Indikation"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_JustifyingIndication."
* insert DraftArtifact([["Selection for the justifying indication"]], [["All codes of the CodeSystem MiHUB_CS_Screening_JustifyingIndication."]])
* include codes from system MiHUB_CS_Screening_JustifyingIndication

ValueSet: MiHUB_VS_Screening_CtConsent
Id: mihub-vs-screening-ct-consent
Title: "Auswahl zur Einwilligung in die Niedrigdosis-CT"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_CtConsent."
* insert DraftArtifact([["Selection for the consent to the low-dose CT"]], [["All codes of the CodeSystem MiHUB_CS_Screening_CtConsent."]])
* include codes from system MiHUB_CS_Screening_CtConsent

ValueSet: MiHUB_VS_Screening_ConversationMode
Id: mihub-vs-screening-conversation-mode
Title: "Auswahl der Form eines Gesprächs"
Description: "Persönlich, am Telefon oder per Video. Die Codes stammen aus v3-ParticipationMode."
* insert DraftArtifact([["Selection of the kind of conversation"]], [["In person, by telephone or by video. The codes come from v3-ParticipationMode."]])
* http://terminology.hl7.org/CodeSystem/v3-ParticipationMode#FACE
* http://terminology.hl7.org/CodeSystem/v3-ParticipationMode#PHONE
* http://terminology.hl7.org/CodeSystem/v3-ParticipationMode#VIDEOCONF
