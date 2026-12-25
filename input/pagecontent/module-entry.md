Das Modul **Einstieg** (Kürzel `entry`) ist ein Entwurf. Es enthält noch keine Profile.

| | |
| --- | --- |
| Kürzel in Kennungen | `entry`, zum Beispiel `mihub-pr-entry-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-initial-entry-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-initial-entry-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Symptome bemerkt oder Zufallsbefund erhalten bis Verweis ins klinische Setting oder Abschluss der Abklärung. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | verbindlich, wenn das Modell abgenommen ist |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Datenelemente des Einstiegs](StructureDefinition-mihub-lm-entry-data-elements.html) | Logisches Modell | 12 Datenelemente der Phase `initialentry` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements), Stand v0.3.0-rc.1. Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

> [TODO: Profile, ValueSets und Beispiele des Moduls Einstieg beschreiben, sobald sie vorliegen.]
{: .ig-highlight .ig-highlight-grey}

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
