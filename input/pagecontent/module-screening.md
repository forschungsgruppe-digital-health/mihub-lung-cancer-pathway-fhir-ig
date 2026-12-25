Das Modul **Früherkennung** (Kürzel `screening`) ist ein Entwurf. Es enthält noch keine Profile.

| | |
| --- | --- |
| Kürzel in Kennungen | `screening`, zum Beispiel `mihub-pr-screening-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-screening-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-screening-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Aufforderung zur Lungenkrebs-Früherkennung oder eigenes Interesse bis Ende des Screenings oder Überweisung zur weiteren Behandlung. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | Teil 1 verbindlich |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Datenelemente der Früherkennung](StructureDefinition-MiHUBScreeningDataElements.html) | Logisches Modell | 51 Datenelemente der Phase `screening` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), Stand v0.3.0-rc.1. Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |
| [Ablauf der Früherkennung](PlanDefinition-mihub-pd-screening-workflow.html) | Ablaufdefinition | Schritte des BPMN-Modells mit Aktivitäten, [Eingaben und Ausgaben](cpg-data.html). Nur in der [CPG-Vorschau](cpg.html) |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

> [TODO: Profile, ValueSets und Beispiele des Moduls Früherkennung beschreiben, sobald sie vorliegen.]
{: .ig-highlight .ig-highlight-grey}

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
