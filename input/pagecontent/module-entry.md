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

Schritte, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte davor. Eingaben und Ausgaben sind Datenelemente des Katalogs. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Richtung der Daten, die Bedingungen und die Quellen haben die Autoren zugeordnet. Eine fachliche Prüfung steht aus.

{% include steps-entry-de.md %}

### Offene Punkte

- Der Katalog nennt das Datum der Röntgenaufnahme auch bei der Aufgabe „Röntgen-Thorax veranlassen“. Hier steht es nur beim Schritt, der die Aufnahme macht.
- Für die Rückmeldung an die Praxis und für die Empfehlung an Pneumologie oder Zentrum hat der Katalog kein eigenes Dokument.
- Der Weg über die Notaufnahme endet im Modell ohne weitere Aufgabe.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
