Der Studieneinschluss ist im Pfadmodell als eigener Teilpfad beschrieben. Er ist kein Modul dieses Leitfadens. Diese Seite zeigt seinen Ablauf als Entwurf.

| | |
| --- | --- |
| Quelle | BPMN-Modell [`lung-cancer-study-inclusion-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-study-inclusion-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Einschluss in das MASTER-Programm von der Anfrage bis zum Ende des Follow-ups. |
| Stand des Modells | aus dem Vorprojekt MiHUBx, eine Abnahme ist nicht vorgesehen |
| Status der Artefakte | `draft` |

### Einordnung

Das Modell beschreibt ein bestimmtes Programm an zwei Standorten mit den dort genutzten Systemen. Es ist kein allgemeiner Ablauf für jede Studie. Der Ablauf in FHIR übernimmt deshalb die Aufgaben des Modells, aber es gibt dafür keine Aktivitätsdefinitionen, keine Datenelemente und keine Profile. Der übergreifende Ablauf des [Pfadrahmens](module-pathway.html) verweist auf ihn.

### Ablauf

Die Schritte stehen in [Ablauf des Studieneinschlusses](PlanDefinition-mihub-pd-study-inclusion-workflow.html). Alle 67 Aufgaben des Modells, die Beteiligten und die Reihenfolge stammen aus dem BPMN-Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte davor. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Bedingungen hat die KI aus dem Modell in Worte gefasst. Eine fachliche Prüfung steht aus.

{% include steps-study-de.md %}

### Offene Punkte

- Ob der Leitfaden einen allgemeinen Ablauf für Studien braucht, ist offen.
- Der Katalog der Datenelemente hat für den Studieneinschluss keine Datenelemente.
- Eine Aufgabe trägt im Modell eine E-Mail-Adresse im Namen. Der Ablauf lässt sie weg.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
