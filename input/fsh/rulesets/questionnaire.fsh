// Items of a Questionnaire. The English text is a translation.
//   * item[+]
//     * insert QuestionnaireItem(smoking.status, choice, [["Raucherstatus"]], [["Smoking status"]])
RuleSet: QuestionnaireItem(linkId, type, text, textEn)
* linkId = "{linkId}"
* type = #{type}
* text = {text}
* insert Translation(text, en, [[{textEn}]])

// Element of the logical model of the module screening that holds the answer.
RuleSet: ScreeningElement(element)
* definition = "https://mihub.digital/fhir/lung-cancer-pathway/StructureDefinition/MiHUBScreeningDataElements#MiHUBScreeningDataElements.{element}"

RuleSet: LocalAnswer(system, code, display, displayEn)
* answerOption[+].valueCoding = {system}#{code} {display}
* insert Translation(answerOption[=].valueCoding.display, en, [[{displayEn}]])

RuleSet: EligibilityResultAnswers
* insert LocalAnswer(MiHUB_CS_Screening_EligibilityResult, criteria-met, [["Erfüllt"]], [["Met"]])
* insert LocalAnswer(MiHUB_CS_Screening_EligibilityResult, criteria-not-met, [["Nicht erfüllt"]], [["Not met"]])
* insert LocalAnswer(MiHUB_CS_Screening_EligibilityResult, evidence-incomplete, [["Nachweis unvollständig"]], [["Evidence incomplete"]])
