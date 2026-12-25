Das Modul **Nachsorge** (Kürzel `aftercare`) ist ein Entwurf. Es enthält noch keine Profile.

| | |
| --- | --- |
| Kürzel in Kennungen | `aftercare`, zum Beispiel `mihub-pr-aftercare-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-aftercare-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-aftercare-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Nach kurativer Therapie bis Abschluss der spezialfachärztlichen Nachsorge, Versorgung Langzeitüberlebender oder Vorstellung in der Tumorkonferenz. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | Entwurf. Der Nachsorgeplan ist diesem Modul vorläufig zugeordnet |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Datenelemente der Nachsorge](StructureDefinition-mihub-lm-aftercare-data-elements.html) | Logisches Modell | 34 Datenelemente der Phase `followup` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), Stand v0.3.0-rc.1. Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

> [TODO: Profile, ValueSets und Beispiele des Moduls Nachsorge beschreiben, sobald sie vorliegen.]
{: .ig-highlight .ig-highlight-grey}

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
