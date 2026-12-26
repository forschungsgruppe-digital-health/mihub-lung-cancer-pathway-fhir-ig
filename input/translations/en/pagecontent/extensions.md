This page describes the extensions of the guide.

| Extension | Context | Purpose |
| --- | --- | --- |
| [Data element](StructureDefinition-mihub-ext-pathway-data-element.html) | `DataRequirement` | An input or output of a step points to a data element of the [logical models](logical-models.html). FHIR R4 states only the type of the resource there. |

### Extension of HL7

One profile uses an extension of HL7:

| Extension | Profile | Purpose |
| --- | --- | --- |
| [Workflow Status Reason](http://hl7.org/fhir/extensions/StructureDefinition-workflow-statusReason.html) | [Participation in the screening](StructureDefinition-mihub-pr-screening-episode.html) | Reason for the end of the participation. `EpisodeOfCare` has no element for it in FHIR R4. HL7 states maturity level 2 (`trial-use`) for the extension. |
