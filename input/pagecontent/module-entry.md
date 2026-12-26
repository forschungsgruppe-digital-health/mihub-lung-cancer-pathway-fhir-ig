Das Modul **Einstieg** (Kürzel `entry`) ist ein Entwurf. Es enthält den Ablauf des Teilpfads mit seinen Aktivitäten. Eigene Profile für die Datenelemente fehlen noch.

| | |
| --- | --- |
| Kürzel in Kennungen | `entry`, zum Beispiel `mihub-pr-entry-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-initial-entry-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-initial-entry-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Symptome bemerkt oder Zufallsbefund erhalten bis Verweis ins klinische Setting oder Abschluss der Abklärung. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | verbindlich, wenn das Modell abgenommen ist |

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Ablauf des Einstiegs](PlanDefinition-mihub-pd-entry-workflow.html) | Ablaufdefinition | Alle 23 Aufgaben des BPMN-Modells als Schritte. Jeder Schritt verweist auf seine Aktivitätsdefinition. |
| [Datenelemente des Einstiegs](StructureDefinition-MiHUBEntryDataElements.html) | Logisches Modell | 12 Datenelemente der Phase `initialentry` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). Den Stand nennt die Seite [Logische Modelle](logical-models.html). Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

### Ablauf

Schritte, Verzweigungen, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte und Verzweigungen davor. Die Seite [Pfadrahmen](module-pathway.html#reihenfolge-und-verzweigungen) erklärt, wie Verzweigungen zu lesen sind. Eingaben und Ausgaben sind Datenelemente des Katalogs. Wie sie zugeordnet sind, steht auf der Seite [Pfadrahmen](module-pathway.html#eingaben-und-ausgaben). Die Bedingungen und die Richtung der Daten hat die KI vorgeschlagen. Eine fachliche Prüfung steht aus.

{% include steps-entry-de.md %}

### Leitlinien und Rechtsgrundlagen

Die Tabelle nennt je Schritt die Stellen, die das BPMN-Modell angibt, und weitere, die der Abgleich mit der Quelle vorschlägt. Fassungen und Vorgehen stehen auf der Seite [Pfadrahmen](module-pathway.html#leitlinien-und-rechtsgrundlagen). Eine fachliche Prüfung steht aus.

{% include sources-entry-de.md %}

Beim Abgleich ist aufgefallen:

- Für einen Rundherd empfiehlt die S3-Leitlinie CT-Kontrollen ab 5 mm bis unter 8 mm (6.33) und die pathologische Klärung über 8 mm (6.42). Genau 8 mm nennt sie nicht. Das Modell beginnt die Klärung bei 8 mm.
- Das Modell unterscheidet subsolide Rundherde nicht (6.38 bis 6.40). Eine PET-CT bei einem Malignitätsrisiko über 10 Prozent (6.41) hat keinen eigenen Schritt.
- Den Weg zur Operation oder Strahlentherapie ohne vorherige Biopsie (6.43, 6.44) zeigt das Modell nicht.

### Offene Punkte

- Für die Rückmeldung an die Praxis und für die Empfehlung an Pneumologie oder Zentrum hat der Katalog kein eigenes Dokument. Die Schritte nennen ersatzweise den Befund und die Empfehlung zum weiteren Vorgehen.
- Der Weg über die Notaufnahme endet im Modell ohne weitere Aufgabe.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
