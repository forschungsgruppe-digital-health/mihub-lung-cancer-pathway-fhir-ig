// Building blocks of the workflow definitions. The order of the calls matters:
// Step opens a step and Branching a branching, every other RuleSet adds to the
// last opened one. Branch opens a branch of the last branching, and every
// RuleSet whose name starts with Branch adds to the last opened branch.
// scripts/bpmn-coverage.test.mjs and scripts/pathway-data-elements.test.mjs read
// these calls, so a workflow definition states steps, branchings, BPMN ids,
// participants, order and data with them and not by hand.

// Metadata of a PlanDefinition. The text of title and description is repeated,
// because SUSHI does not copy the keywords Title and Description into it.
RuleSet: PlanMetadata(id, name, title, titleEn, description, descriptionEn)
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, [[{titleEn}]])
* insert Translation(description, en, [[{descriptionEn}]])
* url = "https://mihub.digital/fhir/lung-cancer-pathway/PlanDefinition/{id}"
* name = "{name}"
* title = {title}
* status = #draft
* experimental = true
* description = {description}

// The BPMN model a PlanDefinition is derived from.
RuleSet: BpmnModel(model)
* relatedArtifact[+].type = #derived-from
* relatedArtifact[=].display = "BPMN-Modell {model}, v0.7.0-rc.3"
* relatedArtifact[=].url = "https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/{model}.bpmn"

RuleSet: Step(id, title, titleEn)
* action[+].id = "{id}"
* action[=].title = {title}
* insert Translation(action[=].title, en, [[{titleEn}]])

// Condition or remark in words. A condition starts with "Bedingung:".
RuleSet: Note(text, textEn)
* action[=].description = {text}
* insert Translation(action[=].description, en, [[{textEn}]])

// Id of the task in the BPMN model. A step that joins two tasks holds both ids.
RuleSet: BpmnTask(model, element)
* action[=].documentation[model][+].label = "{element}"
* action[=].documentation[model][=].url = "https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway/blob/v0.7.0-rc.3/models/{model}.bpmn"

// Legal basis or guideline of a step. scripts/step-sources.mjs writes the calls
// from mappings/step-sources.csv, so do not edit them in a workflow definition.
// docs/analysis/A5-guidelines.md holds the method and docs/source-versions.md
// the versions that were read. One section sign per citation: the IG Publisher
// takes the text between two of them for a conformance statement.
RuleSet: SourceLuKrFruehErkV(page, place)
* action[=].documentation[source][+].citation = "Lungenkrebs-Früherkennungs-Verordnung (LuKrFrühErkV), {place}"
* action[=].documentation[source][=].url = "https://www.gesetze-im-internet.de/lukrfr_herkv/{page}.html"

RuleSet: SourceKfeRl(place)
* action[=].documentation[source][+].citation = "Krebsfrüherkennungs-Richtlinie (KFE-RL) des G-BA in der Fassung vom 18. Dezember 2025, {place}"
* action[=].documentation[source][=].url = "https://www.g-ba.de/downloads/62-492-4074/KFE-RL_2025-12-18_iK-2026-03-12.pdf"

RuleSet: SourceS3Lung(place)
* action[=].documentation[source][+].citation = "S3-Leitlinie Prävention, Diagnostik, Therapie und Nachsorge des Lungenkarzinoms, Version 5.1, {place}"
* action[=].documentation[source][=].url = "https://www.leitlinienprogramm-onkologie.de/leitlinien/lungenkarzinom"

RuleSet: SourceS3Palliative(place)
* action[=].documentation[source][+].citation = "S3-Leitlinie Palliativmedizin für Patient:innen mit einer nicht-heilbaren Krebserkrankung, Version 3.1, {place}"
* action[=].documentation[source][=].url = "https://www.leitlinienprogramm-onkologie.de/leitlinien/palliativmedizin"

RuleSet: SourceOnkopediaNsclc(place)
* action[=].documentation[source][+].citation = "Onkopedia-Leitlinie Lungenkarzinom, nicht-kleinzellig (NSCLC), Stand April 2025, {place}"
* action[=].documentation[source][=].url = "https://www.onkopedia.com/de/onkopedia/guidelines/lungenkarzinom-nicht-kleinzellig-nsclc/@@guideline/html/index.html"

// Marks the last source as a proposal of the comparison.
RuleSet: ProposedSource
* action[=].documentation[source][=].display = "Vorschlag aus dem Abgleich mit der Quelle. Das BPMN-Modell nennt die Stelle nicht."
* insert Translation(action[=].documentation[source][=].display, en, [["Proposal from the comparison with the source. The BPMN model does not name the place."]])

// Participant as named by the pool or lane of the BPMN model.
RuleSet: Actor(type, role, roleEn)
* action[=].participant[+].type = #{type}
* action[=].participant[=].role.text = "{role}"
* insert Translation(action[=].participant[=].role.text, en, [["{roleEn}"]])

// Event of the BPMN model that starts the sequence at this step or branching.
RuleSet: StartEvent(event)
* action[=].trigger[+].type = #named-event
* action[=].trigger[=].name = "{event}"

// This step happens before the start of the step, branching or branch with the
// given id.
RuleSet: Before(id)
* action[=].relatedAction[+].actionId = "{id}"
* action[=].relatedAction[=].relationship = #before-start

// The same with the time between the two steps. The comparator < or <= states the
// longest time, >= the shortest.
RuleSet: BeforeWithin(id, comparator, value, unit, code)
* insert Before({id})
* action[=].relatedAction[=].offsetDuration.comparator = #{comparator}
* action[=].relatedAction[=].offsetDuration.value = {value}
* action[=].relatedAction[=].offsetDuration.unit = "{unit}"
* action[=].relatedAction[=].offsetDuration.system = $ucum
* action[=].relatedAction[=].offsetDuration.code = #{code}

// This step sends a message to the step with the given id. The message does not
// start that step. It has to arrive before that step ends.
RuleSet: SendsTo(id)
* action[=].relatedAction[+].actionId = "{id}"
* action[=].relatedAction[=].relationship = #before-end

// Gateway of the BPMN model with more than one way out. The behavior tells which
// branches the sequence takes: exactly-one after an exclusive or an event-based
// gateway, all after a parallel and one-or-more after an inclusive gateway.
// docs/adr/0005 holds the reasons and the rules for reading.
RuleSet: Branching(id, behavior, title, titleEn)
* insert Step({id}, [[{title}]], [[{titleEn}]])
* action[=].selectionBehavior = #{behavior}

// Id of the gateway in the BPMN model.
RuleSet: BpmnGateway(model, element)
* insert BpmnTask({model}, {element})

// A way out of the gateway, with its label in the BPMN model as the title.
RuleSet: Branch(id, title, titleEn)
* insert UnnamedBranch({id})
* action[=].action[=].title = {title}
* insert Translation(action[=].action[=].title, en, [[{titleEn}]])

RuleSet: UnnamedBranch(id)
* action[=].action[+].id = "{id}"

// Where a branch ends or what it goes back to. The text starts with "Ende:" or
// with "Rücksprung:".
RuleSet: BranchNote(text, textEn)
* action[=].action[=].description = {text}
* insert Translation(action[=].action[=].description, en, [[{textEn}]])

// Event of the BPMN model that chooses this branch, after an event-based gateway.
RuleSet: BranchEvent(event)
* action[=].action[=].trigger[+].type = #named-event
* action[=].action[=].trigger[=].name = "{event}"

// What follows the branch. The three RuleSets match Before, BeforeWithin and
// SendsTo.
RuleSet: BranchBefore(id)
* action[=].action[=].relatedAction[+].actionId = "{id}"
* action[=].action[=].relatedAction[=].relationship = #before-start

RuleSet: BranchBeforeWithin(id, comparator, value, unit, code)
* insert BranchBefore({id})
* action[=].action[=].relatedAction[=].offsetDuration.comparator = #{comparator}
* action[=].action[=].relatedAction[=].offsetDuration.value = {value}
* action[=].action[=].relatedAction[=].offsetDuration.unit = "{unit}"
* action[=].action[=].relatedAction[=].offsetDuration.system = $ucum
* action[=].action[=].relatedAction[=].offsetDuration.code = #{code}

RuleSet: BranchSendsTo(id)
* action[=].action[=].relatedAction[+].actionId = "{id}"
* action[=].action[=].relatedAction[=].relationship = #before-end

// Input or output of a step.
//   * insert DataInput(Screening, ldctReferral, ServiceRequest, [["Überweisung zur Niedrigdosis-CT"]])
// The element and its label exist in the logical model of the module. The type
// is that of the profile of this guide for the element, where one exists, and
// else the first FHIR resource that catalog/mappings.csv of the catalogue names.
// mappings/catalogue-steps.csv holds the steps that the catalogue names for an
// element. An input or output without such an entry has a row with its basis in
// mappings/step-data-elements.csv. docs/analysis/A4-inputs-and-outputs.md holds
// the method.
RuleSet: DataInput(module, element, type, label)
* action[=].input[+].type = #{type}
* action[=].input[=].extension[dataElement].extension[element].valueUri = "https://mihub.digital/fhir/lung-cancer-pathway/StructureDefinition/MiHUB{module}DataElements#MiHUB{module}DataElements.{element}"
* action[=].input[=].extension[dataElement].extension[label].valueString = {label}

RuleSet: DataOutput(module, element, type, label)
* action[=].output[+].type = #{type}
* action[=].output[=].extension[dataElement].extension[element].valueUri = "https://mihub.digital/fhir/lung-cancer-pathway/StructureDefinition/MiHUB{module}DataElements#MiHUB{module}DataElements.{element}"
* action[=].output[=].extension[dataElement].extension[label].valueString = {label}

// Request for the data of an element. The step asks for the examination or
// service and does not perform it, so the type is ServiceRequest and not that of
// the result. The direction is output for the step that asks and input for the
// step that performs.
RuleSet: DataRequest(direction, module, element, label)
* action[=].{direction}[+].type = #ServiceRequest
* action[=].{direction}[=].extension[dataElement].extension[element].valueUri = "https://mihub.digital/fhir/lung-cancer-pathway/StructureDefinition/MiHUB{module}DataElements#MiHUB{module}DataElements.{element}"
* action[=].{direction}[=].extension[dataElement].extension[label].valueString = {label}

// Activity of a step. Every step becomes a Task. What it issues, for example a
// referral, is an output of the step.
RuleSet: StepActivity(module, Module, id, name, title, titleEn, pathway, pathwayEn, actor, actorEn)
* insert PublisherInstance
* insert DefinitionVersion
* insert Translation(title, en, [[{titleEn}]])
* insert Translation(description, en, [["Activity of the sub-pathway {pathwayEn}. Actor in the BPMN model: {actorEn}."]])
* url = "https://mihub.digital/fhir/lung-cancer-pathway/ActivityDefinition/mihub-ad-{module}-{id}"
* name = "MiHUB_AD_{Module}_{name}"
* title = {title}
* status = #draft
* experimental = true
* description = "Aktivität im Teilpfad {pathway}. Ausführend im BPMN-Modell: {actor}."
* kind = #Task
* code.text = {title}

// Questionnaire that collects the data of an activity.
RuleSet: CollectWith(questionnaire, label)
* relatedArtifact[+].type = #depends-on
* relatedArtifact[=].label = {label}
* relatedArtifact[=].resource = "https://mihub.digital/fhir/lung-cancer-pathway/Questionnaire/{questionnaire}"
