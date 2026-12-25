> Diese Seite gehört zur [CPG-Vorschau](cpg.html). Die Zuordnung der Datenelemente zu den Schritten ist vorläufig und fachlich nicht geprüft.
{: .ig-highlight .ig-highlight-grey}

### Woher die Angaben kommen

Schritte und Reihenfolge stammen aus den [BPMN-Modellen](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/tree/v0.7.0-rc.3/models) v0.7.0-rc.3. Eingaben und Ausgaben sind ausschließlich Datenelemente der [logischen Modelle](logical-models.html), also des [Katalogs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements/tree/v0.3.0-rc.1) v0.3.0-rc.1. Hat ein Datenobjekt des Modells kein Datenelement, fehlt es im Artefakt und steht unten als Lücke.

Die Zuordnung folgt den Spalten Auslöser, Rolle und Datenfluss des Katalogs. Der Typ jeder Eingabe und Ausgabe ist die erste FHIR-Ressource, die der Katalog für das Element nennt. **Fett** steht, was der Katalog als Verweis auf ein Dokument oder eine eigene Ressource führt.

### Früherkennung

Der [Ablauf der Früherkennung](PlanDefinition-mihub-pd-screening-workflow.html) enthält alle 27 Schritte des Modells. Jeder Schritt verweist auf seine Aktivität. Die gemeinsame Beurteilung steht im Modell zweimal, einmal je Befunder, und hier einmal.

| Schritt | Ausführend | Eingaben | Ausgaben |
| --- | --- | --- | --- |
| [Versicherte Person zu LKS auffordern](ActivityDefinition-mihub-ad-screening-invite.html) | Arbeitsmedizin / Allgemeinmedizin / Innere Medizin |  | **Hinweis oder Erinnerung zur Früherkennung** |
| [Arztpraxis kontaktieren](ActivityDefinition-mihub-ad-screening-contact-practice.html) | Versicherte Person | **Hinweis oder Erinnerung zur Früherkennung** |  |
| [Zulässigkeitsvoraussetzungen prüfen (&#167;2)](ActivityDefinition-mihub-ad-screening-eligibility.html) | Arbeitsmedizin / Allgemeinmedizin / Innere Medizin |  | Raucherstatus bei Anspruchsprüfung<br/>Konsumabschnitt Zigarettenrauchen<br/>Zigaretten pro Tag je Konsumabschnitt<br/>Vollständige Rauchunterbrechung<br/>Anrechenbare Rauchdauer (Jahre)<br/>Packungsjahre<br/>Weitere Tabak- und Nikotinprodukte<br/>Medizinisches Eignungsprofil<br/>Symptomfreiheit und kein laufender Behandlungskontext<br/>Datum der letzten geeigneten Thorax-CT<br/>Ergebnis der Zulässigkeitsprüfung<br/>Teilnahme an der Früherkennung (Episode) |
| [Aufklärungsgespräch (&#167;2 Abs.1 Nr.4)](ActivityDefinition-mihub-ad-screening-counselling.html) | Arbeitsmedizin / Allgemeinmedizin / Innere Medizin | **Entscheidungshilfe der Versicherteninformation (Antworten)** | Informationsgespräch (Erstberatung)<br/>Aushändigung der Versicherteninformation<br/>Teilnahmeentscheidung<br/>**Einwilligung in zentrale Speicherung, Registerabgleich und Forschung** |
| [Über Rauchentwöhnungsprogramm aufklären](ActivityDefinition-mihub-ad-screening-smoking-cessation.html) | Arbeitsmedizin / Allgemeinmedizin / Innere Medizin | Raucherstatus bei Anspruchsprüfung<br/>Weitere Tabak- und Nikotinprodukte | Information und Angebot zur Tabakentwöhnung |
| [Einwilligung zur Befundübermittlung einholen](ActivityDefinition-mihub-ad-screening-result-consent.html) | Arbeitsmedizin / Allgemeinmedizin / Innere Medizin |  | Einwilligung in die Befundübermittlung an die Praxis |
| [Bericht erstellen (&#167;2 Abs.1 Nr.3)](ActivityDefinition-mihub-ad-screening-report.html) | Arbeitsmedizin / Allgemeinmedizin / Innere Medizin | Konsumabschnitt Zigarettenrauchen<br/>Zigaretten pro Tag je Konsumabschnitt<br/>Anrechenbare Rauchdauer (Jahre)<br/>Packungsjahre<br/>Medizinisches Eignungsprofil | **Bericht der zuweisenden Praxis** |
| [Überweisung ausstellen](ActivityDefinition-mihub-ad-screening-referral.html) | Arbeitsmedizin / Allgemeinmedizin / Innere Medizin | Ergebnis der Zulässigkeitsprüfung<br/>Teilnahmeentscheidung | **Überweisung zur Niedrigdosis-CT** |
| [Überweisung und Bericht übermitteln](ActivityDefinition-mihub-ad-screening-transmit.html) | Arbeitsmedizin / Allgemeinmedizin / Innere Medizin | **Überweisung zur Niedrigdosis-CT**<br/>**Bericht der zuweisenden Praxis** |  |
| [Überweisung der Radiologie vorlegen](ActivityDefinition-mihub-ad-screening-present-referral.html) | Versicherte Person | **Überweisung zur Niedrigdosis-CT** |  |
| [Bericht lesen und Zulässigkeit prüfen](ActivityDefinition-mihub-ad-screening-check-report.html) | Radiologie, Erstbefunder | **Bericht der zuweisenden Praxis**<br/>Anrechenbare Rauchdauer (Jahre)<br/>Packungsjahre<br/>Medizinisches Eignungsprofil<br/>Symptomfreiheit und kein laufender Behandlungskontext<br/>Datum der letzten geeigneten Thorax-CT | Ergebnis der Zulässigkeitsprüfung |
| [Rechtfertigende Indikation stellen und Voruntersuchung prüfen (&#167;3 und &#167;4 Abs.2)](ActivityDefinition-mihub-ad-screening-indication.html) | Radiologie, Erstbefunder | Ergebnis der Zulässigkeitsprüfung | Rechtfertigende Indikation<br/>Art der Früherkennungsuntersuchung<br/>Vorliegen von Voraufnahmen |
| [Aufklärung Niedrigdosis-CT durchführen](ActivityDefinition-mihub-ad-screening-ct-consent.html) | Radiologie, Erstbefunder |  | Aufklärung und Einwilligung in die CT |
| [Niedrigdosis-CT durchführen (&#167;4, &#167;5)](ActivityDefinition-mihub-ad-screening-ldct.html) | Radiologie, Erstbefunder | Rechtfertigende Indikation<br/>Aufklärung und Einwilligung in die CT<br/>Art der Früherkennungsuntersuchung | Niedrigdosis-CT zur Früherkennung<br/>CT-Dosisindex (CTDIvol) |
| [Erstbefundung ohne CAD-Software (&#167;5 Abs.1) durchführen](ActivityDefinition-mihub-ad-screening-first-reading.html) | Radiologie, Erstbefunder | Niedrigdosis-CT zur Früherkennung<br/>Vorliegen von Voraufnahmen | **Befundungsvorgang**<br/>**Lungenrundherd (Einzelbefund)**<br/>Rundherdgröße<br/>Volumenverdopplungszeit<br/>Malignitätswahrscheinlichkeit des Rundherds<br/>Koronarkalk (visuelle Einschätzung)<br/>Lungenemphysem (Ausdehnung im CT)<br/>Klinisch relevanter Nebenbefund |
| [Erstbefundung mit CAD-Software (&#167;5 Abs.1) durchführen](ActivityDefinition-mihub-ad-screening-first-reading-cad.html) | Radiologie, Erstbefunder | Niedrigdosis-CT zur Früherkennung | **Gespeicherte CAD-Auswertung**<br/>Lung-RADS-Kategorie<br/>Befundkategorie je Befunder:in |
| [Zweitbefundung anordnen (&#167;5 Abs.2)](ActivityDefinition-mihub-ad-screening-order-second-reading.html) | Radiologie, Erstbefunder | Befundkategorie je Befunder:in | **Veranlassung der Zweitbefundung** |
| [Zweitbefundung ohne CAD (&#167;5 Abs.2) durchführen](ActivityDefinition-mihub-ad-screening-second-reading.html) | Radiologie, Zweitbefunder | **Veranlassung der Zweitbefundung**<br/>Niedrigdosis-CT zur Früherkennung | **Befundungsvorgang**<br/>**Lungenrundherd (Einzelbefund)**<br/>Rundherdgröße<br/>Volumenverdopplungszeit<br/>Malignitätswahrscheinlichkeit des Rundherds<br/>Klinisch relevanter Nebenbefund |
| [Zweitbefundung mit CAD-Software (&#167;5 Abs.2) durchführen](ActivityDefinition-mihub-ad-screening-second-reading-cad.html) | Radiologie, Zweitbefunder | Niedrigdosis-CT zur Früherkennung | **Gespeicherte CAD-Auswertung**<br/>Lung-RADS-Kategorie<br/>Befundkategorie je Befunder:in |
| [Gemeinsame Beurteilung vornehmen (&#167;5 Abs.3)](ActivityDefinition-mihub-ad-screening-joint-assessment.html) | Radiologie, Erst- und Zweitbefunder | Befundkategorie je Befunder:in | Lung-RADS-Kategorie<br/>Abschließendes Ergebnis der Früherkennung |
| [Empfehlung für (Zeitpunkt der) nächsten Untersuchung abgeben (&#167;5 Abs.3)](ActivityDefinition-mihub-ad-screening-recommend-interval.html) | Radiologie, Zweitbefunder | Abschließendes Ergebnis der Früherkennung | Empfehlung zum weiteren Vorgehen<br/>Empfohlenes Kontrollintervall |
| [Klinische Abklärung einleiten](ActivityDefinition-mihub-ad-screening-initiate-workup.html) | Radiologie, Zweitbefunder | Abschließendes Ergebnis der Früherkennung | Empfehlung zum weiteren Vorgehen<br/>Besprechung eines abklärungsbedürftigen Befunds<br/>**Überweisung zur Abklärung** |
| [Qualitätsdaten erheben und dokumentieren (&#167;7)](ActivityDefinition-mihub-ad-screening-quality-data.html) | Radiologie, Erstbefunder |  |  |
| [Rückmeldung übermitteln](ActivityDefinition-mihub-ad-screening-send-feedback.html) | Radiologie, Erstbefunder | **Strukturierter Befundbericht**<br/>Einwilligung in die Befundübermittlung an die Praxis | Übermittlung des Befundberichts |
| [Rückmeldung mit Versichertem besprechen](ActivityDefinition-mihub-ad-screening-discuss-result.html) | Arbeitsmedizin / Allgemeinmedizin / Innere Medizin | **Strukturierter Befundbericht** |  |
| [Befundbericht besprechen und Entscheidung treffen](ActivityDefinition-mihub-ad-screening-discuss-report.html) | Versicherte Person | **Strukturierter Befundbericht** |  |
| [Termin und Ergebnis dokumentieren](ActivityDefinition-mihub-ad-screening-document.html) | Arbeitsmedizin / Allgemeinmedizin / Innere Medizin |  |  |
{: .grid}

### Übergreifender Pfad

Der [Ablauf des Patientenpfads](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html) hat 13 Schritte. Die Tabelle zeigt die 9 Schritte, denen Datenelemente zugeordnet sind.

| Schritt | Eingaben | Ausgaben |
| --- | --- | --- |
| Verdacht ambulant abklären |  | Symptome bei Erstvorstellung<br/>Familienanamnese bösartiger Erkrankungen<br/>Arbeitsanamnese<br/>Berufliche Belastung mit Lungenkarzinogenen<br/>Klinische Erstevaluation<br/>Basislabor bei Erstdiagnostik<br/>Ergebnis der ersten Thorax-Bildgebung<br/>**Aktuelle Medikation / Medikationsplan (BMP/eMP)**<br/>**Überweisung** |
| Lungenkrebs-Screening durchführen |  | **Überweisung zur Abklärung**<br/>**Strukturierter Befundbericht** |
| Diagnostik durchführen | Symptome bei Erstvorstellung<br/>Familienanamnese bösartiger Erkrankungen<br/>Arbeitsanamnese<br/>Berufliche Belastung mit Lungenkarzinogenen<br/>Klinische Erstevaluation<br/>Basislabor bei Erstdiagnostik<br/>Ergebnis der ersten Thorax-Bildgebung<br/>**Aktuelle Medikation / Medikationsplan (BMP/eMP)**<br/>**Überweisung**<br/>**Überweisung zur Abklärung**<br/>**Strukturierter Befundbericht** | Krebsdiagnose(n)<br/>Komorbiditäten / weitere Diagnosen<br/>TNM-Stadium / UICC-Stadiengruppe<br/>**Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)** |
| Behandlung planen | Krebsdiagnose(n)<br/>Komorbiditäten / weitere Diagnosen<br/>TNM-Stadium / UICC-Stadiengruppe<br/>**Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)** | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) |
| Behandlung durchführen | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) |  |
| Entlassungsgespräch durchführen |  | Strukturierter Nachsorgeplan vorhanden<br/>**Entlassbrief / Arztbrief** |
| Entlassungsgespräch ohne tumorgerichtete Therapie durchführen |  | **Entlassbrief / Arztbrief** |
| Nachsorge durchführen | Strukturierter Nachsorgeplan vorhanden<br/>**Entlassbrief / Arztbrief** | **Survivorship Care Plan / Onkologischer Abschlussbericht** |
| Palliativversorgung durchführen |  | **Dokumentation der Entscheidungen und Maßnahmen zur Behandlung** |
{: .grid}

Für Diagnostik und Behandlungsplanung hat der Katalog keine eigene Phase. Diese Elemente stammen deshalb aus der hausärztlichen Phase und beschreiben, was die Hausarztpraxis erhält.

### Lücken zwischen Modell und Katalog

| Datenobjekt oder Schritt im BPMN-Modell | Stand im Katalog |
| --- | --- |
| Behandlungsplan | kein Datenelement. Eingabe der Behandlung ist ersatzweise der Tumorboardbeschluss, der die geplante Behandlung enthält |
| Strukturierter Versorgungsplan | kein Datenelement. Die supportive Versorgung und die Palliativversorgung haben deshalb keine Eingabe |
| Empfehlungen des MTB | kein Datenelement |
| Patienteninformationsmaterialien der Behandlungsplanung | kein Datenelement |
| Nachsorgeplan | nur die Angabe, ob ein Plan vorliegt, nicht der Plan selbst |
| Bericht (Diagnose, Verlauf, Nebendiagnose, TNM-Status) | kein Datenelement für den Verlauf |
| Bilddaten der Früherkennung | kein Datenelement für die Bilder. Eingabe der Befundung ist die Untersuchung mit ihrem Zeitpunkt |
| Rückmeldung Radiologie der Früherkennung | Datenelement vorhanden (Strukturierter Befundbericht), aber kein Schritt des Modells erstellt ihn |
| Termin und Ergebnis dokumentieren, Qualitätsdaten erheben (&#167;7) | kein Datenelement mit diesem Auslöser |

Umgekehrt haben vier Datenelemente der Früherkennung keinen Schritt im Modell: Interdisziplinäre Fallkonferenz, invasive Abklärungsmaßnahme, Ergebnis der Abklärung und Rückmeldung der Teilnehmenden.
