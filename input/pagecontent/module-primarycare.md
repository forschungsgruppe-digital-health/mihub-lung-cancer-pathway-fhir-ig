Das Modul **Hausärztliche Versorgung** (Kürzel `primarycare`) ist ein Entwurf. Es enthält noch keine Profile.

| | |
| --- | --- |
| Kürzel in Kennungen | `primarycare`, zum Beispiel `mihub-pr-primarycare-<name>` |
| Quelle | Phase `primarycare` des [Katalogs der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). Den Stand nennt die Seite [Logische Modelle](logical-models.html). Kein eigenes BPMN-Modell |
| Umfang | Angaben, die die hausärztliche Praxis entlang des gesamten Pfads braucht oder liefert, zum Beispiel Stammdaten, Begleiterkrankungen, Medikationsplan, Tumorstatus und Empfehlungen an die Praxis. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | Entwurf |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Datenelemente der hausärztlichen Versorgung](StructureDefinition-MiHUBPrimaryCareDataElements.html) | Logisches Modell | 38 Datenelemente der Phase `primarycare` aus dem Katalog. Den Stand nennt die Seite [Logische Modelle](logical-models.html). Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

32 der 38 Datenelemente kommen als Eingabe oder Ausgabe in den Abläufen der Teilpfade vor. Die übrigen sechs sind Stammdaten.

> [TODO: Profile, ValueSets und Beispiele des Moduls Hausärztliche Versorgung beschreiben, sobald sie vorliegen.]
{: .ig-highlight .ig-highlight-grey}

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
