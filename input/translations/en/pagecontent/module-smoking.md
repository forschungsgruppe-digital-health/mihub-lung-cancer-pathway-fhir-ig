The module **Smoking history** (short name `smoking`) is a draft. It contains two profiles and two synthetic examples.

| | |
| --- | --- |
| Short name in identifiers | `smoking`, for example `mihub-pr-smoking-<name>` |
| Source | Preparatory work on the smoking history for lung cancer screening. No BPMN model of its own |
| Scope | Smoking status and pack-years as the basis of the eligibility check for early detection. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | for trial use |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Smoking status](StructureDefinition-mihub-pr-smoking-status.html) | Profile on `ISiKRaucherStatus` (ISiK 6.0.0) | Smoking status with LOINC 72166-2 and the answers of the value set of ISiK. The profile does not change the rules of ISiK. |
| [Pack-years](StructureDefinition-mihub-pr-smoking-pack-years.html) | Profile on `Observation` | Calculated pack-years with SNOMED CT 401201003 as the required code. The value is a quantity. The profile follows the data element `packYearsCalculated` of the catalogue. |
| [Smoking status: former smoker](Observation-mihub-exa-smoking-status-former.html) | Example | Synthetic |
| [Pack-years: 30](Observation-mihub-exa-smoking-pack-years-30.html) | Example | Synthetic |

The data elements of the smoking history are part of the logical model [Data elements of early detection](StructureDefinition-mihub-lm-screening-data-elements.html), because the catalogue keeps them in the phase `screening`.

ISiK 6.0.0 has no profile for pack-years. The guide therefore defines its own profile for them.

### Open points

> [TODO(MS): Decide on the unit of pack-years. The catalogue of data elements proposes the UCUM annotation `{PackYears}` and records as an open point whether it should be `{pack-years}`. The example uses `{PackYears}`.]
{: .ig-highlight .ig-highlight-grey}

> [TODO(MS): Decide whether the profile represents the calculation method of pack-years. The catalogue names three methods and has data elements of their own for consumption periods, cigarettes per day, interruptions and creditable years of smoking. There are no profiles for them yet.]
{: .ig-highlight .ig-highlight-grey}

The list of all artifacts is under [Artifacts](artifacts.html).
