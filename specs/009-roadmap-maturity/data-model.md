# Data Model: Roadmap and Maturity

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md) | **Research**: [research.md](./research.md)

The entities are documentation content structures, realized as tables and lists in the section 10 pages. Table formats are in [contracts/roadmap-artifacts.md](./contracts/roadmap-artifacts.md). Every default value is labeled "North Star default, adjustable" on exactly one home page. Microsoft facts carry their source and status, and tools where Microsoft sets no requirement (the roadmap tool, the assessment tool, the evidence pack store) are labeled "the organization's choice". Stage names, KPI ids, glossary roles, risk tiers, and forums are reused from sections 04, 07, and 09; this model defines none of them again.

## Maturity stage

| Field | Rule |
|---|---|
| name | Foundation, Controlled pilot, Production, Scale, or Agentic enterprise; names and order are fixed (FR-002) |
| order | 1 to 5 |
| objectives | One sentence; the Controlled pilot objective widens to skills-only plugins, agents, Cowork, prebuilt connectors, and custom integrations for named pilot groups (FR-014, decision record) |
| mandatory controls | Controls that must be in place while working in the stage; never conditional (FR-010); control criteria of the stage's own gate; include the section 05 baseline controls assigned to the stage, for the risk tiers in use (analysis decision 2026-11-24) |
| KPIs | Section 09 ids only, linked to the KPI catalog |
| entry criteria | The previous stage's exit criteria; Foundation: executive sponsor and program lead named |
| exit criteria | Stage criteria (below); for Agentic enterprise they are the criteria kept after the target is confirmed (FR-023) |
| typical duration | Planning estimate (North Star default, adjustable): Foundation 1–2 months, Controlled pilot 3–4, Production 3–6, Scale 6–12, Agentic enterprise ongoing with a yearly review |

## Stage criterion (exit criterion and evidence clause)

| Field | Rule |
|---|---|
| stage | The stage whose gate checks it |
| dimension | Cost, governance, security, extensibility, adoption, integration, measurement, cross-cutting (KPI and gate-level criteria), or mandatory controls |
| text | Testable: can be marked met or not met (FR-007); "several business units", "two stable release cycles", and "operational acceptance" use their recorded definitions |
| level | Organization or business unit (FR-008); organization criteria count as met for a unit while the organization's assessment shows them met |
| class | Mandatory control, control criterion (security and compliance, reliability, governance), or other; only "other" may be a gate condition (FR-010) |
| producing page | The page in sections 03 to 09 that explains how to produce the evidence |
| evidenced by | For a mandatory control already shown by a clause: "evidenced by the <dimension> clause"; one pack item satisfies both (analysis decision 2026-11-24) |
| quoted label | Where sections 06, 07, or 08 quote the clause, the label matches the clause text word for word, ignoring the case of the first letter (SC-007, research R12) |

**Validation**: every stage has one clause per dimension; every clause links one producing page; no page outside section 10 adds or changes a criterion; a clause change updates its quoted labels in the same change.

## Gate

| Field | Rule |
|---|---|
| name | The stage it closes: "the Production gate" is the gate from Production to Scale; pages write it in full at first mention (FR-010) |
| checks | The exit criteria and mandatory controls of the stage it closes, plus the mandatory controls of all earlier stages (analysis decision 2026-11-24) |
| forum | Quarterly steering review (section 09), or an extra AI council review when the evidence is ready |
| decides | AI council, never delegated, including business-unit gates and fast tracks (FR-009) |

## Maturity assessment

| Field | Rule |
|---|---|
| scope | The organization, or one business unit from Scale (FR-009) |
| trigger | Before a gate review, when a business unit joins, after an organization revert, and at least yearly (North Star default, adjustable) |
| assessor | Program lead; for a business unit, its business-unit governance lead assembles the unit evidence |
| criteria assessed | Routine: the next gate's exit criteria plus the mandatory controls of the current and passed stages; placement: exit criteria and mandatory controls of all stages; after a confirmed target: the target stage's exit criteria plus all mandatory controls |
| current stage or proposed placement | Placement counts from Foundation: the first stage whose exit criteria are not all met (met or confirmed not applicable) |
| target stage | Approved by the AI council, reviewed yearly |
| result | Received by the AI council; never changes the stage on its own |

## Assessed criterion

| Field | Rule |
|---|---|
| criterion | Reference to a stage criterion |
| status | Met; not met; or not applicable, only when the subject doesn't exist in scope, proven by the business-unit, region, or integration inventory with a reason and confirmed by the AI council at the gate |
| evidence | Evidence item reference; no evidence means not met |
| gap, gap owner | Gap text; owner is a glossary role (the workstream owner by default) |
| producing page | From the criterion |
| roadmap item | Reference for every gap |

## Evidence pack

| Field | Rule |
|---|---|
| gate | One gate, or a placement |
| scope | Organization or business unit |
| items | Evidence items (below), one per clause plus the fixed items |
| assembled by | Program lead (organization) or business-unit governance lead (unit) |
| review date | Date of the gate review; evidence age is measured back from it |
| content rule | Group-level data only (section 09 privacy rules); placeholders in examples |
| retention | 3 years, with the gate decision (North Star default, adjustable) |

**Fixed items**: KPI extract (fields from section 09); test and rollback results; an audit sample (Microsoft Purview search criteria, date range, record count, result; per-user records stay in Purview); a cost report; risk acceptance (business owners' section 04 acceptances linked; residual risk rating by the security and compliance reviewer; acceptance by the executive sponsor); at the Production gate, the operational acceptance handover; owner-supplied evidence where Microsoft offers no report; "mandatory controls of earlier stages" through control KPI status or dated confirmations by the platform owner and the security and compliance reviewer (analysis decision 2026-11-24).

## Evidence item

| Field | Rule |
|---|---|
| content | What the item shows |
| producer | Glossary role |
| producing page | Page in sections 03 to 09 |
| acceptance rule | When the item counts as evidence for its criterion |
| date | Readings, tests, audit samples, review results: within 90 days before the review; approvals, charters, policies: valid until changed or expired |
| evidence type | Reading or check; approval or policy |
| status | Accepted or not accepted at the gate |

## Gate decision

| Field | Rule |
|---|---|
| gate and scope | Gate name; organization or business unit |
| result | Placement, advance, advance with conditions, hold, target confirmed, scoped revert (capability or business unit), or organization revert |
| named KPI status | From the KPI extract; the section 09 gate hold rule applies |
| conditions | Criterion (class "other" only), owner, due date of at most one quarter; tracked at each quarterly steering review; unmet at the due date is a risk trigger |
| not-applicable confirmations | Criterion, inventory proof, reason |
| residual risk | Rating by the security and compliance reviewer; acceptance by the executive sponsor |
| business-unit stages set | At the organization's Production gate, an organization revert, or the return |
| release path | For a hold: the section 09 release path through a time-limited section 04 exception |
| record | AI council decision record; changes to the model also go to the section 12 decision log |

## Workstream and roadmap item

| Field | Rule |
|---|---|
| workstream | Licensing and cost (cost owner); governance and extensibility (platform owner); security and compliance (security and compliance reviewer); integration (enterprise architect); adoption, measurement, continuous evaluation (program lead, who also owns the overall roadmap) |
| roadmap item | Capability or control, gate criterion served, owner, horizon, dependencies, status (planned, in progress, done, held) |
| horizon | Committed (next quarter), planned (the two quarters after), indicative (up to 18 months) |
| dependencies | Prerequisite items with the page that requires them (FR-013) |

## Capability unlock

| Field | Rule |
|---|---|
| capability | From the default sequence (FR-014) |
| earliest stage | Per audience: named pilot groups, waves, or all users |
| prerequisite controls | With home pages in sections 03 to 08 |
| autonomy level | Section 04 risk-tier criterion; applies to agents and Cowork only (FR-015) |
| license | Link to section 03 |
| status | With verification date |

## Business unit stage record

| Field | Rule |
|---|---|
| business unit, regions, governance lead | Regions hold no stage; their residency, legal, and works council requirements are entry requirements |
| stage | Never above the organization's stage; capped during an organization revert and restored on return after the program lead confirms the unit criteria |
| target stage, target confirmed date | Target set and confirmed by the AI council |
| entry path | Scale entry with the organization, Controlled pilot start, or fast track; a failed fast-track condition leads to a scoped revert to Controlled pilot |
| exceptions | Section 04 exceptions with expiry |

## Re-check trigger

| Field | Rule |
|---|---|
| type | Risk trigger (critical incident, failed mandatory control, control KPI in act or without data, gate condition unmet at its due date, new mandatory control not met within one quarter) or planned change (major Microsoft change, policy change affecting a control or criterion, expired exception) |
| affected scope | Stage, business unit, or capability |
| forum and deadline | Risk: extra AI council review within 10 business days; planned: prepared at the monthly program review, decided at the quarterly steering review |
| criteria re-checked | Only those the trigger affects; never the full gate |

## State transitions

```text
Organization:  (start) --placement--> stage S
               stage S --advance / advance with conditions--> stage S+1
               stage S --hold--> stage S (dates move)
               stage S --target confirmed--> stage S, target reached (yearly check of S's criteria and all mandatory controls)
               stage S --scoped revert--> stage S (capability or unit withdrawn or narrowed)
               stage S --organization revert--> stage S-1 --path back--> stage S
Business unit: (joins after Scale) --> Controlled pilot | organization's stage (fast track)
               (live at the organization's Production gate) --> Scale
               any stage --> min(own stage, organization stage)
```
