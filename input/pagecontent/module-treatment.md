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

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft. Die Phase `surveillance` des Katalogs beschreibt die Verlaufskontrolle unter Systemtherapie. Sie ist diesem Modul zugeordnet. Für Operation und Strahlentherapie enthält sie keine Datenelemente. Zur Systemtherapie selbst nennt sie nur Regime und Therapielinie.

### Ablauf

Schritte, Verzweigungen, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte und Verzweigungen davor. Die Seite [Pfadrahmen](module-pathway.html#reihenfolge-und-verzweigungen) erklärt, wie Verzweigungen zu lesen sind. Eingaben und Ausgaben sind Datenelemente des Katalogs. Wie sie zugeordnet sind, steht auf der Seite [Pfadrahmen](module-pathway.html#eingaben-und-ausgaben). Die Bedingungen und die Richtung der Daten hat die KI vorgeschlagen. Eine fachliche Prüfung steht aus.

{% include steps-treatment-de.md %}

### Leitlinien und Rechtsgrundlagen

Die Tabelle nennt je Schritt die Stellen, die das BPMN-Modell angibt, und weitere, die der Abgleich mit der Quelle vorschlägt. Fassungen und Vorgehen stehen auf der Seite [Pfadrahmen](module-pathway.html#leitlinien-und-rechtsgrundlagen). Eine fachliche Prüfung steht aus.

{% include sources-treatment-de.md %}

Beim Abgleich ist aufgefallen:

- Die Empfehlung 5.68, die das Modell bei der Radiotherapie nennt, gibt es in der S3-Leitlinie nicht. Der Ablauf zitiert sie nicht.
- Bei fünf Empfehlungen nennt das Modell einen anderen Grad als die Leitlinie: 8.23, 8.24, 8.48, 8.50 und 8.141. Die Tabelle nennt den Grad der Leitlinie.
- Das Modell sieht unter zielgerichteter Therapie alle 6 bis 8 Monate eine MRT des Gehirns vor. Die Leitlinie nennt je nach Treibermutation 3 bis 9 Monate (8.132, 8.139, 8.143, 8.145, 8.147) oder als Beispiel 6 oder 12 Monate (8.120).
- Beim Monitoring nennt das Modell die Empfehlung zu besonderen Risikofaktoren nur für das Plattenepithelkarzinom (8.87). Für die anderen nicht-kleinzelligen Karzinome ist es 8.103. Eine Verlaufskontrolle für jede Systemtherapie (16.2, 16.9) zeigt das Modell nicht.
- Zum kleinzelligen Karzinom nennt das Modell keine Quelle. Die Empfehlungen aus Kapitel 9 sind Vorschläge.

### Offene Punkte

- Eigene Datenelemente für Resektion, Radiotherapie und sonstige Therapie hat der Katalog nicht. Als Ausgabe schlägt der Ablauf „Erfolgte Tumortherapie“ vor.
- Im Modell laufen Therapien und Kontrollen so lange im Kreis, bis die Systemtherapie endet. Auch jede weitere Therapielinie beginnt von vorn. Der Ablauf zeigt einen Durchgang und beschreibt die Rücksprünge als Text.
- Das Modell fragt in seinen Anmerkungen, ob der Studieneinschluss hier entfällt, ob das molekulare Tumorboard erneut möglich ist und ob die Bezeichnung der ambulanten Palliativversorgung stimmt.
- Das Modell endet immer mit dem Übergang in die Nachsorge. Das übergreifende Modell führt nach einer nicht kurativen Therapie dagegen in die Palliativversorgung, und das Modell der Nachsorge gilt nur nach kurativer Therapie. Der Widerspruch ist in den BPMN-Modellen zu klären.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
