The module **Early detection** (short name `screening`) is a draft. It contains the sequence of the sub-pathway with its activities, a questionnaire for the eligibility check and profiles for the data before and after the low-dose CT. Profiles for the examination, the findings and the recommendation are still missing.

| | |
| --- | --- |
| Short name in identifiers | `screening`, for example `mihub-pr-screening-<name>` |
| Source | BPMN model [`lung-cancer-screening-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-screening-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From the invitation to lung cancer screening or own interest to the end of screening or referral for further treatment. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | part 1 for trial use, part 2 draft |

Part 1 is the eligibility check in the referring practice. It includes the [smoking history](module-smoking.html), the information, the consent and the report. Part 2 covers the examination with the low-dose CT, the findings and the recommendation.

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Sequence of the screening](PlanDefinition-mihub-pd-screening-workflow.html) | Workflow definition | All 28 tasks of the BPMN model in 27 steps. The model holds the joint assessment twice, this guide holds it once. Every step points to its activity definition. |
| [Questionnaire for the eligibility check](Questionnaire-mihub-qst-screening-eligibility.html) | Questionnaire according to [SDC 4.0.0](https://hl7.org/fhir/uv/sdc/) | Information for four steps of the practice, with a calculation of the duration of smoking and the pack-years. With a [completed example](QuestionnaireResponse-mihub-exa-screening-eligibility-response.html) and five CodeSystems for the answers. |
| [Data elements of early detection](StructureDefinition-MiHUBScreeningDataElements.html) | Logical model | 51 data elements of the phase `screening` from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). The page [Logical models](logical-models.html) names its state. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |

All data elements are author drafts and not clinically reviewed.

### Sequence

Steps, branchings, participants and order come from the BPMN model. A test compares the sequence with the model on every change. The column "Follows" holds the numbers of the steps and branchings before. The page [Pathway frame](module-pathway.html#order-and-branchings) explains how to read the branchings. Inputs and outputs are data elements of the catalogue. Their labels are in German only. The page [Pathway frame](module-pathway.html#inputs-and-outputs) describes how they are assigned. The conditions and the direction of the data are a proposal made by the AI. A clinical review is pending.

{% include steps-screening-en.md %}

Two time limits are machine-readable. The step of the low-dose CT repeats every 12 months (KFE-RL, section 38 (1)). At most 14 days lie between the CT and the feedback. This is a target and no hard limit (KFE-RL, section 42 (2)).

### Guidelines and regulations

For each step the table names the places that the BPMN model states and further ones that the comparison with the source proposes. The page [Pathway frame](module-pathway.html#guidelines-and-regulations) names the versions and the method. A clinical review is pending.

{% include sources-screening-en.md %}

Findings of the comparison:

- The model names the LuKrFrühErkV only. The places of the KFE-RL and of the S3 guideline are proposals.
- The S3 guideline describes the risk by cigarettes per day: at least 15 over 25 years or at least 10 over 30 years (5.2). The regulation summarises this as 25 years and 15 pack-years. In this guide the regulation applies.
- The S3 guideline recommends to check the medical suitability again after the first CT, every 5 years up to the age of 70 and at least every 3 years after that (5.6). The model has no step for it.

### Questionnaire

The questionnaire belongs to the steps "Check the conditions for participation", "Information consultation", "Inform about a smoking cessation programme" and "Obtain consent to the transmission of the findings". Every question for a data element points to the logical model.

| Section | Filled in by | Content |
| --- | --- | --- |
| Person | system or practice | Date of birth and date of the check, both pre-filled |
| Cigarette smoking | insured person, confirmed by the practice | Smoking status, periods with cigarettes per day, interruptions, other products. Calculated: duration of smoking and pack-years |
| Earlier CT of the lung | practice | Date of the last suitable CT |
| Health | practice | Complaints or treatment because of lung cancer, medical suitability profile |
| Information and decision | practice | Information consultation, information for insured persons, smoking cessation, participation, consent to the transmission |
| Result of the check | practice | For each condition and overall: met, not met or evidence incomplete |

The questionnaire calculates and does not decide. The physician states whether a condition is met.

**How the questionnaire calculates** (LuKrFrühErkV, sections 1 (2) and 2 (1)):

- An interruption of ten years or more removes everything before it. This also applies when the person has not smoked for ten years or longer. That is the interpretation of the G-BA in the [Tragende Gründe](https://www.g-ba.de/downloads/40-268-11634/2025-06-18_KFE-RL_Einf-Lungenkrebsfrueherkennung-Niedrigdosis-CT-Raucher_TrG.pdf).
- Shorter interruptions count towards the duration when the person smoked again afterwards.
- Pack-years are the cigarettes per day, divided by 20, times the years of the period, added up over all periods.
- Without a month a period starts in January and ends in December.
- The results have one decimal place and are never rounded up.
- The form should warn about a gap or an overlap of the periods.

### Profiles

The profiles cover the information from the invitation to the consent to the low-dose CT and the steps after the findings. The examples describe the same synthetic person as the completed questionnaire. Their finding needs a work-up. The examples hold the result and the report of the findings as text only, because the profiles for them are still missing.

| Data element | Profile | Example |
| --- | --- | --- |
| `screeningInvitation` | [Notice or reminder about the screening](StructureDefinition-mihub-pr-screening-invitation.html) | [Communication](Communication-mihub-exa-screening-invitation.html) |
| `smokingStatusScreening` | [Smoking status](StructureDefinition-mihub-pr-smoking-status.html) | [Observation](Observation-mihub-exa-smoking-status-former.html) |
| `cigaretteConsumptionPeriod`, `cigarettesPerDayInPeriod`, `smokingInterruptionPeriod` | [Cigarette consumption period](StructureDefinition-mihub-pr-smoking-consumption-period.html) | [Observation](Observation-mihub-exa-smoking-consumption-1990-2004.html) |
| `creditableSmokingDurationYears` | [Creditable smoking duration](StructureDefinition-mihub-pr-screening-smoking-duration.html) | [Observation](Observation-mihub-exa-screening-smoking-duration-28.html) |
| `packYearsCalculated` | [Pack-years](StructureDefinition-mihub-pr-smoking-pack-years.html) | [Observation](Observation-mihub-exa-smoking-pack-years-30.html) |
| `otherTobaccoNicotineProductUse` | [Other tobacco or nicotine product](StructureDefinition-mihub-pr-smoking-other-product.html) | [Observation](Observation-mihub-exa-smoking-other-product-e-cigarette.html) |
| `symptomAndLungCancerCareStatus` | [No symptoms and no ongoing care because of lung cancer](StructureDefinition-mihub-pr-screening-symptom-status.html) | [Observation](Observation-mihub-exa-screening-symptom-status.html) |
| `medicalSuitabilityProfile` | [Medical suitability profile](StructureDefinition-mihub-pr-screening-medical-suitability.html) | [Observation](Observation-mihub-exa-screening-medical-suitability.html) |
| `lastQualifyingChestCtDate` | [Last suitable CT of the lung](StructureDefinition-mihub-pr-screening-prior-chest-ct.html) | [Procedure](Procedure-mihub-exa-screening-prior-chest-ct.html) |
| `eligibilityCheckResult` | [Result of the eligibility check](StructureDefinition-mihub-pr-screening-eligibility-result.html) | [Observation](Observation-mihub-exa-screening-eligibility-result.html) |
| `screeningEpisode` | [Participation in the screening](StructureDefinition-mihub-pr-screening-episode.html) | [EpisodeOfCare](EpisodeOfCare-mihub-exa-screening-episode-ended.html) |
| `screeningInformationConsultation`, `patientInformationLeafletProvided` | [Information before the screening](StructureDefinition-mihub-pr-screening-information.html) | [Procedure](Procedure-mihub-exa-screening-consultation.html) |
| `tobaccoCessationOfferScreening` | [Tobacco cessation: information and offer](StructureDefinition-mihub-pr-screening-cessation-offer.html) | [Procedure](Procedure-mihub-exa-screening-cessation-information.html) |
| `participationDecision` | [Decision on participation](StructureDefinition-mihub-pr-screening-participation-decision.html) | [Observation](Observation-mihub-exa-screening-participation-decision.html) |
| `screeningDataUseConsent` | [Consent to the further use of the data](StructureDefinition-mihub-pr-screening-data-use-consent.html) | [Consent](Consent-mihub-exa-screening-data-use-consent-research.html) |
| `resultTransmissionConsentReferrer` | [Consent to the transmission of the findings to the practice](StructureDefinition-mihub-pr-screening-transmission-consent.html) | [Consent](Consent-mihub-exa-screening-transmission-consent.html) |
| `eligibilityReport` | [Report of the referring practice](StructureDefinition-mihub-pr-screening-eligibility-report.html) | [Composition](Composition-mihub-exa-screening-eligibility-report.html) |
| `justifyingIndication` | [Justifying indication](StructureDefinition-mihub-pr-screening-justifying-indication.html) | [Procedure](Procedure-mihub-exa-screening-justifying-indication.html) |
| `ldctInformedConsent` | [Information and consent on the low-dose CT](StructureDefinition-mihub-pr-screening-ct-consent.html) | [Procedure](Procedure-mihub-exa-screening-ct-consent.html) |
| `abnormalResultDiscussion` | [Discussion of a finding that needs a work-up](StructureDefinition-mihub-pr-screening-result-discussion.html) | [Communication](Communication-mihub-exa-screening-result-discussion.html) |
| `clarificationReferral` | [Referral to the work-up](StructureDefinition-mihub-pr-screening-clarification-referral.html) | [ServiceRequest](ServiceRequest-mihub-exa-screening-clarification-referral.html) |
| `resultCommunicationToPatient` | [Transmission of the report of the findings](StructureDefinition-mihub-pr-screening-result-communication.html) | [Communication](Communication-mihub-exa-screening-result-communication.html) |

- The practice and radiology each record their own result of the eligibility check. The overall result is "met" only when every stated requirement is met.
- The smoking duration always names the counting rule, because the code of SNOMED CT means only the time really smoked.
- The profile of the last CT is only for scans of sufficient quality. The month is enough if the day is not known.
- A participation that has ended has an end date. The reason is in an [extension of HL7](extensions.html), because `EpisodeOfCare` has no element for it in FHIR R4.
- The consents to the transmission of the findings and to the further use of the data are a `Consent` each. A refused consent is `deny`, a withdrawn consent has the status `inactive`. Each purpose of the further use has an entry of its own.
- The consent to the CT belongs to the information by radiology and is a `Procedure`. The decision of the person is in `outcome`.
- Each recipient of the report of the findings has an entry of their own. Comparing `sent` with the date of the scan shows whether the limit of 14 days was met.

### Open points

- The sources do not say whether the time since a person stopped smoking less than ten years ago counts towards the duration. The questionnaire does not count it. This needs clinical confirmation.
- The regulation does not settle the reference date and the treatment of incomplete years. The questionnaire counts up to the month before the check.
- LOINC has no German translation for the answers on the smoking status. The display is therefore in English.
- Other tobacco and nicotine products are free text until the SNOMED CT codes of the catalogue are checked against the Global Patient Set.
- The questionnaire does not ask for the consent to central storage, registry matching and research. The catalogue names it at the information consultation and at the consultation before the CT. Legal basis, text and receiving body are open.
- The answers of the questionnaire are not turned into resources automatically. An extraction with SDC is missing.
- 15 items carry only codes of this guide. Three have no standard code. For twelve the catalogue names codes of SNOMED CT that are not checked against the 2026 release of the Global Patient Set yet or cover only a part.
- The guide also has lists of its own for the reason of a message, the reason for the end of the participation and two purposes of data use. They need clinical confirmation.
- The report carries the LOINC code 75492-9. Which code of the KDL applies is open.
- The legal basis on which a practice or radiology may address and remind a person is open.
- Only the questionnaire states that no suitable earlier CT is known. The catalogue leaves open how FHIR should state it.
- The catalogue leaves open whether the consent to the CT is a `Procedure`, a `Consent` or both. The profile holds the time of the information. The time of the consent is in the signed document only.
- Who leads the conversation about a finding that needs a work-up is open. The BPMN model assigns the step "Initiate the clinical work-up" to the second reading. A note at the step "Transmit the feedback" names the first reading.
- Profiles are missing for 21 data elements of the examination, the findings and the recommendation. They wait for the MII module Imaging 2027.0.0. It cannot be included yet, because two packages are missing.
- Three data elements have no step in the models and therefore no profile: the answers to the decision aid, the interdisciplinary case conference and the feedback of the participants. The invasive work-up and its result are in the sequence of the [diagnostic work-up](module-diagnostic.html).
- The structured report of the findings is an input of the feedback. No task of the model writes it.
- The catalogue has no data element for the images. The readings name the low-dose CT as their input instead.
- The catalogue names no data element for "Document the appointment and the result".

The list of all artifacts is under [Artifacts](artifacts.html).
