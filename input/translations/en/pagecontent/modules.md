The guide is divided into modules. The modules follow the sub-pathways of the [BPMN model of the lung cancer patient pathway](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway), release v0.7.0-rc.3. All modules are drafts.

| Module | Short name | Sub-pathway in the pathway model | Planned status in version 1.0.0 |
| --- | --- | --- | --- |
| [Base](module-base.html) | `base` | – | for trial use |
| [Pathway frame](module-pathway.html) | `pathway` | `lung-cancer-overarching-pathway` | for trial use, once the model is accepted |
| [Smoking history](module-smoking.html) | `smoking` | – | for trial use |
| [Initial entry](module-entry.html) | `entry` | `lung-cancer-initial-entry-pathway` | for trial use, once the model is accepted |
| [Early detection](module-screening.html) | `screening` | `lung-cancer-screening-pathway` | part 1 for trial use, part 2 draft |
| [Diagnostics](module-diagnostic.html) | `diagnostic` | `lung-cancer-diagnostic-pathway` | draft |
| [Treatment planning](module-planning.html) | `planning` | `lung-cancer-treatment-planning-pathway` | draft |
| [Treatment](module-treatment.html) | `treatment` | `lung-cancer-treatment-pathway` | draft |
| [Aftercare](module-aftercare.html) | `aftercare` | `lung-cancer-aftercare-pathway` | draft. The aftercare plan is assigned to this module for the time being |
| [Palliative care](module-palliative.html) | `palliative` | `lung-cancer-palliative-care-pathway` | draft |
| [Primary care](module-primarycare.html) | `primarycare` | – | draft |

"For trial use" means the standards status `trial-use`. Everything else stays `draft`. A module moves to trial use only when its clinical basis has been accepted.

Early detection has two parts. Part 1 is the eligibility check in the referring practice with the smoking history, the information, the consent and the report. Part 2 covers the examination with the low-dose CT, the findings and the recommendation.

> [TODO: HL7 assigns the status `trial-use` only after a ballot. The project has to decide which procedure takes its place.]
{: .ig-highlight .ig-highlight-grey}

### Study inclusion

The sub-pathway for study inclusion is not a module of this guide. Its sequence exists as a draft, see [Study inclusion](study-inclusion.html).

### Health pass

The health pass is described in a [guide of its own](https://github.com/forschungsgruppe-digital-health/mihub-health-pass-fhir-ig). So far it holds only the scaffold and no profiles.
