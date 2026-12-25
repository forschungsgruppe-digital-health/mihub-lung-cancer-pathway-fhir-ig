The module **Early detection** (short name `screening`) is a draft. It contains the sequence of the sub-pathway with its activities and a questionnaire for the eligibility check. Profiles exist only for the smoking data so far, see [module Smoking history](module-smoking.html).

| | |
| --- | --- |
| Short name in identifiers | `screening`, for example `mihub-pr-screening-<name>` |
| Source | BPMN model [`lung-cancer-screening-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-screening-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From the invitation to lung cancer screening or own interest to the end of screening or referral for further treatment. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | part 1 for trial use |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Sequence of the screening](PlanDefinition-mihub-pd-screening-workflow.html) | Workflow definition | All 28 tasks of the BPMN model in 27 steps. The model holds the joint assessment twice, this guide holds it once. Every step points to its activity definition. |
| [Questionnaire for the eligibility check](Questionnaire-mihub-qst-screening-eligibility.html) | Questionnaire according to [SDC 4.0.0](https://hl7.org/fhir/uv/sdc/) | Information for four steps of the practice, with a calculation of the duration of smoking and the pack-years. With a [completed example](QuestionnaireResponse-mihub-exa-screening-eligibility-response.html) and five CodeSystems for the answers. |
| [Data elements of early detection](StructureDefinition-MiHUBScreeningDataElements.html) | Logical model | 51 data elements of the phase `screening` from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), version v0.3.0-rc.1. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |

All data elements are author drafts and not clinically reviewed.

### Sequence

Steps, participants and order come from the BPMN model. The column "Follows" holds the numbers of the steps before. Inputs and outputs are data elements of the catalogue. Their labels are in German only. A test compares the sequence with the model on every change. The authors assigned the direction of the data, the conditions and the sources. A clinical review is pending.

{% include steps-screening-en.md %}

Two time limits are machine-readable. The step of the low-dose CT repeats every 12 months (KFE-RL, section 38 (1)). At most 14 days lie between the CT and the feedback. This is a target and no hard limit (KFE-RL, section 42 (2)).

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

### Open points

- The sources do not say whether the time since a person stopped smoking less than ten years ago counts towards the duration. The questionnaire does not count it. This needs clinical confirmation.
- The regulation does not settle the reference date and the treatment of incomplete years. The questionnaire counts up to the month before the check.
- LOINC has no German translation for the answers on the smoking status. The display is therefore in English.
- Other tobacco and nicotine products are free text until the SNOMED CT codes of the catalogue are checked against the Global Patient Set.
- The answers are not turned into resources of their own yet. This follows with the profiles of the data elements.
- Seven data elements have no place in the model according to the catalogue: decision aid of the patient information, consent to central storage, registry matching and research, participation in the screening (episode), interdisciplinary case conference, invasive work-up procedure, result of the work-up and feedback of the participants.
- The structured report of the findings is an input of the feedback. No task of the model writes it.
- The catalogue has no data element for the images. The readings therefore have no input.
- The catalogue names no data element for "Document the appointment and the result".

The list of all artifacts is under [Artifacts](artifacts.html).
