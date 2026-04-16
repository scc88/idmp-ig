Profile: ManufacturedItemDefinitionUvIdmp
Parent: ManufacturedItemDefinition
Id: ManufacturedItemDefinition-uv-idmp
Title: "ManufacturedItemDefinition (IDMP)"
Description: """Constrained profile for ManufacturedItemDefinition aligned with ISO 11615
and ISO 11239 (Pharmaceutical Dose Forms, Routes of Administration, Units of
Presentation, and Packaging).

Describes the physical manufactured item — the actual tablet, capsule, vial,
or pre-filled syringe — before it is placed into its packaging."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

// ── Status ──
* status 1..1
* status ^short = "The lifecycle status of this manufactured item."

// ── Manufactured Dose Form (ISO 11239) ──
* manufacturedDoseForm 1..1
* manufacturedDoseForm.coding 1..1
* manufacturedDoseForm.coding.system 1..1
* manufacturedDoseForm.coding.code 1..1
* manufacturedDoseForm.coding.display 1..1
* manufacturedDoseForm ^short = "The dose form of the manufactured item (e.g. tablet, solution — per ISO 11239 / EDQM)."

// ── Unit of Presentation ──
* unitOfPresentation 1..1
* unitOfPresentation.coding 1..1
* unitOfPresentation.coding.system 1..1
* unitOfPresentation.coding.code 1..1
* unitOfPresentation.coding.display 1..1
* unitOfPresentation ^short = "The unit of presentation (e.g. tablet, capsule, vial — per ISO 11239)."

// ── Manufacturer ──
* manufacturer ^short = "The manufacturer(s) of this item."

// ── Properties ──
* property ^short = "Physical characteristics such as color, shape, imprint, scoring."
* property.type ^short = "A code for the specific property."
* property.value[x] ^short = "The value of the property."

// ── Components ──
* component ^short = "Physical parts of the manufactured item (e.g. layers of a tablet)."
