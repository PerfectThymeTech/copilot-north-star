# Implementation Plan: Licensing and Cost Management

**Branch**: `002-licensing-cost-management` | **Date**: 2026-11-15 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/002-licensing-cost-management/spec.md`

## Summary

Deepen section 03 into practical licensing and cost management guidance for Microsoft 365 Copilot and Copilot Cowork: rewrite the section overview and add seven pages (entitlements and license planning, purchasing and bundles, license lifecycle, credit budgeting and forecasting, spending policy patterns, usage tracking and showback, optimization and unit economics). Every page carries a generic Mermaid diagram and a redesigned product-specific diagram in Microsoft reference-architecture style, using official icons including the newly added Power Platform set (Microsoft Agent 365 icon). Cross-section additions go to their single homes with minimal edits, because sections 04–11 are placeholders for later specs: a "Cost evidence:" clause in each Exit criteria cell of the roadmap stage table, extended COS-L and COS-O definitions in the measurement table, and a one-line note on cost owner and finance partner under the governance responsibility table (plus glossary roles). The validator is extended so every page in a section folder meets the section-page contract (see [research.md](./research.md)).

## Technical Context

**Language/Version**: Markdown (GFM), Mermaid, draw.io (`.drawio.svg`, uncompressed XML), PowerShell 7+ for validation

**Primary Dependencies**: None at runtime. Authoring aids: draw.io VS Code extension; session-local diagram helper (not committed)

**Storage**: Files in the Git repository; icon sets in the ignored `docs/assets/icons/`

**Testing**: `tools/validate-docs.ps1` (extended per research R8) plus the review scenarios in [quickstart.md](./quickstart.md)

**Target Platform**: GitHub rendering of Markdown, Mermaid, and SVG

**Project Type**: Documentation set

**Performance Goals**: N/A. Reader goals from the spec: SC-001 (persona classification in 10 minutes), SC-002 (forecast in 60 minutes), SC-009 (find the right page in 5 minutes)

**Constraints**: Unit-based models only, no prices; commercial cloud; Copilot Studio only as a scope statement; official icons unmodified and never committed; 400–900 words per page; one home per topic

**Scale/Scope**: 8 pages in section 03 (1 rewritten, 7 new), 16 diagrams (8 generic, 8 product-specific); minimal edits to the placeholder sections 04, 09, 10 and updates to the appendix

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.2.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Each page links the cost model to concrete Microsoft controls (spending policies, billing policies, usage reports, group-based licensing) with recommendations | Pass |
| II. Visual-first, two tiers, official icons, editable sources | Every page has a Mermaid generic and a `.drawio.svg` product-specific diagram; added Power Platform icons are official; reference style with numbered steps keeps grayscale legibility | Pass |
| III. Layered, consistent views and traceability | Components reuse glossary names; new components (if any) get traceability rows; Control plane and Observability rows updated with cost products | Pass |
| IV. Secure, governed, compliant by design | Spending policy as access control, separation of duties for billing roles, exception template for limit overrides, no customer data | Pass |
| V. Scalable, phased, measurable adoption | Forecast scenarios per wave, cost evidence per stage gate (home section 10), cost KPIs (home section 09) | Pass |
| Source accuracy, naming, decision records | All claims cited with dates; decision records for design style, icon set, defaults (30/60 days, 50/75/90 alerts) | Pass |
| Accessibility and confidentiality | Alt text, descriptions, step lists; illustrative numbers labeled; no prices or agreement details | Pass |
| Conventional Commits and PR compliance check | Applied to commits and the PR | Pass |

No violations. Complexity Tracking is not required.

**Post-design re-check (after Phase 1)**: Pass. The page contract extension, diagram style contract, and data model keep every rule enforceable; the new canonical roles are added through the glossary so the validator enforces them.

## Project Structure

### Documentation (this feature)

```text
specs/002-licensing-cost-management/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── section-subpage.md          # Section-page contract applied to pages beyond index.md
│   ├── reference-diagram.md        # Reference-architecture style for product-specific diagrams
│   └── cost-artifacts.md           # Formats for persona matrix, forecast worksheet, policy patterns, review agenda, levers
├── checklists/
│   └── requirements.md
└── tasks.md                        # Created by /speckit-tasks
```

### Source Code (repository root)

```text
docs/
├── 03-licensing-and-cost/
│   ├── index.md                               # Rewritten overview with reading path
│   ├── entitlements-and-license-planning.md   # New
│   ├── purchasing-and-bundles.md              # New (channels, bundles, Microsoft Agent 365 licensing)
│   ├── license-lifecycle.md                   # New
│   ├── credit-budgeting-and-forecasting.md    # New
│   ├── spending-policy-patterns.md            # New
│   ├── usage-tracking-and-showback.md         # New
│   ├── optimization-and-unit-economics.md     # New
│   └── diagrams/                              # 8 redesigned/new .drawio.svg (old entitlement-and-cost.drawio.svg replaced)
├── 04-governance-operating-model/index.md     # One-line note on cost owner and finance partner under the responsibility table
├── 09-measurement-kpis/index.md               # COS-L/COS-O definitions extended; unit-economics deferred entry re-pointed
├── 10-roadmap-maturity/index.md               # "Cost evidence:" clause in each Exit criteria cell
├── contributing.md                            # Topic lookup rows; follow-up topics updated
├── README.md                                  # Section 03 row purpose updated if needed
└── 12-appendix/
    ├── glossary.md                            # Roles: cost owner, finance partner; cost terms
    ├── source-register.md                     # New sources incl. Power Platform icons
    ├── diagram-index.md                       # D-03-01 … D-03-16
    ├── decision-log.md                        # New decision records
    ├── traceability.md                        # Updated products and sections (requirement ids stay foundation ids)
    └── revalidation-checklist.md              # Licensing and cost items

tools/
└── validate-docs.ps1                          # Subpage contract and reference-style checks
```

**Structure Decision**: Keep the foundation layout; deepen section 03 with flat pages in its folder (research R1). Cross-section content is added only where its single home already is (research R9).

## Complexity Tracking

No constitution violations; nothing to justify.
