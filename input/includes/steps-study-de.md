| Nr. | Schritt | Folgt auf | Ausführend | Bedingung oder Hinweis | Eingaben | Ausgaben |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | MASTER-Analyse anfordern |  | Zuweiser:in | Beginn: Eine neue Patientin oder ein neuer Patient kommt in Frage. |  | Entlassbrief / Arztbrief |
| 2 | PSN (Pseudonym) erzeugen | 1 | Study Nurse / Dokumentation (Team Dresden) | Die Person ist zu diesem Zeitpunkt noch nicht eingeschlossen. | Entlassbrief / Arztbrief |  |
| 3 | Eignung für MASTER prüfen | 2 | MASTER Dresden |  | Entlassbrief / Arztbrief |  |
| 4 | Ausschluss an Study Nurse / Zuweiser:in mitteilen | V1 (Nein) | MASTER Dresden | Bedingung: Die Person ist nicht geeignet. Der Ablauf endet. |  |  |
| 5 | Termin vereinbaren | V1 (Ja) | Study Nurse / Dokumentation (Team Dresden) | Bedingung: Die Person ist geeignet. |  |  |
| 6 | Über Sequenzierung aufklären und Einwilligung einholen | 5 | MASTER-Patient:in | Zum vereinbarten Termin, im Gespräch mit einer Ärztin oder einem Arzt des Programms. |  | Familienanamnese bösartiger Erkrankungen |
| 7 | Dropout dokumentieren (keine Einwilligung) | V2 (Nein) | Study Nurse / Dokumentation (Team Dresden) | Bedingung: Die Person willigt nicht ein. Die zuweisende Stelle erhält eine Information, und der Ablauf endet. |  |  |
| 8 | In Onkostar dokumentieren (Einwilligung) | V3 | Study Nurse / Dokumentation (Team Dresden) | Bedingung: Die Einwilligung liegt vor. Parallel zu Blutabnahme und Ablage der Dokumente. |  |  |
| 9 | Blut abnehmen | V3 | Study Nurse / Dokumentation (Team Dresden) | Bedingung: Die Einwilligung liegt vor. |  |  |
| 10 | Blutprobe annehmen | 9 | Pathologie Dresden |  |  |  |
| 11 | Dokumente ablegen | V3 | Study Nurse / Dokumentation (Team Dresden) | Bedingung: Die Einwilligung liegt vor. Danach folgt eine Information an die zuweisende Stelle. |  |  |
| 12 | Tumorprobe bereitstellen | V4 | Study Nurse / Dokumentation (Team Dresden) | Bedingung: Das Material kommt aus dem eigenen Haus. Rücksprung hierher: wenn neues Material nötig ist und die zuweisende Stelle zum Haus gehört. |  |  |
| 13 | An Pathologie senden (Dresden) | 12 | Study Nurse / Dokumentation (Team Dresden) |  |  |  |
| 14 | Pathologisch begutachten | 13 | Pathologie Dresden |  |  |  |
| 15 | Angeforderte Materialien an MASTER Heidelberg senden | V4 | Zuweiser:in | Bedingung: Das Material kommt von außerhalb. Rücksprung hierher: nach einer neuen Biopsie oder Resektion. |  |  |
| 16 | In Onkostar dokumentieren (Materialeingang) | V6 | MASTER Heidelberg | Bedingung: Das Material kommt von außerhalb. Parallel zum Versand an die Pathologie. |  |  |
| 17 | An Pathologie senden (Heidelberg) | V6 | MASTER Heidelberg | Bedingung: Das Material kommt von außerhalb. |  |  |
| 18 | Informationen nach Dresden senden | V7 (unter 20 %) | MASTER Heidelberg | Bedingung: Der Tumorzellgehalt liegt unter 20 %. |  |  |
| 19 | An Probenverarbeitungslabor senden | V7 (mindestens 20 %) | MASTER Heidelberg | Bedingung: Der Tumorzellgehalt beträgt mindestens 20 %. |  |  |
| 20 | Rückmeldung an MASTER Dresden senden | V5 (unter 20 %) | Pathologie Dresden | Bedingung: Der Tumorzellgehalt liegt unter 20 %. Der Name im Modell enthält eine E-Mail-Adresse, die hier fehlt. |  |  |
| 21 | Material an Probenverarbeitungslabor Heidelberg senden | 10, V5 (mindestens 20 %) | Pathologie Dresden | Bedingung: Der Tumorzellgehalt beträgt mindestens 20 %. Die Blutprobe geht mit. |  |  |
| 22 | Zuweiser:in informieren | 18, 20 | Study Nurse / Dokumentation (Team Dresden) | Bedingung: Neues Material ist erforderlich. Gehört die zuweisende Stelle zum Haus, folgt ein Rücksprung zur Tumorprobe. |  |  |
| 23 | Möglichkeit neuer Materialgewinnung besprechen | V8 (Extern) | Zuweiser:in | Bedingung: Die zuweisende Stelle ist extern. |  |  |
| 24 | Mit Patientin / Patient besprechen | 23 | MASTER-Patient:in |  |  |  |
| 25 | Dropout dokumentieren (kein neues Gewebe) | V9 (Nein) | Study Nurse / Dokumentation (Team Dresden) | Bedingung: Neues Gewebe ist nicht möglich. Der Ablauf endet. |  |  |
| 26 | Termin für Biopsie oder Resektion vereinbaren | V9 (Ja) | MASTER-Patient:in | Bedingung: Neues Gewebe ist möglich. Es folgt ein Rücksprung zum Versand der angeforderten Materialien. |  |  |
| 27 | Material in Onkostar erfassen | 21 | MASTER Heidelberg |  |  |  |
| 28 | Für Sequenzierung aufbereiten und versenden | 19, 27 | MASTER Heidelberg |  |  |  |
| 29 | In Onkostar dokumentieren (Sequenzierung) | V10 | MASTER Heidelberg | Parallel zur Information der Study Nurse. |  |  |
| 30 | RNA-Sequenzierung durchführen | V11 | MASTER Heidelberg | Parallel zu Ganzgenomsequenzierung und Methylierungs-Array. |  |  |
| 31 | Ganzgenomsequenzierung (WGS) durchführen | V11 | MASTER Heidelberg | Parallel zu RNA-Sequenzierung und Methylierungs-Array. |  |  |
| 32 | Methylierungs-Array durchführen | V11 | MASTER Heidelberg | Parallel zu RNA- und Ganzgenomsequenzierung. |  |  |
| 33 | Daten an Bioinformatik-Pipeline (OTP) übergeben | 30, 31, 32 | MASTER Heidelberg |  |  |  |
| 34 | Primärtumor bioinformatisch analysieren | 33 | MASTER Heidelberg |  |  |  |
| 35 | In Onkostar dokumentieren (Analyse) | V12 | MASTER Heidelberg | Parallel zum Versand der Ergebnisse. |  |  |
| 36 | Ergebnisse per SharePoint an MASTER Dresden senden | V12 | MASTER Heidelberg |  |  |  |
| 37 | Informationen an Study Nurse senden | V10 | MASTER Heidelberg |  |  |  |
| 38 | Labor über Aufbau des Wirkstoffscreenings informieren | 37 | Study Nurse / Dokumentation (Team Dresden) |  |  |  |
| 39 | Wirkstoffscreening durchführen | 38 | Study Nurse / Dokumentation (Team Dresden) | Kann laut Modell länger dauern als die Zeit bis zum molekularen Tumorboard. Die Ergebnisse sind daher optional. |  |  |
| 40 | Daten an GePaDo übertragen | V13 | MASTER Dresden | GePaDo ist laut Modell die Software zur Auswertung der humangenetischen Befunde. |  |  |
| 41 | Humangenetisch auswerten | 40 | MASTER Dresden |  | Familienanamnese bösartiger Erkrankungen |  |
| 42 | Klinisch analysieren | V14 | MASTER Dresden | Parallel zur humangenetischen Auswertung. |  |  |
| 43 | Patient:in für MTB einplanen | V14 | Study Nurse / Dokumentation (Team Dresden) | MTB steht für molekulares Tumorboard. |  |  |
| 44 | Zuweiser:in über MTB informieren und um aktualisierte Patienteninformationen bitten | 43 | Study Nurse / Dokumentation (Team Dresden) |  |  |  |
| 45 | Aktualisierte Patienteninformationen sammeln und senden (falls vorhanden) | V15 (Ja) | Zuweiser:in | Bedingung: Es gibt neue Informationen zur Person. |  | Entlassbrief / Arztbrief<br/>Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie) |
| 46 | Aktualisierungen in Onkostar dokumentieren | 45 | Study Nurse / Dokumentation (Team Dresden) |  | Entlassbrief / Arztbrief<br/>Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie) |  |
| 47 | Fall im MTB besprechen | 39, 41, 42 | MASTER Dresden | Zum Termin des molekularen Tumorboards. Auf die Ergebnisse des Wirkstoffscreenings wartet es laut Modell nicht. |  |  |
| 48 | An MTB-Besprechung teilnehmen | V15 (Nein) | Zuweiser:in | Zum Termin des molekularen Tumorboards. |  |  |
| 49 | Therapieempfehlung erstellen | V16 | MASTER Dresden | Parallel zur humangenetischen Empfehlung. |  | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) |
| 50 | Humangenetische Empfehlung erstellen | V16 | MASTER Dresden | Parallel zur Therapieempfehlung. |  |  |
| 51 | MTB-Empfehlungsschreiben verfassen | 49, 50 | MASTER Dresden |  | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) |  |
| 52 | Behandelnde Ärztin / behandelnden Arzt anrufen | V17 (Ja) | MASTER Dresden | Bedingung: Der Fall ist dringend. |  |  |
| 53 | In Onkostar dokumentieren (Empfehlung) | 51 | Study Nurse / Dokumentation (Team Dresden) |  |  |  |
| 54 | MTB-Empfehlungsschreiben versenden | 53 | Study Nurse / Dokumentation (Team Dresden) |  | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) |  |
| 55 | Mit behandelnder Ärztin / behandelndem Arzt beraten | 48, 54 | MASTER-Patient:in | Das Empfehlungsschreiben liegt vor. |  |  |
| 56 | Über weiteren Therapieverlauf entscheiden | 55 | MASTER-Patient:in |  | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) \* |  |
| 57 | MDK-Antrag stellen | V18 (Ja) | Zuweiser:in | Bedingung: Ein MDK-Antrag ist nötig. Der Ablauf wartet auf die endgültige Entscheidung. |  |  |
| 58 | Beim Verfassen des MDK-Antrags unterstützen | 52, V17 (Nein), V18 (Ja, Unterstützung durch das NCT nötig) | MASTER Dresden | Bedingung: Die Unterstützung durch das NCT ist nötig. |  |  |
| 59 | Therapie umsetzen | V19 | Zuweiser:in | Parallel zu Fragebogen und Follow-up-Unterlagen. 24 Monate nach dem molekularen Tumorboard endet das Follow-up. |  |  |
| 60 | Fragebogen zur Lebensqualität ausfüllen | V19 | MASTER-Patient:in | 3, 6, 12 und 24 Monate nach dem molekularen Tumorboard oder wann immer die Person ihn senden möchte. |  |  |
| 61 | Follow-up-Unterlagen senden | V19 | Zuweiser:in | 3, 6, 12 und 24 Monate nach dem molekularen Tumorboard. |  |  |
| 62 | Follow-up in regelmäßigen Abständen dokumentieren | V20, V21 | Study Nurse / Dokumentation (Team Dresden) |  |  |  |
| 63 | Empfehlungsgemäß umgesetzte Therapien ermitteln | 62 | Study Nurse / Dokumentation (Team Dresden) |  |  |  |
| 64 | Ärztin / Arzt über umgesetzte Therapie informieren | 63 | Study Nurse / Dokumentation (Team Dresden) |  |  |  |
| 65 | Ansprechen bewerten | 64 | MASTER Dresden |  |  |  |
| 66 | Genomische und klinische Daten analysieren | V22 | MASTER Dresden | Parallel zur Bewertung des Nutzens. |  |  |
| 67 | Nutzen bewerten | V22 | MASTER Dresden | Parallel zur Analyse der Daten. |  |  |
{: .grid}

\* Vorschlag aus der Reihenfolge der Schritte. Weder der Katalog noch das BPMN-Modell nennt das Datenelement an dieser Stelle.

Verzweigungen des Ablaufs:

| Nr. | Verzweigung | Auswahl | Folgt auf | Ausführend | Zweige |
| --- | --- | --- | --- | --- | --- |
| V1 | Einschluss in MASTER (Patient:in geeignet?) | genau ein Zweig | 3 | MASTER Dresden | **Ja**: weiter mit 5<br/>**Nein**: weiter mit 4 |
| V2 | Einwilligung erteilt? | genau ein Zweig | 6 | MASTER-Patient:in | **Ja**: weiter mit V3<br/>**Nein**: weiter mit 7 |
| V3 | Parallele Zweige | alle Zweige gleichzeitig | V2 (Ja) | Study Nurse / Dokumentation (Team Dresden) | weiter mit 8, 9, 11 |
| V4 | Verzweigung ohne Beschriftung im Modell | genau ein Zweig | 11 | Study Nurse / Dokumentation (Team Dresden) | weiter mit 12<br/>weiter mit 15 |
| V5 | Tumorzellgehalt | genau ein Zweig | 14 | Pathologie Dresden | **mindestens 20 %**: weiter mit 21<br/>**unter 20 %**: weiter mit 20 |
| V6 | Parallele Zweige | alle Zweige gleichzeitig | 15 | MASTER Heidelberg | weiter mit 16, 17 |
| V7 | Tumorzellgehalt (TZG) | genau ein Zweig | 16, 17 | MASTER Heidelberg | **mindestens 20 %**: weiter mit 19<br/>**unter 20 %**: weiter mit 18 |
| V8 | Zugehörigkeit der Zuweiser:in | genau ein Zweig | 22 | Study Nurse / Dokumentation (Team Dresden) | **Intern (NCT)**: Rücksprung: zur Bereitstellung der Tumorprobe.<br/>**Extern**: weiter mit 23 |
| V9 | Neues Gewebe möglich? | genau ein Zweig | 24 | MASTER-Patient:in | **Ja**: weiter mit 26<br/>**Nein**: weiter mit 25 |
| V10 | Parallele Zweige | alle Zweige gleichzeitig | 28 | MASTER Heidelberg | weiter mit 29, 37 |
| V11 | Parallele Zweige | alle Zweige gleichzeitig | 29 | MASTER Heidelberg | weiter mit 30, 31, 32 |
| V12 | Parallele Zweige | alle Zweige gleichzeitig | 34 | MASTER Heidelberg | weiter mit 35, 36 |
| V13 | Parallele Zweige | alle Zweige gleichzeitig | 36 | Pathologie Dresden | weiter mit 40, V14 |
| V14 | Parallele Zweige | alle Zweige gleichzeitig | V13 | MASTER Dresden | weiter mit 42, 43 |
| V15 | Neue Informationen zur Patientin / zum Patienten vorhanden? | genau ein Zweig | 44 | Zuweiser:in | **Ja**: weiter mit 45<br/>**Nein**: weiter mit 48 |
| V16 | Parallele Zweige | alle Zweige gleichzeitig | 47 | MASTER Dresden | weiter mit 49, 50 |
| V17 | Dringender Fall? | genau ein Zweig | 51 | MASTER Dresden | **Ja**: weiter mit 52<br/>**Nein**: weiter mit 58 |
| V18 | MDK-Antrag nötig? | ein oder mehrere Zweige | 56 | Zuweiser:in | **Ja**: weiter mit 57<br/>**Ja, Unterstützung durch das NCT nötig**: weiter mit 58<br/>**Nein**: weiter mit V19 |
| V19 | Parallele Zweige | alle Zweige gleichzeitig | 57, 58, V18 (Nein) | Zuweiser:in | weiter mit 59, 60, 61 |
| V20 | Parallele Zweige | alle Zweige gleichzeitig | 60 | MASTER-Patient:in | weiter mit 62<br/>Ende: Follow-up abgeschlossen. |
| V21 | Parallele Zweige | alle Zweige gleichzeitig | 61 | Zuweiser:in | weiter mit 62<br/>Ende: Follow-up abgeschlossen. |
| V22 | Parallele Zweige | alle Zweige gleichzeitig | 65 | MASTER Dresden | weiter mit 66, 67 |
{: .grid}
