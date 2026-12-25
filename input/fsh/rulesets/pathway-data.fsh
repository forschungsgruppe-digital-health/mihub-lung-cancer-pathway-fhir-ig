// Input or output of the last added step of a workflow definition.
//   * insert DataInput(Screening, ldctReferral, ServiceRequest, [["Überweisung zur Niedrigdosis-CT"]])
// The element and its label must exist in the logical model of the module.
// scripts/pathway-data-elements.test.mjs compares both. The type is the first
// FHIR resource that catalog/mappings.csv of the catalogue v0.3.0-rc.1 names
// for the element.
RuleSet: DataInput(module, element, type, label)
* action[=].input[+].type = #{type}
* action[=].input[=].extension[dataElement].extension[element].valueUri = "https://mihub.digital/fhir/lung-cancer-pathway/StructureDefinition/MiHUB{module}DataElements#MiHUB{module}DataElements.{element}"
* action[=].input[=].extension[dataElement].extension[label].valueString = {label}

RuleSet: DataOutput(module, element, type, label)
* action[=].output[+].type = #{type}
* action[=].output[=].extension[dataElement].extension[element].valueUri = "https://mihub.digital/fhir/lung-cancer-pathway/StructureDefinition/MiHUB{module}DataElements#MiHUB{module}DataElements.{element}"
* action[=].output[=].extension[dataElement].extension[label].valueString = {label}

// Activity of a step of the BPMN model. An ActivityDefinition holds no inputs
// and outputs, they are part of the step.
RuleSet: StepActivity(id, name, title, titleEn, actor, actorEn, kind)
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, [[{titleEn}]])
* insert Translation(description, en, [["Preview. Activity of a step of the BPMN model of the screening. Actor in the model: {actorEn}."]])
* url = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-screening-{id}"
* name = "MiHUB_AD_Screening_{name}"
* title = {title}
* status = #draft
* experimental = true
* description = "Vorschau. Aktivität eines Schritts im BPMN-Modell der Früherkennung. Ausführend im Modell: {actor}."
* kind = #{kind}
* intent = #proposal
* doNotPerform = false
