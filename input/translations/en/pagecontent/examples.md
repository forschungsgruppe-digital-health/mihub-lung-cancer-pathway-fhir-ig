This page lists the examples of the guide. They describe two synthetic persons and fit together for each person. The [person of the examples](Patient-mihub-exa-base-patient.html) takes part in the screening without symptoms and is then referred to the work-up. The [person of the examples of the initial entry](Patient-mihub-exa-entry-patient.html) presents in a practice with a cough.

**Synthetic data only.** Examples never contain real or realistic patient data.
{:.bg-warning}

### Pathway frame

| Example | Profile |
| --- | --- |
| [Pathway instance of the screening](CarePlan-mihub-exa-pathway-care-plan.html) | [Pathway instance](StructureDefinition-mihub-pr-pathway-care-plan.html) |
| [Completed task "Information consultation"](Task-mihub-exa-pathway-task.html) | [Pathway task](StructureDefinition-mihub-pr-pathway-task.html) |

### Smoking history

| Example | Profile |
| --- | --- |
| [Former smoker](Observation-mihub-exa-smoking-status-former.html) | [Smoking status](StructureDefinition-mihub-pr-smoking-status.html) |
| [1990 to 2004 with 20 cigarettes per day](Observation-mihub-exa-smoking-consumption-1990-2004.html) | [Cigarette consumption period](StructureDefinition-mihub-pr-smoking-consumption-period.html) |
| [Interruption from 2005 to 2007](Observation-mihub-exa-smoking-interruption-2005-2007.html) | [Cigarette consumption period](StructureDefinition-mihub-pr-smoking-consumption-period.html) |
| [2008 to 2017 with 30 cigarettes per day](Observation-mihub-exa-smoking-consumption-2008-2017.html) | [Cigarette consumption period](StructureDefinition-mihub-pr-smoking-consumption-period.html) |
| [30 pack-years, calculated year by year](Observation-mihub-exa-smoking-pack-years-30.html) | [Pack-years](StructureDefinition-mihub-pr-smoking-pack-years.html) |
| [25 pack-years, self-estimate](Observation-mihub-exa-smoking-pack-years-self-estimate.html) | [Pack-years](StructureDefinition-mihub-pr-smoking-pack-years.html) |
| [E-cigarette](Observation-mihub-exa-smoking-other-product-e-cigarette.html) | [Other tobacco or nicotine product](StructureDefinition-mihub-pr-smoking-other-product.html) |

### Initial entry

| Example | Profile |
| --- | --- |
| [Symptoms, presentation in a practice](Observation-mihub-exa-entry-route.html) | [Route into the lung cancer pathway](StructureDefinition-mihub-pr-entry-route.html) |
| [Cough](Observation-mihub-exa-entry-symptom-cough.html) | [Symptom at the first presentation](StructureDefinition-mihub-pr-entry-presenting-symptom.html) |
| [Examination without an abnormal finding](Observation-mihub-exa-entry-clinical-evaluation.html) | [Initial clinical evaluation](StructureDefinition-mihub-pr-entry-clinical-evaluation.html) |
| [ECOG status grade 1](Observation-mihub-exa-entry-ecog-1.html) | [ECOG status at the first presentation](StructureDefinition-mihub-pr-entry-ecog-status.html) |
| [Family history unknown](Observation-mihub-exa-entry-family-history-unknown.html) | [Statement on the family history](StructureDefinition-mihub-pr-entry-family-history.html) |
| [Father with lung cancer](FamilyMemberHistory-mihub-exa-entry-family-member-father.html) | [Cancer in the family](StructureDefinition-mihub-pr-entry-family-member-cancer.html) |
| [Two parts of the working life](Observation-mihub-exa-entry-occupational-history.html) | [Occupational history](StructureDefinition-mihub-pr-entry-occupational-history.html) |
| [Asbestos from 1982 to 1990](Observation-mihub-exa-entry-carcinogen-asbestos.html) | [Occupational exposure to a lung carcinogen](StructureDefinition-mihub-pr-entry-carcinogen-exposure.html) |
| [Laboratory report with blood count and LDH](DiagnosticReport-mihub-exa-entry-laboratory-report.html) | [Basic laboratory tests at the first work-up](StructureDefinition-mihub-pr-entry-laboratory-report.html) |
| [Blood count as a group of laboratory tests](Observation-mihub-exa-entry-laboratory-blood-count.html) | `ISiKLaboruntersuchung` of ISiK 6.0.0 |
| [Haemoglobin as a single value of the blood count](Observation-mihub-exa-entry-laboratory-haemoglobin.html) | `ISiKLaboruntersuchung` of ISiK 6.0.0 |
| [LDH as one single value](Observation-mihub-exa-entry-laboratory-ldh.html) | `ISiKLaboruntersuchung` of ISiK 6.0.0 |
| [Referral for the further work-up](Observation-mihub-exa-entry-outcome-referral.html) | [Outcome of the outpatient work-up](StructureDefinition-mihub-pr-entry-outcome.html) |

### Early detection

| Example | Profile |
| --- | --- |
| [First notice as a letter](Communication-mihub-exa-screening-invitation.html) | [Notice or reminder about the screening](StructureDefinition-mihub-pr-screening-invitation.html) |
| [Completed questionnaire](QuestionnaireResponse-mihub-exa-screening-eligibility-response.html) | [Questionnaire for the eligibility check](Questionnaire-mihub-qst-screening-eligibility.html) |
| [28 years of creditable smoking duration](Observation-mihub-exa-screening-smoking-duration-28.html) | [Creditable smoking duration](StructureDefinition-mihub-pr-screening-smoking-duration.html) |
| [No symptoms, no treatment because of lung cancer](Observation-mihub-exa-screening-symptom-status.html) | [No symptoms and no ongoing care because of lung cancer](StructureDefinition-mihub-pr-screening-symptom-status.html) |
| [Suitability profile: suitable](Observation-mihub-exa-screening-medical-suitability.html) | [Medical suitability profile](StructureDefinition-mihub-pr-screening-medical-suitability.html) |
| [CT for another reason in March 2024](Procedure-mihub-exa-screening-prior-chest-ct.html) | [Last suitable CT of the lung](StructureDefinition-mihub-pr-screening-prior-chest-ct.html) |
| [All requirements met](Observation-mihub-exa-screening-eligibility-result.html) | [Result of the eligibility check](StructureDefinition-mihub-pr-screening-eligibility-result.html) |
| [Decision to take part](Observation-mihub-exa-screening-participation-decision.html) | [Decision on participation](StructureDefinition-mihub-pr-screening-participation-decision.html) |
| [Information consultation](Procedure-mihub-exa-screening-consultation.html) | [Information before the screening](StructureDefinition-mihub-pr-screening-information.html) |
| [Handover of the information for insured persons](Procedure-mihub-exa-screening-leaflet.html) | [Information before the screening](StructureDefinition-mihub-pr-screening-information.html) |
| [Informed about tobacco cessation](Procedure-mihub-exa-screening-cessation-information.html) | [Tobacco cessation: information and offer](StructureDefinition-mihub-pr-screening-cessation-offer.html) |
| [Consent to research](Consent-mihub-exa-screening-data-use-consent-research.html) | [Consent to the further use of the data](StructureDefinition-mihub-pr-screening-data-use-consent.html) |
| [Consent to the transmission of the findings](Consent-mihub-exa-screening-transmission-consent.html) | [Consent to the transmission of the findings to the practice](StructureDefinition-mihub-pr-screening-transmission-consent.html) |
| [Report before the low-dose CT](Composition-mihub-exa-screening-eligibility-report.html) | [Report of the referring practice](StructureDefinition-mihub-pr-screening-eligibility-report.html) |
| [Justifying indication given](Procedure-mihub-exa-screening-justifying-indication.html) | [Justifying indication](StructureDefinition-mihub-pr-screening-justifying-indication.html) |
| [Consent to the low-dose CT](Procedure-mihub-exa-screening-ct-consent.html) | [Information and consent on the low-dose CT](StructureDefinition-mihub-pr-screening-ct-consent.html) |
| [Conversation in person about the finding](Communication-mihub-exa-screening-result-discussion.html) | [Discussion of a finding that needs a work-up](StructureDefinition-mihub-pr-screening-result-discussion.html) |
| [Referral with two proposed facilities](ServiceRequest-mihub-exa-screening-clarification-referral.html) | [Referral to the work-up](StructureDefinition-mihub-pr-screening-clarification-referral.html) |
| [Participation ended because of a concrete suspicion](EpisodeOfCare-mihub-exa-screening-episode-ended.html) | [Participation in the screening](StructureDefinition-mihub-pr-screening-episode.html) |
| [Report of the findings as a letter to the person](Communication-mihub-exa-screening-result-communication.html) | [Transmission of the report of the findings](StructureDefinition-mihub-pr-screening-result-communication.html) |
