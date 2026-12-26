The module **Smoking history** (short name `smoking`) is a draft. It contains four profiles, a CodeSystem with a ValueSet and seven synthetic examples.

| | |
| --- | --- |
| Short name in identifiers | `smoking`, for example `mihub-pr-smoking-<name>` |
| Source | Preparatory work on the smoking history for lung cancer screening. No BPMN model of its own |
| Scope | Smoking status, consumption periods and pack-years as the basis of the eligibility check for early detection. In addition other tobacco and nicotine products. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | for trial use |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Smoking status](StructureDefinition-mihub-pr-smoking-status.html) | Profile on `ISiKRaucherStatus` (ISiK 6.0.0) | Smoking status with LOINC 72166-2 and the answers of the value set of ISiK. The profile does not change the rules of ISiK. |
| [Pack-years](StructureDefinition-mihub-pr-smoking-pack-years.html) | Profile on `Observation` | Pack-years with SNOMED CT 401201003 as the required code and LOINC 8664-5 as an additional code for reported values. The value is a quantity with the UCUM annotation `{PackYears}` as unit, because UCUM has no unit for pack-years. The profile follows the data element `packYearsCalculated` of the catalogue. |
| [Cigarette consumption period](StructureDefinition-mihub-pr-smoking-consumption-period.html) | Profile on `Observation` | Period with the average number of cigarettes per day, SNOMED CT 230056004, unit `/d`. The value 0 describes a complete interruption of smoking. The profile combines the data elements `cigaretteConsumptionPeriod`, `cigarettesPerDayInPeriod` and `smokingInterruptionPeriod`. |
| [Other tobacco or nicotine product](StructureDefinition-mihub-pr-smoking-other-product.html) | Profile on `Observation` | One product other than cigarettes as text, with period and amount, if known. It counts neither for the smoking duration nor for the pack-years. The profile follows the data element `otherTobaccoNicotineProductUse` of the catalogue. |
| [Method of calculating pack-years](CodeSystem-mihub-cs-smoking-pack-years-method.html) | CodeSystem and [ValueSet](ValueSet-mihub-vs-smoking-pack-years-method.html) | Three methods. There is no standard code for them. |
| [Smoking status: former smoker](Observation-mihub-exa-smoking-status-former.html) | Example | Synthetic |
| [Pack-years: 30, calculated year by year](Observation-mihub-exa-smoking-pack-years-30.html) | Example | Synthetic. Points to the three following periods |
| [Consumption period: 1990 to 2004](Observation-mihub-exa-smoking-consumption-1990-2004.html) | Example | Synthetic, 20 cigarettes per day |
| [Interruption of smoking: 2005 to 2007](Observation-mihub-exa-smoking-interruption-2005-2007.html) | Example | Synthetic, 0 cigarettes per day |
| [Consumption period: 2008 to 2017](Observation-mihub-exa-smoking-consumption-2008-2017.html) | Example | Synthetic, 30 cigarettes per day |
| [Pack-years: 25, self-estimate](Observation-mihub-exa-smoking-pack-years-self-estimate.html) | Example | Synthetic |
| [Other product: e-cigarette](Observation-mihub-exa-smoking-other-product-e-cigarette.html) | Example | Synthetic |

The data elements of the smoking history are part of the logical model [Data elements of early detection](StructureDefinition-MiHUBScreeningDataElements.html), because the catalogue keeps them in the phase `screening`.

ISiK 6.0.0 has no profile for pack-years. The guide therefore defines its own profile for them.

### Method of calculating pack-years

Every value names in `method` how it was determined. `performer` names the practice or the person it comes from.

| Code | Method | Use |
| --- | --- | --- |
| `yearly` | For each year of smoking the average number of cigarettes per day divided by 20, added up over all years. Consumption before a complete interruption counts only when the interruption lasted less than ten years. | Eligibility for early detection under the [German regulation on early detection of lung cancer](https://www.gesetze-im-internet.de/lukrfr_herkv/) (LuKrFrühErkV), section 1 paragraph 2 |
| `simple-estimate` | Packs per day times years of smoking | History taking in the conventional entry |
| `self-estimate` | Estimate by the person | Preparation, for example in a portal |

With `yearly`, `derivedFrom` points to the consumption periods. The validation reports a warning when they are missing. The guide does not check the calculated number.

The example calculates as follows. 1990 to 2004 are 15 years with 20 cigarettes per day, which gives 15 pack-years. The interruption from 2005 to 2007 lasted less than ten years, so the years before it count. 2008 to 2017 are 10 years with 30 cigarettes per day, which gives another 15 pack-years. The sum is 30.

### Open points

The catalogue of data elements lists these points as open. The profiles do not settle them:

- the reference date of the calculation and the handling of incomplete years
- the handling of hand-rolled cigarettes
- whether an ongoing smoking cessation counts as an interruption
- whether an interruption counts in which the person uses another product
- whether nicotine replacement is another product or a medication

The [questionnaire of early detection](module-screening.html#questionnaire) needs a rule for the first and the third point to calculate. It treats an ongoing cessation like any other interruption. That follows the interpretation of the G-BA. Both rules are a proposal and need clinical confirmation.

The creditable smoking duration (`creditableSmokingDurationYears`) is a separate eligibility criterion and not part of the calculation of pack-years. Its [profile](StructureDefinition-mihub-pr-screening-smoking-duration.html) is part of the module [Early detection](module-screening.html#profiles).

The list of all artifacts is under [Artifacts](artifacts.html).
