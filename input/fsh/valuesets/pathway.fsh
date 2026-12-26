// Module pathway: the codes of FHIR R4 that a workflow definition uses. The
// ValueSets of FHIR hold more codes. docs/adr/0005 holds the reasons.
ValueSet: MiHUB_VS_Pathway_BranchSelection
Id: mihub-vs-pathway-branch-selection
Title: "Auswahl der Zweige"
Description: "Welche Zweige einer Verzweigung der Ablauf nimmt: genau einen (exactly-one), alle gleichzeitig (all) oder einen und mehr (one-or-more)."
* insert Publisher
* insert Translation(^title, en, "Selection of the branches")
* insert Translation(^description, en, [["Which branches of a branching the sequence takes: exactly one (exactly-one), all at the same time (all) or one and more (one-or-more)."]])
* ^status = #draft
* ^experimental = true
* http://hl7.org/fhir/action-selection-behavior#exactly-one "Exactly One"
* http://hl7.org/fhir/action-selection-behavior#all "All"
* http://hl7.org/fhir/action-selection-behavior#one-or-more "One Or More"

ValueSet: MiHUB_VS_Pathway_StepRelationship
Id: mihub-vs-pathway-step-relationship
Title: "Beziehungen im Ablauf"
Description: "Beziehungen zwischen den Schritten und Verzweigungen eines Ablaufs: Die Aktion liegt vor dem Beginn der anderen (before-start), oder ihre Nachricht muss vor deren Ende eintreffen (before-end)."
* insert Publisher
* insert Translation(^title, en, "Relationships in a sequence")
* insert Translation(^description, en, [["Relationships between the steps and branchings of a sequence: the action comes before the start of the other one (before-start), or its message has to arrive before the other one ends (before-end)."]])
* ^status = #draft
* ^experimental = true
* http://hl7.org/fhir/action-relationship-type#before-start "Before Start"
* http://hl7.org/fhir/action-relationship-type#before-end "Before End"
