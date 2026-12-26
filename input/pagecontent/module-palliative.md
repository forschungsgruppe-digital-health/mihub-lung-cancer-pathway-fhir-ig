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

Schritte, Verzweigungen, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte und Verzweigungen davor. Die Seite [Pfadrahmen](module-pathway.html#reihenfolge-und-verzweigungen) erklärt, wie Verzweigungen zu lesen sind. Eingaben und Ausgaben sind Datenelemente des Katalogs. Wie sie zugeordnet sind, steht auf der Seite [Pfadrahmen](module-pathway.html#eingaben-und-ausgaben). Die Bedingungen und die Richtung der Daten hat die KI vorgeschlagen. Eine fachliche Prüfung steht aus.

{% include steps-palliative-de.md %}

### Leitlinien und Rechtsgrundlagen

Die Tabelle nennt je Schritt die Stellen, die das BPMN-Modell angibt, und weitere, die der Abgleich mit der Quelle vorschlägt. Fassungen und Vorgehen stehen auf der Seite [Pfadrahmen](module-pathway.html#leitlinien-und-rechtsgrundlagen). Eine fachliche Prüfung steht aus.

{% include sources-palliative-de.md %}

Beim Abgleich ist aufgefallen:

- Das Modell nennt die Empfehlungen mit Kürzeln und ohne Fassung. Der Abgleich bezieht sie auf Version 5.1 der S3-Leitlinie Lungenkarzinom und auf Version 3.1 der S3-Leitlinie Palliativmedizin.
- Für 13 Empfehlungen der S3-Leitlinie Palliativmedizin nennt das Modell A oder B. Die Leitlinie führt sie als Expertenkonsens (EK) ohne Grad.
- Für den Umgang mit Todeswünschen (Kapitel 20) und für die Begleitung der Angehörigen vor der Sterbephase (Kapitel 7) hat das Modell keinen eigenen Schritt.

### Offene Punkte

- Aus der Basisversorgung, der Beratung und der Sterbephase kann das Modell einzelne Maßnahmen auswählen. Der Ablauf nennt dort „ein oder mehrere Zweige“. Wonach sie ausgewählt werden, sagt das Modell nicht.
- Die Person und ihre Angehörigen haben im Modell keine eigene Rolle.
- Die Sterbephase stellt das Modell nur auf dem Weg mit hoher Komplexität fest. Bei mittlerer Komplexität oder ohne allgemeine und spezialisierte Palliativversorgung folgt nur die erneute Einschätzung.
- Das Angebot in den ersten zwei Monaten steht als Text, weil das Modell keinen Schritt für die Diagnose hat, ab dem die Frist läuft.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
