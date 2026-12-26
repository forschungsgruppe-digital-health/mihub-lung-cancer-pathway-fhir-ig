// Module palliative: workflow of the sub-pathway and one activity per step.
// Steps, branchings, participants and order come from the BPMN model
// lung-cancer-palliative-care-pathway, v0.7.0-rc.3 (CC BY-SA 4.0). Message flows
// between the participants count as order. Inputs and outputs are data
// elements of the catalogue. mappings/catalogue-steps.csv holds its references
// to the model, mappings/step-data-elements.csv the basis of all other entries.
// The direction is a proposal of the AI, see docs/analysis/A4-inputs-and-outputs.md.
// scripts/step-sources.mjs writes the lines with the guidelines and regulations.
// The model is an unfinished draft without acceptance. No clinical review yet.

Instance: mihub-pd-palliative-workflow
InstanceOf: MiHUB_PR_Pathway_WorkflowDefinition
Usage: #definition
Title: "Ablauf der Palliativversorgung"
Description: "Ablauf des Teilpfads Palliativversorgung von der gesicherten, nicht heilbaren Diagnose bis zur Sterbephase. Entwurf aus einem unfertigen BPMN-Modell ohne Abnahme."
* insert PlanMetadata(mihub-pd-palliative-workflow, MiHUB_PD_Palliative_Workflow, [["Ablauf der Palliativversorgung"]], [["Sequence of the palliative care"]], [["Ablauf des Teilpfads Palliativversorgung von der gesicherten, nicht heilbaren Diagnose bis zur Sterbephase. Entwurf aus einem unfertigen BPMN-Modell ohne Abnahme."]], [["Sequence of the sub-pathway palliative care from the confirmed, incurable diagnosis to the dying phase. Draft from an unfinished BPMN model without acceptance."]])
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* insert BpmnModel(lung-cancer-palliative-care-pathway)
* insert Branching(start-of-care, all, [["Parallele Zweige"]], [["Parallel branches"]])
* insert Note([["Beginn: Die Diagnose ist gesichert und nicht heilbar."]], [["Start: the diagnosis is confirmed and not curable."]])
* insert BpmnGateway(lung-cancer-palliative-care-pathway, Gateway_1q5ph3b)
* insert Actor(practitioner, [[Onkologie / Pneumologie]], [[Oncology / pneumology]])
* insert StartEvent(Event_1p7m63o)
* insert UnnamedBranch(start-of-care-1)
* insert BranchBefore(offer)
* insert UnnamedBranch(start-of-care-2)
* insert BranchBefore(needs-assessment)
* insert Step(offer, [["Angebot von Palliativberatung und -versorgung"]], [["Offer of palliative care counselling and palliative care"]])
* insert Note([["Innerhalb der ersten 2 Monate, parallel zur Symptom- und Bedürfniserhebung. Lehnt die Person ab, folgt beim nächsten Kontakt ein Rücksprung zu diesem Schritt."]], [["Within the first 2 months, in parallel with the assessment of symptoms and needs. If the person declines, the sequence returns to this step at the next contact."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_16dcpgg)
* insert SourceS3Lung([[Empfehlungen 8.2 und 8.3]])
* insert SourceS3Palliative([[Empfehlung 5.1]])
* insert SourceS3Palliative([[Empfehlungen 5.32, 6.1 und 6.4 bis 6.6]])
* insert ProposedSource
* insert Actor(practitioner, [[Onkologie / Pneumologie]], [[Oncology / pneumology]])
* insert Before(offer-accepted)
* insert DataOutput(Treatment, earlyPalliativeReferral, ServiceRequest, [["Frühzeitige palliativmedizinische Mitbetreuung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-offer"
* insert Branching(offer-accepted, exactly-one, [["Patient:in nimmt Angebot an?"]], [["Does the patient accept the offer?"]])
* insert BpmnGateway(lung-cancer-palliative-care-pathway, Gateway_1d40pgg)
* insert Actor(practitioner, [[Onkologie / Pneumologie]], [[Oncology / pneumology]])
* insert Branch(offer-accepted-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(classify-complexity)
* insert Branch(offer-accepted-no, [["Nein"]], [["No"]])
* insert BranchNote([["Rücksprung: zum Angebot beim nächsten Kontakt."]], [["Return: to the offer at the next contact."]])
* insert Step(needs-assessment, [["Symptom- und Bedürfniserhebung"]], [["Assessment of symptoms and needs"]])
* insert Note([["Rücksprung hierher: zu jeder erneuten Bewertung."]], [["Return to this step: for every re-evaluation."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_063e0pm)
* insert SourceS3Lung([[Empfehlung 8.4]])
* insert SourceS3Palliative([[Empfehlungen 5.1 und 5.2]])
* insert SourceS3Lung([[Empfehlungen 7.10, 8.6 und 14.1]])
* insert ProposedSource
* insert SourceS3Palliative([[Empfehlungen 6.7, 6.8, 7.4, 7.6, 7.7, 20.3, 20.5 und 20.6]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Before(classify-complexity)
* insert DataOutput(Palliative, symptomAssessmentInstrument, QuestionnaireResponse, [["Symptomerfassungs-Instrument"]])
* insert DataOutput(Palliative, painIntensityNrs, Observation, [["Tumorschmerz-Intensität (NRS 0–10)"]])
* insert DataOutput(Palliative, painType, Condition, [["Schmerztyp"]])
* insert DataOutput(Palliative, dyspneaIntensityNrs, Observation, [["Atemnot-Intensität (NRS 0–10)"]])
* insert DataOutput(Palliative, anxietyHadsScore, Observation, [["HADS-A Angstscore"]])
* insert DataOutput(Palliative, phq9DepressionScore, Observation, [["PHQ-9 Depressionsscore"]])
* insert DataOutput(Palliative, spiritualNeedsAssessment, Procedure, [["Spiritueller Bedarf erfasst"]])
* insert DataOutput(Palliative, qualityOfLifeScore, Observation, [["Lebensqualität (Selbsteinschätzung) in der Palliativversorgung"]])
* insert DataOutput(Treatment, patientReportedSymptomWeb, QuestionnaireResponse, [["Web-basierte Selbsteinschätzung von Symptomen (PROM)"]])
* insert DataOutput(PrimaryCare, mentalHealthStatus, Observation, [["Mentale und psychische Situation"]])
* insert DataOutput(PrimaryCare, socialSituation, Observation, [["Soziale Situation"]])
* insert DataOutput(PrimaryCare, standardizedAssessmentScore, Observation, [["Standardisiertes Assessment (Score)"]])
* insert DataOutput(Palliative, wishToDie, Observation, [["Todeswunsch"]])
* insert DataOutput(Palliative, caregiverBurden, Observation, [["Belastungserfassung Angehörige (Instrument)"]])
* insert DataOutput(Palliative, caregiverBurdenScore, Observation, [["Belastungsscore Angehörige (Zarit / HPS)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-needs-assessment"
* insert Step(classify-complexity, [["Komplexität einstufen"]], [["Classify the complexity"]])
* insert Note([["Grundlage sind laut Modell Bedürfnisse und Belastungen, Funktionsstatus und Krankheitsphase."]], [["According to the model the basis is needs and burdens, the functional status and the phase of the illness."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_1s9kslt)
* insert SourceS3Palliative([[Empfehlungen 5.3 und 5.4]])
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Before(basic-care)
* insert DataInput(Palliative, symptomAssessmentInstrument, QuestionnaireResponse, [["Symptomerfassungs-Instrument"]])
* insert DataInput(Palliative, spiritualNeedsAssessment, Procedure, [["Spiritueller Bedarf erfasst"]])
* insert DataInput(Palliative, caregiverBurden, Observation, [["Belastungserfassung Angehörige (Instrument)"]])
* insert DataInput(Palliative, functionalStatus, Observation, [["Funktionsstatus (AKPS / ECOG)"]])
* insert DataInput(Palliative, illnessPhase, Observation, [["Krankheitsphase"]])
* insert DataInput(Palliative, caregiverBurdenScore, Observation, [["Belastungsscore Angehörige (Zarit / HPS)"]])
* insert DataOutput(Palliative, complexityLevel, Observation, [["Komplexität der Versorgungssituation"]])
* insert DataOutput(Palliative, palliativeCareTier, Observation, [["Stufe der Palliativversorgung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-classify-complexity"
* insert Branching(basic-care, one-or-more, [["Ein oder mehrere Zweige"]], [["One or more branches"]])
* insert BpmnGateway(lung-cancer-palliative-care-pathway, Gateway_1uiml6f)
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert UnnamedBranch(basic-care-1)
* insert BranchBefore(goals-of-care)
* insert UnnamedBranch(basic-care-2)
* insert BranchBefore(symptom-management)
* insert UnnamedBranch(basic-care-3)
* insert BranchBefore(advance-care-planning)
* insert UnnamedBranch(basic-care-4)
* insert BranchBefore(coordination)
* insert Step(goals-of-care, [["Partizipative Therapiezielfindung und -dokumentation"]], [["Shared setting and documentation of the goals of care"]])
* insert Note([["Teil der palliativmedizinischen Basisversorgung. Das Modell lässt eine Auswahl der Maßnahmen zu."]], [["Part of the basic palliative care. The model allows a selection of the measures."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_0opq8yz)
* insert SourceS3Palliative([[Empfehlungen 5.5, 8.1 bis 8.4 und 8.7 bis 8.10]])
* insert SourceS3Palliative([[Empfehlungen 6.9, 6.10, 7.8, 8.5, 8.6 und 8.11 bis 8.13]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Before(therapy-planning)
* insert DataInput(PrimaryCare, patientGoalsAndPreferences, Goal, [["Zielsetzungen und Wünsche der Patient:in"]])
* insert DataOutput(Palliative, treatmentDecisionDocumentation, DocumentReference, [["Dokumentation der Entscheidungen und Maßnahmen zur Behandlung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-goals-of-care"
* insert Step(therapy-planning, [["Therapieplanung und -durchführung"]], [["Planning and delivery of the therapy"]])
* insert Note([["Teil der palliativmedizinischen Basisversorgung. Das Modell lässt eine Auswahl der Maßnahmen zu. Folgt auf die Therapiezielfindung. Rücksprung: Sind weitere Angebote der Palliativversorgung nicht angezeigt, folgt die erneute Symptom- und Bedürfniserhebung."]], [["Part of the basic palliative care. The model allows a selection of the measures. Follows the setting of the goals of care. Return: if no further offers of palliative care are indicated, the assessment of symptoms and needs follows again."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_16z3mse)
* insert SourceS3Palliative([[Empfehlung 5.5]])
* insert SourceS3Palliative([[Empfehlung 5.32]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Before(further-care-indicated)
* insert DataInput(Palliative, treatmentDecisionDocumentation, DocumentReference, [["Dokumentation der Entscheidungen und Maßnahmen zur Behandlung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-therapy-planning"
* insert Step(symptom-management, [["Symptommanagement"]], [["Management of the symptoms"]])
* insert Note([["Teil der palliativmedizinischen Basisversorgung. Das Modell lässt eine Auswahl der Maßnahmen zu. Rücksprung: Sind weitere Angebote der Palliativversorgung nicht angezeigt, folgt die erneute Symptom- und Bedürfniserhebung."]], [["Part of the basic palliative care. The model allows a selection of the measures. Return: if no further offers of palliative care are indicated, the assessment of symptoms and needs follows again."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_1w4tfno)
* insert SourceS3Palliative([[Empfehlung 5.5]])
* insert SourceS3Lung([[Empfehlungen 8.5 und 14.2 bis 14.5]])
* insert ProposedSource
* insert SourceS3Palliative([[Kapitel 9 bis 20, Empfehlung 4.4]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Before(further-care-indicated)
* insert DataInput(Palliative, symptomAssessmentInstrument, QuestionnaireResponse, [["Symptomerfassungs-Instrument"]])
* insert DataOutput(Palliative, opioidDailyOmme, Observation, [["Opioid-Tagesdosis (oMME)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-symptom-management"
* insert Step(advance-care-planning, [["Vorausschauende Versorgungsplanung (ACP)"]], [["Advance care planning (ACP)"]])
* insert Note([["Teil der palliativmedizinischen Basisversorgung. Das Modell lässt eine Auswahl der Maßnahmen zu. Der Schritt kann sich laut Modell wiederholen. Rücksprung: Sind weitere Angebote der Palliativversorgung nicht angezeigt, folgt die erneute Symptom- und Bedürfniserhebung."]], [["Part of the basic palliative care. The model allows a selection of the measures. According to the model the step can repeat. Return: if no further offers of palliative care are indicated, the assessment of symptoms and needs follows again."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_0ee5z57)
* insert SourceS3Palliative([[Empfehlungen 5.5, 6.11 und 6.12]])
* insert SourceS3Lung([[Empfehlungen 7.7 und 7.8]])
* insert ProposedSource
* insert SourceS3Palliative([[Empfehlungen 6.13 und 6.14]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Before(further-care-indicated)
* insert DataOutput(Palliative, advanceCarePlanning, Procedure, [["Vorausschauende Versorgungsplanung (Advance Care Planning)"]])
* insert DataOutput(Palliative, advanceDirectiveDocument, Consent, [["Patientenverfügung / Vorsorgevollmacht"]])
* insert DataOutput(PrimaryCare, patientGoalsAndPreferences, Goal, [["Zielsetzungen und Wünsche der Patient:in"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-advance-care-planning"
* insert Step(coordination, [["Behandlungskoordination"]], [["Coordination of the care"]])
* insert Note([["Teil der palliativmedizinischen Basisversorgung. Das Modell lässt eine Auswahl der Maßnahmen zu. Rücksprung: Sind weitere Angebote der Palliativversorgung nicht angezeigt, folgt die erneute Symptom- und Bedürfniserhebung."]], [["Part of the basic palliative care. The model allows a selection of the measures. Return: if no further offers of palliative care are indicated, the assessment of symptoms and needs follows again."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_0p33whs)
* insert SourceS3Palliative([[Empfehlung 5.5]])
* insert SourceS3Lung([[Empfehlung 8.5]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Before(further-care-indicated)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-coordination"
* insert Branching(further-care-indicated, exactly-one, [["Einbeziehung APV und/oder SPV indiziert?"]], [["Involvement of APV and/or SPV indicated?"]])
* insert BpmnGateway(lung-cancer-palliative-care-pathway, Gateway_1c13kir)
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Branch(further-care-indicated-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(overall-complexity)
* insert Branch(further-care-indicated-no, [["Nein"]], [["No"]])
* insert BranchNote([["Rücksprung: zur erneuten Symptom- und Bedürfniserhebung."]], [["Return: to the assessment of symptoms and needs."]])
* insert Branching(overall-complexity, one-or-more, [["Komplexität der Gesamtsituation?"]], [["Complexity of the overall situation?"]])
* insert BpmnGateway(lung-cancer-palliative-care-pathway, Gateway_17axhj6)
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Branch(overall-complexity-medium, [["Mittlere Komplexität (APV indiziert)"]], [["Medium complexity (APV indicated)"]])
* insert BranchBefore(facilitate-goals)
* insert Branch(overall-complexity-high, [["Hohe Komplexität (SPV indiziert)"]], [["High complexity (SPV indicated)"]])
* insert BranchBefore(support-necessary)
* insert Branching(support-necessary, exactly-one, [["Unterstützung der Primärbehandelnden notwendig?"]], [["Support for the primary treating team necessary?"]])
* insert BpmnGateway(lung-cancer-palliative-care-pathway, Gateway_1digeuf)
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Branch(support-necessary-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(consultation)
* insert Branch(support-necessary-no, [["Nein"]], [["No"]])
* insert BranchBefore(diagnose-dying-phase)
* insert Branching(consultation, one-or-more, [["Ein oder mehrere Zweige"]], [["One or more branches"]])
* insert BpmnGateway(lung-cancer-palliative-care-pathway, Gateway_0m1xpsg)
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert UnnamedBranch(consultation-1)
* insert BranchBefore(support-team)
* insert UnnamedBranch(consultation-2)
* insert BranchBefore(case-assessment)
* insert UnnamedBranch(consultation-3)
* insert BranchBefore(supervision)
* insert Step(facilitate-goals, [["Moderation einer differenzierten Therapiezielfindung"]], [["Facilitation of a differentiated setting of the goals of care"]])
* insert Note([["Bedingung: Die Komplexität ist mittel, die allgemeine Palliativversorgung (APV) ist angezeigt. Danach folgt ein Rücksprung zur erneuten Symptom- und Bedürfniserhebung."]], [["Condition: the complexity is medium, general palliative care (APV) is indicated. Then the sequence returns to the assessment of symptoms and needs."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_0s7p9sh)
* insert SourceS3Palliative([[Empfehlung 5.6]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert DataInput(Palliative, complexityLevel, Observation, [["Komplexität der Versorgungssituation"]])
* insert DataInput(Palliative, palliativeCareTier, Observation, [["Stufe der Palliativversorgung"]])
* insert DataInput(PrimaryCare, patientGoalsAndPreferences, Goal, [["Zielsetzungen und Wünsche der Patient:in"]])
* insert DataOutput(Palliative, treatmentDecisionDocumentation, DocumentReference, [["Dokumentation der Entscheidungen und Maßnahmen zur Behandlung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-facilitate-goals"
* insert Step(support-team, [["Unterstützung der Primärbehandelnden"]], [["Support for the primary treating team"]])
* insert Note([["Teil der palliativmedizinischen Beratung. Bedingung: Die Komplexität ist hoch, und die Primärbehandelnden brauchen Unterstützung."]], [["Part of the palliative care consultation. Condition: the complexity is high and the primary treating team needs support."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_0lx1jnv)
* insert SourceS3Palliative([[Empfehlungen 5.7, 5.13 bis 5.15, 5.21 und 5.22]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Before(diagnose-dying-phase)
* insert DataInput(Palliative, complexityLevel, Observation, [["Komplexität der Versorgungssituation"]])
* insert DataInput(Palliative, palliativeCareTier, Observation, [["Stufe der Palliativversorgung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-support-team"
* insert Step(case-assessment, [["Multiprofessionelle Fallbewertung und -dokumentation"]], [["Multiprofessional assessment and documentation of the case"]])
* insert Note([["Teil der palliativmedizinischen Beratung. Bedingung: Die Komplexität ist hoch, und die Primärbehandelnden brauchen Unterstützung."]], [["Part of the palliative care consultation. Condition: the complexity is high and the primary treating team needs support."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_0kalheo)
* insert SourceS3Palliative([[Empfehlungen 5.16 und 5.19]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Before(diagnose-dying-phase)
* insert DataInput(Palliative, complexityLevel, Observation, [["Komplexität der Versorgungssituation"]])
* insert DataInput(Palliative, palliativeCareTier, Observation, [["Stufe der Palliativversorgung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-case-assessment"
* insert Step(supervision, [["Angebot externer Supervision"]], [["Offer of external supervision"]])
* insert Note([["Teil der palliativmedizinischen Beratung. Bedingung: Die Komplexität ist hoch, und die Primärbehandelnden brauchen Unterstützung."]], [["Part of the palliative care consultation. Condition: the complexity is high and the primary treating team needs support."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_1f90xef)
* insert SourceS3Palliative([[Empfehlungen 5.16, 5.19, 20.18 und 21.43]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Before(diagnose-dying-phase)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-supervision"
* insert Step(diagnose-dying-phase, [["Diagnostizieren der Sterbephase"]], [["Diagnosing the dying phase"]])
* insert Note([["Bedingung: Die Komplexität ist hoch, die spezialisierte Palliativversorgung (SPV) ist angezeigt. Ist die Sterbephase nicht eingetreten, folgt ein Rücksprung zur erneuten Symptom- und Bedürfniserhebung."]], [["Condition: the complexity is high, specialised palliative care (SPV) is indicated. If the dying phase has not begun, the sequence returns to the assessment of symptoms and needs."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_1up0hvk)
* insert SourceS3Palliative([[Empfehlungen 21.1 und 21.2]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Before(dying-phase-begun)
* insert DataOutput(Palliative, dyingPhaseDiagnosed, Observation, [["Sterbephase diagnostiziert"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-diagnose-dying-phase"
* insert Branching(dying-phase-begun, exactly-one, [["Sterbephase eingetreten?"]], [["Has the dying phase begun?"]])
* insert BpmnGateway(lung-cancer-palliative-care-pathway, Gateway_1g9nffv)
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert Branch(dying-phase-begun-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(dying-phase-care)
* insert Branch(dying-phase-begun-no, [["Nein"]], [["No"]])
* insert BranchNote([["Rücksprung: zur erneuten Symptom- und Bedürfniserhebung."]], [["Return: to the assessment of symptoms and needs."]])
* insert Branching(dying-phase-care, one-or-more, [["Ein oder mehrere Zweige"]], [["One or more branches"]])
* insert BpmnGateway(lung-cancer-palliative-care-pathway, Gateway_0ldiuog)
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert UnnamedBranch(dying-phase-care-1)
* insert BranchBefore(accompany-dying)
* insert UnnamedBranch(dying-phase-care-2)
* insert BranchBefore(on-call-care)
* insert UnnamedBranch(dying-phase-care-3)
* insert BranchBefore(farewell)
* insert UnnamedBranch(dying-phase-care-4)
* insert BranchBefore(bereavement-support)
* insert Step(accompany-dying, [["Mitbegleitung in der Sterbephase"]], [["Accompaniment during the dying phase"]])
* insert Note([["Teil der Sterbephase. Bedingung: Die Sterbephase ist eingetreten."]], [["Part of the dying phase. Condition: the dying phase has begun."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_0haziaj)
* insert SourceS3Lung([[Empfehlungen 14.6 bis 14.9]])
* insert ProposedSource
* insert SourceS3Palliative([[Kapitel 21, Empfehlungen 5.14, 5.17, 21.3 bis 21.5 und 21.26]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert DataInput(Palliative, dyingPhaseDiagnosed, Observation, [["Sterbephase diagnostiziert"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-accompany-dying"
* insert Step(on-call-care, [["Betreuung mit 24-Stunden-Bereitschaft"]], [["Care with a 24-hour on-call service"]])
* insert Note([["Teil der Sterbephase. Bedingung: Die Sterbephase ist eingetreten."]], [["Part of the dying phase. Condition: the dying phase has begun."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_1hlcylz)
* insert SourceS3Palliative([[Empfehlung 5.17]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* insert DataInput(Palliative, dyingPhaseDiagnosed, Observation, [["Sterbephase diagnostiziert"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-on-call-care"
* insert Step(farewell, [["Rituale des Abschiednehmens und Erinnerns"]], [["Rituals of farewell and remembrance"]])
* insert Note([["Teil der Sterbephase. Bedingung: Die Sterbephase ist eingetreten."]], [["Part of the dying phase. Condition: the dying phase has begun."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_0kb6pyj)
* insert SourceS3Palliative([[Empfehlungen 5.14, 5.17, 21.37, 21.38, 21.41 und 21.42]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-farewell"
* insert Step(bereavement-support, [["Vermittlung von Trauerbegleitung"]], [["Arrangement of bereavement support"]])
* insert Note([["Teil der Sterbephase. Bedingung: Die Sterbephase ist eingetreten."]], [["Part of the dying phase. Condition: the dying phase has begun."]])
* insert BpmnTask(lung-cancer-palliative-care-pathway, Activity_1sfuou5)
* insert SourceS3Palliative([[Empfehlungen 5.14, 5.17 und 7.11 bis 7.13]])
* insert ProposedSource
* insert Actor(practitioner, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-palliative-bereavement-support"

Instance: mihub-ad-palliative-offer
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Angebot von Palliativberatung und -versorgung"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Onkologie / Pneumologie."
* insert StepActivity(palliative, Palliative, offer, Offer, [["Angebot von Palliativberatung und -versorgung"]], [["Offer of palliative care counselling and palliative care"]], Palliativversorgung, palliative care, [[Onkologie / Pneumologie]], [[Oncology / pneumology]])

Instance: mihub-ad-palliative-needs-assessment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Symptom- und Bedürfniserhebung"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, needs-assessment, NeedsAssessment, [["Symptom- und Bedürfniserhebung"]], [["Assessment of symptoms and needs"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-classify-complexity
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Komplexität einstufen"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, classify-complexity, ClassifyComplexity, [["Komplexität einstufen"]], [["Classify the complexity"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-goals-of-care
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Partizipative Therapiezielfindung und -dokumentation"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, goals-of-care, GoalsOfCare, [["Partizipative Therapiezielfindung und -dokumentation"]], [["Shared setting and documentation of the goals of care"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-therapy-planning
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Therapieplanung und -durchführung"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, therapy-planning, TherapyPlanning, [["Therapieplanung und -durchführung"]], [["Planning and delivery of the therapy"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-symptom-management
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Symptommanagement"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, symptom-management, SymptomManagement, [["Symptommanagement"]], [["Management of the symptoms"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-advance-care-planning
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Vorausschauende Versorgungsplanung (ACP)"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, advance-care-planning, AdvanceCarePlanning, [["Vorausschauende Versorgungsplanung (ACP)"]], [["Advance care planning (ACP)"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-coordination
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Behandlungskoordination"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, coordination, Coordination, [["Behandlungskoordination"]], [["Coordination of the care"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-facilitate-goals
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Moderation einer differenzierten Therapiezielfindung"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, facilitate-goals, FacilitateGoals, [["Moderation einer differenzierten Therapiezielfindung"]], [["Facilitation of a differentiated setting of the goals of care"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-support-team
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Unterstützung der Primärbehandelnden"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, support-team, SupportTeam, [["Unterstützung der Primärbehandelnden"]], [["Support for the primary treating team"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-case-assessment
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Multiprofessionelle Fallbewertung und -dokumentation"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, case-assessment, CaseAssessment, [["Multiprofessionelle Fallbewertung und -dokumentation"]], [["Multiprofessional assessment and documentation of the case"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-supervision
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Angebot externer Supervision"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, supervision, Supervision, [["Angebot externer Supervision"]], [["Offer of external supervision"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-diagnose-dying-phase
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Diagnostizieren der Sterbephase"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, diagnose-dying-phase, DiagnoseDyingPhase, [["Diagnostizieren der Sterbephase"]], [["Diagnosing the dying phase"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-accompany-dying
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Mitbegleitung in der Sterbephase"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, accompany-dying, AccompanyDying, [["Mitbegleitung in der Sterbephase"]], [["Accompaniment during the dying phase"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-on-call-care
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Betreuung mit 24-Stunden-Bereitschaft"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, on-call-care, OnCallCare, [["Betreuung mit 24-Stunden-Bereitschaft"]], [["Care with a 24-hour on-call service"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-farewell
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Rituale des Abschiednehmens und Erinnerns"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, farewell, Farewell, [["Rituale des Abschiednehmens und Erinnerns"]], [["Rituals of farewell and remembrance"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])

Instance: mihub-ad-palliative-bereavement-support
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Vermittlung von Trauerbegleitung"
Description: "Aktivität im Teilpfad Palliativversorgung. Ausführend im BPMN-Modell: Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)."
* insert StepActivity(palliative, Palliative, bereavement-support, BereavementSupport, [["Vermittlung von Trauerbegleitung"]], [["Arrangement of bereavement support"]], Palliativversorgung, palliative care, [[Primärbehandelnde (hausärztlich / onkologisch) mit palliativmedizinischer Grundausbildung, Zusatzqualifikation oder Hauptberufstätigkeit)]], [[Primary treating team (general practice / oncology) with basic palliative care training, additional qualification or palliative care as main occupation]])
