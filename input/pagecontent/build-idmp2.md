<!-- IDMP LEVEL 2 — Build Guide -->

<div style="background:#fffbeb; border:1px solid #fde68a; border-left:4px solid #d97706; border-radius:8px; padding:12px 18px; margin-bottom:24px; font-size:.85em; color:#78350f; display:flex; gap:10px; align-items:flex-start;">
  <span style="flex-shrink:0; font-size:1em;">📋</span>
  <span><strong>Pre-requisites:</strong> Before starting Level 2, ensure you have completed <a href="build-idmp1.html" style="color:#92400e; font-weight:600;">Level 1 Product Identity</a> for the product. Level 2 <em>extends</em> Level 1 — it does not replace it.</span>
</div>

<h2 style="font-size:1.35em; font-weight:700; color:#111827; margin-bottom:8px;">What is IDMP Level 2?</h2>
<p style="color:#374151; font-size:.94em; line-height:1.7; margin-bottom:16px;">Level 2 extends the product identity with <strong>full composition data</strong> — the manufactured item, administrable product, ingredients, substances, and packaging. This enables supply chain systems, formulary managers, and regulatory databases to query products by substance, dose form, strength, or GTIN.</p>

<div style="margin-bottom:8px;"><span style="font-size:.75em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#9ca3af;">You will add these FHIR resources (on top of Level 1)</span></div>
<div style="display:flex; flex-wrap:wrap; gap:8px; margin-bottom:28px;">
  <span style="background:#f9fafb; border:1px solid #e5e7eb; color:#6b7280; font-size:.78em; font-weight:600; padding:4px 12px; border-radius:99px;">🏢 Organization + 💊 MedicinalProductDefinition + 📜 RegulatedAuthorization (from Level 1)</span>
  <span style="background:#ecfdf5; border:1px solid #a7f3d0; color:#047857; font-size:.78em; font-weight:600; padding:4px 12px; border-radius:99px;">🔬 ManufacturedItemDefinition</span>
  <span style="background:#ecfdf5; border:1px solid #a7f3d0; color:#047857; font-size:.78em; font-weight:600; padding:4px 12px; border-radius:99px;">💉 AdministrableProductDefinition</span>
  <span style="background:#ecfdf5; border:1px solid #a7f3d0; color:#047857; font-size:.78em; font-weight:600; padding:4px 12px; border-radius:99px;">📦 PackagedProductDefinition</span>
  <span style="background:#ecfdf5; border:1px solid #a7f3d0; color:#047857; font-size:.78em; font-weight:600; padding:4px 12px; border-radius:99px;">🧪 Ingredient</span>
  <span style="background:#ecfdf5; border:1px solid #a7f3d0; color:#047857; font-size:.78em; font-weight:600; padding:4px 12px; border-radius:99px;">⚗️ SubstanceDefinition</span>
</div>

<!-- RESOURCE CHAIN VISUAL -->
<div style="background:#f9fafb; border:1px solid #e5e7eb; border-radius:8px; padding:18px 20px; margin-bottom:28px;">
  <div style="font-size:.72em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#9ca3af; margin-bottom:12px;">How the Level 2 resources connect</div>
  <div style="font-size:.8em;">
    <div style="margin-bottom:8px;">
      <span style="background:#0891b2; color:#fff; padding:5px 12px; border-radius:6px; font-weight:600;">Organization</span>
    </div>
    <div style="border-left:2px solid #e5e7eb; margin-left:14px; padding-left:14px; margin-bottom:8px;">
      <span style="color:#6b7280; font-size:.85em; font-style:italic; margin-right:8px;">holder of</span>
      <span style="background:#2563eb; color:#fff; padding:5px 12px; border-radius:6px; font-weight:600;">RegulatedAuthorization</span>
    </div>
    <div style="border-left:2px solid #e5e7eb; margin-left:14px; padding-left:14px; margin-bottom:8px;">
      <span style="color:#6b7280; font-size:.85em; font-style:italic; margin-right:8px;">subject is</span>
      <span style="background:#003087; color:#fff; padding:5px 12px; border-radius:6px; font-weight:600;">MedicinalProductDefinition</span>
    </div>
    <div style="border-left:2px solid #e5e7eb; margin-left:38px; padding-left:14px; margin-bottom:8px;">
      <span style="color:#6b7280; font-size:.85em; font-style:italic; margin-right:8px;">packaged as</span>
      <span style="background:#7c3aed; color:#fff; padding:5px 12px; border-radius:6px; font-weight:600;">PackagedProductDefinition</span>
    </div>
    <div style="border-left:2px solid #e5e7eb; margin-left:62px; padding-left:14px;">
      <div style="margin-bottom:16px;">
        <div style="margin-bottom:8px;">
          <span style="color:#6b7280; font-size:.85em; font-style:italic; margin-right:8px;">contains</span>
          <span style="background:#16a34a; color:#fff; padding:5px 12px; border-radius:6px; font-weight:600;">ManufacturedItemDefinition</span>
        </div>
        <div style="border-left:2px solid #e5e7eb; margin-left:32px; padding-left:14px;">
          <span style="color:#6b7280; font-size:.85em; font-style:italic; margin-right:8px;">made of</span>
          <span style="background:#d97706; color:#fff; padding:5px 12px; border-radius:6px; font-weight:600;">Ingredient</span>
          <span style="color:#9ca3af; margin:0 6px;">→</span>
          <span style="background:#d97706; color:#fff; padding:5px 12px; border-radius:6px; font-weight:600;">SubstanceDefinition</span>
        </div>
      </div>
      <div>
        <div style="margin-bottom:8px;">
          <span style="color:#6b7280; font-size:.85em; font-style:italic; margin-right:8px;">administered as</span>
          <span style="background:#16a34a; color:#fff; padding:5px 12px; border-radius:6px; font-weight:600;">AdministrableProductDefinition</span>
        </div>
      </div>
    </div>
  </div>
</div>

<hr style="border:none; border-top:1px solid #e5e7eb; margin:28px 0;"/>

<h2 style="font-size:1.35em; font-weight:700; color:#111827; margin-bottom:20px;">Step-by-Step Workflow</h2>

<!-- STEP 1 -->
<div style="display:flex; gap:16px; margin-bottom:20px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">1</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Build the ManufacturedItemDefinition</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7; margin-bottom:14px;">Describe the physical item: the tablet, capsule, solution, or device that is manufactured. Use <strong>EDQM standard terms</strong> for the dose form and unit of presentation.</p>
      <table style="width:100%; border-collapse:collapse; font-size:.84em; margin-bottom:14px;">
        <thead><tr style="background:#003087; color:#fff;">
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left; width:35%;">Field</th>
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left;">What to enter</th>
        </tr></thead>
        <tbody>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">manufacturedDoseForm</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">EDQM term (e.g. "Film-coated tablet")</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">unitOfPresentation</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">e.g. "Tablet"</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">manufacturer</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Reference to Organization (if different from MAH)</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</div>

<!-- STEP 2 -->
<div style="display:flex; gap:16px; margin-bottom:20px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">2</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Define Ingredients and SubstanceDefinitions</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7; margin-bottom:14px;">For each ingredient (active and key excipients), create an <strong>Ingredient</strong> resource linked to a <strong>SubstanceDefinition</strong>. Use <strong>FDA UNII</strong> codes for substance identification and <strong>INN/USAN</strong> for naming.</p>
      <table style="width:100%; border-collapse:collapse; font-size:.84em; margin-bottom:14px;">
        <thead><tr style="background:#003087; color:#fff;">
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left; width:35%;">Ingredient Field</th>
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left;">What to enter</th>
        </tr></thead>
        <tbody>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">role</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Active / Excipient / Adjuvant</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">substance.code</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Reference to SubstanceDefinition</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">substance.strength.presentationRatio</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">e.g. 500 mg per 1 tablet (UCUM units)</td></tr>
        </tbody>
      </table>
      <table style="width:100%; border-collapse:collapse; font-size:.84em; margin-bottom:14px;">
        <thead><tr style="background:#003087; color:#fff;">
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left; width:35%;">SubstanceDefinition Field</th>
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left;">What to enter</th>
        </tr></thead>
        <tbody>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">identifier</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">FDA UNII code (e.g. 362O9ITL9D for paracetamol)</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">name[0].name</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">INN name (e.g. "paracetamol")</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">name[1].name</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">USAN name (e.g. "acetaminophen")</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">structure.molecularFormula</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">C₈H₉NO₂</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</div>

<!-- STEP 3 -->
<div style="display:flex; gap:16px; margin-bottom:20px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">3</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Build the AdministrableProductDefinition</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7; margin-bottom:14px;">The administrable product describes the form in which the product reaches the patient. This may be identical to the manufactured item (e.g. tablet → oral) or differ (e.g. powder → reconstituted solution for injection).</p>
      <table style="width:100%; border-collapse:collapse; font-size:.84em; margin-bottom:14px;">
        <thead><tr style="background:#003087; color:#fff;">
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left; width:35%;">Field</th>
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left;">What to enter</th>
        </tr></thead>
        <tbody>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">identifier</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">PhPID (Pharmaceutical Product Identifier)</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">administrableDoseForm</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">EDQM term for the administrable form</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">routeOfAdministration.code</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">e.g. "Oral use"</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">producedFrom</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Reference to ManufacturedItemDefinition</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</div>

<!-- STEP 4 -->
<div style="display:flex; gap:16px; margin-bottom:20px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">4</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Build the PackagedProductDefinition</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7; margin-bottom:14px;">Describe the full packaging hierarchy: outermost packaging → inner containers → individual items. Assign GTIN/NTIN identifiers for supply chain traceability.</p>
      <div style="background:#f9fafb; border:1px solid #e5e7eb; border-radius:6px; padding:12px 16px; margin-bottom:12px;">
        <div style="font-size:.72em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#9ca3af; margin-bottom:8px;">Example packaging hierarchy</div>
        <div style="font-size:.78em; font-family:ui-monospace,'SF Mono',monospace; color:#374151; line-height:1.9;">
          PackagedProductDefinition<br/>
          &nbsp;&nbsp;.packaging (outermost: Carton)<br/>
          &nbsp;&nbsp;&nbsp;&nbsp;.packaging (inner: Blister strip)<br/>
          &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.containedItem → ManufacturedItemDefinition (30 tablets)
        </div>
      </div>
    </div>
  </div>
</div>

<!-- STEP 5 -->
<div style="display:flex; gap:16px; margin-bottom:28px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">5</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Link all resources and validate</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7; margin-bottom:14px;">Ensure all references are correctly linked and add all resources to the Level 2 Bundle. Validate against the Level 2 profile.</p>
      <div style="background:#fefce8; border:1px solid #fef08a; border-left:4px solid #eab308; border-radius:8px; padding:14px 18px;">
        <div style="font-size:.72em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#854d0e; margin-bottom:6px;">Consult Local Guidance</div>
        <p style="font-size:.88em; color:#713f12; line-height:1.7; margin:0;">Always consult your local regulator's implementation guidance. While this IG defines the complete set of Level 2 resources, some regulators require the full chain, whereas others may only mandate a subset.</p>
      </div>
    </div>
  </div>
</div>

<hr style="border:none; border-top:1px solid #e5e7eb; margin:28px 0;"/>

<h2 style="font-size:1.1em; font-weight:700; color:#111827; margin-bottom:12px;">What's next?</h2>
<div style="display:grid; grid-template-columns:1fr 1fr; gap:14px;">
  <a href="build-idmp3.html" style="text-decoration:none; background:#fff; border:1px solid #bfdbfe; border-left:4px solid #2563eb; border-radius:8px; padding:16px 20px; display:block;">
    <div style="font-size:.72em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#2563eb; margin-bottom:4px;">Next →</div>
    <div style="font-weight:700; color:#111827; margin-bottom:4px;">Level 3 Clinical Use</div>
    <div style="font-size:.82em; color:#6b7280;">Add structured indications, contraindications, and interactions for clinical decision support.</div>
  </a>
  <a href="build-idmp1.html" style="text-decoration:none; background:#f9fafb; border:1px solid #e5e7eb; border-radius:8px; padding:16px 20px; display:block;">
    <div style="font-size:.72em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#6b7280; margin-bottom:4px;">← Previous</div>
    <div style="font-weight:700; color:#111827; margin-bottom:4px;">Level 1 Product Identity</div>
    <div style="font-size:.82em; color:#6b7280;">Return to the product identity level if you need to revisit the foundation.</div>
  </a>
</div>
