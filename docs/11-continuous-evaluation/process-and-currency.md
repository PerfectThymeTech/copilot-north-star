---
title: Process and currency
section: 11-continuous-evaluation
status: foundation
audience: [program lead, enterprise architect, platform owner, AI council]
last-reviewed: 2026-11-25
diagram-style: reference
length-justification: The page is the single home of the process targets, prioritization, and revalidation defaults, which readers need together to find a measure, an owner, a forum, and a deadline.
---

# Process and currency

## Summary

This page is the home of the North Star defaults that keep the evaluation process on pace and the North Star current: the process targets, including launch-day changes and the "no qualifying changes" rule; the prioritization order; and the two revalidation levels. Targets are computed from the evaluation record dates and count features, not posts. GOV-O (5) and QUA-L (4) are section 09 KPIs, defined and thresholded there. All measures are reported at the monthly program review. A changed Microsoft fact updates the pages, the source register, and the revalidation checklist within 10 business days of the decision; the "Before each review" items are re-checked every 2 weeks, and the full checklist quarterly.

## Purpose and audience

The program lead reports the process and is accountable for the currency of the North Star. The platform owner triages changes and brings them to each design authority review. Workstream owners ([Roadmap planning](../10-roadmap-maturity/roadmap-planning.md)) update the pages of their sections, the enterprise architect checks cross-section consistency, and the AI council decides escalations. Copilot Studio is out of scope.

## Key considerations

### Process and currency: process targets

North Star default, adjustable. Targets count features (one evaluation record each), not posts, computed from the record dates ([Evaluation criteria](./evaluation-criteria.md)) in the evaluation record store (the organization's choice).

| Measure | Target | Where reported | KPI (09) |
|---|---|---|---|
| Relevant changes triaged: post or logged date to triage date | 90% within 5 business days | Monthly program review | – |
| Changes announced ahead (a roadmap entry or an advance post) decided before they reach users: decision date against the date the change reaches users | 95% | Monthly program review | GOV-O (5) |
| Launch-day changes decided within the section 04 [decision time](../04-governance-operating-model/risk-tiers.md) for their tier: evaluate date to decision date, less the pilot period | 90%, reported separately from the 95% | Monthly program review | – |
| Backlog age, from the first post or logged date | No open item older than 60 days without a revisit date | Monthly program review | – |
| Re-tests passed after Microsoft changes | Set in [Quality evaluation](./quality-evaluation.md) | Monthly program review | QUA-L (4) |

KPI definitions and thresholds: [KPI catalog](../09-measurement-kpis/kpi-catalog.md) and [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md); they aren't restated here.

- The decision clock starts at the triage outcome "evaluate"; a recorded pilot, including its one extension, is subtracted, while early observation isn't ([Adoption decisions](./adoption-decisions.md)).
- Changes not announced ahead, including changes first seen at rollout and licensing changes from the cost owner's monthly check ([Change intake](./change-intake.md)), count toward the launch-day target.
- No qualifying changes: a period with nothing to count is recorded as "no qualifying changes", with the list of evaluation records as proof, and counts as on track, not no data, for GOV-O (5), QUA-L (4), and the launch-day target ([KPI catalog edge cases](../09-measurement-kpis/kpi-catalog.md)). Otherwise GOV-O (5) follows the section 09 [gate hold rule](../09-measurement-kpis/reviews-and-actions.md) as a control KPI.
- Message center posts are scored with the criteria in [Evaluation criteria](./evaluation-criteria.md) and measured by these targets; the section 08 [ITSM intake](../08-integration-workflows/itsm-integration.md) delivers them.
- The section 10 "continuous evaluation" definition uses these targets ([Stage criteria](../10-roadmap-maturity/stage-criteria.md)); adopted-feature usage is measured through the existing ADO KPIs.

### Process and currency: prioritization

North Star default, adjustable. When the backlog exceeds capacity, the program lead orders it:

1. Major Microsoft changes ([change tests](../10-roadmap-maturity/sustain-and-revert.md)) and changes that affect a mandatory control.
2. Features turned on by default or with an action-required date, by the date they reach users.
3. Other changes by [risk tier](../04-governance-operating-model/risk-tiers.md): High, Medium, Low.
4. Value requests from business owners.

Items that can't be evaluated in time get a revisit date. A priority 1 or 2 item that can't be decided before it reaches users is escalated by the program lead to an extra AI council review, and the pre-emptive options in [Adoption decisions](./adoption-decisions.md) apply. Queued pilots follow the same order ([Pilots and release timing](./pilots-and-release-timing.md)).

Illustrative example: 40 open changes (2 major, 9 turned on by default, 21 others, 8 value requests) and capacity for 25. The 2 major changes come first, then the 9 default-on features by date, then 14 others by risk tier; the remaining 7 and the 8 value requests get revisit dates.

### Process and currency: reporting

At the section 09 [monthly program review](../09-measurement-kpis/reviews-and-actions.md), the program lead reports the process measures, running pilots, conditions due, and open items with their revisit dates; a summary goes to the quarterly steering review. The GOV-O (5) and QUA-L (4) readings go to the section 09 consolidated measurement data store ([Measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md)).

### Process and currency: revalidation

North Star default, adjustable. The appendix [revalidation checklist](../12-appendix/revalidation-checklist.md) stays the list; the program lead is accountable for every row. The section 04 [Feature revalidation](../04-governance-operating-model/monitoring-and-improvement.md) review follows the two levels.

| Trigger | What is updated | Owner | Timing |
|---|---|---|---|
| A decision changes a Microsoft fact, including a licensing change from the cost owner's monthly check | Affected pages and `last-reviewed` dates; [source register](../12-appendix/source-register.md) entry (retrieved date, status); checklist item | Workstream owner of each affected section | Within 10 business days of the decision |
| Design authority review ([forums](../04-governance-operating-model/decision-rights-and-forums.md)) | Relevant changes from the weekly review; "Before each review" items | Platform owner | Every 2 weeks, before each review |
| Steering review | Full checklist against Microsoft Learn | Program lead; workstream owners update | Quarterly, before the review |
| Page age | Every page (no `last-reviewed` date older than 12 months); cross-section consistency | Workstream owners; enterprise architect | At least yearly |
| Divergence from an earlier statement | [Decision log](../12-appendix/decision-log.md) entry | Workstream owner | With the page update |

### Process and currency: documentation updates for a new capability

The follow-through in [Adoption decisions](./adoption-decisions.md) pairs the section 10 capability unlock proposal, approved under the section 04 [decision rights](../04-governance-operating-model/decision-rights-and-forums.md) for the change's risk tier, with these updates within 10 business days of the decision:

- the affected pages and their `last-reviewed` dates, by each section's workstream owner;
- the source register entry for each Microsoft page cited (retrieved date and status);
- a revalidation checklist item for any preview, Frontier, or changing fact;
- a decision log entry where the capability changes an earlier statement.

### Process and currency: edge cases

- The backlog exceeds capacity: prioritization applies, and lower items get a revisit date.
- Microsoft documentation is silent or inconsistent: record "not documented by Microsoft (verified `<date>`)" or both statements, and add a revalidation checklist item.

## Recommendations

1. Keep the post or logged, triage, evaluate, decision, and pilot dates in every evaluation record, so each target is computed, not estimated.
2. Record "no qualifying changes" with the list of evaluation records instead of leaving a period empty.
3. Apply the priority order whenever the backlog exceeds capacity, and escalate a priority 1 or 2 item as soon as it risks reaching users undecided.
4. Track each documentation update as a follow-through item with its 10-business-day due date.
5. Schedule the full checklist run before each quarterly steering review, with each workstream owner's sections assigned.

## Diagrams

### D-11-19 – Process and currency loops

**Tier**: generic

```mermaid
flowchart LR
  subgraph PR["Process"]
    R["Evaluation records with dates"] --> M["Process measures counted by feature"]
    M --> V["Monthly program review"]
    V --> Q{"Backlog over capacity?"}
    Q -->|"yes"| O["Priority order 1 to 4"]
    O -->|"priority 1 or 2 at risk"| E["Extra AI council review"]
    O -->|"not evaluable in time"| D["Revisit date"]
  end
  subgraph CU["Currency"]
    F["Changed Microsoft fact"] --> U["Pages, source register, and checklist updated within 10 business days"]
    U --> K["Full checklist run quarterly"]
    K --> Y["Yearly page review"]
    Y -->|"divergences"| L["Decision log"]
  end
  R -.->|"decision changes a fact"| F
```

**Legend**: The two boxes are the process loop and the currency loop; rectangles are records, measures, reviews, and updates; the diamond is a decision; labeled arrows give the condition; the dashed arrow links a decision that changes a Microsoft fact to the currency loop.

**Caption**: Supports deciding how the evaluation process is measured and prioritized, and when the North Star documentation is updated and revalidated.

**Description**: In the process loop, evaluation records with their dates give process measures counted by feature, which go to the monthly program review. When the backlog is over capacity, the priority order 1 to 4 applies: a priority 1 or 2 item at risk goes to an extra AI council review, and an item that can't be evaluated in time gets a revisit date. In the currency loop, a decision that changes a Microsoft fact updates the pages, the source register, and the revalidation checklist within 10 business days; the full checklist runs quarterly, every page is reviewed yearly, and divergences go to the decision log.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-128, DR-131); no product facts.

### D-11-20 – Process measures and North Star currency

**Tier**: product-specific

![Diagram of process measures and North Star currency: Microsoft Learn and release information feed change items into evaluation records in the program; the records give process measures, which go to the section 09 KPI store and to the monthly program review, which escalates priority 1 or 2 items at risk to the quarterly steering review and AI council; a decision that changes a Microsoft fact updates the section pages, the source register, and the revalidation checklist; the checklist is re-checked against Microsoft Learn, divergences go to the decision log, and the section pages are reviewed yearly against Microsoft Learn.](./diagrams/process-and-currency.drawio.svg)

**Steps**:

1. Evaluation records give the counts for triage time, decisions before users, and backlog age.
2. The GOV-O and QUA-L measures go to the section 09 KPI store.
3. The monthly program review checks the targets and sets priorities.
4. Priority 1 or 2 items at risk go to an extra AI council review.
5. A changed Microsoft fact updates pages, the register, and the checklist within 10 business days.
6. The "Before each review" items are re-checked every 2 weeks; the full checklist runs quarterly against Microsoft Learn before the steering review.
7. Divergences are recorded in the decision log.
8. Every page is reviewed at least yearly; the enterprise architect checks consistency.

**Legend**: Boundary boxes show Microsoft, the program, and the North Star documentation; numbered markers match the Steps list; marker 5 sits on a connector that branches to the section pages, the source register, and the revalidation checklist; the unnumbered arrow from Microsoft is change intake ([Change intake](./change-intake.md)). Microsoft 365 generic glyphs [S-002]: Globe for Microsoft Learn and release information (Message center and the Microsoft Copilot Roadmap have no official icon), Clipboard Task List for evaluation records (store: the organization's choice), Data Bar Vertical for process measures, Database for the section 09 KPI store (the consolidated measurement data store; technology the organization's choice), Calendar Month for the monthly program review, People Team for the quarterly steering review and AI council, Document Multiple for section pages, Document Bullet List for the source register, Checkmark Circle for the revalidation checklist, and Notebook for the decision log.

**Caption**: Shows where the process measures come from and go, who acts on them, and how a changed Microsoft fact reaches the North Star pages and registers.

**Description**: Microsoft Learn and release information, such as Message center and the Microsoft Copilot Roadmap, feed change items into the evaluation records in the program box. The records give the counts for triage time, decisions before users, and backlog age as process measures; the GOV-O and QUA-L measures go to the section 09 KPI store. The monthly program review checks the targets and sets priorities, and priority 1 or 2 items at risk go to an extra AI council review. A decision that changes a Microsoft fact updates the section pages, the source register, and the revalidation checklist within 10 business days. The checklist's "Before each review" items are re-checked every 2 weeks, and the full checklist runs quarterly against Microsoft Learn before the steering review; divergences go to the decision log. Every page is reviewed against Microsoft Learn at least yearly, and the enterprise architect checks consistency.

**Sources**: [S-002], [S-222], [S-487]; North Star design ([decision log](../12-appendix/decision-log.md), DR-128, DR-131)

## Security, governance, and measurement implications

- Process measures and reports use counts and rates only ([Measurement privacy](../09-measurement-kpis/measurement-privacy.md)); security findings stay in the restricted part of the record ([Evaluation criteria](./evaluation-criteria.md)).
- GOV-O is a control KPI, so GOV-O (5) in act or with no data holds a gate ([Reviews and actions](../09-measurement-kpis/reviews-and-actions.md)).
- Revalidation results are the evidence of the section 04 Feature revalidation review.

## Known limitations and status

- Message center promises at least 30 days' notice of major updates when an admin must act [S-222], while it now often posts launch-day announcements instead of early notifications [S-497] (inconsistency, verified 2026-11-24); hence the separate launch-day target.
- Microsoft can't give the exact date a change reaches an organization [S-496]; Roadmap release dates are estimates subject to change [S-487], and generally available features roll out gradually within a tenant, with possible pauses [S-499] (verified 2026-11-24). The record takes the date a change reaches users from its source and updates it with later posts.
- A mapping from roadmap ids to Message center posts is not documented by Microsoft (verified 2026-11-24), so linking change items to one record per feature is a manual step.

## Deferred detail

- Deferred: Organization-specific process dashboards and review minutes (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Continuous evaluation and improvement overview](./index.md)
- [Change intake](./change-intake.md)
- [Evaluation criteria](./evaluation-criteria.md)
- [Adoption decisions](./adoption-decisions.md)
- [Quality evaluation](./quality-evaluation.md)
- [Automation catalog](./automation-catalog.md)
- [KPI catalog](../09-measurement-kpis/kpi-catalog.md)
- [Reviews and actions](../09-measurement-kpis/reviews-and-actions.md)
- [Roadmap planning](../10-roadmap-maturity/roadmap-planning.md)
- [Monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md)
- [Revalidation checklist](../12-appendix/revalidation-checklist.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
- [S-487] Microsoft Copilot Roadmap: https://www.microsoft.com/en-us/microsoft-365/roadmap
- [S-496] Message center FAQ: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-faq
- [S-497] What's new in Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-updates
- [S-499] Modern release options FAQ: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/release-options-faq
