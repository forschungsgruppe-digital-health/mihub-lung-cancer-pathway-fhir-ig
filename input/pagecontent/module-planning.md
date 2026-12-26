Das Modul **Behandlungsplanung** (Kürzel `planning`) ist ein Entwurf. Es enthält den Ablauf des Teilpfads mit seinen Aktivitäten. Eigene Profile für die Datenelemente fehlen noch.

| | |
| --- | --- |
| Kürzel in Kennungen | `planning`, zum Beispiel `mihub-pr-planning-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-treatment-planning-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-treatment-planning-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Diagnose liegt vor bis Übergang in die Behandlungsphase oder zurück in die Diagnostik. Patientengespräch, Tumorboard und molekulares Tumorboard gehören zu diesem Modul. |
| Stand des Modells | in Abnahme, Fassung vom 03.12.2026 |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | Entwurf |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Ablauf der Behandlungsplanung](PlanDefinition-mihub-pd-planning-workflow.html) | Ablaufdefinition | Alle 18 Aufgaben des BPMN-Modells als Schritte. Jeder Schritt verweist auf seine Aktivitätsdefinition. |

### Ablauf

Schritte, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte davor. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Der Katalog hat für diesen Teilpfad keine eigenen Datenelemente. Eingaben und Ausgaben stammen aus der hausärztlichen Versorgung. Der Katalog ordnet sie keiner Aufgabe dieses Modells zu. Die Zuordnung, die Richtung der Daten, die Bedingungen und die Quellen sind ein Vorschlag, den die KI erstellt hat. Eine fachliche Prüfung steht aus.

{% include steps-planning-de.md %}

### Offene Punkte

- Der Katalog braucht Datenelemente für die Lungenfunktion vor der Behandlung, das Risiko der Resektion, den Behandlungsplan und die Entscheidung der Person.
- Das Modell versieht den Zusatz „Diagnosestellung“ beim Patientengespräch mit einem Fragezeichen.
- Den Rücksprung in die Diagnostik beschreibt der Schritt „Patientengespräch“ als Text.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
