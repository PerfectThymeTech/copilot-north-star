# Research: Measurement and KPIs

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md) | **Verified**: 2026-11-23 on Microsoft Learn and Microsoft Adoption (adoption.microsoft.com), commercial cloud

Full verification notes with quotes are kept outside the repository (session research reports A to D). This file records the decisions and the facts the pages must respect. Source ids S-402 to S-467 are reserved for this feature (R14); only ids that pages actually cite are registered.

Six findings from this research needed a decision. The user decided them on 2026-11-23, and the spec records them in its Clarifications section:
- COS-O measures credits per Cowork task monthly, and credits per successful task in value studies (R3);
- Cowork adoption by group comes from the Consumption Dashboard (R3, R8);
- the Business Impact report needs its own 65 and 65 minimum and is labeled directional (R5);
- Purview audit feeds control KPIs, investigations, and an aggregated agent and plugin breakdown (R10);
- the scorecard is the evidence of record before Production, and the store snapshots short-history sources from Production (R11);
- one restricted load step aggregates every row-level extract (R11).

`/speckit-analyze` raised further findings that the user decided on 2026-11-23; they are marked "analysis decision 2026-11-23" below and in the spec requirements: pull identities and data protection (R11, Constitution IV), the aggregation threshold and raw extract deletion (R11), the monthly audit query path (R10, R11), the COS-O period alignment (R3), license utilization as cost hygiene (R4), the SEC-L readiness measure and the QUA-L scope (R3, R4), voluntary participation in surveys and time studies (R12), and the section 10 pointer (R14). A second pass added: Power BI template use and the drop zone (R11), automation of the reports without an API (R8, R11), the COS-O correction with credits per Cowork session (R3, R9), the automation tier and service level (R11), the single home of the deletion rule (R12), and the terms restricted landing area and drop zone (R2).

## R1 – Page structure

- **Decision**: Rewrite the overview and add eight pages:
  - `kpi-catalog.md` (US1)
  - `targets-and-thresholds.md` (US1, US3)
  - `value-measurement.md` (US2)
  - `reviews-and-actions.md` (US3)
  - `data-sources.md` (US4, FR-022)
  - `measurement-data-foundation.md` (US4, FR-019)
  - `measurement-privacy.md` (US5)
  - `reporting-views.md` (US6)

  Keep the folder name `09-measurement-kpis`. Every page has one generic Mermaid diagram and one product-specific `.drawio.svg`, which makes 18 diagrams in reading order (R13). The overview hosts the measurement model at a glance, the North Star measurement principles, the reading path, and the dimension owner table.
- **Rationale**: Mirrors sections 03 to 08 (flat pages, one reader question per page). The KPI catalog and the threshold defaults are each long tables, so they get separate pages. Data sources and the data foundation are split because one answers "what does Microsoft provide" and the other "how do we combine it".
- **Alternatives considered**:
  - One page per user story (six pages). The targets and reviews content would sit on two pages that both explain status, which duplicates the status rule.
  - Keeping the catalog on the overview. The overview already exceeds 900 words with 16 rows; adding measures, owners, and sources would double it.
  - A separate Agent 365 and Purview page. It would restate sections 04 to 06; their measurement role fits the data sources page (FR-022).

## R2 – Naming and terms

- Learn uses "active" differently per surface: an intentional action in the admin center reports [S-182], at least one action in 28 days in the Copilot Dashboard [S-141], and 12 active days in 28 for an Adoption Score of 100 [S-161]. Pages always name the surface with the number.
- Learn's Cowork "task" is a conversation thread, including scheduled runs [S-180]. Cost management counts billable sessions [S-065], and several tasks can map to one session [S-184].
- **Decision**: Keep the glossary terms "KPI", "leading indicator", "outcome metric", "maturity stage", "stage gate", "unit cost", and the role names. Extend "KPI" with "owner, source of record, and status". Add these glossary terms:
  - measure (one calculation inside a KPI id; a KPI id groups one or more measures);
  - source of record;
  - KPI scorecard;
  - status rule (on track, watch, act, no data) and tolerance band;
  - gate hold;
  - baseline and measurement window;
  - staggered wave comparison;
  - value study;
  - value signal and Microsoft-estimated signal;
  - measured and directional (result labels);
  - value-to-cost calculation;
  - consolidated measurement data store;
  - restricted load step;
  - Consumption Dashboard as the canonical name; Learn also calls it "AI Cost Dashboard" [S-428] (glossary synonym, analysis decision 2026-11-23);
  - restricted landing area (short form: landing area; avoid "restricted area") and drop zone (its write-only entry folder);
  - Cowork task (Microsoft's term, a conversation thread);
  - Copilot assisted hours (Microsoft's estimate).

  New terms fill the glossary's "Preferred name" and "Deprecated or avoided synonyms" columns (for example "ROI" is avoided in favor of "value-to-cost calculation"; "time saved" is avoided for assisted hours).

## R3 – KPI catalog (US1, FR-007 to FR-009)

**Rules**
- The 16 ids and eight dimensions keep their meaning, including the feature 007 integration extensions. Every measure has: calculation, unit, period, source of record, secondary sources, status, owner, cadence, coverage gap, stages (section 10), and producing pages (sections 03 to 08, from the session KPI usage map).
- Dimension owners (North Star default, adjustable): ADO and VAL program lead; QUA, REL, REU, GOV platform owner; SEC security and compliance reviewer; COS cost owner. Business owners supply value data; operations and support supply support and incident records.
- Source of record (North Star default, adjustable): admin center usage reports for tenant totals and license use; admin center cost management for cost; Copilot Dashboard for adoption by group, role, and wave; for Cowork, the admin center Cowork report for tenant totals and the Consumption Dashboard for groups (decided 2026-11-23); one named exception: from Production, credits per Cowork session by group comes from the Viva Insights custom consumption query, while budget variance, showback, and credits per Cowork task stay on cost management; a measure has one source of record per stage, with a named fallback (analysis decision 2026-11-23). Purview audit is never the source of record for adoption or value (R10).
- Change control (North Star default, adjustable): program lead for editorial changes and source updates; AI council plus a decision log entry for a calculation, a gate threshold, or the gate hold rule, effective at the next stage entry or quarterly steering review.
- Measures deferred to section 09 are placed in existing ids: support volume and resolution and training completion in ADO; network readiness in REL-L; integration service levels in REL-O; integration usage in ADO-L; workflow value in VAL-O.

**Measures per id** (sources in brackets; "owner" means owner-supplied evidence)

| Id | Measures | Source of record (secondary) | Coverage gap |
|---|---|---|---|
| ADO-L | Active users rate (active licensed ÷ enabled, 28 days); Copilot Chat light track reach; Cowork active users ÷ Cowork policy members; agent and integration use (active users per agent); Copilot Academy completion; Premium onboarding within two weeks; Cowork module before access; champion coverage per team; support requests per 100 wave users | Copilot usage report [S-182] tenant; Copilot Dashboard [S-141] groups; Chat report [S-158]; Cowork report [S-180] and Consumption Dashboard [S-184]; Agents report (preview) [S-256] and Agent 365 activity [S-382]; learning system, champion roster, service desk (owner) | Dashboard trendlines and manager view need 50+ licenses; Cowork absent from the Dashboard and Adoption Score; Agents report excludes Cowork |
| ADO-O | Returning users per wave; usage intensity (habitual and power users); Cowork retained users (7-day periods); support requests resolved within the section 07 targets | Copilot Dashboard [S-141]; Cowork report [S-180]; service desk (owner) | Cowork retention only at tenant level |
| VAL-L | Scenarios and workflows with a recorded baseline before go-live; impact survey favorable share per statement; Microsoft-estimated signals as context only | Program register (owner); Viva Pulse or the organization's survey tool [S-143]; Copilot Dashboard assisted hours [S-141] | Survey is self-reported; no time-saved item |
| VAL-O | Outcome change against baseline per scenario, workflow, and wave in the outcome window, with comparison group; optional value-to-cost result | Business system of record and studies (owner); Viva Insights impact and business impact reports (directional) [S-415], [S-416] | No Microsoft report proves cause |
| QUA-L | Medium and High-tier extensions published to the organization with a current test set (section 06; analysis decision 2026-11-23); test-set pass rate at release; wrong-answer reports triaged within 5 business days | Release and test records (owner); service desk (owner) | No Microsoft report |
| QUA-O | Task success rate (successful = completed and accepted, sampled, at least 30 tasks per scenario per period); satisfaction rate (thumbs up ÷ all reactions); wrong-answer reports per 100 active users | Sampled review (owner); Copilot Dashboard [S-141] | Satisfaction shows only with 30 responses from 5 users [S-141]; no Cowork satisfaction or task success report |
| SEC-L | Control baseline readiness (section 05 Foundation baseline controls in place: audit on, labeling baseline defined, Conditional Access default tested in report-only; analysis decision 2026-11-23); wave sites remediated per closure criterion; label coverage of in-scope sites; users in scope under the Conditional Access default; data covered by DSPM policies | DSPM data risk assessments [S-106] and objectives [S-112]; Conditional Access insights workbook [S-465] | No Cowork data classification [S-100]; content analytics need E5 [S-236] |
| SEC-O | DLP and communication compliance matches for Copilot and Cowork (trend); risky AI usage alerts by severity; AI incidents contained within section 05 targets; unresolved critical findings; audit on and retention verified | Activity explorer [S-112]; Communication compliance reports [S-450]; Insider Risk Management [S-225]; incident records (owner); audit [S-103] | Cowork missing from DSPM AI observability [S-100]; risky AI usage indicators preview [S-452] |
| REL-L | Releases with regression evidence and rollback test; custom integration components with monitoring, a runbook, and a recovery test; wave sites passing the section 08 network runbook checks | Release, integration, and network records (owner) | No Microsoft report |
| REL-O | Component availability against the recorded service level; recovery within target; change failure rate; integration error rate; incidents by severity | Azure Monitor and Application Insights [S-369], [S-395]; incident records (owner) | No Copilot-specific reliability report |
| COS-L | License utilization (active ÷ assigned, 28 days); unassigned licenses ÷ purchased; spending policies with alerts and a named cost owner; licenses at 30-day review | Copilot usage report [S-182]; cost management [S-065]; license records (owner) | Prepaid detail also in the Power Platform admin center [S-065] |
| COS-O | Credits per Cowork task (monthly; Cowork credits ÷ Cowork tasks, labeled as threads; cost management credits ÷ Cowork report tasks over the same period at every stage, with tasks summed from the monthly Cowork CSV in the restricted load step from Production; analysis decision 2026-11-23); credits per Cowork session by group from Production (custom consumption query [S-428]; sessions are the billable unit; analysis decision 2026-11-23); credits per successful task (value studies and the section 03 sampled review); credits per agent; budget variance per policy; inactive licenses reclaimed or justified; metered integration consumption per completed task | Cost management [S-065] and Cowork report [S-180]; Cost Management API (beta) [S-435]; Azure Cost Management [S-437] | No completion flag; tasks and billed sessions differ; Azure shows Cowork under "Microsoft Copilot Studio" [S-437] |
| REU-L | Production extensions in the catalog; search-before-build checks recorded | Agent and Tools registries [S-082], [S-255]; Package Management API (Agent 365 license) [S-445]; governance record (owner) | User-managed extensions are outside the catalog |
| REU-O | Shared components reused by two or more use cases or business units; reuse count per shared component; duplicates retired | Governance record (owner); Agents report (preview) [S-256] | Report in preview |
| GOV-L | Assets with owner and current review; ownerless agents resolved within 30 days; recertifications on time | Agent registry [S-082]; approval records (owner) | Agents only in the registry; tools in the Tools registry |
| GOV-O | Orphaned assets (ownerless beyond 30 days); overdue exceptions; approval decisions within target time; unmanaged agents | Agent registry [S-082]; exception register and approval records (owner) | Exceptions and approvals owner-supplied |

- **Rationale**: Keeps every existing reference valid (86 links in 55 files) and gives each producing page a precise measure to point at. Cowork's split source follows Microsoft's coverage: Copilot Dashboard has no Cowork metrics [S-141], while the Consumption Dashboard has Organization and Job function filters [S-184].
- **Correction**: The current ADO-O gap "Starts 2026-04-01; no department view [S-184]" mixes two facts. The Cowork report's user table starts 2026-04-01 [S-180]; the Consumption Dashboard now has group filters [S-184]. Record in DR-096.
- **Alternatives considered**: New KPI ids for agents, support, or network (rejected by clarification); keeping "credits per completed task" (not measurable from Microsoft data).

## R4 – Targets, thresholds, and status (US1, US3, FR-009, FR-013)

**Minimum set per stage**: the KPIs section 10 names for the stage, plus at least one leading and one outcome measure for every other dimension in use; each wave adds ADO-L, ADO-O, VAL-L, VAL-O for its scenarios. Vanity rule: no usage measure is reported without the outcome measure of the same scenario.

**Status rule (North Star default, adjustable)**: on track meets the threshold; watch is inside the tolerance band (default 10% of the threshold; zero for pass-or-fail controls); act is beyond the band or two watch readings in a row; "no data" with the owner's reason, and two reviews without data count as act.

**Default thresholds (North Star default, adjustable)**. Foundation sets baselines and confirms sources; its thresholds are pass-or-fail readiness only, which section 10's Foundation exit ("SEC-L and COS-L meet thresholds") tests: spending policies with alerts and a cost owner 100% (COS-L); assets with a named owner 100% (GOV-L); pilot scenarios with a baseline 100% (VAL-L); control baseline readiness 100%, meaning audit on, the labeling baseline defined, and the Conditional Access default tested in report-only for the pilot group (SEC-L; analysis decision 2026-11-23). All other measures record a baseline at Foundation. Risk-tier variants apply only to control KPIs (SEC, REL, GOV).

| Measure | Controlled pilot | Production | Scale | Agentic enterprise | Tier variant | Band |
|---|---|---|---|---|---|---|
| SEC-L wave sites remediated before launch | 100% | 100% | 100% | 100% | – | 0 |
| SEC-L users in scope under the Conditional Access default | 100% of pilot group | 100% of all users | 100% | 100% | – | 0 |
| SEC-L label coverage of in-scope sites | Baseline | ≥ 80% | ≥ 90% | ≥ 95% | High-tier agent knowledge sources 100% from Production | 10% |
| SEC-O Critical AI incidents contained within 4 hours | 100% | 100% | 100% | 100% | – | 0 |
| SEC-O High AI incidents contained within 24 hours | ≥ 90% | ≥ 95% | ≥ 95% | ≥ 95% | – | 10% |
| SEC-O unresolved critical findings at the gate | 0 | 0 | 0 | 0 | – | 0 |
| REL-L releases with regression evidence and rollback test | 100% | 100% | 100% | 100% | Medium and High; Low: sample prompts | 0 |
| REL-L wave sites passing the network runbook checks | 100% | 100% | 100% | 100% | – | 0 |
| REL-O availability against the recorded service level | Measured | Medium ≥ 99.5%, High ≥ 99.9% | Same | Same | Low best effort | Watch to Medium 99.0%, High 99.8% |
| REL-O recovery within target | Measured | 100% | 100% | 100% | Medium 1 business day, High 4 hours | 0 |
| REL-O integration error rate (server errors ÷ calls) | Measured | Medium ≤ 2%, High ≤ 1% | Same | Same | Tiered | 10% |
| REL-O change failure rate | Measured | ≤ 15% | ≤ 15% | ≤ 10% | High ≤ 10% from Production | 10% |
| GOV-L assets with a named owner and current review | 100% | 100% | 100% | 100% | – | 0 |
| GOV-L ownerless agents resolved within 30 days | 100% | 100% | 100% | 100% | – | 0 |
| GOV-L recertifications on time | – | ≥ 95% | ≥ 95% | ≥ 95% | High 100% | 10% (0 for High) |
| GOV-O overdue exceptions | 0 | 0 | 0 | 0 | – | 0 |
| GOV-O approval decisions within target time | ≥ 80% | ≥ 90% | ≥ 90% | ≥ 90% | 5, 10, 20 business days by tier | 10% |
| QUA-L Medium and High-tier extensions with a current test set | 100% | 100% | 100% | 100% | – | 0 |
| QUA-L test-set pass rate at release | ≥ 85% | ≥ 90% | ≥ 90% | ≥ 95% | – | 10% |
| QUA-L wrong-answer reports triaged within 5 business days | ≥ 90% | ≥ 90% | ≥ 90% | ≥ 90% | – | 10% |
| QUA-O task success rate (sampled) | ≥ 80% | ≥ 85% | ≥ 85% | ≥ 90% | – | 10% |
| QUA-O satisfaction rate | ≥ 70% | ≥ 75% | ≥ 75% | ≥ 80% | – | 10% |
| COS-L license utilization (28 days) | ≥ 70% | ≥ 80% | ≥ 80% | ≥ 85% | – | 10% |
| COS-L unassigned licenses | ≤ 10% | ≤ 5% | ≤ 5% | ≤ 5% | – | 10% |
| COS-L spending policies with alerts and a cost owner | 100% | 100% | 100% | 100% | – | 0 |
| COS-O budget variance per policy (monthly) | Within ±20% | Within ±10% | Within ±10% | Within ±10% | – | 10% |
| COS-O inactive licenses (60 days) reclaimed or justified | 100% | 100% | 100% | 100% | – | 0 |
| ADO-L Cowork module before Cowork access | 100% | 100% | 100% | 100% | – | 0 |
| ADO-L Premium onboarding within two weeks | ≥ 90% | ≥ 90% | ≥ 90% | ≥ 90% | – | 10% |
| ADO-O support requests resolved within section 07 targets | ≥ 90% | ≥ 90% | ≥ 90% | ≥ 90% | – | 10% |
| VAL-L scenarios with a baseline before go-live | 100% | 100% | 100% | 100% | – | 0 |

- All other measures (adoption rates, retention, survey, value change, reuse, unit cost including credits per Cowork task and per successful task) get baseline-relative targets that the business owner sets at stage entry and records with the baseline.
- The numbers reuse existing North Star defaults where they exist (section 03 reclamation at 60 days and alerts at 50%, 75%, 90%; section 04 decision times, 30-day ownerless resolution, 90-day exceptions; section 05 incident targets; section 07 support targets, onboarding, Cowork module; section 08 service levels). The 10% budget variance fills the "*x*%" placeholder in the section 04 policy framework.
- License utilization keeps numeric defaults as a cost hygiene measure: an act status leads to the section 03 license review and reclamation, and a business owner may set a higher stage-entry target, never a lower one (analysis decision 2026-11-23).
- Peer benchmarks (Copilot Dashboard 50+ tier, external cohorts of at least 20 companies [S-141]; headlines template, preview [S-417]) are context only.
- **Rationale**: Control and hygiene measures can be judged against a fixed standard; outcome measures depend on the scenario and the organization's starting point, which Microsoft's guidance also stresses (baseline, then a target) [S-460], [S-461].
- **Alternatives considered**: Microsoft-published targets (none exist); numeric defaults for adoption rates (rejected by clarification; benchmarks are context only).

## R5 – Value measurement (US2, FR-010 to FR-012)

**Microsoft's method** [S-460], [S-461]: pick a workflow and a metric the organization already recognizes; record a baseline in the business system of record; set a 90-day target and an owner; measure with the same source and method; convert to money with a finance-approved rate; keep measured and modeled values separate; before recommending, answer where the result came from, what else contributed, and what remains uncertain. Usage alone does not prove improvement [S-460].

**Decision (North Star default, adjustable)**:
- Study design: baseline over the 4 weeks before go-live (metric, unit, source, sample, date); outcome over weeks 9 to 12 after go-live (about Microsoft's 90 days); staggered wave comparison, with the later wave as comparison group and before and after in each group; the comparison wave goes live after the outcome window (section 07 wave planning links here).
- Sample rule: 30 or more per group measured; 10 to 29 directional; under 10 not reported and merged. The Viva Insights business impact report is used only when its own minimum of 65 Copilot and 65 non-Copilot users is met, and its results are labeled directional, because Microsoft doesn't test the differences for significance and the comparison is observational [S-416]. The Viva Insights impact report (4 weeks before and after first use) is directional too [S-415].
- Re-baselining after a material change and at least every 12 months; the newest baseline is used, the original kept for trend.
- Reporting checklist: Microsoft's three questions plus the result label (measured or directional) and the value signal class.

**Value signal classes**

| Class | Example | Can show | Can't prove | Status |
|---|---|---|---|---|
| Business-system outcome | Cycle time, throughput, error rate from the system of record | Change in the outcome for the measured group | Cause without a comparison group | Organization's systems |
| Time and quality study | Timed task samples, quality review | Task time or quality change in the sample | Organization-wide effect beyond the sample | Organization's method |
| Survey | Copilot impact statements: productive, faster, less mental effort, quality [S-431] | Perceived change | Time or money saved (no time-saved item) | GA; Pulse template [S-143] |
| Microsoft-estimated signal | Copilot assisted hours (6 minutes per action, meetings by duration) and assisted value ($72 per hour default) [S-141]; Cowork Value tab (Frontier) [S-180]; Agent 365 Business Analytics AI value (Frontier) [S-447] | Scale and trend of assisted activity | Any saving; Microsoft calls them general or directional estimates | GA (Dashboard), Frontier (others) |

- Survey default: Microsoft's Copilot impact statements, in Viva Pulse where licensed (Viva Suite, Workplace Analytics and Employee Feedback, Glint, or Microsoft Copilot [S-432]); otherwise the organization's tool with the same four statements, scaled 0 to 100 for upload [S-141].
- Value-to-cost (optional): evidence-backed hours saved per period × finance partner's loaded cost per hour per role family, labeled capacity or cash; compared with the section 03 unit economics cost; Microsoft's four figures (actual costs, financial value, payback period, additional investment) [S-460]. The finance partner confirms rate and calculation; the program lead confirms sample and comparison rules.
- **Rationale**: Matches Microsoft's published method while adding a comparison group, which Microsoft doesn't prescribe, so results can be labeled measured.
- **Alternatives considered**: Randomized control groups (not practical in waves); plain before and after (directional only); counting assisted hours as value (Microsoft says they are estimates).

## R6 – Reviews, corrective action, and gates (US3, FR-014 to FR-016)

**Cadence (North Star default, adjustable)** mapped to section 04 forums:

| Review | Cadence | Section 04 home | Decides |
|---|---|---|---|
| Operational review | Weekly in the controlled pilot and each wave's support period; monthly otherwise | Operations review | Corrective actions on act status for operational measures |
| Program review | Monthly from the controlled pilot | Program lead's "Roadmap, adoption, and measurement" decision right; escalations to the AI council | Cross-dimension actions, threshold proposals |
| Steering review | Quarterly at every stage | AI council (stage gates per section 10); the quarterly governance review supplies recertification and access review inputs | Gate decisions, value-to-cost results, threshold changes |

- The monthly program review is a working review, not a new governance forum.
- Corrective action per dimension (trigger: act status): ADO program lead → section 07 re-enablement, training, champions; VAL business owner with program lead → section 07 scenarios or section 08 workflow design; QUA platform owner → section 06 testing and section 07 support; SEC security and compliance reviewer → section 05 remediation and incident response; REL platform owner → section 06 release pipeline and section 08 integration operations; COS cost owner → section 03 optimization and license lifecycle; REU platform owner → section 06 publishing and catalog; GOV platform owner → section 04 lifecycle and exceptions.
- Gate hold rule: a control KPI in act or without data holds the gate; release before recovery only through a time-limited section 04 exception approved by the security and compliance reviewer and the AI council; any other named KPI in act or without data goes to the AI council, which may advance with a recorded rationale and corrective action. This defines section 10's "material KPI breach".
- KPI extract for the section 10 evidence pack: per named measure, the stage threshold (tier for control KPIs), stage-entry baseline, last two readings with dates, status, source with status label, owner note, and corrective action. The program lead produces it from the scorecard (before Production) or the store. Section 10 keeps its deferred evidence pack templates.

## R7 – Microsoft 365 admin center sources (FR-017)

| Source | Data | Status | Latency and history | Least-privilege role | Export |
|---|---|---|---|---|---|
| Copilot usage report [S-182] | Enabled and active licensed users per app; per-user last activity date | GA | Within 48 hours; 7, 28, 90, 180 days; user table covers users licensed in the past 180 days | Usage Summary Reports Reader for totals (no user details); Reports Reader or AI Administrator for user detail [S-159] | CSV; Graph `/copilot/reports` summary and trend (v1.0 CSV, beta JSON), `Reports.Read.All` [S-405], [S-407], [S-408] |
| Copilot Chat usage report [S-158] | Unlicensed users' Copilot Chat use (at least one prompt) | GA | Within 48 hours; 180 days | As above | CSV; no Graph API |
| Cowork usage report [S-180] | Active users, tasks, average tasks, retained users (7-day periods), user-initiated and scheduled tasks; Value tab | GA (Cowork GA June 2026 [S-221]); Value tab Frontier | No stated latency ("Last updated" shown); user table from 2026-04-01 | Report roles via [S-159] | CSV user table; no Graph API |
| Agents usage report [S-256] | Agent use by licensed and unlicensed users; declarative, SharePoint, custom-engine agents | Preview; old report deprecated [S-464] | Within an hour; 7 or 30 days | As above | None stated; excludes Cowork |
| Adoption Score AI adoption [S-161], [S-402] | Organization-level AI adoption; 100 = every licensed user active 12 of 28 days | GA; not in GCC, GCC High, DoD | Daily; last 28 days | AI Report Reader [S-402] | Group aggregates off by default, hidden below 10 people [S-404] |

- Name concealment is on by default and also applies to Graph and Power BI; only a Global Administrator changes it, and revealing names is audited [S-159], [S-410]. Per-user exports from these reports are never loaded into the store (R11).
- Report windows and latencies differ between surfaces (48 hours, 24 to 72 hours, up to 6 days); pages quote the surface with each number.

## R8 – Viva Insights sources (FR-017)

| Source | Data | Status | Latency and history | Role | Export |
|---|---|---|---|---|---|
| Copilot Dashboard [S-141] | Readiness, adoption, impact (assisted hours and value), sentiment, agent insights (preview); no Cowork | GA; 1–49 Copilot licenses basic pages; 50+ adds benchmarks, sentiment, trendlines, manager view | 28-day window, up to 6 days delay; 6-month trends | Leaders by auto-access, delegates [S-412], Insights Analysts with global access | Export (preview, 50+ licenses, day 28 days or week 6 months, de-identified) [S-411] |
| Advanced analysis and Power BI templates [S-287] | Adoption, impact, business impact, employee experience outcomes (GA); headlines, latest usage (preview) [S-414] to [S-419] | As listed | 2 to 3 days; 13 months [S-421] | Insights Analyst (de-identified rows) [S-423] | Power BI connector (import) [S-426], Fabric Dataflow Gen2 [S-427], CSV |
| Viva Pulse impact survey [S-143] | Four core statements and optional items | GA; pre-built audiences preview | Survey period | Survey author; results only after close [S-434] | Results feed the Dashboard |
| Consumption Dashboard [S-184] | Cowork and Work IQ API credits, Cowork active users, tasks, average tasks per user, task types; Organization and Job function filters | GA; export preview [S-429] | Export lag 2 to 8 days | Combined access delegation [S-412]; export: analysts with global partition access or Global Administrators [S-429] | Export (preview): credits and sessions per person, service, and day, hashed IDs, no task counts, Power BI Get Data [S-429]; custom consumption query: the same metrics, auto-refresh, output to Azure Data Lake or Power BI, worldwide only, no task counts [S-428], [S-467] |

- Minimum group size defaults to 10, at least 5 [S-154]; Copilot licenses auto-assign the Viva Insights service plan [S-425]; end-user opt-out does not apply to Copilot usage data [S-424].
- Identification policy (named outputs) can be created only by a Global Administrator or AI Administrator [S-430]. Decision: not created unless the section 07 privacy assessment approves, and never for evaluation (extends DR-080).

## R9 – Cost sources (FR-017, FR-019)

| Source | Data | Status | Latency and history | Role | Export |
|---|---|---|---|---|---|
| Admin center cost management [S-065] | Credits and cost by policy, user, group, agents and services (session count), agent | GA | Overview every 4 hours, consumption every 2 hours | Read-only: AI Reader, Global Reader [S-064] | Asynchronous point-in-time export |
| Copilot Cost Management API [S-380], [S-435] | Daily user, group, service records; monthly funding records; no per-agent or per-policy report | Beta; Microsoft doesn't support production use | One completed UTC day per call; history depth unspecified | `CopilotCostManagement-Reports.Read.All` (service, funding); `-UserData.Read.All` (user, group) [S-436] | Paging, not a point-in-time snapshot |
| Azure Cost Management [S-437], [S-438] | Pay-as-you-go (Copilot Chat, SharePoint agents); Cowork, Copilot Studio, Work IQ API credits as one "Microsoft Copilot Studio" service; capacity packs not shown | GA | About 24 hours [S-438]; 8–24 hours [S-441] | Azure cost reader role (the organization's Azure setup; not verified for this feature) | Scheduled daily or monthly CSV or Parquet, 13 months [S-440] |
| Copilot Credits report [S-439] | Copilot Chat pay-as-you-go for unlicensed users | GA with preview caveats | Within an hour; 30 days | Report roles | User list CSV |

- **Decision**: Cost pipeline (resolves the section 03 deferred entries): from Production, the store loads Cost Management API group and service records daily (beta, labeled) with the admin center export as the manual fallback, and Azure Cost Management scheduled exports for pay-as-you-go. The unit economics workbook reads the store. User records are not loaded.

## R10 – Agent 365 and Purview (FR-022)

**Agent 365**
- Registry tiles: total agents, agents without owners, unmanaged agents, agents at risk (risk needs E7 or Agent 365) [S-082]; overview hero metrics for 30 days [S-278]; Excel export.
- Activity: active users, sessions, exceptions, run time for Agent Builder, SharePoint, and Agents Toolkit agents; Cowork is not listed [S-382]. Observability data is kept 30 days [S-442].
- Package Management API lists agents and tools; needs an Agent 365 license and `CopilotPackages.Read.All` [S-445].
- Core registry and first-party insights are included with Microsoft cloud subscriptions; third-party insights and the Graph registry API are premium (Agent 365 or E7) [S-081]. Business Analytics (use cases, assisted hours, cost) is Frontier, 50+ licenses, and an estimate [S-446], [S-447].
- Roles: Global Reader, AI Reader, Reports Reader view; Global and AI Administrators act [S-089].

**Purview** (decision, 2026-11-23)
- Audit feeds control KPIs (as group-level counts from Purview reports) and section 05 investigations. In addition, a monthly agent and plugin usage breakdown is aggregated from `CopilotInteraction` records (`AgentId`, `AgentName`, `AISystemPlugin`, `AppHost`) in the restricted load step; the raw export is deleted under the restricted load step rule, at the latest 7 days after extraction (analysis decision 2026-11-23) [S-103].
- Facts: Cowork interactions are `CopilotInteraction` records [S-103], [S-100]; no prompt text, latency, feedback, or time saved is in the record; Audit (Standard) keeps 180 days and custom policies extend retention with E5 or the 10-year add-on [S-454]; portal export up to 50,000 rows (Standard) or 1,000,000 (Premium) [S-455]; the Management Activity API keeps 7 days of content [S-456]; the Graph audit query API is v1.0 but its v1.0 record-type enum lacks `CopilotInteraction` [S-457]. Microsoft positions audit for compliance and security auditing and reports for adoption [S-142].
- Audit query path (analysis decision 2026-11-23): the store's audit aggregate is queried monthly through the Graph audit query API against the 180-day retention; the 7-day Management Activity API is mentioned only as a near-real-time option for section 05 security monitoring.
- DSPM: posture metrics with 30-day trend, objectives, AI observability (30 days, no Cowork), activity explorer (Cowork included), weekly data risk assessments of the top 100 sites with export [S-112], [S-106], [S-100]; refresh pauses after 60 days without an admin visit [S-448]; view-only roles such as Purview Data Security AI Viewer [S-449].
- Communication compliance: Copilot interaction policy; match widgets not exportable; detailed reports CSV up to 3 MB; usernames pseudonymized by default or by setting (inconsistent) [S-226], [S-450], [S-451]; prompt and response analysis needs E5 plus Copilot [S-236].
- Insider Risk Management: risky AI usage alerts and risk levels; indicators preview [S-225], [S-452]; Adaptive Protection [S-453].

## R11 – Measurement data foundation (US4, FR-018, FR-019)

- **Decision (staged, North Star default, adjustable)**:
  - Foundation and Controlled pilot: the KPI scorecard combines in-product reports manually. Every reading is recorded with source, date, window, status, value, sample size, and owner note; that record is the evidence of record and is loaded into the store as history at Production (decided 2026-11-23). Where time permits, organizations start snapshots of Agent 365 activity and DSPM posture at the controlled pilot.
  - From Production (built during Production, running before Scale): a consolidated measurement data store, technology the organization's choice. Platform owner operates and grants access per view; program lead decides contents; quarterly access reviews under section 04 [S-202].
  - Snapshots: monthly for every source with less than 13 months of history; weekly for sources with 30 days or less (Agent 365 observability, DSPM trend, Agents report); audit is queried monthly against its 180-day retention, not through the 7-day Management Activity API (analysis decision 2026-11-23).
  - Restricted load step (decided 2026-11-23): run by the platform owner; aggregates every row-level extract (Purview audit, Viva Insights queries including the custom consumption query, the per-user Cowork CSV, and the Consumption Dashboard export as a manual fallback) to groups at or above the section 07 minimum (the source's own threshold or 10 people, whichever is higher), merges agents with fewer than 10 distinct users in a month into "other agents", and deletes the raw extract right after a successful aggregation and at the latest 7 days after extraction; a failed aggregation is repeated with a new pull, and every deletion is logged (analysis decision 2026-11-23). Per-user admin center exports (the Copilot usage report user table, the Copilot Dashboard export) are never loaded; the per-user Cowork CSV is the one admin center export loaded, monthly through the drop zone, for Cowork tasks, by group only where the section 07 privacy assessment has approved identifiable reports, because concealed IDs can't be matched to groups; otherwise the CSV is summed for tenant totals only (analysis decision 2026-11-23).
  - Drop zone (analysis decision 2026-11-23): manual and delegated extracts enter the restricted landing area only through a write-only drop zone (named role holders add files but can't read or list them); the Fabric dataflow writes there directly where the landing area is a supported Dataflow Gen2 destination (for example a Fabric lakehouse), otherwise a Fabric copy job moves the data into the drop zone; the custom consumption query's Azure Data Lake delivery is checked on Learn at authoring, with the dataflow and copy-job path as the alternative (analysis decision 2026-11-23) [S-427]; manual CSVs are downloaded only on a managed device, uploaded right away, and deleted locally; every upload is logged; the load-step identity reads the drop zone and looks up group attributes (department or organization) in Microsoft Entra ID at load time through Microsoft Graph, with the application permission `User.Read.All` recorded with its admin consent; no mapping table is kept, lookup results are discarded with the raw extract, Viva Insights extracts use their own HR attributes, and the organizational data file is never copied into the landing area (analysis decision 2026-11-23).
  - Reports without an API (analysis decision 2026-11-23): Learn states that no public Graph API or PowerShell cmdlet gives unlicensed Copilot Chat usage, which is logged only in the audit log [S-466]; the Cowork and Agents usage reports have no API either. Cowork active users, credits, sessions, and retained users by group come from the custom consumption query (auto-refresh to Azure Data Lake into the drop zone) [S-428]; active and retained users are derived from billable sessions, labeled "users with at least one billable Cowork session" and retention over 7-day periods, and the program lead reconciles the tenant total monthly with the Consumption Dashboard or Cowork report; a gap above the 10% tolerance band is noted in the scorecard, and the dashboard value counts for the KPI (analysis decision 2026-11-23); agent use and Copilot Chat use from the monthly audit aggregate; Cowork tasks from the monthly Cowork CSV (by group only with privacy approval of identifiable reports); the unlicensed Copilot Chat share and the Agents usage report totals as monthly tenant-level readings. The Viva Insights metric list defines a "Cowork task" metric [S-420], but its advanced analysis export isn't confirmed; if it is, Cowork tasks move to that automated path.
  - Automation classification (analysis decision 2026-11-23): every measurement pull and the restricted load step are High tier (app-only access to audit and per-user data) with a Medium service level (recovery within 1 business day; a missed run is repeated and shows as "no data"); the platform owner owns the integration records and the audit permission exception, approved by the security and compliance reviewer and the AI council under section 04.
  - Identities (analysis decision 2026-11-23, Constitution IV): one managed identity per automated pull (cost, usage reports, audit) with least-privilege application permissions and recorded admin consent, run as a section 08 automation workflow with an integration record (DR-092 pattern); a separate load-step identity is the only identity with access to the landing area; Insights Analyst and Audit Reader are held by named members of the platform owner's team; `AuditLogsQuery.Read.All` covers all services [S-457], so it is recorded as a section 04 exception renewed each quarter until a Copilot-scoped permission exists.
  - Data protection (analysis decision 2026-11-23, Constitution IV): the restricted landing area carries the highest confidential label of the section 05 labeling baseline, is encrypted, and is reachable only by the load-step identity; the store and the report views are labeled Confidential, and reports inherit the store label; access to all three is logged and reviewed in the quarterly access review; the label applies where the technology supports Microsoft Purview sensitivity labels (for example Fabric and Power BI items); otherwise the classification is recorded as a resource tag or Purview Data Map classification and the same controls apply (encryption, named-identity access, access logging, quarterly review); reports always carry the label; label support is checked on Learn at authoring (analysis decision 2026-11-23). Storage and reporting tools stay the organization's choice.
  - Inputs: Graph Copilot usage summary and trend (tenant); Viva Insights queries through Fabric Dataflow Gen2 with scheduled refresh (via the drop zone and load step) [S-427]; the custom consumption query (via the drop zone and load step) [S-428]; the monthly Cowork CSV (via the drop zone and load step); the Consumption Dashboard export as a manual fallback; tenant-level readings for reports without an API; cost (R9); Agent 365 registry export or Package Management API; Purview audit (via the load step) and report counts; integration telemetry from Azure Monitor; owner-supplied records.
  - Report templates: Viva Insights Power BI templates (GA ones; preview ones labeled) for adoption and impact, used only by the named Insights Analysts in a restricted Power BI workspace with the landing area's label and access logging, never shared or published; refreshed data replaces old data; template files outside the workspace are deleted; results reach others only as group-level numbers through the restricted load step and the store (analysis decision 2026-11-23). The organization's reporting tool serves the six views (R12).
- **Rationale**: Microsoft offers no scheduled export from the admin center and several sources keep 7 to 30 days; the scorecard record keeps gate evidence reproducible without an early pipeline.
- **Alternatives considered**: A store from the pilot (more work before value is shown); per-user data in the store (rejected by clarification).

## R12 – Privacy and reporting views (US5, US6, FR-020, FR-021)

**Privacy (adds to the section 07 default, DR-080)**
- No use of Copilot or Cowork data to evaluate or rank individuals, with no exceptions. Per-user data only for the section 03 license review and section 05 investigations. Microsoft states that cost management evaluates agent cost, not user performance [S-065]; it gives no general statement for usage data (gap).
- Survey and time-study participation is voluntary and announced in the measurement notice, reported at group level; the section 05 privacy assessment decides the legal basis, including any consent requirement (analysis decision 2026-11-23); raw responses deleted 90 days after the window; raw row-level extracts follow the restricted load step deletion rule, whose home is the data foundation page (analysis decision 2026-11-23); aggregated history 3 years.
- Measurement notice before collection and a quarterly organization-level summary through section 07 channels. Works council consultation where required (section 05); Microsoft names local works council approval for advanced analysis [S-155].
- Facts to state: Viva minimum group size default 10 [S-154]; Pulse confidentiality and minimum recipients 3 to 25 [S-433]; end-user opt-out doesn't cover Copilot usage data [S-424]; identification policy not created (R8).

**Reporting views**

| View | KPIs | Cadence | Owner | Access |
|---|---|---|---|---|
| Executive and steering | One status per dimension; value per wave; unit cost; gate readiness; benchmarks as context | Quarterly | program lead | AI council and executive sponsor |
| Program | All 16 KPIs by wave, business unit, and agent | Monthly (weekly in pilot) | program lead | Dimension owners |
| Business owner value | VAL-L, VAL-O, ADO, unit cost for their scope | Monthly | program lead | Each business owner, own scope only |
| Cost | COS-L, COS-O, showback, credits per agent and per Cowork task | Monthly | cost owner | Cost owners, finance partner |
| Security and compliance | SEC-L, SEC-O, GOV-L, GOV-O | Monthly (weekly in pilot) | security and compliance reviewer | Security roles |
| Operations | REL-L, REL-O, QUA-L, QUA-O, support, network readiness, integration service levels and usage | Weekly in pilot and wave support, else monthly | platform owner | operations and support, platform owner |

- Agent breakdown where the source supports it: Agents report (preview), Agent 365 activity, cost management Agent view, and the audit aggregate.
- The operations view resolves the deferred integration dashboards (08), service-level dashboards (08), integration usage dashboards (08), network readiness KPIs (08), and support KPIs (07).

## R13 – Icons and diagrams

- Official sets in the ignored `docs/assets/icons/`:
  - Azure [S-005]: Cost Management, Cost Export, Cost Analysis, Storage Accounts, Log Analytics Workspaces, Application Insights, Monitor, Workbooks, Entra Identity Roles and Administrators, Entra Managed Identities (pull identities and the load-step identity);
  - Microsoft Entra [S-003]: Microsoft Entra ID, Microsoft Entra ID Governance;
  - Power Platform [S-073]: Agent 365;
  - Microsoft 365 generic glyphs [S-002]: Data Bar Vertical, Chart Multiple, Data Trending, People Audience, People Team, Database, Clipboard Task List, Calendar Month, Lock Shield, Checkmark Circle.
- No official icon in these sets: Microsoft 365 Copilot, Copilot Cowork, Microsoft 365 admin center, Viva Insights, Viva Pulse, Microsoft Purview, Power BI, Microsoft Fabric, business systems, the restricted load step with its drop zone, and the consolidated store (the organization's choice). They use labeled neutral shapes or generic glyphs, listed in each Legend. The Azure "Power BI Embedded" icon is not used for Power BI.
- **Decision**: D-09-01 to D-09-18 in reading order:
  - index: 01 measurement model at a glance (generic), 02 measurement landscape (product);
  - kpi-catalog: 03 KPI anatomy, 04 source-of-record map;
  - targets-and-thresholds: 05 status rule, 06 thresholds by stage and tier with their control sources;
  - value-measurement: 07 value study timeline, 08 value evidence flow;
  - reviews-and-actions: 09 review and action loop with gate hold, 10 evidence pack production;
  - data-sources: 11 source categories, 12 Microsoft measurement sources;
  - measurement-data-foundation: 13 staged foundation, 14 Production data flow with the restricted load step;
  - measurement-privacy: 15 privacy flow, 16 product privacy controls;
  - reporting-views: 17 audiences and access, 18 views on the store with Entra groups.

  `measurement-sources.drawio.svg` is deleted. The diagram index rows D-09-01 and D-09-02 are replaced.

## R14 – Cross-section edits and registers

**Deferred entries resolved** (18 point to section 09):
- 03: Cost Management API showback (`index.md`), unit economics workbook (`optimization-and-unit-economics.md`), finance data store pipeline (`usage-tracking-and-showback.md`) → measurement data foundation.
- 07: value per wave (`adoption-strategy.md`), value behind progress reports (`change-management.md`), KPI definitions, baselines, value (`index.md`), value for adoption outcomes (`measuring-adoption.md`), value baselines per scenario (`personas-and-scenarios.md`), support KPIs (`support-and-feedback.md`), training completion targets (`training-curriculum.md`).
- 08: integration KPI dashboards (`index.md`), service-level dashboards (`integration-operations.md`), network readiness KPIs (`network-runbook.md`), integration usage dashboards (`reference-designs.md`), workflow value (`workflow-design.md`).
- 09: thresholds and templates (own, replaced by new entries).
- 10: numeric thresholds per KPI and tier (`index.md`).

Section 09's new pages carry "Deferred:" entries to sections 10 and 11 or the organization-specific annex (for example evidence pack templates to 10, automation of snapshots to 11, organization-specific targets to the annex). The contributing follow-up table and topic lookup are updated.

**Pointer and wording edits**
- Section 10: a pointer from "material KPI breach" to the gate hold rule.
- Section 07 wave planning: a pointer to the comparison-wave constraint.
- Section 04 policy framework: replace "*x*%" with the COS-O budget variance threshold link; monitoring and improvement links to the catalog and targets pages.
- Section 05 data protection: label coverage feeds SEC-L and DLP matches SEC-O (aligns with the catalog).
- Section 10 pointer (analysis decision 2026-11-23): the gate hold rule defines a material KPI breach; a control KPI in act or without data holds the gate, and any other named KPI in act or without data goes to the AI council.
- Links that cite a KPI definition move to `kpi-catalog.md`; other links to the section stay on `index.md`.
- README purpose of section 09.

**Registers**
- Glossary terms (R2).
- Sources S-402 to S-467 (reserved; register only cited ids; see the session file `sources-008-rows.json`). Notes refreshed on S-142 (stale, 2025-09-16), S-180 (per-user table includes total tasks), S-184 (group filters), S-256.
- Diagram index D-09-01 to D-09-18.
- Decision records:
  - DR-096: KPI catalog: measures inside the 16 ids (including SEC-L control baseline readiness and the QUA-L Medium and High scope), owners, source of record with the Cowork split, COS-O cost per Cowork task with its period alignment, deferred measure placement, change control; corrects the Cowork "no department view" statement.
  - DR-097: thresholds, status rule, tolerance band, "no data", risk-tier variants, default numbers (license utilization as cost hygiene), benchmarks as context.
  - DR-098: value method: windows, staggered waves, sample rule with the business impact report minimum, re-baselining, signal classes, survey default, value-to-cost and its checks.
  - DR-099: reviews, cadence mapping, corrective action paths, gate hold and release, KPI extract.
  - DR-100: data foundation: staged default, scorecard as evidence of record, store ownership, snapshots, restricted load step, Purview audit role, cost pipeline with beta fallback, report templates; pull identities with the audit permission exception; data protection and access logging; the section 07 aggregation threshold; raw extract deletion within 7 days; the monthly audit query path; second pass: the drop zone, Power BI template use, reports without an API, automation tier and service level, and credits per Cowork session as the one source-of-record exception; third pass: Cowork tasks by group only with privacy approval of identifiable reports, the Entra lookup at load time with `User.Read.All` and no mapping table, the label fallback for unlabelable storage, and derived Cowork active and retained users reconciled with the dashboard.
  - DR-101: measurement privacy: no individual evaluation, per-user uses, retention, notice and summary, identification policy not created (extends DR-080); voluntary participation in surveys and time studies, with the legal basis from the section 05 privacy assessment.
  - DR-102: content placement, terms, reporting views, and diagram replacement.
- Traceability: the Observability row gains Viva Insights, Viva Pulse, Copilot Cost Management API, Azure Cost Management exports, Agent 365 observability, and Purview audit.
- Revalidation items: Cost Management API beta; Agents report preview; Cowork Value tab and Business Analytics Frontier; Copilot Dashboard export preview; Consumption Dashboard export preview; Graph audit enum without `CopilotInteraction`; Cowork in the Copilot Dashboard and Adoption Score; Agent 365 activity scope for Cowork; Adoption Score maximum (600 vs 700 or 800); business impact percentile wording; a Copilot-scoped audit query permission (ends the `AuditLogsQuery.Read.All` exception); the Cowork usage report date-range options; advanced analysis export of the Viva Insights "Cowork task" metric; the Consumption Dashboard export and custom consumption query columns (no task counts); report name concealment for the Cowork usage report and its CSV.

## Gaps (not documented by Microsoft, verified 2026-11-23)

- A cost per completed task or a task completion flag (the Consumption Dashboard shows average credits per Cowork task [S-420]; implementation note 2026-11-24).
- Cowork in the Copilot Dashboard, Adoption Score, Agent 365 activity, or DSPM AI observability.
- A Graph API, including beta, for the Cowork, Copilot Chat, or agents usage reports, and any scheduled export in the admin center (unlicensed Copilot Chat usage is only in the audit log [S-466]).
- Cowork task counts in the Consumption Dashboard export or the custom consumption query (credits and sessions only).
- Retention guarantees for admin center reports beyond the 180-day user tables.
- A control-group or significance-tested impact method; a time-saved survey item.
- A general statement that Copilot usage data must not be used to evaluate employees (only for cost management and personal insights).
- Cowork-specific audit `AppHost` or operation names, and a Cowork item class in communication compliance.
- Latency of the Cowork report and Agent 365 first-party activity.

## Inconsistencies to state on the pages

- "Active" and report windows differ across the admin center (7, 28, 90, 180 or 7, 30, 90, 180 days), the Copilot Dashboard (28 days, up to 6 days delay), and Adoption Score (12 of 28 days).
- Report roles differ between the usage reports overview, the Adoption Score page, and S-142.
- Adoption Score maximum: 600 on the overview, "700 or 800" on the AI adoption page.
- Cost management currency: "local currency" on the monitor page, credits only on the compare views page; the API returns no currency.
- Communication compliance pseudonymization: "by default" [S-226] versus an optional setting [S-451].
- Consumption Dashboard delegation: "can't delegate" [S-184] versus "Combined access" [S-412].
- Business impact report: "25th and 27th percentiles" (likely 75th) and the 65 and 65 users beside a both-licenses prerequisite.
