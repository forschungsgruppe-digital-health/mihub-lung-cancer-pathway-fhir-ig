# 0003 — Calculation in the questionnaire of the screening

- Status: proposed
- Date: 2026-12-25
- Deciders: open. Clinical review by the work package that is responsible for the models

## Context

The eligibility check needs the creditable duration of smoking and the pack-years. LuKrFrühErkV sections 1 (2) and 2 (1) no. 3 give the rule. Smoking before a complete interruption counts only when the interruption lasted less than ten years. The regulation does not say how to treat incomplete years, from which day to count, and whether the time since a person stopped smoking adds to the duration. The catalogue of data elements keeps these questions open (issues I1 and I2 of `creditableSmokingDurationYears`, I2 of `smokingInterruptionPeriod`).

## Decision

1. The questionnaire `mihub-qst-screening-eligibility` calculates both values with FHIRPath. It does not decide on the eligibility. The physician states the result for each condition.
2. The person states periods and interruptions with a year and, when known, a month. Both are whole numbers and not a FHIR `date`. LHC-Forms 45.0.0 turned the date "2017" into 1 January 2017, which shortens a period by a year.
3. A start without a month counts from January, an end without a month up to December. The day of the check is the reference date. The month of the check does not count.
4. An interruption that lasts until today is treated like any other interruption for the limit of ten years. That is the interpretation of the G-BA in the [Tragende Gründe of 2025-06-18](https://www.g-ba.de/downloads/40-268-11634/2025-06-18_KFE-RL_Einf-Lungenkrebsfrueherkennung-Niedrigdosis-CT-Raucher_TrG.pdf), section 2.1.
5. The time since a person stopped smoking is not added to the duration. The sources do not settle this. The cautious reading avoids a duration that is too long.
6. Both values are cut after one decimal place and never rounded up, so that 14.96 pack-years do not become 15.
7. A gap or an overlap of the periods raises a warning.

## Consequences

- `tests/questionnaire/smoking-cases.json` holds the limits as cases. `scripts/questionnaire-calculation.mjs` evaluates the expressions of the built package with the FHIR validator. Eleven of the twelve cases were also typed into LHC-Forms 45.0.0 on 2026-12-25 with the same results.
- The answers are not turned into Observations automatically. An extraction with SDC follows when the data elements have profiles.
- When the clinical review decides points 3 or 5 differently, only the variables of the questionnaire and the expected values change.
