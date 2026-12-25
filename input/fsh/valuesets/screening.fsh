// One value set per code system of the eligibility check.

ValueSet: MiHUB_VS_Screening_SymptomStatus
Id: mihub-vs-screening-symptom-status
Title: "Auswahl zu Symptomen und Behandlung"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_SymptomStatus."
* insert ScreeningArtifact([["Selection for symptoms and treatment"]], [["All codes of the CodeSystem MiHUB_CS_Screening_SymptomStatus."]])
* include codes from system MiHUB_CS_Screening_SymptomStatus

ValueSet: MiHUB_VS_Screening_MedicalSuitability
Id: mihub-vs-screening-medical-suitability
Title: "Auswahl zur medizinischen Eignung"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_MedicalSuitability."
* insert ScreeningArtifact([["Selection for medical suitability"]], [["All codes of the CodeSystem MiHUB_CS_Screening_MedicalSuitability."]])
* include codes from system MiHUB_CS_Screening_MedicalSuitability

ValueSet: MiHUB_VS_Screening_EligibilityResult
Id: mihub-vs-screening-eligibility-result
Title: "Auswahl zum Ergebnis der Zulässigkeitsprüfung"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_EligibilityResult."
* insert ScreeningArtifact([["Selection for the result of the eligibility check"]], [["All codes of the CodeSystem MiHUB_CS_Screening_EligibilityResult."]])
* include codes from system MiHUB_CS_Screening_EligibilityResult

ValueSet: MiHUB_VS_Screening_EligibilityCriterion
Id: mihub-vs-screening-eligibility-criterion
Title: "Auswahl der Voraussetzungen"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_EligibilityCriterion."
* insert ScreeningArtifact([["Selection of the requirements"]], [["All codes of the CodeSystem MiHUB_CS_Screening_EligibilityCriterion."]])
* include codes from system MiHUB_CS_Screening_EligibilityCriterion

ValueSet: MiHUB_VS_Screening_ParticipationDecision
Id: mihub-vs-screening-participation-decision
Title: "Auswahl zur Teilnahmeentscheidung"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_ParticipationDecision."
* insert ScreeningArtifact([["Selection for the decision on participation"]], [["All codes of the CodeSystem MiHUB_CS_Screening_ParticipationDecision."]])
* include codes from system MiHUB_CS_Screening_ParticipationDecision

ValueSet: MiHUB_VS_Screening_CessationOffer
Id: mihub-vs-screening-cessation-offer
Title: "Auswahl zum Angebot der Tabakentwöhnung"
Description: "Alle Codes des CodeSystems MiHUB_CS_Screening_CessationOffer."
* insert ScreeningArtifact([["Selection for the offer on tobacco cessation"]], [["All codes of the CodeSystem MiHUB_CS_Screening_CessationOffer."]])
* include codes from system MiHUB_CS_Screening_CessationOffer

ValueSet: MiHUB_VS_Screening_InformationType
Id: mihub-vs-screening-information-type
Title: "Auswahl der Art der Information"
Description: "Informationsgespräch oder Aushändigung der Versicherteninformation."
* insert ScreeningArtifact([["Selection of the kind of information"]], [["Information consultation or handover of the information for insured persons."]])
* MiHUB_CS_Screening_DataElement#screeningInformationConsultation "Informationsgespräch (Erstberatung)"
* MiHUB_CS_Screening_DataElement#patientInformationLeafletProvided "Aushändigung der Versicherteninformation"
