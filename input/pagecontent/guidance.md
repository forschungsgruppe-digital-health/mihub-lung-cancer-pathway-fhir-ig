Diese Seite beschreibt Regeln, die für alle Profile dieses Leitfadens gelten.

### Must Support

Elemente mit der Kennzeichnung Must Support haben in diesem Leitfaden folgende Bedeutung. Die Festlegung ist ein Vorschlag und noch nicht abgestimmt.

- **Erzeugende Systeme** liefern das Element, wenn die Angabe vorliegt. Fehlt sie und ist das Element nicht verpflichtend, bleibt es weg.
- **Verarbeitende Systeme** nehmen das Element ohne Fehler an. Sie können es speichern oder anzeigen.

### Kennungen

Ressourcen dieses Leitfadens tragen Kennungen der Form `mihub-<art>-<modul>-<name>`. Logische Modelle tragen Kennungen der Form `MiHUB<Modul><Name>` ohne Trennzeichen, wie die Modelle des EHDS und von HL7 Europe. Namen von Ressourcen, Kennungen und Elementen sind englisch. Titel und Beschreibungen sind deutsch und haben eine englische Übersetzung.

### Bezug zu anderen Spezifikationen

Dieser Leitfaden leitet nur von Profilen aus ISiK 6.0.0 ab. Der Erhebungsbogen folgt zwei Profilen aus SDC 4.0.0. Ein Paket wird erst dann eine Abhängigkeit, wenn ein Profil dieses Leitfadens von einem seiner Profile ableitet oder ein Artefakt einem davon folgt. Alle anderen Spezifikationen sind zugeordnet oder nur genannt. Die Zuordnungen sind vorläufig und nicht fachlich geprüft. Sie nennen die verwandte Stelle und behaupten keine Gleichheit.

| Spezifikation | Version | Bezug | Wo |
| --- | --- | --- | --- |
| ISiK (gematik) | 6.0.0 | abgeleitet | [Raucherstatus](StructureDefinition-mihub-pr-smoking-status.html), [Basislabor](StructureDefinition-mihub-pr-entry-laboratory-report.html) |
| [SDC (HL7)](https://hl7.org/fhir/uv/sdc/) | 4.0.0 | verwendet | [Erhebungsbogen zur Zulässigkeitsprüfung](Questionnaire-mihub-qst-screening-eligibility.html) |
| [Logische Modelle des EHDS (Xt-EHR)](http://www.xt-ehr.eu/fhir/models/) | 1.0.0 | zugeordnet | [Logische Modelle](logical-models.html), [Pfadinstanz](StructureDefinition-mihub-pr-pathway-care-plan.html) |
| HL7 Europe Hospital Discharge Report | 1.0.0 | zugeordnet | [Pfadinstanz](StructureDefinition-mihub-pr-pathway-care-plan.html) |
| HL7 Europe Imaging Report | 1.0.0-ballot | zugeordnet | [Logische Modelle](logical-models.html) |
| HL7 Europe Common Cancer Model | 1.0.0-ballot | zugeordnet | [Logische Modelle](logical-models.html) |
| International Patient Summary | 2.0.1 | zugeordnet | [Logische Modelle](logical-models.html) |
| MII-Kerndatensatz, Modul Onkologie | 2026.0.3 | zugeordnet | [Logische Modelle](logical-models.html) |
| MII-Kerndatensatz, Modul Bildgebung | 2027.0.0 | zugeordnet | [Logische Modelle](logical-models.html) |
| MII-Kerndatensatz, Modul Symptom | 2027.0.0 | zugeordnet | [Logische Modelle](logical-models.html) |
| MII-Kerndatensatz, Modul Patient-Reported Outcomes | 2026.7.0 | zugeordnet | [Logische Modelle](logical-models.html) |
| MII-Kerndatensatz, Modul Lungenfunktion | 2027.0.0 | zugeordnet | [Logische Modelle](logical-models.html) |
| MII-Kerndatensatz, Modul Dokument | 2027.0.1 | zugeordnet | [Logische Modelle](logical-models.html) |
| mCODE | 4.0.0 | zugeordnet | [Logische Modelle](logical-models.html) |
| CPG-on-FHIR | 2.0.0 | zugeordnet | [Modul Pfadrahmen](module-pathway.html) |
| CRMI | 2.0.0 | zugeordnet | [Modul Pfadrahmen](module-pathway.html) |
| HL7 Europe Base and Core, Laboratory Report, European Patient Summary | 2.0.1, 2.1.0, 1.0.0-ballot | genannt | |
| xShare Care Plan und xShare Yellow Button | 0.1.0, 0.3.0 | genannt | |

Die Seite [Vorarbeiten und Abgrenzung](related-work.html) beschreibt, worin sich verwandte Spezifikationen von diesem Leitfaden unterscheiden und wo er an sie anknüpfen kann.

### Abhängigkeiten

{% lang-fragment dependency-table.xhtml %}

### Globale Profile

{% lang-fragment globals-table.xhtml %}
