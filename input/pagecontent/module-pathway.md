Das Modul **Pfadrahmen** (Kürzel `pathway`) ist ein Entwurf.

| | |
| --- | --- |
| Kürzel in Kennungen | `pathway`, zum Beispiel `mihub-pr-pathway-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-overarching-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-overarching-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Zugang zur Versorgung bis Ende der Versorgung, kein Lungenkarzinom, Screeningzyklus beendet oder keine Teilnahme. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | verbindlich, wenn das Modell abgenommen ist |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Pfaddefinition](StructureDefinition-mihub-pr-pathway-plan-definition.html) | Profil auf `PlanDefinition` | Pfad oder Teilpfad. Die Reihenfolge der Schritte steht nur in `relatedAction` mit der Beziehung `before-start`. |
| [Aktivitätsdefinition](StructureDefinition-mihub-pr-pathway-activity-definition.html) | Profil auf `ActivityDefinition` | Einzelne Aktivität des Pfads |
| [Pfadinstanz](StructureDefinition-mihub-pr-pathway-care-plan.html) | Profil auf `CarePlan` | Pfad einer Person |
| [Pfadaufgabe](StructureDefinition-mihub-pr-pathway-task.html) | Profil auf `Task` | Aufgabe im Pfad einer Person |
| [Pfad mit zwei Schritten](PlanDefinition-mihub-pd-pathway-example.html) | Beispiel | Synthetisch, zeigt nur die Struktur |
| [Pfadinstanz](CarePlan-mihub-exa-pathway-care-plan.html) und [Pfadaufgabe](Task-mihub-exa-pathway-task.html) | Beispiele | Synthetisch |

### Bezug zu CPG-on-FHIR und CRMI

Die Profile sind bewusst schlank. Sie übernehmen die Pflichtangaben der berechenbaren Profile von CPG-on-FHIR 2.0.0 und die Mindestangaben der teilbaren Profile von CRMI 2.0.0. Sie leiten nicht von ihnen ab, und der Leitfaden hängt von keinem der beiden Pakete ab. Die Zuordnung steht im Reiter „Mappings“ der Profile. Diese Festlegung ist vorläufig.

> [TODO: Pfaddefinitionen der Teilpfade und ihre Aktivitäten beschreiben, sobald sie vorliegen.]
{: .ig-highlight .ig-highlight-grey}

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
