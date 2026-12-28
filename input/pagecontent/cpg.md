> Diese Seite gehört zu einer **Vorschau** auf dem Branch `claude/cpg-preview`. Sie zeigt, wie der Leitfaden aussieht, wenn er formal auf [CPG-on-FHIR 2.0.0](http://hl7.org/fhir/uv/cpg/STU2) aufbaut. Der Stand auf `main` hängt nicht von CPG ab. Es ist nichts entschieden und nichts klinisch geprüft.
{: .ig-highlight .ig-highlight-grey}

**Neu bei CPG?** Die Seite [CPG erklärt](cpg-basics.html) erläutert Bestandteile und Begriffe und bewertet, ob sich CPG für D3.2 eignet.

### Vom Modell zur Aufgabe

CPG trennt, was ein Pfad empfiehlt, von der Reihenfolge der Arbeit. Daraus entstehen zwei Stränge, die beide am Pfad beginnen und bei Aktivitäten enden.

- **Inhalt:** Pfad, Strategie, Empfehlung, Aktivität. Die Vorschau führt diesen Strang an einem Beispiel vor, der Raucheranamnese.
- **Ablauf:** Pfad, Ablauf, Aktivität. Die Vorschau zeigt den übergreifenden Ablauf und den Ablauf der Früherkennung mit allen Schritten. Nur hier stehen [Eingaben und Ausgaben](cpg-data.html), denn CPG verbietet sie im Pfad.

Eigene Profile für Pfad, Strategie und Empfehlung schreibt die [Methodik von CPG 2.0.0](https://hl7.org/fhir/uv/cpg/STU2/methodology.html) vor. Für den Ablauf gibt es ein Profil, die Methodik geht aber nicht darauf ein.

| Ebene in CPG | Frage | Artefakt der Vorschau | Quelle |
| --- | --- | --- | --- |
| Pfad | Welche Teilpfade gibt es? | [Patientenpfad Lungenkrebs](PlanDefinition-mihub-pd-pathway-lung-cancer.html) | BPMN, übergreifender Pfad |
| Ablauf | In welcher Reihenfolge? Mit welchen Daten? | [Ablauf des Patientenpfads](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html), [Ablauf der Früherkennung](PlanDefinition-mihub-pd-screening-workflow.html) | BPMN, übergreifender Pfad und Früherkennung. Daten aus dem Katalog |
| Strategie | Welche Empfehlungen gehören zu einem Teilpfad? | [Strategie Früherkennung](PlanDefinition-mihub-pd-screening-strategy.html) | Beispiel |
| Empfehlung | Was ist wann zu tun? | [Raucheranamnese für die Zulässigkeitsprüfung erheben](PlanDefinition-mihub-pd-screening-smoking-history.html) | Beispiel |
| Aktivität | Was genau wird ausgelöst? | [27 Aktivitäten der Früherkennung](cpg-data.html#früherkennung), [Aktivität Raucheranamnese erheben](ActivityDefinition-mihub-ad-smoking-collect-history.html) | BPMN, Früherkennung und Beispiel |
| Fragebogen | Womit wird erhoben? | [Fragebogen Raucheranamnese](Questionnaire-mihub-qst-smoking-history.html) | Profile des Moduls [Raucheranamnese](module-smoking.html) |
| Fallmerkmal | Welche Angabe entsteht? | [Packungsjahre](StructureDefinition-mihub-pr-smoking-pack-years.html) | wie auf `main`, zusätzlich als Fallmerkmal gekennzeichnet |
| Pfad einer Person | Was gilt für diese Person? | [Pfadinstanz](CarePlan-mihub-exa-pathway-care-plan.html) und [Pfadaufgabe](Task-mihub-exa-pathway-task.html) | synthetisch |

Die BPMN-Modelle haben den Stand [v0.7.0-rc.3](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/tree/v0.7.0-rc.3/models).

### Der Ablauf im Überblick

Die Seite der [Ablaufdefinition](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html) führt die Schritte auf, zeigt aber ihre Reihenfolge nur in den Reitern XML und JSON. Das Bild stellt sie dar.

<img src="cpg-workflow-de.svg" alt="Ablauf des Patientenpfads Lungenkrebs. Zwei Rücksprünge zur Diagnostik sind gestrichelt, weil sie im FHIR-Artefakt fehlen." style="width: 100%; max-width: 1072px; float: none"/>

### Was sich gegenüber main ändert

Die Vorschau hat den Stand vom 25. Dezember 2026. Die Spalte `main` zeigt den Stand vom 28. Dezember 2026. Inzwischen enthält `main` alle Teilpfade als Ablauf, dazu Verzweigungen, Ein- und Ausgaben und weitere Datenprofile. Die Vorschau führt das nicht nach.

| Thema | `main` | Vorschau |
| --- | --- | --- |
| Abhängigkeiten | ISiK 6.0.0 und SDC 4.0.0 | ISiK 6.0.0 und CPG 2.0.0 |
| Leitfaden | allgemeiner Leitfaden | erklärt sich als berechenbare Leitlinie (`cpg-computableguideline`) |
| Pfaddefinition | zwei Profile: Pfad und Ablauf | vier Profile: Pfad, Ablauf, Strategie, Empfehlung |
| Verzweigungen | `selectionBehavior` sagt, ob Zweige gleichzeitig oder alternativ laufen | nicht möglich, CPG verbietet das Element im Ablauf |
| Aktivität, Pfadinstanz, Aufgabe | schlanke Profile mit Zuordnung zu CPG | abgeleitet von den Profilen aus CPG |
| Bezug auf Personen | `Patient` | `Patient` nach CPG, verlangt zusätzlich nur einen Namen |
| Prozesscodes | keine | Pfad und übergreifender Ablauf tragen Prozesscodes aus CPG |
| Eingaben und Ausgaben | Datenelemente der logischen Modelle, in allen Abläufen | Datenelemente der logischen Modelle, übergreifender Ablauf und Früherkennung |

### Was die Vorschau zeigt

1. **Aus einem BPMN-Modell werden zwei Ressourcen.** Die Pfaddefinition von CPG verbietet Reihenfolge und Auswahl. Der Ablauf braucht deshalb eine eigene Ablaufdefinition.
2. **Gateways lassen sich nur teilweise abbilden.** Eine Auswahl ist nur in der Strategie und der Empfehlung erlaubt. Bedingungen verlangen einen berechenbaren Ausdruck, zum Beispiel in CQL. Hier stehen sie als Text in der Beschreibung. Ob ein Schritt auf alle Vorgänger wartet oder nur auf einen, geht aus dem Artefakt nicht hervor.
3. **Rücksprünge fehlen.** Weitere Diagnostik nach der Behandlungsplanung und der Weg von der Nachsorge zurück zur Diagnostik stehen in der Vorschau und auf `main` nicht im Artefakt. CPG erlaubt Kreise, sie brauchen aber Bedingungen, die ein System auswerten kann.
4. **Die Prozesscodes sind grob.** Für vier der acht Teilpfade passt nur der Sammelcode `guideline-based-care`. Für den Studieneinschluss passt keiner, dort steht Text.
5. **Die Aktivitätsarten von CPG decken den Ablauf nur zum Teil ab.** Eine Art passt für sechs der 27 Schritte der Früherkennung, nämlich für Aufträge und Mitteilungen. Die übrigen Aktivitäten haben keinen Code. Zur Datenerhebung verlangt CPG immer einen Fragebogen.
6. **Eingaben und Ausgaben brauchen eine Extension.** FHIR R4 nennt je Eingabe und Ausgabe nur den Typ einer Ressource. Welches Datenelement gemeint ist, steht in der Extension [Datenelement](StructureDefinition-mihub-ext-pathway-data-element.html).

### Was fehlt

- Bedingungen als Ausdruck und die zugehörige Bibliothek in CQL
- Empfehlungsgrad und Evidenz. Dafür braucht es eine geprüfte Quelle und die Erlaubnis, sie zu nutzen
- die übrigen sieben Teilpfade als Ablauf mit Aktivitäten
- Strategien und Empfehlungen aus einer geprüften Quelle
- Fall (`EpisodeOfCare`), Strategie einer Person (`RequestGroup`) und Kennzahlen

> [TODO(MS): Entscheiden, ob D3.2 formale Konformität zu CPG braucht, siehe [Issue 5](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/issues/5).]
{: .ig-highlight .ig-highlight-grey}
