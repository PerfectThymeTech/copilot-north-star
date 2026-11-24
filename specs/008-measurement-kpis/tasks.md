# Tasks: Measurement and KPIs

**Input**: Design documents from `/specs/008-measurement-kpis/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. Quality is enforced by `tools/validate-docs.ps1` and the reader tests in [quickstart.md](./quickstart.md).

**Organization**: Tasks are grouped by user story. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: User story the task belongs to (US1–US6)

## Authoring rules that apply to every content task

- **Page contract.** Pages in `docs/09-measurement-kpis/` follow [contracts/measurement-page.md](./contracts/measurement-page.md):
  - front matter with `section: 09-measurement-kpis`, `status: foundation`, `audience` from the glossary roles, `last-reviewed` set to the authoring date, and `diagram-style: reference`;
  - the ten required headings in order;
  - a Summary of at most 150 words;
  - 3–7 concise recommendations;
  - at least one `Deferred: <topic> (deepen in <section or annex>)` entry (the deferred topics per page are listed in each page task);
  - a link back to `./index.md` in Related sections;
  - Microsoft Learn or Microsoft Adoption references with `[S-nnn]` ids.
- **Length.** About 400–900 words outside Diagrams and References; the limit is aspirational. A page, including an edited page in another section, may exceed 900 words only with a one-sentence `length-justification` in its front matter stating the added value (FR-006).
- **Diagrams.** Each page has one generic Mermaid diagram and one product-specific `.drawio.svg`. Product diagrams follow the reference style of `specs/002-licensing-cost-management/contracts/reference-diagram.md`:
  - white canvas, titled boundary boxes, official icons with the product name beneath, numbered markers, and a `**Steps**:` list that matches the markers;
  - Legend, Caption, Description, and Sources; the **Legend lists only the icon sets and icon gaps that diagram actually shows**;
  - generated with the session-local helper `gen_reference.py` (kept outside the repository); render a PNG and review it visually before use;
  - ids follow reading order (research R13): index D-09-01/02, KPI catalog 03/04, targets and thresholds 05/06, value measurement 07/08, reviews and actions 09/10, data sources 11/12, measurement data foundation 13/14, measurement privacy 15/16, reporting views 17/18;
  - data flow diagrams show the boundaries: the Microsoft 365 tenant, the organization's Azure subscription or measurement environment (the organization's choice; Azure is shown only as an example), the restricted load step, and the group-level store.
- **Tables.** Use the formats in [contracts/measurement-artifacts.md](./contracts/measurement-artifacts.md). Keep cells short; table text counts toward length.
- **North Star defaults.** Label each "North Star default, adjustable" on its single home page only; other pages link to the home page. Values that another section already owns (for example the section 05 incident targets) may appear in a section 09 table with a link to their home, without the label.
  - `kpi-catalog.md`:
    - dimension ownership: ADO and VAL program lead; QUA, REL, REU, and GOV platform owner; SEC security and compliance reviewer; COS cost owner; business owners supply value data for their scenarios and workflows; operations and support supply support and incident records; the program lead owns the combined KPI scorecard;
    - source-of-record rule: in the Microsoft 365 admin center, the usage reports count for tenant totals and license use and cost management counts for cost; the Copilot Dashboard in Viva Insights counts for adoption by group, role, and wave; for Cowork, which the Copilot Dashboard doesn't cover, the admin center Cowork usage report counts for tenant totals and the Consumption Dashboard in Viva Insights for adoption by group, role, and wave (decided 2026-11-23); one named exception: from Production, credits per Cowork session by group comes from the Viva Insights custom consumption query, because no other source gives credits and sessions by group, while budget variance, showback, and credits per Cowork task stay on cost management (analysis decision 2026-11-23); every measure names exactly one source of record per stage, with a named fallback; Purview audit and Microsoft-estimated signals are never the source of record for adoption or value;
    - COS-O cost per task (decided 2026-11-23): the monthly measure is credits per Cowork task, labeled as conversation threads including scheduled runs, not completed work. Before Production it divides Cowork credits from cost management by Cowork tasks from the Cowork usage report over the same period: the calendar month where the report offers it, otherwise the report's rolling window and the same days of cost management daily usage, with the window recorded in the reading (Learn documents only a 28-day default; implementation note 2026-11-24). From Production the task count is summed from the monthly per-user Cowork CSV in the restricted load step; cost management stays the cost source at every stage. From Production, COS-O also reports credits per Cowork session by group from the custom consumption query (credits and sessions per person, service, and day from one source), labeled sessions, the billable unit, not tasks, for the cost and operations views. The Consumption Dashboard export and the custom consumption query have no task counts (analysis decision 2026-11-23); credits per successful task (section 03: completed and accepted) is measured in value studies and the section 03 sampled review, where completion is confirmed;
    - change control: the program lead approves editorial changes and source updates; a change to a measure's calculation, a gate threshold, or the gate hold rule needs AI council approval and a decision log entry, and takes effect at the next stage entry or quarterly steering review;
  - `targets-and-thresholds.md`:
    - minimum KPI set: the KPIs the section 10 stage table names for the stage, plus at least one leading and one outcome measure for every other dimension in use; each wave adds ADO-L, ADO-O, VAL-L, and VAL-O for its scenarios; vanity rule: no usage measure is reported without the outcome measure of the same scenario;
    - threshold approach: control and hygiene measures (SEC, GOV, REL, QUA, and cost hygiene such as unassigned licenses and license utilization) get default numbers; for license utilization, an act status leads to the section 03 license review and reclamation, and a business owner may set a higher stage-entry target, never a lower one (analysis decision 2026-11-23); outcome-driven measures (adoption, business value, reuse, and unit cost, including credits per Cowork task and per successful task) get baseline-relative targets that the business owner sets at stage entry and records with the baseline; Microsoft's peer benchmarks are context only, never the target;
    - status rule (data-model "Threshold" and its transitions, verbatim): on track meets the threshold; watch is within the tolerance band ("Default 10% of the threshold; 0 for pass-or-fail controls; set per measure where a percentage band is meaningless (availability)"); act is beyond the band, or two watch readings in a row; "no data" when there is no timely reading, with the owner's reason; two reviews in a row without data count as act;
    - default numbers: the research R4 table verbatim (Controlled pilot, Production, Scale, Agentic enterprise columns, tier variant, band), plus a Foundation column with the R4 pass-or-fail values (COS-L spending policies with alerts and a cost owner 100%; GOV-L assets with a named owner 100%; VAL-L pilot scenarios with a baseline 100%; SEC-L control baseline readiness 100%: audit on, labeling baseline defined, Conditional Access default tested in report-only for the pilot group (analysis decision 2026-11-23)) and "baseline recorded" for every other measure;
    - risk-tier variants: "only for control KPIs (SEC, REL, GOV)" (data-model), using the section 04 tiers Low, Medium, High;
  - `value-measurement.md`:
    - measurement windows: baseline over the 4 weeks before go-live (metric, unit, data source, sample, date); outcome over weeks 9 to 12 after go-live; the comparison wave goes live only after that window;
    - comparison approach: staggered waves (later waves are the comparison group for earlier waves, combined with before and after in each group); plain before and after only where no later wave exists, labeled directional; a scenario already live without a baseline uses a retrospective baseline from the system of record for the 4 weeks before go-live where history exists, labeled directional, or a later wave as comparison group;
    - sample rule (data-model "result label", verbatim): "Measured (30 or more per group), directional (10 to 29, or a directional method), or not reported (under 10)"; groups under 10 are merged with another group; the Viva Insights business impact report is used only when its own minimum of 65 Copilot and 65 non-Copilot users is met, and its results are labeled directional (decided 2026-11-23); the Viva Insights impact report is directional too;
    - re-baselining: after a material change of process, system, or team, and at least every 12 months while the scenario is reported; value is reported against the newest baseline, and the original is kept for the long-term trend;
    - survey default: Microsoft's Copilot impact statements, run in Viva Pulse where licensed, otherwise in the organization's survey tool with the same four statements;
    - value-to-cost (optional): counts only time savings backed by business-system or study evidence, states capacity or cash, uses group-level data only, and uses the finance partner's fully loaded average cost per hour per role family, reviewed every year (no individual pay data); before a result reaches the steering review, the finance partner confirms the rate and calculation and the program lead confirms the sample and comparison rules;
  - `reviews-and-actions.md`:
    - review cadence: operational reviews weekly during the controlled pilot and each wave's support period, monthly otherwise; a monthly program review from the controlled pilot on; a quarterly steering review at every stage for gate decisions;
    - gate hold rule and release path (data-model "Gate decision", verbatim): a control KPI (SEC, REL, GOV) in act or with no data holds the gate; a held gate advances before recovery only through a time-limited section 04 exception approved by the security and compliance reviewer and the AI council, with an expiry date and a corrective action; a non-control named KPI in act or with no data goes to the AI council, which advances with a recorded rationale and a corrective action, or holds;
  - `measurement-data-foundation.md`:
    - staged foundation: in Foundation and Controlled pilot, in-product reports are combined manually into the KPI scorecard; every reading is recorded with source, date, window, source status, value, sample size, result label, status, and owner note, and that record is the evidence of record, loaded into the store as history at Production (decided 2026-11-23); from Production (built during Production, running before Scale), the consolidated measurement data store;
    - store ownership and contents: the platform owner operates the store and grants access according to each reporting view's access level; the program lead decides what it holds; group-level data only; access is reviewed quarterly under the section 04 access reviews;
    - snapshot cadence (data-model, verbatim): "Monthly if history is under 13 months; weekly if 30 days or less; from Production"; where time permits, organizations start snapshots of Agent 365 activity and data security posture at the controlled pilot (decided 2026-11-23); audit data is queried monthly through the Graph audit query API against its 180-day retention, not through the 7-day Management Activity API (analysis decision 2026-11-23);
    - restricted load step (decided 2026-11-23): run by the platform owner; handles every row-level extract (Purview audit; Viva Insights queries, including the custom consumption query; the monthly per-user Cowork CSV; the Consumption Dashboard export as a manual fallback where the consumption query isn't available, analysis decision 2026-11-23); aggregates to groups at or above the section 07 minimum (the source's own threshold or 10 people, whichever is higher), and merges agents with fewer than 10 distinct users in a month into "other agents"; deletes the raw extract right after a successful aggregation and at the latest 7 days after extraction (a failed aggregation is repeated with a new pull; every deletion is logged) (analysis decision 2026-11-23); the Copilot usage report user table and the Copilot Dashboard export are never loaded; the per-user Cowork CSV is the one admin center export that is loaded, for Cowork tasks, by group only where the section 07 privacy assessment has approved identifiable reports, because concealed IDs can't be matched to groups; otherwise the CSV is summed for tenant totals only (analysis decision 2026-11-23); this page is the home of the raw extract deletion rule, and the privacy page links it;
    - drop zone (analysis decision 2026-11-23): manual and delegated extracts enter the restricted landing area only through a write-only drop zone, in which named role holders add files but can't read or list them; the Fabric dataflow writes there directly where the landing area is a supported Dataflow Gen2 destination (for example a Fabric lakehouse), otherwise a Fabric copy job moves the data into the drop zone; the custom consumption query's Azure Data Lake delivery is checked on Learn at authoring, with the dataflow and copy-job path as the alternative (analysis decision 2026-11-23); manual CSVs (the Cowork CSV, the Consumption Dashboard export) are downloaded only on a managed device, uploaded right away, and deleted locally; every upload is logged; the load-step identity reads the drop zone and looks up group attributes (department or organization) in Microsoft Entra ID at load time through Microsoft Graph, with the application permission `User.Read.All` recorded with its admin consent; no mapping table is kept, lookup results are discarded with the raw extract, Viva Insights extracts use their own HR attributes, and the organizational data file is never copied into the landing area (analysis decision 2026-11-23);
    - reports without an API (analysis decision 2026-11-23): Microsoft offers no API, including beta, for the Copilot Chat, Cowork, and Agents usage reports [S-466]; Cowork active users, credits, sessions, and retained users by group come from the custom consumption query (auto-refresh to Azure Data Lake into the drop zone) [S-428], [S-467]; active and retained users are derived from billable sessions, labeled "users with at least one billable Cowork session" and retention over 7-day periods, and the program lead reconciles the tenant total monthly with the Consumption Dashboard or Cowork report; a gap above the 10% tolerance band is noted in the scorecard, and the dashboard value counts for the KPI (analysis decision 2026-11-23); agent use and Copilot Chat use from the monthly audit aggregate; Cowork tasks from the monthly Cowork CSV (by group only with privacy approval of identifiable reports); the unlicensed Copilot Chat share and the Agents usage report totals are monthly tenant-level readings; if Viva Insights can export its "Cowork task" metric [S-420] (checked at authoring), Cowork tasks move to that automated path; section 11 tracks new APIs;
    - automation classification (analysis decision 2026-11-23): every measurement pull and the restricted load step are High tier (app-only access to audit and per-user data) with a Medium service level (recovery within 1 business day; a missed run is repeated and shows as "no data"); the platform owner owns their integration records and the audit permission exception, which the security and compliance reviewer and the AI council approve under section 04;
    - Purview audit role (decided 2026-11-23): control KPIs as group-level counts from Purview reports; support for section 05 investigations; a monthly agent and plugin usage breakdown aggregated from `CopilotInteraction` records in the restricted load step; never the source of record for adoption or value;
    - pull identities (analysis decision 2026-11-23, Constitution IV): one managed identity per automated pull (cost, usage reports, audit) with least-privilege application permissions and recorded admin consent, run as a section 08 automation workflow with an integration record (link `../08-integration-workflows/itsm-integration.md` for the automation identity pattern); a separate load-step identity is the only identity with access to the restricted landing area; the Insights Analyst and Audit Reader roles go to named members of the platform owner's team; `AuditLogsQuery.Read.All` covers all services [S-457], so it is recorded as a section 04 exception (link `../04-governance-operating-model/approvals-and-exceptions.md`), renewed each quarter, until a Copilot-scoped permission exists;
    - data protection (analysis decision 2026-11-23, Constitution IV): the restricted landing area carries the highest confidential label of the section 05 labeling baseline (link `../05-security-compliance-responsible-ai/data-protection.md`), is encrypted, and is reachable only by the load-step identity; the store and the report views are labeled Confidential, and reports inherit the store label; access to all three is logged and reviewed in the quarterly access review; the label applies where the technology supports Microsoft Purview sensitivity labels (for example Fabric and Power BI items); otherwise the classification is recorded as a resource tag or Purview Data Map classification and the same controls apply (encryption, named-identity access, access logging, quarterly review); reports always carry the label; label support is checked on Learn at authoring (analysis decision 2026-11-23); the Viva Insights Power BI templates, which import one de-identified row per person, are used only by the named Insights Analysts in a restricted Power BI workspace with the landing area's label and access logging, never shared or published; refreshed data replaces old data, template files outside the workspace are deleted, and results reach others only as group-level numbers through the restricted load step and the store (analysis decision 2026-11-23);
    - cost pipeline: Cost Management API group and service records loaded daily (beta, labeled) with the admin center cost management export as the manual fallback; Azure Cost Management scheduled exports for pay-as-you-go; user records are not loaded; the unit economics workbook reads the store;
  - `measurement-privacy.md`:
    - retention: aggregated history 3 years; raw survey and time-study responses deleted 90 days after the window; raw row-level extracts follow the restricted load step deletion rule, which is labeled on `measurement-data-foundation.md` only and linked here (analysis decision 2026-11-23);
    - transparency: a measurement notice before collection starts (what is measured, why, who sees what, how long it is kept) and an organization-level results summary for all employees every quarter, through the section 07 communication channels; participation in surveys and time studies is voluntary, and the section 05 privacy assessment decides the legal basis, including any consent requirement (analysis decision 2026-11-23);
    - identification policy: the Viva Insights identification policy is not created unless the section 07 privacy assessment approves it, and never for evaluation.

  Label the following "North Star rule (no exceptions)", not "adjustable", on `measurement-privacy.md` only: Copilot and Cowork data is never used to evaluate or rank individual employees; per-user data is used only for the section 03 license review and section 05 security incident investigations, under their own controls.
- **Organization's choice.** Label "the organization's choice" wherever Microsoft sets no requirement:
  - the KPI scorecard tool;
  - the store technology and hosting (Azure appears only as an example);
  - the reporting tool for the six views (the Viva Insights Power BI templates are Microsoft's option, not a requirement);
  - the survey tool where Viva Pulse isn't licensed;
  - the Azure role assignment for cost exports.
- **Terms.** Use the glossary terms from T003 exactly: measure, source of record, KPI scorecard, status rule, tolerance band, gate hold, baseline, measurement window, staggered wave comparison, value study, value signal, Microsoft-estimated signal, measured, directional, value-to-cost calculation, consolidated measurement data store (short: the store), restricted load step, restricted landing area (short: landing area; avoid "restricted area"), drop zone, Cowork task, Copilot assisted hours, successful task. Avoid "ROI" (use value-to-cost calculation), "time saved" or "hours saved" for assisted hours, "credits per completed task" for Cowork, "control group" for staggered waves, and "active users" without naming the report. Other canonical names: Microsoft 365 Copilot; Copilot Chat; Copilot Cowork (short: Cowork); Microsoft 365 admin center; Microsoft Viva Insights; Microsoft Copilot Dashboard on first mention per page, Copilot Dashboard afterwards (glossary); Consumption Dashboard (Microsoft also: AI Cost Dashboard); Viva Pulse (analysis decision 2026-11-23); Adoption Score; Copilot Cost Management API; Azure Cost Management; Microsoft Agent 365; Microsoft Purview; Microsoft Entra ID.

  Front matter `audience` values use glossary roles only (platform owner, security and compliance reviewer, business owner, maker/developer, operations and support, adoption champion, AI council, business-unit governance lead, program lead, enterprise architect, cost owner, finance partner); no new roles.
- **Single homes.** Link, never restate:
  - licensing, credits, budgets, showback, unit economics, license review: `../03-licensing-and-cost/` (`optimization-and-unit-economics.md`, `usage-tracking-and-showback.md`, `license-lifecycle.md`, `spending-policy-patterns.md`, `credit-budgeting-and-forecasting.md`);
  - forums, decision rights, risk tiers, exceptions, access reviews, lifecycle: `../04-governance-operating-model/` (`decision-rights-and-forums.md`, `approvals-and-exceptions.md`, `risk-tiers.md`, `monitoring-and-improvement.md`, `agent-and-extension-lifecycle.md`, `policy-framework.md`), and `../12-appendix/exception-template.md`;
  - privacy and compliance controls, Purview configuration, incident response: `../05-security-compliance-responsible-ai/` (`compliance-and-privacy.md`, `incident-response.md`, `data-protection.md`, `oversharing-remediation.md`, `identity-and-access.md`, `control-baseline.md`);
  - extension testing, release, catalog: `../06-extensibility/` (`testing-and-operations.md`, `release-pipeline.md`, `publishing-and-catalog.md`, `maker-enablement.md`);
  - adoption reporting privacy default and report name concealment, waves, support targets, training, scenarios, communication channels: `../07-adoption-change/` (`measuring-adoption.md`, `adoption-strategy.md`, `support-and-feedback.md`, `training-curriculum.md`, `personas-and-scenarios.md`, `champions-and-community.md`, `change-management.md`, `communication-templates.md`);
  - integration records, service levels, network checks, workflow design, residency: `../08-integration-workflows/` (`integration-operations.md`, `network-runbook.md`, `workflow-design.md`, `reference-designs.md`, `tenant-and-environments.md`);
  - stage gate criteria and evidence pack: `../10-roadmap-maturity/index.md`; feature evaluation: `../11-continuous-evaluation/index.md`.

  Verify the target file exists before linking.
- **Verification.** Verify every product claim on Microsoft Learn or Microsoft Adoption on the authoring date, using the facts in [research.md](./research.md) (R3–R12) and the session research reports `research-008-A.md` to `research-008-D.md`. Cite with `[S-nnn]`; label preview, beta, Frontier, or changing items with status and date; where Microsoft is silent write "not documented by Microsoft (verified <date>)" (research "Gaps"). State these conflicts on the page that uses the fact, with the verification date:
  - "active" and report windows differ: admin center reports (7, 28, 90, 180 or 7, 30, 90, 180 days; within 48 hours or 24 to 72 hours) [S-182], [S-159]; Copilot Dashboard (28 days, up to 6 days delay) [S-141]; Adoption Score (100 = active 12 of 28 days) [S-161] (catalog, data sources);
  - Cowork tasks are conversation threads, cost management counts billable sessions, and several tasks can map to one session [S-180], [S-065], [S-184] (catalog);
  - report roles differ between the usage reports overview [S-159], the Adoption Score page [S-402], and [S-142] (data sources);
  - Adoption Score maximum: 600 [S-402] versus "700 or 800" [S-161] (data sources);
  - cost management currency: "local currency" [S-065] versus credits only [S-437]; the API returns no currency [S-435] (data sources);
  - communication compliance pseudonymization: "by default" [S-226] versus an optional setting [S-451] (data sources, privacy);
  - Consumption Dashboard delegation: "can't delegate" [S-184] versus "Combined access" [S-412] (data sources);
  - business impact report: "25th and 27th percentiles" (likely 75th) and 65 and 65 users beside a both-licenses prerequisite [S-416] (value);
  - the Graph audit query API is v1.0, but its v1.0 record-type enum lacks `CopilotInteraction` (beta has it) [S-457] (data sources, foundation);
  - [S-142] is dated 2025-09-16 and partly stale; cite the current pages where they differ.
- **Licensing labels.** State the license each measurement capability needs, with source; prices and plans link to section 03:
  - Copilot Dashboard: viewable with an eligible Microsoft 365 or Office 365 business or enterprise subscription; data processing needs 1 Copilot license or 50 Viva Insights licenses; benchmarks, sentiment, trendlines, agent insights, and the manager view need 50 or more Copilot or Viva Insights licenses [S-141];
  - Copilot licenses auto-assign the Viva Insights service plan [S-425]; advanced analysis templates need the Insights Analyst role, and the business impact report needs both Viva Insights and Copilot licenses for the measured population [S-416], [S-423];
  - Viva Pulse qualifying licenses [S-432];
  - Adoption Score is not available in GCC, GCC High, or DoD [S-402];
  - Agent 365: registry and first-party insights included with Microsoft cloud subscriptions; third-party insights and the Graph registry API premium (Agent 365 or Microsoft 365 E7); the Package Management API needs an Agent 365 license [S-081], [S-445]; Business Analytics is Frontier and needs 50 or more Copilot licenses [S-446];
  - Purview: Audit (Standard) for all; Content and Activity explorer analytics need E5, and Copilot prompt and response analysis in communication compliance needs E5 plus Copilot [S-236]; risky AI usage indicators are preview, with pay-as-you-go for non-Microsoft AI apps [S-452];
  - the Conditional Access insights workbook needs Microsoft Entra ID P1 and a Log Analytics workspace [S-465];
  - the Copilot Cost Management API is beta and needs `CopilotCostManagement-Reports.Read.All` or `CopilotCostManagement-UserData.Read.All` [S-435], [S-436].
- **Placeholders and confidentiality.** No customer data, tenant identifiers, real KPI values, or personal data. Examples use `<placeholders>` or values labeled "Illustrative example" (DR-045). Third-party business systems are named by category only.
- **Icons.** Official icons only:
  - Azure set (S-005): Cost Management, Cost Export, Cost Analysis, Storage Accounts, Log Analytics Workspaces, Application Insights, Monitor, Workbooks, Entra Identity Roles and Administrators, Entra Managed Identities;
  - Microsoft Entra set (S-003): Microsoft Entra ID, Microsoft Entra ID Governance;
  - Power Platform set (S-073): `Agent365_scalable` only; never Copilot Studio;
  - Microsoft 365 generic glyphs (S-002): `Data Bar Vertical`, `Chart Multiple`, `Data Trending`, `Data Pie`, `People`, `People Audience`, `People Team`, `Database`, `Clipboard Task List`, `Calendar Month`, `Clock`, `Lock Shield`, `Document Lock`, `Document Bullet List`, `Checkmark Circle`.

  Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, the Microsoft 365 admin center, Viva Insights, Viva Pulse, Microsoft Purview, Power BI, Microsoft Fabric, business systems, the restricted load step, and the consolidated measurement data store have no official icon in these sets: use a generic glyph or labeled neutral shape and say so in the Legend. Don't use the Azure "Power BI Embedded" icon for Power BI.
- **Scope.** Copilot Studio appears only as a scope statement. Where Azure Cost Management shows Cowork credits under the service name "Microsoft Copilot Studio" [S-437], quote it as Microsoft's billing label only. Commercial cloud is assumed; government and sovereign cloud differences are caveats.
- **Links.** Link only to pages that already exist when the task runs, except sibling pages in section 09 listed in the plan. Per-story validation fixes failures in the story's own files but keeps broken links to sibling section 09 pages that a later story creates (never delete them to pass validation); they must resolve by T041 (0 failures).
- **Shared files.** These are edited by one task at a time, so tasks touching them are not `[P]`:
  - `docs/12-appendix/*.md`;
  - `docs/09-measurement-kpis/index.md`;
  - the pages of sections 03 to 08, 10, and 11;
  - `docs/contributing.md` and `docs/README.md`.
- **Line endings.** The docs working tree uses CRLF (`core.autocrlf=true`). Preserve each file's line endings and normalize any mixed endings after editing.
- **Deferred entries in other sections.** When a task resolves a `Deferred: … (deepen in 09-measurement-kpis)` entry, replace it with a pointer line to the new section 09 page (for example `- Covered in [Value measurement](../09-measurement-kpis/value-measurement.md).`). Keep at least one `Deferred: <topic> (deepen in <target>)` entry on the page. If the resolved entry was the last one, add the replacement entry given in the task.
- **Sources.** Reserved ids S-402 to S-467 are in the session file `sources-008-rows.json`, a list of objects with `id`, `title`, `url`, `retrieved`, `status`, `used_in`, and `notes` (from [research.md](./research.md)). The register task of the story whose pages first cite a source adds that row with the session-local helper `sources_008.py add <ids>` (inserted in numeric order after S-401, retrieval date 2026-11-23), so no source is ever uncited. Unused reserved ids are never registered. Add `09` to the `Used in` column of reused sources with `sources_008.py used 09 <ids>` when first cited.

---

## Phase 1: Setup

- [X] T001 Confirm the setup for `docs/assets/icons/` and the session-local helpers:
  - the branch is `008-measurement-kpis`, and `git check-ignore -v docs/assets/icons/azure` reports the icons as ignored;
  - these icons exist: `docs/assets/icons/azure/Azure_Public_Service_Icons/Icons/general/10019-icon-service-Cost-Management.svg`, `.../other/00913-icon-service-Cost-Export.svg`, `.../storage/10086-icon-service-Storage-Accounts.svg`, `.../management + governance/00009-icon-service-Log-Analytics-Workspaces.svg`, `.../devops/00012-icon-service-Application-Insights.svg`, `.../management + governance/00001-icon-service-Monitor.svg`, `.../identity/10340-icon-service-Entra-Identity-Roles-and-Administrators.svg`, `.../identity/10227-icon-service-Entra-Managed-Identities.svg`, `docs/assets/icons/entra/Microsoft Entra architecture icons - Oct 2023/Microsoft Entra color icons SVG/Microsoft Entra ID color icon.svg`, `.../Microsoft Entra ID Governance color icon.svg`, `docs/assets/icons/powerplatform/Agent365_scalable.svg`, and the Microsoft 365 glyphs `Data Bar Vertical.svg`, `Chart Multiple.svg`, `Database.svg`, `People Audience.svg`, `Lock Shield.svg` under `docs/assets/icons/m365/Microsoft Blue/`;
  - the session-local helper `gen_reference.py` runs on `test-spec.json`;
  - create the session-local helpers `sources_008.py` from `sources_007.py` (rows path `sources-008-rows.json`; read the list format by `id`, with `notes` and `used_in`; retrieval date `2026-11-23`; default `Used in` `09`) and `mark_008.py` from `mark_007.py` (path `specs\008-measurement-kpis\tasks.md`).
- [X] T002 Commit the spec artifacts in `specs/008-measurement-kpis/` (`spec.md`, `plan.md`, `research.md`, `data-model.md`, `contracts/`, `quickstart.md`, `tasks.md`, `checklists/`) with `docs(spec): add measurement and KPIs spec, plan, and tasks`

---

## Phase 2: Foundational (Blocking Prerequisites)

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T003 Update `docs/12-appendix/glossary.md` (terms only, no new roles). Fill the "Preferred name" and "Deprecated or avoided synonyms" columns for every new term:
  - update `KPI`: a measure group with a dimension, a type (leading or outcome), one or more measures, an owner, a source of record per measure, a status, a review cadence, and a known coverage gap;
  - add `Measure`: one calculation inside a KPI id (numerator, denominator, unit, and period); a KPI id groups one or more measures; avoid "sub-KPI";
  - add `Source of record`: the one data source that counts for a measure when Microsoft reports define it differently; avoid "single source of truth";
  - add `KPI scorecard`: the program lead's combined record of readings and status per measure; before the Production stage it is the evidence of record; avoid "dashboard" for the scorecard;
  - add `Status rule`: the North Star rule that gives each reading one status: on track, watch, act, or no data;
  - add `Tolerance band`: the range around a threshold that yields watch; North Star default 10% of the threshold, zero for pass-or-fail controls;
  - add `Gate hold`: a stage gate stopped because a control KPI (security and compliance, reliability, governance) is in act or has no data; released before recovery only through a time-limited section 04 exception;
  - add `Baseline`: the value of a scenario or workflow metric before go-live, with metric, unit, data source, sample, and date;
  - add `Measurement window`: the baseline window and the outcome window of a value study;
  - add `Staggered wave comparison`: later waves serve as the comparison group for earlier waves, combined with before and after in each group; avoid "control group" unless groups are randomized;
  - add `Value study`: the measured comparison of a scenario or workflow against its baseline;
  - add `Value signal`: evidence of value in one of four classes (business-system outcome, time and quality study, survey, Microsoft-estimated signal);
  - add `Microsoft-estimated signal`: a model-based Microsoft figure such as Copilot assisted hours; reported as context, never counted as value;
  - add `Measured` and `Directional`: result labels; measured needs 30 or more people per group and a comparison group; directional covers 10 to 29 people or a directional method;
  - add `Value-to-cost calculation`: the optional conservative North Star calculation that converts evidence-backed time savings into money with the finance partner's rate; avoid "ROI";
  - add `Consolidated measurement data store`: the group-level store that combines measurement sources from the Production stage; short form "the store"; technology the organization's choice; avoid "data lake" and "measurement warehouse";
  - add `Consumption Dashboard`: the Viva Insights dashboard of Copilot Credit consumption (Cowork and the Work IQ API) by service, group, and user; Microsoft also calls it "AI Cost Dashboard" (avoided synonym) [S-184], [S-428] (analysis decision 2026-11-23);
  - add `Restricted landing area`: the encrypted area with the highest confidential label (where the technology supports labels) where row-level extracts wait for the restricted load step; only the load-step identity reads it; short form "landing area"; avoid "restricted area";
  - add `Drop zone`: the write-only entry folder of the restricted landing area; named role holders and Microsoft exports add files but can't read or list them;
  - add `Restricted load step`: the platform owner's step that aggregates row-level extracts to groups at or above the section 07 minimum group size and deletes the raw extract at the latest 7 days after extraction;
  - add `Cowork task`: Microsoft's count in the Cowork usage report: a conversation thread, including scheduled runs, not a completed task [S-180];
  - add `Copilot assisted hours`: Microsoft's estimate in the Copilot Dashboard of time employees were assisted (6 minutes per search, summary, or creation action; meeting duration for recaps) [S-141]; avoid "time saved" and "hours saved";
  - add `Successful task`: a task completed and accepted, confirmed by the section 03 sampled review or the system of record.
- [X] T004 Register the sources cited by the glossary and the decision log in `docs/12-appendix/source-register.md` with `sources_008.py add`: S-416, S-424, S-430, S-435, S-442, S-454, S-460, S-461, S-466 (from `sources-008-rows.json`). Add `09` to `Used in` with `sources_008.py used 09` for S-065, S-103, S-141, S-155, S-180, S-184 where missing. Other new sources are added by each story's register task.
- [X] T005 Add decision records to `docs/12-appendix/decision-log.md` (next sequential ids from DR-096), citing only sources already in the register. Each record's **Affects** line lists section folders only (for example `03-licensing-and-cost`, `09-measurement-kpis`, `12-appendix`); diagram ids appear only in the Decision text, because D-09-03 to D-09-18 don't exist when T006 runs:
  - **DR-096 KPI catalog**: measures inside the 16 existing ids (no new ids); one owner per dimension; the source-of-record rule with the Cowork split (Cowork usage report for tenant totals, Consumption Dashboard for groups, decided 2026-11-23) [S-180], [S-184]; COS-O measured as credits per Cowork task monthly, with credits per successful task in value studies, because Microsoft records no completed task (decided 2026-11-23) [S-065], computed from cost management and the Cowork report tasks over the same period at every stage, with tasks summed from the monthly Cowork CSV from Production, plus credits per Cowork session by group from the custom consumption query from Production as the one named source-of-record exception (analysis decision 2026-11-23); SEC-L control baseline readiness for the Foundation gate and the QUA-L scope of Medium and High-tier extensions (analysis decision 2026-11-23); deferred measure placement (support and training in ADO, network readiness in REL-L, integration service levels in REL-O, integration usage in ADO-L, workflow value in VAL-O); change control. Corrects the earlier ADO-O gap "Starts 2026-04-01; no department view [S-184]": the Cowork report's user table starts 2026-04-01 [S-180], and the Consumption Dashboard now has Organization and Job function filters [S-184];
  - **DR-097 Targets and status**: minimum KPI set and vanity rule; default numbers for control and hygiene measures with pass-or-fail Foundation values, including license utilization as cost hygiene (analysis decision 2026-11-23); baseline-relative targets for outcome measures; status rule with tolerance band (10%, zero for pass-or-fail) and "no data"; risk-tier variants only for SEC, REL, GOV; peer benchmarks as context only [S-141]. Fills the section 04 policy framework budget variance placeholder by link;
  - **DR-098 Value measurement method**: windows (4 weeks before, weeks 9 to 12 after); staggered wave comparison; sample rule; the business impact report only at its 65 and 65 minimum and labeled directional (decided 2026-11-23) [S-416]; re-baselining; four value signal classes; the Copilot impact survey default; the optional value-to-cost calculation with finance partner and program lead checks; aligned with Microsoft's method [S-460], [S-461];
  - **DR-099 Reviews and gates**: cadence mapped to the section 04 forums; corrective action paths per dimension; the gate hold rule and its release through a time-limited section 04 exception; the KPI extract for the section 10 evidence pack. Defines section 10's "material KPI breach";
  - **DR-100 Measurement data foundation**: staged foundation with the scorecard as evidence of record before Production (decided 2026-11-23); store ownership and group-level contents; snapshot cadence for short-history sources, with optional early snapshots at the controlled pilot [S-442]; one restricted load step for every row-level extract, with per-user admin center exports never loaded (decided 2026-11-23); the Purview audit role (control KPIs, investigations, aggregated agent and plugin breakdown; decided 2026-11-23) [S-103], [S-454]; the cost pipeline on the beta Cost Management API with the admin center export as fallback [S-435]; analysis decisions 2026-11-23: the section 07 aggregation threshold with small agents merged, raw extracts deleted at the latest 7 days after extraction, the monthly audit query path, one managed identity per pull with `AuditLogsQuery.Read.All` recorded as a quarterly section 04 exception, and labels and access logging for the landing area, store, and views (Constitution IV); second pass (analysis decision 2026-11-23): the write-only drop zone, Power BI template use only in a restricted analyst workspace, automated paths for reports without an API [S-466], and High tier with a Medium service level for the measurement automations, owned by the platform owner; third pass (analysis decision 2026-11-23): Cowork tasks by group only with privacy approval of identifiable reports, the Entra lookup at load time with `User.Read.All` and no mapping table, the label fallback, and derived Cowork active and retained users reconciled monthly with the Consumption Dashboard;
  - **DR-101 Measurement privacy**: no individual evaluation or ranking, with no exceptions; per-user use only for the section 03 license review and section 05 investigations; retention (3 years aggregated, 90 days for raw responses, raw extracts deleted at the latest 7 days after extraction); measurement notice and quarterly summary; voluntary participation in surveys and time studies, with the legal basis from the section 05 privacy assessment (analysis decision 2026-11-23); works council consultation where required [S-155]; the identification policy not created unless the privacy assessment approves, never for evaluation [S-430]; opt-out doesn't cover Copilot usage data [S-424]. Extends DR-080;
  - **DR-102 Measurement content placement and diagram replacement**: eight new pages; six reporting views; links that cite a KPI definition move to `kpi-catalog.md`; resolved deferred entries in sections 03, 07, 08, 09, and 10; a pointer from section 10 to the gate hold rule and from section 07 wave planning to the comparison-wave constraint; glossary terms; D-09-01 and D-09-02 replaced by D-09-01 to D-09-18, and `measurement-sources.drawio.svg` deleted.
- [X] T006 Run `pwsh -File tools/validate-docs.ps1` and confirm 0 failures before story work

**Checkpoint**: Glossary, first sources, and decisions ready

---

## Phase 3: User Story 1 - Select and define the KPIs (Priority: P1) 🎯 MVP

**Goal**: Program leads, business owners, and platform owners get one catalog that defines every measure precisely, and a method to choose a minimum KPI set with thresholds per stage.

**Independent Test**: For a controlled pilot in two business units, a reader selects at least one leading and one outcome measure per dimension and states for each the calculation, data source, owner, and cadence (spec US1, SC-001, SC-007).

- [X] T007 [P] [US1] Create `docs/09-measurement-kpis/kpi-catalog.md` (audience: program lead, platform owner, business owner, cost owner, security and compliance reviewer), with a `length-justification` (the 16 ids, their measures, sources of record, and producing pages must stay together as the single home of KPI definitions). It covers:
  - KPI anatomy: the data-model "Measure" fields (name; calculation with numerator, denominator, unit, and period; source of record, "Exactly one"; secondary sources with status; cadence; coverage gap; threshold type) and the validation rules "every measure has a source of record; a Microsoft-estimated signal is never a source of record for value; Purview audit is never a source of record for adoption or value";
  - dimension ownership (North Star default, home here) and the dimension owner table "Dimension | KPI ids | Owner | Home section";
  - the source-of-record rule (North Star default, home here) as the table "Purpose | Source of record | Why" with rows: tenant totals and license use → Copilot usage report [S-182]; adoption by group, role, and wave → Copilot Dashboard [S-141]; Cowork tenant totals → Cowork usage report [S-180]; Cowork by group, role, and wave → Consumption Dashboard (Organization and Job function filters; Combined access delegation) [S-184], [S-412]; cost → admin center cost management [S-065], with the one named exception for credits per Cowork session by group from Production (custom consumption query) [S-428] (analysis decision 2026-11-23); agent use → Agents usage report (preview) [S-256] and Agent 365 activity [S-382]; control measures → Purview reports and the Conditional Access insights workbook [S-112], [S-465]. Explain the "active" differences across surfaces (Verification conflicts);
  - eight dimension tables "Id (type) | Measure | Calculation | Source of record (status) | Secondary sources | Cadence | Coverage gap | Stages | Producing pages", one table per dimension with its -L and -O rows, containing every measure from the research R3 table, including the SEC-L measure "control baseline readiness" (section 05 Foundation baseline controls in place, linking `../05-security-compliance-responsible-ai/control-baseline.md`) and the QUA-L scope "Medium and High-tier extensions published to the organization with a current test set" (section 06; Low-tier sample prompts are recorded under REL-L) (analysis decision 2026-11-23). Fix the old gaps: QUA-O says "no Cowork task success or satisfaction report" (not "no Cowork task report"); ADO-O states that Cowork retention is tenant-level only, with the user table from 2026-04-01 [S-180]. Stages (section 10 stage table): ADO-L Controlled pilot, Scale; ADO-O Controlled pilot; VAL-L Foundation; VAL-O Controlled pilot, Scale (review), Agentic enterprise; QUA-L Production; QUA-O Controlled pilot, Production, Agentic enterprise; SEC-L Foundation; SEC-O Controlled pilot, Production, Agentic enterprise; REL-L Production; REL-O Production, Agentic enterprise; COS-L Foundation; COS-O Controlled pilot, Production, Scale; REU-L and REU-O Scale; GOV-L Foundation, Scale; GOV-O Scale, Agentic enterprise. Producing pages (links, from the session file `kpi-usage-008.json`):
    - ADO-L: `07-adoption-change/adoption-strategy.md`, `champions-and-community.md`, `measuring-adoption.md`, `training-curriculum.md`, `support-and-feedback.md`; `08-integration-workflows/worked-examples.md`;
    - ADO-O: `07-adoption-change/adoption-strategy.md`, `measuring-adoption.md`, `support-and-feedback.md`; `08-integration-workflows/worked-examples.md`;
    - VAL-L: `07-adoption-change/adoption-strategy.md`, `measuring-adoption.md`, `personas-and-scenarios.md`;
    - VAL-O: `03-licensing-and-cost/optimization-and-unit-economics.md`; `07-adoption-change/adoption-strategy.md`, `measuring-adoption.md`; `08-integration-workflows/workflow-design.md`, `worked-examples.md`;
    - QUA-L: `06-extensibility/testing-and-operations.md`; QUA-O: `07-adoption-change/support-and-feedback.md`, `08-integration-workflows/worked-examples.md`;
    - SEC-L: `05-security-compliance-responsible-ai/control-baseline.md`, `data-protection.md`, `identity-and-access.md`, `oversharing-remediation.md`, `index.md`; SEC-O: `05-security-compliance-responsible-ai/incident-response.md`, `threat-protection.md`, `data-protection.md`, `index.md`; `08-integration-workflows/worked-examples.md`;
    - REL-L: `06-extensibility/testing-and-operations.md`; `08-integration-workflows/integration-operations.md`, `network-runbook.md`; REL-O: `08-integration-workflows/integration-operations.md`;
    - COS-L: `03-licensing-and-cost/license-lifecycle.md`, `usage-tracking-and-showback.md`, `spending-policy-patterns.md`; COS-O: `03-licensing-and-cost/optimization-and-unit-economics.md`, `license-lifecycle.md`, `usage-tracking-and-showback.md`; `04-governance-operating-model/policy-framework.md`; `08-integration-workflows/integration-operations.md`, `worked-examples.md`;
    - REU-L and REU-O: `06-extensibility/maker-enablement.md`, `publishing-and-catalog.md`, `index.md`;
    - GOV-L and GOV-O: `04-governance-operating-model/risk-tiers.md`, `monitoring-and-improvement.md`, `approvals-and-exceptions.md`, `index.md`;
  - COS-O cost per task (North Star default, home here), with the Verification conflict on tasks versus billed sessions; verify the Cowork usage report's date-range options on Learn and in the product at authoring and state the result (not documented by Microsoft, verified 2026-11-23); "metered integration consumption per completed task" keeps its section 08 meaning, with completion counted by the workflow's system of record (owner-supplied);
  - the placement of the measures deferred to section 09, as one short list: support volume and resolution and training completion in ADO-L and ADO-O; network readiness in REL-L; integration service levels in REL-O; integration usage in ADO-L; workflow value in VAL-O;
  - change control (North Star default, home here);
  - edge cases as short bullets: Cowork, agents, or Copilot Chat lack a report for a measure → coverage gap with an owner-supplied measure; a source is preview or Frontier or changes its definition → the measure keeps its definition, the source is labeled with status and date, and a generally available fallback is named; two sources disagree → the source of record decides and the difference is explained;
  - "not documented" items: a task completion flag or cost per task; Cowork in the Copilot Dashboard, Adoption Score, and Agent 365 activity (verified 2026-11-23) [S-141], [S-161], [S-382];
  - generic diagram `D-09-03` (KPI anatomy: KPI id → measures → calculation, source of record, owner, cadence, threshold, coverage gap → reading → status);
  - deferred: "Evaluation of new Microsoft reports and metric definition changes (deepen in 11-continuous-evaluation)".
- [X] T008 [US1] Create `docs/09-measurement-kpis/diagrams/kpi-catalog.drawio.svg` and embed it in `kpi-catalog.md` as `D-09-04` (source-of-record map) with Steps, Legend, Caption, Description, and Sources (depends on T007):
  - **Boundaries**:
    - Microsoft 365 admin center (labeled shape): Copilot usage report, Cowork usage report, Agents usage report (preview), cost management;
    - Microsoft Viva Insights (labeled shape): Copilot Dashboard, Consumption Dashboard;
    - Microsoft Agent 365 (`Agent365_scalable` icon): registry and activity;
    - Microsoft Purview (labeled shape) and Microsoft Entra ID (icon), with the Conditional Access insights workbook;
    - the organization's Azure subscription: Monitor and Application Insights icons for integration telemetry;
    - owner-supplied records (`Clipboard Task List` glyph);
    - KPI scorecard (`Data Bar Vertical` glyph) listing the eight dimensions.
  - **Numbered steps**:
    1. Tenant totals and license use feed ADO and COS.
    2. Adoption by group, role, and wave comes from the Copilot Dashboard.
    3. Cowork totals come from the Cowork usage report, Cowork groups from the Consumption Dashboard.
    4. Credits and cost feed COS.
    5. Inventory, ownership, and agent activity feed GOV, REU, and ADO.
    6. Posture, DLP matches, and Conditional Access coverage feed SEC.
    7. Availability and errors feed REL.
    8. Tests, sampled reviews, and business outcomes feed QUA and VAL.
- [X] T009 [P] [US1] Create `docs/09-measurement-kpis/targets-and-thresholds.md` (audience: program lead, AI council, platform owner, security and compliance reviewer, cost owner, business owner), with a `length-justification` (the default threshold table per stage and risk tier must be complete in one place for gate decisions). It covers:
  - the minimum KPI set (North Star default, home here) as the table "Stage | KPIs named by section 10 | Added per dimension in use | Added per wave", with the section 10 stage KPIs (Foundation: SEC-L, COS-L, GOV-L, VAL-L; Controlled pilot: ADO-L, ADO-O, QUA-O, SEC-O, COS-O, VAL-O; Production: REL-L, REL-O, QUA-L, QUA-O, SEC-O, COS-O; Scale: REU-L, REU-O, GOV-L, GOV-O, ADO-L, COS-O; Agentic enterprise: VAL-O, SEC-O, REL-O, GOV-O, QUA-O), linking `../10-roadmap-maturity/index.md` as the home of gate criteria;
  - the vanity rule and the edge case "usage rises without value": leading and outcome measures are read together;
  - the threshold approach (North Star default, home here);
  - the status rule (North Star default, home here) as the table "Status | Condition | Action" with rows on track, watch, act, no data;
  - the default thresholds table "Measure | Foundation | Controlled pilot | Production | Scale | Agentic enterprise | Tier variant | Band" (North Star default, home here; the research R4 rows plus the Foundation column from the authoring rules; QUA-L counts Medium and High-tier extensions only; license utilization is labeled cost hygiene with section 03 reclamation as the corrective action, analysis decision 2026-11-23). Values owned by another section link their home in a note under the table: license reclamation (`../03-licensing-and-cost/license-lifecycle.md`), spending alerts (`../03-licensing-and-cost/spending-policy-patterns.md`), decision times and exception expiry (`../04-governance-operating-model/approvals-and-exceptions.md`), ownerless resolution (`../04-governance-operating-model/agent-and-extension-lifecycle.md`), incident targets (`../05-security-compliance-responsible-ai/incident-response.md`), support targets (`../07-adoption-change/support-and-feedback.md`), onboarding and the Cowork module (`../07-adoption-change/training-curriculum.md`), service levels (`../08-integration-workflows/integration-operations.md`);
  - one sentence naming the baseline-relative measures (adoption rates, retention, survey, value change, reuse, unit cost including credits per Cowork task and per successful task) and that the business owner sets them at stage entry and records them with the baseline (link `value-measurement.md`);
  - benchmarks as context: Copilot Dashboard internal and external benchmarks (50 or more licenses; external cohorts of at least 20 companies) [S-141]; the Copilot headlines template (preview) [S-417];
  - edge case: a tenant below the license count a Copilot Dashboard feature needs → the fallback source or "not yet measurable", linking `data-sources.md`;
  - generic diagram `D-09-05` (status rule: reading → compare with threshold → on track, watch, act, no data; watch twice → act; no data twice → act; control KPI in act or no data → gate hold, linking `reviews-and-actions.md`);
  - deferred: "Organization-specific target values per scenario and business unit (deepen in an organization-specific annex, outside the North Star)".
- [X] T010 [US1] Create `docs/09-measurement-kpis/diagrams/targets-and-thresholds.drawio.svg` and embed it as `D-09-06` (depends on T009):
  - **Boundaries**:
    - control sources: Microsoft Purview (labeled shape), Microsoft Entra ID (icon), Microsoft Agent 365 (icon), Monitor (icon), admin center cost management (labeled shape);
    - North Star thresholds (`Clipboard Task List` glyph): stage by risk tier;
    - business owner (`People` glyph) with baseline-relative targets;
    - Copilot Dashboard (labeled shape) benchmarks;
    - KPI scorecard (`Data Bar Vertical` glyph) with status;
    - AI council (`People Team` glyph).
  - **Numbered steps**:
    1. Control readings arrive from Purview, Entra, Agent 365, Monitor, and cost management.
    2. Each reading is compared with its stage threshold and, for SEC, REL, and GOV, its tier variant.
    3. Inside the tolerance band the status is watch; beyond it, act.
    4. The business owner sets baseline-relative targets at stage entry.
    5. Benchmarks appear as context only (50 or more licenses).
    6. Status goes to the review; a control KPI in act holds the gate.
- [X] T011 [US1] Register and resolve in `docs/10-roadmap-maturity/index.md`, `docs/04-governance-operating-model/policy-framework.md`, `docs/07-adoption-change/support-and-feedback.md`, `docs/07-adoption-change/training-curriculum.md`, `docs/08-integration-workflows/network-runbook.md`, and `docs/12-appendix/` (depends on T007–T010):
  - in `docs/10-roadmap-maturity/index.md`, replace "Deferred: numeric thresholds per KPI and use-case tier (deepen in 09-measurement-kpis)" with `- Thresholds per KPI, stage, and risk tier: [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md).`, keeping "Deferred: sample evidence pack templates per gate (deepen in 10-roadmap-maturity)";
  - in `docs/04-governance-operating-model/policy-framework.md`, replace "Budget variance above *x*% (COS-O)" with "Budget variance beyond the COS-O threshold ([Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md))";
  - in `docs/07-adoption-change/support-and-feedback.md`, replace "Deferred: Support volume and resolution KPI definitions (deepen in 09-measurement-kpis)" with a pointer to `kpi-catalog.md` (ADO-L, ADO-O) and `targets-and-thresholds.md`, keeping the test sets entry;
  - in `docs/07-adoption-change/training-curriculum.md`, replace "Deferred: training completion targets and KPI baselines (deepen in 09-measurement-kpis)" with a pointer to `kpi-catalog.md` (ADO-L) and `targets-and-thresholds.md`, and add "Deferred: Organization-specific learning paths and learning system integration (deepen in an organization-specific annex, outside the North Star)";
  - in `docs/08-integration-workflows/network-runbook.md`, replace "Deferred: Network readiness KPIs (deepen in 09-measurement-kpis)" with a pointer to `kpi-catalog.md` (REL-L), and add "Deferred: Tenant-specific proxy and firewall configurations (deepen in an organization-specific annex, outside the North Star)";
  - append `D-09-03` to `D-09-06` at the end of `docs/12-appendix/diagram-index.md` (after D-08-25) with the session-local helper `diagidx_005.py`;
  - add the new source ids cited by the US1 pages (for example S-402, S-412, S-417, S-420, S-445, S-465) with `sources_008.py add`, and `Used in` 09 for reused sources (for example S-082, S-100, S-106, S-112, S-158, S-161, S-182, S-225, S-226, S-255, S-256, S-369, S-382, S-395).
- [X] T012 [US1] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US1 files (keeping broken links to sibling section 09 pages, per the Links rule), and run SC-001 and SC-007 from `specs/008-measurement-kpis/quickstart.md`

**Checkpoint**: US1 complete and independently reviewable (MVP)

---

## Phase 4: User Story 2 - Baseline and measure business value (Priority: P1)

**Goal**: Business owners and program leads get a value method that records baselines, compares waves, labels each value signal, and relates value to cost.

**Independent Test**: For one scenario (a customer briefing) and one workflow (supplier onboarding), a reader defines the baseline, comparison approach, data sources, measurement window, and the value report (spec US2, SC-002).

- [X] T013 [US2] Create `docs/09-measurement-kpis/value-measurement.md` (audience: business owner, program lead, finance partner, cost owner); add a `length-justification` only if the page exceeds 900 words. It covers:
  - Microsoft's method in short [S-460], [S-461], [S-458]: usage alone doesn't prove improvement; a baseline in the business system of record; a 90-day target with an owner; the same source and method after go-live; conversion to money with a finance-approved method; measured and modeled values kept separate; three questions before recommending (where the result came from, what else contributed, what remains uncertain); four figures (actual costs, financial value, payback period, additional investment);
  - the value study design table "Element | North Star default | Microsoft guidance or fact" with rows metric and source; baseline window; outcome window; comparison; sample rule; result label; re-baselining; reporting checklist (the defaults for windows, comparison, sample rule, and re-baselining are labeled here, their home). The data-model "Baseline and value study" fields are the record: scenario or workflow, metric, unit, data source, baseline window, outcome window, comparison approach, sample, version ("Original or re-measured, with trigger (material change or 12 months)"), value signals, optional value-to-cost;
  - edge cases as short bullets: a scenario already live without a baseline (the retrospective baseline rule); a pilot group too small (the sample rule); seasonal or organizational changes (record events in the study record, compare with the comparison wave in the same calendar window, avoid peak periods for the baseline, re-baseline after a material change);
  - Viva Insights reports: the impact report (4 weeks before and after each employee's first use; cohorts; directional) [S-415]; the business impact report (monthly outcome upload [S-422], up to 5 metrics, at least 65 Copilot and 65 non-Copilot users, differences not tested for significance, labeled directional, with the percentile and license Verification conflict) [S-416]; the Insights Analyst role [S-423]; the employee experience outcomes report (Glint) [S-419];
  - the value signals table "Class | Example | Can show | Can't prove | Status" from research R5, with self-reported surveys labeled self-reported and combined with business-system data (edge case: inflated self-reports);
  - the survey default (North Star default, home here): the four Copilot impact statements verbatim [S-431]; Viva Pulse where licensed [S-432], [S-143]; otherwise the organization's survey tool with the same four statements, uploaded on a 0 to 100 scale [S-141]; no time-saved item ("not documented by Microsoft (verified 2026-11-23)");
  - Microsoft-estimated signals, each labeled an estimate with status: Copilot assisted hours (6 minutes per search, summary, or creation action; meeting duration for recaps; assisted value at a $72 per hour default that isn't saved between sessions; underestimated from 2025-06-01 to 2026-02-18) [S-141]; the Cowork Value tab (Frontier) [S-180]; Agent 365 Business Analytics AI value (Frontier) [S-447];
  - value reporting per scenario, workflow, and wave against the newest baseline, related to the section 03 unit economics without restating them (link `../03-licensing-and-cost/optimization-and-unit-economics.md`), labeled measured or directional;
  - the value-to-cost calculation (North Star default, home here) as numbered steps, then the two checks as one sentence;
  - a pointer: section 07 wave planning links here for the comparison-wave constraint (`../07-adoption-change/adoption-strategy.md`);
  - the Microsoft Scenario Library as a starting point for function and industry metrics [S-462];
  - generic diagram `D-09-07` (value study timeline: baseline weeks −4 to 0 → go-live → outcome weeks 9 to 12 → comparison wave goes live → report labeled measured or directional);
  - deferred: "Industry and function value metric catalogs (deepen in an organization-specific annex, outside the North Star)".
- [X] T014 [US2] Create `docs/09-measurement-kpis/diagrams/value-measurement.drawio.svg` and embed it as `D-09-08` (value evidence flow) (depends on T013):
  - **Boundaries**:
    - business systems: system of record (`Database` glyph) and time and quality study (`Clock` glyph);
    - Microsoft 365 tenant: Viva Pulse (labeled shape), Copilot Dashboard (labeled shape; assisted hours as an estimate), Viva Insights advanced analysis (labeled shape; business impact report with outcome upload);
    - program: value study record (`Clipboard Task List` glyph), finance partner (`People` glyph), section 03 unit economics (`Data Trending` glyph);
    - steering review (`People Team` glyph).
  - **Numbered steps**:
    1. The baseline is taken from the system of record over the 4 weeks before go-live.
    2. The Copilot impact survey runs in Viva Pulse.
    3. The outcome is measured in weeks 9 to 12.
    4. The comparison wave goes live after the outcome window.
    5. Optionally, the business impact report runs on uploaded outcomes (directional).
    6. Assisted hours are shown as context, labeled an estimate.
    7. The value-to-cost calculation uses the finance partner's rate.
    8. The checked result goes to the steering review.
- [X] T015 [US2] Register and resolve in `docs/07-adoption-change/` (five pages), `docs/08-integration-workflows/workflow-design.md`, and `docs/12-appendix/` (depends on T013, T014):
  - in `docs/07-adoption-change/adoption-strategy.md`, replace "Deferred: Value reporting per wave against baseline (deepen in 09-measurement-kpis)" with a pointer to `value-measurement.md`, add "Deferred: Organization-specific wave calendars and business unit sequencing (deepen in an organization-specific annex, outside the North Star)", and add one sentence to the wave plan subsection: "When a later wave is the value comparison group, it goes live only after the earlier wave's outcome window ([Value measurement](../09-measurement-kpis/value-measurement.md))." Don't restate the weeks;
  - in `docs/07-adoption-change/change-management.md`, replace "Deferred: Value reporting and baselines behind the progress reports (deepen in 09-measurement-kpis)" with a pointer to `value-measurement.md`;
  - in `docs/07-adoption-change/index.md`, replace "Deferred: KPI definitions, baselines, and value reporting for adoption (deepen in 09-measurement-kpis)" with a pointer to `kpi-catalog.md` and `value-measurement.md`, and add "Deferred: Adoption evidence templates per gate (deepen in 10-roadmap-maturity)";
  - in `docs/07-adoption-change/measuring-adoption.md`, replace "Deferred: Value reporting and baselines for adoption outcomes (deepen in 09-measurement-kpis)" with a pointer to `value-measurement.md`;
  - in `docs/07-adoption-change/personas-and-scenarios.md`, replace "Deferred: value baselines and targets per scenario (deepen in 09-measurement-kpis)" with a pointer to `value-measurement.md` and `targets-and-thresholds.md`, and add "Deferred: Industry-specific persona and scenario catalogs (deepen in an organization-specific annex, outside the North Star)";
  - in `docs/08-integration-workflows/workflow-design.md`, replace "Deferred: Workflow value baselines and KPIs (deepen in 09-measurement-kpis)" with a pointer to `value-measurement.md` and `kpi-catalog.md` (VAL-O);
  - append `D-09-07` and `D-09-08` to `docs/12-appendix/diagram-index.md`;
  - add the new source ids cited by the US2 pages (for example S-415, S-419, S-422, S-423, S-431, S-432, S-446, S-447, S-458, S-462) with `sources_008.py add`, and `Used in` 09 for reused sources (for example S-143).
- [X] T016 [US2] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US2 files, and run SC-002 from `quickstart.md`

**Checkpoint**: US1 and US2 (P1) complete

---

## Phase 5: User Story 3 - Set targets, review results, and act (Priority: P2)

**Goal**: The AI council, the program lead, and KPI owners turn readings into decisions: review cadence, corrective action per dimension, the gate hold rule, and the KPI extract for the section 10 evidence pack.

**Independent Test**: Given a reading that misses its threshold, a reader determines the status, owner, review forum, corrective action, and whether it holds a stage gate (spec US3, SC-003).

- [X] T017 [US3] Create `docs/09-measurement-kpis/reviews-and-actions.md` (audience: program lead, AI council, platform owner, security and compliance reviewer, cost owner, operations and support). It covers:
  - the review cadence (North Star default, home here) as the table "Review | Stage cadence | Section 04 home | Inputs | Decides" with rows operational review (operations review), program review (the program lead's "Roadmap, adoption, and measurement" decision right; a working review, not a new forum), and steering review (AI council, with inputs from the quarterly governance review), linking `../04-governance-operating-model/decision-rights-and-forums.md`; inputs are the KPI scorecard before Production and a store extract from Production (link `measurement-data-foundation.md`);
  - the corrective actions table "Dimension | Trigger | Decision owner | Action page" (trigger: act status; follow-up at the next review of the same cadence):
    - ADO: program lead → `../07-adoption-change/measuring-adoption.md` (re-enablement), `training-curriculum.md`, `champions-and-community.md`;
    - VAL: business owner with the program lead → `../07-adoption-change/personas-and-scenarios.md`, `../08-integration-workflows/workflow-design.md`;
    - QUA: platform owner → `../06-extensibility/testing-and-operations.md`, `../07-adoption-change/support-and-feedback.md`;
    - SEC: security and compliance reviewer → `../05-security-compliance-responsible-ai/oversharing-remediation.md`, `incident-response.md`;
    - REL: platform owner → `../06-extensibility/release-pipeline.md`, `../08-integration-workflows/integration-operations.md`;
    - COS: cost owner → `../03-licensing-and-cost/optimization-and-unit-economics.md`, `license-lifecycle.md`;
    - REU: platform owner → `../06-extensibility/publishing-and-catalog.md`;
    - GOV: platform owner → `../04-governance-operating-model/agent-and-extension-lifecycle.md`, `approvals-and-exceptions.md`;
  - the gate rule (North Star default, home here) as the table "KPI condition at the gate | Result | Release path"; state that it defines the "material KPI breach" of `../10-roadmap-maturity/index.md`; the release exception follows `../04-governance-operating-model/approvals-and-exceptions.md` and `../12-appendix/exception-template.md` (expiry per section 04, linked, not restated);
  - the KPI extract table "Field | Content": per named measure, the stage threshold (and tier for control KPIs), the stage-entry baseline, the last two readings with dates, status, source with status label, owner note, and corrective action; the program lead produces it; section 10 keeps the gate criteria and evidence pack templates;
  - threshold or calculation changes follow change control (link `kpi-catalog.md`);
  - generic diagram `D-09-09` (review and action loop: readings → status → operational, program, steering reviews → corrective action → re-measured; steering → gate decision, with the gate hold branch and the exception path);
  - deferred: "Sample evidence pack templates per gate, including the KPI extract layout (deepen in 10-roadmap-maturity)".
- [X] T018 [US3] Create `docs/09-measurement-kpis/diagrams/reviews-and-actions.drawio.svg` and embed it as `D-09-10` (evidence pack production) (depends on T017):
  - **Boundaries**:
    - measurement: KPI scorecard or store (`Data Bar Vertical` and `Database` glyphs);
    - reviews (`Calendar Month` glyph): operational, program, steering;
    - section 04 forums: operations review and AI council (`People Team` glyph);
    - records: decision log and exception register (`Document Bullet List` glyph);
    - action pages in sections 03 to 08 (`Clipboard Task List` glyph).
  - **Numbered steps**:
    1. Readings get a status in the scorecard or store.
    2. The operational review assigns corrective actions.
    3. The program review escalates cross-dimension items.
    4. The program lead produces the KPI extract for the evidence pack.
    5. The AI council decides the gate at the steering review.
    6. A control KPI in act or without data holds the gate.
    7. A time-limited section 04 exception with an expiry can release it.
    8. Actions are re-measured at the next review.
- [X] T019 [US3] Register and resolve in `docs/10-roadmap-maturity/index.md`, `docs/04-governance-operating-model/monitoring-and-improvement.md`, and `docs/12-appendix/` (depends on T017, T018):
  - in `docs/10-roadmap-maturity/index.md`, after "A material KPI breach or critical finding holds or reverts it.", add "The [gate hold rule](../09-measurement-kpis/reviews-and-actions.md) defines a material KPI breach: a control KPI (security and compliance, reliability, governance) in act or without data holds the gate; any other named KPI in act or without data goes to the AI council." (analysis decision 2026-11-23) Keep the page's `length-justification` accurate;
  - in `docs/04-governance-operating-model/monitoring-and-improvement.md`, change "Definitions and thresholds: [Measurement and KPIs](../09-measurement-kpis/index.md)." to link `kpi-catalog.md`, `targets-and-thresholds.md`, and `reviews-and-actions.md`, and change "KPI definitions live in [Measurement and KPIs](../09-measurement-kpis/index.md)" to link `kpi-catalog.md` (T037 skips this page);
  - append `D-09-09` and `D-09-10` to `docs/12-appendix/diagram-index.md`;
  - add any new source ids cited by the US3 page with `sources_008.py add`, and `Used in` 09 for reused sources.
- [X] T020 [US3] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US3 files, and run SC-003 from `quickstart.md`

---

## Phase 6: User Story 4 - Build the measurement data foundation (Priority: P2)

**Goal**: Platform owners and cost owners know every Microsoft measurement source (data, status, license, minimum group size, latency, history, role, export) and how sources combine into the scorecard and, from Production, the consolidated measurement data store.

**Independent Test**: For every measure in the pilot set, a reader names the data source, least-privilege role, data latency, and export option (spec US4, SC-004).

- [X] T021 [P] [US4] Create `docs/09-measurement-kpis/data-sources.md` (audience: platform owner, cost owner, security and compliance reviewer, program lead), with a `length-justification` (the source catalog needs status, license, latency, history, role, and export per source in one place for least-privilege setup). It covers:
  - four source tables "Source | Data | Status (date) | License | Minimum group | Latency | History | Role | Export | Snapshot or load" (data-model "Data source"), with the facts of research R7 to R10:
    - Microsoft 365 admin center: Copilot usage report [S-182]; Copilot Chat usage report [S-158]; Cowork usage report (Value tab Frontier) [S-180], [S-221]; Agents usage report (preview; the old report deprecated) [S-256], [S-464]; Adoption Score AI adoption with group aggregates (off by default, hidden below 10 people) [S-161], [S-402], [S-403], [S-404]; the Graph Copilot usage reports API (v1.0 CSV, beta JSON; summary and trend loadable, user detail never loaded) [S-405], [S-406], [S-407], [S-408], [S-409]; the Copilot Credits report for unlicensed Copilot Chat pay-as-you-go [S-439];
    - Viva Insights: Copilot Dashboard (license tiers, 28-day window, up to 6 days delay, 6-month trends; export preview) [S-141], [S-411]; advanced analysis and Power BI templates (2 to 3 days, 13 months) [S-287], [S-414], [S-418], [S-421]; Viva Pulse [S-143], [S-433]; Consumption Dashboard and its export (preview, 2 to 8 days lag; credits and sessions per person, service, and day; no task counts; analysts with global partition access or Global Administrators) [S-184], [S-429]; custom consumption query (generally available, worldwide only; auto-refresh; output to Azure Data Lake or Power BI; no task counts; Learn also calls the Consumption Dashboard "AI Cost Dashboard", mentioned once) [S-428], [S-467]; the statement that unlicensed Copilot Chat usage has no API and is only in the audit log [S-466]; Agent Dashboard (preview views) [S-413];
    - cost: admin center cost management (refresh every 2 to 4 hours; asynchronous export) [S-065], [S-064]; Copilot Cost Management API (beta) [S-380], [S-435], [S-436]; Azure Cost Management (about 24 hours for pay-as-you-go; 8 to 24 hours; scheduled exports, 13 months) [S-437], [S-438], [S-440], [S-441];
    - Agent 365 and Purview: Agent 365 registry and activity (30-day observability retention) [S-082], [S-278], [S-382], [S-442]; connected platforms (manual sync; deletion reconciliation not guaranteed) [S-443]; third-party agent observability (Frontier) [S-444]; Package Management API [S-445]; Purview audit [S-103], [S-454], [S-455], [S-456], [S-457] (measurement uses the monthly Graph audit query; the 7-day Management Activity API is only a near-real-time option for section 05 security monitoring, analysis decision 2026-11-23); the Consumption Dashboard export also feeds COS-O credits per Cowork task from Production; data security posture management [S-112], [S-106], [S-448], [S-449]; communication compliance [S-226], [S-450]; Insider Risk Management [S-225], [S-452]; the Conditional Access insights workbook [S-465];
  - in "Minimum group": Copilot Dashboard default 10, at least 5 [S-154]; Adoption Score groups under 10 hidden [S-404]; admin center reports: names concealed by default [S-159]; Pulse minimum recipients 3 to 25 [S-433];
  - in "Role", the least-privilege role per source: Usage Summary Reports Reader (no user details), Reports Reader or AI Administrator for user detail [S-159]; AI Report Reader [S-402]; Insights Analyst [S-423]; delegated Copilot Dashboard access [S-412]; AI Reader or Global Reader for cost [S-064]; Global Reader, AI Reader, or Reports Reader for Agent 365 [S-089]; Purview Data Security AI Viewer [S-449]; Audit Reader [S-455] (Insights Analyst and Audit Reader held by named members of the platform owner's team, linking `measurement-data-foundation.md`); Security Reader with workspace access for the Conditional Access workbook [S-465]; the Azure cost reader role is the organization's choice;
  - in "Snapshot or load": the snapshot cadence and load path from `measurement-data-foundation.md` (direct, restricted load step, or never loaded), linked, not restated as a default;
  - the platform contribution table "Platform | Measurement contribution | KPIs | License (03) | Status" for Microsoft Agent 365 (inventory, ownership, agent activity; GOV, REU, ADO) and Microsoft Purview (posture, DLP and communication compliance matches, risky AI usage, audit; SEC, plus the agent and plugin aggregate), linking `measurement-data-foundation.md` for the Purview audit role and `../03-licensing-and-cost/` for licensing (FR-022). Microsoft positions audit for compliance and security auditing and reports for adoption [S-142];
  - integration telemetry from section 08: Azure Monitor and Application Insights [S-369], [S-395] and integration records (link `../08-integration-workflows/integration-operations.md`);
  - verify on Learn, and in the product if available, whether report name concealment applies to the Cowork usage report and its CSV, and state the result with the date; if Microsoft doesn't document it, write "not documented by Microsoft (verified <date>)" and assume concealment applies, so Cowork tasks by group need the section 07 privacy approval (analysis decision 2026-11-23);
  - edge cases as short bullets: a tenant below the license count for a Copilot Dashboard feature (fallbacks: admin center tenant totals; the Dashboard basic tier's group metrics; the survey in the organization's tool; otherwise "not yet measurable"); a preview or beta source with its generally available fallback;
  - the Verification conflicts for roles, Adoption Score maximum, currency, pseudonymization, delegation, and the Graph audit enum;
  - known limitations including government and sovereign cloud caveats: Adoption Score not in GCC, GCC High, or DoD [S-402]; Copilot Dashboard export not in GCC [S-411]; the Graph audit query API in the global cloud only [S-457]; Adaptive Protection not in US Government cloud [S-453];
  - generic diagram `D-09-11` (source categories: usage and adoption; value and sentiment; cost; inventory and agents; security and compliance; reliability; owner-supplied → KPI scorecard);
  - deferred: "Government and sovereign cloud availability of measurement sources (deepen in 12-appendix)".
- [X] T022 [US4] Create `docs/09-measurement-kpis/diagrams/data-sources.drawio.svg` and embed it as `D-09-12` (Microsoft measurement sources) (depends on T021):
  - **Boundaries**:
    - Microsoft 365 tenant, containing: Microsoft 365 admin center (labeled shape: Copilot, Copilot Chat, Cowork, and Agents (preview) usage reports, Adoption Score, cost management) with the Microsoft Graph reports API (labeled shape); Microsoft Viva Insights (labeled shape: Copilot Dashboard, advanced analysis templates, Consumption Dashboard, Viva Pulse); Microsoft Agent 365 (icon: registry, activity kept 30 days); Microsoft Purview (labeled shape: audit, data security posture, communication compliance, Insider Risk Management);
    - Microsoft Entra ID (icon) with Entra Identity Roles and Administrators (icon) for least-privilege report roles, and the Conditional Access insights workbook with Log Analytics Workspaces (icon);
    - the organization's Azure subscription: Cost Management and Cost Export (icons).
  - **Numbered steps**:
    1. Report readers get least-privilege Entra roles.
    2. Admin center reports export CSV; Graph returns usage summary and trend.
    3. Viva Insights templates export through the Power BI connector or Fabric.
    4. The Consumption Dashboard export (preview) gives Cowork credits and tasks.
    5. Cost management exports, and the Cost Management API (beta) returns daily records.
    6. Azure Cost Management runs scheduled exports for pay-as-you-go.
    7. Agent 365 exports the registry; the Package Management API lists agents and tools.
    8. Purview reports give control counts; audit exports go to the restricted load step.
- [X] T023 [P] [US4] Create `docs/09-measurement-kpis/measurement-data-foundation.md` (audience: platform owner, program lead, cost owner, finance partner, security and compliance reviewer); add a `length-justification` only if the page exceeds 900 words. It covers:
  - the data foundation stages table "Stage | How sources combine | Evidence of record | Owner" with the staged foundation (North Star default, home here); the scorecard reading fields per data-model "KPI scorecard reading";
  - store ownership and contents (North Star default, home here), with quarterly access reviews under the section 04 access reviews (link `../04-governance-operating-model/decision-rights-and-forums.md`) using Microsoft Entra access reviews [S-202];
  - the store inputs table "Input | Method (status) | Load path (direct, restricted load step, never loaded) | Identity | Fallback | Cadence" (Identity: the managed identity of the pull, or the named role holder for Viva Insights queries) with rows: Graph Copilot usage summary and trend (direct) [S-407], [S-408]; Viva Insights queries through Fabric Dataflow Gen2 with scheduled refresh (drop zone, restricted load step) [S-427]; the custom consumption query with auto-refresh to Azure Data Lake (drop zone, restricted load step) [S-428], [S-467]; the monthly Cowork CSV (manual upload through the drop zone, restricted load step; tenant totals, by group only with privacy approval of identifiable reports) [S-180]; the derived Cowork active and retained users with their monthly reconciliation; the Consumption Dashboard export (preview; manual fallback through the drop zone) [S-429]; tenant-level readings for the reports without an API (owner-supplied) [S-466]; Cost Management API group and service records (beta; direct; fallback admin center export) [S-435]; Azure scheduled cost exports (direct) [S-440]; Agent 365 registry export or Package Management API (direct) [S-082], [S-445]; Purview report counts (direct) and the monthly Graph audit query (restricted load step) [S-457]; integration telemetry (direct) [S-369]; owner-supplied records and the scorecard history (direct); never loaded: the Copilot usage report user table and the Copilot Dashboard export;
  - the restricted load step (North Star default, home here) as numbered steps: pull into the landing area; aggregate at the section 07 minimum (the source's own threshold or 10 people, whichever is higher; Viva default 10, at least 5 [S-154]); merge agents with fewer than 10 distinct users into "other agents"; load the aggregate; delete the raw extract right after success and at the latest 7 days after extraction; log every deletion; repeat a failed aggregation with a new pull (analysis decision 2026-11-23);
  - the drop zone, reports without an API, and automation classification (North Star defaults, home here);
  - pull identities (North Star default, home here) and the measurement data protection table "Location | Label (section 05) | Access | Logging and review" with rows restricted landing area (with its drop zone), store, report views, and the restricted Power BI analyst workspace (analysis decision 2026-11-23);
  - the Purview audit role (North Star default, home here): the breakdown uses `AgentId`, `AgentName`, `AISystemPlugin`, and `AppHost` [S-103]; facts: Audit (Standard) keeps 180 days and custom policies extend retention with E5 or the 10-year add-on [S-454]; portal export up to 50,000 rows (Standard) or 1,000,000 (Premium) [S-455]; the Management Activity API keeps 7 days of content and is therefore not used for measurement [S-456]; the monthly Graph audit query with `AuditLogsQuery.Read.All` (recorded exception) and its Verification conflict [S-457];
  - the snapshot cadence (North Star default, home here), naming the short-history sources: Agent 365 observability 30 days [S-442]; posture trend 30 days [S-112]; Agents usage report 7 or 30 days [S-256]; audit is queried monthly against its 180-day retention [S-454];
  - the cost pipeline (North Star default, home here; resolves the section 03 deferred entries): Cost Management API facts (beta, not supported in production; one completed UTC day per call; paging isn't a point-in-time snapshot; 503 isn't zero consumption; no per-agent or per-policy report) [S-435], [S-436]; Cowork credits appear in Azure under the "Microsoft Copilot Studio" service and capacity packs don't appear in Azure; reconcile with the monthly bill [S-437]; the unit economics workbook reads the store (link `../03-licensing-and-cost/optimization-and-unit-economics.md`); showback stays in `../03-licensing-and-cost/usage-tracking-and-showback.md`;
  - report templates: Viva Insights Power BI templates (adoption, impact, business impact, employee experience outcomes generally available; headlines and latest usage snapshot preview) [S-414], [S-415], [S-416], [S-417], [S-418], [S-419] with the Insights Analyst role [S-423], used only in the restricted analyst workspace (data protection default); the Microsoft 365 usage analytics app documents no Copilot coverage [S-463]; the six views in the organization's reporting tool (link `reporting-views.md`); the store technology is the organization's choice;
  - edge cases as short bullets: cost data arrives late (reviews use the documented latency); beta automation has a manual fallback; measurement data location follows the residency guidance (link `../05-security-compliance-responsible-ai/compliance-and-privacy.md`, `../08-integration-workflows/tenant-and-environments.md`);
  - generic diagram `D-09-13` (staged foundation: Foundation and Controlled pilot, manual scorecard as evidence of record → Production, store with snapshots and the restricted load step → Scale and Agentic enterprise, views on the store);
  - deferred: "Automation of source snapshots and the restricted load step (deepen in 11-continuous-evaluation)" and "Store implementation on the organization's chosen technology (deepen in an organization-specific annex, outside the North Star)".
- [X] T024 [US4] Create `docs/09-measurement-kpis/diagrams/measurement-data-foundation.drawio.svg` and embed it as `D-09-14` (Production data flow with the restricted load step) (depends on T023):
  - **Boundaries**:
    - Microsoft 365 tenant: admin center (labeled shape: cost management, Graph usage summary and trend), Viva Insights (labeled shape), Microsoft Agent 365 (icon), Microsoft Purview (labeled shape);
    - the organization's Azure subscription (the organization's choice; shown as an example): Cost Management and Cost Export (icons); Application Insights and Log Analytics Workspaces (icons) for integration telemetry;
    - the organization's measurement environment (the organization's choice): Entra Managed Identities (icon) for the pull identities and the separate load-step identity; restricted landing area (Storage Accounts icon; highest confidential label; raw extracts deleted within 7 days), restricted load step (labeled neutral shape with the `Lock Shield` glyph), consolidated measurement data store (`Database` glyph), reporting tool (`Chart Multiple` glyph), unit economics workbook (`Data Trending` glyph);
    - Microsoft Entra ID (icon) for access per view and Microsoft Entra ID Governance (icon) for quarterly access reviews;
    - owner-supplied records (`Clipboard Task List` glyph).
  - **Numbered steps**:
    1. Managed identities run each pull; the Cost Management API (beta) delivers daily group and service records, with the admin center export as the fallback.
    2. Azure Cost Management delivers scheduled exports.
    3. Graph delivers Copilot usage summary and trend.
    4. Row-level extracts (audit, Viva Insights queries, the consumption query, the Cowork CSV) enter the restricted landing area through the drop zone.
    5. The restricted load step aggregates at the section 07 minimum and deletes the raw extract within 7 days.
    6. Short-history sources are snapshotted weekly or monthly.
    7. Owner-supplied records and the scorecard history are loaded.
    8. The store feeds the reports and the unit economics workbook; store and views are labeled Confidential, and access is by Entra group, logged, and reviewed quarterly.
- [X] T025 [US4] Register and resolve in `docs/03-licensing-and-cost/` (three pages) and `docs/12-appendix/` (depends on T021–T024):
  - in `docs/03-licensing-and-cost/index.md`, replace "Deferred: automated showback exports through the Copilot Cost Management API, currently beta (deepen in 09-measurement-kpis)" with a pointer to `../09-measurement-kpis/measurement-data-foundation.md`, and add "Deferred: Moving the showback export from the beta Copilot Cost Management API to a generally available API (deepen in 11-continuous-evaluation)";
  - in `docs/03-licensing-and-cost/optimization-and-unit-economics.md`, replace "Deferred: unit economics workbook on the Copilot Cost Management API (deepen in 09-measurement-kpis)" with a pointer to `measurement-data-foundation.md`, keeping the support cost allocation entry;
  - in `docs/03-licensing-and-cost/usage-tracking-and-showback.md`, replace "Deferred: automated pipeline from the Copilot Cost Management API to a finance data store (deepen in 09-measurement-kpis)" with a pointer to `measurement-data-foundation.md`, keeping the chargeback entry;
  - refresh the notes of S-142 (page dated 2025-09-16; partly stale: lists only AI Administrator and describes a "Top agents" element missing from the current usage report), S-180 (user table from 2026-04-01 with total tasks per user; no latency stated; tasks are conversation threads; no API), S-184 (Organization and Job function filters; delegation through Combined access per S-412; export preview per S-429), and S-256 (excludes Cowork; within an hour; 7 or 30 days), each with retrieval date 2026-11-23;
  - append `D-09-11` to `D-09-14` to `docs/12-appendix/diagram-index.md`;
  - add the new source ids cited by the US4 pages (for example S-403, S-404, S-405 to S-411, S-413, S-414, S-418, S-421, S-425 to S-429, S-433, S-466, S-467, S-436 to S-441, S-443, S-444, S-448 to S-457, S-463, S-464) with `sources_008.py add`, and `Used in` 09 for reused sources (for example S-024, S-064, S-081, S-089, S-142, S-154, S-159, S-202, S-221, S-229, S-236, S-278, S-287, S-380, S-381).
- [X] T026 [US4] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US4 files, and run SC-004 from `quickstart.md`

---

## Phase 7: User Story 5 - Protect privacy and trust in measurement (Priority: P2)

**Goal**: Security and compliance reviewers and program leads get measurement rules that employees can trust, applied to every KPI report on top of the section 07 reporting privacy default.

**Independent Test**: For a value study that collects time-savings data from a team of 12 people, a reader states the reporting level, notice, access, retention, and whether a works council review is needed (spec US5, SC-005).

- [X] T027 [US5] Create `docs/09-measurement-kpis/measurement-privacy.md` (audience: security and compliance reviewer, program lead, platform owner, business owner). It covers:
  - a link to the section 07 reporting privacy default (group-level reporting, minimum group size, report name concealment) in `../07-adoption-change/measuring-adoption.md`, without restating it (DR-080);
  - the rules table "Rule | Applies to | North Star default or link | Owner" (data-model "Measurement privacy rule": reporting level "Group level at or above the section 07 minimum (the source's own threshold or 10 people, whichever is higher)"; classification per the data-model "classification" row; purpose "Named per data set; never individual evaluation or ranking"; per-user use "Only the section 03 license review and section 05 investigations"; access "Least privilege; quarterly access review for the store"), with rows:
    - no individual evaluation or ranking (North Star rule, no exceptions);
    - per-user uses only for the section 03 license review (`../03-licensing-and-cost/license-lifecycle.md`) and section 05 investigations (`../05-security-compliance-responsible-ai/incident-response.md`) (North Star rule, no exceptions);
    - survey and time-study data: voluntary participation, announced in the measurement notice, group-level reporting; the section 05 privacy assessment decides the legal basis, including any consent requirement (analysis decision 2026-11-23);
    - purpose and access: a named purpose per data set; least privilege; the store holds group-level data only, and row-level extracts pass only through the restricted load step (link `measurement-data-foundation.md`);
    - retention (North Star default, home here): 3 years aggregated and 90 days for raw responses; raw row-level extracts follow the restricted load step deletion rule (link `measurement-data-foundation.md`, no label here);
    - data protection: link the measurement data protection table in `measurement-data-foundation.md`;
    - transparency (North Star default, home here), through `../07-adoption-change/communication-templates.md` and `change-management.md`;
    - works council and employee representative consultation where required (link `../05-security-compliance-responsible-ai/compliance-and-privacy.md`); Microsoft names local works council approval for advanced analysis [S-155];
    - the identification policy (North Star default, home here) [S-430];
  - Microsoft facts: report names concealed by default, changed only by a Global Administrator, and audited [S-159]; Viva minimum group size default 10, at least 5 [S-154]; differential privacy and masking in advanced analysis [S-155]; Pulse results only after the Pulse closes, with minimum recipients 3 to 25 [S-434], [S-433]; end-user opt-out doesn't apply to Copilot usage data [S-424]; cost management evaluates agent cost, not user performance [S-065]; "not designed to enable employee evaluation" applies to personal insights only [S-459]; Copilot itself is restricted from inferences about an employee's performance [S-232]; a general Microsoft statement against evaluating employees with usage data is "not documented by Microsoft (verified 2026-11-23)"; the communication compliance pseudonymization Verification conflict [S-226], [S-451];
  - a worked case for a value study in a team of 12: directional under the sample rule, above the default minimum group size of 10, notice before collection, analyst access only, raw responses deleted 90 days after the window, works council check where required;
  - edge cases as short bullets: a group below the minimum size is merged with a neighboring group or suppressed; a request to rank or evaluate individuals is rejected; a works council or privacy assessment blocks a source → an aggregate or alternative source, or the measure stays unmeasured with the reason recorded; a view that needs per-user data is restricted to the roles these rules allow;
  - generic diagram `D-09-15` (privacy flow: data set → purpose named → notice → collect → in-product aggregation or restricted load step → group-level report at or above the minimum size → deletion at retention end; a separate per-user branch only for the license review and investigations);
  - deferred: "Country-specific works council and employee representative requirements (deepen in 05-security-compliance-responsible-ai)".
- [X] T028 [US5] Create `docs/09-measurement-kpis/diagrams/measurement-privacy.drawio.svg` and embed it as `D-09-16` (product privacy controls) (depends on T027):
  - **Boundaries**:
    - Microsoft 365 tenant: admin center (labeled shape: report name concealment, Global Administrator only, audited); Viva Insights (labeled shape: minimum group size; identification policy not created); Viva Pulse (labeled shape: confidential results, minimum recipients); Microsoft Purview (labeled shape: audit of concealment changes);
    - the organization's measurement environment: restricted load step (`Lock Shield` glyph), consolidated measurement data store (`Database` glyph, group-level only);
    - Microsoft Entra ID (icon) and Microsoft Entra ID Governance (icon) for access and quarterly reviews;
    - employees (`People Audience` glyph);
    - per-user path to the section 03 license review and section 05 investigations (`Document Lock` glyph).
  - **Numbered steps**:
    1. Employees get the measurement notice before collection.
    2. Admin center reports conceal names.
    3. Viva Insights applies the minimum group size.
    4. Viva Pulse keeps responses confidential.
    5. Row-level extracts are aggregated at the section 07 minimum and deleted within 7 days in the restricted load step.
    6. The store holds group-level data labeled Confidential, with access by Entra group, logged, and reviewed quarterly.
    7. Per-user data is used only for the license review and investigations.
    8. Employees get a quarterly organization-level summary.
- [X] T029 [US5] Register and resolve in `docs/07-adoption-change/measuring-adoption.md` and `docs/12-appendix/` (depends on T027, T028):
  - in `docs/07-adoption-change/measuring-adoption.md`, add one pointer sentence where the reporting privacy default is set: "Measurement privacy rules beyond adoption reporting: [Measurement privacy](../09-measurement-kpis/measurement-privacy.md)." Don't restructure the page;
  - append `D-09-15` and `D-09-16` to `docs/12-appendix/diagram-index.md`;
  - add the new source ids cited by the US5 page (for example S-433, S-434, S-459) with `sources_008.py add`, and `Used in` 09 for reused sources (for example S-154, S-159, S-226, S-232).
- [X] T030 [US5] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US5 files, and run SC-005 from `quickstart.md`

---

## Phase 8: User Story 6 - Report to each audience (Priority: P3)

**Goal**: Six audiences get reporting views that answer their questions without exposing more data than needed.

**Independent Test**: For each of the six audiences, a reader names the view's KPIs, sources, cadence, and who may access it (spec US6, SC-006).

- [X] T031 [US6] Create `docs/09-measurement-kpis/reporting-views.md` (audience: program lead, AI council, business owner, cost owner, security and compliance reviewer, operations and support). It covers:
  - the views table "View | Audience | KPIs | Sources | Cadence | Owner | Access level" with the six views of research R12 (data-model "Reporting view": access level "Roles or groups; business owners see their own scope only"; breakdowns "Wave, business unit, role, agent (where the source supports it)"; benchmarks "Context only, in the executive and program views, with license requirement"); cadence links `reviews-and-actions.md`; every view is labeled Confidential and its access is logged (link the data protection table in `measurement-data-foundation.md`); the Viva Insights Power BI templates are not views, and stay in the restricted analyst workspace; the cost and operations views show credits per Cowork session by group, labeled sessions;
  - per view, one short paragraph: executive and steering (one status per dimension, value per wave, unit cost, gate readiness, benchmarks as context with the 50-license requirement [S-141]); program (all 16 KPIs by wave, business unit, and agent); business owner value (own scope only); cost (COS-L, COS-O, showback linked to `../03-licensing-and-cost/usage-tracking-and-showback.md`, credits per agent and per Cowork task); security and compliance (SEC and GOV); operations (REL, QUA, support, network readiness, integration service levels and usage), which resolves the deferred integration, service-level, and usage dashboards, network readiness KPIs, and support KPIs, linking `../08-integration-workflows/integration-operations.md`, `reference-designs.md`, `network-runbook.md`, and `../07-adoption-change/support-and-feedback.md`;
  - the agent breakdown where the source supports it: Agents usage report (preview) [S-256], Agent 365 activity [S-382], cost management Agent view [S-065], and the audit aggregate (link `measurement-data-foundation.md`);
  - per-user data: no view in the store holds it; the section 03 license review stays in the admin center with the roles in `data-sources.md`, and investigations stay in Purview under section 05 (link `measurement-privacy.md`);
  - delivery: before Production, in-product reports plus the KPI scorecard; from Production, views in the organization's reporting tool on the store; leaders can also get delegated Copilot Dashboard access [S-412];
  - generic diagram `D-09-17` (audiences and access: store and in-product reports → six views → Entra groups per view → audiences; business owner scope filter);
  - deferred: "Report layouts in the organization's reporting tool (deepen in an organization-specific annex, outside the North Star)".
- [X] T032 [US6] Create `docs/09-measurement-kpis/diagrams/reporting-views.drawio.svg` and embed it as `D-09-18` (views on the store with Entra groups) (depends on T031):
  - **Boundaries**:
    - the organization's measurement environment: consolidated measurement data store (`Database` glyph), reporting tool (`Chart Multiple` glyph, the organization's choice), six views (`Data Bar Vertical` glyphs);
    - Microsoft Entra ID (icon: one security group per view) and Microsoft Entra ID Governance (icon: access reviews);
    - Microsoft 365 tenant: Copilot Dashboard (labeled shape: delegated access, benchmarks with 50 or more licenses), admin center (labeled shape: per-user license review only, section 03);
    - audiences (`People Team` and `People Audience` glyphs).
  - **Numbered steps**:
    1. The store feeds the reporting tool.
    2. Each view is shared with one Entra group.
    3. The business owner view is filtered to the owner's scope.
    4. The executive view adds Copilot Dashboard benchmarks as context.
    5. The operations view adds integration telemetry and support records.
    6. The per-user license review stays in the admin center.
    7. Access to every view is reviewed quarterly.
- [X] T033 [US6] Register and resolve in `docs/08-integration-workflows/` (three pages) and `docs/12-appendix/` (depends on T031, T032):
  - in `docs/08-integration-workflows/index.md`, replace "Deferred: Integration KPI dashboards (deepen in 09-measurement-kpis)" with a pointer to `../09-measurement-kpis/reporting-views.md`, keeping the rollout sequencing entry;
  - in `docs/08-integration-workflows/integration-operations.md`, replace "Deferred: Integration service-level dashboards (deepen in 09-measurement-kpis)" with a pointer to `reporting-views.md`, and add "Deferred: Organization-specific service level agreements and support contracts for custom integration components (deepen in an organization-specific annex, outside the North Star)";
  - in `docs/08-integration-workflows/reference-designs.md`, replace "Deferred: Integration usage dashboards (deepen in 09-measurement-kpis)" with a pointer to `reporting-views.md`, keeping the vendor-specific entry;
  - append `D-09-17` and `D-09-18` to `docs/12-appendix/diagram-index.md`;
  - add any new source ids cited by the US6 page with `sources_008.py add`, and `Used in` 09 for reused sources.
- [X] T034 [US6] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US6 files, and run SC-006 from `quickstart.md`

---

## Phase 9: Section Overview and Cross-Cutting Updates

**Purpose**: Rewrite the overview, replace the old diagrams, move KPI definition links, and update shared files

- [X] T035 Rewrite `docs/09-measurement-kpis/index.md` completely as the section overview per `contracts/measurement-page.md` (audience: program lead, platform owner, business owner, security and compliance reviewer, cost owner, AI council). It contains:
  - a summary and scope statement (Copilot Studio out of scope; commercial cloud; Agent 365 and Purview covered where they supply measurement data);
  - the measurement model at a glance: define (catalog) → baseline (value) → measure (sources, foundation) → status (targets) → review and act (reviews) → gate (section 10) → report (views), with privacy across all steps;
  - the North Star measurement principles as one list, each linking its home page: outcomes over usage (`targets-and-thresholds.md`); one definition and one source of record per measure (`kpi-catalog.md`); compare before claiming value, and label estimates as estimates (`value-measurement.md`); control KPIs hold gates (`reviews-and-actions.md`); a staged, group-level data foundation (`measurement-data-foundation.md`); never evaluate individuals (`measurement-privacy.md`);
  - a reading path table "Question | Page" linking all eight pages with the question each answers, covering the five SC-010 questions ("How is ADO-O calculated?" → `kpi-catalog.md`; "How do we prove Cowork saves time?" → `value-measurement.md`; "What threshold holds the pilot gate?" → `targets-and-thresholds.md` and `reviews-and-actions.md`; "Which role can see per-user Copilot data?" → `data-sources.md` and `measurement-privacy.md`; "Where do integration service levels show up?" → `reporting-views.md`);
  - the dimension owner table "Dimension | KPI ids | Owner | Home section", linking `kpi-catalog.md` as the home of the ownership default (no label here);
  - key recommendations;
  - known limitations: beta, preview, and Frontier sources with dates (Cost Management API, Agents usage report, Copilot Dashboard export, Consumption Dashboard export, Cowork Value tab, Agent 365 Business Analytics); Cowork coverage gaps; government and sovereign cloud caveats;
  - generic diagram `D-09-01` (measurement model at a glance), replacing the old framework diagram.

  Remove content now homed on subpages: the old KPI catalog table, the old key considerations, and the old recommendations and diagrams. Replace the deferred entries "numeric KPI thresholds and baselines per use case" (now `targets-and-thresholds.md` and `value-measurement.md`) and "Power BI and Insights Analyst report templates" (now `measurement-data-foundation.md`) with pointers, and add "Deferred: Organization-specific targets, baselines, and scorecard values (deepen in an organization-specific annex, outside the North Star)". Replace the old `length-justification` (the catalog has moved); keep one only if the page exceeds 900 words (FR-002).
- [X] T036 Create a new reference-style `docs/09-measurement-kpis/diagrams/measurement-landscape.drawio.svg` embedded in `index.md` as `D-09-02`, and delete `docs/09-measurement-kpis/diagrams/measurement-sources.drawio.svg` (depends on T035):
  - **Boundaries**:
    - users (`People Audience` glyph) using Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork (labeled shapes);
    - Microsoft 365 tenant: admin center reports and cost management (labeled shape); Viva Insights with the Copilot Dashboard, Consumption Dashboard, and Viva Pulse (labeled shapes); Microsoft Agent 365 (icon); Microsoft Purview (labeled shape); Microsoft Entra ID (icon);
    - the organization's Azure subscription (the organization's choice): Cost Management (icon), Application Insights (icon);
    - business systems (`Database` glyph);
    - program: KPI scorecard or store (`Data Bar Vertical` glyph), reviews (`Calendar Month` glyph), AI council stage gate (`Checkmark Circle` glyph).
  - **Numbered steps**:
    1. Usage and adoption come from admin center reports and the Copilot Dashboard.
    2. Cowork totals and groups come from the Cowork usage report and the Consumption Dashboard.
    3. Cost comes from cost management and Azure Cost Management.
    4. Inventory and agent activity come from Agent 365.
    5. Control signals come from Purview and Entra.
    6. Business outcomes and survey results come from business systems and Viva Pulse.
    7. The scorecard, and from Production the store, feeds the reviews.
    8. The AI council decides the stage gate.
- [X] T037 Move the links that cite a KPI definition to the catalog (FR-001). On each line that names a KPI id and links `../09-measurement-kpis/index.md`, change the target to `../09-measurement-kpis/kpi-catalog.md` (link text may stay). Other links to the section stay on `index.md`. Files: `docs/03-licensing-and-cost/index.md`, `license-lifecycle.md`, `usage-tracking-and-showback.md`; `docs/04-governance-operating-model/index.md`, `risk-tiers.md`; `docs/05-security-compliance-responsible-ai/control-baseline.md`, `data-protection.md`, `identity-and-access.md`, `incident-response.md`, `index.md`, `oversharing-remediation.md`, `threat-protection.md`; `docs/06-extensibility/index.md`, `maker-enablement.md`, `testing-and-operations.md`; `docs/07-adoption-change/adoption-strategy.md`, `champions-and-community.md`, `personas-and-scenarios.md`, `training-curriculum.md`; `docs/08-integration-workflows/index.md`, `integration-operations.md`, `worked-examples.md` (four lines). Also:
  - in `docs/10-roadmap-maturity/index.md`, point "KPI ids refer to the [KPI catalog](...)" to `kpi-catalog.md`;
  - in `docs/05-security-compliance-responsible-ai/data-protection.md`, change "Label coverage and DLP matches feed SEC-L" to "Label coverage feeds SEC-L and DLP matches feed SEC-O" (catalog alignment);
  - skip `docs/04-governance-operating-model/monitoring-and-improvement.md` (done in T019).

  Confirm with a search that no line naming a KPI id still links `09-measurement-kpis/index.md`.
- [X] T038 Update `docs/contributing.md` and `docs/README.md` (depends on T035):
  - topic lookup: replace "KPI definitions and data sources" with rows for each section 09 page ("KPI definitions and source of record" → `kpi-catalog.md`; "KPI sets, thresholds, and status" → `targets-and-thresholds.md`; "Baselines and value studies" → `value-measurement.md`; "Reviews, corrective action, and gate hold" → `reviews-and-actions.md`; "Measurement data sources and roles" → `data-sources.md`; "Measurement data store and cost pipeline" → `measurement-data-foundation.md`; "Measurement privacy" → `measurement-privacy.md`; "Reporting views and dashboards" → `reporting-views.md`);
  - follow-up topics: remove the resolved rows pointing to `09-measurement-kpis` (03 showback exports and workbook; 07 KPI definitions, baselines, and value; 07 training completion and support KPIs; 08 integration dashboards, network readiness KPIs, and workflow value; 09 numeric thresholds; 09 report templates; 10 numeric thresholds);
  - add rows for the new deferred topics: 03 moving the showback export to a generally available API → `11-continuous-evaluation`; 07 wave calendars, persona and scenario catalogs, and learning paths → "organization-specific annex (outside the North Star)"; 07 adoption evidence templates per gate → `10-roadmap-maturity`; 08 service level agreements and support contracts, and proxy and firewall configurations → organization-specific annex; 09 evaluation of new reports and metric definition changes, and snapshot and load step automation → `11-continuous-evaluation`; 09 evidence pack templates with the KPI extract → `10-roadmap-maturity`; 09 government and sovereign cloud source availability → `12-appendix`; 09 country-specific works council requirements → `05-security-compliance-responsible-ai`; 09 target values, scorecard values, value metric catalogs, store implementation, and report layouts → organization-specific annex;
  - in `docs/README.md`, update the section 09 row purpose ("KPI catalog, thresholds, value measurement, reviews, data sources and foundation, privacy, and reporting views") and status to match the other deepened sections.
- [X] T039 Update the appendix registers in `docs/12-appendix/` (depends on T035, T036):
  - `docs/12-appendix/diagram-index.md`: replace the old rows D-09-01 "Measurement framework and review cadence" and D-09-02 "Measurement sources for Copilot and Cowork" in place with the new D-09-01 and D-09-02 titles and source paths; keep D-09-03 to D-09-18 at the end from the story tasks;
  - `docs/12-appendix/traceability.md`, Observability row, products only (requirement ids stay from feature 001): add Viva Insights advanced analysis templates [S-414], the Graph Copilot usage reports API [S-405], the Copilot Cost Management API (beta) [S-435], Azure Cost Management exports [S-440], Agent 365 observability [S-442], the Conditional Access insights workbook [S-465], the Viva Insights custom consumption query [S-428], and the consolidated measurement data store with the restricted load step, the restricted landing area, and the drop zone;
  - `docs/12-appendix/revalidation-checklist.md`, new "Measurement items" heading before "How to revalidate":
    - Copilot Cost Management API beta status and history depth;
    - Agents usage report preview and Cowork exclusion;
    - Cowork Value tab and Agent 365 Business Analytics Frontier status;
    - Copilot Dashboard export and Consumption Dashboard export preview status;
    - Cowork coverage in the Copilot Dashboard, Adoption Score, Agent 365 activity, and DSPM AI observability;
    - Graph audit query v1.0 record types (`CopilotInteraction`);
    - Adoption Score maximum (600 versus 700 or 800);
    - business impact report percentile wording and minimum users;
    - Copilot Dashboard license tiers (1–49 and 50 or more) and satisfaction rate requirements;
    - Agent 365 observability retention (30 days);
    - a Copilot-scoped audit query permission (ends the `AuditLogsQuery.Read.All` exception);
    - Cowork usage report date-range options (COS-O period alignment);
    - a Graph API, including beta, for the Copilot Chat, Cowork, or Agents usage reports;
    - advanced analysis export of the Viva Insights "Cowork task" metric;
    - report name concealment for the Cowork usage report and its CSV;
  - `docs/12-appendix/glossary.md`: confirm every term used on the section 09 pages is defined (T003), and add any missing one.
- [X] T040 Search all of `docs/` for statements that conflict with the new measurement content and fix them:
  - "credits per completed task" for Cowork; "Starts 2026-04-01; no department view"; "no Cowork task report";
  - assisted hours described as time saved or value;
  - "ROI" used for the value-to-cost calculation;
  - claims that only the AI Administrator role can read reports, or the "Top agents" element [S-142];
  - references to `measurement-sources.drawio.svg` or the old D-09-01 and D-09-02 titles;
  - KPI threshold or definition statements in sections 03 to 08 and 10 that contradict `kpi-catalog.md` or `targets-and-thresholds.md`;
  - per-user reporting statements that contradict `measurement-privacy.md`.

  Record any substantive correction in `docs/12-appendix/decision-log.md` (Constitution III). Corrections outside section 09 stay minimal and factual, without restructuring (FR-001).

---

## Phase 10: Polish & Validation

- [X] T041 Run `pwsh -File tools/validate-docs.ps1` across all docs and fix remaining failures and warnings; every link between section 09 pages now resolves. Then:
  - confirm that pages above 900 words appear only with a justification;
  - confirm that `git ls-files docs/assets` prints nothing;
  - confirm that only cited ids from S-402 to S-467 are registered;
  - confirm that the foundation page names a managed identity per pull, the recorded audit permission exception, the labels for the landing area, store, and views, and the 7-day raw extract deletion (Constitution IV);
  - read each section 09 page and confirm that every product or licensing statement carries an `[S-nnn]` citation, every preview, beta, Frontier, conflicting, or changing item has a status and date, each North Star default is labeled on exactly one home page, the two North Star rules are labeled on `measurement-privacy.md` only, and the organization's choices are labeled (SC-008, SC-009).
- [X] T042 Render all section 09 Mermaid diagrams with Mermaid and all section 09 `.drawio.svg` files, and check that:
  - numbered markers match each Steps list and labels do not overlap;
  - diagrams read in grayscale;
  - legends list only the icons and gaps shown;
  - only official icons are used (no Copilot Studio icon, no Power BI Embedded icon for Power BI, no unofficial logos);
  - data flow diagrams show the Microsoft 365 tenant, the organization's environment, the restricted load step, and the group-level store.
- [X] T043 Spot-check five measurement claims in `docs/09-measurement-kpis/` against Microsoft Learn and record claim, source id, and outcome for the PR description (SC-008):
  - a Cowork task is a conversation thread, and the Cowork user table starts 2026-04-01 [S-180];
  - Copilot Dashboard features that need 50 or more licenses [S-141];
  - the Copilot Cost Management API is beta and has no per-agent or per-policy report [S-435];
  - Agent 365 keeps observability data for 30 days [S-442];
  - the business impact report needs 65 Copilot and 65 non-Copilot users and doesn't test significance [S-416].
- [X] T044 Run the reader tests in `specs/008-measurement-kpis/quickstart.md` (SC-001 to SC-006, SC-010) and the completeness and cross-section checks (SC-007, SC-008, SC-009, SC-011), and record the results for the PR description
- [X] T045 Commit `docs/` and `specs/008-measurement-kpis/` with Conventional Commit messages, push the branch, and open a pull request titled `docs(measurement): add measurement and KPI guidance`. Include the constitution compliance check against the five core principles, the spot-check results, and the reader test results, using `--body-file`.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: none
- **Foundational (Phase 2)**: depends on Setup; blocks all stories (glossary, first sources, decisions). New sources are added per story by the register tasks.
- **User Stories (Phases 3–8)**: depend on Foundational. Pages are separate files and can be written in parallel, but shared files are edited one task at a time: `docs/12-appendix/*`, `docs/09-measurement-kpis/index.md`, and the pages of sections 03 to 08, 10, and 11.
- **Overview and cross-cutting (Phase 9)**: depends on all story pages existing (the reading path and the moved links target them)
- **Polish (Phase 10)**: depends on all previous phases

### User Story Dependencies

- **US1 (P1)**: independent after Foundational; the catalog and thresholds are the base the other pages link to.
- **US2 (P1)**: independent; links `kpi-catalog.md` and `targets-and-thresholds.md` (US1).
- **US3 (P2)**: links the status rule (US1) and `measurement-data-foundation.md` (US4); can be drafted in parallel.
- **US4 (P2)**: independent; `data-sources.md` and `measurement-data-foundation.md` link each other.
- **US5 (P2)**: links the restricted load step (US4); can be drafted in parallel.
- **US6 (P3)**: links the catalog (US1), reviews (US3), foundation (US4), and privacy (US5) pages; draft in parallel and validate last.

## Parallel Example: After Phase 2

```text
Task: "Create docs/09-measurement-kpis/kpi-catalog.md ..."
Task: "Create docs/09-measurement-kpis/targets-and-thresholds.md ..."
Task: "Create docs/09-measurement-kpis/data-sources.md ..."
Task: "Create docs/09-measurement-kpis/measurement-data-foundation.md ..."
```

`value-measurement.md` (T013), `reviews-and-actions.md` (T017), `measurement-privacy.md` (T027), and `reporting-views.md` (T031) can also start in parallel. They are not marked `[P]` only because each is the single page of its story. Each diagram task follows its page task, and register tasks run one at a time.

## Implementation Strategy

### MVP (User Story 1)

1. Phases 1 and 2
2. Phase 3 (KPI catalog, targets and thresholds)
3. Validate and review (links to later sibling pages stay unresolved until those stories run)

### Incremental Delivery

1. US1 → US2 (P1: catalog and thresholds; value measurement)
2. US3 → US4 → US5 (reviews and gates; data sources and foundation; privacy)
3. US6 (reporting views)
4. Overview rewrite, link moves, cross-section updates, consistency sweep, and polish, then PR

### Notes

- Never commit icon sets, customer data, tenant identifiers, real KPI values, or secrets
- Commit after each phase with `type(scope): description`

---

## Phase 11: Convergence

- [X] T046 Record the three cross-section corrections made during implementation in `docs/12-appendix/decision-log.md`. Extend DR-099 for the section 04 operations review cadence ("weekly in pilots and wave support periods, monthly otherwise") in `decision-rights-and-forums.md` and `monitoring-and-improvement.md`. Extend DR-101 for the section 07 `change-management.md` per-user uses, which now include section 05 incident investigations. Extend DR-096 for the section 05 `data-protection.md` alignment ("Label coverage feeds SEC-L and DLP matches feed SEC-O"). Add 04, 05, and 07 to each record's Affects line where missing. Per FR-023 (partial)
- [X] T047 Add an integration telemetry row to the source tables in `docs/09-measurement-kpis/data-sources.md`, covering Azure Monitor and Application Insights for custom integration components [S-395], [S-369]. Give data, status, license, minimum group, latency, history, role, export, and snapshot or load, each verified on Microsoft Learn or marked "not documented by Microsoft". Link section 08 integration operations as the home of service levels without restating them, and keep the page's `length-justification` accurate. Per FR-017 (partial)
- [X] T048 Align the contributing guide's follow-up row "07 | Adoption evidence templates per gate" in `docs/contributing.md` with the `docs/07-adoption-change/index.md` deferred entry "Gate evidence templates (deepen in 10-roadmap-maturity)", so both use the same topic wording. Per FR-023 (partial)
