Das Modul **Nachsorge** (Kürzel `aftercare`) ist ein Entwurf. Es enthält den Ablauf des Teilpfads mit seinen Aktivitäten. Eigene Profile für die Datenelemente fehlen noch.

| | |
| --- | --- |
| Kürzel in Kennungen | `aftercare`, zum Beispiel `mihub-pr-aftercare-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-aftercare-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-aftercare-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Nach kurativer Therapie bis Abschluss der spezialfachärztlichen Nachsorge, Versorgung Langzeitüberlebender oder Vorstellung in der Tumorkonferenz. |
| Stand des Modells | in Sichtung, noch keine Abnahme, Fassung vom 15.12.2026 |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | Entwurf. Der Nachsorgeplan ist diesem Modul vorläufig zugeordnet |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Ablauf der Nachsorge](PlanDefinition-mihub-pd-aftercare-workflow.html) | Ablaufdefinition | Alle 25 Aufgaben des BPMN-Modells als Schritte. Jeder Schritt verweist auf seine Aktivitätsdefinition. |
| [Datenelemente der Nachsorge](StructureDefinition-MiHUBAftercareDataElements.html) | Logisches Modell | 34 Datenelemente der Phase `followup` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). Den Stand nennt die Seite [Logische Modelle](logical-models.html). Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

### Ablauf

Schritte, Verzweigungen, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte und Verzweigungen davor. Die Seite [Pfadrahmen](module-pathway.html#reihenfolge-und-verzweigungen) erklärt, wie Verzweigungen zu lesen sind. Eingaben und Ausgaben sind Datenelemente des Katalogs. Wie sie zugeordnet sind, steht auf der Seite [Pfadrahmen](module-pathway.html#eingaben-und-ausgaben). Die Bedingungen und die Richtung der Daten hat die KI vorgeschlagen. Eine fachliche Prüfung steht aus.

{% include steps-aftercare-de.md %}

### Leitlinien und Rechtsgrundlagen

Die Tabelle nennt je Schritt die Stellen, die das BPMN-Modell angibt, und weitere, die der Abgleich mit der Quelle vorschlägt. Fassungen und Vorgehen stehen auf der Seite [Pfadrahmen](module-pathway.html#leitlinien-und-rechtsgrundlagen). Eine fachliche Prüfung steht aus.

{% include sources-aftercare-de.md %}

Beim Abgleich ist aufgefallen:

- Das Schema des Modells stimmt mit Tabelle 12 der Onkopedia-Leitlinie zum nicht-kleinzelligen Karzinom überein. Für das kleinzellige Karzinom hat das Modell kein Schema. Onkopedia nennt eines in Tabelle 9 der [Leitlinie SCLC](https://www.onkopedia.com/de/onkopedia/guidelines/lungenkarzinom-kleinzellig-sclc/@@guideline/html/index.html).
- Die S3-Leitlinie sieht die körperliche Untersuchung bei jedem Termin vor (16.7). Im Modell ist sie eine individuelle Entscheidung.
- Die S3-Leitlinie empfiehlt nach 5 Jahren die Aufnahme in ein Screeningprogramm (16.7). Das Modell hat dafür nur ein Endereignis.

### Offene Punkte

- Das Modell nennt für die Termine zwei Schemata, eines aus der S3-Leitlinie und eines aus Onkopedia. Der Ablauf verweist auf den Nachsorgeplan und enthält kein Intervall.
- Zum Nachsorgeplan sagt das Datenelement des Katalogs nur, ob ein Plan vorliegt. Ein Profil für den Plan fehlt noch.
- Die Symptomabklärung und die Anforderungen und Verordnungen sind im Modell Unterprozesse. Ihre Aufgaben stehen als eigene Schritte im Ablauf.
- Der Übergang in die Versorgung Langzeitüberlebender ist im Modell ein Endereignis ohne Aufgabe. Die Ausgänge der Verzweigung davor („Weiterbehandlung notwendig?“) wirken vertauscht.
- Ob ein Rezidiv oder eine Neubildung vorliegt, fragt das Modell nur bei unauffälliger Bildgebung.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
