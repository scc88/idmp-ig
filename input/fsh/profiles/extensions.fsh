// ────────────────────────────────────────────────────────────
// IDMP-specific Extensions
// ────────────────────────────────────────────────────────────

Extension: ShelfLife
Id: idmp-shelf-life
Title: "Shelf Life"
Description: "The shelf life of a packaged medicinal product, including storage conditions."
* ^status = #active
* ^context[+].type = #element
* ^context[=].expression = "PackagedProductDefinition.packaging"
* value[x] only Duration

Extension: SpecialPrecautionsForStorage
Id: idmp-special-precautions-storage
Title: "Special Precautions for Storage"
Description: "Special precautions for storage of the medicinal product (e.g. protect from light, keep refrigerated)."
* ^status = #active
* ^context[+].type = #element
* ^context[=].expression = "PackagedProductDefinition.packaging"
* value[x] only CodeableConcept

Extension: ReferenceStrengthBasis
Id: idmp-reference-strength-basis
Title: "Reference Strength Basis"
Description: "Indicates the basis of the reference strength calculation (e.g. per tablet, per mL)."
* ^status = #active
* ^context[+].type = #element
* ^context[=].expression = "Ingredient.substance.strength"
* value[x] only CodeableConcept
