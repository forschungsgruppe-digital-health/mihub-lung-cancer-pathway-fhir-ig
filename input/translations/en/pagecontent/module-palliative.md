The module **Palliative care** (short name `palliative`) is a draft. It contains the sequence of the sub-pathway with its activities. Profiles for the data elements are still missing.

| | |
| --- | --- |
| Short name in identifiers | `palliative`, for example `mihub-pr-palliative-<name>` |
| Source | BPMN model [`lung-cancer-palliative-care-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-palliative-care-pathway.bpmn) of the patient pathway, release v0.7.0-rc.3 |
| Scope | From a confirmed, incurable lung cancer diagnosis to the end of the care cycle or death. |
| State of the model | unfinished draft without acceptance |
| Status of the artifacts | `draft` |
| Planned status in version 1.0.0 | draft |

### Artifacts

| Artifact | Kind | Content |
| --- | --- | --- |
| [Sequence of the palliative care](PlanDefinition-mihub-pd-palliative-workflow.html) | Workflow definition | All 17 tasks of the BPMN model as steps. Every step points to its activity definition. |
| [Data elements of palliative care](StructureDefinition-MiHUBPalliativeDataElements.html) | Logical model | 20 data elements of the phase `palliative` from the [catalogue of lung cancer data elements](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). The page [Logical models](logical-models.html) names its state. The model is generated from the catalogue and contains name, label, definition, data type and cardinality. Codes are not taken over yet. The labels and definitions of the elements are in German only. |

All data elements are author drafts and not clinically reviewed.

### Sequence

Steps, participants and order come from the BPMN model. The column "Follows" holds the numbers of the steps before. A test compares the sequence with the model on every change. Inputs and outputs come from the palliative care, the monitoring during therapy and primary care. The catalogue assigns them to no task of this model. The assignment, the direction of the data, the conditions and the sources are a proposal made by the AI. A clinical review is pending. The labels of the data are in German only.

{% include steps-palliative-en.md %}

### Open points

- The model names recommendations of two guidelines with short names and without a version. The sequence therefore does not take them over as a source.
- The model can select single measures from the basic care, the consultation and the dying phase. This selection is only text in the sequence.
- The person and their relatives have no role of their own in the model.
- The offer in the first two months is text, because the model has no step for the diagnosis from which the time runs.

The list of all artifacts is under [Artifacts](artifacts.html).
