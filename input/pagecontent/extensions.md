Diese Seite beschreibt die Extensions des Leitfadens.

| Extension | Kontext | Zweck |
| --- | --- | --- |
| [Datenelement](StructureDefinition-mihub-ext-pathway-data-element.html) | `DataRequirement` | Eine Eingabe oder Ausgabe eines Schritts verweist auf ein Datenelement der [logischen Modelle](logical-models.html). FHIR R4 nennt an dieser Stelle nur den Typ der Ressource. |

### Extension von HL7

Ein Profil nutzt eine Extension von HL7:

| Extension | Profil | Zweck |
| --- | --- | --- |
| [Workflow Status Reason](http://hl7.org/fhir/extensions/StructureDefinition-workflow-statusReason.html) | [Teilnahme an der Früherkennung](StructureDefinition-mihub-pr-screening-episode.html) | Grund für das Ende der Teilnahme. `EpisodeOfCare` hat in FHIR R4 kein Feld dafür. HL7 führt die Extension mit Reifegrad 2 (`trial-use`). |
