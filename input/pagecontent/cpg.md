> Diese Seite gehört zu einer **Vorschau** auf dem Branch `claude/cpg-preview`. Sie zeigt, wie der Leitfaden aussieht, wenn er formal auf [CPG-on-FHIR 2.0.0](http://hl7.org/fhir/uv/cpg/STU2) aufbaut. Der Stand auf `main` hängt nicht von CPG ab. Es ist nichts entschieden und nichts klinisch geprüft.
{: .ig-highlight .ig-highlight-grey}

### Vom Modell zur Aufgabe

CPG zerlegt einen Pfad in Ebenen. Die Vorschau führt eine Kette vollständig vor, vom Patientenpfad bis zum Datenelement Packungsjahre.

| Ebene in CPG | Frage | Artefakt der Vorschau | Quelle |
| --- | --- | --- | --- |
| Pfad | Welche Teilpfade gibt es? | [Patientenpfad Lungenkrebs](PlanDefinition-mihub-pd-pathway-lung-cancer.html) | BPMN, übergreifender Pfad |
| Ablauf | In welcher Reihenfolge? | [Ablauf des Patientenpfads](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html) | BPMN, übergreifender Pfad |
| Strategie | Welche Schritte hat ein Teilpfad? | [Strategie Früherkennung](PlanDefinition-mihub-pd-screening-strategy.html) | BPMN, Früherkennung |
| Empfehlung | Was ist wann zu tun? | [Raucheranamnese für die Zulässigkeitsprüfung erheben](PlanDefinition-mihub-pd-screening-smoking-history.html) | Beispiel |
| Aktivität | Was genau wird ausgelöst? | [Aktivität Raucheranamnese erheben](ActivityDefinition-mihub-ad-smoking-collect-history.html) | Beispiel |
| Fragebogen | Womit wird erhoben? | [Fragebogen Raucheranamnese](Questionnaire-mihub-qst-smoking-history.html) | Profile des Moduls [Raucheranamnese](module-smoking.html) |
| Fallmerkmal | Welche Angabe entsteht? | [Packungsjahre](StructureDefinition-mihub-pr-smoking-pack-years.html) | wie auf `main`, zusätzlich als Fallmerkmal gekennzeichnet |
| Pfad einer Person | Was gilt für diese Person? | [Pfadinstanz](CarePlan-mihub-exa-pathway-care-plan.html) und [Pfadaufgabe](Task-mihub-exa-pathway-task.html) | synthetisch |

Die BPMN-Modelle haben den Stand [v0.7.0-rc.3](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/tree/v0.7.0-rc.3/models).

### Der Ablauf im Überblick

Die Seite der [Ablaufdefinition](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html) führt die Schritte auf, zeigt aber ihre Reihenfolge nur in den Reitern XML und JSON. Das Bild stellt sie dar.

<img src="cpg-workflow-de.svg" alt="Ablauf des Patientenpfads Lungenkrebs. Zwei Rücksprünge zur Diagnostik sind gestrichelt, weil sie im FHIR-Artefakt fehlen." style="width: 100%; max-width: 1072px; float: none"/>

### Was sich gegenüber main ändert

| Thema | `main` | Vorschau |
| --- | --- | --- |
| Abhängigkeiten | ISiK 6.0.0 | ISiK 6.0.0 und CPG 2.0.0 |
| Leitfaden | allgemeiner Leitfaden | erklärt sich als berechenbare Leitlinie (`cpg-computableguideline`) |
| Pfaddefinition | ein Profil auf `PlanDefinition` | vier Profile: Pfad, Ablauf, Strategie, Empfehlung |
| Aktivität, Pfadinstanz, Aufgabe | schlanke Profile mit Zuordnung zu CPG | abgeleitet von den Profilen aus CPG |
| Bezug auf Personen | `Patient` | `Patient` nach CPG, verlangt zusätzlich nur einen Namen |
| Prozesscodes | keine | jeder Schritt trägt einen Prozesscode aus CPG |

### Was die Vorschau zeigt

1. **Aus einem BPMN-Modell werden zwei Ressourcen.** Die Pfaddefinition von CPG verbietet Reihenfolge und Auswahl. Der Ablauf braucht deshalb eine eigene Ablaufdefinition.
2. **Gateways lassen sich nur teilweise abbilden.** Eine Auswahl ist nur in der Strategie und der Empfehlung erlaubt. Bedingungen verlangen einen berechenbaren Ausdruck, zum Beispiel in CQL. Hier stehen sie als Text in der Beschreibung. Ob ein Schritt auf alle Vorgänger wartet oder nur auf einen, geht aus dem Artefakt nicht hervor.
3. **Rücksprünge fehlen.** Weitere Diagnostik nach der Behandlungsplanung und der Weg von der Nachsorge zurück zur Diagnostik sind mit `before-start` nicht darstellbar. Das gilt auch für `main`.
4. **Die Prozesscodes sind grob.** Für vier der acht Teilpfade passt nur der Sammelcode `guideline-based-care`. Für den Studieneinschluss passt keiner, dort steht Text.
5. **Aktivitäten sind an CPG gebunden.** Jede Aktivitätsart schreibt ein Zielprofil aus CPG vor. Eine Aufgabe zur Datenerhebung braucht immer einen Fragebogen.

### Was fehlt

- Bedingungen als Ausdruck und die zugehörige Bibliothek in CQL
- Empfehlungsgrad und Evidenz. Dafür braucht es eine geprüfte Quelle und die Erlaubnis, sie zu nutzen
- die übrigen sieben Teilpfade als Strategie
- Fall (`EpisodeOfCare`), Strategie einer Person (`RequestGroup`) und Kennzahlen

> [TODO(MS): Entscheiden, ob D3.2 formale Konformität zu CPG braucht, siehe [Issue 5](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/issues/5).]
{: .ig-highlight .ig-highlight-grey}
