Diese Seite ordnet Spezifikationen ein, die mit dem Patientenpfad Lungenkrebs verwandt sind. Sie nennt je Spezifikation die Vorarbeit, die Abgrenzung zu diesem Leitfaden und einen möglichen Anknüpfungspunkt. Der Anknüpfungspunkt ist grün hervorgehoben.

Die Einordnung ist ein Autorenentwurf und nicht fachlich geprüft. Versionen und Inhalte wurden am 25. Dezember 2026 an den veröffentlichten Paketen und Quellen gelesen und am 26. Dezember 2026 erneut geprüft. Angaben zu Datenelementen beziehen sich auf den [Katalog der Datenelemente](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements) in dem Stand, den die Seite [Logische Modelle](logical-models.html) nennt.

### Stufen der Einbindung {#levels}

| Stufe | Bedeutung | Bindung |
| --- | --- | --- |
| Einordnen | Text auf dieser Seite | keine technische Bindung |
| Zuordnen | Verweis eines Datenelements auf die verwandte Stelle der anderen Spezifikation, siehe [Logische Modelle](logical-models.html) | keine Abhängigkeit |
| Ableiten | Profil dieses Leitfadens auf Basis eines fremden Profils | das Paket wird Abhängigkeit |

Welche Spezifikationen der Leitfaden heute ableitet oder zuordnet, steht in den [Umsetzungshinweisen](guidance.html).

### Übersicht {#overview}

Die Spalte „Einbindung“ nennt den heutigen Stand. Ist ein weiterer Schritt sinnvoll, steht er dort als Vorschlag und ist noch nicht umgesetzt.

| Spezifikation | Version | Teil des Leitfadens | Einbindung |
| --- | --- | --- | --- |
| [Structured Data Capture](#sdc) | 4.0.0 | [Früherkennung](module-screening.html) | Abhängigkeit, der Fragebogen folgt zwei Profilen |
| [MII Bildgebung](#mii-imaging) | 2027.0.0 | [Früherkennung](module-screening.html), [Nachsorge](module-aftercare.html) | zugeordnet |
| [MII Symptom](#mii-symptom) | 2027.0.0 | [Einstieg](module-entry.html), [Früherkennung](module-screening.html), [Nachsorge](module-aftercare.html) | zugeordnet |
| [MII Patient-Reported Outcomes](#mii-pro) | 2026.7.0 | [Palliativversorgung](module-palliative.html), [Behandlung](module-treatment.html), [Nachsorge](module-aftercare.html) | zugeordnet |
| [MII Lungenfunktion](#mii-lung-function) | 2027.0.0 | [Nachsorge](module-aftercare.html), [Behandlungsplanung](module-planning.html) | zugeordnet |
| [MII Dokument](#mii-document) | 2027.0.1 | alle Module mit Berichten und Einwilligungen | zugeordnet |
| [MII Molekulares Tumorboard, Pathologie, Molekulargenetik](#mii-molecular) | 2026.0.1, 2026.0.2, 2026.0.4 | [Diagnostik](module-diagnostic.html), [Behandlungsplanung](module-planning.html) | Vorschlag: zuordnen, sobald der Katalog Datenelemente dafür enthält |
| [Therapieziele Onkologie](#therapy-goals) | 1.0.0-ballot | [Behandlungsplanung](module-planning.html), [Behandlung](module-treatment.html) | Vorschlag: nach dem ersten Release prüfen |
| [nNGM-Form](#nngm) | 1.1.0 | [Diagnostik](module-diagnostic.html) | eingeordnet |
| [Advance Care Planning (PZP)](#pzp) | 1.0.0 | [Palliativversorgung](module-palliative.html) | eingeordnet, Muster |
| [Lung Cancer IG aus Litauen](#lt-lung) | 0.0.1 | [Früherkennung](module-screening.html) | eingeordnet, Muster |

### Einordnung je Spezifikation {#details}

#### Structured Data Capture (SDC) {#sdc}

**Vorarbeit:** [SDC 4.0.0](https://packages2.fhir.org/packages/hl7.fhir.uv.sdc) von HL7 International beschreibt, wie Fragebögen angezeigt, vorbefüllt und in einzelne FHIR-Ressourcen überführt werden.

**Abgrenzung:** SDC liefert die Technik und keine Inhalte. Die Fragen zum Risikoprofil legt dieser Leitfaden fest.

> **Anknüpfungspunkt:** ein Erhebungsbogen für das Risikoprofil als `Questionnaire`, aus dessen Antworten die [Raucheranamnese](module-smoking.html) entsteht.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** SDC ist eine Abhängigkeit. Der [Erhebungsbogen zur Zulässigkeitsprüfung](module-screening.html#erhebungsbogen) folgt zwei Profilen aus SDC.

#### MII Bildgebung {#mii-imaging}

**Vorarbeit:** Das Modul [Bildgebung 2027.0.0](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.bildgebung) des MII-Kerndatensatzes enthält zwölf Profile von der Anforderung bis zum Befund.

**Abgrenzung:** Das Modul beschreibt die Radiologie allgemein. Regeln der Lungenkrebs-Früherkennung wie Befundkategorie, Kontrollintervall und Zweitbefundung beschreibt dieser Leitfaden.

> **Anknüpfungspunkt:** 36 Datenelemente sind zugeordnet, vor allem in der Früherkennung. Beispiele sind Rundherdgröße, Volumenverdopplungszeit, CT-Dosisindex und strukturierter Befundbericht. Aus dem Einstieg kommt das Ergebnis der ersten Thorax-Bildgebung dazu.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Zugeordnet, siehe [Logische Modelle](logical-models.html). Eine Ableitung lädt den Basisdatensatz 2027.0.0. Er braucht zwei Pakete, die am 26. Dezember 2026 nicht in der FHIR-Registry standen: `kbv.all.terminology.allergyintolerance` und `bfarm.terminologien.icdo3`.

#### MII Symptom {#mii-symptom}

**Vorarbeit:** Das Modul [Symptom 2027.0.0](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.symptom) bildet Symptome als Diagnose, Beobachtung oder Funktionseinschätzung ab.

**Abgrenzung:** Das Modul beschreibt, wie ein Symptom dokumentiert wird. Welche Rolle Symptome beim Einstieg in den Pfad und in der Früherkennung spielen, beschreibt dieser Leitfaden.

> **Anknüpfungspunkt:** Vier Datenelemente sind zugeordnet: Symptome bei Erstvorstellung im Einstieg, Symptomfreiheit vor der Früherkennung, Anamnese in der Nachsorge und Funktionsstatus in der Palliativversorgung.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Zugeordnet, siehe [Logische Modelle](logical-models.html). Eine Ableitung lädt mit CRMI 3.0.0-ballot ein Paket, das noch nicht final ist.

#### MII Patient-Reported Outcomes (PRO) {#mii-pro}

**Vorarbeit:** Das Modul [PRO 2026.7.0](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.pros) enthält 32 Fragebögen und Profile für Antworten und Punktwerte, darunter EORTC QLQ-C30, HADS, PHQ-9 und EQ-5D-5L.

**Abgrenzung:** Das Modul liefert Instrumente. Wann ein Instrument im Pfad eingesetzt wird, beschreibt dieser Leitfaden. Das Lungenmodul EORTC QLQ-LC13 und das palliative Instrument IPOS enthält das Modul nicht.

> **Anknüpfungspunkt:** Elf Datenelemente sind zugeordnet, zum Beispiel Distress-Thermometer, Tumorschmerz-Intensität, Angstscore nach HADS, PHQ-9 und Lebensqualität.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Zugeordnet, siehe [Logische Modelle](logical-models.html). Das Modul baut auf ISiK 5.1.1 und SDC 3.0.0 auf, dieser Leitfaden auf ISiK 6.0.0. Die Nutzungsrechte der einzelnen Instrumente sind gesondert zu klären.

#### MII Lungenfunktion {#mii-lung-function}

**Vorarbeit:** Das Modul [Lungenfunktion 2027.0.0](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.lungenfunktion) enthält unter anderem Profile für Spirometrie, forciertes Volumen und Diffusionskapazität.

**Abgrenzung:** Das Modul beschreibt Messungen. Die Bewertung der Operabilität gehört zur Behandlungsplanung in diesem Leitfaden.

> **Anknüpfungspunkt:** FEV1, Diffusionskapazität und Lungenfunktionsprüfung in der Nachsorge sind zugeordnet. Später kommen dieselben Werte in der Behandlungsplanung infrage.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Zugeordnet, siehe [Logische Modelle](logical-models.html). Für eine Ableitung gilt dasselbe wie beim Modul Bildgebung.

#### MII Dokument {#mii-document}

**Vorarbeit:** Das Modul [Dokument 2027.0.1](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.dokument) enthält ein Profil für Dokumente jeder Art, mit der Klinischen Dokumentenklassen-Liste (KDL) und Metadaten nach IHE.

**Abgrenzung:** Das Modul beschreibt die Datei und ihre Art. Den Aufbau eines Berichts, zum Beispiel des Berichts der zuweisenden Praxis, beschreibt dieser Leitfaden.

> **Anknüpfungspunkt:** Elf Datenelemente sind zugeordnet, darunter Bericht der zuweisenden Praxis, Einwilligung in die CT, strukturierter Befundbericht, Tumorboardbeschluss und Patientenverfügung.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Zugeordnet, siehe [Logische Modelle](logical-models.html). Das Modul baut ebenfalls auf ISiK 6.0.0 auf. Für eine Ableitung gilt dasselbe wie beim Modul Bildgebung.

#### MII Molekulares Tumorboard, Pathologie und Molekulargenetik {#mii-molecular}

**Vorarbeit:** Die Module [Molekulares Tumorboard 2026.0.1](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.mtb), [Pathologie 2026.0.2](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.patho) und [Molekulargenetik 2026.0.4](https://packages2.fhir.org/packages/de.medizininformatikinitiative.kerndatensatz.molgen) beschreiben Befunde, Biomarker wie PD-L1 und Therapieempfehlungen.

**Abgrenzung:** Das erste Modul bildet das molekulare Tumorboard ab und nicht die reguläre Tumorkonferenz. Den Ablauf von der Biopsie bis zum Therapiebeschluss beschreibt dieser Leitfaden.

> **Anknüpfungspunkt:** Histologie, PD-L1 und Treibermutationen als Eingang der Tumorkonferenz. Der Katalog ordnet bisher sieben Datenelemente zu, zum Beispiel Therapielinie und molekulares Resistenzergebnis.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Eine Zuordnung ist sinnvoll, sobald der Katalog Datenelemente für Diagnostik und Behandlungsplanung enthält.

#### Therapieziele Onkologie {#therapy-goals}

**Vorarbeit:** Der Leitfaden [Therapieziele Onkologie 1.0.0-ballot](https://bih-cei.github.io/TherapiezieleOnkologie/1.0.0-ballot/) der Arbeitsgruppe BIH-CEI modelliert Therapieziel, Intention, onkologischen Behandlungsplan und Empfehlungen des Tumorboards.

**Abgrenzung:** Er gilt für alle Krebsarten und beschreibt, was eine Therapie erreichen soll. Dieser Leitfaden beschreibt, wann und von wem im Pfad entschieden wird.

> **Anknüpfungspunkt:** Behandlungsintention und Beschluss der Tumorkonferenz in den Modulen Behandlungsplanung und Behandlung.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Bisher liegt nur eine Ballot-Fassung vor, die nicht in der FHIR-Registry steht. Nach dem ersten Release ist der Bezug neu zu prüfen.

#### nNGM-Form {#nngm}

**Vorarbeit:** Das Paket [nNGM-Form 1.1.0](https://packages2.fhir.org/packages/de.uk-koeln.nngm.form) beschreibt für das nationale Netzwerk Genomische Medizin Lungenkrebs die Anforderung und Rückmeldung der molekularen Diagnostik.

**Abgrenzung:** Das Paket gilt für das Netzwerk und seine Einwilligungen. Packungsjahre sind dort Teil des Raucherstatus. In diesem Leitfaden sind sie eine eigene Beobachtung mit Rechenweg, siehe [Raucheranamnese](module-smoking.html).

> **Anknüpfungspunkt:** die Anforderung der molekularen Diagnostik im Modul Diagnostik und eine Übersetzung der Raucheranamnese in das Format des Netzwerks.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Keine technische Einbindung. Das Paket nennt keine Lizenz und baut auf Ballot-Fassungen von Modulen des MII-Kerndatensatzes auf.

#### Advance Care Planning (PZP) {#pzp}

**Vorarbeit:** Der Leitfaden [PZP 1.0.0](https://packages2.fhir.org/packages/iknl.fhir.r4.pzp) der niederländischen Organisation IKNL bildet Gespräche zur Vorausplanung ab, mit Behandlungsentscheidungen, Zielen und gewünschtem Sterbeort.

**Abgrenzung:** Er beruht auf niederländischen Basisprofilen und auf den Regeln der Niederlande. Für Patientenverfügung und Vorausplanung in Deutschland gelten eigene Regeln.

> **Anknüpfungspunkt:** die Aufteilung in Gespräch, Behandlungsentscheidung, Ziel und Wunsch als Vorbild für das Modul Palliativversorgung.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Keine technische Einbindung, nur Muster.

#### Lung Cancer IG aus Litauen {#lt-lung}

**Vorarbeit:** Der [Lung Cancer IG](https://github.com/HL7LT/ig-lt-lung) von HL7 Litauen beschreibt die Lungenkrebs-Früherkennung mit Fragebogen vor der Untersuchung, strukturiertem Befund und Empfehlung.

**Abgrenzung:** Er nutzt FHIR R5 und liegt als Entwurf 0.0.1 vor. Das Programm hat andere Einschlusskriterien. Nach der [Pilotstudie](https://doi.org/10.3390/cancers17121956) richtet es sich an Menschen von 50 bis 70 Jahren unabhängig vom Rauchen, mit einer Untersuchung alle drei Jahre.

> **Anknüpfungspunkt:** der Aufbau des Fragebogens und des Rundherdbefunds. Zwei Datenelemente verweisen im Katalog bereits auf den Fragebogen, zum Beispiel das Datum der letzten geeigneten Thorax-CT.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Keine technische Einbindung, nur Muster.

### Bereits berücksichtigte Spezifikationen {#in-use}

Neben den oben zugeordneten Modulen sind auch diese Spezifikationen heute schon abgeleitet, zugeordnet oder genannt. Die Art des Bezugs steht in den [Umsetzungshinweisen](guidance.html).

| Spezifikation | Abgrenzung | Anknüpfungspunkt |
| --- | --- | --- |
| ISiK 6.0.0 | beschreibt Schnittstellen im Krankenhaus, keinen Behandlungspfad | Raucherstatus, Basislabor |
| MII Onkologie 2026.0.3 | beschreibt die Dokumentation von Krebserkrankungen nach dem onkologischen Basisdatensatz, keinen Ablauf | Diagnose, Behandlung und Verlauf |
| mCODE 4.0.0 | baut auf Profilen für die USA auf | internationale Entsprechung der Krebsdaten |
| Logische Modelle des EHDS (Xt-EHR) 1.0.0 | Datenmodelle in FHIR R5, keine Profile | europäische Datenkategorien |
| HL7 Europe Common Cancer Model 1.0.0-ballot | bewusst knapper Umfang, ohne Behandlungsplanung | europäische Krebsdaten |
| HL7 Europe Imaging Report 1.0.0-ballot | beschreibt Bildgebungsbefunde allgemein | strukturierter Befundbericht |
| HL7 Europe Hospital Discharge Report 1.0.0 | beschreibt den Entlassbericht | Pfadinstanz |
| International Patient Summary 2.0.1 | beschreibt eine Kurzakte als Momentaufnahme | Raucherstatus und Basisangaben |
| CPG-on-FHIR 2.0.0, CRMI 2.0.0 | beschreiben die Methode für Leitlinien, keine Inhalte | Pfad, Ablauf und Aktivitäten |
| xShare Care Plan 0.1.0 | Entwurf, nicht in der FHIR-Registry | Nachsorgeplan |
| HL7 Europe Base and Core 2.0.1, Laboratory Report 2.1.0, European Patient Summary 1.0.0-ballot | allgemeine Basisprofile, Laborbefund und Kurzakte ohne Bezug zu Lungenkrebs | Basisressourcen der Module |

### Weitere geprüfte Spezifikationen {#deferred}

- **IHE Computable Care Guidelines 1.0.0:** relevant, wenn der Leitfaden formale Konformität zu CPG-on-FHIR anstrebt.
- **HL7 Multiple Chronic Condition Care Plan 1.0.0:** beruht auf Profilen für die USA. Ein Muster für Pläne bei mehreren Erkrankungen.
- **Onkologische Basisprofile von HL7 Deutschland:** seit der Ballot-Fassung von 2022 ohne finales Release.
- **MII Soziodemographie 2027.0.0:** betrifft bisher ein Datenelement, die soziale Situation in der hausärztlichen Versorgung.
