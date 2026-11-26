# Quickstart: Validate the Target Architecture

**Plan**: [plan.md](./plan.md) | **Contracts**: [architecture-page.md](./contracts/architecture-page.md), [architecture-artifacts.md](./contracts/architecture-artifacts.md) | **Data model**: [data-model.md](./data-model.md) | **Research**: [research.md](./research.md)

## Prerequisites

- PowerShell 7+ and Python 3 at the repository root, on branch `011-target-architecture`.
- Official icon sets extracted to the ignored `docs/assets/icons/`; only needed to regenerate diagrams or illustrations.
- Pillow, installed from the PyPI mirror; only needed to regenerate illustration backgrounds.
- A browser that renders Mermaid (the VS Code integrated browser) and an SVG-to-PNG renderer (`resvg`), for the diagram review.

## 1. Automated validation

```powershell
pwsh -File tools/validate-docs.ps1
```

**Expected**: `PASSED` with 0 failures and 0 warnings.

- No uncited or unknown source ids; every new id from S-534 is cited by at least one page.
- D-02-01 to D-02-16 are each defined once and listed in the diagram index; `solution-overview.drawio.svg` and its index row are gone.
- Every section 02 page has a "Deferred:" entry matching `(deepen in ...)`; the foundation entry "Component-level reference designs and sizing" no longer exists, and the contributing guide's follow-up table no longer lists it.
- Any page over 900 words carries a `length-justification`, including the section 05 page and the section overviews edited by this feature.

## 2. Coverage check (FR-020, SC-013)

Collect every relative link from the eight section 02 pages (body and tables). Resolve each link to a file path, and compare the set with the 75 content pages of sections 03 to 11 (all `.md` files except `index.md`).

**Expected**:
- 0 unreached pages.
- Every building block row links exactly one owning page.
- Every program function links its section's pages.

## 3. Structural checks

| Check | Expected |
|---|---|
| Pages | `index.md` plus the seven view pages in [architecture-page.md](./contracts/architecture-page.md), with the front matter and ten headings in order |
| Overview | Components at a glance, the poster D-02-02, the hero illustration, the reading path (seven rows), "where the detail lives" (nine question rows), and the role table |
| Component names | The seven names appear identically in section 02, the glossary architecture components table, the traceability view, and all section 02 diagram labels (SC-005) |
| Building block catalog | Seven tables, 4 to 10 rows each, 42 to 44 in total. Each row has product, status with date, stage, and one owning page. Glossary terms are linked, not redefined. A sentence above the catalog states the baseline, and "(needs <plan>)" marks only extra plans. "Also" links appear where the detail spans sections. Microsoft Agent 365 is primary in the Control plane, with its secondary roles named. Every product shown in a section 02 diagram or illustration appears in a product cell |
| Principles and decisions | 5 to 7 principles with DR ids; 19 decisions grouped by the five layers, one sentence each, linked to the decision log; section 01 linked, not restated |
| Integrations | 11 paths with direction, boundary, component, status, and home. The four section 08 worked examples are linked, with no worked example of section 02's own (FR-024) |
| Dependencies and maturity | Internal, Microsoft, and organizational dependency rows, each with a home and no procedure; five stage rows linking the section 10 capability unlock table, where Scale and Agentic enterprise name the building blocks and program functions they extend; no stage criteria restated |
| Flows | Seven trust boundaries with control families linked to section 05. The Microsoft-connected services table lists Anthropic, OpenAI-operated models, SpaceXAI, web search, and Cowork browsing with processor role and EU Data Boundary status. Five reference flows. AI outside the platform has three entries, with Copilot Studio as a scope label only. Client surfaces and managed devices appear |
| Solution | Products by boundary; the license baseline (Microsoft 365 E5 plus Microsoft 365 Copilot, Microsoft Agent 365 or Microsoft 365 E7 for premium agent controls) named, not priced; the single production tenant with Multi-Geo or the EU Data Boundary, and no mention of multiple tenants; quality attributes with no new targets (FR-021) |
| Operations | Six program functions with roles, components acted on, and pages; the section 02 currency rule |
| Cross-section edits | Section overviews 03, 04, 05, 07, 09, and 11 link section 02. Section 05 lists OpenAI-operated models (on) and SpaceXAI models (off until evaluated) consistently: in the compliance and privacy settings table, recommendation, EU Data Boundary statement, and D-05-18, in the control baseline, and in the section 05 overview. DR-060 shows "Amended by: DR-134". README row and D-02-02 sentence updated. Contributing guide topic lookup, follow-up table, and same-change rule (under "Ownership and one home per topic") updated. Glossary: only new terms, and the "Adoption and enablement" row removed from the architecture components table. Traceability: the first table holds exactly the seven components, each Capability cell ending with a catalog link; a second "Program functions" table lists the six program functions. Diagram index, source register, decision log (DR-133 onward), and revalidation checklist updated. Section 01 unchanged |
| Single homes | No configuration steps, thresholds, targets, decision rights, risk tier rules, stage criteria, KPI definitions, prices, or procedures restated from sections 03 to 11 (SC-004) |
| Status labels | Preview, Frontier, and changing items carry status and date; gaps say "not documented by Microsoft (verified 2026-11-26)"; inconsistencies are stated |
| Placeholders | No tenant identifiers, real dates, personal data, or secrets |

## 4. Diagram and illustration review

1. Render each product-specific `.drawio.svg` to PNG and view it. Expected:
   - official icons are unmodified, with names beneath;
   - labeled neutral shapes are used where no icon exists, and no Copilot Studio icon appears;
   - numbered markers match the Steps list;
   - no overlapping lines or labels.
2. View the poster D-02-02 at 1600 × 900. Expected:
   - a grid of seven color band rows titled with the component names, crossed by the seven trust boundary columns;
   - legible at slide size;
   - legible in grayscale, with labels carrying the meaning.
3. Render the 8 Mermaid diagrams in the integrated browser. Expected: an SVG and no "Syntax error" for each.
4. View each illustration SVG and a grayscale render. Expected:
   - the "Illustrative" label is visible;
   - icons are placed on top unmodified, with product names;
   - no text or logos were drawn by the image model;
   - alt text and the caption are present;
   - each SVG is at most about 400 KB, with the background embedded as JPEG and no separate exported image.

## 5. Reader tests (spec success criteria)

| Test | Using | Expected |
|---|---|---|
| SC-001 | 10 sample building blocks, for example spending policies, Agent 365 registry (Control plane, section 04), Work IQ, Purview DLP, ITSM integration, measurement data foundation, remote MCP servers, managed devices, Cowork model templates, Copilot settings and release preferences | Component, product, and owning section correct for at least 9 of 10 in under 15 minutes |
| SC-002 | A Cowork plugin writing to a line-of-business system through a remote MCP server | Components, integration paths, boundaries, prerequisites, and sections listed in under 15 minutes |
| SC-003 | The five reference flows | Boundaries and control families named with the correct section 05 links in under 20 minutes |
| SC-010 | Each maturity stage | Building blocks named and the section 10 detail reached in under 10 minutes |
| SC-011 | The poster shown alone for 5 minutes | The main parts and flows explained in three sentences |
