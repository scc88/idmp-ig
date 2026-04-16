// ────────────────────────────────────────────────────────────
// PARACETAMOL — Level 1: Product Identity
// ────────────────────────────────────────────────────────────

Instance: Org-AcmePharma
InstanceOf: OrganizationUvIdmp
Usage: #example
Title: "Organization: Acme Pharma (MAH)"
Description: "Example Marketing Authorization Holder."
* identifier.system = "https://spor.ema.europa.eu/omswi"
* identifier.value = "ORG10000"
* active = true
* type = $organization-type#prov "Healthcare Provider" // placeholder, would use MAH code
* name = "Acme Pharmaceuticals Ltd."
* contact.address.line = "123 Pharma Way"
* contact.address.city = "London"
* contact.address.country = "UK"

Instance: MedicinalProduct-Paracetamol-500
InstanceOf: MedicinalProductDefinitionUvIdmp
Usage: #example
Title: "Medicinal Product: Paracetamol 500mg Tablet"
Description: "Paracetamol 500mg tablet product definition."
* identifier.system = "http://ema.europa.eu/fhir/mpId"
* identifier.value = "UK-10000-12345"
* type = $medicinal-product-type#MedicinalProduct "Medicinal Product"
* domain = $medicinal-product-domain#Human "Human use"
* status = $publication-status#active "Active"
* combinedPharmaceuticalDoseForm = $edqm#10219000 "Tablet"
* legalStatusOfSupply = $legal-status-of-supply#100000072084 "Medicinal product subject to medical prescription"
* classification.coding = $atc#N02BE01 "paracetamol"
* name.productName = "Paracetamol Acme 500 mg tablets"
* name.part[0].part = "Paracetamol"
* name.part[=].type = $medicinal-product-name-part-type#ScientificNamePart "Scientific Name Part"
* name.part[1].part = "Acme"
* name.part[=].type = $medicinal-product-name-part-type#InventedNamePart "Invented Name Part"
* name.part[2].part = "500 mg"
* name.part[=].type = $medicinal-product-name-part-type#StrengthPart "Strength Part"
* name.part[3].part = "tablets"
* name.part[=].type = $medicinal-product-name-part-type#DoseFormPart "Dose Form Part"
* name.usage.country = $m49#826 "United Kingdom of Great Britain and Northern Ireland"
* name.usage.language = urn:ietf:bcp:47#en "English"

Instance: Authorization-Paracetamol
InstanceOf: RegulatedAuthorizationUvIdmp
Usage: #example
Title: "Regulated Authorization: Paracetamol"
Description: "Marketing authorization for Paracetamol 500mg."
* identifier.system = "http://mhra.gov.uk/authorizationNumber"
* identifier.value = "PL 12345/0001"
* subject = Reference(MedicinalProduct-Paracetamol-500)
* type = $regulated-authorization-type#MarketingAuthorization "Marketing Authorization"
* region = $m49#826 "United Kingdom of Great Britain and Northern Ireland"
* status = $publication-status#active "Active"
* holder = Reference(Org-AcmePharma)

Instance: Bundle-IDMP-Level1-Paracetamol
InstanceOf: BundleIdmpLevel1
Usage: #example
Title: "Bundle: Level 1 Identity (Paracetamol)"
Description: "A Level 1 IDMP Bundle for Paracetamol."
* type = #collection
* timestamp = "2026-04-16T10:00:00Z"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:68cf7b31-92ce-4eaf-bacc-3d0d82937ee3"
* entry[0].fullUrl = "http://example.org/Organization/Org-AcmePharma"
* entry[0].resource = Org-AcmePharma
* entry[1].fullUrl = "http://example.org/MedicinalProductDefinition/MedicinalProduct-Paracetamol-500"
* entry[1].resource = MedicinalProduct-Paracetamol-500
* entry[2].fullUrl = "http://example.org/RegulatedAuthorization/Authorization-Paracetamol"
* entry[2].resource = Authorization-Paracetamol

// ────────────────────────────────────────────────────────────
// PARACETAMOL — Level 2: Product Composition
// ────────────────────────────────────────────────────────────

Instance: Substance-Paracetamol
InstanceOf: SubstanceDefinitionUvIdmp
Usage: #example
Title: "Substance: Paracetamol (UNII)"
Description: "Paracetamol substance definition with UNII."
* identifier.system = $unii
* identifier.value = "362O9ITL9D"
* status = $publication-status#active "Active"
* structure.molecularFormula = "C8H9NO2"
* name[0].name = "PARACETAMOL"
* name[0].type.coding.system = "http://hl7.org/fhir/substance-name-type"
* name[0].type.coding.code = #INN
* name[0].type.coding.display = "INN"
* name[1].name = "ACETAMINOPHEN"
* name[1].type.coding.system = "http://hl7.org/fhir/substance-name-type"
* name[1].type.coding.code = #USAN
* name[1].type.coding.display = "USAN"

Instance: Ingredient-Paracetamol-500
InstanceOf: IngredientUvIdmp
Usage: #example
Title: "Ingredient: Paracetamol 500mg"
Description: "Active ingredient paracetamol 500mg."
* status = #active
* role = $ingredient-role#100000072072 "Active"
* for = Reference(ManufacturedItem-Paracetamol-Tablet)
* substance.code.concept.coding[0].system = $unii
* substance.code.concept.coding[0].code = #"362O9ITL9D"
* substance.code.concept.coding[0].display = "PARACETAMOL"
* substance.strength.presentationRatio.numerator.value = 500
* substance.strength.presentationRatio.numerator.unit = "mg"
* substance.strength.presentationRatio.numerator.system = $ucum
* substance.strength.presentationRatio.numerator.code = #mg
* substance.strength.presentationRatio.denominator.value = 1
* substance.strength.presentationRatio.denominator.unit = "tablet"
* substance.strength.presentationRatio.denominator.system = $edqm
* substance.strength.presentationRatio.denominator.code = #15054000
* substance.strength.referenceStrength.substance.concept.coding.system = $unii
* substance.strength.referenceStrength.substance.concept.coding.code = #"362O9ITL9D"
* substance.strength.referenceStrength.strengthRatio.numerator.value = 500
* substance.strength.referenceStrength.strengthRatio.numerator.unit = "mg"
* substance.strength.referenceStrength.strengthRatio.numerator.system = $ucum
* substance.strength.referenceStrength.strengthRatio.numerator.code = #mg
* substance.strength.referenceStrength.strengthRatio.denominator.value = 1

Instance: ManufacturedItem-Paracetamol-Tablet
InstanceOf: ManufacturedItemDefinitionUvIdmp
Usage: #example
Title: "Manufactured Item: Paracetamol Tablet"
Description: "The physical paracetamol tablet."
* status = #active
* manufacturedDoseForm = $edqm#10219000 "Tablet"
* unitOfPresentation = $edqm#15054000 "Tablet"
* manufacturer = Reference(Org-AcmePharma)

Instance: AdministrableProduct-Paracetamol-Oral
InstanceOf: AdministrableProductDefinitionUvIdmp
Usage: #example
Title: "Administrable Product: Paracetamol Oral"
Description: "The administrable form of paracetamol."
* identifier.system = "http://ema.europa.eu/fhir/phpId"
* identifier.value = "PhPID-12345"
* status = #active
* formOf = Reference(MedicinalProduct-Paracetamol-500)
* administrableDoseForm = $edqm#10219000 "Tablet"
* producedFrom = Reference(ManufacturedItem-Paracetamol-Tablet)
* routeOfAdministration.code = $edqm#20053000 "Oral use"

Instance: PackagedProduct-Paracetamol-Blister
InstanceOf: PackagedProductDefinitionUvIdmp
Usage: #example
Title: "Packaged Product: Paracetamol 30 Tablets"
Description: "A box containing 30 paracetamol tablets in a blister."
* identifier.system = "https://gs1.org/gtin"
* identifier.value = "0501234567890"
* type = $package-type#100000155527 "Chemical" // Simplified
* status = #active
* packageFor = Reference(MedicinalProduct-Paracetamol-500)
* packaging.type = $package-type#100000073498 "Box"
* packaging.quantity = 1
* packaging.packaging.type = $package-type#100000073496 "Blister"
* packaging.packaging.quantity = 3
* packaging.packaging.containedItem.item.reference = Reference(ManufacturedItem-Paracetamol-Tablet)
* packaging.packaging.containedItem.amount.value = 10

Instance: Bundle-IDMP-Level2-Paracetamol
InstanceOf: BundleIdmpLevel2
Usage: #example
Title: "Bundle: Level 2 Composition (Paracetamol)"
Description: "A Level 2 IDMP Bundle for Paracetamol, including Level 1 and Composition."
* type = #collection
* timestamp = "2026-04-16T10:00:00Z"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:68cf7b31-92ce-4eaf-bacc-3d0d82937ee4"
* entry[0].fullUrl = "http://example.org/Organization/Org-AcmePharma"
* entry[0].resource = Org-AcmePharma
* entry[1].fullUrl = "http://example.org/MedicinalProductDefinition/MedicinalProduct-Paracetamol-500"
* entry[1].resource = MedicinalProduct-Paracetamol-500
* entry[2].fullUrl = "http://example.org/RegulatedAuthorization/Authorization-Paracetamol"
* entry[2].resource = Authorization-Paracetamol
* entry[3].fullUrl = "http://example.org/ManufacturedItemDefinition/ManufacturedItem-Paracetamol-Tablet"
* entry[3].resource = ManufacturedItem-Paracetamol-Tablet
* entry[4].fullUrl = "http://example.org/AdministrableProductDefinition/AdministrableProduct-Paracetamol-Oral"
* entry[4].resource = AdministrableProduct-Paracetamol-Oral
* entry[5].fullUrl = "http://example.org/PackagedProductDefinition/PackagedProduct-Paracetamol-Blister"
* entry[5].resource = PackagedProduct-Paracetamol-Blister
* entry[6].fullUrl = "http://example.org/Ingredient/Ingredient-Paracetamol-500"
* entry[6].resource = Ingredient-Paracetamol-500
* entry[7].fullUrl = "http://example.org/SubstanceDefinition/Substance-Paracetamol"
* entry[7].resource = Substance-Paracetamol

// ────────────────────────────────────────────────────────────
// PARACETAMOL — Level 3: Clinical Use
// ────────────────────────────────────────────────────────────

Instance: Indication-Paracetamol-Pain
InstanceOf: ClinicalUseDefinitionIndicationUvIdmp
Usage: #example
Title: "Clinical Use: Paracetamol Indication"
Description: "Therapeutic indication for paracetamol (mild to moderate pain)."
* subject = Reference(MedicinalProduct-Paracetamol-500)
* indication.diseaseSymptomProcedure = $sct#22253000 "Pain"
* indication.intendedEffect.concept.coding.system = "http://snomed.info/sct" // Simplified
* indication.intendedEffect.concept.coding.code = #12345

Instance: Bundle-IDMP-Level3-Paracetamol
InstanceOf: BundleIdmpLevel3
Usage: #example
Title: "Bundle: Level 3 Clinical Use (Paracetamol)"
Description: "A Level 3 IDMP Bundle for Paracetamol."
* type = #collection
* timestamp = "2026-04-16T10:00:00Z"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:68cf7b31-92ce-4eaf-bacc-3d0d82937ee5"
* entry[0].fullUrl = "http://example.org/Organization/Org-AcmePharma"
* entry[0].resource = Org-AcmePharma
* entry[1].fullUrl = "http://example.org/MedicinalProductDefinition/MedicinalProduct-Paracetamol-500"
* entry[1].resource = MedicinalProduct-Paracetamol-500
* entry[2].fullUrl = "http://example.org/RegulatedAuthorization/Authorization-Paracetamol"
* entry[2].resource = Authorization-Paracetamol
* entry[3].fullUrl = "http://example.org/ManufacturedItemDefinition/ManufacturedItem-Paracetamol-Tablet"
* entry[3].resource = ManufacturedItem-Paracetamol-Tablet
* entry[4].fullUrl = "http://example.org/AdministrableProductDefinition/AdministrableProduct-Paracetamol-Oral"
* entry[4].resource = AdministrableProduct-Paracetamol-Oral
* entry[5].fullUrl = "http://example.org/PackagedProductDefinition/PackagedProduct-Paracetamol-Blister"
* entry[5].resource = PackagedProduct-Paracetamol-Blister
* entry[6].fullUrl = "http://example.org/Ingredient/Ingredient-Paracetamol-500"
* entry[6].resource = Ingredient-Paracetamol-500
* entry[7].fullUrl = "http://example.org/SubstanceDefinition/Substance-Paracetamol"
* entry[7].resource = Substance-Paracetamol
* entry[8].fullUrl = "http://example.org/ClinicalUseDefinition/Indication-Paracetamol-Pain"
* entry[8].resource = Indication-Paracetamol-Pain
