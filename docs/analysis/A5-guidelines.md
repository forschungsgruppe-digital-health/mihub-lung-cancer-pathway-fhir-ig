# A5 — Guidelines and regulations behind the steps

- Status: proposal, the clinical review is pending
- Date: 2026-12-26
- Sources, all read in the original on 2026-12-26: see the table below. `docs/source-versions.md` holds the versions.

| Source | Version | Read |
| --- | --- | --- |
| S3-Leitlinie Prävention, Diagnostik, Therapie und Nachsorge des Lungenkarzinoms (AWMF 020-007OL) | 5.1, July 2026 | all 327 recommendations and statements outside chapters 10 and 15. The text of a chapter only where a finding below rests on it |
| S3-Leitlinie Palliativmedizin für Patient:innen mit einer nicht-heilbaren Krebserkrankung (AWMF 128-001OL) | 3.1, December 2026 | all recommendations of chapters 4 to 8, 20 and 21. The symptom chapters 9 to 19 as chapters |
| Onkopedia, NSCLC | April 2025 | table 12 on the aftercare |
| Onkopedia, SCLC | August 2026 | table 9 on the aftercare |
| Lungenkrebs-Früherkennungs-Verordnung (LuKrFrühErkV) | 15 May 2024 | whole regulation |
| Krebsfrüherkennungs-Richtlinie (KFE-RL) of the G-BA, section D. III | 18 December 2025 | paragraphs 37 to 46 |

## Question

Do the places that the BPMN models name fit their source? Which places of the sources apply to a step beyond that?

## Method

1. All annotations of the models that name a guideline or a regulation were read and each reference was assigned to the step it belongs to. These rows have the origin `model`.
2. Each reference was compared with the original: number, grade, status, page and content.
3. Every recommendation and every paragraph in the table above was compared with the steps. Where one applies to a step and the model does not name it, a row has the origin `proposal`. It says in own words what the place is about.
4. `mappings/step-sources.csv` holds the result. `scripts/step-sources.mjs` writes it into the workflow definitions and into the tables of the pages. A proposal carries a marker in both.

The guide takes over numbers, grades and pages and does not copy the text of a guideline.

## Result

663 places at 104 of the 240 steps. 271 come from the models and 392 are proposals. 28 steps have a source only through the comparison.

| Model | Steps with a source | from the model | proposal |
| --- | --- | --- | --- |
| Overarching pathway | 12 | 41 | 8 |
| Initial entry | 11 | 14 | 11 |
| Screening | 20 | 20 | 41 |
| Diagnostic work-up | 13 | 4 | 50 |
| Treatment planning | 5 | 6 | 35 |
| Treatment | 16 | 140 | 158 |
| Study inclusion | 0 | 0 | 0 |
| Aftercare | 10 | 23 | 3 |
| Palliative care | 17 | 23 | 86 |

309 of the 327 recommendations of the guideline on lung cancer occur at a step. Chapter 10 on interventional procedures and chapter 15 on rehabilitation are assigned as chapters.

## Findings on the references of the models

1. **Suspended chapters.** Version 5.1 suspends chapter 6.7 on the operability (6.67 to 6.74), chapter 15 on rehabilitation (15.1 to 15.5) and recommendation 4.7. The guideline calls them outdated and is revising them. All sources of the treatment planning model are in chapter 6.7. Only the overarching model says that the chapters are suspended. The valid recommendations on the operability and the resectability are 8.26 and 8.28 to 8.31. They hold no thresholds for the lung function.
2. **A recommendation that does not exist.** The treatment model names 5.68 for the radiotherapy. Chapter 5 ends with 5.14.
3. **Grades that differ.**

   | Recommendation | Model | Guideline |
   | --- | --- | --- |
   | lung cancer 8.23, 8.24 | EK | B |
   | lung cancer 8.48, 8.50 | A | B |
   | lung cancer 8.141 at the targeted therapy | A/B | B |
   | palliative care 5.1 to 5.5, 6.12, 8.1 to 8.4, 8.8 to 8.10 | A or B | EK |

   The letters of the palliative care model follow the wording of the recommendation, "soll" as A and "sollte" as B. The guideline marks these recommendations as expert consensus (EK) and gives them no grade. The palliative care model also states evidence level 2b for 8.2 to 8.4 of the guideline on lung cancer. The guideline states level 3.
4. **Monitoring during immunotherapy.** The guideline has the same pair of recommendations twice, for squamous (8.86, 8.87) and for non-squamous carcinoma (8.102, 8.103). The model names 8.87 and 8.102 and so one half of each pair. The recommendations on the follow-up during systemic therapy, 16.2 and 16.9, are missing at the monitoring.
5. **Interval of the brain imaging.** An annotation of the treatment model states an MRI of the brain every 6 to 8 months during targeted therapy. The guideline states every 3 to 9 months (8.132, 8.139, 8.143, 8.145, 8.147) and, as an example, every 6 or 12 months (8.120).
6. **Small cell lung cancer.** The treatment model names no recommendation of chapter 9. The aftercare model has no schedule for it. Table 9 of Onkopedia SCLC holds one.
7. **Steps without any source.** The diagnostic model names none for staging, biopsy, pathology and tumour board. The screening model names the regulation only and neither the directive of the G-BA nor the guideline.
8. **Version.** The overarching model names version 3.0 of the guideline on palliative care. The current one is 3.1.
9. **Aftercare.** The schedule of the model agrees with table 12 of Onkopedia NSCLC. Recommendation 16.7 has a physical examination at every appointment. In the model it is an individual decision.
10. **Size of a nodule.** The guideline recommends follow-up CTs from 5 mm to below 8 mm (6.33) and the pathological clarification above 8 mm (6.42). A nodule of exactly 8 mm is in neither. The model starts the clarification at 8 mm.
11. **References that treat something else than the step.** Chemotherapy: 8.47 and 8.48 are for patients without chemotherapy, 8.148 to 8.150 treat the targeted therapy that follows. The last three stand at the immunotherapy too. Resection: 8.46 to 8.49, 8.54 and 8.58 treat the therapy before or after it. Offer of palliative care: 5.1 treats the assessment of needs. Discharge: 16.1 and 16.2 treat the follow-up plan and not the consultation.
12. **Eligibility for the screening.** Statement 5.2 of the guideline describes the risk by cigarettes per day over 25 or 30 years. The regulation asks for 25 years and 15 pack-years. The guideline explains that the regulation summarises the criteria of the two studies in this way. For the guide the regulation applies.

The remarks in `mappings/step-sources.csv` name every deviation at its row. All other references agree with their source in number and content and, where the model states one, in the grade.

## Recommendations without a step

| Recommendations | Reason |
| --- | --- |
| 4.1, 4.6, 4.8 | Prevention in the population, outside the pathway. 4.7 is suspended |
| 5.1, 5.14 | Methods of early detection that the guideline advises against |
| 5.3, 5.10, 7.2 | Criteria of the regulation, organisation of the reading and training in communication |
| 6.19, 6.26, 6.27 | Mediastinoscopy, thoracoscopy and surgical biopsy after a negative result. The diagnostic model has no step for them |
| 6.43, 6.44 | Resection or stereotactic radiotherapy without a biopsy. No model has this way |
| 8.76, 8.152, 8.153 | Prognosis in stage IV and definitions of the oligometastatic stage |
| 9.14 | No smoking during chemoradiotherapy. The treatment model has no step for it |

In the guideline on palliative care 30 recommendations outside the symptom chapters have no step. They concern principles (4.1 to 4.3, 4.5 to 4.7), structures and teams (5.8 to 5.12, 5.18, 5.20, 5.23 to 5.31), training and digital offers (6.2, 6.3) and relatives (7.1 to 7.3, 7.5, 7.9, 7.10). Relatives have no step of their own in the model.

## Places of the guidelines that the models do not show

- The renewed check of the medical suitability after the first CT, every five years up to the age of 70 and at least every three years after that (5.6)
- The PET-CT for a solid nodule with a risk of malignancy above 10 percent (6.41) and the longer follow-up of subsolid nodules (6.38 to 6.40)
- The way to surgery or radiotherapy without a biopsy (6.43, 6.44)
- The advice to stop smoking during the treatment (9.14)
- The structured follow-up plan during systemic therapy in stage IV (16.2). The models have it at the discharge only
- The schedule of the aftercare after small cell lung cancer

## Open points

- The assignment is a proposal of the AI. A recommendation often applies under conditions such as stage, histology or a molecular marker. The table names the recommendation and not its condition.
- Paragraph 2 of the regulation does not say whether the time since a recent stop counts as duration of smoking. ADR 0003 describes how the questionnaire handles it.
- The guidelines change. `docs/source-versions.md` names the versions that were read.

## Recommendation

Report findings 1 to 8 and 11 to the maintainers of the BPMN models. Review the proposals together with the clinical partners. Start with the treatment, which has the most of them. Compare again when version 5.2 or 6 of the guideline on lung cancer replaces the suspended chapters.

## Question

Should the findings on the models be reported to the repository of the BPMN models as issues?
