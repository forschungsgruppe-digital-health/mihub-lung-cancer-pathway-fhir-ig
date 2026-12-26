| Nr. | Schritt | Folgt auf | Ausführend | Bedingung oder Hinweis | Eingaben | Ausgaben |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | [Dokumente bei hausärztlicher Praxis anfordern](ActivityDefinition-mihub-ad-planning-request-documents.html) | V1 (Ja) | Klinik/Zentrum | Bedingung: Zusätzliche Dokumente werden benötigt. |  |  |
| 2 | [Dokumente (an Klinik/Zentrum) senden](ActivityDefinition-mihub-ad-planning-send-documents.html) | 1 | Hausärztliche Praxis | Bedingung: Klinik oder Zentrum haben Dokumente angefordert. |  |  |
| 3 | [Komorbiditäten klinisch bewerten](ActivityDefinition-mihub-ad-planning-assess-comorbidities.html) | 1, 2, V1 (Nein) | Klinik/Zentrum | Das Modell nennt EKG und gegebenenfalls geriatrisches Basisassessment, Echokardiografie und Sonografie der Halsgefäße. |  | Komorbiditäten / weitere Diagnosen |
| 4 | [Komorbiditäten abklären und behandeln](ActivityDefinition-mihub-ad-planning-treat-comorbidities.html) | V2 (Ja) | Klinik/Zentrum | Bedingung: Komorbiditäten liegen vor. | Komorbiditäten / weitere Diagnosen \* |  |
| 5 | [Risiko für Resektion bewerten](ActivityDefinition-mihub-ad-planning-assess-resection-risk.html) | 4 | Klinik/Zentrum | Bedingung: Komorbiditäten liegen vor. Bei hohem Risiko folgt direkt das Tumorboard, sonst die Lungenfunktionsdiagnostik. | Komorbiditäten / weitere Diagnosen \* |  |
| 6 | [Termin(e) vereinbaren](ActivityDefinition-mihub-ad-planning-arrange-appointments.html) |  | Patient:in | Beginn: Die Person hat eine Diagnose. |  |  |
| 7 | [Zur Untersuchung von Komorbiditäten gehen](ActivityDefinition-mihub-ad-planning-attend-comorbidity-examination.html) | 6 | Patient:in |  |  |  |
| 8 | [Behandlung der Komorbiditäten](ActivityDefinition-mihub-ad-planning-comorbidity-treatment.html) | V4 (Ja) | Patient:in | Bedingung: Eine Behandlung der Komorbiditäten ist notwendig. |  |  |
| 9 | [Termin(e) für Lungenfunktionsdiagnostik vereinbaren](ActivityDefinition-mihub-ad-planning-arrange-lung-function.html) | V5 (Ja) | Patient:in | Bedingung: Eine Lungenfunktionsdiagnostik ist notwendig. |  |  |
| 10 | [Zur Lungenfunktionsdiagnostik gehen](ActivityDefinition-mihub-ad-planning-attend-lung-function.html) | 9 | Patient:in | Bedingung: Eine Lungenfunktionsdiagnostik ist notwendig. |  |  |
| 11 | [Lungenfunktionsdiagnostik durchführen](ActivityDefinition-mihub-ad-planning-lung-function.html) | V2 (Nein), V3 (Nein), Nachricht aus 10 | Klinik/Zentrum | Bedingung: Es liegen keine Komorbiditäten vor, oder das Risiko für die Resektion ist nicht hoch. Das Modell nennt Spirometrie und CO-Transferfaktor, gegebenenfalls weitere Verfahren. |  |  |
| 12 | [Tumorboard](ActivityDefinition-mihub-ad-planning-tumour-board.html) | 11, V3 (Ja) | Klinik/Zentrum | Beteiligt sind laut Modell Pneumologie, Thoraxchirurgie, Onkologie und Strahlentherapie. | Krebsdiagnose(n)<br/>TNM-Stadium / UICC-Stadiengruppe<br/>Komorbiditäten / weitere Diagnosen | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)<br/>Therapieintention<br/>Kuratives Potenzial bei Rezidiv / Zweitkarzinom |
| 13 | [Molekulares Tumorboard](ActivityDefinition-mihub-ad-planning-molecular-tumour-board.html) | V7 (Ja) | Klinik/Zentrum | Bedingung: Metastasen sind vorhanden. |  | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) |
| 14 | [Patientengespräch (Diagnosestellung)](ActivityDefinition-mihub-ad-planning-patient-consultation.html) | V7 (Nein), V8 (Nein) | Klinik/Zentrum | Bedingung: Es ist keine weitere Diagnostik notwendig. Andernfalls geht der Ablauf zurück in die Diagnostik. Das Modell versieht „Diagnosestellung“ mit einem Fragezeichen. | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)<br/>Aktuelle Medikation / Medikationsplan (BMP/eMP)<br/>Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)<br/>Entlassbrief / Arztbrief |  |
| 15 | [Gespräch mit hausärztlicher Praxis führen](ActivityDefinition-mihub-ad-planning-discuss-with-practice.html) | V6 (Gespräch zur Diagnose und Behandlungsoptionen) | Patient:in | Inhalt sind die Diagnose und die Behandlungsoptionen. |  | Zielsetzungen und Wünsche der Patient:in |
| 16 | [Behandlungsentscheidung treffen](ActivityDefinition-mihub-ad-planning-treatment-decision.html) | 15 | Patient:in |  | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) \* |  |
| 17 | [Patientenentscheidung dokumentieren](ActivityDefinition-mihub-ad-planning-document-decision.html) | 14, 16 | Klinik/Zentrum |  |  |  |
| 18 | [Überweisungsschein ausstellen](ActivityDefinition-mihub-ad-planning-issue-referral.html) | 17 | Klinik/Zentrum | Danach geht der Ablauf in die Behandlung über. |  | Überweisung |
{: .grid}

\* Vorschlag aus der Reihenfolge der Schritte. Weder der Katalog noch das BPMN-Modell nennt das Datenelement an dieser Stelle.

Verzweigungen des Ablaufs:

| Nr. | Verzweigung | Auswahl | Folgt auf | Ausführend | Zweige |
| --- | --- | --- | --- | --- | --- |
| V1 | Zusätzliche Dokumente von hausärztlicher Praxis benötigt? | genau ein Zweig | Beginn: Die Person ist klinisch stabil. | Klinik/Zentrum | **Ja**: weiter mit 1<br/>**Nein**: weiter mit 3 |
| V2 | Komorbiditäten vorhanden? | genau ein Zweig | 3 | Klinik/Zentrum | **Ja**: weiter mit 4<br/>**Nein**: weiter mit 11 |
| V3 | Risiko hoch? | genau ein Zweig | 5 | Klinik/Zentrum | **Ja**: weiter mit 12<br/>**Nein**: weiter mit 11 |
| V4 | Behandlung der Komorbiditäten notwendig? | genau ein Zweig | 7 | Patient:in | **Ja**: weiter mit 8<br/>**Nein**: weiter mit V5 |
| V5 | Lungenfunktionsdiagnostik notwendig? | genau ein Zweig | 8, V4 (Nein) | Patient:in | **Ja**: weiter mit 9<br/>**Nein**: weiter mit V6 |
| V6 | Warten auf eines von mehreren Ereignissen | genau ein Zweig, nach dem ersten Ereignis | 10, V5 (Nein) | Patient:in | **Gespräch zur Diagnose und Behandlungsoptionen** (aus 14): weiter mit 15<br/>**Mitteilung zur weiteren Diagnostik erhalten** (aus V8 (Ja)): Ende: Übergang zurück zur Diagnostik-Phase. |
| V7 | Metastasen vorhanden? | genau ein Zweig | 12 | Klinik/Zentrum | **Ja**: weiter mit 13<br/>**Nein**: weiter mit 14 |
| V8 | Weitere Diagnostik notwendig? | genau ein Zweig | 13 | Klinik/Zentrum | **Ja**: Ende: Übergang zurück zur Diagnostik-Phase. Weiter mit V6 (Mitteilung zur weiteren Diagnostik erhalten)<br/>**Nein**: weiter mit 14 |
{: .grid}
