// ────────────────────────────────────────────────────────────
// ClinicalUseDefinition Profiles for IDMP (Level 3)
// ────────────────────────────────────────────────────────────

Profile: ClinicalUseDefinitionIndicationUvIdmp
Parent: ClinicalUseDefinition
Id: ClinicalUseDefinition-indication-uv-idmp
Title: "ClinicalUseDefinition — Indication (IDMP)"
Description: """Constrained profile for ClinicalUseDefinition of type 'indication'.
Structures the authorized therapeutic indication(s) for a medicinal product."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

* type = #indication
* type ^short = "Always 'indication' for this profile."
* subject 1..*
* subject ^short = "The MedicinalProductDefinition this indication applies to."
* indication 1..1
* indication.diseaseSymptomProcedure ^short = "The disease, symptom, or procedure that is the indication."
* indication.diseaseStatus ^short = "Stage or status of the disease."
* indication.intendedEffect ^short = "The intended effect (e.g. treatment, prevention)."

// ────────────────────────────────────────────────────────────

Profile: ClinicalUseDefinitionContraindicationUvIdmp
Parent: ClinicalUseDefinition
Id: ClinicalUseDefinition-contraindication-uv-idmp
Title: "ClinicalUseDefinition — Contraindication (IDMP)"
Description: """Constrained profile for ClinicalUseDefinition of type 'contraindication'.
Structures conditions or situations where the product must NOT be used."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

* type = #contraindication
* type ^short = "Always 'contraindication' for this profile."
* subject 1..*
* subject ^short = "The MedicinalProductDefinition this contraindication applies to."
* contraindication 1..1
* contraindication.diseaseSymptomProcedure ^short = "The disease, symptom, or procedure that is a contraindication."

// ────────────────────────────────────────────────────────────

Profile: ClinicalUseDefinitionInteractionUvIdmp
Parent: ClinicalUseDefinition
Id: ClinicalUseDefinition-interaction-uv-idmp
Title: "ClinicalUseDefinition — Interaction (IDMP)"
Description: """Constrained profile for ClinicalUseDefinition of type 'interaction'.
Structures known drug-drug or drug-food interactions."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

* type = #interaction
* type ^short = "Always 'interaction' for this profile."
* subject 1..*
* subject ^short = "The MedicinalProductDefinition this interaction applies to."
* interaction 1..1
* interaction.interactant ^short = "The interacting substance or product."
* interaction.type ^short = "The type of interaction."
* interaction.effect ^short = "The effect of the interaction."

// ────────────────────────────────────────────────────────────

Profile: ClinicalUseDefinitionWarningUvIdmp
Parent: ClinicalUseDefinition
Id: ClinicalUseDefinition-warning-uv-idmp
Title: "ClinicalUseDefinition — Warning (IDMP)"
Description: """Constrained profile for ClinicalUseDefinition of type 'warning'.
Structures special warnings and precautions for use."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

* type = #warning
* type ^short = "Always 'warning' for this profile."
* subject 1..*
* subject ^short = "The MedicinalProductDefinition this warning applies to."
* warning 1..1
* warning.description ^short = "A narrative description of the warning."
* warning.code ^short = "A coded classification of the warning."
