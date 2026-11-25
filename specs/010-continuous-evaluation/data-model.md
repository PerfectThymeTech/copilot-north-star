# Data Model: Continuous Evaluation and Improvement

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md) | **Research**: [research.md](./research.md)

The entities are documentation content structures, realized as tables and lists in the section 11 pages. Table formats are in [contracts/evaluation-artifacts.md](./contracts/evaluation-artifacts.md). Every default value is labeled "North Star default, adjustable" on exactly one home page. Microsoft facts carry their source and status; tools where Microsoft sets no requirement (the evaluation record store, the test tool, the automation tool, the SIEM) are labeled "the organization's choice". Risk tiers, decision rights, forums, KPI ids, release audiences, the section 10 change tests, and glossary roles are reused from sections 04, 09, and 10; this model defines none of them again.

## Change item

| Field | Rule |
|---|---|
| evaluation record | The record of the feature it belongs to; one record per feature (Microsoft service and capability) (FR-008) |
| source | Microsoft Copilot Roadmap, Message center, release notes, a what's-new page, service health, a subprocessor notice, a service description or licensing terms update (checked monthly by the cost owner), or a vendor notice (FR-007) |
| announcement id and date | Roadmap id, Message center id, or vendor reference |
| change type | New feature, change to an existing feature, feature turned on by default, retirement or deprecation, model or provider change, licensing or pricing change, preview-to-general-availability transition, change to an admin control (FR-008) |
| announced ahead | Yes when a roadmap entry or an advance post precedes rollout; no for a launch-day post or a change without a post, such as one found by the cost owner's monthly licensing check (plan decision; FR-023); "no" counts toward the launch-day target |
| affected service, action-required date, date it reaches users | From the source; dates move with later posts |
| scoping control | Yes or no, and which control (Frontier, a group-scoped setting, spending policy or model template, agent or tool availability) (FR-011) |
| triage outcome | No action, record only, or evaluate; within 5 business days of the post, or of being logged when there is no post |
| logged date, triage date | Logged: the day the item is logged (by the platform owner, or the cost owner for licensing items); triage: the day the outcome is set; the triage target runs from the post date, or the logged date when there is no post, to the triage date (FR-023) |
| owner | Platform owner, who triages every change item, including those the cost owner logs; the cost owner assesses licensing and pricing items under section 03 |

**Validation**: a later post re-opens triage only when it changes scope, data handling, controls, licensing, or status; date-only updates update the dates.

## Evaluation record

| Field | Rule |
|---|---|
| feature | One per Microsoft service and capability, or per vendor item |
| risk tier | Section 04 criteria |
| major change result | Section 10 major Microsoft change and policy change tests, linked |
| criteria scores | One per evaluation criterion: pass, concern, or fail, with evidence and assessor; no overall score (FR-009) |
| pilot or early observation | Pilot when a scoping control exists; otherwise early observation |
| recommended decision, decision, decision maker | See Adoption decision |
| follow-through | Follow-through actions |
| revisit date | For defer: general availability, a Microsoft fix, or at most 90 days |
| evaluate date, decision date | Evaluate: the day triage sets the outcome "evaluate"; decision: the day the decision maker decides; the launch-day target runs from the evaluate date to the decision date, less the pilot period, the announced-ahead target compares the decision date with the date the change reaches users, and backlog age runs from the first post or logged date of its change items while the record is open (FR-023) |
| status | Triaged, evaluating, piloting or observing, decided, followed through, or closed (state transitions below) |
| access part | Shared: decision and rationale (workstream owners, business-unit governance leads, makers, Frontier subset); restricted: security findings and test details, labeled Highly Confidential, Entra group of the security and compliance reviewer, the platform owner, and the deciding forum, reviewed quarterly |
| retention end | 3 years |

**State transitions** (by outcome):

- triaged → closed when the triage outcome is no action or record only;
- triaged → evaluating when the outcome is evaluate (sets the evaluate date);
- evaluating → piloting or observing: a pilot when one is required and a scoping control exists (sets the pilot start date); early observation before the decision only for a launch-day change or one first seen at rollout without a scoping control;
- evaluating → decided without a pilot (sets the decision date) when the pilot may be skipped (every criterion passes and the change alters no data access, actions, providers, models, or cost), when a blocking or non-blocking fail leads to decline or defer (for example a feature not available in the organization's cloud), or for a change announced ahead without a scoping control, whose early observation then runs during rollout as follow-through and sets its compensating controls;
- piloting or observing → decided (sets the decision date; a pilot also records its end date);
- decided "extend the pilot" → piloting or observing, once; the next decision can't be another extension;
- decided "defer" → evaluating at the revisit date; after two deferrals the deciding forum declines it or sets a plan;
- decided with any other option (adopt, adopt with conditions, decline, retire or replace, accept and prepare) → followed through → closed;
- from any status → triaged when a later post re-opens triage (a change of scope, data handling, controls, licensing, or status).

## Evaluation criterion

| Field | Rule |
|---|---|
| name | Value, risk and data, control coverage, cost, support and training, availability, reversibility, stage fit, accessibility, legal and works council |
| blocking | Yes for risk and data, control coverage, legal and works council, availability |
| question, evidence source, assessor role | Research R4 |
| score | Pass, concern, or fail |

**Validation**:
- A blocking fail leads to decline or defer, or to accept and prepare for a mandatory change.
- A non-blocking fail leads to defer by default, or to adopt with conditions when the gap can close within 90 days.
- A stage fit fail allows only a scoped pilot or a section 04 exception.
- Any concern requires a pilot where a scoping control exists, otherwise early observation.
- All pass with no change to data, actions, providers, models, or cost allows skipping the pilot.
- Cost: pass at a forecast rise of 10% or less and no new credit service or meter; concern above 10% or with a new service or meter; fail above the approved budget, unless the cost owner approves a higher limit on a value-to-cost case.
- Availability: fail when unavailable in the organization's cloud or outside an approved region; concern for missing languages or regions; preview routes to the Frontier subset pilot.
- Legal and works council: fail until consultation completes when the change touches employee monitoring, employee data use, or jobs.
- Undocumented evidence: concern, recorded "not documented by Microsoft (verified date)", with a revalidation item; for a blocking criterion, a tenant test or the pilot confirms it before adoption, or early observation of the first users for a change without a scoping control, and a blocking criterion still unconfirmed at decision time counts as a fail (decline where the change can be turned off tenant-wide, otherwise accept and prepare); a non-blocking criterion with unconfirmed evidence stays a concern, and adoption can carry a condition to confirm it within 90 days or follow that criterion's own rule (for example the accessible alternative path).
- Control coverage includes whether the feature's app or service principal is inside the Conditional Access target (section 05).

## Pilot

| Field | Rule |
|---|---|
| scoping control | Required for a pilot |
| audience | Generally available: a Microsoft Entra group of the Frontier subset plus affected users; Frontier or preview: the Frontier subset only |
| release audience | Frontier for Frontier or preview features; Standard release by default; Deferred release where it covers the service (section 10 release audiences) |
| duration | 2 weeks (generally available) or at least 4 weeks (Frontier or preview); one extension of the same duration |
| start and end dates | Recorded; the pilot period, including the one extension, pauses the decision clock; early observation doesn't (FR-013) |
| concurrency | At most 3 pilots per audience; never two on the same app or success measure; queue by the backlog priority order |
| success measures and baselines | Set in the evaluation record before the pilot, from section 09 |
| data restrictions | No regulated data or production processes for Frontier or preview |
| rollback plan | The control that turns the change off or narrows it |
| result | Pass (no Critical or High incident, no blocking fail, measures met, no support blocker), mixed (one extension), or fail (defer or decline) |
| early observation | For a change without a scoping control: rollout status and first users watched; same checks set compensating controls; before the decision for a launch-day change or one first seen at rollout, after it (during rollout) for a change announced ahead |

## Adoption decision

| Field | Rule |
|---|---|
| option | Adopt, adopt with conditions, extend the pilot, defer, decline, retire or replace, accept and prepare (mandatory change without an off switch or delay) |
| scope | Organization, or a business unit with a documented meaningful regulatory reason (never preference); a unit may be stricter, never looser, and only within its section 10 stage; a unit may request an evaluation for its own users |
| decision maker | Low: platform owner; Medium: design authority and publishing board; High or major change: AI council; security and compliance reviewer consulted for Medium and High; business-unit governance lead consulted for unit scope |
| decision time | Announced ahead: before the change reaches users, within the section 04 decision times counted from the triage outcome "evaluate"; short notice: pre-emptive options first, then an extra review. Launch-day or first seen at rollout: within the section 04 decision time from the triage outcome "evaluate", with early observation. In both cases a recorded pilot pauses the clock from its start to its end, including the extension, and a pilot that can't end before the change reaches users needs the pre-emptive options first |
| conditions | Non-blocking criterion, owner, due date of at most 90 days, tracked at the monthly program review; unmet → narrow or turn off, otherwise a section 04 exception |
| emergency switch-off | Platform owner, or operations and support during an incident; confirmed or reversed within 5 business days |
| recorded rationale | Required for every option |

## Follow-through action

| Field | Rule |
|---|---|
| action | Setting or policy change, capability unlock proposal (section 10), roadmap item, communication (section 07), training, support knowledge base, documentation update (FR-021) |
| Microsoft control or page | The admin center setting, spending policy or model template, Agent 365 availability or block, Purview policy, Entra group, Conditional Access target, or the North Star page |
| owner, due date, status | Owner by glossary role |
| admin control check | For a change to an admin control: value recorded before rollout; value and scope verified after rollout |

**Validation**: every decision is communicated: adopted features and accept-and-prepare changes through the section 07 adopted-feature announcement (before the change reaches users when it was announced ahead; as soon as it is decided for a change first seen at rollout, FR-014); declines and deferrals announced broadly with the reason and revisit date, plus a knowledge base entry and a champion note.

## Test pack

| Field | Rule |
|---|---|
| item | Agent, plugin, skill, connector, custom integration, or a shared template or component |
| risk tier, integration pattern, template used | Section 04 tier; section 08 pattern; Copilot center of excellence template |
| dependencies | Model, feature, connector, MCP server, host, channel (used for impact-based selection) |
| test categories | Functional, regression, host compatibility, grounding, abstention, accessibility, load, cost, and the security categories (adversarial and red team, authorization, data leakage, label and DLP enforcement); each names the section 06 pre-release test it builds on (authorization, data leakage, and label and DLP enforcement build on permission and data boundary) |
| smoke set | Critical scenarios plus the security categories |
| metrics, thresholds, baseline | Security categories 100%; quality at or above the item's baseline; Relevance and Coherence at least 3 of 5 (Microsoft's default threshold), and no baseline below it |
| tool and status | Recorded with each result; preview developer tooling allowed, with the Evaluations CLI v2 as the default even while in preview; High-tier security categories also need a non-preview path |
| builder, runner, security owner | Maker/developer (business owner confirms critical scenarios); platform owner; security and compliance reviewer |
| schedule and triggers | High: full pack monthly; Medium: smoke quarterly, full at recertification; Low: smoke at recertification; triggers: Microsoft model or feature change touching a dependency, own change, recertification, recurring wrong answers, production signals; an owner change that matches a section 06 recertification trigger runs at the tier's recertification depth, and Microsoft-side and vendor-side changes run as trigger runs at the depth by tier, except a new, removed, or changed tool, which recertifies whoever makes it |
| deadlines and failure action | Failures go to the item owner, with operations and support for incidents; before an announced change reaches users, otherwise within 10 business days of detection; security failure narrows or blocks until fixed; quality below baseline fixed within the tier's decision time or narrowed; mandatory control affected → section 10 re-check |
| last result | Summary kept 3 years, run logs 12 months |
| cost | Test spending policy and billing policy with limits; Foundry costs on the platform subscription; recharged to business units by item count |

## Model evaluation

| Field | Rule |
|---|---|
| model or provider, context | Copilot, Cowork, or custom-engine agent |
| checks | Data handling, residency, contractual (subprocessor notice), regression of affected agents |
| control | Provider setting (users or groups); Cowork model template on a pilot spending policy; for custom-engine agents, the approved model list |
| result, affected agents, decision | Recorded in the evaluation record |
| approved model list entry | Custom-engine agents; enterprise architect; reviewed quarterly |
| retirement date and replacement | Replacement evaluated and re-tested at least 30 days before retirement, or within 10 business days when notice is shorter |

## Automation item

| Field | Rule |
|---|---|
| task, home page | The section that owns the task stays its home |
| trigger, owner | Glossary role |
| Microsoft API or connector, status, permission | Research R9; least privilege |
| data protection | Section 09 measurement privacy and restricted load step; least-privilege managed identities |
| manual procedure | Documented from the stage the home page introduces the task; stays as the fallback |
| automated from | Production (snapshots, load step, KPI extract) or Scale (inactivity check and group changes, notices, re-enablement record, evidence pack assembly); showback from Production on the beta Copilot Cost Management API, labeled, with the admin center export as the fallback (as in section 09), where a generally available API is the trigger to migrate, not to start |

**Validation**: a task homed in another section that already documents its automation (the Message center intake, section 08) appears as a pointer row only (analysis decision 2026-11-25, seventh pass). Where only a beta or preview API exists, the row uses it, labeled with its status, with the manual procedure or a documented export as the fallback (analysis decision 2026-11-25, eleventh pass).

## Detection rule category

| Field | Rule |
|---|---|
| what it detects | Research R10 categories |
| data source, licensing, status | Microsoft source per category |
| owner, operator | Security and compliance reviewer; operations and support |
| section 05 severity and playbook | Typical severity range with the section 05 examples (blocked attempt Medium; confirmed exposure inside the organization High; data left or harmful action Critical) and the playbook, linked; the actual severity is set at triage |
| review triggers, last review | Quarterly, after an AI incident, after a major Microsoft change |

**Validation**: no query content. Unusual Copilot Credit consumption covers only patterns that suggest misuse or a compromised identity or agent; routine spending alerts, limit hits, and anomalies stay with the section 03 monthly cost review.

## Process measure

| Field | Rule |
|---|---|
| name, target | Triage within 5 business days (90%); changes announced ahead decided before they reach users (95%, also a GOV-O measure in section 09); 90% of launch-day changes decided within the section 04 time for their tier, counted from triage, less any pilot period; no open item older than 60 days without a revisit date; re-tests passed after Microsoft changes (QUA-L measure in section 09: security categories 100%; quality at or above baseline for at least 90% of items, 95% at Agentic enterprise) |
| period, owner, where reported | Monthly; program lead; section 09 monthly program review |
| counting | Features, not posts; a period with nothing to count is "no qualifying changes", with the evaluation records as proof, and counts as on track, not no data |
