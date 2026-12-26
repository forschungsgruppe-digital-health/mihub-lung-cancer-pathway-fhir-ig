// Module entry: workflow of the sub-pathway and one activity per step.
// Steps, branchings, participants and order come from the BPMN model
// lung-cancer-initial-entry-pathway, v0.7.0-rc.3 (CC BY-SA 4.0). Message flows
// between the participants count as order. Inputs and outputs are data
// elements of the catalogue. mappings/catalogue-steps.csv holds its references
// to the model, mappings/step-data-elements.csv the basis of all other entries.
// The direction is a proposal of the AI, see docs/analysis/A4-inputs-and-outputs.md.
// scripts/step-sources.mjs writes the lines with the guidelines and regulations.
// No clinical review yet.

Instance: mihub-pd-entry-workflow
InstanceOf: MiHUB_PR_Pathway_WorkflowDefinition
Usage: #definition
Title: "Ablauf des Einstiegs"
Description: "Ablauf des Teilpfads Einstieg von den ersten Symptomen oder dem Zufallsbefund bis zur Überweisung oder zum Abschluss der Abklärung."
* insert PlanMetadata(mihub-pd-entry-workflow, MiHUB_PD_Entry_Workflow, [["Ablauf des Einstiegs"]], [["Sequence of the initial entry"]], [["Ablauf des Teilpfads Einstieg von den ersten Symptomen oder dem Zufallsbefund bis zur Überweisung oder zum Abschluss der Abklärung."]], [["Sequence of the sub-pathway initial entry from the first symptoms or the incidental finding to the referral or the end of the work-up."]])
* type = http://terminology.hl7.org/CodeSystem/plan-definition-type#workflow-definition
* insert BpmnModel(lung-cancer-initial-entry-pathway)
* insert Branching(emergency, exactly-one, [["Notfall / akute Beschwerden?"]], [["Emergency or acute complaints?"]])
* insert Note([["Beginn: Die Person bemerkt Symptome."]], [["Start: the person notices symptoms."]])
* insert BpmnGateway(lung-cancer-initial-entry-pathway, Gateway_1cs9nvr)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert StartEvent(Event_064dlw4)
* insert Branch(emergency-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(emergency-department)
* insert Branch(emergency-no, [["Nein"]], [["No"]])
* insert BranchBefore(contact-practice)
* insert Step(contact-practice, [["Hausärztliche Praxis kontaktieren"]], [["Contact the general practice"]])
* insert Note([["Bedingung: kein Notfall und keine akuten Beschwerden."]], [["Condition: no emergency and no acute complaints."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_0sa0zjr)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(history-examination)
* insert Before(present-referral)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-contact-practice"
* insert Step(emergency-department, [["Notaufnahme aufsuchen"]], [["Go to the emergency department"]])
* insert Note([["Bedingung: Notfall oder akute Beschwerden. Die Versorgung im Krankenhaus gehört nicht zu diesem Teilpfad."]], [["Condition: emergency or acute complaints. The care in the hospital is not part of this sub-pathway."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_1j86qnm)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(treatment-wanted)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-emergency-department"
* insert Step(history-examination, [["Anamnese & körperl. Untersuchung durchführen"]], [["Take the history and perform the physical examination"]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_1p2a6bi)
* insert SourceS3Lung([[Empfehlung 6.1]])
* insert SourceS3Lung([[Empfehlung 3.1]])
* insert ProposedSource
* insert Actor(practitioner, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])
* insert Before(basic-laboratory)
* insert DataOutput(Entry, pathwayEntryRoute, Observation, [["Zugangsweg in den Lungenkrebs-Pfad"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_Route)
* insert DataOutput(Entry, presentingSymptom, Observation, [["Symptome bei Erstvorstellung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_PresentingSymptom)
* insert DataOutput(Entry, initialClinicalEvaluation, Observation, [["Klinische Erstevaluation"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_ClinicalEvaluation)
* insert DataOutput(Entry, ecogPerformanceStatusInitialEntry, Observation, [["ECOG-Status bei erstem Verdacht"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_EcogStatus)
* insert DataOutput(Screening, packYearsCalculated, Observation, [["Packungsjahre"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Smoking_PackYears)
* insert DataOutput(Entry, familyHistoryOfCancer, FamilyMemberHistory, [["Familienanamnese bösartiger Erkrankungen"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_FamilyMemberCancer)
* insert DataOutput(Entry, familyHistoryOfCancer, Observation, [["Familienanamnese bösartiger Erkrankungen"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_FamilyHistory)
* insert DataOutput(Entry, occupationalHistory, Observation, [["Arbeitsanamnese"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_OccupationalHistory)
* insert DataOutput(Entry, occupationalCarcinogenExposure, Observation, [["Berufliche Belastung mit Lungenkarzinogenen"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_CarcinogenExposure)
* insert DataOutput(PrimaryCare, historyTakingPrimaryCare, Observation, [["Hausärztliche Anamnese"]])
* insert DataOutput(Aftercare, smokingStatus, Observation, [["Rauchstatus"]])
* insert DataOutput(PrimaryCare, bodyMassIndex, Observation, [["Body-Mass-Index (BMI)"]])
* insert DataOutput(PrimaryCare, comorbidity, Condition, [["Komorbiditäten / weitere Diagnosen"]])
* insert DataOutput(PrimaryCare, riskFactorAndAlert, AllergyIntolerance, [["Risikofaktoren / Warnhinweise"]])
* insert DataOutput(PrimaryCare, immunizationStatus, Immunization, [["Impfstatus"]])
* insert DataOutput(PrimaryCare, mentalHealthStatus, Observation, [["Mentale und psychische Situation"]])
* insert DataOutput(PrimaryCare, socialSituation, Observation, [["Soziale Situation"]])
* insert DataOutput(PrimaryCare, ongoingSupportiveServices, ServiceRequest, [["Laufende Therapien und Anbindungen (Physio, Ergo, Pflegedienst, SAPV …)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-history-examination"
* insert Step(basic-laboratory, [["Basislabor veranlassen"]], [["Order the basic laboratory tests"]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_0k0i0gr)
* insert SourceS3Lung([[Kapitel 6.2]])
* insert Actor(practitioner, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])
* insert Before(order-chest-xray)
* insert DataOutput(Entry, baselineLaboratoryPanel, DiagnosticReport, [["Basislabor bei Erstdiagnostik"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_LaboratoryReport)
* insert DataOutput(PrimaryCare, laboratoryResultsReport, DiagnosticReport, [["Laborbefund (inkl. Auffälligkeiten)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-basic-laboratory"
* insert Step(order-chest-xray, [["Röntgen-Thorax veranlassen"]], [["Order the chest X-ray"]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_0wyhje1)
* insert SourceS3Lung([[Empfehlung 6.3]])
* insert Actor(practitioner, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])
* insert Before(present-referral)
* insert Before(discuss-findings)
* insert DataOutput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* insert DataRequest(output, Entry, chestXRayInitialEntry, [["Röntgen-Thorax in zwei Ebenen bei erstem Verdacht"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-order-chest-xray"
* insert Step(present-referral, [["Überweisung in der Radiologie vorlegen"]], [["Present the referral to radiology"]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_1ttprm0)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Before(indication)
* insert Before(wait-for-practice)
* insert DataInput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-present-referral"
* insert Step(indication, [["Rechtfertigende Indikation (§83 StrlSchG) stellen"]], [["Establish the justifying indication (section 83 of the Radiation Protection Act)"]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_1xo270x)
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(chest-xray)
* insert DataInput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-indication"
* insert Step(chest-xray, [["Röntgen Thorax durchführen"]], [["Perform the chest X-ray"]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_1sb446l)
* insert SourceS3Lung([[Empfehlung 6.3]])
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(report-xray)
* insert DataOutput(Entry, chestXRayInitialEntry, Procedure, [["Röntgen-Thorax in zwei Ebenen bei erstem Verdacht"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-chest-xray"
* insert Step(report-xray, [["Befund erstellen"]], [["Write the report"]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_05a73d3)
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(xray-abnormal)
* insert DataOutput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* insert DataOutput(PrimaryCare, diagnosticReportDocument, DocumentReference, [["Befundbericht Diagnostik (Bildgebung, Endoskopie, Biopsie)"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-report-xray"
* insert Branching(xray-abnormal, exactly-one, [["Auffälliger Befund?"]], [["Abnormal finding?"]])
* insert BpmnGateway(lung-cancer-initial-entry-pathway, Gateway_00o6f2o)
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Branch(xray-abnormal-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(ct-thorax)
* insert Branch(xray-abnormal-no, [["Nein"]], [["No"]])
* insert BranchBefore(normal-xray)
* insert Step(normal-xray, [["Rückmeldung „unauffällig“ an Hausarzt übermitteln (Röntgen)"]], [["Send the feedback “no abnormality” to the general practitioner (X-ray)"]])
* insert Note([["Bedingung: Der Röntgenbefund ist nicht auffällig."]], [["Condition: the X-ray shows no abnormality."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_1vxu103)
* insert SourceS3Lung([[Kapitel 6.1.2 und 6.3.1]])
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(discuss-findings)
* insert DataInput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-normal-xray"
* insert Step(ct-thorax, [["CT durchführen Thorax + Oberbauch (EK 6.4)"]], [["Perform the CT of chest and upper abdomen (expert consensus 6.4)"]])
* insert Note([["Bedingung: Der Röntgenbefund ist auffällig."]], [["Condition: the X-ray shows an abnormality."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_11tz00x)
* insert SourceS3Lung([[Empfehlung 6.4]])
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(nodule-present)
* insert DataInput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* insert DataOutput(Entry, ctThoraxInitialEntry, Procedure, [["CT des Thorax bei erstem Verdacht"]])
* insert DataOutput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* insert DataOutput(PrimaryCare, tumorLocalisation, Condition, [["Tumorlokalisation"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-ct-thorax"
* insert Branching(nodule-present, exactly-one, [["Rundherd vorhanden?"]], [["Nodule present?"]])
* insert BpmnGateway(lung-cancer-initial-entry-pathway, Gateway_03tc0de)
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Branch(nodule-present-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(assess-nodule)
* insert Branch(nodule-present-no, [["Nein"]], [["No"]])
* insert BranchBefore(normal-ct)
* insert Step(normal-ct, [["Rückmeldung „unauffällig“ an Hausarzt übermitteln (CT)"]], [["Send the feedback “no abnormality” to the general practitioner (CT)"]])
* insert Note([["Bedingung: Die CT zeigt keinen Rundherd."]], [["Condition: the CT shows no nodule."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_0f6eqtv)
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(discuss-findings)
* insert DataInput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-normal-ct"
* insert Step(present-incidental-finding, [["Zufallsbefund beim Hausarzt vorstellen"]], [["Present the incidental finding to the general practitioner"]])
* insert Note([["Beginn: Die Person erhält einen Zufallsbefund."]], [["Start: the person receives an incidental finding."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_176a627)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert StartEvent(Event_1lj2wra)
* insert Before(wait-for-practice)
* insert Before(order-nodule-workup)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-present-incidental-finding"
* insert Branching(wait-for-practice, exactly-one, [["Warten auf eines von mehreren Ereignissen"]], [["Wait for one of several events"]])
* insert BpmnGateway(lung-cancer-initial-entry-pathway, Gateway_11xnbu6)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Branch(wait-for-practice-referral, [["Überweisung / Empfehlung erhalten"]], [["Referral / recommendation received"]])
* insert BranchEvent(Event_0asx17v)
* insert BranchBefore(treatment-wanted)
* insert Branch(wait-for-practice-feedback, [["Rückmeldung erhalten"]], [["Feedback received"]])
* insert BranchNote([["Ende: Abklärung abgeschlossen / Versorgung zu Hause (ggf. palliativ)."]], [["End: work-up completed / care at home (palliative if necessary)."]])
* insert BranchEvent(Event_0ymh30y)
* insert Branching(treatment-wanted, exactly-one, [["Pat. wünscht weitere Behandlung?"]], [["Patient wants further treatment?"]])
* insert BpmnGateway(lung-cancer-initial-entry-pathway, Gateway_13kpg07)
* insert Actor(patient, [[Patient:in]], [[Patient]])
* insert Branch(treatment-wanted-yes, [["Ja"]], [["Yes"]])
* insert BranchNote([["Ende: ins klinische Setting / Lungenzentrum verwiesen."]], [["End: referred to the clinical setting or a lung centre."]])
* insert Branch(treatment-wanted-no, [["Nein"]], [["No"]])
* insert BranchNote([["Ende: Abklärung abgeschlossen / Versorgung zu Hause (ggf. palliativ)."]], [["End: work-up completed / care at home (palliative if necessary)."]])
* insert Step(order-nodule-workup, [["Abklärung des Rundherds veranlassen"]], [["Order the work-up of the nodule"]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_1ty9itk)
* insert Actor(practitioner, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])
* insert Before(assess-nodule)
* insert Before(discuss-findings)
* insert DataOutput(Entry, pathwayEntryRoute, Observation, [["Zugangsweg in den Lungenkrebs-Pfad"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_Route)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-order-nodule-workup"
* insert Step(assess-nodule, [["Lungenrundherd bewerten"]], [["Assess the pulmonary nodule"]])
* insert Note([["Bedingung: Ein Rundherd ist vorhanden, in der CT oder als Zufallsbefund bei einer Bildgebung aus anderer Indikation."]], [["Condition: a nodule is present, in the CT or as an incidental finding of imaging for another indication."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_1snw1y2)
* insert SourceS3Lung([[Empfehlungen 6.28 bis 6.30]])
* insert SourceS3Lung([[Empfehlung 6.38]])
* insert ProposedSource
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(discuss-nodule)
* insert DataInput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* insert DataOutput(Screening, pulmonaryNoduleFinding, Observation, [["Lungenrundherd (Einzelbefund)"]])
* insert DataOutput(Screening, noduleMalignancyProbability, Observation, [["Malignitätswahrscheinlichkeit des Rundherds"]])
* insert DataOutput(Screening, noduleSizeMeasurement, Observation, [["Rundherdgröße"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-assess-nodule"
* insert Step(discuss-nodule, [["Befund mit Pat. besprechen"]], [["Discuss the finding with the patient"]])
* insert Note([["Erlaubt der Allgemeinzustand keine Abklärung, wünscht die Person keine oder ist der Rundherd kleiner als 5 mm, folgt die Besprechung in der Praxis."]], [["If the general condition does not allow a work-up, if the person does not want one or if the nodule is smaller than 5 mm, the discussion in the practice follows."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_0067ntm)
* insert SourceS3Lung([[Empfehlung 6.31]])
* insert SourceS3Lung([[Empfehlung 6.32]])
* insert ProposedSource
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(workup-possible)
* insert DataInput(Screening, pulmonaryNoduleFinding, Observation, [["Lungenrundherd (Einzelbefund)"]])
* insert DataInput(Screening, noduleMalignancyProbability, Observation, [["Malignitätswahrscheinlichkeit des Rundherds"]])
* insert DataOutput(Entry, initialEntryOutcome, Observation, [["Ergebnis der ambulanten Verdachtsabklärung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_Outcome)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-discuss-nodule"
* insert Branching(workup-possible, exactly-one, [["Allgemeinzustand erlaubt Abklärung (EK 6.31) / Patient wünscht weitere Abklärung?"]], [["General condition allows a work-up (expert consensus 6.31) / patient wants a further work-up?"]])
* insert BpmnGateway(lung-cancer-initial-entry-pathway, Gateway_157abif)
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Branch(workup-possible-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(nodule-size)
* insert Branch(workup-possible-no, [["Nein"]], [["No"]])
* insert BranchNote([["Ende: „Keine Diagnostik AZ-bedingt“ gesendet / Patient lehnt Abklärung ab."]], [["End: “no diagnostics because of the general condition” sent / patient declines the work-up."]])
* insert BranchBefore(discuss-findings)
* insert Branching(nodule-size, exactly-one, [["Rundherdgröße / Risiko?"]], [["Size of the nodule / risk?"]])
* insert BpmnGateway(lung-cancer-initial-entry-pathway, Gateway_1volm8e)
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Branch(nodule-size-below-5-mm, [["unter 5 mm"]], [["below 5 mm"]])
* insert BranchNote([["Ende: „Abklärung nicht erforderlich“ gesendet."]], [["End: “work-up not necessary” sent."]])
* insert BranchBefore(discuss-findings)
* insert Branch(nodule-size-5-to-8-mm, [["5-8 mm"]], [["5 to 8 mm"]])
* insert BranchBefore(ct-follow-up)
* insert Branch(nodule-size-from-8-mm, [["mindestens 8 mm / hohes Risiko"]], [["at least 8 mm / high risk"]])
* insert BranchBefore(plan-pathology)
* insert Step(ct-follow-up, [["CT-Verlaufskontrollen (3/6-12 bzw. 18-24 Monate) veranlassen"]], [["Order CT follow-ups (3/6-12 or 18-24 months)"]])
* insert Note([["Bedingung: Der Allgemeinzustand erlaubt die Abklärung, die Person wünscht sie, und der Rundherd ist 5 bis 8 mm groß."]], [["Condition: the general condition allows the work-up, the person wants it, and the nodule measures 5 to 8 mm."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_1flc187)
* insert SourceS3Lung([[Kapitel 6.4]])
* insert SourceS3Lung([[Empfehlungen 6.33, 6.34 und 6.39]])
* insert ProposedSource
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(nodule-growth)
* insert DataInput(Entry, ecogPerformanceStatusInitialEntry, Observation, [["ECOG-Status bei erstem Verdacht"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_EcogStatus)
* insert DataInput(Entry, initialEntryOutcome, Observation, [["Ergebnis der ambulanten Verdachtsabklärung"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_Outcome)
* insert DataInput(Screening, noduleSizeMeasurement, Observation, [["Rundherdgröße"]])
* insert DataOutput(Screening, recommendedManagement, CarePlan, [["Empfehlung zum weiteren Vorgehen"]])
* insert DataOutput(Screening, recommendedControlInterval, CarePlan, [["Empfohlenes Kontrollintervall"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-ct-follow-up"
* insert Branching(nodule-growth, exactly-one, [["Wachstum?"]], [["Growth?"]])
* insert BpmnGateway(lung-cancer-initial-entry-pathway, Gateway_0zozacf)
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Branch(nodule-growth-stable, [["Stabil"]], [["Stable"]])
* insert BranchBefore(discharge-follow-up)
* insert Branch(nodule-growth-progressive, [["Progredient"]], [["Progressive"]])
* insert BranchBefore(plan-pathology)
* insert Step(discharge-follow-up, [["Aus Kontrolle entlassen"]], [["Discharge from follow-up"]])
* insert Note([["Bedingung: Der Rundherd ist stabil."]], [["Condition: the nodule is stable."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_1hgoagp)
* insert SourceS3Lung([[Kapitel 6.4]])
* insert SourceS3Lung([[Empfehlung 6.35]])
* insert ProposedSource
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(discuss-findings)
* insert DataInput(Screening, noduleVolumeDoublingTime, Observation, [["Volumenverdopplungszeit"]])
* insert DataOutput(Screening, recommendedManagement, CarePlan, [["Empfehlung zum weiteren Vorgehen"]])
* insert DataOutput(Entry, initialEntryOutcome, Observation, [["Ergebnis der ambulanten Verdachtsabklärung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_Outcome)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-discharge-follow-up"
* insert Step(plan-pathology, [["Pathologische Diagnosesicherung festlegen (EK 6.37)"]], [["Plan the pathological confirmation of the diagnosis (expert consensus 6.37)"]])
* insert Note([["Bedingung: Der Allgemeinzustand erlaubt die Abklärung, die Person wünscht sie, und der Rundherd ist mindestens 8 mm groß, hat ein hohes Risiko oder wächst in der Verlaufskontrolle."]], [["Condition: the general condition allows the work-up, the person wants it, and the nodule measures at least 8 mm, has a high risk or grows during follow-up."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_07tpu7l)
* insert SourceS3Lung([[Empfehlung 6.37]])
* insert SourceS3Lung([[Empfehlungen 6.36 und 6.40 bis 6.42]])
* insert ProposedSource
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(recommend-referral)
* insert DataInput(Entry, ecogPerformanceStatusInitialEntry, Observation, [["ECOG-Status bei erstem Verdacht"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_EcogStatus)
* insert DataInput(Entry, initialEntryOutcome, Observation, [["Ergebnis der ambulanten Verdachtsabklärung"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_Outcome)
* insert DataInput(Screening, noduleSizeMeasurement, Observation, [["Rundherdgröße"]])
* insert DataInput(Screening, noduleVolumeDoublingTime, Observation, [["Volumenverdopplungszeit"]])
* insert DataOutput(Screening, recommendedManagement, CarePlan, [["Empfehlung zum weiteren Vorgehen"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-plan-pathology"
* insert Step(recommend-referral, [["Empfehlung Pneumologie / Zentrum ausstellen"]], [["Issue the recommendation for pulmonology or a centre"]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_0cqhior)
* insert Actor(practitioner, [[Radiologie]], [[Radiology]])
* insert Before(discuss-findings)
* insert DataOutput(Screening, recommendedManagement, CarePlan, [["Empfehlung zum weiteren Vorgehen"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-recommend-referral"
* insert Step(discuss-findings, [["Befund / Rückmeldung mit Pat. besprechen"]], [["Discuss the findings or the feedback with the patient"]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_1htndl9)
* insert Actor(practitioner, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])
* insert Before(referral-wanted)
* insert DataInput(Entry, initialEntryOutcome, Observation, [["Ergebnis der ambulanten Verdachtsabklärung"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_Outcome)
* insert DataOutput(Entry, initialEntryOutcome, Observation, [["Ergebnis der ambulanten Verdachtsabklärung"]])
* action[=].output[=].profile = Canonical(MiHUB_PR_Entry_Outcome)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-discuss-findings"
* insert Branching(referral-wanted, exactly-one, [["Überweisung erforderlich und gewünscht?"]], [["Referral necessary and wanted?"]])
* insert BpmnGateway(lung-cancer-initial-entry-pathway, Gateway_1rj76cy)
* insert Actor(practitioner, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])
* insert Branch(referral-wanted-yes, [["Ja"]], [["Yes"]])
* insert BranchBefore(transmit-referral)
* insert Branch(referral-wanted-no, [["Nein"]], [["No"]])
* insert BranchBefore(forward-feedback)
* insert Step(transmit-referral, [["Befunde und Überweisung übermitteln"]], [["Transmit the findings and the referral"]])
* insert Note([["Bedingung: Eine Überweisung ist erforderlich und gewünscht."]], [["Condition: a referral is necessary and wanted."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_1ty95ns)
* insert Actor(practitioner, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])
* insert Before(wait-for-practice-referral)
* insert DataInput(Entry, initialEntryOutcome, Observation, [["Ergebnis der ambulanten Verdachtsabklärung"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_Outcome)
* insert DataInput(Entry, presentingSymptom, Observation, [["Symptome bei Erstvorstellung"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_PresentingSymptom)
* insert DataInput(Entry, familyHistoryOfCancer, FamilyMemberHistory, [["Familienanamnese bösartiger Erkrankungen"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_FamilyMemberCancer)
* insert DataInput(Entry, familyHistoryOfCancer, Observation, [["Familienanamnese bösartiger Erkrankungen"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_FamilyHistory)
* insert DataInput(Entry, occupationalHistory, Observation, [["Arbeitsanamnese"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_OccupationalHistory)
* insert DataInput(Entry, occupationalCarcinogenExposure, Observation, [["Berufliche Belastung mit Lungenkarzinogenen"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_CarcinogenExposure)
* insert DataInput(Entry, initialClinicalEvaluation, Observation, [["Klinische Erstevaluation"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_ClinicalEvaluation)
* insert DataInput(Entry, baselineLaboratoryPanel, DiagnosticReport, [["Basislabor bei Erstdiagnostik"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_LaboratoryReport)
* insert DataInput(Entry, initialChestImagingFinding, Observation, [["Ergebnis der ersten Thorax-Bildgebung"]])
* insert DataInput(PrimaryCare, currentMedicationPlan, MedicationRequest, [["Aktuelle Medikation / Medikationsplan (BMP/eMP)"]])
* insert DataInput(PrimaryCare, referralOrder, ServiceRequest, [["Überweisung"]])
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-transmit-referral"
* insert Step(forward-feedback, [["Rückmeldung weiterleiten"]], [["Forward the feedback"]])
* insert Note([["Bedingung: Eine Überweisung ist nicht erforderlich oder nicht gewünscht."]], [["Condition: a referral is not necessary or not wanted."]])
* insert BpmnTask(lung-cancer-initial-entry-pathway, Activity_05vaiqf)
* insert Actor(practitioner, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])
* insert Before(wait-for-practice-feedback)
* insert DataInput(Entry, initialEntryOutcome, Observation, [["Ergebnis der ambulanten Verdachtsabklärung"]])
* action[=].input[=].profile = Canonical(MiHUB_PR_Entry_Outcome)
* action[=].definitionCanonical = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-entry-forward-feedback"

Instance: mihub-ad-entry-contact-practice
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Hausärztliche Praxis kontaktieren"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(entry, Entry, contact-practice, ContactPractice, [["Hausärztliche Praxis kontaktieren"]], [["Contact the general practice"]], Einstieg, initial entry, [[Patient:in]], [[Patient]])

Instance: mihub-ad-entry-emergency-department
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Notaufnahme aufsuchen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(entry, Entry, emergency-department, EmergencyDepartment, [["Notaufnahme aufsuchen"]], [["Go to the emergency department"]], Einstieg, initial entry, [[Patient:in]], [[Patient]])

Instance: mihub-ad-entry-history-examination
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Anamnese & körperl. Untersuchung durchführen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene."
* insert StepActivity(entry, Entry, history-examination, HistoryExamination, [["Anamnese & körperl. Untersuchung durchführen"]], [["Take the history and perform the physical examination"]], Einstieg, initial entry, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])

Instance: mihub-ad-entry-basic-laboratory
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Basislabor veranlassen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene."
* insert StepActivity(entry, Entry, basic-laboratory, BasicLaboratory, [["Basislabor veranlassen"]], [["Order the basic laboratory tests"]], Einstieg, initial entry, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])

Instance: mihub-ad-entry-order-chest-xray
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Röntgen-Thorax veranlassen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene."
* insert StepActivity(entry, Entry, order-chest-xray, OrderChestXray, [["Röntgen-Thorax veranlassen"]], [["Order the chest X-ray"]], Einstieg, initial entry, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])

Instance: mihub-ad-entry-present-referral
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Überweisung in der Radiologie vorlegen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(entry, Entry, present-referral, PresentReferral, [["Überweisung in der Radiologie vorlegen"]], [["Present the referral to radiology"]], Einstieg, initial entry, [[Patient:in]], [[Patient]])

Instance: mihub-ad-entry-indication
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Rechtfertigende Indikation (§83 StrlSchG) stellen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(entry, Entry, indication, Indication, [["Rechtfertigende Indikation (§83 StrlSchG) stellen"]], [["Establish the justifying indication (section 83 of the Radiation Protection Act)"]], Einstieg, initial entry, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-entry-chest-xray
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Röntgen Thorax durchführen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(entry, Entry, chest-xray, ChestXray, [["Röntgen Thorax durchführen"]], [["Perform the chest X-ray"]], Einstieg, initial entry, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-entry-report-xray
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Befund erstellen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(entry, Entry, report-xray, ReportXray, [["Befund erstellen"]], [["Write the report"]], Einstieg, initial entry, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-entry-normal-xray
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Rückmeldung „unauffällig“ an Hausarzt übermitteln (Röntgen)"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(entry, Entry, normal-xray, NormalXray, [["Rückmeldung „unauffällig“ an Hausarzt übermitteln (Röntgen)"]], [["Send the feedback “no abnormality” to the general practitioner (X-ray)"]], Einstieg, initial entry, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-entry-ct-thorax
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "CT durchführen Thorax + Oberbauch (EK 6.4)"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(entry, Entry, ct-thorax, CtThorax, [["CT durchführen Thorax + Oberbauch (EK 6.4)"]], [["Perform the CT of chest and upper abdomen (expert consensus 6.4)"]], Einstieg, initial entry, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-entry-normal-ct
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Rückmeldung „unauffällig“ an Hausarzt übermitteln (CT)"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(entry, Entry, normal-ct, NormalCt, [["Rückmeldung „unauffällig“ an Hausarzt übermitteln (CT)"]], [["Send the feedback “no abnormality” to the general practitioner (CT)"]], Einstieg, initial entry, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-entry-present-incidental-finding
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Zufallsbefund beim Hausarzt vorstellen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Patient:in."
* insert StepActivity(entry, Entry, present-incidental-finding, PresentIncidentalFinding, [["Zufallsbefund beim Hausarzt vorstellen"]], [["Present the incidental finding to the general practitioner"]], Einstieg, initial entry, [[Patient:in]], [[Patient]])

Instance: mihub-ad-entry-order-nodule-workup
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Abklärung des Rundherds veranlassen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene."
* insert StepActivity(entry, Entry, order-nodule-workup, OrderNoduleWorkup, [["Abklärung des Rundherds veranlassen"]], [["Order the work-up of the nodule"]], Einstieg, initial entry, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])

Instance: mihub-ad-entry-assess-nodule
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Lungenrundherd bewerten"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(entry, Entry, assess-nodule, AssessNodule, [["Lungenrundherd bewerten"]], [["Assess the pulmonary nodule"]], Einstieg, initial entry, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-entry-discuss-nodule
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Befund mit Pat. besprechen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(entry, Entry, discuss-nodule, DiscussNodule, [["Befund mit Pat. besprechen"]], [["Discuss the finding with the patient"]], Einstieg, initial entry, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-entry-ct-follow-up
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "CT-Verlaufskontrollen (3/6-12 bzw. 18-24 Monate) veranlassen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(entry, Entry, ct-follow-up, CtFollowUp, [["CT-Verlaufskontrollen (3/6-12 bzw. 18-24 Monate) veranlassen"]], [["Order CT follow-ups (3/6-12 or 18-24 months)"]], Einstieg, initial entry, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-entry-discharge-follow-up
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Aus Kontrolle entlassen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(entry, Entry, discharge-follow-up, DischargeFollowUp, [["Aus Kontrolle entlassen"]], [["Discharge from follow-up"]], Einstieg, initial entry, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-entry-plan-pathology
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Pathologische Diagnosesicherung festlegen (EK 6.37)"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(entry, Entry, plan-pathology, PlanPathology, [["Pathologische Diagnosesicherung festlegen (EK 6.37)"]], [["Plan the pathological confirmation of the diagnosis (expert consensus 6.37)"]], Einstieg, initial entry, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-entry-recommend-referral
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Empfehlung Pneumologie / Zentrum ausstellen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Radiologie."
* insert StepActivity(entry, Entry, recommend-referral, RecommendReferral, [["Empfehlung Pneumologie / Zentrum ausstellen"]], [["Issue the recommendation for pulmonology or a centre"]], Einstieg, initial entry, [[Radiologie]], [[Radiology]])

Instance: mihub-ad-entry-discuss-findings
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Befund / Rückmeldung mit Pat. besprechen"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene."
* insert StepActivity(entry, Entry, discuss-findings, DiscussFindings, [["Befund / Rückmeldung mit Pat. besprechen"]], [["Discuss the findings or the feedback with the patient"]], Einstieg, initial entry, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])

Instance: mihub-ad-entry-transmit-referral
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Befunde und Überweisung übermitteln"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene."
* insert StepActivity(entry, Entry, transmit-referral, TransmitReferral, [["Befunde und Überweisung übermitteln"]], [["Transmit the findings and the referral"]], Einstieg, initial entry, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])

Instance: mihub-ad-entry-forward-feedback
InstanceOf: MiHUB_PR_Pathway_ActivityDefinition
Usage: #definition
Title: "Rückmeldung weiterleiten"
Description: "Aktivität im Teilpfad Einstieg. Ausführend im BPMN-Modell: Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene."
* insert StepActivity(entry, Entry, forward-feedback, ForwardFeedback, [["Rückmeldung weiterleiten"]], [["Forward the feedback"]], Einstieg, initial entry, [[Überweisende / Allgemeinmedizin / Pulmologie/ Niedergelassene]], [[Referring practice / general practice / pulmonology / office-based physicians]])
