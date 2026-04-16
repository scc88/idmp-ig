<!-- IDMP LEVEL 4 — Connected Ecosystem (Guidance Only) -->

<div style="background:#eff6ff; border:1px solid #bfdbfe; border-left:4px solid #2563eb; border-radius:8px; padding:12px 18px; margin-bottom:24px; font-size:.85em; color:#1e40af; display:flex; gap:10px; align-items:flex-start;">
  <span style="flex-shrink:0; font-size:1em;">ℹ️</span>
  <span><strong>Guidance Only:</strong> Level 4 is non-normative. It provides architectural guidance and use-case patterns for connecting IDMP data to broader health ecosystems. No formal FHIR profiles or OperationDefinitions are defined at this level.</span>
</div>

<h2 style="font-size:1.35em; font-weight:700; color:#111827; margin-bottom:8px;">What is IDMP Level 4?</h2>
<p style="color:#374151; font-size:.94em; line-height:1.7; margin-bottom:28px;">Level 4 describes how IDMP data — structured at Levels 1–3 — integrates with the broader health data ecosystem. It covers API query patterns, cross-IG linkage, and integration with pharmacovigilance, supply chain, and clinical systems.</p>

<h2 style="font-size:1.2em; font-weight:700; color:#111827; margin-bottom:16px;">Integration Patterns</h2>

<div style="display:grid; grid-template-columns:1fr 1fr; gap:14px; margin-bottom:36px;">
  <div style="background:#fff; border:1px solid #e5e7eb; border-radius:10px; padding:24px; position:relative; overflow:hidden;">
    <div style="position:absolute; top:0; left:0; right:0; height:4px; background:#2563eb;"></div>
    <div style="font-size:1.4em; margin-bottom:10px; margin-top:4px;">📱</div>
    <div style="font-weight:700; color:#111827; font-size:1em; margin-bottom:6px;">ePI Integration</div>
    <p style="font-size:.82em; color:#6b7280; line-height:1.5;">Link the IDMP product dataset to the electronic Product Information (ePI) IG. The ePI Composition.subject references MedicinalProductDefinition — creating a direct bridge between the label narrative and structured product data.</p>
  </div>
  <div style="background:#fff; border:1px solid #e5e7eb; border-radius:10px; padding:24px; position:relative; overflow:hidden;">
    <div style="position:absolute; top:0; left:0; right:0; height:4px; background:#ef4444;"></div>
    <div style="font-size:1.4em; margin-bottom:10px; margin-top:4px;">⚠️</div>
    <div style="font-weight:700; color:#111827; font-size:1em; margin-bottom:6px;">Pharmacovigilance (ICSR)</div>
    <p style="font-size:.82em; color:#6b7280; line-height:1.5;">IDMP-identified products can be directly referenced in Individual Case Safety Reports (ICSRs) using their MPID, ensuring adverse event reports are unambiguously linked to the correct product.</p>
  </div>
  <div style="background:#fff; border:1px solid #e5e7eb; border-radius:10px; padding:24px; position:relative; overflow:hidden;">
    <div style="position:absolute; top:0; left:0; right:0; height:4px; background:#10b981;"></div>
    <div style="font-size:1.4em; margin-bottom:10px; margin-top:4px;">📦</div>
    <div style="font-weight:700; color:#111827; font-size:1em; margin-bottom:6px;">Supply Chain</div>
    <p style="font-size:.82em; color:#6b7280; line-height:1.5;">GTIN-coded PackagedProductDefinition resources enable track-and-trace. Query for therapeutic alternatives by substance + dose form during drug shortages.</p>
  </div>
  <div style="background:#fff; border:1px solid #e5e7eb; border-radius:10px; padding:24px; position:relative; overflow:hidden;">
    <div style="position:absolute; top:0; left:0; right:0; height:4px; background:#f59e0b;"></div>
    <div style="font-size:1.4em; margin-bottom:10px; margin-top:4px;">🩺</div>
    <div style="font-weight:700; color:#111827; font-size:1em; margin-bottom:6px;">Clinical Decision Support</div>
    <p style="font-size:.82em; color:#6b7280; line-height:1.5;">EHR systems can query IDMP data via FHIR APIs to retrieve UNII-coded ingredients for allergy checking, ClinicalUseDefinitions for interaction screening, and ATC codes for therapeutic alternatives.</p>
  </div>
</div>

<h2 style="font-size:1.2em; font-weight:700; color:#111827; margin-bottom:16px;">Recommended API Patterns</h2>

<div style="background:#f9fafb; border:1px solid #e5e7eb; border-radius:8px; padding:18px 20px; margin-bottom:28px;">
  <div style="font-size:.72em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#9ca3af; margin-bottom:12px;">Example FHIR Queries</div>
  <div style="font-size:.82em; font-family:ui-monospace,'SF Mono',monospace; color:#374151; line-height:2.2;">
    <div style="margin-bottom:8px;">
      <span style="color:#6b7280;">// Find product by MPID</span><br/>
      GET /MedicinalProductDefinition?identifier=MPID-12345
    </div>
    <div style="margin-bottom:8px;">
      <span style="color:#6b7280;">// Find products containing a substance (by UNII)</span><br/>
      GET /Ingredient?substance-code=http://fdasis.nlm.nih.gov|362O9ITL9D&amp;_include=Ingredient:for
    </div>
    <div style="margin-bottom:8px;">
      <span style="color:#6b7280;">// Find all packages for a product (with GTIN)</span><br/>
      GET /PackagedProductDefinition?package-for=MedicinalProductDefinition/123
    </div>
    <div>
      <span style="color:#6b7280;">// Find contraindications for a product</span><br/>
      GET /ClinicalUseDefinition?type=contraindication&amp;subject=MedicinalProductDefinition/123
    </div>
  </div>
</div>

<hr style="border:none; border-top:1px solid #e5e7eb; margin:28px 0;"/>

<div style="display:grid; grid-template-columns:1fr; gap:14px;">
  <a href="build-idmp3.html" style="text-decoration:none; background:#f9fafb; border:1px solid #e5e7eb; border-radius:8px; padding:16px 20px; display:block;">
    <div style="font-size:.72em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#6b7280; margin-bottom:4px;">← Previous</div>
    <div style="font-weight:700; color:#111827; margin-bottom:4px;">Level 3 Clinical Use</div>
    <div style="font-size:.82em; color:#6b7280;">Return to the clinical use data level.</div>
  </a>
</div>
