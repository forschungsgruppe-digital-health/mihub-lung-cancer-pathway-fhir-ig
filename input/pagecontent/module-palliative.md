Das Modul **Palliativversorgung** (Kürzel `palliative`) ist ein Entwurf. Es enthält den Ablauf des Teilpfads mit seinen Aktivitäten. Eigene Profile für die Datenelemente fehlen noch.

| | |
| --- | --- |
| Kürzel in Kennungen | `palliative`, zum Beispiel `mihub-pr-palliative-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-palliative-care-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-palliative-care-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Gesicherte, nicht heilbare Lungenkrebsdiagnose bis Abschluss des Versorgungszyklus oder Tod. |
| Stand des Modells | unfertiger Entwurf ohne Abnahme |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | Entwurf |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Ablauf der Palliativversorgung](PlanDefinition-mihub-pd-palliative-workflow.html) | Ablaufdefinition | Alle 17 Aufgaben des BPMN-Modells als Schritte. Jeder Schritt verweist auf seine Aktivitätsdefinition. |
| [Datenelemente der Palliativversorgung](StructureDefinition-MiHUBPalliativeDataElements.html) | Logisches Modell | 20 Datenelemente der Phase `palliative` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). Den Stand nennt die Seite [Logische Modelle](logical-models.html). Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

### Ablauf

Schritte, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte davor. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Eingaben und Ausgaben stammen aus der Palliativversorgung, der Verlaufskontrolle unter Therapie und der hausärztlichen Versorgung. Der Katalog ordnet sie keiner Aufgabe dieses Modells zu. Die Zuordnung, die Richtung der Daten, die Bedingungen und die Quellen sind ein Vorschlag, den die KI erstellt hat. Eine fachliche Prüfung steht aus.

{% include steps-palliative-de.md %}

### Offene Punkte

- Das Modell nennt Empfehlungen zweier Leitlinien mit Kürzeln und ohne Fassung. Der Ablauf übernimmt sie deshalb nicht als Quelle.
- Aus der Basisversorgung, der Beratung und der Sterbephase kann das Modell einzelne Maßnahmen auswählen. Diese Auswahl steht nur als Text im Ablauf.
- Die Person und ihre Angehörigen haben im Modell keine eigene Rolle.
- Das Angebot in den ersten zwei Monaten steht als Text, weil das Modell keinen Schritt für die Diagnose hat, ab dem die Frist läuft.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
