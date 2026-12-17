# Implementation Plan: Microsoft Agent 365 settings baseline

**Branch**: `copilot/feature-microsoft-agent-365-settings-baseline` | **Date**: 2026-12-14 | **Spec**: [Issue #24](./spec.md)

**Input**: [Clarification and analysis decisions](./spec.md#clarifications) and [Microsoft Learn research](./research.md).

## Summary

Add a section 04 subpage for administrators. Pair configuration values and
their reasons by a stable key, so readers can look up a stage without reading
every exception. Follow the settings with tier prerequisites, action approvals
and roles, then the ownerless and monthly review procedures. Keep the lifecycle
page as the policy home. This is guidance, not a tenant change.

## Technical Context

- **Platform:** GitHub Markdown for commercial Microsoft 365, inline Mermaid
  and editable draw.io SVG. No tenant data or new dependencies.
- **Scale:** four stage columns (Agentic enterprise inherits Scale), three
  tiers, seven entries expanded to 13 rows, 15 policies, four request states,
  ten registry actions and nine management roles plus specialists.
- **Testing:** PowerShell 7, `pwsh -File tools/validate-docs.ps1`. Reuse
  structure, links, source IDs, icon and diagram metadata checks, engineering
  portfolio checks and section 05 checks R1–R7. Add the [register checks](./contracts/baseline.md#mechanical-checks)
  to the same validator. Use [named walkthroughs](./quickstart.md) for judgment calls.
- **Constraints:** follow the [subpage contract](../002-licensing-cost-management/contracts/section-subpage.md)
  and [conventions](../../docs/contributing.md#conventions). Justify a page
  over 900 words: keeping prerequisites and fallback actions beside the
  register prevents splitting a license-dependent decision.

## Constitution Check

Checked before research and again against the design. No constitutional
exception requested. Analysis must settle discrepancies before implementation.

| Principle | Design and verification |
| --- | --- |
| I. Implementation-grounded | Tie each decision to a path, source, effective scope and license. Pair unverified fields with a dated tenant check and safe fallback. Run the platform-owner walkthrough. |
| II. Visual first | Pair a neutral flow with an official-icon reference diagram, grayscale markers and equivalent text. Check both against the [diagram contract](./contracts/baseline.md#diagrams). |
| III. Layered and traceable | Link tier, lifecycle, rollout and catalog owners rather than duplicating decisions. Trace register keys to sources, revalidation and tasks. |
| IV. Secure by design | Test that unreviewed external agents remain inaccessible before granting an exception. Hold High publication until licenses and runtime controls are verified. Run the security walkthrough. |
| V. Phased and measurable | Show each stage change and trade-off. Test day-30 follow-up and monthly reconciliation across license boundaries. |

**Engineering projects:** yes. Retire the writing task and update EP-06's
gap link, not its inventory automation mandate. D1–D7: one feature, no harness
changes, approval before implementation, independent reviews and convergence
before the maintainer's merge decision.

## Project Structure

### Documentation (this feature)

Phase 0 records evidence in [research](./research.md). Phase 1 defines
the [data model](./data-model.md), [page and validator contract](./contracts/baseline.md)
and [validation guide](./quickstart.md). Phase 2 derives `tasks.md` here.

### Repository files after approval

| Area | Change |
| --- | --- |
| `docs/04-governance-operating-model/` | Add `agent-365-settings.md` and `diagrams/agent-365-settings.drawio.svg`. Link from `index.md` (correct the lifecycle rule license), `agent-and-extension-lifecycle.md` (replace only the runbook deferral) and `risk-tiers.md`. |
| `docs/05-security-compliance-responsible-ai/` | Link both Agents rows of `copilot-settings-baseline.md` to the new home without changing the linked class. |
| `docs/06-extensibility/` | Link `maker-enablement.md` and `publishing-and-catalog.md`; correct publisher labels there, in `extension-threat-model.md` and in section 04 risk tiers. |
| `docs/10-roadmap-maturity/` | Link `capabilities-and-controls.md`; preserve the Foundation test group, including designated maker testers only, and both outside-group negative tests. |
| `docs/12-appendix/` | Update `source-register.md`, `revalidation-checklist.md`, `diagram-index.md`, `glossary.md`, `traceability.md`, `decision-log.md` and `engineering-projects.md`. Reuse `icon-register.md` entries; add only missing labels or icons. |
| `tools/validate-docs.ps1` | Reuse `Get-CsrTable` for the new register without changing the section 05 contract. |

## Alternatives considered

- Extending the lifecycle table would mix policy with tenant configuration.
  A single wide table would hide rationale and exception owners on small screens.
- Don't open external publishers by stage or assume a per-agent bypass: neither
  guarantees vendor review. Don't rely on a custom-only template or on AI
  Administrator alone for Entra policy setup: Learn is inconsistent on both.
- Don't join on names, automate a premium Graph export or rely on monthly
  review alone: names collide, manual operation must work and deadlines can
  fall between reviews. Don't introduce another parser or build tool when the
  existing validator already reads the table format.
