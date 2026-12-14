# Implementation Plan: Identity baseline for Copilot, Cowork, and agents

**Branch**: `copilot/feature-identity-baseline-copilot-cowork` | **Date**: 2026-12-14 | **Spec**: [#28](spec.md)

**Input**: [Three clarification rounds](spec.md#clarifications), 12 answers, no deferrals.

## Summary

Give platform owners one section 05 page to configure Conditional Access, assign admin roles and route consent. Move the policy table from section 08 and the role table from Identity and access. Keep the runbook operational and link both section 06 procedures to consent evidence. No tenant configuration changes.

## Technical Context

- **Format and storage**: GitHub Markdown, inline Mermaid and editable draw.io SVG with uncompressed XML. Reuse registered icons; never commit standalone assets.
- **Dependencies**: [contributing conventions](../../docs/contributing.md), Microsoft Learn and appendix registers. No new packages or services.
- **Testing**: PowerShell 7 `pwsh -File tools/validate-docs.ps1` and [named review checks](quickstart.md). A reviewer must identify an agent's policy in under five minutes.
- **Scope**: commercial cloud; at least nine policy rows across four maturity stages, three agent patterns, one admin lane, one task matrix and one workflow. Keep sign-in risk independent of the two High user risk rows: internal remediation and a guest/external block. Keep group IDs and ranges outside the docs. No tenant restrictions design, Intune rules, agent lifecycle templates or Copilot Studio.

## Constitution Check

| Principle | Before research | Design check |
| --- | --- | --- |
| I. Enterprise architecture | Replace intent-only guidance with reusable values. | Each setting has a source and one default with rationale, trade-off and deviation rule. |
| II. Visual first | Two tiers, four lanes per tier. | [Contract](contracts/baseline.md) fixes reading order, two negative markers, grayscale labels, registered icons, caption and text equivalent. |
| III. Traceability | One home; link from 05, 06 and 08. | Follow the control plane and user, agent and resource rows through the traceability view, diagram index and decision records. |
| IV. Secure by design | Least privilege, protected recovery accounts, no tenant data. | Consent evidence ties data scope, oversharing, Purview DLP, responsible AI, residency and audit to existing review. Test both blocked E3 cases. |
| V. Phased adoption | Foundation impact review before enforcement. | Explicit stage states, evidence owner and review cadence; no delay solely for preview. |

Both checks pass for the design. D1–D7: one feature directory, source-backed decisions, mechanical checks and independent human review. Implementation and merge require separate approval. No shared harness changes.

**Engineering projects page**: link the existing identity protection and privileged role reviews row to the weekly and quarterly reviews and distinguish blocked work from manual checks. No new automation project.

## Project Structure

### Documentation (this feature)

Phase 0: [research and rejected alternatives](research.md). Phase 1: [data model](data-model.md), [page and validator contract](contracts/baseline.md), [validation guide](quickstart.md). Phase 2: `tasks.md`. Keep all artifacts in `specs/028-identity-baseline/`.

### Delivery map (paths relative to the repository root)

| Area | Changes after approval | Requirements |
| --- | --- | --- |
| `docs/05-security-compliance-responsible-ai/` | Add `identity-baseline.md` and `diagrams/identity-baseline.drawio.svg`. Link from `index.md`, `identity-and-access.md` and `control-baseline.md`; retain summary and device guidance, not duplicate tables. | FR-001–011, FR-013–014, FR-016 |
| `docs/06-extensibility/connectors-and-actions.md` | Link from MCP hosting and connector recommendations. Keep the procedure text owned by #25; check for newer homes before editing. | FR-012 |
| `docs/08-integration-workflows/identity-runbook.md`, `docs/contributing.md` | Replace reference rows with links, align readiness, topic lookup and both annex entries. Keep tenant restrictions and named locations. | FR-013, FR-015 |
| `docs/12-appendix/` | Update `source-register.md`, `decision-log.md`, `revalidation-checklist.md`, `diagram-index.md`, `traceability.md` and `engineering-projects.md`. Extend `glossary.md` and `icon-register.md` only for missing terms and labels. | FR-016–020 |
| `tools/validate-docs.ps1` | Add scoped checks I1–I4 to existing structure, source, link, diagram, icon and confidentiality checks. | SC-001–007 with manual review |

**Structure decision**: a dedicated subpage avoids expanding the already long identity overview. A split across runbook and overview would leave two places to reconcile. Use keyed rationale rows rather than adding three prose columns to each wide policy row. Keep #24's lifecycle settings and #23's Copilot values at their existing homes.
