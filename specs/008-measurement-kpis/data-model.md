# Data Model: Measurement and KPIs

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md) | **Research**: [research.md](./research.md)

The entities are documentation content structures, realized as tables and lists in the section 09 pages. Table formats are in [contracts/measurement-artifacts.md](./contracts/measurement-artifacts.md). Every default value is labeled "North Star default, adjustable" on exactly one home page. Microsoft facts carry their source and status, and tools where Microsoft sets no requirement (the scorecard tool, the store technology, the reporting tool) are labeled "the organization's choice".

## KPI

| Field | Rule |
|---|---|
| id | One of the 16 existing ids (ADO, VAL, QUA, SEC, REL, COS, REU, GOV, each -L and -O); a new id only for a concept no id covers, with a decision record (FR-008) |
| dimension | One of the eight dimensions |
| type | Leading indicator or outcome metric (glossary) |
| measures | One or more measures (below); agents, integrations, support, training, network, and workflow value sit inside existing ids (research R3) |
| owner | One glossary role per dimension: ADO and VAL program lead; QUA, REL, REU, GOV platform owner; SEC security and compliance reviewer; COS cost owner |
| stages | Section 10 stages that name the KPI |
| producing pages | Pages in sections 03 to 08 that produce its evidence |

## Measure

| Field | Rule |
|---|---|
| name | Short noun phrase, unique within its KPI |
| calculation | Numerator, denominator, unit, and period where applicable |
| source of record | Exactly one per stage, with a named fallback; follows the source-of-record rule (admin center for tenant totals and license use; cost management for cost; Copilot Dashboard for groups; for Cowork, the admin center Cowork report for totals and the Consumption Dashboard for groups; one named exception: credits per Cowork session by group from Production comes from the Viva Insights custom consumption query, while credits per Cowork task, budget variance, and showback stay on cost management (analysis decision 2026-11-23)) |
| secondary sources | Zero or more; each with status |
| status | Generally available, preview, Frontier, beta, or owner-supplied, with verification date when not generally available |
| cadence | Weekly, monthly, or quarterly, per the review cadence |
| coverage gap | What the source can't show and the owner-supplied evidence that fills it |
| threshold type | Default numeric (control and hygiene) or baseline-relative (adoption, value, reuse, unit cost) |

**Validation**: every measure has a source of record; a Microsoft-estimated signal is never a source of record for value; Purview audit is never a source of record for adoption or value.

## Threshold

| Field | Rule |
|---|---|
| measure | Reference to a measure |
| stage | Foundation, Controlled pilot, Production, Scale, or Agentic enterprise |
| target | Default numeric value (research R4) or "baseline-relative, set at stage entry by the business owner" |
| risk tier | Low, Medium, High (section 04); only for control KPIs (SEC, REL, GOV) |
| tolerance band | Default 10% of the threshold; 0 for pass-or-fail controls; set per measure where a percentage band is meaningless (availability) |
| set by, recorded date | Glossary role and date; changes follow change control |

**Status transitions** (status rule):

```text
reading meets threshold            -> on track
reading inside tolerance band      -> watch
reading beyond band                -> act
watch, then watch at next review   -> act
no timely reading                  -> no data (owner's reason recorded)
no data, then no data at next review -> act
```

## KPI scorecard reading

| Field | Rule |
|---|---|
| measure, review date | Reference and date |
| source, window, source status | As reported by the source (for example 28 days, Copilot Dashboard, generally available) |
| value, sample size, result label | Measured (30 or more per group), directional (10 to 29, or a directional method), or not reported (under 10) |
| status | On track, watch, act, no data |
| owner note, corrective action | Free text; corrective action references a page in sections 03 to 08 |

Before Production the reading record is the evidence of record; at Production it is loaded into the store as history.

## Baseline and value study

| Field | Rule |
|---|---|
| scenario or workflow | Section 07 scenario or section 08 workflow |
| metric, unit, data source | From the business system of record or a time and quality study |
| baseline window | 4 weeks before go-live |
| outcome window | Weeks 9 to 12 after go-live |
| comparison approach | Staggered waves (default); plain before and after only where no later wave exists, labeled directional |
| sample | People per group; drives the result label; the Viva Insights business impact report needs 65 Copilot and 65 non-Copilot users and stays directional |
| version | Original or re-measured, with trigger (material change or 12 months) |
| value signals | One or more value signals |
| value-to-cost (optional) | Evidence-backed hours, loaded cost per hour per role family (finance partner), capacity or cash, section 03 cost; checked by the finance partner and the program lead |

## Value signal

| Field | Rule |
|---|---|
| class | Business-system outcome, time and quality study, survey, Microsoft-estimated signal |
| strength | In that order, strongest first |
| can show, can't prove | One phrase each |
| status | For Microsoft signals: generally available or Frontier, with date |

## Data source

| Field | Rule |
|---|---|
| name, data provided | Microsoft product and report name; what it measures |
| status, license | With verification date; license links to section 03 |
| minimum group size | The product's rule, or "not applicable (names concealed)" |
| latency, history | As documented; "not documented" where silent |
| snapshot cadence | Monthly if history is under 13 months; weekly if 30 days or less; from Production |
| least-privilege role | Named Microsoft role |
| export options | Manual, scheduled, API (with status); whether it passes through the restricted load step or is never loaded |
| pull identity | A managed identity per automated pull with least-privilege application permissions and recorded admin consent; named role holders in the platform owner's team for Insights Analyst and Audit Reader; the all-services audit query permission recorded as a section 04 exception (analysis decision 2026-11-23); manual and delegated extracts only through the write-only drop zone; the load-step identity looks up group attributes in Entra ID at load time with `User.Read.All`, keeping no mapping table (analysis decision 2026-11-23); measurement automations High tier with a Medium service level, owned by the platform owner (analysis decision 2026-11-23) |

## Review

| Field | Rule |
|---|---|
| type | Operational, program, steering |
| cadence per stage | Weekly in the controlled pilot and wave support, monthly otherwise; monthly program review from the controlled pilot; quarterly steering at every stage |
| section 04 home | Operations review; program lead's measurement decision right; AI council with the quarterly governance review |
| inputs, decision owner | Scorecard or store extract; glossary role |
| outputs | Corrective actions, threshold proposals, gate decisions |

## Gate decision

```text
all named KPIs on track or watch                      -> gate may advance
control KPI (SEC, REL, GOV) in act or no data          -> gate held
held gate + section 04 time-limited exception          -> gate may advance until expiry
non-control named KPI in act or no data                -> AI council decides (advance with rationale and corrective action, or hold)
```

## Corrective action

| Field | Rule |
|---|---|
| trigger | Act status on a measure |
| owner | Dimension owner (business owner with the program lead for VAL) |
| action page | Single home in sections 03 to 08 (research R6) |
| follow-up date | Next review of the same cadence |

## Reporting view

| Field | Rule |
|---|---|
| audience | Executive and steering, program, business owner value, cost, security and compliance, operations |
| KPIs, sources, cadence, owner | Per research R12 |
| access level | Roles or groups; business owners see their own scope only |
| breakdowns | Wave, business unit, role, agent (where the source supports it) |
| benchmarks | Context only, in the executive and program views, with license requirement |

## Measurement privacy rule

| Field | Rule |
|---|---|
| scope | Usage, survey, time study, cost, audit aggregate |
| reporting level | Group level at or above the section 07 minimum (the source's own threshold or 10 people, whichever is higher); agents with fewer than 10 distinct users in a month are merged into "other agents"; links the section 07 default |
| purpose | Named per data set; never individual evaluation or ranking |
| per-user use | Only the section 03 license review and section 05 investigations |
| access | Least privilege; quarterly access review for the store |
| retention | Aggregated history 3 years; raw survey and time-study responses 90 days after the window; raw row-level extracts deleted right after a successful aggregation and at the latest 7 days after extraction, with each deletion logged (analysis decision 2026-11-23; home: the restricted load step on the data foundation page) |
| classification | Restricted landing area: the highest confidential label of the section 05 labeling baseline, encrypted, load-step identity only; store and views: Confidential, reports inherit the store label; access to all three logged and reviewed quarterly (analysis decision 2026-11-23); Viva Insights Power BI templates only in a restricted workspace with the landing area's label, used by named Insights Analysts, never shared (analysis decision 2026-11-23); labels where the technology supports them, otherwise a resource tag or Data Map classification with the same controls (analysis decision 2026-11-23) |
| transparency, consultation | Notice before collection; voluntary participation in surveys and time studies, with the legal basis decided by the section 05 privacy assessment (analysis decision 2026-11-23); quarterly organization-level summary; works council where required (section 05) |
