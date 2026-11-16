# Implementation Plan: Governance Operating Model

**Branch**: `003-governance-operating-model` | **Date**: 2026-11-16 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/003-governance-operating-model/spec.md`

## Summary

Deepen section 04 into a practical governance operating model for Microsoft 365 Copilot and Copilot Cowork:
- Rewrite the section overview.
- Add eight pages:
  - operating model
  - decision rights and forums
  - policy framework
  - risk tiers
  - agent and extension lifecycle
  - data governance oversight
  - approvals and exceptions
  - monitoring and improvement

Every page carries a generic Mermaid diagram and a product-specific diagram in the reference-architecture style introduced in section 03. Product diagrams use official icons (Microsoft Entra, Azure, Microsoft 365 generic glyphs, and Microsoft Agent 365 from the Power Platform set).

New risk tiers (Low, Medium, High, plus Prohibited) replace the foundation's certification tiers. "Business-unit governance lead" becomes a canonical role.

Cross-section edits stay minimal, because sections 05–11 are placeholders:
- tier names in section 06;
- extended GOV-L and GOV-O definitions in section 09;
- a "Governance evidence:" clause per stage in section 10;
- re-pointed deferred entries in section 01.

The validator accepts pages above 900 words when they carry a recorded justification (see [research.md](./research.md)).

## Technical Context

**Language/Version**: Markdown (GFM), Mermaid, draw.io (`.drawio.svg`, uncompressed XML), PowerShell 7+ for validation

**Primary Dependencies**: None at runtime. Authoring aids: draw.io VS Code extension; the session-local reference diagram helper (`gen_reference.py`, not committed)

**Storage**: Files in the Git repository; icon sets in the ignored `docs/assets/icons/`

**Testing**: `tools/validate-docs.ps1` (extended per research R8) plus the reader tests in [quickstart.md](./quickstart.md)

**Target Platform**: GitHub rendering of Markdown, Mermaid, and SVG

**Project Type**: Documentation set

**Performance Goals**: N/A. Reader goals from the spec:
- SC-001: governance structure drafted in 60 minutes
- SC-003: 9 of 10 requests tiered in 15 minutes
- SC-008: right page found in 5 minutes

**Constraints**:
- Copilot Studio appears only as a scope statement.
- Commercial cloud is assumed.
- Official icons only, unmodified and never committed.
- About 400–900 words per page; going over requires a justification.
- One home per topic; North Star default values are labeled "North Star default, adjustable".

**Scale/Scope**:
- 9 pages in section 04 (1 rewritten, 8 new).
- 18 diagrams (9 generic, 9 product-specific).
- Minimal edits to sections 01, 06, 09, 10 and the appendix.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.2.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Every governance decision names the Microsoft capability that enforces it: Agent 365 registry and actions, admin center availability controls, Purview evidence, Entra access reviews, spending policies. | Pass |
| II. Visual-first, two tiers, official icons, editable sources | Each page has a Mermaid and a reference-style `.drawio.svg` diagram. Only official icons are used; gaps (Purview, Microsoft 365 Copilot, Cowork, admin center) use the fallback rule. | Pass |
| III. Layered, consistent views and traceability | Canonical names are added to the glossary (business-unit governance lead, risk tier, Copilot center of excellence). The Control plane traceability row is updated; no new architecture components. | Pass |
| IV. Secure, governed, compliant by design | This feature is the governance layer: separation of duties, exceptions with owner, rationale and expiry, least privilege for admin roles, and Purview evidence. Security control configuration stays linked to section 05. | Pass |
| V. Scalable, phased, measurable | Hub-and-spoke model for multi-business-unit scale. Governance evidence per stage gate (section 10) and governance KPIs (section 09). Concise recommendations per page. | Pass |
| Source accuracy, naming, decision records | Claims are verified on Learn ([research.md](./research.md)) and cited with dates. Decision records cover the tier replacement, new role, defaults, the Copilot controls mapping (formerly Copilot Control System), and the word-limit exception. | Pass |
| Accessibility and confidentiality | Alt text, Steps lists, grayscale legibility; no customer or tenant data. | Pass |
| Conventional Commits and PR compliance check | Applied to commits and the PR. | Pass |

No violations. Complexity Tracking is not required.

**Post-design re-check (after Phase 1)**: Pass.
- The page contract reuses the 002 subpage contract and adds a recorded word-limit justification, which keeps the concision principle explicit.
- The data model keeps one accountable role per activity.
- The risk tier change is recorded as a decision that supersedes DR-023.

## Project Structure

### Documentation (this feature)

```text
specs/003-governance-operating-model/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── governance-page.md        # Page contract additions (word-limit justification, reference style)
│   └── governance-artifacts.md   # Formats for bodies, RACI, forums, policy catalog, tiers, lifecycle, approvals, exceptions
├── checklists/
│   └── requirements.md
└── tasks.md                      # Created by /speckit-tasks
```

### Source Code (repository root)

```text
docs/
├── 04-governance-operating-model/
│   ├── index.md                                 # Rewritten overview, reading path, Copilot controls mapping
│   ├── operating-model.md                       # New: bodies, AI council charter, options, central vs federated
│   ├── decision-rights-and-forums.md            # New: responsibility allocation, forums and cadence
│   ├── policy-framework.md                      # New: policy layers, catalog, risk appetite, scope decision rules
│   ├── risk-tiers.md                            # New: Low/Medium/High/Prohibited, criteria, evidence, approver, recertification
│   ├── agent-and-extension-lifecycle.md         # New: Agent 365 and admin center lifecycle, Cowork settings, third-party, ownerless
│   ├── data-governance-oversight.md             # New: oversharing decisions, Purview evidence, Cowork gaps
│   ├── approvals-and-exceptions.md              # New: workflows per tier, separation of duties, exceptions
│   ├── monitoring-and-improvement.md            # New: KPIs, periodic reviews, stage gate evidence, revalidation
│   └── diagrams/                                # 9 reference-style .drawio.svg (control-plane.drawio.svg replaced)
├── 01-vision-and-scope/index.md                 # Deferred entries re-pointed to the new pages
├── 06-extensibility/index.md                    # Certification tiers replaced by risk tiers (link to 04)
├── 09-measurement-kpis/index.md                 # GOV-L and GOV-O definitions extended
├── 10-roadmap-maturity/index.md                 # "Governance evidence:" clause per stage; tier wording
├── contributing.md, README.md                   # Topic lookup, follow-up topics, section 04 purpose
└── 12-appendix/
    ├── glossary.md                              # Role: business-unit governance lead; terms: risk tier, Prohibited, Copilot center of excellence; certification tier retired
    ├── exception-template.md                    # Compensating controls field and default lapse at expiry
    ├── source-register.md                       # New sources (S-085 to S-099 block)
    ├── diagram-index.md                         # D-04-01 … D-04-18
    ├── decision-log.md                          # New decision records
    ├── traceability.md                          # Control plane products updated
    └── revalidation-checklist.md                # Governance items

tools/
└── validate-docs.ps1                            # Accept >900 words with a recorded justification
```

**Structure Decision**: Keep the foundation layout. Deepen section 04 with flat pages in its folder, one or two per user story (research R1). Cross-section content goes only where its single home already is (research R9).

## Complexity Tracking

No constitution violations; nothing to justify.
