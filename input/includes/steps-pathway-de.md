| Nr. | Schritt | Folgt auf | Bedingung oder Hinweis | Eingaben | Ausgaben |
| --- | --- | --- | --- | --- | --- |
| 1 | [Verdacht ambulant abklären](PlanDefinition-mihub-pd-entry-workflow.html) | V1 (Symptome oder Zufallsbefund) | Zugang über Symptome oder Zufallsbefund. Wird die Person nicht ins klinische Setting oder an ein Lungenzentrum verwiesen, endet die Versorgung. |  | Symptome bei Erstvorstellung<br/>Familienanamnese bösartiger Erkrankungen<br/>Arbeitsanamnese<br/>Berufliche Belastung mit Lungenkarzinogenen<br/>Klinische Erstevaluation<br/>Basislabor bei Erstdiagnostik<br/>Ergebnis der ersten Thorax-Bildgebung<br/>Aktuelle Medikation / Medikationsplan (BMP/eMP)<br/>Überweisung<br/>Zugangsweg in den Lungenkrebs-Pfad |
| 2 | [Lungenkrebs-Screening durchführen](PlanDefinition-mihub-pd-screening-workflow.html) | V1 (Früherkennung) | Zugang über die Früherkennung. Ohne Überweisung zur weiteren Behandlung endet der Screeningzyklus. |  | Strukturierter Befundbericht<br/>Überweisung zur Abklärung |
| 3 | [Diagnostik durchführen](PlanDefinition-mihub-pd-diagnostic-workflow.html) | V1 (Gesicherte Diagnose), V2 (Ja), V3 (Ja) | Zugang auch mit gesicherter Diagnose. Rücksprung hierher: aus der Behandlungsplanung, wenn weitere Diagnostik erforderlich ist, und aus der Nachsorge bei Verdacht auf Metastasen oder Rezidiv. | Symptome bei Erstvorstellung<br/>Familienanamnese bösartiger Erkrankungen<br/>Arbeitsanamnese<br/>Berufliche Belastung mit Lungenkarzinogenen<br/>Klinische Erstevaluation<br/>Basislabor bei Erstdiagnostik<br/>Ergebnis der ersten Thorax-Bildgebung<br/>Aktuelle Medikation / Medikationsplan (BMP/eMP)<br/>Überweisung<br/>Strukturierter Befundbericht<br/>Überweisung zur Abklärung | Krebsdiagnose(n)<br/>Komorbiditäten / weitere Diagnosen<br/>TNM-Stadium / UICC-Stadiengruppe<br/>Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)<br/>Ergebnis der Abklärung eines abklärungsbedürftigen Befunds |
| 4 | [Behandlung planen](PlanDefinition-mihub-pd-planning-workflow.html) | V4 (Ja) | Bedingung: Das Lungenkarzinom ist gesichert. Laut Modell liegt die Zeit bis zur Mitteilung der Diagnose unter einer Woche. | Krebsdiagnose(n)<br/>Komorbiditäten / weitere Diagnosen<br/>TNM-Stadium / UICC-Stadiengruppe<br/>Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie) | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) |
| 5 | [Behandlung durchführen](PlanDefinition-mihub-pd-treatment-workflow.html) | V6 | Folgt auf die Entscheidung für eine kurative oder palliative Tumortherapie. | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) | Erfolgte Tumortherapie |
| 6 | Supportive und psychosoziale Versorgung einbinden | V6 | Folgt auf die Entscheidung für eine kurative oder palliative Tumortherapie. Parallel zur Behandlung. |  | Psychoonkologische Gespräche / Unterstützung |
| 7 | [Patient:in in klinische Studie einschließen](PlanDefinition-mihub-pd-study-inclusion-workflow.html) | V7 (Ja) | Folgt auf die Entscheidung für eine kurative oder palliative Tumortherapie. Bedingung: Eine klinische Studie ist angezeigt. |  |  |
| 8 | Rehabilitation durchführen | V8 (Ja) | Folgt auf die Entscheidung für eine kurative oder palliative Tumortherapie. Bedingung: Eine Rehabilitation ist angezeigt. |  | Rehabilitationsmaßnahme (Setting, onkologischer Schwerpunkt) |
| 9 | [Palliativversorgung frühzeitig einbinden](PlanDefinition-mihub-pd-palliative-workflow.html) | V9 (Ja) | Folgt auf die Entscheidung für eine kurative oder palliative Tumortherapie. Bedingung: Die Erkrankung ist nicht heilbar. |  |  |
| 10 | Entlassungsgespräch durchführen | 5, 6, 7, 8, 9, V7 (Nein), V8 (Nein), V9 (Nein) |  |  | Strukturierter Nachsorgeplan vorhanden<br/>Entlassbrief / Arztbrief<br/>Nachsorgeintervall<br/>Individuelles Risiko für zerebrale Metastasierung<br/>Kurative Therapiemodalität (Eingangsgröße des Nachsorgeplans)<br/>Erfolgte Tumortherapie<br/>Empfehlungen / weiteres Prozedere für die Hausarztpraxis<br/>Information/Beratung zu Rehabilitation und sozialrechtlichen Ansprüchen |
| 11 | Entlassungsgespräch durchführen (Best Supportive Care) | V5 (Keine tumorgerichtete Therapie (Best Supportive Care)) | Bedingung: Die Behandlungsplanung ergibt keine tumorgerichtete Therapie. |  | Entlassbrief / Arztbrief<br/>Empfehlungen / weiteres Prozedere für die Hausarztpraxis |
| 12 | [Nachsorge durchführen](PlanDefinition-mihub-pd-aftercare-workflow.html) | V10 (Ja) | Bedingung: Die kurativ gemeinte Therapie ist abgeschlossen. | Strukturierter Nachsorgeplan vorhanden<br/>Entlassbrief / Arztbrief |  |
| 13 | [Palliativversorgung durchführen](PlanDefinition-mihub-pd-palliative-workflow.html) | 11, V10 (Nein) | Bedingung: Es ist keine kurativ gemeinte Therapie abgeschlossen, oder es erfolgt keine tumorgerichtete Therapie. |  |  |
{: .grid}

Verzweigungen des Ablaufs:

| Nr. | Verzweigung | Auswahl | Folgt auf | Zweige |
| --- | --- | --- | --- | --- |
| V1 | Zugangsweg? | genau ein Zweig | Beginn: Zugang zur Versorgung. | **Symptome oder Zufallsbefund**: weiter mit 1<br/>**Früherkennung**: weiter mit 2<br/>**Gesicherte Diagnose**: weiter mit 3 |
| V2 | Ins klinische Setting / Lungenzentrum verwiesen? | genau ein Zweig | 1 | **Ja**: weiter mit 3<br/>**Nein**: Ende der Versorgung. |
| V3 | Überweisung zur weiteren Behandlung? | genau ein Zweig | 2 | **Ja**: weiter mit 3<br/>**Nein**: Ende: Screeningzyklus beendet oder keine Teilnahme. |
| V4 | Lungenkarzinom gesichert? | genau ein Zweig | 3 | **Ja**: weiter mit 4<br/>**Nein**: Ende: kein Lungenkarzinom. |
| V5 | Ergebnis der Behandlungsplanung? | genau ein Zweig | 4 | **Kurative oder palliative Tumortherapie**: weiter mit V6<br/>**Keine tumorgerichtete Therapie (Best Supportive Care)**: weiter mit 11<br/>**Weitere Diagnostik erforderlich**: Rücksprung: zur Diagnostik. |
| V6 | Parallele Zweige | alle Zweige gleichzeitig | V5 (Kurative oder palliative Tumortherapie) | weiter mit 5, 6, V7, V8, V9 |
| V7 | Klinische Studie angezeigt? | genau ein Zweig | V6 | **Ja**: weiter mit 7<br/>**Nein**: weiter mit 10 |
| V8 | Rehabilitation angezeigt? | genau ein Zweig | V6 | **Ja**: weiter mit 8<br/>**Nein**: weiter mit 10 |
| V9 | Nicht heilbare Erkrankung? | genau ein Zweig | V6 | **Ja**: weiter mit 9<br/>**Nein**: weiter mit 10 |
| V10 | Kurativ gemeinte Therapie abgeschlossen? | genau ein Zweig | 10 | **Ja**: weiter mit 12<br/>**Nein**: weiter mit 13 |
| V11 | Ergebnis der Nachsorge? | genau ein Zweig | 12 | **Nachsorge abgeschlossen**: Ende der Versorgung.<br/>**Verdacht auf Sekundärmetastasen oder Rezidiv**: Rücksprung: zur Diagnostik. |
{: .grid}
