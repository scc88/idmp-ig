Profile: IngredientUvIdmp
Parent: Ingredient
Id: Ingredient-uv-idmp
Title: "Ingredient (IDMP)"
Description: """Constrained profile for Ingredient aligned with ISO 11615 and ISO 11238.

Defines the role (active, excipient, adjuvant), reference strength, and
linkage to SubstanceDefinition. Strength denominators use UCUM units per
ISO 11240 (Units of Measurement)."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

// ── Status ──
* status 1..1
* status ^short = "The lifecycle status of this ingredient."

// ── Role ──
* role 1..1
* role.coding 1..1
* role.coding.system 1..1
* role.coding.code 1..1
* role.coding.display 1..1
* role ^short = "The role of the ingredient: active, excipient, adjuvant, etc."

// ── For (what product or manufactured item this ingredient belongs to) ──
* for ^short = "The product(s) or manufactured item(s) this ingredient is a part of."

// ── Substance ──
* substance 1..1
* substance ^short = "The substance that this ingredient is."
* substance.code 1..1
* substance.code ^short = "Reference to the SubstanceDefinition resource."

// ── Strength ──
* substance.strength ^short = "Quantity of substance in the product, with reference strength."
* substance.strength.presentationRatio ^short = "Strength per unit of presentation (e.g. 500 mg per tablet)."
* substance.strength.concentrationRatio ^short = "Strength per volume (e.g. 10 mg per mL)."
* substance.strength.referenceStrength ^short = "Strength expressed as the reference substance (e.g. base vs salt)."
* substance.strength.referenceStrength.substance ^short = "The reference substance (e.g. the active moiety)."
