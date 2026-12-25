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
| [Pathway definition](StructureDefinition-mihub-pr-pathway-plan-definition.html) | Profile on `PlanDefinition` | Pathway or sub-pathway. Only `relatedAction` with the relationship `before-start` states the order of the steps. |
| [Activity definition](StructureDefinition-mihub-pr-pathway-activity-definition.html) | Profile on `ActivityDefinition` | Single activity of the pathway |
| [Pathway instance](StructureDefinition-mihub-pr-pathway-care-plan.html) | Profile on `CarePlan` | Pathway of a person |
| [Pathway task](StructureDefinition-mihub-pr-pathway-task.html) | Profile on `Task` | Task in the pathway of a person |
| [Pathway with two steps](PlanDefinition-mihub-pd-pathway-example.html) | Example | Synthetic, shows the structure only |
| [Pathway instance](CarePlan-mihub-exa-pathway-care-plan.html) and [Pathway task](Task-mihub-exa-pathway-task.html) | Examples | Synthetic |

### Relation to CPG-on-FHIR and CRMI

The profiles are lean on purpose. They take over the required elements of the computable profiles of CPG-on-FHIR 2.0.0 and the minimum of the shareable profiles of CRMI 2.0.0. They do not derive from them, and the guide depends on neither package. The mapping is on the tab "Mappings" of the profiles. This decision is provisional.

> [TODO: Describe the pathway definitions of the sub-pathways and their activities once they exist.]
{: .ig-highlight .ig-highlight-grey}

The list of all artifacts is under [Artifacts](artifacts.html).
