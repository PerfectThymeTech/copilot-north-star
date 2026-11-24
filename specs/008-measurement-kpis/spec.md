# Feature Specification: Measurement and KPIs

**Feature Branch**: `008-measurement-kpis`

**Created**: 2026-11-23

**Status**: Draft

**Input**: User description: "In this spec I want you to focus on the Measurement and KPIs (09-measurement-and-kpis) aspect of implementing Microsoft 365 Copilot and Cowork within the organization. Also cover other platforms like Agent 365 or Purview if they are key for this. Document best practices, strategies, and considerations for establishing and managing measurement and KPIs for Microsoft 365 Copilot and Cowork within an organization. You are also allowed to completely rewrite the `docs\09-measurement-and-kpis\index.md` and redesign all diagrams in this section and even change the design or get additional icons. Consider all other later sections after this one to only contain placeholder content, with the understanding that they will be expanded and refined in subsequent specifications. You can also redesign all existing diagrams in this section to better reflect the governance operating model and its components. Align to the design from previous sections. Consider the 900 word limit to be aspirational to ensure concise and focused documentation of the governance operating model. If you go beyond this limit, ensure that the additional content adds significant value and clarity to the governance framework being described."

## Context

The North Star documentation already has a foundation page for measurement in the folder `docs/09-measurement-kpis`. The description calls it `09-measurement-and-kpis`; the existing folder name is kept so that links and registers stay stable. The foundation page has:

- eight KPI dimensions: adoption, business value, quality, security and compliance, reliability, cost, reuse, and governance;
- a KPI catalog of 16 ids, one leading and one outcome per dimension (ADO-L to GOV-O), each with a short definition, data source, cadence, and coverage gap;
- five recommendations;
- two diagrams: D-09-01, a generic measurement framework and review cadence, and D-09-02, a product-specific view of measurement sources in the older style (`measurement-sources.drawio.svg`).

The description's mention of the "governance operating model" is read as the measurement model of this section.

Sections 03 to 08 are complete, and section 10 is a placeholder. They already use the KPI ids and point here for definitions and thresholds:

- sections 03 to 08 each produce measures for named KPI ids (for example the cost review in 03, the governance KPI measures in 04, the adoption signals in 07, and the integration operating signals in 08);
- feature 007 extended REL-L, REL-O, and COS-O with integration measures;
- the section 10 stage table names KPI ids per stage and asks for numeric exit thresholds recorded with the baseline at stage entry;
- section 07 is the single home of the adoption reporting privacy default (group-level reporting, minimum group size, report name concealment).

Several deferred entries point to section 09:

| From | Deferred entries |
|---|---|
| 03 | automated showback exports through the Copilot Cost Management API (beta); a unit economics workbook on that API; an automated pipeline from that API to a finance data store |
| 07 | KPI definitions, baselines, and value reporting for adoption; value reporting per wave against baseline; value reporting behind progress reports; value baselines and targets per scenario; support volume and resolution KPI definitions; training completion targets and KPI baselines |
| 08 | integration KPI dashboards; integration service-level dashboards; integration usage dashboards; network readiness KPIs; workflow value baselines and KPIs |
| 09 | numeric KPI thresholds and baselines per use case; Power BI and Insights Analyst report templates |
| 10 | numeric thresholds per KPI and use-case tier |

This feature turns section 09 into the single home for **how** the organization measures Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork:

- KPI definitions and selection;
- baselines and business value measurement;
- targets, thresholds, reviews, and corrective action;
- measurement data sources and the reporting foundation;
- privacy and trust in measurement;
- reporting views per audience.

Microsoft Viva Insights (the Copilot Dashboard and Copilot analytics), the Microsoft 365 admin center (usage reports, Adoption Score, cost management), Microsoft Agent 365 (agent and tool registries, agent activity), Microsoft Purview (audit, data security posture, communication compliance), and Azure Cost Management are covered where they supply measurement data. Copilot Studio remains out of scope.

## Clarifications

### Session 2026-11-23

- Q: Should the default thresholds change by maturity stage, by risk tier, or both? → A: By maturity stage for all KPIs, plus risk-tier variants only for control KPIs (security and compliance, reliability, governance).
- Q: What should be the default way to compare results in a value study? → A: Staggered waves: groups in later waves are the comparison group for earlier waves, combined with before and after in each group; plain before and after only where no later wave exists, labeled directional.
- Q: Should the consolidated measurement data store hold data about individual users, or only group-level data? → A: Group-level only; per-user data stays in the Microsoft tools for the section 03 license review. (Refined 2026-11-23: short-lived row-level extracts are aggregated and then deleted in the restricted load step; see FR-018.)
- Q: Who should own each KPI and the combined scorecard? → A: One owner per dimension, using the glossary role that matches the dimension's home section; the program lead owns the combined scorecard; business owners supply value data for their scenarios and workflows.
- Q: How long should measurement data be kept? → A: Aggregated KPI history 3 years; raw survey and time-study responses deleted 90 days after the measurement window closes.
- Q: Which KPI results should stop a maturity stage gate from passing? → A: A control KPI (security and compliance, reliability, governance) in the act status holds the gate automatically; any other KPI the stage names that is in act goes to the AI council, which may advance with a recorded rationale and a corrective action.
- Q: When should a KPI show "watch" rather than "on track" or "act"? → A: Watch is within a tolerance band set per KPI (default 10% of the threshold); act is beyond the band, or two watch readings in a row.
- Q: How many people must a group have before a value comparison counts as measured rather than only indicative? → A: 30 or more per group is reported as measured; 10 to 29 as directional; fewer than 10 is not reported and is merged with another group.
- Q: Which survey should be the default source for user sentiment and self-reported time savings? → A: Microsoft's Copilot impact questions as the standard set, run in Viva Pulse where licensed, otherwise in the organization's survey tool (the organization's choice).
- Q: Should Microsoft's peer benchmarks, which compare your adoption with similar organizations in the Copilot Dashboard, be used to set adoption targets? → A: Context only: benchmarks appear in the program and executive views, labeled with their license requirement; adoption targets stay relative to the organization's own baseline.
- Q: When the Microsoft 365 admin center usage report and the Copilot Dashboard in Viva Insights show different numbers for "active users", which one should count? → A: Split by purpose: the admin center usage report is the source of record for tenant totals, license use, and cost KPIs; the Copilot Dashboard for adoption by group, role, and wave; each KPI names its source. (Refined 2026-11-23: in the admin center, the usage reports count for tenant totals and license use, and cost management counts for cost KPIs.)
- Q: Should agents (declarative agents, custom-engine agents, and Cowork plugins) get their own KPI ids, or be measured inside the existing eight dimensions? → A: Inside the existing dimensions (for example agent use in ADO, agents reused in REU, ownerless agents in GOV, credits per agent in COS), plus an agent breakdown in the reporting views.
- Q: How often should the KPI scorecard be reviewed at each maturity stage? → A: Weekly operational reviews during the controlled pilot and each wave's support period, monthly otherwise; a monthly program review from the controlled pilot on; a quarterly steering review at every stage for gate decisions.
- Q: Where should the cost-per-hour figure come from when the optional value-to-cost calculation turns saved time into money? → A: The finance partner supplies a fully loaded average cost per hour per role family, reviewed every year.
- Q: What should employees be told about how Copilot use is measured? → A: A measurement notice before collection starts (what is measured, why, who sees what, how long it is kept), plus an organization-level results summary for all employees every quarter.
- Q: Should there be any exception to the rule that Copilot and Cowork data is never used to evaluate individual employees? → A: No exceptions for performance evaluation or ranking; per-user data is used only for the section 03 license review and section 05 security incident investigations, under their own controls.
- Q: Once a control KPI in "act" holds a stage gate, can anyone release the gate before the KPI recovers? → A: Only through a time-limited section 04 exception, approved by the security and compliance reviewer and the AI council, with an expiry date and a corrective action.
- Q: At which maturity stage should the consolidated measurement data store replace manually combined reports? → A: At Production; the store is part of the Production stage's work and runs before Scale.
- Q: Over what period should a value study measure the baseline and the outcome? → A: Baseline over the 4 weeks before go-live; outcome over weeks 9 to 12 after go-live; the comparison wave goes live only after that window.
- Q: Which roles should own the three dimensions the spec doesn't yet assign: business value, quality, and reuse? → A: Business value: program lead, with business owners supplying data for their scenarios; quality and reuse: platform owner.
- Q: Who should approve changes to KPI definitions and default thresholds once the catalog is in use? → A: The program lead approves editorial changes and source updates; a change to a KPI's calculation, a gate threshold, or the gate hold rule needs AI council approval and a decision log entry, and takes effect at the next stage entry or quarterly steering review.
- Q: Who should own and run the consolidated measurement data store, including who grants access to it? → A: The platform owner operates the store and grants access according to each reporting view's access level; the program lead decides what data it holds; access is reviewed quarterly under the section 04 access reviews.
- Q: When should a scenario's value baseline be measured again? → A: When the process, system, or team changes materially, and at least every 12 months while the scenario is still reported; value is reported against the newest baseline, and the original is kept for the long-term trend.
- Q: How should the scorecard show a KPI whose data is missing or too late for a review? → A: A separate "no data" status with the owner's reason; two reviews in a row without data count as act; at a stage gate, a named KPI without data goes to the AI council, and a control KPI without data holds the gate.
- Q: Who should check a value-to-cost result before it is shared with the AI council or executives? → A: The finance partner confirms the cost rate and calculation, and the program lead confirms the evidence meets the sample and comparison rules, before the result goes to the steering review.
- Q: Microsoft records no "completed task", so how should COS-O measure cost per task? → A: Monthly, credits per Cowork task (Cowork credits from cost management divided by Cowork tasks from the admin center Cowork report, labeled as conversation threads, not completed work); credits per successful task (section 03: completed and accepted) is measured in value studies and the section 03 sampled review, where the system of record or the reviewer confirms completion.
- Q: The Copilot Dashboard has no Cowork metrics, so which source counts for Cowork adoption by group? → A: The admin center Cowork report for Cowork tenant totals; the Consumption Dashboard in Viva Insights for Cowork adoption by group, role, and wave.
- Q: What role should Microsoft Purview audit play in measurement? → A: Control KPIs from group-level counts in Purview reports and section 05 investigations, plus a monthly agent and plugin usage breakdown aggregated from audit records at load, with the raw export deleted after aggregation; audit isn't the source of record for adoption or value. (Refined 2026-11-23: the raw export follows the restricted load step deletion rule, at the latest 7 days after extraction; see FR-018.)
- Q: How should sources with short history be kept before the consolidated store exists? → A: Before Production, every reading is recorded in the scorecard with source, date, window, and status; that record is the evidence of record and is loaded into the store as history at Production. From Production, the store takes a monthly snapshot of each source with less than 13 months of history, and a weekly snapshot of sources with 30 days or less. Organizations are advised to start these snapshots for Agent 365 and data security posture at the controlled pilot if time permits.
- Q: How does the sample rule apply to the Viva Insights Copilot Business Impact report? → A: The 30 and 10 rule stays the default; the report is used only when its own minimum of 65 Copilot and 65 non-Copilot users is met, and its results are labeled directional, because Microsoft doesn't test the differences for significance and the comparison is observational.
- Q: How should row-level exports from Viva Insights and the Consumption Dashboard reach the group-level store? → A: One restricted load step, run by the platform owner, handles every row-level extract (Purview audit, Viva Insights queries, the Consumption Dashboard export): it aggregates to groups at or above the minimum group size and deletes the raw extract after aggregation. Per-user admin center exports (the usage report user table, the Cowork CSV, the Copilot Dashboard export) are never loaded; cost uses the Cost Management API group and service records. (Refined 2026-11-23: the aggregation threshold is the section 07 minimum, raw extracts are deleted at the latest 7 days after extraction, and the per-user Cowork CSV is now loaded through the drop zone for Cowork tasks (by group only where identifiable reports are approved); see FR-018.)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Select and define the KPIs (Priority: P1)

Program leads, business owners, and platform owners need one catalog that defines every KPI precisely enough to produce it the same way each time:

- what it measures and how it is calculated;
- whether it is a leading indicator or an outcome measure;
- where the data comes from, with status and license;
- who owns it and how often it is reviewed;
- what it can't show (coverage gaps);
- which maturity stages and sections use it.

They also need a method to choose a small KPI set for a pilot, a wave, or a stage.

**Why this priority**: Every other measurement decision (baseline, threshold, report) depends on a stable KPI definition, and sections 03 to 08 and 10 already reference the ids.

**Independent Test**: For a controlled pilot in two business units, a reader selects at least one leading and one outcome KPI per dimension and states for each the calculation, data source, owner, and cadence, using only the KPI guidance.

**Acceptance Scenarios**:

1. **Given** a KPI id referenced in sections 03 to 08 or 10, **When** a reader looks it up, **Then** the catalog gives its calculation, type, data source with status, owner, cadence, coverage gap, and the pages that produce it.
2. **Given** a pilot or wave, **When** the program lead applies the selection method, **Then** the guidance yields a minimum KPI set per dimension and stage without adding unneeded measures.
3. **Given** a measure that two Microsoft reports define differently (for example "active user"), **When** a reader uses it, **Then** the guidance names the source of record and explains the difference.

---

### User Story 2 - Baseline and measure business value (Priority: P1)

Business owners and program leads need a method to show whether Copilot and Cowork change business outcomes, not just usage:

- choose the scenarios and workflows to measure;
- record a baseline before a wave or workflow goes live;
- pick a comparison approach;
- collect value data from surveys, Microsoft reports, and business systems;
- state what each value signal can and can't prove;
- report value per scenario, workflow, and wave, and relate it to cost.

**Why this priority**: Leadership decisions on scaling, licenses, and credits depend on credible value evidence; usage alone doesn't justify investment, and several sections deferred value reporting here.

**Independent Test**: For one scenario (for example a customer briefing) and one workflow (for example supplier onboarding), a reader defines the baseline, comparison approach, data sources, measurement window, and the value report for the wave.

**Acceptance Scenarios**:

1. **Given** a scenario before its wave starts, **When** the business owner applies the method, **Then** the guidance yields a baseline with metric, unit, data source, sample, and date.
2. **Given** a value signal from a Microsoft report (for example assisted hours), **When** it is reported, **Then** the guidance labels it with its status and what it can't prove, and combines it with business-system or survey evidence.
3. **Given** a closed wave, **When** value is reported, **Then** the report compares outcomes against the baseline per scenario and relates value to the cost measures from section 03.

---

### User Story 3 - Set targets, review results, and act (Priority: P2)

The AI council, the program lead, and KPI owners need targets and thresholds that turn readings into decisions:

- a status rule per KPI (on track, watch, act);
- thresholds per maturity stage, with risk-tier variants for control KPIs;
- a review cadence that fits the section 04 forums;
- a corrective action path for each dimension;
- evidence for the section 10 stage gates.

**Why this priority**: Without thresholds and owners, scorecards don't lead to action, and the section 10 gates have no numbers to test against.

**Independent Test**: Given a KPI reading that misses its threshold, a reader determines the status, owner, review forum, corrective action, and whether it holds a stage gate.

**Acceptance Scenarios**:

1. **Given** a KPI with a reading, **When** it is compared with its threshold, **Then** the guidance yields one status and the action that follows.
2. **Given** a stage gate in section 10, **When** the program lead assembles the evidence pack, **Then** each named KPI has a threshold, the baseline recorded at stage entry, and the current reading, while section 10 stays the single home of the gate criteria.
3. **Given** a KPI in the act status, **When** it reaches its review forum, **Then** the guidance names the decision owner per section 04 decision rights and the corrective action page in sections 03 to 08.

---

### User Story 4 - Build the measurement data foundation (Priority: P2)

Platform owners and cost owners need to know which data sources exist, what each needs, and how they come together:

- each Microsoft source with its data, status, license, minimum group size, latency, retention, and least-privilege access role;
- the export options for each source (in-product reports, APIs, downloads);
- how sources combine into one scorecard;
- report templates (for example Power BI and Viva Insights Analyst templates);
- the cost data pipeline from the Copilot Cost Management API (beta) to a finance data store.

**Why this priority**: No single Microsoft report covers all dimensions; the foundation decides what can be measured, by whom, and how soon.

**Independent Test**: For every KPI in the pilot set, a reader names the data source, the access role needed, the data latency, and the export option.

**Acceptance Scenarios**:

1. **Given** a KPI, **When** the platform owner prepares its data, **Then** the guidance names the source, license, access role, latency, and retention, with status.
2. **Given** several sources for one scorecard, **When** they are combined, **Then** the guidance describes the reference data flow, names which choices are the organization's, and keeps access least-privilege.
3. **Given** a source in beta or preview (for example the Copilot Cost Management API), **When** it is used, **Then** the guidance labels it and names a generally available fallback.

---

### User Story 5 - Protect privacy and trust in measurement (Priority: P2)

Security and compliance reviewers and program leads need measurement that employees can trust:

- group-level reporting by default, with a minimum group size;
- no use of Copilot data for individual performance evaluation;
- clear rules for survey and time-study data;
- a measurement notice and a quarterly organization-level results summary for employees;
- works council and employee representative involvement where required;
- access, retention, and purpose limits for measurement data.

**Why this priority**: Measurement that feels like surveillance damages adoption and can breach privacy law; section 07 set the adoption reporting default, and the same trust must hold for value, security, and cost reporting.

**Independent Test**: For a value study that collects time-savings data from a team of 12 people, a reader states the reporting level, notice and voluntary participation, access, retention, and whether a works council review is needed.

**Acceptance Scenarios**:

1. **Given** any KPI report, **When** it is shared beyond its owner, **Then** the guidance applies the section 07 reporting privacy default and states any stricter rule for that KPI.
2. **Given** a request to rank or evaluate individuals by Copilot use, **When** it is assessed, **Then** the guidance rejects it without exception and names the only permitted per-user uses (section 03 license review, section 05 security incident investigations).
3. **Given** a group below the minimum size, **When** results are reported, **Then** the guidance merges or suppresses the group.

---

### User Story 6 - Report to each audience (Priority: P3)

Executives, the AI council, business owners, cost owners, security and compliance reviewers, and operations and support need reporting views that answer their questions without exposing more data than needed:

- an executive and steering scorecard;
- a program view for waves and adoption;
- a value view per business owner;
- a cost view (licenses, credits, metered integration consumption);
- a security and compliance view;
- an operations view (support volume and resolution, integration service levels and usage, network readiness).

**Why this priority**: Reporting views make the earlier stories visible, but they depend on definitions, baselines, thresholds, and data.

**Independent Test**: For each of the six audiences, a reader names the view's KPIs, sources, cadence, and who may access it.

**Acceptance Scenarios**:

1. **Given** an audience, **When** a reader looks up its view, **Then** the guidance lists the KPIs, sources, cadence, owner, and access level.
2. **Given** a view that needs per-user data, **When** it is designed, **Then** the guidance restricts it to the roles the privacy rules allow.

### Edge Cases

- A tenant is below the license count that a Copilot Dashboard feature needs (for example benchmarks or agent insights): the guidance names the fallback source or marks the KPI as not yet measurable.
- A group is below the minimum group size: it is merged with a neighboring group or reported as suppressed.
- Two sources disagree on a measure (for example active users in the admin center versus the Copilot Dashboard): the source of record for that purpose decides (FR-009), and the difference is explained.
- A report or measure is preview, Frontier, or changes definition: the KPI keeps its definition, the source is labeled with status and date, and a generally available fallback is named where one exists.
- Cost data arrives with a delay or the Cost Management API is beta: reviews use the documented latency, and beta automation has a manual fallback.
- A scenario is already live without a baseline: the guidance gives a retrospective baseline option with its limits, or a comparison group.
- A pilot group is too small for a meaningful comparison: results from 10 to 29 people are labeled directional, and groups under 10 aren't reported (FR-010).
- Usage rises without value (for example high prompt counts with no outcome change): leading and outcome KPIs are read together, and the guidance flags vanity measures.
- Seasonal or organizational changes distort a comparison: the guidance states how to note and adjust for them.
- Self-reported time savings are inflated: survey results are labeled self-reported and combined with business-system data.
- A works council or privacy assessment blocks a data source: the KPI uses an aggregate or alternative source, or stays unmeasured with the reason recorded.
- Cowork, agents, or Copilot Chat lack a Microsoft report for a measure (for example no department view for Cowork): the coverage gap is stated and an owner-supplied measure is named.
- Users sit in several geographies: measurement data location follows the residency guidance in sections 05 and 08.
- Government and sovereign clouds: availability differences are labeled as caveats.

## Requirements *(mandatory)*

### Functional Requirements

**Scope, structure, and conventions**

- **FR-001**: The guidance MUST deepen the existing section folder `docs/09-measurement-kpis` by adding pages inside it and linking them from the section page. Changes to other sections are limited to:
  - resolved or re-pointed deferred entries (FR-023);
  - links from pages in sections 03 to 08 that produce a KPI to its definition;
  - minimal factual corrections recorded in the decision log, without restructuring.

  Sections 10 and 11 remain placeholders; section 10 stays the single home of gate criteria.
- **FR-002**: The section overview page `docs/09-measurement-kpis/index.md` MAY be completely rewritten. It MUST remain a stand-alone overview that follows the section-page contract, route readers to every new page through a reading path that states the question each page answers, and keep or re-point the existing deferred entries.
- **FR-003**: All diagrams in section 09 (currently D-09-01 generic and D-09-02 product-specific `measurement-sources.drawio.svg`) MAY be redesigned or replaced. Product-specific diagrams MUST use the reference-architecture style of sections 03 to 08: white canvas, titled boundary boxes, official icons with product names, and numbered steps explained in a Steps list. Replaced or renumbered diagram ids MUST be updated everywhere they are referenced.
- **FR-004**: Every page in section 09 MUST carry both a generic and a product-specific diagram and follow the foundation conventions: summary; purpose and audience; key considerations; concise recommendations; security, governance, and measurement implications; known limitations with status and verification date; deferred detail; related sections; Microsoft Learn references.
- **FR-005**: Additional official Microsoft icon sets MAY be obtained. Every set MUST come from an official Microsoft source, be recorded in the source register, be used unmodified, and never be committed. Where no official icon exists, the existing fallback rule applies. Copilot Studio icons MUST NOT be used.
- **FR-006**: Pages SHOULD stay within about 400 to 900 words outside diagrams and references; the limit is aspirational. A page, including an edited page in another section, MAY exceed 900 words when the additional content adds significant value; it then records a one-sentence `length-justification`.

**KPI catalog (US1)**

- **FR-007**: The guidance MUST give a KPI catalog that is the single home of KPI definitions. Each KPI MUST state:
  - id, dimension, and type (leading or outcome);
  - the measured concept and calculation (numerator, denominator, unit, and period where applicable);
  - the data source of record and any secondary sources, each with status and license;
  - the owner and review cadence. Ownership (North Star default, adjustable): one owner per dimension, using the glossary role that matches the dimension's home section (cost owner for cost; security and compliance reviewer for security and compliance; platform owner for reliability, governance, quality, and reuse; program lead for adoption and business value); business owners supply value data for their scenarios and workflows; the program lead owns the combined scorecard;
  - the coverage gap and the owner-supplied evidence that fills it;
  - the stages (section 10) and producing pages (sections 03 to 08) that use it.

  Change control (North Star default, adjustable): the program lead approves editorial changes and source updates; a change to a KPI's calculation, a gate threshold, or the gate hold rule needs AI council approval and a decision log entry, and takes effect at the next stage entry or quarterly steering review.
- **FR-008**: The existing eight dimensions and 16 KPI ids MUST be kept with their meaning, including the integration extensions from feature 007. New measures MUST be added to an existing id where they fit its concept; a new id MAY be added only for a concept no existing id covers, recorded in the decision log. The measures deferred to section 09 MUST be defined: support volume and resolution, training completion, network readiness, integration service levels and usage, and workflow value. Agents (declarative agents, custom-engine agents, and Cowork plugins) are measured inside the existing dimensions, for example agent use in ADO, agents reused in REU, ownerless agents in GOV, and credits per agent in COS; they get no separate dimension. Cost per task (decided 2026-11-23): the monthly COS-O measure is credits per Cowork task, labeled as conversation threads, not completed work. Before Production it divides Cowork credits from cost management by Cowork tasks from the admin center Cowork report over the same period (the calendar month where the report offers it, otherwise the report's rolling window and the same days of cost data, recorded with the reading; Learn documents only a 28-day default, implementation note 2026-11-24); from Production the task count is summed from the monthly per-user Cowork CSV in the restricted load step, and cost management stays the cost source (analysis decision 2026-11-23). From Production, COS-O also reports credits per Cowork session by group from the Viva Insights custom consumption query (credits and sessions per person, service, and day from one source), labeled sessions, the billable unit, not tasks, for cost owner and operations analysis (analysis decision 2026-11-23); credits per successful task (section 03) is measured in value studies and the section 03 sampled review, where completion is confirmed.
- **FR-009**: The guidance MUST give a KPI selection method: a minimum set per stage and wave (at least one leading and one outcome KPI per dimension in use), rules against vanity measures (usage without an outcome), and a source-of-record rule where Microsoft reports define the same measure differently. Source of record (North Star default, adjustable): in the Microsoft 365 admin center, the usage reports count for tenant totals and license use, and cost management counts for cost KPIs (analysis decision 2026-11-23); the Copilot Dashboard in Viva Insights counts for adoption by group, role, and wave; for Cowork, which the Copilot Dashboard doesn't cover, the admin center Cowork report counts for tenant totals and the Consumption Dashboard in Viva Insights for adoption by group, role, and wave (decided 2026-11-23); each KPI names its source of record. One named exception (analysis decision 2026-11-23): from Production, credits per Cowork session uses the Viva Insights custom consumption query, because no other source gives credits and sessions by group; budget variance, showback, and credits per Cowork task stay on cost management. A measure has one source of record per stage, with a named fallback.

**Business value (US2)**

- **FR-010**: The guidance MUST give a value measurement method for scenarios (section 07) and workflows (section 08): baseline before go-live (metric, unit, data source, sample, date), comparison approach, measurement window, and sample size. Sample rule (North Star default, adjustable): 30 or more people per group is reported as measured; 10 to 29 as directional; fewer than 10 is not reported and is merged with another group, in line with the section 07 minimum group size. The Viva Insights Copilot Business Impact report is used only when its own minimum of 65 Copilot and 65 non-Copilot users is met, and its results are labeled directional (decided 2026-11-23). Comparison default (North Star default, adjustable): staggered waves, in which groups in later waves are the comparison group for earlier waves, combined with before and after in each group; plain before and after is used only where no later wave exists and is labeled directional. Measurement window (North Star default, adjustable): the baseline covers the 4 weeks before go-live and the outcome covers weeks 9 to 12 after go-live; the comparison wave goes live only after that window, a wave-planning constraint that section 07 links to rather than restates. Re-baselining (North Star default, adjustable): the baseline is measured again when the process, system, or team changes materially, and at least every 12 months while the scenario is still reported; value is reported against the newest baseline, and the original is kept for the long-term trend.
- **FR-011**: The guidance MUST classify value signals by strength and state what each can and can't prove: business-system outcome data, time and quality studies, surveys, and Microsoft-estimated signals (for example assisted hours), each with status. Survey default (North Star default, adjustable): Microsoft's Copilot impact questions are the standard question set, run in Viva Pulse where licensed, otherwise in the organization's survey tool (the organization's choice), so results stay comparable across waves. Value-to-cost (decided 2026-11-23): default value reporting stays with operational outcomes and the section 03 unit economics. The guidance also gives an optional, conservative value-to-cost calculation for business owners. It counts only time savings backed by business-system or study evidence, states whether savings are capacity or cash, and uses group-level data only. Its cost rate is a fully loaded average cost per hour per role family, supplied by the finance partner and reviewed every year; no individual pay data is used. Before a result reaches the steering review, the finance partner confirms the cost rate and calculation, and the program lead confirms the evidence meets the sample and comparison rules.
- **FR-012**: The guidance MUST define value reporting per scenario, workflow, and wave against the baseline, relate value to the section 03 cost and unit economics measures without restating them, and resolve the deferred value reporting entries from sections 07 and 08.

**Targets, reviews, and action (US3)**

- **FR-013**: The guidance MUST define a status rule for every KPI and thresholds that resolve the deferred "numeric thresholds per KPI and use-case tier" (09, 10). Thresholds are set per maturity stage (section 10) for every KPI; control KPIs (security and compliance, reliability, governance) also vary by the section 04 risk tiers (Low, Medium, High). Threshold approach (North Star default, adjustable; decided 2026-11-23): control and hygiene measures get default numeric thresholds, for example in the security and compliance, governance, reliability, and quality dimensions, and cost hygiene measures such as unassigned licenses and license utilization, for which license reclamation in section 03 is the corrective action (analysis decision 2026-11-23). Outcome-driven measures (adoption, business value, reuse, and unit cost) get baseline-relative targets that the business owner sets at stage entry and records with the baseline. Microsoft's peer benchmarks are context only, never the target. Status rule (North Star default, adjustable): on track meets the threshold; watch is within a tolerance band set per KPI (default 10% of the threshold; zero for pass-or-fail controls); act is beyond the band, or two watch readings in a row. Missing data: a KPI without a timely reading shows "no data" with the owner's reason; two reviews in a row without data count as act.
- **FR-014**: The guidance MUST define the measurement review cadence and map each review to the section 04 forums and decision rights without restating them; the AI council decides stage gates per section 10. Cadence (North Star default, adjustable): weekly operational reviews during the controlled pilot and each wave's support period, monthly otherwise; a monthly program review from the controlled pilot on; a quarterly steering review at every stage for gate decisions.
- **FR-015**: The guidance MUST give a corrective action path per dimension: the trigger (act status), the decision owner, and the page in sections 03 to 08 that holds the action, so that readings lead to decisions.
- **FR-016**: The guidance MUST explain how to produce the KPI part of a section 10 evidence pack (KPI extract against thresholds with the stage-entry baseline), linking section 10 rather than restating gate criteria. Gate hold rule (North Star default, adjustable): a control KPI (security and compliance, reliability, governance) in the act status holds the gate automatically, and the hold is released before recovery only through a time-limited section 04 exception approved by the security and compliance reviewer and the AI council, with an expiry date and a corrective action; any other KPI the stage names that is in act goes to the AI council, which may advance with a recorded rationale and a corrective action. At a gate, a named KPI with no data goes to the AI council, and a control KPI with no data holds the gate under the same release rule. This defines the "material KPI breach" that section 10 refers to.

**Measurement data foundation (US4)**

- **FR-017**: The guidance MUST give a data source catalog for Microsoft measurement sources, each with the data it provides, status, license requirement, minimum group size, data latency, retention or history, least-privilege access role, and export options. At least: Microsoft 365 admin center usage reports (Copilot, Copilot Chat, Cowork, agents), Adoption Score, the Copilot Dashboard and Copilot analytics in Viva Insights, Viva Pulse, Microsoft 365 admin center cost management and the Consumption Dashboard, the Copilot Cost Management API (beta), Azure Cost Management, the Microsoft Agent 365 registries and agent activity, Microsoft Purview audit, data security posture, and communication compliance, and the integration telemetry from section 08.
- **FR-018**: The guidance MUST describe how sources combine into one scorecard. Staged default (North Star default, adjustable; decided 2026-11-23): in the Foundation and Controlled pilot stages, in-product Microsoft reports are combined manually into the scorecard. From the Production stage on (built during Production and running before Scale), a consolidated measurement data store collects exports from the sources and feeds the report templates and the cost pipeline (FR-019); the store's technology is the organization's choice. Store ownership (North Star default, adjustable): the platform owner operates the store and grants access according to each reporting view's access level; the program lead decides what data it holds; access is reviewed quarterly under the section 04 access reviews. The consolidated store holds group-level data only; per-user data stays in the Microsoft tools for the section 03 license review, except short-lived row-level extracts in the restricted landing area, which the restricted load step aggregates and then deletes; neither the store nor any view holds per-user data (analysis decision 2026-11-23). In both stages, access stays least-privilege, and beta sources have a generally available or manual fallback. Short history (decided 2026-11-23): before Production, each reading is recorded in the scorecard with source, date, window, and status; that record is the evidence of record and is loaded into the store as history at Production. From Production, the store takes a monthly snapshot of each source with less than 13 months of history, and a weekly snapshot of sources with 30 days or less; where time permits, organizations start these snapshots for Agent 365 and data security posture at the controlled pilot. Row-level extracts (decided 2026-11-23): one restricted load step, run by the platform owner, handles every row-level extract (Purview audit, FR-022; Viva Insights queries, including the custom consumption query; the per-user Cowork CSV; the Consumption Dashboard export as a manual fallback where the consumption query isn't available) (analysis decision 2026-11-23 for the consumption query and the Cowork CSV); it aggregates to groups at or above the section 07 minimum group size (the source's own threshold or 10 people, whichever is higher; agents with fewer than 10 distinct users in a month are merged into "other agents") and deletes the raw extract right after a successful aggregation and at the latest 7 days after extraction (a failed aggregation is repeated with a new pull; every deletion is logged), so no per-user data reaches the store (analysis decision 2026-11-23). Per-user admin center exports (the Copilot usage report user table, the Copilot Dashboard export) are never loaded; the per-user Cowork CSV is the only admin center export that is loaded, monthly through the drop zone and aggregated in the restricted load step, to give Cowork tasks, by group only where the section 07 privacy assessment has approved identifiable reports, because concealed IDs can't be matched to groups; otherwise the CSV is summed for tenant totals only (analysis decision 2026-11-23); cost data uses the Cost Management API group and service records. Reports without an API (analysis decision 2026-11-23): Microsoft offers no API, including beta, for the Copilot Chat, Cowork, and Agents usage reports; Cowork active users, credits, sessions, and retained users by group come from the custom consumption query (auto-refresh to Azure Data Lake into the drop zone; active and retained users are derived from billable sessions, labeled "users with at least one billable Cowork session" and retention over 7-day periods, and the program lead reconciles the tenant total monthly with the Consumption Dashboard or Cowork report; a gap above the 10% tolerance band is noted in the scorecard, and the dashboard value counts for the KPI (analysis decision 2026-11-23)), agent use and Copilot Chat use from the monthly audit query aggregate, and the unlicensed Copilot Chat share and the Agents usage report totals are recorded monthly as tenant-level readings; if Viva Insights can export its Cowork task metric, Cowork tasks move to that automated path; section 11 tracks new APIs. Identities (analysis decision 2026-11-23): each automated pull (cost, usage reports, audit) runs under its own managed identity with least-privilege application permissions and recorded admin consent, as a section 08 automation workflow with an integration record; a separate load-step identity is the only identity with access to the restricted landing area; the Insights Analyst and Audit Reader roles go to named members of the platform owner's team; the all-services audit query permission is recorded as a section 04 exception, renewed each quarter, until a Copilot-scoped permission exists. Drop zone (analysis decision 2026-11-23): manual and delegated extracts enter the restricted landing area only through a write-only drop zone, in which named role holders can add files but can't read or list them; the Fabric dataflow writes there directly where the landing area is a supported Dataflow Gen2 destination (for example a Fabric lakehouse), otherwise a Fabric copy job moves the data into the drop zone; the custom consumption query's Azure Data Lake delivery is checked on Learn at authoring, with the dataflow and copy-job path as the alternative (analysis decision 2026-11-23); manual CSVs (the Cowork CSV, the Consumption Dashboard export) are downloaded only on a managed device, uploaded right away, and the local copy is deleted; every upload is logged; the load-step identity reads the drop zone and looks up group attributes (department or organization) in Microsoft Entra ID at load time through Microsoft Graph, with the application permission `User.Read.All` recorded with its admin consent; no mapping table is kept, lookup results are discarded with the raw extract, Viva Insights extracts use their own HR attributes, and the organizational data file is never copied into the landing area (analysis decision 2026-11-23). Automation classification (analysis decision 2026-11-23): every measurement pull and the restricted load step are High tier (app-only access to audit and per-user data) with a Medium service level (recovery within 1 business day; a missed run is repeated and shows as "no data"); the platform owner owns their integration records and the audit permission exception, which the security and compliance reviewer and the AI council approve under section 04. Data protection (analysis decision 2026-11-23): the restricted landing area carries the highest confidential label of the section 05 labeling baseline, is encrypted, and is reachable only by the load-step identity; the store and the report views are labeled Confidential, and reports inherit the store label; access to all three is logged and reviewed in the quarterly access review; the label applies where the technology supports Microsoft Purview sensitivity labels (for example Fabric and Power BI items); otherwise the classification is recorded as a resource tag or Purview Data Map classification and the same controls apply (encryption, named-identity access, access logging, quarterly review); reports always carry the label; label support is checked on Learn at authoring (analysis decision 2026-11-23). Audit data for the store is queried monthly against the 180-day audit retention, not through the 7-day Management Activity API (analysis decision 2026-11-23).
- **FR-019**: The guidance MUST resolve the deferred report template and cost automation entries at reference level: Power BI and Viva Insights Analyst report templates (09; because they import one de-identified row per person, they are used only by the named Insights Analysts in a restricted Power BI workspace with the landing area's label and access logging, never shared or published; refreshed data replaces old data, template files outside the workspace are deleted, and results reach others only as group-level numbers through the restricted load step and the store; analysis decision 2026-11-23), and the Copilot Cost Management API showback export, unit economics workbook, and finance data store pipeline (03), with status, and without customer-specific values.

**Privacy and trust (US5)**

- **FR-020**: The guidance MUST apply the section 07 reporting privacy default (group-level reporting, minimum group size, report name concealment) to every KPI report by linking it, not restating it, and add the rules section 07 doesn't cover:
  - Copilot and Cowork data is never used to evaluate or rank individual employees, with no exceptions; per-user data is used only for the section 03 license review and section 05 security incident investigations, under their own controls; aggregating row-level extracts into group-level counts in the restricted load step (FR-018) produces no per-user output;
  - survey and time-study participation is voluntary, announced in the measurement notice, and reported at group level; the legal basis, including any consent requirement, is decided by the section 05 privacy assessment (analysis decision 2026-11-23);
  - measurement data has a named purpose and access limited to the roles that need it; the consolidated measurement data store (FR-018) holds group-level data only;
  - retention (North Star default, adjustable): aggregated KPI history is kept 3 years; raw survey and time-study responses are deleted 90 days after the measurement window closes; raw row-level extracts follow the deletion rule of the restricted load step (FR-018, whose home is the data foundation page; analysis decision 2026-11-23);
  - works council or employee representative consultation is planned where required (section 05);
  - transparency (North Star default, adjustable): employees get a measurement notice before collection starts (what is measured, why, who sees what, how long it is kept) and an organization-level results summary every quarter, through the section 07 communication channels.

**Reporting views (US6)**

- **FR-021**: The guidance MUST define reporting views for six audiences: executive and steering, program, business owner value, cost, security and compliance, and operations. Each view names its KPIs, sources, cadence, owner, and access level. Views break measures down by agent where the source supports it. The program and executive views show Microsoft's peer benchmarks as context, labeled with their license requirement. The operations view resolves the deferred integration dashboards, integration service-level dashboards, integration usage dashboards, network readiness KPIs, and support volume and resolution KPIs (07, 08).

**Platforms**

- **FR-022**: The guidance MUST explain how Microsoft Agent 365 and Microsoft Purview contribute to measurement without restating their configuration from sections 04 to 06: for Agent 365, agent and tool inventory, ownership, and agent activity; for Purview, data security posture, communication compliance, and audit signals, with their licensing (linking section 03) and status. Audit role (decided 2026-11-23): Purview supplies control KPIs as group-level counts from its reports and supports section 05 investigations; a monthly agent and plugin usage breakdown is also aggregated from audit records at load, with the raw export deleted under the restricted load step rule (FR-018, analysis decision 2026-11-23); audit isn't the source of record for adoption or value.

**Cross-section integration**

- **FR-023**: The guidance MUST resolve the deferred entries pointing to section 09 (03, 07, 08, 09, 10), update the pointing entries and the contributing guide's follow-up topics, and add the measurement topics to the contributing guide's topic lookup. No deferred entry may be orphaned. It MUST update the appendix registers (glossary, source register, diagram index, decision log, traceability, revalidation checklist) and record divergences from earlier statements in the decision log.
- **FR-024**: Product and licensing claims:
  - All product and licensing claims MUST be verified against official Microsoft sources and cited in the source register.
  - Claims MUST be labeled with status and verification date where preview, limited, or changing.
  - Tools and services where Microsoft sets no requirement (for example the reporting or data store technology) MUST be labeled as the organization's choice.

  Scope and confidentiality:
  - Copilot Studio MUST NOT be used as a design basis.
  - Third-party systems MUST be described by category, vendor-neutral.
  - No customer-specific information, tenant identifiers, personal data, or secrets may be included; examples use placeholders.

### Key Entities *(include if feature involves data)*

- **KPI**: id, dimension, type (leading or outcome), concept, calculation, source of record, secondary sources, owner, cadence, coverage gap, stages and producing pages.
- **Measure**: one calculation inside a KPI id: name, calculation (numerator, denominator, unit, period), source of record, secondary sources, status, cadence, coverage gap, threshold type.
- **KPI scorecard reading**: measure, review date, source, window, source status, value, sample size, result label (measured, directional, not reported), status, owner note, corrective action; the evidence of record before Production.
- **Data source**: name, data provided, status, license, minimum group size, latency, retention, snapshot cadence, access role, export options.
- **Baseline**: scenario or workflow, metric, unit, value, data source, sample, baseline window, outcome window, comparison approach, version (original or re-measured) and its trigger.
- **Value signal**: type (business-system outcome, study, survey, Microsoft estimate), strength, what it can't prove, status.
- **Threshold**: KPI, maturity stage, target, tolerance band, status bands (on track, watch, act, no data), risk tier (control KPIs only), set by, recorded date.
- **Review**: type (operational, program, steering), cadence per stage, forum (section 04), inputs, decision owner, outputs (corrective action or gate recommendation).
- **Corrective action**: trigger, owner, action page (sections 03 to 08), follow-up date.
- **Gate decision**: stage, named KPIs and their status, result (advance, hold, or AI council decision), release path (time-limited section 04 exception), recorded rationale.
- **Reporting view**: audience, KPIs, sources, cadence, owner, access level.
- **Measurement privacy rule**: scope, reporting level, purpose, access, retention, consultation.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: For a controlled pilot in two business units, a reader selects a KPI set with at least one leading and one outcome KPI per dimension, each with calculation, source, owner, and cadence, in under 30 minutes.
- **SC-002**: For one scenario and one workflow, a reader defines the baseline, comparison approach, data sources, measurement window, and value report in under 45 minutes.
- **SC-003**: Given a KPI reading below its threshold, a reader names the status, owner, review forum, and corrective action page in under 10 minutes.
- **SC-004**: For every KPI in a pilot set, a reader names the data source, access role, latency, and export option in under 30 minutes.
- **SC-005**: For a value study in a team of 12, a reader states the reporting level, notice, access, retention, and consultation need in under 15 minutes.
- **SC-006**: For each of the six audiences, a reader names the view's KPIs, sources, cadence, and access level.
- **SC-007**: 100% of KPI ids referenced in sections 03 to 08 and 10 have a complete catalog entry (FR-007), and every KPI has a threshold or a documented rule for setting one.
- **SC-008**: 100% of product and licensing claims in section 09 cite an official source with a verification date; 0 unlabeled preview or changing claims remain.
- **SC-009**: 100% of pages in section 09 meet the foundation conventions, carry both diagram tiers in the reference style, pass the documentation validator with 0 failures, and either stay within 900 words or record a justification.
- **SC-010**: A first-time reader finds the right measurement page for five sample questions from the section overview in under 5 minutes:
  - "How is ADO-O calculated?"
  - "How do we prove Cowork saves time?"
  - "What threshold holds the pilot gate?"
  - "Which role can see per-user Copilot data?"
  - "Where do integration service levels show up?"
- **SC-011**: The deferred entries pointing to section 09 are resolved or re-pointed, and no deferred entry is orphaned.

## Assumptions

- Commercial cloud is assumed; government and sovereign cloud differences are caveats.
- Copilot Studio is out of scope and appears only as a scope statement.
- The existing folder name `09-measurement-kpis`, the eight dimensions, and the 16 KPI ids stay stable because sections 03 to 08 and 10 reference them.
- Section 10 stays the single home of stage gate criteria; section 09 supplies KPI definitions, thresholds, and evidence production. Sections 10 and 11 remain placeholders.
- Section 07 stays the single home of the adoption reporting privacy default and the re-enablement default; section 04 stays the home of forums and decision rights; section 03 stays the home of cost reviews, showback, and unit economics; section 05 stays the home of privacy and compliance controls.
- Glossary roles are used for owners and audiences; executives are represented by the AI council and the executive sponsor as defined in section 04.
- Product facts are verified on Microsoft Learn during planning; the researcher's draft in `docs/reference/` is input, not authority.
- Statistical guidance stays practical (minimum samples, directional labels); it isn't a statistics course.
- No customer data, tenant identifiers, or real KPI values appear; examples use placeholders.
- Three scope decisions were taken with the user on 2026-11-23: hybrid thresholds (FR-013), an optional value-to-cost calculation (FR-011), and a staged measurement data foundation (FR-018).
