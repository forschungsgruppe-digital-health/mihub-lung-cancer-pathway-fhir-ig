Das Modul **Behandlung** (Kürzel `treatment`) ist ein Entwurf. Es enthält noch keine Profile.

| | |
| --- | --- |
| Kürzel in Kennungen | `treatment`, zum Beispiel `mihub-pr-treatment-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-treatment-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-treatment-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Beginn der Behandlungsphase bis Ende der Behandlungsphase mit Übergang in die Nachsorge. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | Entwurf |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Datenelemente der Verlaufskontrolle unter Therapie](StructureDefinition-mihub-lm-treatment-data-elements.html) | Logisches Modell | 20 Datenelemente der Phase `surveillance` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), Stand v0.3.0-rc.1. Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft. Die Phase `surveillance` des Katalogs beschreibt die Verlaufskontrolle unter Systemtherapie. Sie ist diesem Modul vorläufig zugeordnet. Für Operation, Strahlentherapie und Systemtherapie selbst hat der Katalog noch keine Datenelemente.

> [TODO: Profile, ValueSets und Beispiele des Moduls Behandlung beschreiben, sobald sie vorliegen.]
{: .ig-highlight .ig-highlight-grey}

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
