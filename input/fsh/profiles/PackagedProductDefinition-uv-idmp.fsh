Profile: PackagedProductDefinitionUvIdmp
Parent: PackagedProductDefinition
Id: PackagedProductDefinition-uv-idmp
Title: "PackagedProductDefinition (IDMP)"
Description: """Constrained profile for PackagedProductDefinition aligned with ISO 11615 §6.5.

Requires the Pack Component Identifier (PCID) and supports the full packaging
hierarchy (outermost packaging → primary container → item). Supports GTIN/NTIN
identifiers for supply chain traceability."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

// ── Identifier (PCID, GTIN, NTIN) ──
* identifier 1..*
* identifier.system 1..1
* identifier.value 1..1
* identifier ^short = "Pack identifier — PCID (ISO 11615), GTIN, NTIN, or national equivalent."

// ── Name ──
* name ^short = "A name for this packaging description."

// ── Type ──
* type ^short = "A high-level category for the package (e.g. medicinal product pack)."
* type.coding 1..1
* type.coding.system 1..1
* type.coding.code 1..1
* type.coding.display 1..1

// ── Status ──
* status 1..1
* status ^short = "Active or retired."

// ── Subject (link to MedicinalProductDefinition) ──
* packageFor 1..*
* packageFor ^short = "The medicinal product(s) this packaging applies to."

// ── Marketing Authorization ──
* marketingStatus ^short = "Marketing status with country and dates."

// ── Packaging Hierarchy ──
* packaging 1..1
* packaging ^short = "The outermost packaging layer."
* packaging.type ^short = "Type of outermost packaging (e.g. carton, box)."
* packaging.type.coding 1..1
* packaging.type.coding.system 1..1
* packaging.type.coding.code 1..1
* packaging.type.coding.display 1..1
* packaging.quantity ^short = "Number of outermost packages."
* packaging.material ^short = "Material of the outermost container."
* packaging.shelfLifeStorage ^short = "Shelf life and storage conditions."
* packaging.containedItem ^short = "Items within this packaging layer."
* packaging.packaging ^short = "Nested packaging layers (e.g. blister within carton)."

// ── Characteristics ──
* characteristic ^short = "Additional pack characteristics (e.g. weight, dimensions)."
