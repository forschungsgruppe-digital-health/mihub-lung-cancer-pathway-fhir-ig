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

Schritte, Verzweigungen, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte und Verzweigungen davor. Die Seite [Pfadrahmen](module-pathway.html#reihenfolge-und-verzweigungen) erklärt, wie Verzweigungen zu lesen sind. Der Katalog hat für diesen Teilpfad keine eigenen Datenelemente. Eingaben und Ausgaben stammen aus anderen Phasen des Katalogs, vor allem aus der hausärztlichen Versorgung. Wie sie zugeordnet sind, steht auf der Seite [Pfadrahmen](module-pathway.html#eingaben-und-ausgaben). Die Bedingungen und die Richtung der Daten hat die KI vorgeschlagen. Eine fachliche Prüfung steht aus.

{% include steps-diagnostic-de.md %}

### Leitlinien und Rechtsgrundlagen

Die Tabelle nennt je Schritt die Stellen, die das BPMN-Modell angibt, und weitere, die der Abgleich mit der Quelle vorschlägt. Fassungen und Vorgehen stehen auf der Seite [Pfadrahmen](module-pathway.html#leitlinien-und-rechtsgrundlagen). Eine fachliche Prüfung steht aus.

{% include sources-diagnostic-de.md %}

Beim Abgleich ist aufgefallen:

- Das Modell nennt Quellen nur bei Anamnese, Basislabor und CT. Alle Stellen zu Staging, Gewebeentnahme, Pathologie und Tumorboard sind Vorschläge.
- Für Mediastinoskopie, Thorakoskopie und chirurgische Biopsie nach unklarem Ergebnis (6.19, 6.26, 6.27) hat das Modell keinen Schritt.

### Offene Punkte

- Drei Aufgaben heißen im Modell nur „...?“. Zwei davon tragen die Frage, ob eine CT-Verlaufskontrolle oder der Übergang in die Früherkennung folgt. Der Ablauf führt sie als offene Aufgaben.
- Für Bildgebung und Gewebeentnahme nutzt der Ablauf Datenelemente anderer Phasen, zum Beispiel „PET-CT in der Nachsorge“. Ob die Diagnostik eigene Datenelemente braucht, ist offen. Für den Molekularstatus und die Aufklärungen gibt es im Katalog kein Datenelement.
- Das Lungentumorboard vor dem Staging gibt es laut Modell nur in der Region Cottbus. Ob der Leitfaden regionale Abläufe trennen soll, ist offen.
- Die zuweisende Einrichtung und die hausärztliche Praxis haben im Modell keinen eigenen Ablauf.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
