<div style="background:#eff6ff; border:1px solid #bfdbfe; border-left:4px solid #2563eb; border-radius:8px; padding:12px 18px; margin-bottom:24px; font-size:.85em; color:#1e40af; display:flex; gap:10px; align-items:flex-start;">
  <span style="flex-shrink:0; font-size:1em;">📋</span>
  <span><strong>New to IDMP?</strong> Before building IDMP data, read this overview, consult the <a href="iso-mapping.html" style="color:#1e40af; font-weight:600;">ISO-FHIR Mapping</a>, and review the <a href="terminology.html" style="color:#1e40af; font-weight:600;">Terminology</a> reference.</span>
</div>

The **Build IDMP** section provides step-by-step instructions for creating valid IDMP datasets at each maturity level, from basic product identity (Level 1) through to structured clinical use data (Level 3). It also describes the [Connected Ecosystem](build-idmp4.html) vision for API integration.

IDMP data is not a single resource but a collection of interlinked FHIR resources. Depending on the **IDMP Level** being implemented, different resources are required.

### Core IDMP Resources

<table style="width:100%; border-collapse:collapse; border:1px solid #d0d0d0; font-size:14px; margin-bottom:24px;">
  <thead>
    <tr style="background-color:#003087; color:#ffffff;">
      <th style="padding:12px; border:1px solid #d0d0d0; text-align:left; width:28%;">Resource</th>
      <th style="padding:12px; border:1px solid #d0d0d0; text-align:left; width:42%;">Role in IDMP Context</th>
      <th style="padding:12px; border:1px solid #d0d0d0; text-align:center; width:10%;">L1</th>
      <th style="padding:12px; border:1px solid #d0d0d0; text-align:center; width:10%;">L2</th>
      <th style="padding:12px; border:1px solid #d0d0d0; text-align:center; width:10%;">L3</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td style="padding:10px; border:1px solid #d0d0d0;"><strong>Organization</strong></td>
      <td style="padding:10px; border:1px solid #d0d0d0;">The MAH, manufacturer, or regulatory authority.</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
    </tr>
    <tr style="background:#f9fafb;">
      <td style="padding:10px; border:1px solid #d0d0d0;"><strong>MedicinalProductDefinition</strong></td>
      <td style="padding:10px; border:1px solid #d0d0d0;">The product anchor: MPID, name, type, classification, marketing status.</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
    </tr>
    <tr>
      <td style="padding:10px; border:1px solid #d0d0d0;"><strong>RegulatedAuthorization</strong></td>
      <td style="padding:10px; border:1px solid #d0d0d0;">The marketing authorization: number, holder, validity, legal basis.</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
    </tr>
    <tr style="background:#f9fafb;">
      <td style="padding:10px; border:1px solid #d0d0d0;"><strong>ManufacturedItemDefinition</strong></td>
      <td style="padding:10px; border:1px solid #d0d0d0;">Physical item: dose form, unit of presentation, physical properties.</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">—</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
    </tr>
    <tr>
      <td style="padding:10px; border:1px solid #d0d0d0;"><strong>AdministrableProductDefinition</strong></td>
      <td style="padding:10px; border:1px solid #d0d0d0;">Administrable form: PhPID, route of administration, dose form as given.</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">—</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
    </tr>
    <tr style="background:#f9fafb;">
      <td style="padding:10px; border:1px solid #d0d0d0;"><strong>PackagedProductDefinition</strong></td>
      <td style="padding:10px; border:1px solid #d0d0d0;">Packaging hierarchy with PCID, GTIN, shelf life, storage conditions.</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">—</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
    </tr>
    <tr>
      <td style="padding:10px; border:1px solid #d0d0d0;"><strong>Ingredient</strong></td>
      <td style="padding:10px; border:1px solid #d0d0d0;">Links substance to product with role, strength, and reference strength.</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">—</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
    </tr>
    <tr style="background:#f9fafb;">
      <td style="padding:10px; border:1px solid #d0d0d0;"><strong>SubstanceDefinition</strong></td>
      <td style="padding:10px; border:1px solid #d0d0d0;">Chemical definition: UNII code, INN/USAN name, molecular formula.</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">—</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
    </tr>
    <tr>
      <td style="padding:10px; border:1px solid #d0d0d0;"><strong>ClinicalUseDefinition</strong></td>
      <td style="padding:10px; border:1px solid #d0d0d0;">Indications, contraindications, interactions, and warnings.</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">—</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">—</td>
      <td style="padding:10px; border:1px solid #d0d0d0; text-align:center;">✅</td>
    </tr>
  </tbody>
</table>

### Select Your Implementation Path

*   **[Level 1: Product Identity](build-idmp1.html)**
    *   *Focus*: Establishing the global product record.
    *   *Key Features*: MPID, product name with INN/strength/dose form parts, ATC classification, marketing authorization, MAH.
*   **[Level 2: Product Composition](build-idmp2.html)**
    *   *Focus*: Full product description for regulatory and supply chain use.
    *   *Key Features*: Level 1 + manufactured item, administrable product (PhPID), ingredients with UNII-coded substances, packaging with GTIN.
*   **[Level 3: Clinical Use](build-idmp3.html)**
    *   *Focus*: Structured clinical data for decision support.
    *   *Key Features*: Level 2 + indications, contraindications, interactions, warnings.
*   **[Level 4: Connected Ecosystem](build-idmp4.html)**
    *   *Focus*: API patterns and cross-system integration.
    *   *Key Features*: Query patterns, ePI linkage, pharmacovigilance integration, supply chain APIs.
