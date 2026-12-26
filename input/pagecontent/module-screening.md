Das Modul **Früherkennung** (Kürzel `screening`) ist ein Entwurf. Es enthält den Ablauf des Teilpfads mit seinen Aktivitäten, einen Erhebungsbogen für die Zulässigkeitsprüfung und Profile für die Daten vor und nach der Niedrigdosis-CT. Profile für Untersuchung, Befund und Empfehlung fehlen noch.

| | |
| --- | --- |
| Kürzel in Kennungen | `screening`, zum Beispiel `mihub-pr-screening-<name>` |
| Quelle | BPMN-Modell [`lung-cancer-screening-pathway`](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/lung-cancer-screening-pathway.bpmn) des Patientenpfads, Stand v0.7.0-rc.3 |
| Umfang | Aufforderung zur Lungenkrebs-Früherkennung oder eigenes Interesse bis Ende des Screenings oder Überweisung zur weiteren Behandlung. |
| Status der Artefakte | `draft` |
| Geplanter Status in Version 1.0.0 | Teil 1 verbindlich, Teil 2 Entwurf |

Teil 1 ist die Zulässigkeitsprüfung in der zuweisenden Praxis. Dazu gehören die [Raucheranamnese](module-smoking.html), die Information, die Einwilligung und der Bericht. Teil 2 umfasst die Untersuchung mit der Niedrigdosis-CT, den Befund und die Empfehlung.

### Artefakte

| Artefakt | Art | Inhalt |
| --- | --- | --- |
| [Ablauf der Früherkennung](PlanDefinition-mihub-pd-screening-workflow.html) | Ablaufdefinition | Alle 28 Aufgaben des BPMN-Modells in 27 Schritten. Die gemeinsame Beurteilung steht im Modell zweimal und hier einmal. Jeder Schritt verweist auf seine Aktivitätsdefinition. |
| [Erhebungsbogen zur Zulässigkeitsprüfung](Questionnaire-mihub-qst-screening-eligibility.html) | Fragebogen nach [SDC 4.0.0](https://hl7.org/fhir/uv/sdc/) | Angaben für vier Schritte der Praxis, mit Berechnung von Rauchdauer und Packungsjahren. Dazu ein [ausgefülltes Beispiel](QuestionnaireResponse-mihub-exa-screening-eligibility-response.html) und fünf CodeSystems für die Antworten. |
| [Datenelemente der Früherkennung](StructureDefinition-MiHUBScreeningDataElements.html) | Logisches Modell | 51 Datenelemente der Phase `screening` aus dem [Katalog der Datenelemente Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements). Den Stand nennt die Seite [Logische Modelle](logical-models.html). Das Modell wird aus dem Katalog erzeugt und enthält Name, Bezeichnung, Definition, Datentyp und Kardinalität. Codes sind noch nicht übernommen. |

Alle Datenelemente sind Autorenentwürfe und nicht klinisch geprüft.

### Ablauf

Schritte, Verzweigungen, Beteiligte und Reihenfolge stammen aus dem BPMN-Modell. Ein Test vergleicht den Ablauf bei jeder Änderung mit dem Modell. Die Spalte „Folgt auf“ nennt die Nummern der Schritte und Verzweigungen davor. Die Seite [Pfadrahmen](module-pathway.html#reihenfolge-und-verzweigungen) erklärt, wie Verzweigungen zu lesen sind. Eingaben und Ausgaben sind Datenelemente des Katalogs. Wie sie zugeordnet sind, steht auf der Seite [Pfadrahmen](module-pathway.html#eingaben-und-ausgaben). Die Bedingungen und die Richtung der Daten hat die KI vorgeschlagen. Eine fachliche Prüfung steht aus.

{% include steps-screening-de.md %}

Zwei Fristen sind maschinenlesbar. Der Schritt der Niedrigdosis-CT wiederholt sich alle 12 Monate (KFE-RL, § 38 Abs. 1). Zwischen der CT und der Rückmeldung liegen höchstens 14 Tage. Das ist eine Soll-Vorschrift (KFE-RL, Paragraf 42 Abs. 2).

### Leitlinien und Rechtsgrundlagen

Die Tabelle nennt je Schritt die Stellen, die das BPMN-Modell angibt, und weitere, die der Abgleich mit der Quelle vorschlägt. Fassungen und Vorgehen stehen auf der Seite [Pfadrahmen](module-pathway.html#leitlinien-und-rechtsgrundlagen). Eine fachliche Prüfung steht aus.

{% include sources-screening-de.md %}

Beim Abgleich ist aufgefallen:

- Das Modell nennt nur die LuKrFrühErkV. Die Stellen der KFE-RL und der S3-Leitlinie sind Vorschläge.
- Die S3-Leitlinie beschreibt das Risiko über Zigaretten pro Tag: mindestens 15 über 25 Jahre oder mindestens 10 über 30 Jahre (5.2). Die Verordnung fasst das zu 25 Jahren und 15 Packungsjahren zusammen. In diesem Leitfaden gilt die Verordnung.
- Die S3-Leitlinie empfiehlt, die medizinische Eignung nach der ersten CT erneut zu prüfen, bis zum Alter von 70 Jahren alle 5 Jahre und danach mindestens alle 3 Jahre (5.6). Das Modell hat dafür keinen Schritt.

### Erhebungsbogen

Der Bogen gehört zu den Schritten „Zulässigkeitsvoraussetzungen prüfen“, „Aufklärungsgespräch“, „Über Rauchentwöhnungsprogramm aufklären“ und „Einwilligung zur Befundübermittlung einholen“. Jede Frage nach einem Datenelement verweist auf das logische Modell.

| Abschnitt | Wer füllt aus | Inhalt |
| --- | --- | --- |
| Person | System oder Praxis | Geburtsdatum und Datum der Prüfung, beide vorbefüllt |
| Zigarettenrauchen | versicherte Person, die Praxis bestätigt | Raucherstatus, Zeiträume mit Zigaretten pro Tag, Rauchpausen, andere Produkte. Berechnet: Rauchdauer und Packungsjahre |
| Frühere CT der Lunge | Praxis | Datum der letzten geeigneten CT |
| Gesundheit | Praxis | Beschwerden oder Behandlung wegen Lungenkrebs, medizinisches Eignungsprofil |
| Information und Entscheidung | Praxis | Informationsgespräch, Versicherteninformation, Tabakentwöhnung, Teilnahme, Einwilligung in die Übermittlung |
| Ergebnis der Prüfung | Praxis | Je Voraussetzung und insgesamt: erfüllt, nicht erfüllt oder Nachweis unvollständig |

Der Bogen rechnet, er entscheidet nicht. Ob eine Voraussetzung erfüllt ist, trägt die Ärztin oder der Arzt ein.

**So rechnet der Bogen** (LuKrFrühErkV, § 1 Abs. 2 und Paragraf 2 Abs. 1):

- Eine Rauchpause von zehn Jahren oder mehr löscht alles davor. Das gilt auch, wenn die Person seit zehn Jahren oder länger nicht mehr raucht. So legt es der G-BA in den [Tragenden Gründen](https://www.g-ba.de/downloads/40-268-11634/2025-06-18_KFE-RL_Einf-Lungenkrebsfrueherkennung-Niedrigdosis-CT-Raucher_TrG.pdf) aus.
- Kürzere Pausen zählen zur Rauchdauer, wenn die Person danach wieder geraucht hat.
- Packungsjahre sind die Zigaretten pro Tag, geteilt durch 20, mal die Jahre des Zeitraums, addiert über alle Zeiträume.
- Fehlt ein Monat, beginnt ein Zeitraum im Januar und endet im Dezember.
- Die Ergebnisse haben eine Nachkommastelle und werden nie aufgerundet.
- Bei einer Lücke oder Überschneidung der Zeiträume soll das Formular warnen.

### Profile

Die Profile decken die Angaben von der Einladung bis zur Einwilligung in die Niedrigdosis-CT ab und die Schritte nach dem Befund. Die Beispiele beschreiben dieselbe synthetische Person wie der ausgefüllte Erhebungsbogen. Ihr Befund ist abklärungsbedürftig. Ergebnis und Befundbericht stehen in den Beispielen nur als Text, weil ihre Profile noch fehlen.

| Datenelement | Profil | Beispiel |
| --- | --- | --- |
| `screeningInvitation` | [Hinweis oder Erinnerung zur Früherkennung](StructureDefinition-mihub-pr-screening-invitation.html) | [Communication](Communication-mihub-exa-screening-invitation.html) |
| `smokingStatusScreening` | [Raucherstatus](StructureDefinition-mihub-pr-smoking-status.html) | [Observation](Observation-mihub-exa-smoking-status-former.html) |
| `cigaretteConsumptionPeriod`, `cigarettesPerDayInPeriod`, `smokingInterruptionPeriod` | [Konsumabschnitt Zigaretten](StructureDefinition-mihub-pr-smoking-consumption-period.html) | [Observation](Observation-mihub-exa-smoking-consumption-1990-2004.html) |
| `creditableSmokingDurationYears` | [Anrechenbare Rauchdauer](StructureDefinition-mihub-pr-screening-smoking-duration.html) | [Observation](Observation-mihub-exa-screening-smoking-duration-28.html) |
| `packYearsCalculated` | [Packungsjahre](StructureDefinition-mihub-pr-smoking-pack-years.html) | [Observation](Observation-mihub-exa-smoking-pack-years-30.html) |
| `otherTobaccoNicotineProductUse` | [Weiteres Tabak- oder Nikotinprodukt](StructureDefinition-mihub-pr-smoking-other-product.html) | [Observation](Observation-mihub-exa-smoking-other-product-e-cigarette.html) |
| `symptomAndLungCancerCareStatus` | [Symptomfreiheit und kein laufender Behandlungskontext](StructureDefinition-mihub-pr-screening-symptom-status.html) | [Observation](Observation-mihub-exa-screening-symptom-status.html) |
| `medicalSuitabilityProfile` | [Medizinisches Eignungsprofil](StructureDefinition-mihub-pr-screening-medical-suitability.html) | [Observation](Observation-mihub-exa-screening-medical-suitability.html) |
| `lastQualifyingChestCtDate` | [Letzte geeignete CT der Lunge](StructureDefinition-mihub-pr-screening-prior-chest-ct.html) | [Procedure](Procedure-mihub-exa-screening-prior-chest-ct.html) |
| `eligibilityCheckResult` | [Ergebnis der Zulässigkeitsprüfung](StructureDefinition-mihub-pr-screening-eligibility-result.html) | [Observation](Observation-mihub-exa-screening-eligibility-result.html) |
| `screeningEpisode` | [Teilnahme an der Früherkennung](StructureDefinition-mihub-pr-screening-episode.html) | [EpisodeOfCare](EpisodeOfCare-mihub-exa-screening-episode-ended.html) |
| `screeningInformationConsultation`, `patientInformationLeafletProvided` | [Information vor der Früherkennung](StructureDefinition-mihub-pr-screening-information.html) | [Procedure](Procedure-mihub-exa-screening-consultation.html) |
| `tobaccoCessationOfferScreening` | [Tabakentwöhnung: Information und Angebot](StructureDefinition-mihub-pr-screening-cessation-offer.html) | [Procedure](Procedure-mihub-exa-screening-cessation-information.html) |
| `participationDecision` | [Teilnahmeentscheidung](StructureDefinition-mihub-pr-screening-participation-decision.html) | [Observation](Observation-mihub-exa-screening-participation-decision.html) |
| `screeningDataUseConsent` | [Einwilligung in die weitere Nutzung der Daten](StructureDefinition-mihub-pr-screening-data-use-consent.html) | [Consent](Consent-mihub-exa-screening-data-use-consent-research.html) |
| `resultTransmissionConsentReferrer` | [Einwilligung in die Befundübermittlung an die Praxis](StructureDefinition-mihub-pr-screening-transmission-consent.html) | [Consent](Consent-mihub-exa-screening-transmission-consent.html) |
| `eligibilityReport` | [Bericht der zuweisenden Praxis](StructureDefinition-mihub-pr-screening-eligibility-report.html) | [Composition](Composition-mihub-exa-screening-eligibility-report.html) |
| `justifyingIndication` | [Rechtfertigende Indikation](StructureDefinition-mihub-pr-screening-justifying-indication.html) | [Procedure](Procedure-mihub-exa-screening-justifying-indication.html) |
| `ldctInformedConsent` | [Aufklärung und Einwilligung in die Niedrigdosis-CT](StructureDefinition-mihub-pr-screening-ct-consent.html) | [Procedure](Procedure-mihub-exa-screening-ct-consent.html) |
| `abnormalResultDiscussion` | [Besprechung eines abklärungsbedürftigen Befunds](StructureDefinition-mihub-pr-screening-result-discussion.html) | [Communication](Communication-mihub-exa-screening-result-discussion.html) |
| `clarificationReferral` | [Überweisung zur Abklärung](StructureDefinition-mihub-pr-screening-clarification-referral.html) | [ServiceRequest](ServiceRequest-mihub-exa-screening-clarification-referral.html) |
| `resultCommunicationToPatient` | [Übermittlung des Befundberichts](StructureDefinition-mihub-pr-screening-result-communication.html) | [Communication](Communication-mihub-exa-screening-result-communication.html) |

- Praxis und Radiologie halten das Ergebnis der Zulässigkeitsprüfung getrennt fest. Das Gesamtergebnis ist nur dann „erfüllt“, wenn jede angegebene Voraussetzung erfüllt ist.
- Die Rauchdauer nennt immer die Zählregel, weil der Code aus SNOMED CT nur die tatsächlich gerauchte Zeit meint.
- Das Profil der letzten CT gilt nur für Aufnahmen, deren Qualität ausreicht. Ist der Tag nicht bekannt, genügt der Monat.
- Eine beendete Teilnahme hat ein Enddatum. Der Grund steht in einer [Extension von HL7](extensions.html), weil `EpisodeOfCare` in FHIR R4 kein Feld dafür hat.
- Die Einwilligungen in die Befundübermittlung und in die weitere Nutzung der Daten sind je ein `Consent`. Eine verweigerte Einwilligung ist `deny`, eine widerrufene hat den Status `inactive`. Jeder Zweck der weiteren Nutzung hat einen eigenen Eintrag.
- Die Einwilligung in die CT gehört zur Aufklärung und ist eine `Procedure`. Die Entscheidung der Person steht in `outcome`.
- Jeder Empfänger des Befundberichts hat einen eigenen Eintrag. Ob die Frist von 14 Tagen eingehalten ist, zeigt der Vergleich von `sent` mit dem Datum der Aufnahme.

### Offene Punkte

- Ob die Zeit seit einem Rauchstopp vor weniger als zehn Jahren zur Rauchdauer zählt, sagen die Quellen nicht. Der Bogen zählt sie nicht mit. Das ist fachlich zu bestätigen.
- Der Stichtag und der Umgang mit angebrochenen Jahren sind in der Verordnung nicht geregelt. Der Bogen rechnet bis zum Monat vor der Prüfung.
- LOINC bietet für die Antworten zum Raucherstatus keine deutsche Übersetzung. Die Anzeige ist deshalb englisch.
- Weitere Tabak- und Nikotinprodukte sind Text, bis die SNOMED-CT-Codes des Katalogs gegen das Global Patient Set geprüft sind.
- Der Bogen fragt nicht nach der Einwilligung in zentrale Speicherung, Registerabgleich und Forschung. Der Katalog nennt sie beim Aufklärungsgespräch und bei der Aufklärung zur CT. Rechtsgrundlage, Text und empfangende Stelle sind offen.
- Aus den Antworten des Bogens entstehen die Ressourcen nicht automatisch. Eine Extraktion nach SDC fehlt.
- 15 Angaben tragen nur Codes dieses Leitfadens. Für drei gibt es keinen Standardcode. Für zwölf nennt der Katalog Codes aus SNOMED CT, die noch nicht gegen die Ausgabe 2026 des Global Patient Set geprüft sind oder nur einen Teil abdecken.
- Eigene Listen gibt es auch für den Anlass einer Mitteilung, den Grund für das Ende der Teilnahme und zwei Zwecke der Datennutzung. Sie sind fachlich zu bestätigen.
- Der Bericht trägt den LOINC-Code 75492-9. Welcher Code der KDL gilt, ist offen.
- Auf welcher Rechtsgrundlage Praxis oder Radiologie eine Person ansprechen und erinnern dürfen, ist offen.
- Dass keine geeignete frühere CT bekannt ist, steht nur im Erhebungsbogen. Wie es in FHIR aussehen soll, lässt der Katalog offen.
- Ob die Einwilligung in die CT eine `Procedure`, ein `Consent` oder beides ist, lässt der Katalog offen. Der Zeitpunkt der Aufklärung steht im Profil, der Zeitpunkt der Einwilligung nur im unterschriebenen Dokument.
- Wer das Gespräch über einen abklärungsbedürftigen Befund führt, ist offen. Das BPMN-Modell ordnet den Schritt „Klinische Abklärung einleiten“ der Zweitbefundung zu. Eine Anmerkung am Schritt „Rückmeldung übermitteln“ nennt die Erstbefundung.
- Für 21 Datenelemente der Untersuchung, des Befunds und der Empfehlung fehlen Profile. Sie warten auf das MII-Modul Bildgebung 2027.0.0. Es lässt sich noch nicht einbinden, weil zwei Pakete fehlen.
- Drei Datenelemente haben keinen Schritt in den Modellen und deshalb kein Profil: die Antworten zur Entscheidungshilfe, die interdisziplinäre Fallkonferenz und die Rückmeldung der Teilnehmenden. Die invasive Abklärung und ihr Ergebnis stehen im Ablauf der [Diagnostik](module-diagnostic.html).
- Der Strukturierte Befundbericht ist eine Eingabe der Rückmeldung. Keine Aufgabe des Modells erstellt ihn.
- Für die Bilddaten hat der Katalog kein Datenelement. Bei den Befundungen steht ersatzweise die Niedrigdosis-CT als Eingabe.
- Für „Termin und Ergebnis dokumentieren“ nennt der Katalog kein Datenelement.

Die Liste aller Artefakte steht unter [Artefakte](artifacts.html).
