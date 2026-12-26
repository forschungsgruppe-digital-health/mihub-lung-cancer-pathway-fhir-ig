Das Modul **Behandlung** (Kürzel `treatment`) ist ein Entwurf. Es enthält den Ablauf des Teilpfads mit seinen Aktivitäten. Eigene Profile für die Datenelemente fehlen noch.

| | |
| --- | --- |
| Kürzel in Kennungen | `treatment`, zum Beispiel `mihub-pr-treatment-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-treatment-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-treatment-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Beginn der Behandlungsphase bis Ende der Behandlungsphase mit Übergang in die Nachsorge. |
| Stand des Modells | in Abnahme, Fassung vom 03.12.2026 |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | Entwurf |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Ablauf der Behandlung](PlanDefinition-mihub-pd-treatment-workflow.html) | Ablaufdefinition | Alle 22 Aufgaben des BPMN-Modells als Schritte. Jeder Schritt verweist auf seine Aktivitätsdefinition. |
| [Datenelemente der Verlaufskontrolle unter Therapie](StructureDefinition-MiHUBTreatmentDataElements.html) | Logisches Modell | 20 Datenelemente der Phase `surveillance` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). Den Stand nennt die Seite [Logische Modelle](logical-models.html). Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft. Die Phase `surveillance` des Katalogs beschreibt die Verlaufskontrolle unter Systemtherapie. Sie ist diesem Modul zugeordnet. Für Operation und Strahlentherapie hat der Katalog noch keine Datenelemente. Zur Systemtherapie selbst nennt er nur Regime und Therapielinie.

### Ablauf

Schritte, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte davor. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Eingaben und Ausgaben stammen aus der Verlaufskontrolle unter Therapie und der hausärztlichen Versorgung. Der Katalog ordnet sie keiner Aufgabe dieses Modells zu. Die Zuordnung, die Richtung der Daten, die Bedingungen und die Quellen sind ein Vorschlag, den die KI erstellt hat. Eine fachliche Prüfung steht aus.

{% include steps-treatment-de.md %}

### Offene Punkte

- Resektion, Radiotherapie und sonstige Therapie haben im Katalog keine Datenelemente.
- Im Modell laufen Therapien und Kontrollen so lange im Kreis, bis die Systemtherapie endet. Auch jede weitere Therapielinie beginnt von vorn. Der Ablauf zeigt einen Durchgang und beschreibt die Rücksprünge als Text.
- Das Modell fragt in seinen Anmerkungen, ob der Studieneinschluss hier entfällt, ob das molekulare Tumorboard erneut möglich ist und ob die Bezeichnung der ambulanten Palliativversorgung stimmt.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
