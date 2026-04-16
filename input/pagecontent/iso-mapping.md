<!-- ISO MAPPING -->

<h2 style="font-size:1.35em; font-weight:700; color:#111827; margin-bottom:8px;">ISO to FHIR Mapping</h2>
<p style="color:#374151; font-size:.94em; line-height:1.7; margin-bottom:28px;">This implementation guide maps the conceptual data elements defined in the ISO IDMP standards to concrete FHIR R5 resources. The mappings below provide a reference for technical implementers and data analysts translating existing IDMP data dictionaries into FHIR payloads.</p>

<h3 style="font-size:1.15em; font-weight:700; color:#111827; margin-bottom:12px;">ISO 11615: Regulated Medicinal Product Information</h3>

<table style="width:100%; border-collapse:collapse; font-size:.84em; margin-bottom:32px;">
  <thead><tr style="background:#003087; color:#fff;">
    <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left; width:45%;">ISO Concept</th>
    <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left;">FHIR Resource & Element</th>
  </tr></thead>
  <tbody>
    <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;">Medicinal Product Identifier (MPID)</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">MedicinalProductDefinition.identifier</code></td></tr>
    <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;">Proprietary Name</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">MedicinalProductDefinition.name.part[InventedNamePart]</code></td></tr>
    <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;">Non-proprietary Name (INN)</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">MedicinalProductDefinition.name.part[ScientificNamePart]</code></td></tr>
    <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;">Marketing Authorization</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">RegulatedAuthorization</code></td></tr>
    <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;">Marketing Authorization Holder (MAH)</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">RegulatedAuthorization.holder</code> (refers to Organization)</td></tr>
    <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;">ATC Classification</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">MedicinalProductDefinition.classification</code></td></tr>
    <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;">Pack Component Identifier (PCID)</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">PackagedProductDefinition.identifier</code></td></tr>
  </tbody>
</table>

<h3 style="font-size:1.15em; font-weight:700; color:#111827; margin-bottom:12px;">ISO 11616: Pharmaceutical Product Information</h3>

<table style="width:100%; border-collapse:collapse; font-size:.84em; margin-bottom:32px;">
  <thead><tr style="background:#003087; color:#fff;">
    <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left; width:45%;">ISO Concept</th>
    <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left;">FHIR Resource & Element</th>
  </tr></thead>
  <tbody>
    <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;">Pharmaceutical Product Identifier (PhPID)</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">AdministrableProductDefinition.identifier</code></td></tr>
    <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;">Administrable Dose Form</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">AdministrableProductDefinition.administrableDoseForm</code></td></tr>
    <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;">Route of Administration</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">AdministrableProductDefinition.routeOfAdministration</code></td></tr>
  </tbody>
</table>

<h3 style="font-size:1.15em; font-weight:700; color:#111827; margin-bottom:12px;">ISO 11238: Substances</h3>

<table style="width:100%; border-collapse:collapse; font-size:.84em; margin-bottom:32px;">
  <thead><tr style="background:#003087; color:#fff;">
    <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left; width:45%;">ISO Concept</th>
    <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left;">FHIR Resource & Element</th>
  </tr></thead>
  <tbody>
    <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;">Global Substance ID (GSID / UNII)</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">SubstanceDefinition.identifier</code></td></tr>
    <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;">Substance Name (INN/USAN)</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">SubstanceDefinition.name.name</code></td></tr>
    <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;">Molecular Formula</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">SubstanceDefinition.structure.molecularFormula</code></td></tr>
    <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;">Role (Active, Excipient)</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">Ingredient.role</code></td></tr>
    <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;">Reference Strength</td><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">Ingredient.substance.strength.referenceStrength</code></td></tr>
  </tbody>
</table>
