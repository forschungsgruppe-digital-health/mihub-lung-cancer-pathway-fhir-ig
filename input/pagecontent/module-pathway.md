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
| [Pfaddefinition](StructureDefinition-mihub-pr-pathway-pathway-definition.html) | Profil auf `cpg-pathwaydefinition` | Pfad als Liste seiner Teilpfade |
| [Ablaufdefinition](StructureDefinition-mihub-pr-pathway-workflow-definition.html) | Profil auf `cpg-workflowdefinition` | Reihenfolge der Schritte in `relatedAction` mit der Beziehung `before-start`, [Eingaben und Ausgaben](cpg-data.html) je Schritt |
| [Strategiedefinition](StructureDefinition-mihub-pr-pathway-strategy-definition.html) | Profil auf `cpg-strategydefinition` | Teilpfad als Bündel seiner Empfehlungen |
| [Empfehlungsdefinition](StructureDefinition-mihub-pr-pathway-recommendation-definition.html) | Profil auf `cpg-recommendationdefinition` | Einzelne Empfehlung als Regel |
| [Aktivitätsdefinition](StructureDefinition-mihub-pr-pathway-activity-definition.html) | Profil auf `cpg-computableactivity` | Einzelne Aktivität des Pfads |
| [Pfadinstanz](StructureDefinition-mihub-pr-pathway-care-plan.html) | Profil auf `cpg-careplan` | Pfad einer Person |
| [Pfadaufgabe](StructureDefinition-mihub-pr-pathway-task.html) | Profil auf `cpg-task` | Aufgabe im Pfad einer Person |

Die Definitionen und Beispiele stehen auf der Seite [CPG-Vorschau](cpg.html).

### Bezug zu CPG-on-FHIR und CRMI

Die Profile leiten in dieser Vorschau von CPG-on-FHIR 2.0.0 ab. Zusätzlich verlangen sie die Mindestangaben der teilbaren Profile von CRMI 2.0.0, ohne von CRMI abzuhängen. Auf `main` sind die Profile schlank und leiten nicht von CPG ab.

> [TODO: Pfaddefinitionen der Teilpfade und ihre Aktivitäten beschreiben, sobald sie vorliegen.]
{: .ig-highlight .ig-highlight-grey}

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
