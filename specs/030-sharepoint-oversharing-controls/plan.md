# Implementation Plan: SharePoint oversharing control baseline

**Branch**: `copilot/feature-sharepoint-oversharing-control` | **Date**: 2026-12-14 | **Spec**: [#30](spec.md)

## Summary

Keep the seven-step wave and closure rule on [Oversharing remediation](../../docs/05-security-compliance-responsible-ai/oversharing-remediation.md).
Give administrators one linked section 05 page with controls, Foundation
defaults, lifecycle plan, decision tree and numbered site remediation runbook.
Separate Microsoft behavior from the choices confirmed in three rounds.

## Technical Context

- GitHub Markdown, inline Mermaid and editable `.drawio.svg` with uncompressed
  XML. PowerShell 7 validator. No new dependencies or live tenant operations.
- Commercial cloud, 13 control entries, six tenant defaults, three lifecycle
  policies, four stages, two diagrams. Synthetic examples only. Link to
  #28, #29 and #32 rather than duplicating their policy design.
- Account for large sites, overlapping waves and report limits. Separate
  owner, propagation and exception deadlines. Dated permission checks can
  bridge a report interval, not an incomplete owner review.

## Constitution Check

Pre-research and post-design: pass, no constitutional deviations.

| Principle | Design and review evidence |
|---|---|
| I. Implementation-grounded | Join paths, commands, licenses, wave steps and undo instructions to stage values and rationale. |
| II. Visual-first | Map neutral branch IDs outside the tree. Number the product flow to match the runbook; use registered icons, alt text and grayscale-safe labels. |
| III. Consistency | Reuse wave steps and roles; trace components, diagrams, Foundation evidence and EP-01 to the procedure. |
| IV. Governance | Verify access and reviews. Separate permanent RAC, expiring approvals and actual restrictions. Keep tenant data in the annex. |
| V. Phased adoption | Simulate before enforcement. Verify ratings, deadlines, coverage and closure through worked examples and register checks. |

**Engineering projects**: yes, update EP-01 and resolve the content-work row.
**D1–D7**: one issue, feature and draft PR. Analyze before explicit approval,
then implement, converge and obtain independent reviews. No harness changes.

## Project Structure

### Documentation (this feature)

Phase 0: [research and alternatives](research.md). Phase 1: [records and
transitions](data-model.md), [page contract](contracts/baseline.md) and
[validation scenarios](quickstart.md). Phase 2: `tasks.md` traces the work
to the spec. `gates.md` records progress and approvals.

### Implementation surfaces (after approval)

| Location under `docs/` | Work | Requirements |
|---|---|---|
| `05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md` | Register, defaults, lifecycle, review and fix procedure, examples and diagrams | FR-001–013, FR-015, FR-017–018 |
| Same section: `diagrams/sharepoint-oversharing-controls.drawio.svg`, `index.md`, `oversharing-remediation.md` | Product diagram; link from overview and wave, align example labels and replace runbook deferral with a link. Defer only tenant-specific records to the annex. | FR-001, FR-008–013 |
| `04-governance-operating-model/data-governance-oversight.md`, `10-roadmap-maturity/stage-criteria.md`, `contributing.md`, `12-appendix/engineering-projects.md` | Link oversight, Foundation evidence and EP-01 to the runbook; update topic and deferred-work lists | FR-014 |
| `12-appendix/` | Source register, revalidation checklist, diagram index, decision log, traceability and any missing glossary/icon entries | FR-013, FR-016–018 |

## Validation

Extend `tools/validate-docs.ps1` using its existing table reader for the
mechanical invariants in the contract. Demonstrate each new check failing
before its corresponding content passes. Reuse page, citation, diagram,
icon, link, portfolio and traceability checks. Run `pwsh -File tools/validate-docs.ps1`
from the root. The quickstart assigns the semantic checks; the validator
cannot prove product behavior or judge rationale quality.
