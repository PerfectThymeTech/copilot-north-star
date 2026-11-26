# Implementation Plan: Target Architecture

**Branch**: `011-target-architecture` | **Date**: 2026-11-26 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `specs/011-target-architecture/spec.md`

## Summary

Turn section 02 (`docs/02-target-architecture`) into the architecture overview home: a high-level, visual summary of the whole target architecture for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork across sections 03 to 11. It shows the key components, integrations, and dependencies in the five constitution layers, and it links the section that owns each detail instead of restating it. All current section 02 content is treated as immature and rewritten. Copilot Studio stays out of scope, and the commercial cloud and a single production tenant are assumed.

### Pages and diagrams

- Rewrite `index.md`: a platform summary, the seven components at a glance, the architecture-on-a-page poster (D-02-02), a hero illustration, a reading path, a "where the detail lives" table, and roles.
- Add seven view pages (research R1):
  - **context and capabilities**: capabilities, scope boundary, six architecture principles, 19 decisions at a glance;
  - **logical architecture**: the component model and the building block catalog, with 44 building blocks in seven tables;
  - **solution architecture**: products by boundary, the license baseline, the single tenant and residency, and the quality attributes;
  - **integrations**: 11 integration paths, with links to the section 08 worked examples;
  - **dependencies and maturity**: internal, Microsoft, and organizational dependencies, and building blocks by stage;
  - **data, identity, and security flows**: seven trust boundaries, the Microsoft-connected services, five reference flows, AI outside the platform, client surfaces and devices;
  - **operations, governance, and adoption**: six program functions and the currency rule.
- Every page carries a generic Mermaid diagram and a product-specific diagram in the reference style, which makes 16 diagrams, D-02-01 to D-02-16. The old D-02-01 to D-02-03 are replaced, and `solution-overview.drawio.svg` is deleted (research R13).
- The overview also carries D-02-17, "North Star enterprise architecture": the eleven sections as numbered cards around the seven components, with the five maturity stages and their stage gates along the bottom (implementation request 2026-11-26; research R13).
- The poster uses one color band per component and official icons; labeled neutral shapes are used where no official icon exists, and the bands stay legible in grayscale.
- Four AI-generated illustrations are added as editable SVG compositions: the image model draws only an icon-free background, and official icons are placed on top unmodified (research R14).

### Decisions

Clarification decisions (spec, 2026-11-26):
- **Structure and names**:
  - seven view pages;
  - the seven component names are kept;
  - about 42 building blocks plus six program functions, under a coverage rule that every one of the 75 content pages of sections 03 to 11 is reachable;
  - the catalog lives in section 02, with the traceability view as a compact index.
- **Content**:
  - 15 to 20 curated decisions;
  - the poster on the overview;
  - about four illustrations;
  - the full end-state view, with preview items drawn like any other building block;
  - a license baseline of Microsoft 365 E5 plus Microsoft 365 Copilot, plus Microsoft Agent 365 for premium agent controls;
  - a Microsoft-connected services boundary;
  - a quality attributes table;
  - currency through the section 11 process;
  - five to seven platform principles, with section 01 linked;
  - client surfaces and managed devices;
  - an "AI outside the platform" boundary;
  - glossary additions only for new terms;
  - a single tenant, with no worked example of section 02's own.

Plan-phase decisions (asked one per research finding; recorded in the spec Clarifications as "plan decision 2026-11-26"):
- Microsoft Learn documents OpenAI-operated models as a Microsoft subprocessor and SpaceXAI models as an independent processor for Cowork, and section 05 mentions neither. They are added to section 05 compliance and privacy as a minimal factual change with a decision record. Section 02 shows them in the Microsoft-connected services boundary (research R6).
- All seven component names stay, despite the Learn renaming to "Microsoft Copilot" (research R2).

Analysis decisions (asked one per finding in `/speckit-analyze` on 2026-11-26; recorded in the spec as "analysis decision 2026-11-26"):
- the glossary's eighth architecture components row "Adoption and enablement" becomes the adoption program function: it is removed from the glossary components table, and the traceability view lists it as "Adoption program" in a separate program functions table (I1, revised in the second pass);
- the North Star default for OpenAI-operated models is on, like Anthropic models (DR-060); SpaceXAI models stay off until evaluated (DR-123); DR-134 records both (U1);
- the poster is a grid: component color bands as rows, the seven trust boundaries as titled columns, and each building block in its cell (U2);
- the maturity view shows what each stage adds: Scale and Agentic enterprise extend existing building blocks and program functions (I2);
- principle 1 links DR-008 and DR-087, and principle 2 links DR-058 and DR-062 (I3);
- Microsoft Agent 365 is primary in the Control plane, with its secondary roles named (C1);
- the catalog's Detail cell adds "also" links where the detail spans sections (C2);
- section 02 uses the owning section's terms, with combined names allowed; only real conflicts between sections 03 to 11 are corrected, with a decision record (A1);
- each illustration is one SVG, both source and displayed image, with a JPEG background about 1200 pixels wide, at most about 400 KB (U3);
- the baseline is stated once above the catalog, and "(needs <plan>)" marks only extra plans (I4);
- 19 decisions at a glance (I5);
- Cowork's surfaces stay inside "Cowork tasks with approval" (I6);
- one revalidation item names each preview or Frontier building block and each one that needs a plan beyond the baseline (A2);
- the same-change rule goes under "Ownership and one home per topic" in the contributing guide (U4).

Second analysis pass (2026-11-26; recorded in the spec as "analysis decision 2026-11-26, second pass"):
- the traceability view keeps exactly the seven components in its first table, which the validator checks, and adds a "Program functions" table for all six program functions; no validator change (I1);
- section 05 gets the minimal consistent set for the new provider defaults: the compliance and privacy settings table, recommendation, EU Data Boundary statement, known limitation, and D-05-18 step; two control baseline rows; the section 05 overview's defaults sentence; DR-060 amended by DR-134 (I2);
- the traceability rows link the catalog at the end of the Capability cell (U1);
- the poster's placement of the AI outside the platform entries and of building blocks that span boundaries is decided in T033 and explained in the Description (U2);
- a rename found by the name check is applied to every section 02 page and diagram in the same task (U3).

Third analysis pass (2026-11-26; recorded in the spec as "analysis decision 2026-11-26, third pass"):
- Cowork in-country storage cites S-105 (not S-100); the quality attributes cite the registered Retrieval API (S-340) and Agent 365 tag limit (S-087) sources; S-551 (Microsoft Entra directory service limits) and S-552 (Endpoint DLP paste restrictions) are reserved; S-549 and S-550 are registered as used in 02 and 05 (C1);
- the tag rule and the final check cover "analysis decision" as well as "decided" and "plan decision" (I1);
- the overview's "Where the detail lives" table is "Question | Section" with nine rows (I2);
- Pillow, installed from the PyPI mirror, prepares the illustration backgrounds (U1).

Fourth analysis pass (2026-11-26; recorded in the spec as "analysis decision 2026-11-26, fourth pass"):
- every product shown in a section 02 diagram or illustration is named in a catalog product cell: Microsoft Sentinel (Threat protection and incident response), Microsoft Entra Internet Access (Managed devices), Azure Key Vault and Azure Monitor with Application Insights (Custom integration components) (I1).

Fifth analysis pass (2026-11-26; recorded in the spec as "analysis decision 2026-11-26, fifth pass"):
- the glossary definition of Microsoft-connected services and the connected services steps in D-02-14 and the poster name each service's documented processor role (Microsoft subprocessor, independent processor, or Microsoft as controller) instead of "their own terms" (I1; amended in the sixth pass to add "not documented");
- DR-133 describes the traceability change as the second pass decided it: a component table with seven rows and a separate program functions table (I2).

Sixth analysis pass (2026-11-26; recorded in the spec as "analysis decision 2026-11-26, sixth pass"):
- the processor role is given as Microsoft documents it, adding "not documented" for Cowork browsing, in the glossary definition, both step 6 texts, and the connected services table (I1).

### Research findings resolved without a new decision

- **SLA**: the financially backed SLA covers only Microsoft 365 Copilot prompts on Microsoft-hosted models. Cowork, Agent 365, Copilot Chat for unlicensed users, connectors, Work IQ, and the Copilot APIs have no SLA entry; the quality attributes table says so (research R7).
- **Service limits**: documented limits are cited, and undocumented ones are stated as gaps (research R7).
- **Icons**: no official icon exists for Microsoft 365 Copilot, Purview, Defender XDR, Defender for Cloud Apps, the Microsoft 365 apps, Edge, Viva Insights, Microsoft Graph, or the Microsoft 365 admin center. These use labeled neutral shapes or generic glyphs (research R13).
- **Preview status**: Shadow AI discovery is public preview (Frontier), and third-party agent observability is Frontier preview; both are labeled (research R9).

### Cross-section edits (FR-001)

- Related-sections links to section 02 in the section overviews 03, 04, 05, 07, 09, and 11.
- Section 05: the two model providers and their North Star defaults in `compliance-and-privacy.md` (settings table, recommendation, EU Data Boundary statement, known limitation, D-05-18 step), `control-baseline.md` (two rows), and the section 05 overview's defaults sentence.
- The README section 02 row, and its sentence naming the poster D-02-02.
- The contributing guide: topic lookup, follow-up table (FR-016), and the same-change rule.
- The appendix registers:
  - glossary: four new terms, and the "Adoption and enablement" row removed from the architecture components table;
  - traceability: seven component rows updated, and a second "Program functions" table with six rows replacing the eighth row;
  - diagram index: D-02-01 to D-02-16;
  - source register: S-534 to S-552, plus refreshed notes;
  - decision log: DR-133 to DR-136;
  - revalidation checklist: section 02 items.
- Section 01 is not edited.
- No validator change is needed.

## Technical Context

**Language/Version**: Markdown (GFM), Mermaid, draw.io (`.drawio.svg`, uncompressed XML), SVG compositions for illustrations, PowerShell 7+ for validation

**Primary Dependencies**: None at runtime. Authoring aids, none committed:
- the draw.io VS Code extension;
- the session-local reference diagram helper (`gen_reference.py`), extended with per-group fill colors for the poster;
- the image generation tool for icon-free illustration backgrounds;
- `resvg` for PNG renders;
- Pillow, installed from the PyPI mirror, to scale illustration backgrounds and save them as JPEG.

**Storage**:
- Files in the Git repository.
- Illustrations in `docs/02-target-architecture/images/`, as SVG compositions with a JPEG background, at most about 400 KB each.
- Icon sets in the ignored `docs/assets/icons/` (Azure, Microsoft Entra, Microsoft 365, Power Platform).

**Testing**: `tools/validate-docs.ps1` (unchanged), plus the coverage check and reader tests in [quickstart.md](./quickstart.md)

**Target Platform**: GitHub rendering of Markdown, Mermaid, and SVG

**Project Type**: Documentation set

**Performance Goals**: N/A for the documentation. Reader goals come from the spec (SC-001 to SC-014); for example, 9 of 10 building blocks are placed correctly in 15 minutes, and the poster is explained in three sentences after 5 minutes.

**Constraints**:
- **Scope**:
  - Copilot Studio appears only as a scope label.
  - The commercial cloud and a single production tenant are assumed; multiple tenants are not mentioned.
- **Icons**: official icons only, unmodified and never committed as sets. Illustrations never contain model-drawn icons.
- **Length**: about 400 to 900 words per page; going over requires a `length-justification`.
- **Folder and title**: the folder name `02-target-architecture` and the title "Target architecture" stay; the seven component names stay.
- **One home per topic**: section 02 is the single home of the architecture overview, namely:
  - the component model and building block catalog;
  - integration paths;
  - dependencies;
  - trust boundaries;
  - quality attributes;
  - architecture principles and decisions at a glance.

  It links sections 03 to 11 for every detail and restates no configuration, threshold, target, decision right, risk tier rule, stage criterion, KPI definition, price, or procedure.
- **Licensing**: named by plan, never priced.
- **Third parties**: third-party systems are named by category; tools without a Microsoft requirement are labeled "the organization's choice".
- **Confidentiality**: no customer data, tenant identifiers, real dates, personal data, or secrets.

**Scale/Scope**:
- 8 pages in section 02 (1 rewritten, 7 new).
- 16 diagrams (8 generic, 8 product-specific) and 4 illustrations.
- Minimal edits to six section overviews (the section 05 overview also updates its defaults sentence), two further section 05 pages (compliance and privacy, control baseline), the README, the contributing guide, and the appendix.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.2.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Every building block names the Microsoft product or capability that realizes it, and links the owning page in sections 03 to 11 that states how it is configured and operated at scale. Integration paths, dependencies, trust boundaries, and quality attributes name the products and their status. | Pass |
| II. Visual-first, two tiers, official icons, editable sources | Each page has a Mermaid diagram and a reference-style `.drawio.svg`, and the poster D-02-02 uses official icons. Illustrations are editable SVG compositions with official icons placed on top unmodified, and are labeled illustrative. This plan carries the design views the workflow gate requires: a generic Mermaid view, the product-specific view D-02-02 (linked; produced by the tasks), and a traceability view ([Design Views](#design-views)). The spec, plan, and docs are approved together in the pull request, which is held while the D-02-02 link fails. | Pass at approval |
| III. Layered, consistent views and traceability | Pages follow the five layers. The seven component names and the building block names are identical across pages, diagrams, the glossary, and the traceability view. New building blocks trace to a component, an owning page, and requirements. | Pass |
| IV. Secure, governed, compliant by design | Seven trust boundaries with control families linked to section 05; the Microsoft-connected services boundary with processor roles and EU Data Boundary status; AI outside the platform with its discovery and blocking controls; managed devices; Zero Trust and least privilege stated as the default posture with links to section 05. | Pass |
| V. Scalable, phased, measurable | Building blocks by maturity stage, program functions with owners, a quality attributes table, and the currency process. | Pass |
| Source accuracy, naming, decision records | Claims verified on Learn on 2026-11-26 ([research.md](./research.md)). Decision records cover the page set and component names, the new model providers, the principles and decisions, and the illustration method. | Pass |
| Accessibility and confidentiality | Alt text, Steps lists, grayscale-legible bands and illustrations; placeholders only. | Pass |
| Conventional Commits and PR compliance check | Applied to commits and the PR. | Pass |

No violations. Complexity Tracking is not required.

**Post-design re-check (after Phase 1)**: Pass.
- The page contract reuses the section 11 page contract with section 02 values.
- The artifact formats keep tables short: one row per building block, path, dependency, boundary, flow, or function.
- The data model reuses the glossary roles, the section 10 maturity stages and capability unlock table, the section 05 control families, and the section 08 integration patterns instead of defining new ones.
- Microsoft facts, North Star choices, and the organization's choices are labeled separately.
- Where Microsoft documentation is silent or inconsistent, the pages say so with the verification date (research "Gaps" and "Inconsistencies").
- No NEEDS CLARIFICATION remains in the Technical Context.

## Design Views

Added under the constitution's workflow gate: "A specification or plan MUST NOT be approved unless it includes the diagrams required by Principle II and a traceability view required by Principle III".

### Generic design view: the target architecture section

**Tier**: generic

```mermaid
flowchart LR
  IX["Overview: components at a glance, poster, reading path<br/>index.md"]
  CC["Context and capabilities: principles, decisions<br/>context-and-capabilities.md"]
  LA["Logical architecture: building block catalog<br/>logical-architecture.md"]
  SA["Solution architecture: products, licensing, tenant, quality attributes<br/>solution-architecture.md"]
  IN["Integrations: 11 paths<br/>integrations.md"]
  DM["Dependencies and maturity<br/>dependencies-and-maturity.md"]
  FL["Data, identity, and security flows<br/>data-identity-security-flows.md"]
  OP["Operations, governance, and adoption: program functions<br/>operations-governance-adoption.md"]
  S03["Sections 03 to 11: single homes of the detail"]
  IX --> CC --> LA --> SA
  LA --> IN
  LA --> DM
  SA --> FL
  LA --> OP
  LA -->|"building block owning pages"| S03
  IN --> S03
  DM --> S03
  FL --> S03
  OP -->|"program functions"| S03
```

**Legend**: Rectangles are section 02 pages, or the sections they link to; arrows are the reading path and the links to the owning pages.

**Caption**: Supports the decision on how section 02 is split into pages and how each page routes readers to the single homes in sections 03 to 11.

**Description**:
- The overview leads to the context and capabilities page, then to the logical architecture with its building block catalog, then to the solution architecture.
- The logical architecture branches to the integrations, the dependencies and maturity, and the operations, governance, and adoption pages.
- The solution architecture leads to the data, identity, and security flows.
- Building block owning pages, integration paths, dependencies, flows, and program functions all link to their single homes in sections 03 to 11.

### Product-specific design view

**Tier**: product-specific

The product-specific view is D-02-02, "Architecture on a page": [architecture-on-a-page.drawio.svg](../../docs/02-target-architecture/diagrams/architecture-on-a-page.drawio.svg). The tasks produce it, and the pull request, which approves the spec, plan, and docs together, is held while this link fails.

It is a grid: the seven components are color band rows, crossed by the seven trust boundaries as titled columns, with the main building blocks and official icons in the cells:
- Microsoft Entra ID, Microsoft Agent 365, Microsoft Intune, Microsoft Sentinel, Microsoft Foundry, Azure API Management, and Azure Bot Service;
- labeled neutral shapes for Microsoft 365 Copilot, Microsoft Purview, Microsoft Defender XDR, and the Microsoft 365 apps;
- the main integrations;
- the seven trust boundaries.

The overview adds a second product-specific view, D-02-17, "North Star enterprise architecture": [enterprise-architecture.drawio.svg](../../docs/02-target-architecture/diagrams/enterprise-architecture.drawio.svg). It places the eleven sections as numbered cards around the seven components (Observability as a column) and shows the five maturity stages with their stage gates along the bottom (implementation request 2026-11-26).

### Traceability view

| Requirements | Page | Diagrams | Microsoft products realizing it |
|---|---|---|---|
| FR-001, FR-002, FR-007 | `index.md` | D-02-01, D-02-02 | All seven components (poster) |
| FR-009 (layer 1), FR-015 | `context-and-capabilities.md` | D-02-03, D-02-04 | Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, Microsoft Agent 365, Microsoft Entra, Microsoft Purview |
| FR-008, FR-009 (layer 2), FR-020 | `logical-architecture.md` | D-02-05, D-02-06 | Every building block's realizing product (44) |
| FR-009 (layer 3), FR-021 | `solution-architecture.md` | D-02-07, D-02-08 | Microsoft 365 service, Microsoft Entra ID, Microsoft Purview, Microsoft Defender, Microsoft Agent 365, Microsoft Intune, Azure (API Management, Bot Service, Foundry), Microsoft 365 Multi-Geo, EU Data Boundary |
| FR-010, FR-024 | `integrations.md` | D-02-09, D-02-10 | Microsoft Graph, Work IQ, Copilot connectors, remote MCP servers, Azure API Management, Microsoft Foundry, Azure Bot Service, Agent 365 connected platforms |
| FR-011, FR-012 | `dependencies-and-maturity.md` | D-02-11, D-02-12 | Licenses (Microsoft 365 E5, Microsoft 365 Copilot, Microsoft Agent 365 or Microsoft 365 E7, Copilot Credits), section 10 stages |
| FR-013, FR-022, FR-023 | `data-identity-security-flows.md` | D-02-13, D-02-14 | Microsoft Entra ID and Conditional Access, Microsoft Intune, Microsoft Edge for Business, Microsoft Purview, Microsoft Defender XDR and Defender for Cloud Apps, Microsoft Agent 365, AI providers setting |
| FR-014, FR-017 (currency) | `operations-governance-adoption.md` | D-02-15, D-02-16 | Microsoft 365 admin center, Microsoft Agent 365, Microsoft Purview, Viva Insights, cost management |
| FR-016, FR-017, FR-018, FR-019 | Cross-section edits and registers | — | — |

The component-level traceability stays in `docs/12-appendix/traceability.md` (seven component rows plus the aligned adoption row), which links the section 02 catalog.

## Project Structure

### Documentation (this feature)

```text
specs/011-target-architecture/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── architecture-page.md        # Page contract (front matter, pages, rules, deferred entries, illustrations, length)
│   └── architecture-artifacts.md   # Table formats: components at a glance, reading path, detail routing, roles, principles, decisions, catalog, products by boundary, quality attributes, integration paths, dependencies, stages, boundaries, connected services, flows, AI outside the platform, program functions
├── checklists/
│   └── requirements.md
└── tasks.md                        # Created by /speckit-tasks
```

### Source Code (repository root)

```text
docs/
├── 02-target-architecture/
│   ├── index.md                              # Rewritten overview: components at a glance, poster, hero illustration, reading path, detail routing, roles
│   ├── context-and-capabilities.md           # New: capabilities, scope boundary, principles, decisions at a glance (US1)
│   ├── logical-architecture.md               # New: component model, building block catalog (US1, US4)
│   ├── solution-architecture.md              # New: products by boundary, license baseline, tenant and residency, quality attributes (US1, US3)
│   ├── integrations.md                       # New: integration paths, third-party agents, worked example links (US2)
│   ├── dependencies-and-maturity.md          # New: dependencies, building blocks by stage (US2, US5)
│   ├── data-identity-security-flows.md       # New: trust boundaries, connected services, reference flows, AI outside the platform, client surfaces and devices (US3)
│   ├── operations-governance-adoption.md     # New: program functions, currency rule (US5)
│   ├── diagrams/                             # 8 reference-style .drawio.svg (solution-overview.drawio.svg deleted)
│   └── images/                               # 4 illustration SVG compositions
├── 03-licensing-and-cost/index.md, 04-governance-operating-model/index.md, 05-security-compliance-responsible-ai/index.md,
│   07-adoption-change/index.md, 09-measurement-kpis/index.md, 11-continuous-evaluation/index.md   # Related-sections link to section 02
├── 05-security-compliance-responsible-ai/compliance-and-privacy.md   # OpenAI-operated models and SpaceXAI models (plan decision); also control-baseline.md and the section 05 index.md defaults
├── README.md                                 # Section 02 row purpose; D-02-02 sentence
├── contributing.md                           # Topic lookup, follow-up table, same-change rule (under "Ownership and one home per topic")
└── 12-appendix/
    ├── glossary.md                  # Building block, Program function, Microsoft-connected services, AI outside the platform; "Adoption and enablement" row removed from components
    ├── source-register.md           # New ids from S-534; refreshed notes (S-115, S-221, S-230, S-317)
    ├── diagram-index.md             # D-02-01 … D-02-16
    ├── decision-log.md              # DR-133 to DR-136
    ├── traceability.md              # Seven component rows updated, catalog link in the Capability cell; Program functions table (six rows)
    └── revalidation-checklist.md    # Section 02 building block statuses, quality attributes, connected services, icons
```

**Structure Decision**: Keep the foundation layout and folder name. Deepen section 02 with flat pages in its folder, one reader question per page (research R1). Cross-section content goes only where its single home already is (research R15).

## Complexity Tracking

No constitution violations; nothing to justify.
