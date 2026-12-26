Das Modul **Diagnostik** (Kürzel `diagnostic`) ist ein Entwurf. Es enthält den Ablauf des Teilpfads mit seinen Aktivitäten. Eigene Profile für die Datenelemente fehlen noch.

| | |
| --- | --- |
| Kürzel in Kennungen | `diagnostic`, zum Beispiel `mihub-pr-diagnostic-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-diagnostic-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-diagnostic-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Akuteinweisung oder Überweisung bis Ende der Staging-Diagnostik und Übergang in Behandlungsplanung oder Behandlung, oder Austritt aus dem Pfad. |
| Stand des Modells | in Abnahme, Fassung vom 03.12.2026 |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | Entwurf |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Ablauf der Diagnostik](PlanDefinition-mihub-pd-diagnostic-workflow.html) | Ablaufdefinition | Alle 28 Aufgaben des BPMN-Modells als Schritte. Jeder Schritt verweist auf seine Aktivitätsdefinition. |

### Ablauf

Schritte, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte davor. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Der Katalog hat für diesen Teilpfad keine eigenen Datenelemente. Eingaben und Ausgaben stammen aus dem Einstieg, der Raucheranamnese und der hausärztlichen Versorgung. Der Katalog ordnet sie keiner Aufgabe dieses Modells zu. Die Zuordnung, die Richtung der Daten, die Bedingungen und die Quellen sind ein Vorschlag, den die KI erstellt hat. Eine fachliche Prüfung steht aus.

{% include steps-diagnostic-de.md %}

### Offene Punkte

- Drei Aufgaben heißen im Modell nur „...?“. Zwei davon tragen die Frage, ob eine CT-Verlaufskontrolle oder der Übergang in die Früherkennung folgt. Der Ablauf führt sie als offene Aufgaben.
- Der Katalog braucht Datenelemente für Bildgebung, Gewebeentnahme, Pathologie und Staging.
- Das Lungentumorboard vor dem Staging gibt es laut Modell nur in der Region Cottbus. Ob der Leitfaden regionale Abläufe trennen soll, ist offen.
- Die zuweisende Einrichtung und die hausärztliche Praxis haben im Modell keinen eigenen Ablauf.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
