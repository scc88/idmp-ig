Profile: SubstanceDefinitionUvIdmp
Parent: SubstanceDefinition
Id: SubstanceDefinition-uv-idmp
Title: "SubstanceDefinition (IDMP)"
Description: """Constrained profile for SubstanceDefinition aligned with ISO 11238
(Identification of Medicinal Products — Data Elements and Structures for
the Unique Identification and Exchange of Regulated Information on Substances).

Enforces UNII-based substance identification and structured naming including
INN and USAN names. Supports molecular formula and reference substances."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

// ── Identifier (UNII / GSID) ──
* identifier 1..*
* identifier.system 1..1
* identifier.value 1..1
* identifier ^short = "Unique substance identifier — preferably FDA UNII or equivalent GSID."

// ── Status ──
* status 1..1
* status ^short = "The status of this substance definition."

// ── Classification ──
* classification ^short = "High-level categorization (e.g. chemical, protein, nucleic acid)."

// ── Domain ──
* domain ^short = "Human or veterinary use."

// ── Description ──
* description ^short = "General textual description of the substance."

// ── Molecular Information ──
* molecularWeight ^short = "The molecular weight of the substance."
* structure ^short = "Structural information — molecular formula, stereochemistry, optical activity."
* structure.molecularFormula ^short = "Molecular formula (e.g. C8H9NO2 for paracetamol)."

// ── Name (INN, USAN, etc.) ──
* name 1..*
* name.name 1..1
* name.name ^short = "The substance name (INN / USAN / national name)."
* name.type ^short = "Name type — INN, USAN, BAN, JAN, etc."
* name.type.coding 1..1
* name.type.coding.system 1..1
* name.type.coding.code 1..1
* name.type.coding.display 1..1
* name.language ^short = "Language of the name."
* name.domain ^short = "The jurisdiction where this name applies."
* name.official ^short = "Details of official naming bodies (e.g. WHO INN, FDA USAN)."

// ── Codes (cross-referencing systems) ──
* code ^short = "Codes associated with the substance — UNII, CAS, etc."
* code.code.coding 1..1
* code.code.coding.system 1..1
* code.code.coding.code 1..1

// ── Relationships (e.g. salt form → parent substance) ──
* relationship ^short = "A link to another substance or product (e.g. salt → parent, moiety)."

// ── Source Material ──
* sourceMaterial ^short = "Material or taxonomic/anatomical origin of the substance."
