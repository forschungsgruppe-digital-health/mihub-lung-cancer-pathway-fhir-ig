> This page belongs to the [CPG preview](cpg.html). The assignment of the data elements to the steps is provisional and not reviewed.
{: .ig-highlight .ig-highlight-grey}

### Where the information comes from

Steps and order come from the [BPMN models](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/tree/v0.7.0-rc.3/models) v0.7.0-rc.3. Inputs and outputs are only data elements of the [logical models](logical-models.html), which is the [catalogue](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-data-elements/tree/v0.3.0-rc.1) v0.3.0-rc.1. A data object of the model without a data element is missing in the artifact and listed below as a gap.

The assignment follows the columns trigger, role and data flow of the catalogue. The type of every input and output is the first FHIR resource that the catalogue names for the element. **Bold** marks what the catalogue holds as a reference to a document or a resource of its own. The labels of the elements are in German only, so the tables show their names.

### Screening

The [sequence of the screening](PlanDefinition-mihub-pd-screening-workflow.html) contains all 27 steps of the model. Every step points to its activity. The model holds the joint assessment twice, once per reader. Here it appears once.

| Step | Actor | Inputs | Outputs |
| --- | --- | --- | --- |
| [Ask the insured person to consider lung cancer screening](ActivityDefinition-mihub-ad-screening-invite.html) | Occupational medicine, general practice, internal medicine |  | **`screeningInvitation`** |
| [Contact the medical practice](ActivityDefinition-mihub-ad-screening-contact-practice.html) | Insured person | **`screeningInvitation`** |  |
| [Check the conditions for participation (section 2)](ActivityDefinition-mihub-ad-screening-eligibility.html) | Occupational medicine, general practice, internal medicine |  | `smokingStatusScreening`<br/>`cigaretteConsumptionPeriod`<br/>`cigarettesPerDayInPeriod`<br/>`smokingInterruptionPeriod`<br/>`creditableSmokingDurationYears`<br/>`packYearsCalculated`<br/>`otherTobaccoNicotineProductUse`<br/>`medicalSuitabilityProfile`<br/>`symptomAndLungCancerCareStatus`<br/>`lastQualifyingChestCtDate`<br/>`eligibilityCheckResult`<br/>`screeningEpisode` |
| [Information consultation (section 2 (1) no. 4)](ActivityDefinition-mihub-ad-screening-counselling.html) | Occupational medicine, general practice, internal medicine | **`decisionAidResponse`** | `screeningInformationConsultation`<br/>`patientInformationLeafletProvided`<br/>`participationDecision`<br/>**`screeningDataUseConsent`** |
| [Inform about a smoking cessation programme](ActivityDefinition-mihub-ad-screening-smoking-cessation.html) | Occupational medicine, general practice, internal medicine | `smokingStatusScreening`<br/>`otherTobaccoNicotineProductUse` | `tobaccoCessationOfferScreening` |
| [Obtain consent to the transmission of the findings](ActivityDefinition-mihub-ad-screening-result-consent.html) | Occupational medicine, general practice, internal medicine |  | `resultTransmissionConsentReferrer` |
| [Write the report (section 2 (1) no. 3)](ActivityDefinition-mihub-ad-screening-report.html) | Occupational medicine, general practice, internal medicine | `cigaretteConsumptionPeriod`<br/>`cigarettesPerDayInPeriod`<br/>`creditableSmokingDurationYears`<br/>`packYearsCalculated`<br/>`medicalSuitabilityProfile` | **`eligibilityReport`** |
| [Issue the referral](ActivityDefinition-mihub-ad-screening-referral.html) | Occupational medicine, general practice, internal medicine | `eligibilityCheckResult`<br/>`participationDecision` | **`ldctReferral`** |
| [Transmit the referral and the report](ActivityDefinition-mihub-ad-screening-transmit.html) | Occupational medicine, general practice, internal medicine | **`ldctReferral`**<br/>**`eligibilityReport`** |  |
| [Present the referral to radiology](ActivityDefinition-mihub-ad-screening-present-referral.html) | Insured person | **`ldctReferral`** |  |
| [Read the report and check the eligibility](ActivityDefinition-mihub-ad-screening-check-report.html) | Radiology, first reader | **`eligibilityReport`**<br/>`creditableSmokingDurationYears`<br/>`packYearsCalculated`<br/>`medicalSuitabilityProfile`<br/>`symptomAndLungCancerCareStatus`<br/>`lastQualifyingChestCtDate` | `eligibilityCheckResult` |
| [Establish the justifying indication and check prior examinations (sections 3 and 4 (2))](ActivityDefinition-mihub-ad-screening-indication.html) | Radiology, first reader | `eligibilityCheckResult` | `justifyingIndication`<br/>`screeningExaminationType`<br/>`priorScreeningImagesAvailability` |
| [Inform about the low-dose CT](ActivityDefinition-mihub-ad-screening-ct-consent.html) | Radiology, first reader |  | `ldctInformedConsent` |
| [Perform the low-dose CT (sections 4 and 5)](ActivityDefinition-mihub-ad-screening-ldct.html) | Radiology, first reader | `justifyingIndication`<br/>`ldctInformedConsent`<br/>`screeningExaminationType` | `ldctExamination`<br/>`ctdiVol` |
| [First reading without CAD software (section 5 (1))](ActivityDefinition-mihub-ad-screening-first-reading.html) | Radiology, first reader | `ldctExamination`<br/>`priorScreeningImagesAvailability` | **`screeningReadingEvent`**<br/>**`pulmonaryNoduleFinding`**<br/>`noduleSizeMeasurement`<br/>`noduleVolumeDoublingTime`<br/>`noduleMalignancyProbability`<br/>`coronaryArteryCalcification`<br/>`emphysemaSeverity`<br/>`incidentalFinding` |
| [First reading with CAD software (section 5 (1))](ActivityDefinition-mihub-ad-screening-first-reading-cad.html) | Radiology, first reader | `ldctExamination` | **`cadAnalysisReport`**<br/>`lungRadsCategory`<br/>`readerAssessmentCategory` |
| [Order the second reading (section 5 (2))](ActivityDefinition-mihub-ad-screening-order-second-reading.html) | Radiology, first reader | `readerAssessmentCategory` | **`secondReadingRequest`** |
| [Second reading without CAD (section 5 (2))](ActivityDefinition-mihub-ad-screening-second-reading.html) | Radiology, second reader | **`secondReadingRequest`**<br/>`ldctExamination` | **`screeningReadingEvent`**<br/>**`pulmonaryNoduleFinding`**<br/>`noduleSizeMeasurement`<br/>`noduleVolumeDoublingTime`<br/>`noduleMalignancyProbability`<br/>`incidentalFinding` |
| [Second reading with CAD software (section 5 (2))](ActivityDefinition-mihub-ad-screening-second-reading-cad.html) | Radiology, second reader | `ldctExamination` | **`cadAnalysisReport`**<br/>`lungRadsCategory`<br/>`readerAssessmentCategory` |
| [Joint assessment (section 5 (3))](ActivityDefinition-mihub-ad-screening-joint-assessment.html) | Radiology, first and second reader | `readerAssessmentCategory` | `lungRadsCategory`<br/>`screeningResultCategory` |
| [Recommend the (time of the) next examination (section 5 (3))](ActivityDefinition-mihub-ad-screening-recommend-interval.html) | Radiology, second reader | `screeningResultCategory` | `recommendedManagement`<br/>`recommendedControlInterval` |
| [Initiate the clinical work-up](ActivityDefinition-mihub-ad-screening-initiate-workup.html) | Radiology, second reader | `screeningResultCategory` | `recommendedManagement`<br/>`abnormalResultDiscussion`<br/>**`clarificationReferral`** |
| [Collect and document quality data (section 7)](ActivityDefinition-mihub-ad-screening-quality-data.html) | Radiology, first reader |  |  |
| [Transmit the feedback](ActivityDefinition-mihub-ad-screening-send-feedback.html) | Radiology, first reader | **`structuredScreeningReport`**<br/>`resultTransmissionConsentReferrer` | `resultCommunicationToPatient` |
| [Discuss the feedback with the insured person](ActivityDefinition-mihub-ad-screening-discuss-result.html) | Occupational medicine, general practice, internal medicine | **`structuredScreeningReport`** |  |
| [Discuss the report and decide](ActivityDefinition-mihub-ad-screening-discuss-report.html) | Insured person | **`structuredScreeningReport`** |  |
| [Document the appointment and the result](ActivityDefinition-mihub-ad-screening-document.html) | Occupational medicine, general practice, internal medicine |  |  |
{: .grid}

### Overarching pathway

The [sequence of the patient pathway](PlanDefinition-mihub-pd-pathway-lung-cancer-workflow.html) has 13 steps. The table shows the 9 steps with data elements.

| Step | Inputs | Outputs |
| --- | --- | --- |
| Clarify the suspicion in outpatient care |  | `presentingSymptom`<br/>`familyHistoryOfCancer`<br/>`occupationalHistory`<br/>`occupationalCarcinogenExposure`<br/>`initialClinicalEvaluation`<br/>`baselineLaboratoryPanel`<br/>`initialChestImagingFinding`<br/>**`currentMedicationPlan`**<br/>**`referralOrder`** |
| Perform lung cancer screening |  | **`clarificationReferral`**<br/>**`structuredScreeningReport`** |
| Perform diagnostics | `presentingSymptom`<br/>`familyHistoryOfCancer`<br/>`occupationalHistory`<br/>`occupationalCarcinogenExposure`<br/>`initialClinicalEvaluation`<br/>`baselineLaboratoryPanel`<br/>`initialChestImagingFinding`<br/>**`currentMedicationPlan`**<br/>**`referralOrder`**<br/>**`clarificationReferral`**<br/>**`structuredScreeningReport`** | `cancerDiagnosis`<br/>`comorbidity`<br/>`tnmStage`<br/>**`diagnosticReportDocument`** |
| Plan the treatment | `cancerDiagnosis`<br/>`comorbidity`<br/>`tnmStage`<br/>**`diagnosticReportDocument`** | `tumorBoardDecision` |
| Perform the treatment | `tumorBoardDecision` |  |
| Hold the discharge conversation |  | `structuredFollowUpPlan`<br/>**`dischargeOrVisitReport`** |
| Hold the discharge conversation without tumour-directed therapy |  | **`dischargeOrVisitReport`** |
| Perform the aftercare | `structuredFollowUpPlan`<br/>**`dischargeOrVisitReport`** | **`survivorshipCarePlan`** |
| Perform palliative care |  | **`treatmentDecisionDocumentation`** |
{: .grid}

The catalogue has no phase for diagnostics and treatment planning. These elements come from the phase of primary care and describe what the general practice receives.

### Gaps between model and catalogue

| Data object or step in the BPMN model | State in the catalogue |
| --- | --- |
| Treatment plan | no data element. The input of the treatment is the tumour board decision instead, which contains the planned treatment |
| Structured care plan | no data element. Supportive care and palliative care have no input for this reason |
| Recommendations of the molecular tumour board | no data element |
| Patient information material of the treatment planning | no data element |
| Aftercare plan | only the information whether a plan exists, not the plan itself |
| Report (diagnosis, course, secondary diagnosis, TNM status) | no data element for the course |
| Images of the screening | no data element for the images. The input of the reading is the examination with its time |
| Feedback of radiology in the screening | data element exists (`structuredScreeningReport`), but no step of the model creates it |
| Document the appointment and the result, collect quality data (section 7) | no data element with this trigger |

Conversely, four data elements of the screening have no step in the model: `screeningCaseConference`, `invasiveWorkupProcedure`, `workupOutcome` and `participantExperienceFeedback`.
