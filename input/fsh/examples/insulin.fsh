// ────────────────────────────────────────────────────────────
// INSULIN — Level 2: Product Composition (Example)
// ────────────────────────────────────────────────────────────

Instance: MedicinalProduct-Insulin
InstanceOf: MedicinalProductDefinitionUvIdmp
Usage: #example
Title: "Medicinal Product: Insulin Glargine"
Description: "Insulin glargine 100 U/mL solution for injection."
* identifier.system = "http://ema.europa.eu/fhir/mpId"
* identifier.value = "EU-10000-INSULIN"
* type = $medicinal-product-type#MedicinalProduct "Medicinal Product"
* domain = $medicinal-product-domain#Human "Human use"
* status = $publication-status#active "Active"
* combinedPharmaceuticalDoseForm = $edqm#11201000 "Solution for injection"
* legalStatusOfSupply = $legal-status-of-supply#100000072084 "Medicinal product subject to medical prescription"
* classification.coding = $atc#A10AE04 "insulin glargine"
* name.productName = "Lantus 100 units/ml solution for injection"
* name.part[0].part = "Insulin glargine"
* name.part[=].type = $medicinal-product-name-part-type#ScientificNamePart "Scientific Name Part"
* name.part[1].part = "Lantus"
* name.part[=].type = $medicinal-product-name-part-type#InventedNamePart "Invented Name Part"
* name.part[2].part = "100 units/ml"
* name.part[=].type = $medicinal-product-name-part-type#StrengthPart "Strength Part"
* name.part[3].part = "Solution for injection"
* name.part[=].type = $medicinal-product-name-part-type#DoseFormPart "Dose Form Part"
* name.usage.country = $m49#150 "Europe" // general region
* name.usage.language = urn:ietf:bcp:47#en "English"

Instance: Substance-InsulinGlargine
InstanceOf: SubstanceDefinitionUvIdmp
Usage: #example
Title: "Substance: Insulin Glargine"
Description: "Insulin glargine substance definition."
* identifier.system = $unii
* identifier.value = "2ZM8CX04VZ"
* status = $publication-status#active "Active"
* name[0].name = "INSULIN GLARGINE"
* name[0].type.coding.system = "http://hl7.org/fhir/substance-name-type"
* name[0].type.coding.code = #INN
* name[0].type.coding.display = "INN"
* name[1].name = "INSULIN GLARGINE"
* name[1].type.coding.system = "http://hl7.org/fhir/substance-name-type"
* name[1].type.coding.code = #USAN
* name[1].type.coding.display = "USAN"

// Simplified additional resources for insulin
Instance: Bundle-IDMP-Level2-Insulin
InstanceOf: BundleIdmpLevel2
Usage: #example
Title: "Bundle: Level 2 Composition (Insulin)"
Description: "A Level 2 IDMP Bundle containing insulin."
* type = #collection
* timestamp = "2026-04-16T10:00:00Z"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:68cf7b31-92ce-4eaf-bacc-3d0d82937e11"
* entry[0].fullUrl = "http://example.org/Organization/Org-AcmePharma"
* entry[0].resource = Org-AcmePharma
* entry[1].fullUrl = "http://example.org/MedicinalProductDefinition/MedicinalProduct-Insulin"
* entry[1].resource = MedicinalProduct-Insulin
* entry[2].fullUrl = "http://example.org/RegulatedAuthorization/Authorization-Paracetamol" // Borrowing auth for example
* entry[2].resource = Authorization-Paracetamol
* entry[3].fullUrl = "http://example.org/ManufacturedItemDefinition/ManufacturedItem-Paracetamol-Tablet" // Dummy for bundle validation
* entry[3].resource = ManufacturedItem-Paracetamol-Tablet
* entry[4].fullUrl = "http://example.org/AdministrableProductDefinition/AdministrableProduct-Paracetamol-Oral"
* entry[4].resource = AdministrableProduct-Paracetamol-Oral
* entry[5].fullUrl = "http://example.org/PackagedProductDefinition/PackagedProduct-Paracetamol-Blister"
* entry[5].resource = PackagedProduct-Paracetamol-Blister
* entry[6].fullUrl = "http://example.org/Ingredient/Ingredient-Paracetamol-500" // Requires ingredient...
* entry[6].resource = Ingredient-Paracetamol-500
* entry[7].fullUrl = "http://example.org/SubstanceDefinition/Substance-InsulinGlargine"
* entry[7].resource = Substance-InsulinGlargine
