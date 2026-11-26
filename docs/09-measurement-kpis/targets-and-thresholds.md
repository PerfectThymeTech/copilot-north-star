---
title: Targets and thresholds
section: 09-measurement-kpis
status: foundation
audience: [program lead, AI council, platform owner, security and compliance reviewer, cost owner, business owner]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The complete default threshold table per stage and risk tier must stay in one place for gate decisions.
---

# Targets and thresholds

## Summary

A KPI reading leads to a decision only when it is compared with a target. This page is the single home of five North Star defaults: the minimum KPI set with the vanity rule, the threshold approach, the status rule (on track, watch, act, no data), the default thresholds per stage, and risk-tier variants for the control KPIs (SEC, REL, GOV). Control and hygiene measures get default numbers; adoption, value, reuse, and unit cost get baseline-relative targets from the business owner. Microsoft's peer benchmarks are context only. Definitions: [KPI catalog](./kpi-catalog.md); gate criteria: [Roadmap and maturity](../10-roadmap-maturity/index.md).

## Purpose and audience

Program leads select the minimum set and record status; the AI council decides gates; platform owners and security and compliance reviewers own control thresholds; cost owners own cost hygiene; business owners set baseline-relative targets. Actions after a status, including the gate hold rule: [Reviews and actions](./reviews-and-actions.md). Copilot Studio is out of scope.

## Key considerations

### Targets and thresholds: minimum KPI set

North Star default, adjustable: the KPIs that section 10 names for the stage, plus at least one leading and one outcome measure for every other dimension in use; each wave adds ADO-L, ADO-O, VAL-L, and VAL-O for its scenarios. A pilot in several business units reports each measure per business unit where the source of record breaks down by group, at or above the [section 07 minimum](../07-adoption-change/measuring-adoption.md), and otherwise as a pilot total.

| Stage | KPIs named by section 10 | Added per dimension in use | Added per wave |
|---|---|---|---|
| Foundation | SEC-L, COS-L, GOV-L, VAL-L | One leading and one outcome measure per other dimension | – (no wave yet) |
| Controlled pilot | ADO-L, ADO-O, QUA-O, SEC-O, COS-O, VAL-O | Same | ADO-L, ADO-O, VAL-L, VAL-O for its scenarios |
| Production | REL-L, REL-O, QUA-L, QUA-O, SEC-O, COS-O | Same | Same |
| Scale | REU-L, REU-O, GOV-L, GOV-O, ADO-L, COS-O | Same | Same |
| Agentic enterprise | VAL-O, SEC-O, REL-O, GOV-O, QUA-O | Same | Same |

Vanity rule (North Star default, adjustable): no usage measure is reported without the outcome measure of the same scenario. When usage rises without value (for example more prompts, no outcome change), leading and outcome measures are read together, and a usage measure shown alone is flagged as a vanity measure.

### Targets and thresholds: threshold approach

North Star default, adjustable:

- **Default numbers** for control and hygiene measures: SEC, GOV, REL, QUA, cost hygiene (unassigned licenses, license utilization), and process measures in ADO and VAL (training, onboarding, support resolution, recorded baselines).
- **License utilization**: an act status leads to the section 03 license review and reclamation ([License lifecycle](../03-licensing-and-cost/license-lifecycle.md)); a business owner may set a higher stage-entry target, never a lower one.
- **Baseline-relative targets** for outcome-driven measures (adoption, business value, reuse, unit cost): the business owner sets them at stage entry and records them with the baseline.
- **Microsoft's peer benchmarks** are context only, never the target.
- **Record**: measure, stage, target, tolerance band, risk tier (control KPIs only), who set it, and the date; changes follow the [KPI catalog](./kpi-catalog.md) change control.

Microsoft asks for a baseline in the system of record and a 90-day target, owner, and review date per metric [S-460], [S-461].

### Targets and thresholds: status rule

North Star default, adjustable: each reading gets exactly one status. Tolerance band: "Default 10% of the threshold; 0 for pass-or-fail controls; set per measure where a percentage band is meaningless (availability)"; it lies below a lower limit (≥) and above an upper limit (≤).

| Status | Condition | Action |
|---|---|---|
| On track | Meets the threshold | Keep the review cadence |
| Watch | Within the tolerance band | Owner note; recheck at the next review |
| Act | Beyond the band, or a second watch in a row | Dimension owner starts a corrective action ([Reviews and actions](./reviews-and-actions.md)) |
| No data | No timely reading; the owner records the reason | Two reviews in a row without data count as act |

Illustrative example: against ≥ 80%, a reading of 75% is watch and 70% is act. A Medium-tier integration at 99.2% availability in Production is watch (band down to 99.0%); a second watch makes it act, and as a control KPI it holds the gate ([gate hold rule](./reviews-and-actions.md)).

### Targets and thresholds: default thresholds by stage

North Star default, adjustable. Foundation values are pass-or-fail readiness checks that the section 10 Foundation exit ("SEC-L and COS-L meet thresholds") tests; every other measure records a baseline then. "Baseline" and "Measured" mean recorded without a threshold, "Same" repeats Production, and "–" means no threshold at that stage. Sources of record: [KPI catalog](./kpi-catalog.md); licenses and roles: [Data sources](./data-sources.md).

| Measure | Foundation | Controlled pilot | Production | Scale | Agentic enterprise | Tier variant | Band |
|---|---|---|---|---|---|---|---|
| SEC-L control baseline readiness: audit on, labeling baseline defined, Conditional Access tested in report-only (pilot group) | 100% | – | – | – | – | – | 0 |
| SEC-L wave sites remediated before launch | Baseline | 100% | 100% | 100% | 100% | – | 0 |
| SEC-L users in scope under the Conditional Access default | Baseline | 100% of pilot group | 100% of all users | 100% | 100% | – | 0 |
| SEC-L label coverage of in-scope sites | Baseline | Baseline | ≥ 80% | ≥ 90% | ≥ 95% | High-tier agent knowledge sources 100% from Production | 10% |
| SEC-O Critical AI incidents contained within 4 hours | Baseline | 100% | 100% | 100% | 100% | – | 0 |
| SEC-O High AI incidents contained within 24 hours | Baseline | ≥ 90% | ≥ 95% | ≥ 95% | ≥ 95% | – | 10% |
| SEC-O unresolved critical findings at the gate | Baseline | 0 | 0 | 0 | 0 | – | 0 |
| REL-L releases with regression evidence and rollback test | Baseline | 100% | 100% | 100% | 100% | Medium and High; Low: sample prompts | 0 |
| REL-L wave sites passing the network runbook checks | Baseline | 100% | 100% | 100% | 100% | – | 0 |
| REL-O availability against the recorded service level | Baseline | Measured | Medium ≥ 99.5%, High ≥ 99.9% | Same | Same | Low best effort | Watch to Medium 99.0%, High 99.8% |
| REL-O recovery within target | Baseline | Measured | 100% | 100% | 100% | Medium 1 business day, High 4 hours | 0 |
| REL-O integration error rate (server errors ÷ calls) | Baseline | Measured | Medium ≤ 2%, High ≤ 1% | Same | Same | Tiered | 10% |
| REL-O change failure rate | Baseline | Measured | ≤ 15% | ≤ 15% | ≤ 10% | High ≤ 10% from Production | 10% |
| GOV-L assets with a named owner and current review | 100% (named owner) | 100% | 100% | 100% | 100% | – | 0 |
| GOV-L ownerless agents resolved within 30 days | Baseline | 100% | 100% | 100% | 100% | – | 0 |
| GOV-L recertifications on time | Baseline | – | ≥ 95% | ≥ 95% | ≥ 95% | High 100% | 10% (0 for High) |
| GOV-O overdue exceptions | Baseline | 0 | 0 | 0 | 0 | – | 0 |
| GOV-O approval decisions within target time | Baseline | ≥ 80% | ≥ 90% | ≥ 90% | ≥ 90% | 5, 10, 20 business days by tier | 10% |
| GOV-O changes announced ahead decided before reaching users | – | Baseline | ≥ 95% | ≥ 95% | ≥ 95% | – | 10% |
| QUA-L Medium and High-tier extensions with a current test set | Baseline | 100% | 100% | 100% | 100% | – | 0 |
| QUA-L test-set pass rate at release | Baseline | ≥ 85% | ≥ 90% | ≥ 90% | ≥ 95% | – | 10% |
| QUA-L wrong-answer reports triaged within 5 business days | Baseline | ≥ 90% | ≥ 90% | ≥ 90% | ≥ 90% | – | 10% |
| QUA-L re-tests passed after Microsoft changes: security categories | – | – | 100% | 100% | 100% | – | 0 |
| QUA-L re-tests passed after Microsoft changes: quality at or above baseline | – | – | ≥ 90% | ≥ 90% | ≥ 95% | – | 10% |
| QUA-O task success rate (sampled) | Baseline | ≥ 80% | ≥ 85% | ≥ 85% | ≥ 90% | – | 10% |
| QUA-O satisfaction rate | Baseline | ≥ 70% | ≥ 75% | ≥ 75% | ≥ 80% | – | 10% |
| COS-L license utilization (28 days), cost hygiene | Baseline | ≥ 70% | ≥ 80% | ≥ 80% | ≥ 85% | – | 10% |
| COS-L unassigned licenses | Baseline | ≤ 10% | ≤ 5% | ≤ 5% | ≤ 5% | – | 10% |
| COS-L spending policies with alerts and a cost owner | 100% | 100% | 100% | 100% | 100% | – | 0 |
| COS-O budget variance per policy (monthly) | Baseline | Within ±20% | Within ±10% | Within ±10% | Within ±10% | – | 10% |
| COS-O inactive licenses (60 days) reclaimed or justified | Baseline | 100% | 100% | 100% | 100% | – | 0 |
| ADO-L Cowork module before Cowork access | Baseline | 100% | 100% | 100% | 100% | – | 0 |
| ADO-L Premium onboarding within two weeks | Baseline | ≥ 90% | ≥ 90% | ≥ 90% | ≥ 90% | – | 10% |
| ADO-L Champion coverage per team | – | 100% of pilot teams | 100% of teams in live waves | 100% of teams meet the section 07 ratio | 100% (Scale coverage sustained) | – | 0 |
| ADO-O support requests resolved within section 07 targets | Baseline | ≥ 90% | ≥ 90% | ≥ 90% | ≥ 90% | – | 10% |
| VAL-L scenarios with a baseline before go-live | 100% (pilot scenarios) | 100% | 100% | 100% | 100% | – | 0 |

Champion coverage per team counts teams with at least one active champion; the ratio lives in [Champions and community](../07-adoption-change/champions-and-community.md) and the adoption clause in [Stage criteria](../10-roadmap-maturity/stage-criteria.md).

All other measures (adoption rates, retention, survey, value change, reuse, and unit cost, including credits per Cowork task and per successful task) get baseline-relative targets that the business owner sets at stage entry and records with the baseline ([Value measurement](./value-measurement.md)).

Values that other sections own (the time limits in measure names and tier variants) keep their homes there: [license reclamation](../03-licensing-and-cost/license-lifecycle.md), [spending alerts](../03-licensing-and-cost/spending-policy-patterns.md), [decision times and exception expiry](../04-governance-operating-model/approvals-and-exceptions.md), [ownerless resolution](../04-governance-operating-model/agent-and-extension-lifecycle.md), [incident targets](../05-security-compliance-responsible-ai/incident-response.md), [support targets, including quality triage](../07-adoption-change/support-and-feedback.md), [onboarding and the Cowork module](../07-adoption-change/training-curriculum.md), and [service levels and recovery targets](../08-integration-workflows/integration-operations.md).

### Targets and thresholds: risk-tier variants

North Star default, adjustable: risk-tier variants apply only to the control KPIs (SEC, REL, GOV), using the section 04 tiers Low, Medium, and High ([Risk tiers](../04-governance-operating-model/risk-tiers.md)); a reading is compared with the "Tier variant" value for its asset's tier. All other measures have one target per stage.

### Targets and thresholds: benchmarks as context

The Microsoft Copilot Dashboard shows internal benchmarks (employees with similar job functions, regions, or manager roles) and external benchmarks (companies like yours, at least 20 per benchmark); both need 50 or more Copilot or Viva Insights licenses [S-141]. The Viva Insights Copilot headlines template also shows external benchmarks (public preview, verified 2026-11-23) [S-417]. Benchmarks appear only as context in the executive and program views, with their license requirement ([Reporting views](./reporting-views.md)); plans: [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md).

Edge case: below the license count a Copilot Dashboard feature needs (for example benchmarks or sentiment under 50 licenses [S-141]), use the fallback source in [Data sources](./data-sources.md), or mark the measure "not yet measurable" in the KPI scorecard until the count is reached.

## Recommendations

1. At each stage entry, record the minimum KPI set and each threshold with baseline, owner, and date.
2. Pair every usage measure with the outcome measure of its scenario.
3. Apply the status rule at every review; record an owner note for watch, act, and no data.
4. Read SEC, REL, and GOV against the value for the asset's risk tier.
5. Let business owners set baseline-relative targets; never adopt a benchmark as a target.
6. Change gate thresholds only through the [KPI catalog](./kpi-catalog.md) change control.

## Diagrams

### D-09-05 – Status rule

**Tier**: generic

```mermaid
flowchart LR
  R["Reading at a review"] --> T{"Timely reading?"}
  T -- "no" --> N["No data (owner's reason)"]
  T -- "yes" --> C{"Compare with threshold"}
  C -- "meets" --> O["On track"]
  C -- "inside tolerance band" --> W["Watch"]
  C -- "beyond band" --> A["Act"]
  W -- "watch again at next review" --> A
  N -- "no data again at next review" --> A
  A --> K["Corrective action"]
  A -- "control KPI at a gate" --> G["Gate hold"]
  N -- "control KPI at a gate" --> G
```

**Legend**: Rectangles are readings, statuses, and their consequences; diamonds are checks; labeled arrows give the condition for each transition.

**Caption**: Supports deciding the status of a KPI reading and whether it leads to a corrective action or a gate hold.

**Description**: A reading arrives at a review. Without a timely reading, the status is no data with the owner's reason. Otherwise the reading is compared with its threshold: meeting it is on track, a reading inside the tolerance band is watch, and a reading beyond the band is act. A second watch or a second no data at the next review also becomes act. Act starts a corrective action. At a stage gate, a control KPI in act or with no data leads to a gate hold, as described in the [gate hold rule](./reviews-and-actions.md).

**Sources**: North Star design (DR-097); a status rule for Copilot measures is not documented by Microsoft (verified 2026-11-23); baseline and target guidance [S-461].

### D-09-06 – Thresholds by stage and risk tier, with their control sources

**Tier**: product-specific

![Diagram of thresholds by stage and risk tier: control readings from Microsoft Purview, Microsoft Entra ID, Microsoft Agent 365, and admin center cost management in the Microsoft 365 tenant, and from Azure Monitor in the organization's Azure subscription, reach the status rule, which compares them with the North Star thresholds by stage and risk tier and gives the status in the KPI scorecard. The business owner sets baseline-relative targets at stage entry; Microsoft Copilot Dashboard benchmarks reach the scorecard through a dashed connector as context only; the scorecard status goes to the AI council, where a control KPI in act holds the gate.](./diagrams/targets-and-thresholds.drawio.svg)

**Steps**:

1. Control readings arrive from Microsoft Purview, Microsoft Entra ID, Microsoft Agent 365, Azure Monitor, and admin center cost management (the unnumbered connectors join the same flow).
2. Each reading is compared with its stage threshold and, for SEC, REL, and GOV, its tier variant.
3. Inside the tolerance band the status is watch; beyond it, act.
4. The business owner sets baseline-relative targets at stage entry.
5. Microsoft Copilot Dashboard benchmarks appear as context only (50 or more licenses).
6. Status goes to the review; a control KPI in act holds the gate.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; unnumbered connectors are part of step 1; the dashed connector means context only. Official icons: Microsoft Entra ID from the Microsoft Entra set [S-003], Microsoft Agent 365 from the Power Platform set [S-073], and Azure Monitor from the Azure set [S-005]. Generic Microsoft 365 glyphs [S-002]: Clipboard Task List for the North Star thresholds, People for the business owner, Data Bar Vertical for the KPI scorecard, and People Team for the AI council. Microsoft Purview, admin center cost management, and the Microsoft Copilot Dashboard have no official icon and are labeled neutral shapes; the status rule is a labeled neutral shape for a North Star rule.

**Caption**: Shows where control readings come from and how thresholds, baseline-relative targets, and benchmarks combine into one status per measure for the review and the stage gate.

**Description**: In the Microsoft 365 tenant, Microsoft Purview (SEC), Microsoft Entra ID (SEC), Microsoft Agent 365 (GOV), and admin center cost management (COS) supply control readings; Azure Monitor (REL) supplies them from the organization's Azure subscription. The status rule compares each reading with the North Star threshold for its stage and, for SEC, REL, and GOV, its risk tier, and the KPI scorecard (tool is the organization's choice) records on track, watch, act, or no data. Business owners set baseline-relative targets at stage entry. Microsoft Copilot Dashboard benchmarks reach the scorecard as context only. The scorecard status goes to the AI council review, where a control KPI in act holds the gate. Licenses differ per source; for example, the Conditional Access insights workbook needs Microsoft Entra ID P1 and a Log Analytics workspace [S-465] ([Data sources](./data-sources.md)).

**Sources**: [S-002], [S-003], [S-005], [S-065], [S-073], [S-082], [S-112], [S-141], [S-395], [S-465]

## Security, governance, and measurement implications

- Control KPIs (SEC, REL, GOV) in act or with no data feed the [gate hold rule](./reviews-and-actions.md) and its section 04 release path.
- Gate decisions: AI council ([Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)); these defaults: DR-097 ([decision log](../12-appendix/decision-log.md)).
- Readings are group-level ([Measurement privacy](./measurement-privacy.md)).

## Known limitations and status

Verified 2026-11-23.

- Microsoft publishes no target or threshold values for Copilot, Copilot Chat, or Cowork measures (not documented by Microsoft, verified 2026-11-23); every number here is North Star design.
- External benchmarks come from randomized mathematical models and approximations [S-141]; the headlines template is public preview [S-417].
- The satisfaction rate shows only with at least 30 feedback responses from at least five users [S-141], so small pilots may have no data for QUA-O satisfaction.
- Government and sovereign clouds are not assessed.

## Deferred detail

- Deferred: Organization-specific target values per scenario and business unit (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Measurement and KPIs overview](./index.md)
- [KPI catalog](./kpi-catalog.md)
- [Value measurement](./value-measurement.md)
- [Reviews and actions](./reviews-and-actions.md)
- [Data sources](./data-sources.md)
- [Reporting views](./reporting-views.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-112] Learn about Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-395] Monitor Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-api-management
- [S-417] Copilot headlines report (Viva Insights template): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/copilot-headlines
- [S-460] How to measure the business impact of AI, not just usage (Microsoft Adoption): https://adoption.microsoft.com/en-us/copilot/measure-business-impact/
- [S-461] Build your AI strategy in four decisions (Microsoft Adoption): https://adoption.microsoft.com/en-us/copilot/build-your-ai-strategy/
- [S-465] Conditional Access insights and reporting workbook: https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-conditional-access-insights-reporting
