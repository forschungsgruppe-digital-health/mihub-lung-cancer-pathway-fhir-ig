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

Schritte, Verzweigungen, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte und Verzweigungen davor. Die Seite [Pfadrahmen](module-pathway.html#reihenfolge-und-verzweigungen) erklärt, wie Verzweigungen zu lesen sind. Der Katalog hat für diesen Teilpfad keine eigenen Datenelemente. Eingaben und Ausgaben stammen aus der hausärztlichen Versorgung und der Nachsorge. Wie sie zugeordnet sind, steht auf der Seite [Pfadrahmen](module-pathway.html#eingaben-und-ausgaben). Die Bedingungen und die Richtung der Daten hat die KI vorgeschlagen. Eine fachliche Prüfung steht aus.

{% include steps-planning-de.md %}

### Leitlinien und Rechtsgrundlagen

Die Tabelle nennt je Schritt die Stellen, die das BPMN-Modell angibt, und weitere, die der Abgleich mit der Quelle vorschlägt. Fassungen und Vorgehen stehen auf der Seite [Pfadrahmen](module-pathway.html#leitlinien-und-rechtsgrundlagen). Eine fachliche Prüfung steht aus.

{% include sources-planning-de.md %}

Beim Abgleich ist aufgefallen:

- Alle Quellen des Modells liegen in Kapitel 6.7 der S3-Leitlinie zur Operabilität. Version 5.1 setzt dieses Kapitel aus, weil es veraltet ist und überarbeitet wird.
- Gültig sind zur Operabilität und Resektabilität die Empfehlungen 8.26 und 8.28 bis 8.31. Im Stadium II und III soll die Diagnostik dafür nicht älter als 4 Wochen sein (8.29).
- Im Stadium IV soll die Entscheidung möglichst innerhalb von 10 Arbeitstagen nach der Diagnose fallen (8.79). Das Modell nennt keine Frist.

### Offene Punkte

- Der Katalog hat kein Datenelement für die Lungenfunktion vor der Behandlung, das Risiko der Resektion und die Entscheidung der Person. Der Behandlungsplan steht als Teil des Tumorboardbeschlusses im Ablauf.
- Das Modell versieht den Zusatz „Diagnosestellung“ beim Patientengespräch mit einem Fragezeichen.
- Ist weitere Diagnostik notwendig, endet der Teilpfad. Dass es danach in der Diagnostik weitergeht, steht nur als Text im Ablauf.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
