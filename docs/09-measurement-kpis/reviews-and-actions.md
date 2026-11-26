---
title: Reviews and actions
section: 09-measurement-kpis
status: foundation
audience: [program lead, AI council, platform owner, security and compliance reviewer, cost owner, operations and support]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The page is the single home of the review cadence and the gate hold rule, and keeps the cadence, corrective action, gate, and KPI extract tables together so one reading leads to an owner, a forum, an action, and a gate result.
---

# Reviews and actions

## Summary

This page is the home of two North Star defaults: the review cadence, which maps operational, program, and steering reviews to the section 04 forums, and the gate hold rule with its release path, which defines the "material KPI breach" of section 10. It also gives the corrective action path per dimension and the KPI extract for the section 10 evidence pack. Section 10 stays the single home of gate criteria and evidence pack templates.

## Purpose and audience

The program lead runs the reviews and produces the KPI extract, KPI owners find their action page, and the AI council decides gates. Status and thresholds: [Targets and thresholds](./targets-and-thresholds.md). Copilot Studio is out of scope.

## Key considerations

### Reviews and actions: review cadence

North Star default, adjustable. Forums and decision rights: [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md).

| Review | Stage cadence | Section 04 home | Inputs | Decides |
|---|---|---|---|---|
| Operational review | Weekly in the controlled pilot and each wave's support period; monthly otherwise | Operations review | Operational measures | Corrective actions |
| Program review | Monthly from the controlled pilot | Program lead's "Roadmap upkeep, adoption, and measurement" decision right; a working review, not a new forum | All measures; open actions | Cross-dimension actions, threshold proposals, escalations |
| Steering review | Quarterly at every stage | AI council, with quarterly governance review inputs | KPI extract; recertification and access review results | Gate decisions, value-to-cost results, threshold changes |

Inputs come from the KPI scorecard (tool: the organization's choice) before Production and from a store extract from Production ([Measurement data foundation](./measurement-data-foundation.md)).

### Reviews and actions: corrective actions

Trigger: act status ([status rule](./targets-and-thresholds.md)); follow-up at the next review of the same cadence. Dimension owners: [KPI catalog](./kpi-catalog.md).

| Dimension | Trigger | Decision owner | Action page |
|---|---|---|---|
| ADO | Act status | Program lead | [Re-enablement](../07-adoption-change/measuring-adoption.md), [training](../07-adoption-change/training-curriculum.md), [champions](../07-adoption-change/champions-and-community.md) |
| VAL | Act status | Business owner with the program lead | [Scenarios](../07-adoption-change/personas-and-scenarios.md), [workflow design](../08-integration-workflows/workflow-design.md) |
| QUA | Act status | Platform owner | [Testing and operations](../06-extensibility/testing-and-operations.md), [support](../07-adoption-change/support-and-feedback.md) |
| SEC | Act status | Security and compliance reviewer | [Oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md), [incident response](../05-security-compliance-responsible-ai/incident-response.md) |
| REL | Act status | Platform owner | [Release pipeline](../06-extensibility/release-pipeline.md), [integration operations](../08-integration-workflows/integration-operations.md) |
| COS | Act status | Cost owner | [Optimization](../03-licensing-and-cost/optimization-and-unit-economics.md), [license lifecycle](../03-licensing-and-cost/license-lifecycle.md) |
| REU | Act status | Platform owner | [Publishing and catalog](../06-extensibility/publishing-and-catalog.md) |
| GOV | Act status | Platform owner | [Lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md), [exceptions](../04-governance-operating-model/approvals-and-exceptions.md) |

For an inconclusive value result, Microsoft advises checking baseline accuracy, whether the workflow changed, and whether enough time has passed [S-460].

Illustrative example: a Medium-tier integration at 99.2% availability in Production is in watch, so the platform owner raises it at the operations review ([Integration operations](../08-integration-workflows/integration-operations.md)); a second watch reading makes it act, which holds the next gate because REL is a control KPI.

### Reviews and actions: gate rule

North Star default, adjustable. This gate hold rule and its release path define the "material KPI breach" of [Stage criteria](../10-roadmap-maturity/stage-criteria.md), which keeps the gate criteria. Control KPIs are SEC, REL, and GOV.

| KPI condition at the gate | Result | Release path |
|---|---|---|
| All named KPIs on track or watch | Gate may advance | Not needed |
| Control KPI in act or with no data | Gate hold | Recovery, or a time-limited section 04 exception approved by the security and compliance reviewer and the AI council, with an expiry date and a corrective action |
| Other named KPI in act or with no data | AI council decides | Advance with a recorded rationale and a corrective action, or hold |

The exception follows [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md) and the [exception template](../12-appendix/exception-template.md), including the expiry rule. Changes to thresholds, calculations, or this rule follow [change control](./kpi-catalog.md).

### Reviews and actions: KPI extract

The program lead produces the KPI part of the evidence pack from the scorecard or store; [Evidence packs](../10-roadmap-maturity/evidence-packs.md) keeps the templates.

| Field | Content |
|---|---|
| Measure | KPI id and measure for each KPI the stage names |
| Stage threshold | Value; risk tier for control KPIs |
| Stage-entry baseline | Value and date |
| Last two readings | Values with dates |
| Status | On track, watch, act, or no data |
| Source | Source of record with status label |
| Owner note | Explanation, including the reason for no data |
| Corrective action | Action page and follow-up review |

## Recommendations

1. Add the three reviews to the section 04 forum calendar before the controlled pilot.
2. Record every act status with its owner, action page, and follow-up review.
3. Close data gaps on control KPIs before the steering review.
4. Produce the KPI extract from the scorecard or store that the reviews use.
5. Release a held gate only through an approved, time-limited section 04 exception.

## Diagrams

### D-09-09 – Review and action loop with gate hold

**Tier**: generic

```mermaid
flowchart LR
  R["Readings"] --> S["Status: on track, watch, act, or no data"]
  S --> O["Operational review"]
  S --> P["Program review"]
  S --> T["Steering review"]
  O -->|"act"| A["Corrective action"]
  P -->|"cross-dimension act"| A
  P -.->|"escalation"| T
  A -->|"re-measured at the next review"| R
  T --> G{"Gate decision"}
  G -->|"named KPIs on track or watch"| V["Advance"]
  G -->|"control KPI in act or no data"| H["Gate hold"]
  G -->|"other named KPI in act or no data"| C["AI council decides"]
  C -->|"rationale and corrective action"| V
  C -->|"hold"| H
  H -->|"time-limited exception with expiry"| V
  H -->|"corrective action"| A
```

**Legend**: Rectangles are readings, reviews, actions, and outcomes; diamonds are decisions; labeled arrows give the condition or output; the dashed arrow is an escalation.

**Caption**: Supports deciding, for each reading, which review acts on it, which corrective action follows, and whether a stage gate advances or holds.

**Description**: Readings get a status: on track, watch, act, or no data. The operational, program, and steering reviews read the statuses. The operational review sends act statuses to a corrective action, and the program review sends cross-dimension items there and escalates to the steering review. Every corrective action is re-measured at the next review. At the steering review the gate decision advances the stage when all named KPIs are on track or watch, holds it when a control KPI is in act or has no data, and sends any other named KPI in act or without data to the AI council, which advances with a rationale and corrective action or holds. A held gate advances only through a time-limited exception with an expiry; otherwise it leads to corrective action.

**Sources**: North Star design; no product facts.

### D-09-10 – Evidence pack production

**Tier**: product-specific

![Diagram of evidence pack production: the consolidated measurement data store feeds the KPI scorecard, which feeds the operational and program reviews and the KPI extract for the section 10 evidence pack; the operational review, held at the section 04 operations review, assigns corrective actions on the action pages; the program review escalates to the AI council; at the steering review the AI council decides the gate, records a hold in the decision log, and records a time-limited release exception in the exception register; actions are re-measured in the store.](./diagrams/reviews-and-actions.drawio.svg)

**Steps**:

1. Readings get a status in the scorecard or store; from Production, the store feeds the KPI scorecard.
2. The operational review, held at the section 04 operations review, assigns corrective actions on the action pages in sections 03 to 08.
3. The program review escalates cross-dimension items to the AI council.
4. The program lead produces the KPI extract for the evidence pack.
5. The AI council decides the gate at the steering review.
6. A control KPI in act or without data holds the gate; the hold is recorded in the decision log.
7. A time-limited section 04 exception with an expiry, recorded in the exception register, can release it.
8. Actions are re-measured at the next review.

**Legend**: Boundary boxes show measurement, reviews, section 04 forums, action pages, and records; numbered markers match the Steps list; unnumbered arrows are review inputs, and the dashed arrow links the operational review to the forum where it is held. Microsoft 365 generic glyphs [S-002]: Database for the consolidated measurement data store and Data Bar Vertical for the KPI scorecard (no official icon; the store technology and the scorecard tool are the organization's choice), Chart Multiple for the KPI extract, Calendar Month for reviews, People Team for forums, Clipboard Task List for action pages, and Document Bullet List for the decision log and exception register.

**Caption**: Shows who produces the KPI evidence for a stage gate, which forum decides, and where holds, releases, and corrective actions are recorded.

**Description**: In the measurement box, readings get a status in the KPI scorecard, fed from Production by the consolidated measurement data store. The scorecard feeds the operational and program reviews, and the program lead produces the KPI extract for the section 10 evidence pack, which goes to the steering review. The operational review, held at the section 04 operations review, assigns corrective actions on the action pages in sections 03 to 08. The program review escalates cross-dimension items to the AI council. At the steering review the AI council decides the gate: a control KPI in act or without data holds it, recorded in the decision log, and a time-limited section 04 exception with an expiry, recorded in the exception register, can release it. Corrective actions are re-measured at the next review.

**Sources**: [S-002].

## Security, governance, and measurement implications

- Reviews and the KPI extract use group-level data only ([Measurement privacy](./measurement-privacy.md)).
- Gate-release exceptions sit in the exception register, so an overdue one shows in GOV-O ([KPI catalog](./kpi-catalog.md)).
- Access to the scorecard and extracts follows [Reporting views](./reporting-views.md).

## Known limitations and status

- Microsoft gives each metric an owner and a review date [S-461]; a review cadence or gate rule for Copilot programs: not documented by Microsoft (verified 2026-11-23).
- Source windows differ, so a weekly review can show an unchanged reading; the Microsoft Copilot Dashboard covers the previous 28 days with up to 6 days delay [S-141] ([Data sources](./data-sources.md)).

## Deferred detail

- Evidence pack templates and the KPI extract layout: [Evidence packs](../10-roadmap-maturity/evidence-packs.md).
- Covered in [Automation catalog](../11-continuous-evaluation/automation-catalog.md).
- Deferred: Organization-specific review calendars and minutes templates (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Measurement and KPIs overview](./index.md)
- [KPI catalog](./kpi-catalog.md)
- [Targets and thresholds](./targets-and-thresholds.md)
- [Measurement data foundation](./measurement-data-foundation.md)
- [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)
- [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)
- [Exception template](../12-appendix/exception-template.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-460] How to measure the business impact of AI, not just usage (Microsoft Adoption): https://adoption.microsoft.com/en-us/copilot/measure-business-impact/
- [S-461] Build your AI strategy in four decisions (Microsoft Adoption): https://adoption.microsoft.com/en-us/copilot/build-your-ai-strategy/
