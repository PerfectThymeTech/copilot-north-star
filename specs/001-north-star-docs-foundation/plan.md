# Implementation Plan: North Star Documentation Foundation

**Branch**: `001-north-star-docs-foundation` | **Date**: 2026-11-13 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/001-north-star-docs-foundation/spec.md`

## Summary

Create the first documentation layout for the Microsoft 365 Copilot and Cowork North Star: an entry
page, twelve numbered section folders, and contributor guidance, each section written at a first
basic level of detail (about 1–2 pages) with diagrams, cited sources, and explicit deferred-detail
markers. Content is seeded from the researcher's draft but re-verified against official Microsoft
documentation. Technical approach: plain Markdown with relative links, inline Mermaid for generic
diagrams, editable `.drawio.svg` files with official Microsoft icons for product-specific diagrams,
a source register and decision log for traceability, and a dependency-free PowerShell validator that
enforces the structural contracts (see [research.md](./research.md)).

## Technical Context

**Language/Version**: Markdown (CommonMark/GFM); Mermaid for diagrams; PowerShell 7+ for validation

**Primary Dependencies**: None at runtime. Authoring aid: draw.io VS Code extension
(`hediet.vscode-drawio`) for `.drawio.svg` diagrams

**Storage**: Files in the Git repository (no database)

**Testing**: `tools/validate-docs.ps1` structural checks against the contracts in
[contracts/](./contracts/), plus human review for judgment-based success criteria

**Target Platform**: GitHub repository rendering (Markdown, Mermaid, SVG); readable offline in any
Markdown viewer

**Project Type**: Documentation set (no application code)

**Performance Goals**: N/A. Readability goals come from the spec (SC-002: locate any section within
10 minutes; SC-007: identify a topic's home section within 5 minutes)

**Constraints**: Each section about 1–2 pages; commercial cloud only with caveats for other clouds;
no Copilot Studio as a design basis; official icons unmodified; official icon sets never committed
(kept locally under the ignored `docs/assets/icons/`, embedded only in the diagrams that use them);
no secrets or tenant identifiers; Conventional Commit messages

**Scale/Scope**: 12 sections, 1 entry page, 1 contributor guide, 7 appendix pages (glossary,
decision log, source register, diagram index, traceability view, exception template, revalidation
checklist)

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.2.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Every section pairs the overarching view with concrete implementation guidance and names the realizing Microsoft capability; section contract requires a concise "Recommendations" block | Pass |
| II. Visual-first (two diagram tiers, official icons, editable sources, title/legend/caption) | Mermaid (generic) and `.drawio.svg` (product-specific) in every content section (01–11); diagram contract enforces metadata; icon rules in research R5 | Pass |
| III. Layered, consistent views and traceability | Section 02 defines the five layers and component names; the glossary holds canonical component and role names; `docs/12-appendix/traceability.md` maps component → capability → realizing product → sections → requirements; validator checks component ids | Pass |
| IV. Secure, governed, compliant by design | Dedicated section 05 plus mandatory security/governance/measurement implications in every section (FR-022); exception template (owner, rationale, expiry) in the appendix | Pass |
| V. Scalable, phased, measurable adoption | Sections 07, 09, 10 with staged roadmap, entry/exit criteria, and KPIs; recommendations are concise, with material assumptions, trade-offs, alternatives, and cost noted briefly inline | Pass |
| Source accuracy, naming, decision records | Source register, glossary, decision log in section 12 | Pass |
| Accessibility and confidentiality | Alt text and grayscale legibility in the diagram contract; validator rejects secret and tenant-identifier patterns | Pass |
| Conventional Commits | Recorded in contributor guide; applied to all commits and PR titles | Pass |
| PR compliance check against the five principles | PR checklist included in contributor guide | Pass |

No violations. Complexity Tracking is not required.

**Post-design re-check (after Phase 1)**: Pass. The data model, contracts, and quickstart keep every
rule above enforceable and traceable; no new violations or exceptions introduced.

## Project Structure

### Documentation (this feature)

```text
specs/001-north-star-docs-foundation/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output (structure contracts for the documentation)
│   ├── section-page.md
│   ├── diagram.md
│   ├── source-register.md
│   ├── decision-record.md
│   ├── traceability.md
│   └── exception-record.md
├── checklists/
│   └── requirements.md
└── tasks.md             # Phase 2 output (/speckit-tasks - NOT created by /speckit-plan)
```

### Source Code (repository root)

```text
README.md                         # Updated to link to docs/README.md

docs/
├── README.md                     # Entry point: vision, scope, audiences, section index
├── contributing.md               # Ownership, conventions, how later specs extend sections
├── 01-vision-and-scope/
│   ├── index.md
│   └── diagrams/
├── 02-target-architecture/
│   ├── index.md
│   └── diagrams/                 # *.drawio.svg product-specific diagrams (every section 01-11)
├── 03-licensing-and-cost/
│   ├── index.md
│   └── diagrams/
├── 04-governance-operating-model/
│   ├── index.md
│   └── diagrams/
├── 05-security-compliance-responsible-ai/
│   ├── index.md
│   └── diagrams/
├── 06-extensibility/
│   ├── index.md
│   └── diagrams/
├── 07-adoption-change/
│   ├── index.md
│   └── diagrams/
├── 08-integration-workflows/
│   ├── index.md
│   └── diagrams/
├── 09-measurement-kpis/
│   ├── index.md
│   └── diagrams/
├── 10-roadmap-maturity/
│   ├── index.md
│   └── diagrams/
├── 11-continuous-evaluation/
│   ├── index.md
│   └── diagrams/
├── 12-appendix/
│   ├── glossary.md               # Includes canonical role and component names
│   ├── decision-log.md
│   ├── source-register.md
│   ├── diagram-index.md
│   ├── traceability.md           # Component → capability → realizing product → sections → requirements
│   ├── exception-template.md     # Owner, rationale, expiry
│   └── revalidation-checklist.md
├── assets/
│   └── icons/                    # Local official icon sets; ignored by Git, never committed
└── reference/                    # Researcher's raw input; ignored by Git, not part of the docs

tools/
└── validate-docs.ps1             # Structural validator for the documentation contracts
```

**Structure Decision**: A documentation-only repository layout. One numbered folder per required
section (FR-002) with an `index.md` page and a `diagrams/` folder holding the product-specific
`.drawio.svg` files that every content section requires (research R10). Generic diagrams are inline
Mermaid in the page. Registers, the traceability view, the exception template, and contributor
guidance sit in `12-appendix/` and `docs/contributing.md`. Official icon sets live only in the
ignored `docs/assets/icons/`. The validator in `tools/` is the only executable artifact.

## Complexity Tracking

No constitution violations; nothing to justify.
