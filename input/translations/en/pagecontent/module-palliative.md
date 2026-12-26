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

Steps, branchings, participants and order come from the BPMN model. A test compares the sequence with the model on every change. The column "Follows" holds the numbers of the steps and branchings before. The page [Pathway frame](module-pathway.html#order-and-branchings) explains how to read the branchings. Inputs and outputs are data elements of the catalogue. Their labels are in German only. The page [Pathway frame](module-pathway.html#inputs-and-outputs) describes how they are assigned. The conditions and the direction of the data are a proposal made by the AI. A clinical review is pending.

{% include steps-palliative-en.md %}

### Guidelines and regulations

For each step the table names the places that the BPMN model states and further ones that the comparison with the source proposes. The page [Pathway frame](module-pathway.html#guidelines-and-regulations) names the versions and the method. A clinical review is pending.

{% include sources-palliative-en.md %}

Findings of the comparison:

- The model names the recommendations with short names and without a version. The comparison takes them for version 5.1 of the S3 guideline on lung cancer and version 3.1 of the S3 guideline on palliative care.
- For 13 recommendations of the S3 guideline on palliative care the model states A or B. The guideline marks them as expert consensus (EK) without a grade.
- The model has no step of its own for dealing with a wish to die (chapter 20) and for the support of the relatives before the dying phase (chapter 7).

### Open points

- The model can select single measures from the basic care, the consultation and the dying phase. The sequence says "one or more branches" there. The model does not say what the selection depends on.
- The person and their relatives have no role of their own in the model.
- The model establishes the dying phase only on the way with a high complexity. With a medium complexity, or without general and specialised palliative care, only the re-evaluation follows.
- The offer in the first two months is text, because the model has no step for the diagnosis from which the time runs.

The list of all artifacts is under [Artifacts](artifacts.html).
