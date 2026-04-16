<!-- IDMP LEVEL 1 — Build Guide | Target: regulatory/business users -->

<!-- HEADER NOTE -->
<div style="background:#eff6ff; border:1px solid #bfdbfe; border-left:4px solid #2563eb; border-radius:8px; padding:12px 18px; margin-bottom:24px; font-size:.85em; color:#1e40af; display:flex; gap:10px; align-items:flex-start;">
  <span style="flex-shrink:0; font-size:1em;">📋</span>
  <span><strong>Pre-requisites:</strong> Ensure you have access to your regulatory master data (authorization certificates, product names, ATC codes). See <a href="gettingstarted.html#prerequisites" style="color:#1e40af; font-weight:600;">Prerequisites</a> for details.</span>
</div>

<!-- WHAT IS LEVEL 1 -->
<h2 style="font-size:1.35em; font-weight:700; color:#111827; margin-bottom:8px;">What is IDMP Level 1?</h2>
<p style="color:#374151; font-size:.94em; line-height:1.7; margin-bottom:16px;">IDMP Level 1 establishes the <strong>global product identity</strong>. It captures the minimum set of structured data needed to uniquely identify a medicinal product in any jurisdiction: the product name, MPID, ATC classification, marketing authorization, and the organization responsible.</p>

<div style="margin-bottom:8px;"><span style="font-size:.75em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#9ca3af;">FHIR resources in Level 1</span></div>
<div style="display:flex; flex-wrap:wrap; gap:8px; margin-bottom:28px;">
  <span style="background:#eff6ff; border:1px solid #bfdbfe; color:#1d4ed8; font-size:.78em; font-weight:600; padding:4px 12px; border-radius:99px;">🏢 Organization</span>
  <span style="background:#eff6ff; border:1px solid #bfdbfe; color:#1d4ed8; font-size:.78em; font-weight:600; padding:4px 12px; border-radius:99px;">💊 MedicinalProductDefinition</span>
  <span style="background:#eff6ff; border:1px solid #bfdbfe; color:#1d4ed8; font-size:.78em; font-weight:600; padding:4px 12px; border-radius:99px;">📜 RegulatedAuthorization</span>
</div>

<!-- RESOURCE CHAIN VISUAL -->
<div style="background:#f9fafb; border:1px solid #e5e7eb; border-radius:8px; padding:18px 20px; margin-bottom:28px;">
  <div style="font-size:.72em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#9ca3af; margin-bottom:12px;">How the Level 1 resources connect</div>
  <div style="font-size:.8em;">
    <div style="margin-bottom:8px;">
      <span style="background:#0891b2; color:#fff; padding:5px 12px; border-radius:6px; font-weight:600;">Organization</span>
      <span style="color:#6b7280; font-size:.85em; font-style:italic; margin-left:8px;">(MAH)</span>
    </div>
    <div style="border-left:2px solid #e5e7eb; margin-left:14px; padding-left:14px; margin-bottom:8px;">
      <span style="color:#6b7280; font-size:.85em; font-style:italic; margin-right:8px;">holder of</span>
      <span style="background:#2563eb; color:#fff; padding:5px 12px; border-radius:6px; font-weight:600;">RegulatedAuthorization</span>
    </div>
    <div style="border-left:2px solid #e5e7eb; margin-left:14px; padding-left:14px;">
      <span style="color:#6b7280; font-size:.85em; font-style:italic; margin-right:8px;">subject is</span>
      <span style="background:#003087; color:#fff; padding:5px 12px; border-radius:6px; font-weight:600;">MedicinalProductDefinition</span>
    </div>
  </div>
</div>

<hr style="border:none; border-top:1px solid #e5e7eb; margin:28px 0;"/>

<!-- STEPS -->
<h2 style="font-size:1.35em; font-weight:700; color:#111827; margin-bottom:20px;">Step-by-Step Workflow</h2>

<!-- STEP 1 -->
<div style="display:flex; gap:16px; margin-bottom:20px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">1</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Gather your regulatory master data</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7; margin-bottom:14px;">Before authoring any FHIR resources, collect the structured data from your regulatory and product management systems. This data already exists — you are structuring it, not inventing it.</p>
      <table style="width:100%; border-collapse:collapse; font-size:.84em; margin-bottom:10px;">
        <thead><tr style="background:#003087; color:#fff;">
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left; width:40%;">Data item</th>
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left;">Where to find it</th>
        </tr></thead>
        <tbody>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;">Marketing Authorisation Holder (MAH) legal name</td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Authorization certificate / SPOR OMS</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;">Organization identifier (DUNS, SPOR OrgID)</td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Corporate systems / SPOR OMS</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;">Authorization number and date</td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Authorization certificate</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;">Product name (INN + brand + strength + dose form)</td><td style="padding:9px 12px; border:1px solid #d0d0d0;">The approved label / Product master data</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;">ATC classification code</td><td style="padding:9px 12px; border:1px solid #d0d0d0;">WHO ATC/DDD Index</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;">Country/jurisdiction of authorization</td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Authorization certificate</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</div>

<!-- STEP 2 -->
<div style="display:flex; gap:16px; margin-bottom:20px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">2</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Create the Organization resource(s)</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7; margin-bottom:14px;">Create one <strong>Organization</strong> resource for each legal entity — typically the <strong>Marketing Authorization Holder (MAH)</strong> and optionally the manufacturer. The Organization is referenced by other resources, so build it first.</p>
      <table style="width:100%; border-collapse:collapse; font-size:.84em; margin-bottom:14px;">
        <thead><tr style="background:#003087; color:#fff;">
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left; width:30%;">Field</th>
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left;">What to enter</th>
        </tr></thead>
        <tbody>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">identifier</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">DUNS number, SPOR OrgID, or national equivalent</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">name</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Full legal name as it appears on the authorization</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">type</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Marketing Authorization Holder / Manufacturer</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">contact.address</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Physical or postal address</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</div>

<!-- STEP 3 -->
<div style="display:flex; gap:16px; margin-bottom:20px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">3</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Build the MedicinalProductDefinition</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7; margin-bottom:14px;">This is the central anchor of the IDMP record. It carries the MPID, product name, ATC classification, domain, and marketing status.</p>
      <table style="width:100%; border-collapse:collapse; font-size:.84em; margin-bottom:14px;">
        <thead><tr style="background:#003087; color:#fff;">
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left; width:30%;">Field</th>
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left;">What to enter</th>
        </tr></thead>
        <tbody>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">identifier</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">MPID — the Medicinal Product Identifier (ISO 11615)</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">name.productName</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Full product name: "Paracetamol 500 mg tablets"</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">name.part[InventedNamePart]</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Brand/proprietary name (e.g. "Tylenol")</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">name.part[ScientificNamePart]</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">INN name (e.g. "paracetamol")</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">name.part[StrengthPart]</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Strength (e.g. "500 mg")</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">classification</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">ATC code (e.g. N02BE01)</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">domain</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Human / Veterinary</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">type</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Authorized / Investigational</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</div>

<!-- STEP 4 -->
<div style="display:flex; gap:16px; margin-bottom:20px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">4</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Create the RegulatedAuthorization</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7; margin-bottom:14px;">The RegulatedAuthorization captures the product license: authorization number, holder, validity period, and regulatory basis.</p>
      <table style="width:100%; border-collapse:collapse; font-size:.84em; margin-bottom:14px;">
        <thead><tr style="background:#003087; color:#fff;">
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left; width:30%;">Field</th>
          <th style="padding:9px 12px; border:1px solid #d0d0d0; text-align:left;">What to enter</th>
        </tr></thead>
        <tbody>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">identifier</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Marketing authorization number</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">subject</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Reference to the MedicinalProductDefinition</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">holder</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Reference to the MAH Organization</td></tr>
          <tr style="background:#f9fafb;"><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">region</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Country of authorization (ISO 3166-1)</td></tr>
          <tr><td style="padding:9px 12px; border:1px solid #d0d0d0;"><code style="font-size:.8em; color:#0891b2;">validityPeriod</code></td><td style="padding:9px 12px; border:1px solid #d0d0d0;">Start and end dates (or indefinite)</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</div>

<!-- STEP 5 -->
<div style="display:flex; gap:16px; margin-bottom:28px; align-items:flex-start;">
  <div style="flex-shrink:0; width:36px; height:36px; border-radius:50%; background:#003087; color:#fff; display:flex; align-items:center; justify-content:center; font-size:.85em; font-weight:700; margin-top:2px;">5</div>
  <div style="flex:1; background:#fff; border:1px solid #e5e7eb; border-radius:8px; overflow:hidden;">
    <div style="padding:14px 20px 10px; border-bottom:1px solid #e5e7eb; background:#f9fafb;"><div style="font-weight:700; color:#111827; font-size:.97em;">Assemble the Bundle and validate</div></div>
    <div style="padding:14px 20px;">
      <p style="font-size:.88em; color:#374151; line-height:1.7; margin-bottom:14px;">Add all three resources to a FHIR <code style="font-size:.8em; color:#0891b2;">Bundle</code> of type <code style="font-size:.8em; color:#0891b2;">collection</code>. Each entry must have a <code style="font-size:.8em; color:#0891b2;">fullUrl</code> (UUID or resolvable URL).</p>
      <div style="background:#dcfce7; border:1px solid #bbf7d0; border-left:3px solid #16a34a; border-radius:6px; padding:10px 14px; font-size:.82em; color:#14532d; display:flex; gap:10px; align-items:flex-start;">
        <span style="flex-shrink:0;">✅</span>
        <span><strong>Validate:</strong> Run the completed Bundle against the <a href="StructureDefinition-Bundle-idmp-level1.html" style="color:#15803d; font-weight:600;">Level 1 FHIR Profile</a>. Fix any errors before submission. Full examples are in the <a href="artifacts.html" style="color:#15803d; font-weight:600;">Artifacts</a> section.</span>
      </div>
    </div>
  </div>
</div>

<hr style="border:none; border-top:1px solid #e5e7eb; margin:28px 0;"/>

<!-- WHAT'S NEXT -->
<h2 style="font-size:1.1em; font-weight:700; color:#111827; margin-bottom:12px;">What's next?</h2>
<div style="display:grid; grid-template-columns:1fr 1fr; gap:14px;">
  <a href="build-idmp2.html" style="text-decoration:none; background:#fff; border:1px solid #bfdbfe; border-left:4px solid #2563eb; border-radius:8px; padding:16px 20px; display:block;">
    <div style="font-size:.72em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#2563eb; margin-bottom:4px;">Next →</div>
    <div style="font-weight:700; color:#111827; margin-bottom:4px;">Level 2 Product Composition</div>
    <div style="font-size:.82em; color:#6b7280;">Add structured ingredients, substances, dose forms, and packaging — enabling supply chain and formulary management.</div>
  </a>
  <a href="build-overview.html" style="text-decoration:none; background:#f9fafb; border:1px solid #e5e7eb; border-radius:8px; padding:16px 20px; display:block;">
    <div style="font-size:.72em; font-weight:700; text-transform:uppercase; letter-spacing:.1em; color:#6b7280; margin-bottom:4px;">← Back</div>
    <div style="font-weight:700; color:#111827; margin-bottom:4px;">Build Overview</div>
    <div style="font-size:.82em; color:#6b7280;">Return to the overview to compare all four implementation levels.</div>
  </a>
</div>
