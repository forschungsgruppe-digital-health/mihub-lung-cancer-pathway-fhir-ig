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
| [Pack-years](StructureDefinition-mihub-pr-smoking-pack-years.html) | Profile on `Observation` | Calculated pack-years with SNOMED CT 782516008 as the required code and LOINC 8664-5 as an additional code. The value is a quantity. |
| [Smoking status: former smoker](Observation-mihub-exa-smoking-status-former.html) | Example | Synthetic |
| [Pack-years: 30](Observation-mihub-exa-smoking-pack-years-30.html) | Example | Synthetic |

ISiK 6.0.0 has no profile for pack-years. The guide therefore defines its own profile for them.

### Open points

> [TODO(MS): Decide on the unit of pack-years. UCUM has no unit for them. Until the decision the example carries the unit as free text.]
{: .ig-highlight .ig-highlight-grey}

> [TODO(MS): Decide whether the profile prescribes the calculation of pack-years according to the German ordinance on lung cancer screening and whether start of smoking, end of smoking and cigarettes per day become elements of their own. A logical model of the module is still missing.]
{: .ig-highlight .ig-highlight-grey}

The list of all artifacts is under [Artifacts](artifacts.html).
