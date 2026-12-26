| No. | Step | Follows | Participant | Condition or remark | Inputs | Outputs |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | [Request documents from the general practice](ActivityDefinition-mihub-ad-planning-request-documents.html) | V1 (Yes) | Hospital or centre | Condition: additional documents are needed. |  |  |
| 2 | [Send the documents (to the hospital or centre)](ActivityDefinition-mihub-ad-planning-send-documents.html) | 1 | General practice | Condition: the hospital or centre has requested documents. |  |  |
| 3 | [Assess the comorbidities clinically](ActivityDefinition-mihub-ad-planning-assess-comorbidities.html) | 1, 2, V1 (No) | Hospital or centre | The model names an ECG and, if necessary, a basic geriatric assessment, echocardiography and ultrasound of the carotid arteries. |  | Komorbiditäten / weitere Diagnosen |
| 4 | [Work up and treat the comorbidities](ActivityDefinition-mihub-ad-planning-treat-comorbidities.html) | V2 (Yes) | Hospital or centre | Condition: there are comorbidities. | Komorbiditäten / weitere Diagnosen \* |  |
| 5 | [Assess the risk of the resection](ActivityDefinition-mihub-ad-planning-assess-resection-risk.html) | 4 | Hospital or centre | Condition: there are comorbidities. With a high risk the tumour board follows directly, otherwise the lung function diagnostics. | Komorbiditäten / weitere Diagnosen \* |  |
| 6 | [Arrange the appointment(s)](ActivityDefinition-mihub-ad-planning-arrange-appointments.html) |  | Patient | Start: the person has a diagnosis. |  |  |
| 7 | [Attend the examination of the comorbidities](ActivityDefinition-mihub-ad-planning-attend-comorbidity-examination.html) | 6 | Patient |  |  |  |
| 8 | [Treatment of the comorbidities](ActivityDefinition-mihub-ad-planning-comorbidity-treatment.html) | V4 (Yes) | Patient | Condition: a treatment of the comorbidities is necessary. |  |  |
| 9 | [Arrange the appointment(s) for the lung function diagnostics](ActivityDefinition-mihub-ad-planning-arrange-lung-function.html) | V5 (Yes) | Patient | Condition: lung function diagnostics are necessary. |  |  |
| 10 | [Attend the lung function diagnostics](ActivityDefinition-mihub-ad-planning-attend-lung-function.html) | 9 | Patient | Condition: lung function diagnostics are necessary. |  |  |
| 11 | [Perform the lung function diagnostics](ActivityDefinition-mihub-ad-planning-lung-function.html) | V2 (No), V3 (No), message from 10 | Hospital or centre | Condition: there are no comorbidities, or the risk of the resection is not high. The model names spirometry and the CO transfer factor and, if necessary, further methods. |  |  |
| 12 | [Tumour board](ActivityDefinition-mihub-ad-planning-tumour-board.html) | 11, V3 (Yes) | Hospital or centre | According to the model pneumology, thoracic surgery, oncology and radiotherapy take part. | Krebsdiagnose(n)<br/>TNM-Stadium / UICC-Stadiengruppe<br/>Komorbiditäten / weitere Diagnosen | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)<br/>Therapieintention<br/>Kuratives Potenzial bei Rezidiv / Zweitkarzinom |
| 13 | [Molecular tumour board](ActivityDefinition-mihub-ad-planning-molecular-tumour-board.html) | V7 (Yes) | Hospital or centre | Condition: there are metastases. |  | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) |
| 14 | [Patient consultation (diagnosis)](ActivityDefinition-mihub-ad-planning-patient-consultation.html) | V7 (No), V8 (No) | Hospital or centre | Condition: no further diagnostics are necessary. Otherwise the sequence goes back to the diagnostic work-up. The model puts a question mark after “diagnosis”. | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung)<br/>Aktuelle Medikation / Medikationsplan (BMP/eMP)<br/>Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)<br/>Entlassbrief / Arztbrief |  |
| 15 | [Talk to the general practice](ActivityDefinition-mihub-ad-planning-discuss-with-practice.html) | V6 (Consultation on the diagnosis and the options for the treatment) | Patient | The content is the diagnosis and the options for the treatment. |  | Zielsetzungen und Wünsche der Patient:in |
| 16 | [Make the treatment decision](ActivityDefinition-mihub-ad-planning-treatment-decision.html) | 15 | Patient |  | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) \* |  |
| 17 | [Document the decision of the patient](ActivityDefinition-mihub-ad-planning-document-decision.html) | 14, 16 | Hospital or centre |  |  |  |
| 18 | [Issue the referral](ActivityDefinition-mihub-ad-planning-issue-referral.html) | 17 | Hospital or centre | Then the sequence passes to the treatment. |  | Überweisung |
{: .grid}

\* Proposal from the order of the steps. Neither the catalogue nor the BPMN model names the data element at this place.

Branchings of the sequence:

| No. | Branching | Selection | Follows | Participant | Branches |
| --- | --- | --- | --- | --- | --- |
| V1 | Additional documents from the general practice needed? | exactly one branch | Start: the person is clinically stable. | Hospital or centre | **Yes**: go on with 1<br/>**No**: go on with 3 |
| V2 | Comorbidities present? | exactly one branch | 3 | Hospital or centre | **Yes**: go on with 4<br/>**No**: go on with 11 |
| V3 | High risk? | exactly one branch | 5 | Hospital or centre | **Yes**: go on with 12<br/>**No**: go on with 11 |
| V4 | Treatment of the comorbidities necessary? | exactly one branch | 7 | Patient | **Yes**: go on with 8<br/>**No**: go on with V5 |
| V5 | Lung function diagnostics necessary? | exactly one branch | 8, V4 (No) | Patient | **Yes**: go on with 9<br/>**No**: go on with V6 |
| V6 | Wait for one of several events | exactly one branch, by the first event | 10, V5 (No) | Patient | **Consultation on the diagnosis and the options for the treatment** (from 14): go on with 15<br/>**Message on further diagnostics received** (from V8 (Yes)): End: return to the diagnostic phase. |
| V7 | Metastases present? | exactly one branch | 12 | Hospital or centre | **Yes**: go on with 13<br/>**No**: go on with 14 |
| V8 | Further diagnostics necessary? | exactly one branch | 13 | Hospital or centre | **Yes**: End: return to the diagnostic phase. Go on with V6 (Message on further diagnostics received)<br/>**No**: go on with 14 |
{: .grid}
