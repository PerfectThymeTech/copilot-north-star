# Implementation Plan: Copilot Settings Baseline

**Branch**: `copilot/feature-copilot-settings-baseline` | **Date**: 2026-12-11 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `specs/023-copilot-settings-baseline/spec.md` (clarify passed after two rounds)

## Summary

Add one settings register for **Copilot > Settings** in the Microsoft 365 admin center as a new section 05 page, `docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md`. The register has two tables keyed by the admin center setting name. The values table gives the path or policy, scope, Microsoft default, one North Star value per stage, value class, role, license, status, and sources. The rationale table gives the reason, trade-off, deviation condition, approver, verification step, and rollback note. Settings owned by the control baseline or a companion baseline link to their home instead of restating a value. The page has a generic Mermaid diagram (D-05-21) and a product-specific draw.io diagram (D-05-22) that follow the settings map from clarify. New validator checks (R1 to R7) make the register's mechanical rules fail without the content (constitution D3). Plan research ([research.md](./research.md)) re-verified every setting on Microsoft Learn on 2026-12-11; it changes no adopted value and adds the realization details (options, roles, propagation times, Purview coverage) that the rows need.

## Technical Context

**Language/Version**: Markdown pages; Mermaid for generic diagrams; draw.io `.drawio.svg` with uncompressed XML for product-specific diagrams; PowerShell 7 for the validator.

**Primary Dependencies**: `tools/validate-docs.ps1`; the source register, diagram index, icon register, decision log, glossary, and revalidation checklist in `docs/12-appendix/`; Microsoft Learn as the fact source.

**Storage**: Files in the repository. Icon files stay in the ignored `docs/assets/icons/` folder and are embedded only in the diagram SVG.

**Testing**: `pwsh -File tools/validate-docs.ps1` (structure, links, sources, diagram metadata, icons, and the new R1 to R7 register checks); named review checks for fact accuracy, one home per topic, and opinionated values (see [quickstart.md](./quickstart.md)).

**Target Platform**: GitHub-rendered Markdown (the docs site renders the same files).

**Project Type**: Documentation (architecture and adoption North Star).

**Performance Goals**: A platform owner finds the Foundation value, path, and role of any value row on one page (SC-005).

**Constraints**: Commercial cloud only; no tenant identifiers; group names stay `<placeholders>`; one recommended value per stage; values owned elsewhere are linked, not restated; preview or unverified facts carry a status and a date.

**Scale/Scope**: About 32 register rows (every entry Learn lists under Copilot > Settings and the Copilot app experience controls, plus the linked Cloud Policy settings and the usage-based billing row); one new page, two diagrams, about 12 new sources, links from five existing pages.

No `NEEDS CLARIFICATION` remains. Facts Learn doesn't state are recorded as "not stated on Learn" with the date (research R1).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-checked after Phase 1 design.*

| Principle | How the plan meets it | Result |
|---|---|---|
| I. Enterprise architecture first, implementation-grounded | Every row names the admin center path or Cloud Policy, scope, least-privileged role, license, verification step with propagation time, and rollback note (FR-003, FR-011). The register is the realization of the section 02 building block *Copilot settings and release preferences*. | Pass |
| II. Visual-first communication | D-05-21 (generic, Mermaid) and D-05-22 (product-specific, `.drawio.svg`, official icons from the icon register), each with title, legend, caption, description, and sources, and a Steps list because section 05 pages use `diagram-style: reference`. Value class tags use marker shape plus text, so both read in grayscale ([contracts/diagrams.md](./contracts/diagrams.md)). | Pass |
| III. Layered and consistent views | The page reuses the glossary's component name *Copilot settings and release preferences* and roles (AI council, platform owner, cost owner, security and compliance reviewer). Links from the section 02 catalog, section 02 dependencies, section 05 control baseline and index, and section 10 capabilities and controls ([contracts/records-and-links.md](./contracts/records-and-links.md)). | Pass |
| IV. Secure, governed, and compliant by design | New data flows, sources, and providers stay off until evaluated (FR-008). Existing control baseline defaults aren't changed or restated (FR-006, FR-016). The approver split extends the control baseline rule and is stated once (FR-005, FR-016). Roles are least-privileged as Learn states them, with Global Administrator only where Learn requires it. No tenant identifiers (FR-015). | Pass |
| V. Scalable, phased, and measurable adoption | One value per stage from Foundation to Scale; Agentic enterprise inherits Scale. Every row has a status, a verification date, and a revalidation checklist entry (FR-014). Reasons, trade-offs, and deviations are one line each. | Pass |
| D1 Specification before change | Issue #23, `specs/023-copilot-settings-baseline/`. | Pass |
| D2 Humans own intent and decisions | Clarify answered by a human in two rounds; analyze findings and approval go to the human. | Pass |
| D3 Verifiable acceptance | Mechanical rules (columns, value classes, stage values, sources, dates, approvers, checklist entries) become validator checks R1 to R7, written before the content and failing without it ([contracts/validator-register-checks.md](./contracts/validator-register-checks.md)). Fact accuracy and opinion quality are named review checks. | Pass |
| D4 One issue, one feature, one branch, one pull request | This branch and pull request only. | Pass |
| D5 Separation of duties | Separate review agents and a human merge. | Pass |
| D6 Secure supply chain | No new dependencies or workflows. Icon files are downloaded from official sources locally and never committed. | Pass |
| D7 Simplicity and traceability | One page, two tables, links instead of restated values; one decision record (DR-144). | Pass |

Re-check after Phase 1 design: all pass. Analyze pass 1 resolved the open items in research R4: a sixth value class, Off (decided), for a deliberate Off; one coverage test for rows gated by Purview coverage; and a narrower-role check wherever a row names Global Administrator (research R3).

**Engineering projects page**: affected. The page adds known limitations (defaults and coverage that Learn doesn't state) and a manual procedure (comparing a tenant with the register at each gate; the register defines no automated check, and research found no read API for these settings to rely on). The implementation adds one row to *Engineering projects: acknowledged items* for the manual gate comparison, with relevance to be judged, and states this in the pull request description.

## Project Structure

### Documentation (this feature)

```text
specs/023-copilot-settings-baseline/
├── spec.md
├── plan.md                 # This file
├── research.md             # Phase 0: verified facts, defaults, value changes (none), open items
├── data-model.md           # Phase 1: setting row, value class, linked home, approver, source
├── quickstart.md           # Phase 1: validation steps
├── contracts/
│   ├── register-page.md            # Page structure, tables, and the row list
│   ├── diagrams.md                 # D-05-21 and D-05-22
│   ├── records-and-links.md        # Registers, checklist, decision log, inbound links
│   └── validator-register-checks.md # R1 to R7
├── checklists/requirements.md
├── gates.md
├── questions.md
└── tasks.md                # Phase 2 (/speckit-tasks)
```

### Repository files touched

```text
tools/validate-docs.ps1                                            # R1 to R7 register checks
docs/05-security-compliance-responsible-ai/
├── copilot-settings-baseline.md                                   # new page (register, D-05-21, D-05-22)
├── diagrams/copilot-settings-baseline.drawio.svg                  # new product-specific diagram
├── control-baseline.md                                            # link from default settings, related sections
└── index.md                                                       # reading path row, related sections
docs/02-target-architecture/logical-architecture.md                # catalog entry link
docs/02-target-architecture/dependencies-and-maturity.md           # "reviewed" links to the register
docs/10-roadmap-maturity/capabilities-and-controls.md              # Copilot settings reviewed links to the register
docs/10-roadmap-maturity/maturity-assessment.md                    # Copilot settings reviewed (mandatory control) links to the register
docs/12-appendix/
├── source-register.md                                             # S-575 onward; S-486 and reused sources re-verified
├── diagram-index.md                                               # D-05-21, D-05-22
├── icon-register.md                                               # new rows only where a label has no icon yet
├── decision-log.md                                                # DR-144
├── revalidation-checklist.md                                      # Copilot settings register items
└── engineering-projects.md                                        # acknowledged item for the manual gate comparison
```

**Structure Decision**: A new section subpage in section 05, next to the control baseline, following the section subpage contract (`specs/002-licensing-cost-management/contracts/section-subpage.md`) with `diagram-style: reference` and a `length-justification` (the register tables must stay on one page). No section is restructured.

## Complexity Tracking

No constitution violations.
