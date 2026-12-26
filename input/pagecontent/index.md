Dies ist der **FHIR-Implementierungsleitfaden für den Patientenpfad Lungenkrebs** des Projekts MiHUB. Der Leitfaden ist ein Entwurf und nicht für den Einsatz in der Versorgung freigegeben.

Der Leitfaden überträgt den [Patientenpfad Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway), der im Projekt MiHUB als BPMN-Modell entsteht, in FHIR-R4-Artefakte. Die Datenelemente des Pfads stammen aus dem [Katalog der Datenelemente](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). Der Leitfaden ist ein Referenzartefakt für Forschung, Lehre und Interoperabilität. Er ist nicht klinisch validiert.

Diese Fassung enthält die Gliederung in [Module](modules.html), [logische Modelle](logical-models.html) aus dem Katalog der Datenelemente und [Profile](profiles.html) in den Modulen [Pfadrahmen](module-pathway.html), [Raucheranamnese](module-smoking.html), [Einstieg](module-entry.html) und [Früherkennung](module-screening.html). Für alle acht Teilpfade liegt ein Entwurf des Ablaufs vor. Er ist aus den BPMN-Modellen abgeleitet. Nur die Modelle für [Einstieg](module-entry.html) und [Früherkennung](module-screening.html) sind bisher abgenommen, siehe [Stand der Teilpfade](module-pathway.html#stand-der-teilpfade).

### Zielgruppe und Geltungsbereich

Der Leitfaden richtet sich an Personen, die Systeme für Versorgung oder Forschung bei Lungenkrebs entwickeln oder anbinden, und an Fachleute, die den Patientenpfad und seine Datenelemente prüfen.

Er gilt für den Patientenpfad Lungenkrebs des Projekts MiHUB in Deutschland und für FHIR R4. Er beschreibt Abläufe und Datenformate. Er ersetzt keine Leitlinie und keine Rechtsvorschrift, trifft keine klinische Entscheidung und legt in dieser Fassung keine Schnittstelle fest.

> [TODO: Zielgruppe und Geltungsbereich sind ein Vorschlag. Das Projekt hat sie noch nicht beschlossen.]
{: .ig-highlight .ig-highlight-grey}

### KI-Erstellung und Stand der Prüfung {#ai-notice}

Dieser Leitfaden wurde mit dem KI-Agenten Claude von Anthropic erstellt. Inhalte, Beispiele, Skripte, Texte und die englische Übersetzung sind weitgehend autonom entstanden. **Das Review durch Menschen steht aus.** Bis dahin ist der Leitfaden eine Arbeitsgrundlage der Forschungsgruppe. Er darf nicht produktiv und nicht in der Versorgung eingesetzt werden.

| Prüfung | Stand |
| --- | --- |
| Automatische Prüfungen mit SUSHI, IG Publisher und eigenen Tests | bei jeder Änderung |
| Technisches Review durch Menschen | steht aus |
| Fachliches und klinisches Review | steht aus |
| Review der englischen Übersetzung | steht aus |
| Rechtliches Review des Haftungsausschlusses | steht aus |

Einzelheiten stehen in der [Erklärung zur KI-Nutzung](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/blob/main/AI_USAGE.md) und im [Haftungsausschluss](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/blob/main/DISCLAIMER.md).

### Aufbau

| Seite | Inhalt |
| --- | --- |
| [Module](modules.html) | Gliederung nach den Teilpfaden des Patientenpfads |
| [Umsetzungshinweise](guidance.html) | Regeln, die für alle Profile gelten |
| [Vorarbeiten und Abgrenzung](related-work.html) | verwandte Spezifikationen und Anknüpfungspunkte |
| [Profile](profiles.html), [Extensions](extensions.html), [Logische Modelle](logical-models.html) | Datenformat |
| [Terminologien und Lizenzen](terminology.html) | ValueSets, CodeSystems und die Lizenzen der Herausgeber |
| [Schnittstellen](interfaces.html) | Akteure, CapabilityStatements, Operationen |
| [Beispiele](examples.html) | synthetische Beispielinstanzen |

### Sprache

Verbindlich ist der deutsche Text. Seiten, Titel und Beschreibungen gibt es auch auf Englisch. Was nur auf Deutsch vorliegt, nennt die Seite [Hinweise zur Übersetzung](translationinfo.html).

### Herausgeber und Lizenz

Herausgeber ist MiHUB – Medical Informatics Hub (Forschungsgruppe Digital Health, TU Dresden). Die Inhalte dieses Leitfadens stehen unter der Lizenz `CC-BY-SA-4.0`. Der Leitfaden überträgt Inhalte des [BPMN-Modells](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway) (Modelle unter CC BY-SA 4.0) und des [Katalogs der Datenelemente](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements) (Inhalte unter CC BY 4.0) nach FHIR und übersetzt sie teilweise ins Englische. Für Codes externer Codesysteme gelten die Bedingungen ihrer Herausgeber, siehe [Terminologien und Lizenzen](terminology.html).
