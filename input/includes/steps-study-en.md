| No. | Step | Follows | Participant | Condition or remark | Inputs | Outputs |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Request the MASTER analysis |  | Referring physician | Start: a new patient is a candidate. |  | Entlassbrief / Arztbrief |
| 2 | Create the PSN (pseudonym) | 1 | Study nurse / documentation (Dresden team) | At this point the person is not yet included. | Entlassbrief / Arztbrief |  |
| 3 | Check the eligibility for MASTER | 2 | MASTER Dresden |  | Entlassbrief / Arztbrief |  |
| 4 | Report the exclusion to the study nurse and the referring physician | 3 | MASTER Dresden | Condition: the person is not eligible. The sequence ends. |  |  |
| 5 | Arrange the appointment | 3 | Study nurse / documentation (Dresden team) | Condition: the person is eligible. |  |  |
| 6 | Inform about the sequencing and obtain the consent | 5 | MASTER patient | At the arranged appointment, in a talk with a physician of the programme. |  | Familienanamnese bösartiger Erkrankungen |
| 7 | Document the dropout (no consent) | 6 | Study nurse / documentation (Dresden team) | Condition: the person does not consent. The referring physician is informed and the sequence ends. |  |  |
| 8 | Document in Onkostar (consent) | 6 | Study nurse / documentation (Dresden team) | Condition: the consent has been given. In parallel with the blood sample and the filing of the documents. |  |  |
| 9 | Take a blood sample | 6 | Study nurse / documentation (Dresden team) | Condition: the consent has been given. |  |  |
| 10 | Receive the blood sample | 9 | Pathology Dresden |  |  |  |
| 11 | File the documents | 6 | Study nurse / documentation (Dresden team) | Condition: the consent has been given. Then the referring physician is informed. |  |  |
| 12 | Provide the tumour sample | 11 | Study nurse / documentation (Dresden team) | Condition: the material comes from the own hospital. Return to this step: if new material is necessary and the referring physician belongs to the hospital. |  |  |
| 13 | Send to the pathology (Dresden) | 12 | Study nurse / documentation (Dresden team) |  |  |  |
| 14 | Perform the pathological review | 13 | Pathology Dresden |  |  |  |
| 15 | Send the requested materials to MASTER Heidelberg | 11 | Referring physician | Condition: the material comes from outside. Return to this step: after a new biopsy or resection. |  |  |
| 16 | Document in Onkostar (receipt of the material) | 15 | MASTER Heidelberg | Condition: the material comes from outside. In parallel with the dispatch to the pathology. |  |  |
| 17 | Send to the pathology (Heidelberg) | 15 | MASTER Heidelberg | Condition: the material comes from outside. |  |  |
| 18 | Send the information to Dresden | 16, 17 | MASTER Heidelberg | Condition: the tumour cell content is below 20%. |  |  |
| 19 | Send to the laboratory for sample processing | 16, 17 | MASTER Heidelberg | Condition: the tumour cell content is at least 20%. |  |  |
| 20 | Send the feedback to MASTER Dresden | 14 | Pathology Dresden | Condition: the tumour cell content is below 20%. The name in the model contains an e-mail address that is left out here. |  |  |
| 21 | Send the material to the laboratory for sample processing in Heidelberg | 10, 14 | Pathology Dresden | Condition: the tumour cell content is at least 20%. The blood sample goes along. |  |  |
| 22 | Inform the referring physician | 18, 20 | Study nurse / documentation (Dresden team) | Condition: new material is necessary. If the referring physician belongs to the hospital, the sequence returns to the tumour sample. |  |  |
| 23 | Discuss the option of new material | 22 | Referring physician | Condition: the referring physician is external. |  |  |
| 24 | Discuss with the patient | 23 | MASTER patient |  |  |  |
| 25 | Document the dropout (no new tissue) | 24 | Study nurse / documentation (Dresden team) | Condition: new tissue is not possible. The sequence ends. |  |  |
| 26 | Arrange the appointment for a biopsy or resection | 24 | MASTER patient | Condition: new tissue is possible. The sequence returns to the dispatch of the requested materials. |  |  |
| 27 | Record the material in Onkostar | 21 | MASTER Heidelberg |  |  |  |
| 28 | Prepare and send for the sequencing | 19, 27 | MASTER Heidelberg |  |  |  |
| 29 | Document in Onkostar (sequencing) | 28 | MASTER Heidelberg | In parallel with the information of the study nurse. |  |  |
| 30 | Perform the RNA sequencing | 29 | MASTER Heidelberg | In parallel with the whole genome sequencing and the methylation array. |  |  |
| 31 | Perform the whole genome sequencing (WGS) | 29 | MASTER Heidelberg | In parallel with the RNA sequencing and the methylation array. |  |  |
| 32 | Perform the methylation array | 29 | MASTER Heidelberg | In parallel with the RNA sequencing and the whole genome sequencing. |  |  |
| 33 | Hand over the data to the bioinformatics pipeline (OTP) | 30, 31, 32 | MASTER Heidelberg |  |  |  |
| 34 | Analyse the primary tumour with bioinformatics | 33 | MASTER Heidelberg |  |  |  |
| 35 | Document in Onkostar (analysis) | 34 | MASTER Heidelberg | In parallel with the dispatch of the results. |  |  |
| 36 | Send the results to MASTER Dresden by SharePoint | 34 | MASTER Heidelberg |  |  |  |
| 37 | Send the information to the study nurse | 28 | MASTER Heidelberg |  |  |  |
| 38 | Inform the laboratory about the set-up of the drug screening | 37 | Study nurse / documentation (Dresden team) |  |  |  |
| 39 | Perform the drug screening | 38 | Study nurse / documentation (Dresden team) | According to the model it can take longer than the time to the molecular tumour board. The results are therefore optional. |  |  |
| 40 | Transfer the data to GePaDo | 36 | MASTER Dresden | According to the model GePaDo is the software for the evaluation of the findings in human genetics. |  |  |
| 41 | Perform the evaluation in human genetics | 40 | MASTER Dresden |  | Familienanamnese bösartiger Erkrankungen |  |
| 42 | Perform the clinical analysis | 36 | MASTER Dresden | In parallel with the evaluation in human genetics. |  |  |
| 43 | Schedule the patient for the MTB | 36 | Study nurse / documentation (Dresden team) | MTB stands for molecular tumour board. |  |  |
| 44 | Inform the referring physician about the MTB and ask for updated patient information | 43 | Study nurse / documentation (Dresden team) |  |  |  |
| 45 | Collect and send updated patient information (if available) | 44 | Referring physician | Condition: there is new information about the person. |  | Entlassbrief / Arztbrief<br/>Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie) |
| 46 | Document the updates in Onkostar | 45 | Study nurse / documentation (Dresden team) |  | Entlassbrief / Arztbrief<br/>Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie) |  |
| 47 | Discuss the case in the MTB | 39, 41, 42 | MASTER Dresden | At the date of the molecular tumour board. |  |  |
| 48 | Take part in the MTB meeting | 44 | Referring physician | At the date of the molecular tumour board. |  |  |
| 49 | Prepare the therapy recommendation | 47 | MASTER Dresden | In parallel with the recommendation in human genetics. |  | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) |
| 50 | Prepare the recommendation in human genetics | 47 | MASTER Dresden | In parallel with the therapy recommendation. |  |  |
| 51 | Write the letter with the MTB recommendation | 49, 50 | MASTER Dresden |  | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) |  |
| 52 | Call the treating physician | 51 | MASTER Dresden | Condition: the case is urgent. |  |  |
| 53 | Document in Onkostar (recommendation) | 51 | Study nurse / documentation (Dresden team) |  |  |  |
| 54 | Send the letter with the MTB recommendation | 53 | Study nurse / documentation (Dresden team) |  | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) |  |
| 55 | Consult with the treating physician | 48, 54 | MASTER patient | The letter with the recommendation is available. |  |  |
| 56 | Decide on the further course of the therapy | 55 | MASTER patient |  | Tumorboardbeschluss (inkl. Therapiebarkeit und Therapieplanung) \* |  |
| 57 | Submit the application to the MDK | 56 | Referring physician | Condition: an application to the MDK is necessary. The sequence waits for the final decision. |  |  |
| 58 | Support the writing of the application to the MDK | 51, 52, 56 | MASTER Dresden | Condition: the support by the NCT is necessary. |  |  |
| 59 | Implement the therapy | 56, 57, 58 | Referring physician | In parallel with the questionnaire and the follow-up documents. The follow-up ends 24 months after the molecular tumour board. |  |  |
| 60 | Fill in the questionnaire on the quality of life | 56, 57, 58 | MASTER patient | 3, 6, 12 and 24 months after the molecular tumour board or whenever the person wants to send it. |  |  |
| 61 | Send the follow-up documents | 56, 57, 58 | Referring physician | 3, 6, 12 and 24 months after the molecular tumour board. |  |  |
| 62 | Document the follow-up at regular intervals | 60, 61 | Study nurse / documentation (Dresden team) |  |  |  |
| 63 | Identify the therapies implemented as recommended | 62 | Study nurse / documentation (Dresden team) |  |  |  |
| 64 | Inform the physician about the implemented therapy | 63 | Study nurse / documentation (Dresden team) |  |  |  |
| 65 | Assess the response | 64 | MASTER Dresden |  |  |  |
| 66 | Analyse the genomic and clinical data | 65 | MASTER Dresden | In parallel with the assessment of the benefit. |  |  |
| 67 | Assess the benefit | 65 | MASTER Dresden | In parallel with the analysis of the data. |  |  |
{: .grid}

\* Proposal from the order of the steps. Neither the catalogue nor the BPMN model names the data element at this place.
