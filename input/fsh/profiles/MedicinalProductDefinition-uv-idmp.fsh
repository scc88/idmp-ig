Profile: MedicinalProductDefinitionUvIdmp
Parent: MedicinalProductDefinition
Id: MedicinalProductDefinition-uv-idmp
Title: "MedicinalProductDefinition (IDMP)"
Description: """Constrained profile for MedicinalProductDefinition aligned with ISO 11615
(Identification of Medicinal Products — Regulated Medicinal Product Information).

This profile requires the Medicinal Product Identifier (MPID) and enforces
structured product naming with name-part slices for INN, invented name,
strength, and dose form — ensuring global consistency in product identification."""

* ^status = #active
* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
* ^extension[=].valueCode = #brr

// ── Identifiers (MPID is mandatory per ISO 11615 §6.1) ──
* identifier 1..
* identifier.system 1..1
* identifier.value 1..1

// ── Type & Domain ──
* type 1..1
* type.coding 1..1
* type.coding.system 1..1
* type.coding.code 1..1
* type.coding.display 1..1
* type ^short = "Regulatory type, e.g. Investigational or Authorized."

* domain 1..1
* domain.coding 1..1
* domain.coding.system 1..1
* domain.coding.code 1..1
* domain.coding.display 1..1
* domain ^short = "Human or veterinary medicinal product domain."

// ── Status ──
* status 1..1
* status.coding 1..1
* status.coding.system 1..1
* status.coding.code 1..1
* status.coding.display 1..1
* status ^short = "The lifecycle status of this product record."
* statusDate ^short = "Date of status change."

// ── Dose Form ──
* combinedPharmaceuticalDoseForm.coding 1..1
* combinedPharmaceuticalDoseForm.coding.system 1..1
* combinedPharmaceuticalDoseForm.coding.code 1..1
* combinedPharmaceuticalDoseForm.coding.display 1..1
* combinedPharmaceuticalDoseForm ^short = "The dose form for a single part product, or combined form of a multiple part product (ISO 11239)."

// ── Route ──
* route ^short = "The path by which the product is taken into or makes contact with the body (ISO 11239)."

// ── Legal Status ──
* legalStatusOfSupply.coding 1..1
* legalStatusOfSupply.coding.system 1..1
* legalStatusOfSupply.coding.code 1..1
* legalStatusOfSupply.coding.display 1..1
* legalStatusOfSupply ^short = "The legal status of supply of the medicinal product (e.g. prescription only)."

// ── Classification ──
* classification 1..*
* classification.coding 1..1
* classification.coding.system 1..1
* classification.coding.code 1..1
* classification.coding.display 1..1
* classification ^short = "ATC classification or equivalent pharmacological classification."

// ── Marketing Status ──
* marketingStatus ^short = "Marketing status of the medicinal product."
* marketingStatus.country.coding 1..1
* marketingStatus.country.coding.system 1..1
* marketingStatus.country.coding.code 1..1
* marketingStatus.country.coding.display 1..1
* marketingStatus.status.coding 1..1
* marketingStatus.status.coding.system 1..1
* marketingStatus.status.coding.code 1..1
* marketingStatus.status.coding.display 1..1

// ── Additional Indicators ──
* additionalMonitoringIndicator ^short = "Whether additional monitoring is required for this product."
* specialMeasures ^short = "Special safety or efficacy measures."
* pediatricUseIndicator ^short = "Whether the product is authorized for pediatric use."

// ── Product Name (ISO 11615 §6.2) ──
* name 1..
* name.productName ^short = "The full product name: Proprietary Name (INN) strength dose form"
* name.type.coding 1..1
* name.type.coding.system 1..1
* name.type.coding.code 1..1
* name.type.coding.display 1..1
* name.part.type.coding 1..1
* name.part.type.coding.system 1..1
* name.part.type.coding.code 1..1
* name.part.type.coding.display 1..1

* name.part ^slicing.discriminator.type = #pattern
* name.part ^slicing.discriminator.path = "type"
* name.part ^slicing.rules = #open
* name.part contains
    ScientificNamePart 0..* and
    InventedNamePart 0..* and
    StrengthPart 0..* and
    PharmaceuticalDosePart 0..* and
    TrademarkOrOtherSuffixPart 0..*

* name.part[ScientificNamePart] ^short = "INN or non-proprietary name"
* name.part[ScientificNamePart].type = $medicinal-product-name-part-type#ScientificNamePart
* name.part[InventedNamePart] ^short = "Proprietary / brand name"
* name.part[InventedNamePart].type = $medicinal-product-name-part-type#InventedNamePart
* name.part[StrengthPart] ^short = "Strength (e.g. 500 mg)"
* name.part[StrengthPart].type = $medicinal-product-name-part-type#StrengthPart
* name.part[PharmaceuticalDosePart] ^short = "Dose form (e.g. tablet)"
* name.part[PharmaceuticalDosePart].type = $medicinal-product-name-part-type#DoseFormPart
* name.part[TrademarkOrOtherSuffixPart] ^short = "Trademark or suffix"
* name.part[TrademarkOrOtherSuffixPart].type = $medicinal-product-name-part-type#TrademarkOrCompanyPart

// ── Name Usage (jurisdiction) ──
* name.usage ^short = "Country and jurisdiction where the name applies."
* name.usage.country.coding 1..1
* name.usage.country.coding.system 1..1
* name.usage.country.coding.code 1..1
* name.usage.country.coding.display 1..1
* name.usage.language.coding 1..1
* name.usage.language.coding.system 1..1
* name.usage.language.coding.code 1..1
* name.usage.language.coding.display 1..1

// ── Cross-references ──
* description ^short = "General description of the medicinal product."
* indication ^short = "Narrative text of the authorized indication(s)."
* packagedMedicinalProduct ^short = "Package representation for the product."
* comprisedOf ^short = "Manufactured items that are part of this product."
* ingredient ^short = "The ingredients of this medicinal product."
