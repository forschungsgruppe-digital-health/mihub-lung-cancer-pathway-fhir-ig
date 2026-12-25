The module **Pathway frame** (short name `pathway`) is a draft.

| | |
| --- | --- |
| Short name in identifiers | `pathway`, for example `mihub-pr-pathway-<name>` |
| Source | BPMN model [`lung-cancer-overarching-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-overarching-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From access to care to the end of care, no lung carcinoma, screening cycle ended or no participation. |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | for trial use, once the model is accepted |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Pathway definition](StructureDefinition-mihub-pr-pathway-pathway-definition.html) | Profile on `cpg-pathwaydefinition` | Pathway as the list of its sub-pathways |
| [Workflow definition](StructureDefinition-mihub-pr-pathway-workflow-definition.html) | Profile on `cpg-workflowdefinition` | Order of the steps in `relatedAction` with the relationship `before-start`, [inputs and outputs](cpg-data.html) per step |
| [Strategy definition](StructureDefinition-mihub-pr-pathway-strategy-definition.html) | Profile on `cpg-strategydefinition` | Sub-pathway as a group of its recommendations |
| [Recommendation definition](StructureDefinition-mihub-pr-pathway-recommendation-definition.html) | Profile on `cpg-recommendationdefinition` | Single recommendation as a rule |
| [Activity definition](StructureDefinition-mihub-pr-pathway-activity-definition.html) | Profile on `cpg-computableactivity` | Single activity of the pathway |
| [Pathway instance](StructureDefinition-mihub-pr-pathway-care-plan.html) | Profile on `cpg-careplan` | Pathway of a person |
| [Pathway task](StructureDefinition-mihub-pr-pathway-task.html) | Profile on `cpg-task` | Task in the pathway of a person |

The definitions and examples are on the page [CPG preview](cpg.html).

### Relation to CPG-on-FHIR and CRMI

In this preview the profiles derive from CPG-on-FHIR 2.0.0. They also require the minimum of the shareable profiles of CRMI 2.0.0 without a dependency on CRMI. On `main` the profiles are lean and do not derive from CPG.

> [TODO: Describe the pathway definitions of the sub-pathways and their activities once they exist.]
{: .ig-highlight .ig-highlight-grey}

The list of all artifacts is under [Artifacts](artifacts.html).
