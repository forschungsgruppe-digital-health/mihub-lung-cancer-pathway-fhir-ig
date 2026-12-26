| No. | Step | Follows | Condition or remark | Inputs | Outputs |
| --- | --- | --- | --- | --- | --- |
| 1 | [Work up the suspicion in outpatient care](PlanDefinition-mihub-pd-entry-workflow.html) | V1 (Symptoms or incidental finding) | Access through symptoms or an incidental finding. If the person is not referred to the clinical setting or a lung centre, the care ends. |  | Symptome bei Erstvorstellung<br/>Familienanamnese bösartiger Erkrankungen<br/>Arbeitsanamnese<br/>Berufliche Belastung mit Lungenkarzinogenen<br/>Klinische Erstevaluation<br/>Basislabor bei Erstdiagnostik<br/>Ergebnis der ersten Thorax-Bildgebung<br/>Aktuelle Medikation / Medikationsplan (BMP/eMP)<br/>Überweisung<br/>Zugangsweg in den Lungenkrebs-Pfad |
| 2 | [Perform the lung cancer screening](PlanDefinition-mihub-pd-screening-workflow.html) | V1 (Screening) | Access through early detection. Without a referral to further treatment the screening cycle ends. |  | Strukturierter Befundbericht<br/>Überweisung zur Abklärung |
| 3 | [Perform the diagnostic work-up](PlanDefinition-mihub-pd-diagnostic-workflow.html) | V1 (Confirmed diagnosis), V2 (Yes), V3 (Yes) | Access also with a confirmed diagnosis. Return to this step: from treatment planning if further diagnostics are necessary, and from aftercare if metastases or a recurrence are suspected. | Symptome bei Erstvorstellung<br/>Familienanamnese bösartiger Erkrankungen<br/>Arbeitsanamnese<br/>Berufliche Belastung mit Lungenkarzinogenen<br/>Klinische Erstevaluation<br/>Basislabor bei Erstdiagnostik<br/>Ergebnis der ersten Thorax-Bildgebung<br/>Aktuelle Medikation / Medikationsplan (BMP/eMP)<br/>Überweisung<br/>Strukturierter Befundbericht<br/>Überweisung zur Abklärung | Krebsdiagnose(n)<br/>Komorbiditäten / weitere Diagnosen<br/>TNM-Stadium / UICC-Stadiengruppe<br/>Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)<br/>Ergebnis der Abklärung eines abklärungsbedürftigen Befunds |
| 4 | [Plan the treatment](PlanDefinition-mihub-pd-planning-workflow.html) | V4 (Yes) | Condition: the lung cancer is confirmed. According to the model the diagnosis is communicated in less than one week. | Krebsdiagnose(n)<br/>Komorbiditäten / weitere Diagnosen<br/>TNM-Stadium / UICC-Stadiengruppe<br/>Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie) | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) |
| 5 | [Perform the treatment](PlanDefinition-mihub-pd-treatment-workflow.html) | V6 | Follows the decision for a curative or palliative tumour therapy. | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) | Erfolgte Tumortherapie |
| 6 | Involve supportive and psychosocial care | V6 | Follows the decision for a curative or palliative tumour therapy. In parallel with the treatment. |  | Psychoonkologische Gespräche / Unterstützung |
| 7 | [Include the patient in a clinical study](PlanDefinition-mihub-pd-study-inclusion-workflow.html) | V7 (Yes) | Follows the decision for a curative or palliative tumour therapy. Condition: a clinical study is indicated. |  |  |
| 8 | Perform the rehabilitation | V8 (Yes) | Follows the decision for a curative or palliative tumour therapy. Condition: rehabilitation is indicated. |  | Rehabilitationsmaßnahme (Setting, onkologischer Schwerpunkt) |
| 9 | [Involve palliative care early](PlanDefinition-mihub-pd-palliative-workflow.html) | V9 (Yes) | Follows the decision for a curative or palliative tumour therapy. Condition: the disease is not curable. |  |  |
| 10 | Hold the discharge consultation | 5, 6, 7, 8, 9, V7 (No), V8 (No), V9 (No) |  |  | Strukturierter Nachsorgeplan vorhanden<br/>Entlassbrief / Arztbrief<br/>Nachsorgeintervall<br/>Individuelles Risiko für zerebrale Metastasierung<br/>Kurative Therapiemodalität (Eingangsgröße des Nachsorgeplans)<br/>Erfolgte Tumortherapie<br/>Empfehlungen / weiteres Prozedere für die Hausarztpraxis<br/>Information/Beratung zu Rehabilitation und sozialrechtlichen Ansprüchen |
| 11 | Hold the discharge consultation (best supportive care) | V5 (No tumour-directed therapy (best supportive care)) | Condition: the treatment planning results in no tumour-directed therapy. |  | Entlassbrief / Arztbrief<br/>Empfehlungen / weiteres Prozedere für die Hausarztpraxis |
| 12 | [Perform the aftercare](PlanDefinition-mihub-pd-aftercare-workflow.html) | V10 (Yes) | Condition: the therapy with curative intent is completed. | Strukturierter Nachsorgeplan vorhanden<br/>Entlassbrief / Arztbrief |  |
| 13 | [Perform the palliative care](PlanDefinition-mihub-pd-palliative-workflow.html) | 11, V10 (No) | Condition: no therapy with curative intent is completed, or there is no tumour-directed therapy. |  |  |
{: .grid}

Branchings of the sequence:

| No. | Branching | Selection | Follows | Branches |
| --- | --- | --- | --- | --- |
| V1 | Route of access? | exactly one branch | Start: access to care. | **Symptoms or incidental finding**: go on with 1<br/>**Screening**: go on with 2<br/>**Confirmed diagnosis**: go on with 3 |
| V2 | Referred to the clinical setting or a lung centre? | exactly one branch | 1 | **Yes**: go on with 3<br/>**No**: End of care. |
| V3 | Referral to further treatment? | exactly one branch | 2 | **Yes**: go on with 3<br/>**No**: End: screening cycle ended or no participation. |
| V4 | Lung cancer confirmed? | exactly one branch | 3 | **Yes**: go on with 4<br/>**No**: End: no lung cancer. |
| V5 | Result of the treatment planning? | exactly one branch | 4 | **Curative or palliative tumour therapy**: go on with V6<br/>**No tumour-directed therapy (best supportive care)**: go on with 11<br/>**Further diagnostics necessary**: Return: to the diagnostic work-up. |
| V6 | Parallel branches | all branches at the same time | V5 (Curative or palliative tumour therapy) | go on with 5, 6, V7, V8, V9 |
| V7 | Clinical study indicated? | exactly one branch | V6 | **Yes**: go on with 7<br/>**No**: go on with 10 |
| V8 | Rehabilitation indicated? | exactly one branch | V6 | **Yes**: go on with 8<br/>**No**: go on with 10 |
| V9 | Disease not curable? | exactly one branch | V6 | **Yes**: go on with 9<br/>**No**: go on with 10 |
| V10 | Therapy with curative intent completed? | exactly one branch | 10 | **Yes**: go on with 12<br/>**No**: go on with 13 |
| V11 | Result of the aftercare? | exactly one branch | 12 | **Aftercare completed**: End of care.<br/>**Suspicion of secondary metastases or a recurrence**: Return: to the diagnostic work-up. |
{: .grid}
