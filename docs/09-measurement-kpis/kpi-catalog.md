---
title: KPI catalog
section: 09-measurement-kpis
status: foundation
audience: [program lead, platform owner, business owner, cost owner, security and compliance reviewer]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: The 16 KPI ids, their measures, sources of record, and producing pages must stay together as the single home of KPI definitions.
---

# KPI catalog

## Summary

This page is the single home of KPI definitions for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork. The 16 KPI ids in eight dimensions keep their meaning; each groups measures with a calculation, source of record, secondary sources, cadence, coverage gap, section 10 stages, and producing pages. North Star defaults with their home here: dimension ownership, the source-of-record rule with one named exception, COS-O cost per task, and change control. Microsoft reports count "active" and "task" differently, so every reading names its report.

## Purpose and audience

Program leads build the KPI scorecard and pick measures with the [minimum KPI set](./targets-and-thresholds.md); dimension owners and business owners supply readings; sections 03 to 08 and 10 link here. Copilot Studio is out of scope.

## Key considerations

### KPI catalog: KPI anatomy

A KPI id groups one or more measures. Each measure states its calculation (numerator, denominator, unit, period); exactly one source of record per stage, with a named fallback; secondary sources with status; cadence (W weekly in the controlled pilot and wave support, M monthly, Q quarterly; [review cadence](./reviews-and-actions.md)); coverage gap with the owner-supplied evidence that fills it; and threshold type, default numeric or baseline-relative ([Targets and thresholds](./targets-and-thresholds.md)).

Validation: every measure has a source of record; a Microsoft-estimated signal is never a source of record for value; Purview audit is never a source of record for adoption or value. Sources are generally available unless labeled (verified 2026-11-23); "owner" means owner-supplied: the named record (release, test, incident, support, learning, approval, or business-system record) is the source of record, and the KPI owner enters its reading in the KPI scorecard ([data sources](./data-sources.md)). Licenses: [Licensing and cost](../03-licensing-and-cost/index.md).

### KPI catalog: dimension ownership

North Star default, adjustable: one owner per dimension, the glossary role of its home section. Business owners supply value data for their scenarios and workflows; operations and support supply support and incident records; the program lead owns the combined KPI scorecard (tool: the organization's choice).

| Dimension | KPI ids | Owner | Home section |
|---|---|---|---|
| Adoption | ADO-L, ADO-O | program lead | [07 Adoption](../07-adoption-change/index.md) |
| Business value | VAL-L, VAL-O | program lead | [09 Value](./value-measurement.md) |
| Quality | QUA-L, QUA-O | platform owner | [06 Testing](../06-extensibility/testing-and-operations.md) |
| Security and compliance | SEC-L, SEC-O | security and compliance reviewer | [05 Security](../05-security-compliance-responsible-ai/index.md) |
| Reliability | REL-L, REL-O | platform owner | [08 Operations](../08-integration-workflows/integration-operations.md) |
| Cost | COS-L, COS-O | cost owner | [03 Cost](../03-licensing-and-cost/index.md) |
| Reuse | REU-L, REU-O | platform owner | [06 Extensibility](../06-extensibility/index.md) |
| Governance | GOV-L, GOV-O | platform owner | [04 Governance](../04-governance-operating-model/index.md) |

### KPI catalog: source-of-record rule

North Star default, adjustable: one source of record per measure and stage, with a named fallback; when sources disagree, the source of record decides and the owner note explains why.

| Purpose | Source of record | Why |
|---|---|---|
| Tenant totals and license use | Microsoft 365 admin center Copilot usage report [S-182] | Every enabled licensed user |
| Adoption by group, role, and wave | Microsoft Copilot Dashboard in Microsoft Viva Insights [S-141] | Groups by HR attribute |
| Cowork tenant totals | Cowork usage report [S-180] | The Copilot Dashboard has no Cowork metrics [S-141] |
| Cowork by group, role, and wave | Consumption Dashboard in Viva Insights [S-184] | Organization and Job function filters; delegation through Combined access [S-412] |
| Cost | Admin center cost management [S-065] | Billing view; the Consumption Dashboard is reference only [S-184] |
| Named exception: credits per Cowork session by group, from Production | Viva Insights custom consumption query [S-428] | Only source of credits and sessions by group |
| Agent use | Agents usage report (preview) [S-256] for users per agent; Microsoft Agent 365 activity [S-382] for sessions | Surfaces differ and don't match [S-382] |
| Control measures | Microsoft Purview reports [S-112]; Conditional Access insights workbook [S-465] | Group-level posture, matches, coverage |

Budget variance, showback, and credits per Cowork task stay on cost management. Microsoft says audit data isn't meant as the basis for Copilot usage reporting [S-182].

"Active" differs by surface (verified 2026-11-23): an intentional action in 7, 28, 90, or 180 days within 48 hours (Copilot usage report), but 7, 30, 90, or 180 days within 24 to 72 hours (reports overview) [S-182], [S-159]; one action in 28 days, up to 6 days late (Copilot Dashboard) [S-141]; 12 of 28 days for an Adoption Score of 100 [S-161].

### KPI catalog: adoption (ADO)

| Id (type) | Measure | Calculation | Source of record (status) | Secondary sources | Cadence | Coverage gap | Stages | Producing pages |
|---|---|---|---|---|---|---|---|---|
| ADO-L (leading) | (1) Active users rate<br>(2) Copilot Chat light track reach<br>(3) Cowork active users rate<br>(4) Agent and integration use<br>(5) Copilot Academy completion<br>(6) Premium onboarding in two weeks<br>(7) Cowork module before access<br>(8) Champion coverage<br>(9) Support requests | (1) Active ÷ enabled licensed users, 28 days<br>(2) Unlicensed users with a prompt ÷ light track users<br>(3) Active Cowork users ÷ Cowork policy members<br>(4) Active users per agent or integration<br>(5–7) Completed ÷ due<br>(8) Teams with a champion ÷ wave teams<br>(9) Per 100 wave users | (1) Copilot usage report [S-182]; groups: Copilot Dashboard [S-141]<br>(2) Copilot Chat usage report [S-158]<br>(3) Cowork usage report [S-180]; groups: Consumption Dashboard [S-184]<br>(4) Agents usage report [S-256] (preview); integration telemetry (owner)<br>(5–9) Learning, champion, service desk records (owner) | Adoption Score [S-161]; Agent 365 activity [S-382]; audit aggregate [S-103] | W, M | Dashboard trendlines need 50 licenses [S-141]; no Cowork in the Dashboard or Adoption Score; Agents report excludes Cowork [S-256] | Controlled pilot, Scale | 07: [strategy](../07-adoption-change/adoption-strategy.md), [champions](../07-adoption-change/champions-and-community.md), [measuring](../07-adoption-change/measuring-adoption.md), [training](../07-adoption-change/training-curriculum.md), [support](../07-adoption-change/support-and-feedback.md); 08: [examples](../08-integration-workflows/worked-examples.md) |
| ADO-O (outcome) | (1) Returning users per wave<br>(2) Usage intensity<br>(3) Cowork retained users<br>(4) Support resolution | (1) Active in this and the prior 28 days ÷ active<br>(2) Habitual and power ÷ licensed, 12 weeks<br>(3) Retained ÷ active Cowork users, 7-day periods<br>(4) Within section 07 targets ÷ resolved | (1–2) Copilot Dashboard [S-141]<br>(3) Cowork usage report [S-180]<br>(4) Service desk (owner) | Derived retention, consumption query, from Production [S-428] | M | Cowork retention tenant-level only; user table from 2026-04-01 [S-180] | Controlled pilot | 07: [strategy](../07-adoption-change/adoption-strategy.md), [measuring](../07-adoption-change/measuring-adoption.md), [support](../07-adoption-change/support-and-feedback.md); 08: [examples](../08-integration-workflows/worked-examples.md) |

### KPI catalog: business value (VAL)

| Id (type) | Measure | Calculation | Source of record (status) | Secondary sources | Cadence | Coverage gap | Stages | Producing pages |
|---|---|---|---|---|---|---|---|---|
| VAL-L (leading) | (1) Baselines before go-live<br>(2) Impact survey favorable share<br>(3) Microsoft-estimated signals | (1) Scenarios and workflows with a baseline ÷ those going live<br>(2) Favorable ÷ all responses, per statement<br>(3) Copilot assisted hours; context, never value | (1) Program register (owner)<br>(2) Viva Pulse [S-143] or the organization's survey tool (the organization's choice)<br>(3) Copilot Dashboard [S-141] (estimate) | Cowork Value tab [S-180] (Frontier, estimate) | M | Self-reported; no survey item on time savings (not documented by Microsoft) | Foundation | 07: [strategy](../07-adoption-change/adoption-strategy.md), [measuring](../07-adoption-change/measuring-adoption.md), [personas](../07-adoption-change/personas-and-scenarios.md) |
| VAL-O (outcome) | (1) Outcome change<br>(2) Workflow value<br>(3) Value-to-cost (optional) | (1) Change against baseline per scenario and wave, with comparison group<br>(2) Same, per section 08 workflow<br>(3) Evidence-backed hours × finance partner rate, against section 03 cost | Business system of record and value studies (owner) | Viva Insights impact and business impact reports (directional) [S-415], [S-416] | Q | No report proves cause; business impact report needs 65 and 65 users [S-416] | Controlled pilot, Scale (review), Agentic enterprise | 03: [unit economics](../03-licensing-and-cost/optimization-and-unit-economics.md); 07: [strategy](../07-adoption-change/adoption-strategy.md), [measuring](../07-adoption-change/measuring-adoption.md); 08: [workflows](../08-integration-workflows/workflow-design.md), [examples](../08-integration-workflows/worked-examples.md) |

### KPI catalog: quality (QUA)

| Id (type) | Measure | Calculation | Source of record (status) | Secondary sources | Cadence | Coverage gap | Stages | Producing pages |
|---|---|---|---|---|---|---|---|---|
| QUA-L (leading) | (1) Test set coverage<br>(2) Test-set pass rate<br>(3) Wrong-answer triage<br>(4) Re-tests passed after Microsoft changes | (1) Medium and High-tier extensions published to the organization with a current test set ÷ all such (Low tier: REL-L)<br>(2) Passed ÷ cases, at release<br>(3) Triaged in 5 business days ÷ reports<br>(4) Re-tested affected items that passed the security categories ÷ re-tested affected items; re-tested affected items at or above their quality baseline ÷ re-tested affected items | (1–3) Release, test, and service desk records (owner)<br>(4) Test records (owner) | – | M | No Microsoft report | Production | 06: [testing](../06-extensibility/testing-and-operations.md); 11: [quality evaluation](../11-continuous-evaluation/quality-evaluation.md) |
| QUA-O (outcome) | (1) Task success rate<br>(2) Satisfaction rate<br>(3) Wrong-answer reports | (1) Successful ÷ sampled tasks (30 or more per scenario)<br>(2) Thumbs up ÷ all reactions, 28 days<br>(3) Per 100 active users of the Copilot usage report | (1) Sampled review (owner)<br>(2) Copilot Dashboard [S-141]<br>(3) Service desk (owner) | – | M, Q | Satisfaction needs 30 responses from 5 users [S-141]; no Cowork task success or satisfaction report | Controlled pilot, Production, Agentic enterprise | 07: [support](../07-adoption-change/support-and-feedback.md); 08: [examples](../08-integration-workflows/worked-examples.md) |

### KPI catalog: security and compliance (SEC)

| Id (type) | Measure | Calculation | Source of record (status) | Secondary sources | Cadence | Coverage gap | Stages | Producing pages |
|---|---|---|---|---|---|---|---|---|
| SEC-L (leading) | (1) Control baseline readiness<br>(2) Wave sites remediated<br>(3) Label coverage<br>(4) Conditional Access coverage<br>(5) DSPM policy coverage | (1) Section 05 Foundation [baseline controls](../05-security-compliance-responsible-ai/control-baseline.md) in place (audit on, labeling baseline defined, Conditional Access default tested in report-only) ÷ required<br>(2) Meeting the closure criterion ÷ wave sites<br>(3) Labeled ÷ in-scope sites<br>(4) Under the default ÷ users in scope<br>(5) Covered ÷ in-scope data | (1) Control baseline record (owner)<br>(2) DSPM data risk assessments [S-106]<br>(3, 5) DSPM [S-112]<br>(4) Conditional Access insights workbook [S-465] | Purview audit [S-103] | W, M | No Cowork data classification [S-100]; content analytics need E5 [S-236]; workbook needs Microsoft Entra ID P1 and Log Analytics [S-465] | Foundation | 05: [baseline](../05-security-compliance-responsible-ai/control-baseline.md), [data protection](../05-security-compliance-responsible-ai/data-protection.md), [identity](../05-security-compliance-responsible-ai/identity-and-access.md), [oversharing](../05-security-compliance-responsible-ai/oversharing-remediation.md), [overview](../05-security-compliance-responsible-ai/index.md) |
| SEC-O (outcome) | (1) Policy matches<br>(2) Risky AI usage alerts<br>(3) AI incidents contained<br>(4) Unresolved critical findings<br>(5) Audit and retention | (1) DLP and communication compliance matches, Copilot and Cowork, trend<br>(2) Per severity<br>(3) Within section 05 targets ÷ AI incidents<br>(4) Count at each review<br>(5) Pass or fail | (1) Activity explorer [S-112]; communication compliance reports [S-450]<br>(2) Insider Risk Management [S-225]<br>(3–4) Incident records (owner)<br>(5) Purview audit [S-103] | – | W, M | No Cowork in DSPM AI observability [S-100]; risky AI usage indicators preview [S-452]; prompt analysis needs E5 plus Copilot [S-236] | Controlled pilot, Production, Agentic enterprise | 05: [incidents](../05-security-compliance-responsible-ai/incident-response.md), [threats](../05-security-compliance-responsible-ai/threat-protection.md), [data protection](../05-security-compliance-responsible-ai/data-protection.md), [overview](../05-security-compliance-responsible-ai/index.md); 08: [examples](../08-integration-workflows/worked-examples.md) |

### KPI catalog: reliability (REL)

| Id (type) | Measure | Calculation | Source of record (status) | Secondary sources | Cadence | Coverage gap | Stages | Producing pages |
|---|---|---|---|---|---|---|---|---|
| REL-L (leading) | (1) Release readiness<br>(2) Component readiness<br>(3) Network readiness | (1) With regression evidence and rollback test ÷ releases (Low tier: sample prompts)<br>(2) Custom integration components with monitoring, runbook, and recovery test ÷ all<br>(3) Passing section 08 network checks ÷ wave sites | Release, integration, and network records (owner) | – | M | No Microsoft report | Production | 06: [testing](../06-extensibility/testing-and-operations.md); 08: [operations](../08-integration-workflows/integration-operations.md), [network](../08-integration-workflows/network-runbook.md) |
| REL-O (outcome) | (1) Availability<br>(2) Recovery within target<br>(3) Change failure rate<br>(4) Integration error rate<br>(5) Incidents by severity | (1) Available ÷ total minutes, against the recorded service level<br>(2) Within tier target ÷ incidents<br>(3) Failed ÷ all changes<br>(4) Server errors ÷ calls<br>(5) Count | (1, 4) Azure Monitor and Application Insights [S-369], [S-395]<br>(2, 3, 5) Incident and change records (owner) | – | W, M | No Copilot-specific reliability report | Production, Agentic enterprise | 08: [operations](../08-integration-workflows/integration-operations.md) |

### KPI catalog: cost (COS)

| Id (type) | Measure | Calculation | Source of record (status) | Secondary sources | Cadence | Coverage gap | Stages | Producing pages |
|---|---|---|---|---|---|---|---|---|
| COS-L (leading) | (1) License utilization<br>(2) Unassigned licenses<br>(3) Spending policy readiness<br>(4) Licenses at 30-day review | (1) Active ÷ assigned licenses, 28 days<br>(2) Unassigned ÷ purchased<br>(3) Policies with alerts and a cost owner ÷ policies<br>(4) Inactive 30 days ÷ assigned | (1, 4) Copilot usage report [S-182]<br>(2) License records (owner)<br>(3) Cost management [S-065] | – | M | Prepaid detail also in the Power Platform admin center [S-065] | Foundation | 03: [lifecycle](../03-licensing-and-cost/license-lifecycle.md), [showback](../03-licensing-and-cost/usage-tracking-and-showback.md), [policies](../03-licensing-and-cost/spending-policy-patterns.md) |
| COS-O (outcome) | (1) Credits per Cowork task<br>(2) Credits per Cowork session by group<br>(3) Credits per successful task<br>(4) Credits per agent<br>(5) Budget variance<br>(6) Inactive licenses handled<br>(7) Metered integration consumption per completed task | (1, 2, 7) Cost per task default below<br>(3) Use-case credits ÷ successful tasks<br>(4) Credits per agent<br>(5) (Actual − budget) ÷ budget, per policy<br>(6) Inactive 60 days reclaimed or justified ÷ inactive | (1) Cost management [S-065] and Cowork usage report [S-180]<br>(2) Custom consumption query [S-428]<br>(3) Cost management and sampled review (owner)<br>(4–5) Cost management<br>(6–7) License and integration records (owner) | Copilot Cost Management API [S-435] (beta); Azure Cost Management [S-437] | M | No completion flag; tasks and billed sessions differ; Azure shows Cowork under the billing label "Microsoft Copilot Studio" [S-437] | Controlled pilot, Production, Scale | 03: [unit economics](../03-licensing-and-cost/optimization-and-unit-economics.md), [lifecycle](../03-licensing-and-cost/license-lifecycle.md), [showback](../03-licensing-and-cost/usage-tracking-and-showback.md); 04: [policy framework](../04-governance-operating-model/policy-framework.md); 08: [operations](../08-integration-workflows/integration-operations.md), [examples](../08-integration-workflows/worked-examples.md) |

### KPI catalog: reuse (REU)

| Id (type) | Measure | Calculation | Source of record (status) | Secondary sources | Cadence | Coverage gap | Stages | Producing pages |
|---|---|---|---|---|---|---|---|---|
| REU-L (leading) | (1) Catalog coverage<br>(2) Search before build | (1) Production extensions in the catalog ÷ all production extensions<br>(2) Builds with a recorded search ÷ builds | (1) Agent and Tools registries [S-082], [S-255]<br>(2) Governance record (owner) | Package Management API, Agent 365 license [S-445] | M | User-managed extensions are outside the catalog | Scale | 06: [makers](../06-extensibility/maker-enablement.md), [publishing](../06-extensibility/publishing-and-catalog.md), [overview](../06-extensibility/index.md) |
| REU-O (outcome) | (1) Shared component reuse<br>(2) Reuse count<br>(3) Duplicates retired | (1) Used by two or more use cases or business units ÷ shared components<br>(2) Use cases per component<br>(3) Count per quarter | Governance record (owner) | Agents usage report [S-256] (preview) | Q | Agent use only from a preview report | Scale | As REU-L |

### KPI catalog: governance (GOV)

| Id (type) | Measure | Calculation | Source of record (status) | Secondary sources | Cadence | Coverage gap | Stages | Producing pages |
|---|---|---|---|---|---|---|---|---|
| GOV-L (leading) | (1) Owned and reviewed assets<br>(2) Ownerless agents resolved<br>(3) Recertifications on time | (1) With a named owner and current review ÷ assets<br>(2) Agents with permanent-owner acceptance within 30 calendar days of actual ownership loss ÷ ownerless agents<br>(3) On time ÷ due | (1) Agent registry [S-082]<br>(2) [Ownership record](../04-governance-operating-model/agent-365-settings.md#agent-365-ownerless-agents) with loss date and dated catalog acceptance (owner)<br>(3) Approval records (owner) | Tools registry [S-255]; (2) agent registry [S-082] | M | (1) Agents only in the agent registry<br>(2) Registry discovery doesn't set the deadline. Temporary cover, blocking and deletion don't count as acceptance. | Foundation, Scale | 04: [risk tiers](../04-governance-operating-model/risk-tiers.md), [monitoring](../04-governance-operating-model/monitoring-and-improvement.md), [approvals](../04-governance-operating-model/approvals-and-exceptions.md), [overview](../04-governance-operating-model/index.md) |
| GOV-O (outcome) | (1) Orphaned assets<br>(2) Overdue exceptions<br>(3) Approvals in time<br>(4) Unmanaged agents<br>(5) Changes announced ahead decided before they reach users | (1) Ownerless beyond 30 days<br>(2, 4) Count<br>(3) Within target time ÷ decisions<br>(5) Decided before reaching users ÷ changes announced ahead that needed evaluation (features, not posts) | (1, 4) Agent registry [S-082]<br>(2–3) Exception and approval records (owner)<br>(5) Evaluation records (owner) | – | Q; (5) M | Exceptions and approvals owner-supplied | Production (5), Scale, Agentic enterprise | As GOV-L; 11: [process](../11-continuous-evaluation/process-and-currency.md) |

### KPI catalog: COS-O cost per task

North Star default, adjustable:

- **Credits per Cowork task** (monthly): Cowork credits from cost management [S-065] ÷ Cowork tasks in the same period, labeled conversation threads including scheduled runs, not completed work [S-180]. Before Production, tasks come from the Cowork usage report for the calendar month where offered, otherwise for the report's rolling window matched with the same days of cost management daily usage; the window is recorded. From Production, tasks are summed from the monthly per-user Cowork CSV in the [restricted load step](./measurement-data-foundation.md); cost management stays the cost source.
- **Credits per Cowork session by group** (from Production): credits and sessions per person, service, and day from the custom consumption query [S-428], aggregated to groups; labeled sessions, the billable unit, not tasks; for the cost and operations [views](./reporting-views.md).
- **Credits per successful task** (section 03: completed and accepted): from value studies and the section 03 sampled review, where completion is confirmed. The Consumption Dashboard export (preview) and the consumption query have no task counts [S-428], [S-429].
- **Metered integration consumption per completed task** keeps its [section 08](../08-integration-workflows/integration-operations.md) meaning; the workflow's system of record counts completion (owner-supplied).

Tasks versus sessions (verified 2026-11-23): a task is a thread [S-180], cost management counts billable sessions [S-065], and several tasks can map to one session [S-184]. The Consumption Dashboard shows an average of credits used per Cowork task [S-420]; it is context only, because cost management is the cost source of record.

Date range check: Learn lists only the Usage tab's 28-day default, plus "Last 28 days" and "Month to date" on the Frontier Value tab [S-180]; calendar-month and 30-day options aren't documented by Microsoft (verified 2026-11-23; no tenant checked). Until the program lead confirms them in the product, use the 28-day default with the same 28 days of cost management daily usage.

### KPI catalog: measures placed from other sections

Deferred measures sit in existing ids: support volume and resolution and training completion in ADO-L and ADO-O; network readiness in REL-L; integration service levels in REL-O; integration usage in ADO-L; workflow value in VAL-O. Agents get a breakdown in the [reporting views](./reporting-views.md).

### KPI catalog: change control

North Star default, adjustable: the program lead approves editorial changes and source updates. A change to a measure's calculation, a gate threshold, or the [gate hold rule](./reviews-and-actions.md) needs AI council approval and a [decision log](../12-appendix/decision-log.md) entry, effective at the next stage entry or quarterly steering review.

### KPI catalog: edge cases

- No report for a Cowork, agent, or Copilot Chat measure: state the coverage gap and an owner-supplied measure.
- A preview, Frontier, or redefined source: keep the measure's definition, label the source with status and date, and name a generally available fallback.
- Sources disagree: the source of record decides; the owner note explains the difference.
- A GOV-O (5) or QUA-L (4) period with nothing to count (no change announced ahead needed evaluation, or no Microsoft change affected deployed items) is recorded as "no qualifying changes", with the section 11 evaluation records as proof, and counts as on track, not no data ([Process and currency](../11-continuous-evaluation/process-and-currency.md)).

## Recommendations

1. Link this page for every KPI definition instead of restating it.
2. Record report, window, status, and date with every reading; never quote "active" without the report.
3. Keep credits per Cowork task (threads), per Cowork session (billable units), and per successful task (value studies) apart.
4. Name an owner-supplied record for every coverage gap before the stage that uses the KPI.
5. Route calculation, threshold, and gate hold rule changes through change control.

## Diagrams

### D-09-03 – KPI anatomy

**Tier**: generic

```mermaid
flowchart LR
  K["KPI id: dimension, leading or outcome"] --> M["Measures (one or more)"]
  M --> C["Calculation: numerator, denominator, unit, period"]
  M --> S["Source of record per stage, with fallback"]
  M --> O["Owner (per dimension)"]
  M --> R["Cadence"]
  M --> T["Threshold: default or baseline-relative"]
  M --> G["Coverage gap and owner-supplied evidence"]
  C --> X["Reading: source, window, value, sample"]
  S --> X
  R --> X
  O --> X
  X --> Y{"Compare with threshold"}
  T --> Y
  G -.-> X
  Y --> Z["Status: on track, watch, act, or no data"]
```

**Legend**: Rectangles are parts of a KPI definition and its reading; the diamond is the comparison with the threshold; solid arrows show what each part feeds; the dashed arrow shows owner-supplied evidence filling a coverage gap.

**Caption**: Supports defining every measure completely before it is read, so each reading gets one status.

**Description**: A KPI id has a dimension and a type (leading or outcome) and groups one or more measures. Each measure has a calculation, a source of record per stage with a fallback, an owner, a cadence, a threshold, and a coverage gap filled by owner-supplied evidence. At each cadence the owner takes a reading from the source of record (source, window, value, sample). The reading is compared with the threshold, which gives one status: on track, watch, act, or no data.

**Sources**: North Star design; status rule in [Targets and thresholds](./targets-and-thresholds.md).

### D-09-04 – Source-of-record map

**Tier**: product-specific

![Source-of-record map: in the Microsoft 365 admin center, the Copilot usage report, Cowork usage report, cost management, and Agents usage report (preview) feed the central KPI scorecard; in Microsoft Viva Insights, the Copilot Dashboard and the Consumption Dashboard feed it; Microsoft Agent 365 adds registry and activity; Microsoft Purview reports and the Conditional Access insights workbook in Microsoft Entra ID feed security measures; Application Insights telemetry reaches Azure Monitor in the organization's Azure subscription and feeds reliability; owner-supplied records feed quality and value.](./diagrams/kpi-catalog.drawio.svg)

**Steps**:

1. Tenant totals and license use from the Copilot usage report feed ADO and COS.
2. Adoption by group, role, and wave comes from the Copilot Dashboard.
3. Cowork totals come from the Cowork usage report, Cowork groups from the Consumption Dashboard.
4. Credits and cost from cost management feed COS.
5. Inventory, ownership, and agent activity from Microsoft Agent 365 and the Agents usage report (preview) feed GOV, REU, and ADO.
6. Posture, DLP matches, and Conditional Access coverage from Microsoft Purview reports and the Conditional Access insights workbook feed SEC.
7. Availability and errors from Application Insights, through Azure Monitor, feed REL.
8. Tests, sampled reviews, and business outcomes from owner-supplied records feed QUA and VAL.

**Legend**: Boundary boxes show where each source lives; numbered markers match the Steps list, and a number on two connectors marks two parts of one step; connectors join shared lines into the scorecard. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003], Azure [S-005], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows which Microsoft source counts for each dimension, so every measure is read from its source of record.

**Description**: In the Microsoft 365 admin center, the Copilot usage report gives tenant totals and license use, the Cowork usage report gives Cowork totals, cost management gives credits and cost, and the Agents usage report (preview) gives agent use. In Microsoft Viva Insights, the Copilot Dashboard gives adoption by group, role, and wave, and the Consumption Dashboard gives Cowork by group. Microsoft Agent 365 adds inventory, ownership, and agent activity. Microsoft Purview reports give posture and policy matches, and the Conditional Access insights workbook in Microsoft Entra ID gives coverage. In the organization's Azure subscription, Application Insights telemetry reaches Azure Monitor, which gives availability and errors. Owner-supplied records give tests, sampled reviews, and business outcomes. All feed the KPI scorecard in the center, which lists the eight dimensions.

**Sources**: [S-002], [S-003], [S-005], [S-073], [S-559], [S-065], [S-112], [S-141], [S-180], [S-182], [S-184], [S-256], [S-369], [S-382], [S-465]

## Security, governance, and measurement implications

- Group-level data at or above the section 07 minimum ([Measuring adoption](../07-adoption-change/measuring-adoption.md)); row-level extracts pass only through the [restricted load step](./measurement-data-foundation.md); privacy: [Measurement privacy](./measurement-privacy.md).
- SEC, REL, and GOV are control KPIs: act or no data holds a gate ([Reviews and actions](./reviews-and-actions.md)).
- Roles, licenses, and latency per source: [Data sources](./data-sources.md).

## Known limitations and status

- Not documented by Microsoft (verified 2026-11-23): a task completion flag or a cost per completed task; Cowork in the Copilot Dashboard [S-141], Adoption Score [S-161], and Agent 365 activity [S-382].
- Agents usage report preview, Cowork Value tab Frontier, Copilot Cost Management API beta without production support, risky AI usage indicators preview (verified 2026-11-23) [S-256], [S-180], [S-435], [S-452].
- Adoption Score isn't in GCC, GCC High, or DoD [S-402]; the consumption query is worldwide only [S-428].

## Deferred detail

- Covered in [Change intake](../11-continuous-evaluation/change-intake.md).
- Deferred: Organization-specific KPI targets beyond the North Star defaults (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Measurement and KPIs overview](./index.md)
- [Targets and thresholds](./targets-and-thresholds.md)
- [Value measurement](./value-measurement.md)
- [Reviews and actions](./reviews-and-actions.md)
- [Data sources](./data-sources.md)
- [Measurement data foundation](./measurement-data-foundation.md)
- [Reporting views](./reporting-views.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-112] Learn about Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-143] Measure Copilot impact in your organization (Viva Pulse): https://learn.microsoft.com/en-us/viva/pulse/viva-integrations/measure-copilot-impact-in-your-organization
- [S-158] Microsoft Copilot Chat Usage Report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-copilot-usage
- [S-159] Microsoft 365 Admin Center Usage Reports Overview: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/activity-reports
- [S-161] AI Adoption Category in Adoption Score: https://learn.microsoft.com/en-us/microsoft-365/admin/adoption/ai-adoption-score
- [S-180] Copilot Cowork usage (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/cowork-usage-report
- [S-182] Microsoft Copilot usage report (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-184] How to use the Consumption Dashboard in Insights: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/ai-cost-dashboard
- [S-225] Insider Risk Management policy templates: https://learn.microsoft.com/en-us/purview/insider-risk-management-policy-templates
- [S-236] Microsoft Purview service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-256] Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new
- [S-369] Monitor MCP server traffic in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-mcp-servers
- [S-382] Agent details in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-details
- [S-395] Monitor Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-api-management
- [S-402] Microsoft Adoption Score Report Overview: https://learn.microsoft.com/en-us/microsoft-365/admin/adoption/adoption-score
- [S-412] Delegate access to the Copilot Dashboard, Agent Dashboard, and Copilot insights: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/delegate-access
- [S-415] Microsoft Copilot impact report (Viva Insights template): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/microsoft-365-copilot-impact
- [S-420] Advanced analysis metric descriptions: https://learn.microsoft.com/en-us/viva/insights/advanced/reference/metrics
- [S-416] Microsoft Copilot business impact report (Viva Insights template): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/copilot-business-impact
- [S-428] Create a custom consumption query (Viva Insights): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/ai-cost-query
- [S-429] Export AI cost metrics from the Consumption Dashboard: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/export-ai-cost-metrics
- [S-435] Copilot usage reports overview (Copilot Cost Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/usage-reports-overview
- [S-437] View Copilot Credit consumption in the Microsoft 365 admin center and on your Azure bill: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-compare-dashboard-views
- [S-445] List Copilot packages (Package Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/package/copilotpackages-list
- [S-450] Use communication compliance reports and audits: https://learn.microsoft.com/en-us/purview/communication-compliance-reports-audits
- [S-452] Configure policy indicators in Insider Risk Management: https://learn.microsoft.com/en-us/purview/insider-risk-management-settings-policy-indicators
- [S-465] Conditional Access insights and reporting workbook: https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-conditional-access-insights-reporting
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
