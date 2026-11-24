# Tasks: Roadmap and Maturity

**Input**: Design documents from `/specs/009-roadmap-maturity/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. Quality is enforced by `tools/validate-docs.ps1` and the reader tests in [quickstart.md](./quickstart.md).

**Organization**: Tasks are grouped by user story. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: User story the task belongs to (US1–US6)

## Authoring rules that apply to every content task

- **Page contract.** Pages in `docs/10-roadmap-maturity/` follow [contracts/roadmap-page.md](./contracts/roadmap-page.md):
  - front matter with `section: 10-roadmap-maturity`, `status: foundation`, `audience` from the glossary roles, `last-reviewed` set to the authoring date, and `diagram-style: reference`;
  - the ten required headings in order (Summary; Purpose and audience; Key considerations; Recommendations; Diagrams; Security, governance, and measurement implications; Known limitations and status; Deferred detail; Related sections; References);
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
  - ids follow reading order (research R11): index D-10-01/02, stage criteria 03/04, maturity assessment 05/06, gate reviews 07/08, evidence packs 09/10, roadmap planning 11/12, capabilities and controls 13/14, federation 15/16, sustain and revert 17/18;
  - stage diagrams keep the five stage names and their order (Foundation, Controlled pilot, Production, Scale, Agentic enterprise); gate shapes are named by the stage they close.
- **Tables.** Use the formats in [contracts/roadmap-artifacts.md](./contracts/roadmap-artifacts.md). Keep cells short; table text counts toward length.
- **North Star defaults.** Label each "North Star default, adjustable" on its single home page only; other pages link to the home page. Values another section owns (for example the section 05 containment targets, the section 07 champion ratio, the section 09 thresholds) may appear in a section 10 table with a link to their home, without the label.
  - `stage-criteria.md`:
    - testable definitions (decided 2026-11-24): "several business units deliver without weakening controls" means at least three business units, or all in-scope business units if there are fewer, each with a named business-unit governance lead, delivering their own scenarios or extensions, with no control KPI in act and no open High-tier exception; "two stable release cycles" means two consecutive scheduled releases through the section 06 pipeline (monthly by default), each with REL-L and REL-O on track under the section 09 thresholds, no unplanned rollback, and no critical incident caused by the release; "operational acceptance" means operations and support sign a handover covering the incident runbooks (section 05), monitoring and tier service levels (sections 06 and 08), the support model and service desk path (section 07), and a tested rollback, co-signed by the business owner, and it is met when every item is evidenced and both have signed; "agentic processes improve outcomes within approved risk and cost limits and stay reversible and accountable" means VAL-O on track for the agentic scenarios, COS-O within budget, block and access removal tested within the last 12 months, and every High-tier agent recertified (research R3); the Production release criteria ("two stable release cycles" and "pipeline live for Medium and High") are not applicable when the extension and integration inventory holds no Medium- or High-tier item, confirmed by the AI council in the gate decision, and apply again from the first Medium- or High-tier release (analysis decision 2026-11-24); the Production mandatory controls that depend on the section 06 pipeline (dev, test, and production separation; release approval; regression, adversarial, and security testing) follow the same rule (analysis decision 2026-11-24);
    - champion coverage per stage (decided 2026-11-24): Controlled pilot and Production: every team in a live wave has at least one active champion; Scale: the section 07 ratio (about one champion per 50 users, at least one per team or site) is met across all teams in the wave program; Agentic enterprise: Scale coverage sustained together with the section 07 Frontier subset; the numbers live in section 09 as an ADO-L pass-or-fail row (band 0), the ratio in section 07;
    - mandatory controls (analysis decision 2026-11-24): each stage's mandatory controls are control criteria of its own gate (what a gate checks is the gate scope default, homed on `gate-reviews.md` and linked from here); each stage's mandatory controls include the section 05 baseline controls assigned to that stage, for the risk tiers in use, with section 05 as the home of the list; a control whose minimum tier isn't in use is not applicable, with the inventory as proof (analysis decision 2026-11-24); a mandatory control already shown by an evidence clause reads "evidenced by the <dimension> clause" in the stage table, and one pack item satisfies both (analysis decision 2026-11-24);
    - criteria change control (decided 2026-11-24): a change to the stage criteria needs AI council approval and a decision log entry and applies from the next gate; an organization or business unit that already passed the stage meets a new mandatory control within one quarter, checked at the next assessment, otherwise the gap is a risk trigger for a targeted re-check; new non-control criteria are met by the next gate; a change to a section 05 baseline control's stage or minimum tier counts as a stage criteria change (analysis decision 2026-11-24);
    - criterion levels (decided 2026-11-24): each exit criterion is tagged organization or business unit; in a business-unit assessment, organization criteria count as met while the organization's own assessment shows them met, with the organization's evidence linked; an organization criterion that stops being met is not met for every unit;
    - clause labels (decided 2026-11-24): the how-to-produce tables in sections 04, 06, 07, and 08 may show their section 10 clause text as a label, quoted word for word (the case of the first letter aside) and linked to `stage-criteria.md`; a change to a clause updates those labels in the same change; no page outside section 10 adds or changes a gate criterion;
  - `maturity-assessment.md`:
    - assessment method (decided 2026-11-24): exit criteria only, per dimension; each criterion is met or not met, with evidence; no maturity score; a criterion without evidence counts as not met; each assessed criterion records status, evidence, gap, gap owner (glossary role), producing page, and roadmap item;
    - placement (decided 2026-11-24): an organization that started without the North Star is placed by an AI council placement decision, counting from Foundation, in the first stage whose exit criteria, including its mandatory controls, are not all met (met or confirmed not applicable), so an earlier-stage gap is never skipped; an organization that meets no exit criteria is in Foundation; later-stage criteria already met are recorded and reused as evidence for those gates within the evidence age rules; capabilities already live beyond the placed stage are brought under that stage's controls or recorded as section 04 exceptions with an expiry; an assessment never changes the stage on its own;
    - not applicable (decided 2026-11-24): only when the criterion's subject doesn't exist in the assessed scope (for example no regulated unit, no region with residency requirements, no custom integration), proven by the business-unit, region, or integration inventory with a reason; the AI council confirms it in the gate decision; it doesn't block the gate and is checked again at the next assessment;
    - cadence and scope (decided 2026-11-24): the program lead runs the assessment before each gate review, when a business unit joins, after an organization revert, and at least once a year, and the AI council receives the result; a routine assessment checks the next gate's exit criteria plus the mandatory controls of the current and all passed stages, using the section 09 control KPIs as evidence where they exist; a failed mandatory control is a risk trigger; other criteria of passed stages are not re-assessed; the first assessment for a placement checks all stages; once the target stage is confirmed, the yearly assessment checks the target stage's exit criteria plus all mandatory controls;
  - `gate-reviews.md`:
    - gate names (decided 2026-11-24): a gate takes the name of the stage it closes and checks that stage's exit criteria ("the Production gate" is the gate from Production to Scale); pages write a gate in full at first mention;
    - gate scope (analysis decision 2026-11-24): a gate checks the exit criteria and mandatory controls of the stage it closes, plus the mandatory controls of all earlier stages;
    - decision options (decided 2026-11-24): placement, advance, advance with conditions, hold, target confirmed, scoped revert (a capability or a business unit), organization revert;
    - conditional advance (decided 2026-11-24): an unmet exit criterion that is neither a mandatory control nor a control criterion (security and compliance, reliability, governance) allows the AI council to advance with a recorded condition, owner, and due date of at most one quarter, tracked at each quarterly steering review; mandatory controls and control criteria are never conditional; a condition unmet at its due date is a risk trigger;
    - gate risk acceptance (decided 2026-11-24): each business owner's existing section 04 risk acceptance for their scenarios is linked in the pack and stays valid until changed; the security and compliance reviewer rates the overall residual risk of the gate; the executive sponsor accepts it in the gate decision, for organization and business-unit gates alike;
  - `evidence-packs.md`:
    - the pack template per gate (fixed items: KPI extract with the section 09 fields; test and rollback results; an audit sample; a cost report; risk acceptance; at the Production gate, the operational acceptance handover; "mandatory controls of earlier stages": controls with a section 09 control KPI are evidenced by its status in the KPI extract, controls without a KPI by a dated confirmation from the platform owner and the security and compliance reviewer within the 90-day evidence age, and a control KPI in act or without data holds the gate under the section 09 rule (analysis decision 2026-11-24); plus one item per mandatory control of the closing stage not already evidenced by a clause, and one item per evidence clause (analysis decision 2026-11-24));
    - evidence age (decided 2026-11-24): readings, test results, audit samples, and review results are dated within 90 days before the gate review; approvals, charters, and policies stay valid until they are changed or expire; the KPI extract uses the latest readings under the section 09 status rule;
    - privacy and retention (decided 2026-11-24): a pack holds group-level data only, following the section 09 measurement privacy rules; the audit sample is recorded as the Microsoft Purview search criteria, date, record count, and result; per-user records stay in Purview under section 05 controls; packs and gate decisions are kept 3 years, like the section 09 aggregated KPI history; examples use placeholders;
  - `roadmap-planning.md`:
    - workstream ownership (decided 2026-11-24): the cost owner owns licensing and cost; the platform owner owns governance and extensibility; the security and compliance reviewer owns security and compliance; the enterprise architect owns integration; the program lead owns adoption, measurement, and continuous evaluation, and the overall roadmap; each workstream owner is accountable for its roadmap items and the matching gate evidence clauses;
    - target stage (decided 2026-11-24): the organization and each business unit set a target stage, approved by the AI council and reviewed yearly; Scale is a valid end state; Agentic enterprise is pursued only where a value case (section 09) and the risk appetite (section 04) support it;
    - horizons (decided 2026-11-24): a rolling roadmap with the next quarter committed, the two quarters after it planned, and up to 18 months indicative; items are tied to the next gates, and their dates move when a gate holds;
    - stage durations (decided 2026-11-24): Foundation 1 to 2 months, Controlled pilot 3 to 4 months, Production 3 to 6 months, Scale 6 to 12 months, Agentic enterprise ongoing with a yearly review; planning estimates only: a gate never advances because time has passed, and a stage that runs beyond its typical range is reviewed at the next quarterly steering review; Microsoft publishes no program stage durations (verified 2026-11-24; analysis decision 2026-11-24);
    - review and change: reviewed at the monthly program review and approved at the quarterly steering review (section 09); changes from gate results, Microsoft changes (section 11), and budget changes (section 03) are approved under section 04 decision rights and recorded; known upcoming Microsoft changes are planned in ahead of their release;
    - communication (decided 2026-11-24): the full roadmap goes to the AI council, workstream owners, and business-unit governance leads; all employees get a quarterly summary (current stage, capabilities coming next, the committed horizon only, no dates beyond the next quarter) through the section 07 channels, alongside the section 09 quarterly results summary;
  - `capabilities-and-controls.md`:
    - the default capability sequence (FR-014) as the capability unlock table;
    - Copilot Chat and agents (decided 2026-11-24): Copilot Chat is available to all employees from Foundation, as Microsoft's default, once the Foundation baseline controls are in place (audit on and Copilot settings reviewed per section 05); active promotion and the light track follow the section 07 rule; agent access stays off at Foundation; agents in Copilot Chat (prebuilt, custom, and Agent Builder) are turned on for named pilot groups from the Controlled pilot and for waves from Production, with the section 06 Agent Builder sharing limits; personal Agent Builder agents arrive with agent access because creation can't be turned off separately;
    - Foundation agent access enforcement (plan decision 2026-11-24): User access set to "Specific users or groups" containing only the platform team's test group, Agent Builder sharing set to "No users", and pay-as-you-go billing off; evidence is a recorded tenant test with an unlicensed and a licensed test account showing that neither can open or create agents; a failed test is recorded as a section 04 exception with an expiry and compensating controls (no org-wide sharing, weekly registry review);
    - custom integrations (decided 2026-11-24): custom integration components (section 08: MCP servers, custom-engine agents, connector back ends, automation workflows), including write-capable ones, are built and run in the Controlled pilot for named pilot groups, each with an integration record, owner, risk tier, reference design, and the section 04 tier approval; they reach the waves from Production, once the section 06 release pipeline is live for Medium and High tiers;
    - prebuilt connectors (decided 2026-11-24): Copilot connectors from the Microsoft gallery and Microsoft- or partner-provided Cowork connectors, read-only or write-capable, follow the same rule, with the connected source's permissions reviewed per section 05;
    - skills (analysis decision 2026-11-24): skills-only plugins from the section 06 catalog (Low tier) for named pilot groups from the Controlled pilot and for waves from Production; personal skills ("Only you" in Cowork, personal skills in Copilot Chat) stay outside the catalog under the section 06 rule and come with Copilot Chat (Foundation) and Cowork access (Controlled pilot), because no single tenant setting turns them off;
    - pay-as-you-go Copilot Chat agents (decided 2026-11-24): turned on in the Controlled pilot for named pilot groups, with a pay-as-you-go billing policy, budget, and alerts (section 03) and the agent approved under section 04; for all users from Production, once monthly showback and license reclamation run;
    - autonomy per stage (decided 2026-11-24): the rule covers agents and Cowork only, using the section 04 risk-tier autonomy criterion; Copilot Chat prompts without agents are outside it; user-initiated agent work reviewed by the user from the Controlled pilot for named pilot groups and for waves from Production; multi-step or scheduled work with approval before sensitive actions (the Cowork default, Medium tier) from the Controlled pilot for named pilot groups and for all waves from Production; unattended work only at Agentic enterprise as High tier;
    - controls mapping (analysis decision 2026-11-24): the Microsoft controls by stage table maps each mandatory control and clause of `stage-criteria.md` to the Microsoft setting that realizes it, linked back; settings that realize no mandatory control or clause are labeled "recommended, not a gate criterion"; the table adds no gate criterion;
    - release audiences per stage: Frontier only for named pilot groups and the section 07 Frontier subset, kept away from regulated data and production processes (section 07); Standard release by default; Deferred release where the organization needs time to prepare, for the services it covers;
  - `federation.md`:
    - stage unit (decided 2026-11-24): the organization holds one stage, decided by the AI council at each gate; business units join through the section 07 waves; from Scale each business unit also holds its own stage, assessed with the same criteria and evidence clauses, never above the organization's stage; the business-unit governance lead assembles the unit's evidence; the AI council decides each business-unit gate, including fast tracks, without delegation, alone or several together at the quarterly steering review or an extra review; capabilities and regions are not staged separately;
    - first business-unit stages (decided 2026-11-24): units live in the waves when the organization passes its Production gate take the organization's stage (Scale), recorded in the same AI council gate decision;
    - starting stage and fast track (decided 2026-11-24): a unit that joins after the organization has reached Scale starts at Controlled pilot; the organization-wide Foundation controls carry over; its unit-specific Foundation items (a named business-unit governance lead, wave readiness, the section 08 readiness checklists) are entry requirements; it passes its own Controlled pilot and Production gates; a fast track gives it the organization's stage directly when it reuses only scenarios, extensions, and integrations already approved at that stage, has no regulated-unit or residency requirements, and meets the entry requirements; the AI council approves the fast track, and the unit's evidence is checked at the next quarterly steering review;
    - failed fast-track check (decided 2026-11-24): unit criteria with gaps become conditions with an owner and a due date of at most one quarter; mandatory controls and control criteria are never conditional; if a fast-track condition turns out false (regulated-unit or residency requirements, or items not approved at that stage) or a mandatory control fails, the AI council makes a scoped revert of the unit to Controlled pilot, and the unit follows the standard path;
    - integration rollout sequence: by integration pattern and risk tier (research R9), with the financial services example;
  - `sustain-and-revert.md`:
    - target reached (decided 2026-11-24): reached when the AI council confirms all the target stage's exit criteria are met (met or confirmed not applicable), a "target confirmed" decision that doesn't advance the stage, for Scale as an end state and for Agentic enterprise; from then on, the yearly assessment checks the target stage's exit criteria plus all mandatory controls; a failed mandatory control is a risk trigger; another unmet criterion becomes a roadmap item due by the next yearly review; a target later raised reopens that stage's gate as the next gate;
    - re-check triggers and timing (decided 2026-11-24): risk triggers (a critical incident, a failed mandatory control, a control KPI in act or without data, a gate condition unmet at its due date, a new mandatory control not met within one quarter) get an extra AI council review within 10 business days; planned triggers (a major Microsoft change, a policy change, an expired exception) are prepared at the next monthly program review and decided at the next quarterly steering review; every targeted re-check covers only the criteria and controls the trigger affects; a passed stage never repeats its full gate;
    - major Microsoft change (decided 2026-11-24): the section 11 feature evaluation finds it changes a mandatory control of the current stage, where data is processed or stored, the model provider behind Copilot or Cowork, or the autonomy an agent can reach; other changes follow section 11 only; major changes are planned in ahead through section 11 monitoring and the release audiences;
    - policy change (decided 2026-11-24): a trigger only when a change to the section 04 policy catalog, or a new legal or regulatory obligation (section 05), alters a mandatory control or a gate criterion of the current or a passed stage; other policy changes follow the section 04 policy lifecycle only;
    - revert rule (decided 2026-11-24): a problem after a stage is reached holds the next gate by default; the affected capability or business unit is withdrawn or narrowed first (a scoped revert); the organization's stage is reverted only when a mandatory control of the current stage fails organization-wide and isn't restored within its section 05 containment target; the AI council decides every revert; a hold caused by a license or budget freeze is not a revert;
    - path back (decided 2026-11-24): the failed criteria and the controls affected by the incident are evidenced again, with the corrective action closed; the program lead confirms that the other exit criteria are still met; the AI council decides the return at an extra review or the next quarterly steering review; the full gate is not repeated;
    - business units in an organization revert (decided 2026-11-24): units above the new organization stage drop to it, and units at or below it keep their stage; when the organization returns, each unit gets back its earlier stage once the program lead confirms its unit criteria are still met, and the AI council records the unit stages in the same decision.
- **North Star interpretation.** The indicative mapping to Microsoft's Agentic AI adoption maturity model is labeled "North Star interpretation, indicative" on `index.md` only (plan decision 2026-11-24).
- **Organization's choice.** Label "the organization's choice" wherever Microsoft sets no requirement: the roadmap tool, the assessment tool, the evidence pack store, and the tool for the AI council decision record.
- **Terms.** Use the glossary terms from T003 exactly: maturity stage, stage gate, stage criterion, evidence clause, criterion level, evidence pack, gate hold, gate condition, placement decision, target confirmed, targeted re-check, scoped revert, organization revert, fast track, Frontier subset. Avoid "re-gate", "maturity score", "phase" for stages, and "Gate 1" style numbering. Canonical product names: Microsoft 365 Copilot; Copilot Chat; Copilot Cowork (short: Cowork); Microsoft 365 admin center; Microsoft Agent 365; Microsoft Purview; Data Security Posture Management (DSPM); Microsoft Entra ID; Microsoft Entra Agent ID; Agent Builder; Microsoft Copilot Roadmap; Message center; Frontier program.

  Front matter `audience` values use glossary roles only (platform owner, security and compliance reviewer, business owner, maker/developer, operations and support, adoption champion, AI council, business-unit governance lead, program lead, enterprise architect, cost owner, finance partner, and the new executive sponsor from T003).
- **Single homes.** Link, never restate:
  - licensing, prices, bundles, spending policies, credits, showback, unit economics: `../03-licensing-and-cost/` (`entitlements-and-license-planning.md`, `purchasing-and-bundles.md`, `spending-policy-patterns.md`, `credit-budgeting-and-forecasting.md`, `usage-tracking-and-showback.md`, `optimization-and-unit-economics.md`, `license-lifecycle.md`);
  - decision rights, forums, risk tiers and the autonomy criterion, exceptions, recertification, policy catalog, operating model: `../04-governance-operating-model/` (`decision-rights-and-forums.md`, `risk-tiers.md`, `approvals-and-exceptions.md`, `agent-and-extension-lifecycle.md`, `policy-framework.md`, `operating-model.md`, `monitoring-and-improvement.md`), and `../12-appendix/exception-template.md`;
  - control baseline, oversharing remediation, identity, incident severities and containment targets, regulated units, residency, responsible AI: `../05-security-compliance-responsible-ai/` (`control-baseline.md`, `oversharing-remediation.md`, `identity-and-access.md`, `incident-response.md`, `compliance-and-privacy.md`, `data-protection.md`, `threat-protection.md`, `responsible-ai.md`, `agent-and-extension-security.md`);
  - extension types, catalog, release pipeline, maker personas, Agent Builder sharing: `../06-extensibility/` (`extension-types.md`, `publishing-and-catalog.md`, `release-pipeline.md`, `maker-enablement.md`, `testing-and-operations.md`, `connectors-and-actions.md`);
  - waves, wave calendar template, champions and ratio, Frontier subset, light track, channels, support: `../07-adoption-change/` (`adoption-strategy.md`, `champions-and-community.md`, `training-curriculum.md`, `measuring-adoption.md`, `support-and-feedback.md`, `communication-templates.md`, `change-management.md`);
  - readiness checklists, integration patterns, reference designs, hosting, integration records, worked examples: `../08-integration-workflows/` (`network-runbook.md`, `identity-runbook.md`, `tenant-and-environments.md`, `integration-patterns.md`, `reference-designs.md`, `hosting-architecture.md`, `integration-operations.md`, `workflow-design.md`, `worked-examples.md`, `itsm-integration.md`);
  - KPI definitions, thresholds, status rule, review cadence, gate hold rule and release path, KPI extract fields, measurement privacy, value studies: `../09-measurement-kpis/` (`kpi-catalog.md`, `targets-and-thresholds.md`, `reviews-and-actions.md`, `value-measurement.md`, `measurement-data-foundation.md`, `measurement-privacy.md`, `reporting-views.md`);
  - feature evaluation and release monitoring: `../11-continuous-evaluation/index.md` (placeholder).

  Verify the target file exists before linking.
- **Verification.** Verify every product claim on Microsoft Learn or Microsoft Adoption on the authoring date, using the facts in [research.md](./research.md) (R3–R10) and the session research reports `research-009-A.md` (admin controls), `research-009-B.md` (adoption and maturity), `research-009-C.md` (gate evidence). Cite with `[S-nnn]`; label preview, Frontier, or changing items with status and date; where Microsoft is silent write "not documented by Microsoft (verified <date>)" (research "Gaps"). State the research "Inconsistencies" on the page that uses the fact, with the verification date.
- **Licensing labels.** State the license each control or evidence source needs, with source; prices and plans link to section 03:
  - Agent 365: registry and governance actions (publish, deploy, block, delete, approve, assign) are core capabilities included with the Microsoft cloud subscription; risk signals, conditions-based lifecycle rules, Agent Map, the Graph registry API, and third-party usage insights need Agent 365 (stand-alone or Microsoft 365 E7) [S-081], [S-082]; GA for the commercial segment, per user [S-024];
  - Entra: Conditional Access needs Microsoft Entra ID P1 [S-465]; access reviews need Microsoft Entra ID Governance or Microsoft Entra Suite, some capabilities P2 [S-202]; Entra security features for agents (Conditional Access for agents, ID Governance for agents) need Agent 365 [S-116];
  - Purview: Audit (Standard) 180 days; Audit (Premium) keeps Copilot records 180 days by default and up to one year with a retention policy [S-103], [S-454]; DLP to restrict Copilot from processing labeled files needs E5-level licensing, prompt protection is available to Copilot Chat users (preview) [S-101]; SharePoint Advanced Management features come with a Microsoft Copilot license [S-092];
  - Cowork needs a Microsoft 365 Copilot license and usage-based billing; access only through a spending policy that selects Cowork [S-045], [S-006];
  - pay-as-you-go Copilot Chat agents need an Azure subscription billing policy [S-066], [S-492].
- **Placeholders and confidentiality.** No customer data, tenant identifiers, real dates, or personal data. Examples use `<placeholders>` or values labeled "Illustrative example" (DR-045). Third-party systems are named by category only.
- **Icons.** Official icons only:
  - Azure set (S-005): Cost Management, Monitor, Entra Identity Roles and Administrators, Entra Managed Identities, and the section 08 hosting icons already used in its reference designs (API Management, Function Apps, Container Apps);
  - Microsoft Entra set (S-003): Microsoft Entra ID, Microsoft Entra ID Governance;
  - Power Platform set (S-073): `Agent365_scalable` only; never Copilot Studio;
  - Microsoft 365 generic glyphs (S-002), from `docs/assets/icons/m365/Microsoft Blue/48x48 Dark Blue Icon/`: `Calendar Month`, `Checkmark Circle`, `Clipboard Task List`, `Document Bullet List`, `People`, `People Team`, `People Audience`, `Flag`, `Lock Shield`, `Building Multiple`, `Building`, `Globe`, `Data Bar Vertical`, `Data Trending`, `Arrow Sync`, `Dismiss Circle`, `Clock`, `Database`, `Mail`, `Settings`, `Bot`, `Organization`.

  Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, the Microsoft 365 admin center, Microsoft Purview, Message center, the Microsoft Copilot Roadmap, the roadmap tool, and the evidence pack store have no official icon in these sets: use a generic glyph or labeled neutral shape and say so in the Legend.
- **Scope.** Copilot Studio appears only as a scope statement. Commercial cloud is assumed; government and sovereign cloud differences are caveats (the readiness report, Deferred release, and Frontier aren't available in government clouds) [S-157], [S-224].
- **Links.** Link only to pages that already exist when the task runs, except sibling pages in section 10 listed in the plan. Per-story validation fixes failures in the story's own files but keeps broken links to sibling section 10 pages that a later story creates (never delete them to pass validation); they must resolve by T040 (0 failures).
- **Shared files.** These are edited by one task at a time, so tasks touching them are not `[P]`:
  - `docs/12-appendix/*.md`;
  - `docs/10-roadmap-maturity/index.md`;
  - the pages of sections 03 to 09 and 11;
  - `docs/contributing.md` and `docs/README.md`.
- **Line endings.** The docs working tree uses CRLF (`core.autocrlf=true`). Preserve each file's line endings and normalize any mixed endings after editing.
- **Deferred entries in other sections.** When a task resolves a `Deferred: … (deepen in 10-roadmap-maturity)` entry, replace it with a pointer line to the new section 10 page (for example `- Covered in [Federation](../10-roadmap-maturity/federation.md).`). Keep at least one `Deferred: <topic> (deepen in <target>)` entry on the page; if the resolved entry was the last one, add the replacement entry given in the task.
- **Sources.** Reserved ids S-484 to S-493 are in the session file `sources-009-rows.json` (created in T001 from the research R12 table), a list of objects with `id`, `title`, `url`, `retrieved`, `status`, `used_in`, and `notes`. The register task of the story whose pages first cite a source adds that row with the session-local helper `sources_009.py add <ids>` (inserted in numeric order after S-483, retrieval date 2026-11-24), so no source is ever uncited. Unused reserved ids are never registered. Add `10` to the `Used in` column of reused sources with `sources_009.py used 10 <ids>` when first cited.

---

## Phase 1: Setup

- [X] T001 Confirm the setup for `docs/assets/icons/` and the session-local helpers:
  - the branch is `009-roadmap-maturity`, and `git check-ignore -v docs/assets/icons/azure` reports the icons as ignored;
  - these icons exist: `docs/assets/icons/azure/Azure_Public_Service_Icons/Icons/general/10019-icon-service-Cost-Management.svg`, `.../management + governance/00001-icon-service-Monitor.svg`, `.../identity/10340-icon-service-Entra-Identity-Roles-and-Administrators.svg`, `.../identity/10227-icon-service-Entra-Managed-Identities.svg`, `docs/assets/icons/entra/Microsoft Entra architecture icons - Oct 2023/Microsoft Entra color icons SVG/Microsoft Entra ID color icon.svg`, `.../Microsoft Entra ID Governance color icon.svg`, `docs/assets/icons/powerplatform/Agent365_scalable.svg`, and the Microsoft 365 glyphs listed in the Icons rule;
  - the session-local helper `gen_reference.py` runs on `test-spec.json`;
  - create the session-local helpers `sources_009.py` from `sources_008.py` (rows path `sources-009-rows.json`; retrieval date `2026-11-24`; default `Used in` `10`) and `mark_009.py` from `mark_008.py` (path `specs\009-roadmap-maturity\tasks.md`);
  - create `sources-009-rows.json` with the ten rows S-484 to S-493 from the research R12 table: `title`, `url`, `retrieved` 2026-11-24, `status` verified, `used_in` 10, and a `notes` value with the page date and the fact used (for example S-484: "Page dated 2026-03-31 (updated 2026-09-30). Five levels (100 Initial to 500 Efficient) and five pillars; a diagnostic, not a scorecard; covers Microsoft Copilot experiences and agents.").
- [X] T002 Commit the spec artifacts in `specs/009-roadmap-maturity/` (`spec.md`, `plan.md`, `research.md`, `data-model.md`, `contracts/`, `quickstart.md`, `tasks.md`, `checklists/`) with `docs(spec): add roadmap and maturity spec, plan, and tasks`

---

## Phase 2: Foundational (Blocking Prerequisites)

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T003 Update `docs/12-appendix/glossary.md`. Fill the "Preferred name" and "Deprecated or avoided synonyms" columns for every new term:
  - update `Maturity stage`: add "each stage has a typical duration used as a planning estimate only";
  - update `Stage gate`: "A review at which the AI council decides a maturity stage on an evidence pack: placement, advance, advance with conditions, hold, target confirmed, scoped revert, or organization revert. A gate takes the name of the stage it closes."; avoid "Gate 1" numbering;
  - add `Stage criterion`: an exit criterion of a maturity stage, written so it can be marked met or not met, with a dimension, a criterion level, and a class (mandatory control, control criterion, or other);
  - add `Evidence clause`: the stage criterion for one dimension (cost, governance, security, extensibility, adoption, integration, measurement), linking the page that explains how to produce its evidence;
  - add `Criterion level`: organization or business unit; organization criteria count as met for a business unit while the organization's assessment shows them met;
  - add `Gate condition`: an unmet criterion of class "other" that the AI council accepts at an advance, with an owner and a due date of at most one quarter;
  - add `Placement decision`: the AI council decision that places an organization that started without the North Star in the first stage whose exit criteria are not all met, counting from Foundation;
  - add `Target confirmed`: the AI council decision that all exit criteria of the target stage are met, without advancing the stage;
  - add `Targeted re-check`: a check of only the criteria and controls a trigger affects, never the full gate; avoid "re-gate";
  - add `Scoped revert`: withdrawing or narrowing one capability or one business unit after a problem, while the organization keeps its stage;
  - add `Organization revert`: moving the organization back one stage, only when a mandatory control fails organization-wide beyond its section 05 containment target;
  - add `Fast track`: a business unit joining at Scale that takes the organization's stage directly because it reuses only approved scenarios, extensions, and integrations and has no regulated-unit or residency requirements;
  - add the canonical role `executive sponsor` to the roles table: "Sponsors the Copilot and Cowork program, sits on the AI council, and accepts the overall residual risk at each stage gate." (Microsoft's agentic center of excellence lists the role [S-094]).
- [X] T004 Register the sources cited by the glossary and the decision log in `docs/12-appendix/source-register.md` with `sources_009.py add`: S-484, S-485 (from `sources-009-rows.json`). Add `10` to `Used in` with `sources_009.py used 10` for S-045, S-066, S-081, S-082, S-083, S-086, S-087, S-094, S-157, S-223, S-224, S-265, S-284 where missing. Other new sources are added by each story's register task.
- [X] T005 Add decision records to `docs/12-appendix/decision-log.md` (next sequential ids from DR-103), citing only sources already in the register. Each record's **Affects** line lists section folders only (for example `06-extensibility`, `10-roadmap-maturity`, `12-appendix`); diagram ids appear only in the Decision text:
  - **DR-103 Section 10 page set and single homes**: an overview plus eight pages (stage criteria, maturity assessment, gate reviews, evidence packs, roadmap planning, capabilities and controls, federation, sustain and revert); section 10 is the single home of the stage criteria and the evidence pack template; the clause label rule (sections 04, 06, 07, and 08 may quote clause text word for word, first-letter case aside, and update it in the same change); D-10-01 and D-10-02 are replaced and `maturity-controls.drawio.svg` is deleted;
  - **DR-104 Stage criteria changes**: a measurement evidence clause per stage; champion coverage in the adoption clauses with the ADO-L row in section 09; the testable definitions (several business units, two stable release cycles with the monthly section 06 cadence, operational acceptance, agentic processes within limits); criterion levels and classes, with each stage's mandatory controls as control criteria of its own gate (analysis decision 2026-11-24); the Production release criteria and pipeline-dependent mandatory controls not applicable without Medium- or High-tier items (analysis decision 2026-11-24); mandatory controls evidenced by a clause mapped to it, with one pack item; each stage's mandatory controls include the section 05 baseline controls assigned to it, for the risk tiers in use, and a change to a baseline control's stage or minimum tier follows criteria change control; earlier stages' mandatory controls evidenced through control KPI status or dated confirmations; "baselines recorded (VAL-L)" moved from the Foundation cross-cutting row to the Foundation measurement clause; criteria change control;
  - **DR-105 Widened Controlled pilot objective**: replaces "built-in capabilities and skills-only plugins first" with skills-only plugins, agents in Copilot Chat, Cowork, prebuilt connectors, custom integrations, and pay-as-you-go agents for named pilot groups, each with its controls; personal skills come with Copilot Chat and Cowork access under the section 06 rule (analysis decision 2026-11-24); Copilot Chat for all employees from Foundation; the autonomy rule covers agents and Cowork only [S-087], [S-485], [S-045];
  - **DR-106 Foundation agent access**: User access set to the platform team's test group, Agent Builder sharing "No users", pay-as-you-go billing off, evidenced by a tenant test with an unlicensed and a licensed account, with a section 04 exception and compensating controls if the test fails, because Microsoft doesn't document whether User access covers unlicensed Copilot Chat users or stops Agent Builder creation (plan decision 2026-11-24) [S-087], [S-265], [S-485];
  - **DR-107 Maturity assessment**: exit criteria only, no score; placement counting from Foundation; met, not met, or not applicable with inventory proof; criterion levels; assessment cadence and scope;
  - **DR-108 Gate decisions**: seven decision options; gate names by the stage they close; conditional advance for "other" criteria only, due within one quarter; gate risk acceptance by the executive sponsor on the reviewer's rating, with the new glossary role;
  - **DR-109 Evidence packs**: template per gate with fixed items; evidence age of 90 days for readings, approvals valid until changed; group-level only; audit sample as Purview search metadata; 3-year retention;
  - **DR-110 Roadmap**: workstream owners; three horizons; target stage with Scale as a valid end state and target confirmed; typical durations as planning estimates; communication; planning ahead with Message center and the Microsoft Copilot Roadmap;
  - **DR-111 Federation**: stage unit; first business-unit stages at the organization's Production gate; Controlled pilot start or fast track, with the failed fast-track rule; regions as entry requirements; integration rollout by pattern and tier with a financial services example;
  - **DR-112 Targeted re-check and revert**: "re-gate" replaced by targeted re-check; risk and planned triggers with timing; major Microsoft change and policy change tests; revert rule with scoped revert first; path back without a full gate; business-unit stages in an organization revert;
  - **DR-113 Microsoft's Agentic AI adoption maturity model**: named once as a Microsoft diagnostic with an indicative mapping (Foundation 100 to 200, Controlled pilot 200, Production 300, Scale 400, Agentic enterprise 400 to 500), labeled a North Star interpretation, never a gate criterion (plan decision 2026-11-24) [S-484]; amends the DR-037 context statement "No Microsoft source defines a maturity model"; also add a line `- **Amended by**: DR-113 (2026-11-24)` to DR-037;
  - **DR-114 Release audiences and Agent 365 licensing by stage**: Frontier only for named pilot groups and the Frontier subset, kept away from regulated data; Standard by default; Deferred for the services it covers, with Copilot coverage not documented [S-223], [S-224]; Agent 365 core registry and block at every stage, section 05 High-tier Agent 365 controls from Production, Agent 365 risk signals required for unattended agents at Agentic enterprise [S-081], [S-082];
  - **DR-115 Release cadence and operational acceptance**: the section 06 pipeline releases monthly by default (North Star default, adjustable, home in section 06) as the unit of the "stable release cycle"; operational acceptance as a signed handover.

**Checkpoint**: Foundation ready; user story work can begin

---

## Phase 3: User Story 1 - Assess current maturity and find the gaps (Priority: P1) 🎯 MVP

**Goal**: Program leads and the AI council get the single home of the stage criteria and an assessment method that places the organization and lists the gaps for the next gate.

**Independent Test**: For the sample organization (Copilot Chat on for all employees, 300 Microsoft 365 Copilot licenses in two business units, Cowork not enabled, audit on, no oversharing assessment), a reader determines the current stage and lists the unmet exit criteria per dimension with their owners (spec US1, SC-001, SC-007).

- [X] T006 [P] [US1] Create `docs/10-roadmap-maturity/stage-criteria.md` (audience: program lead, AI council, enterprise architect, platform owner, security and compliance reviewer), with a `length-justification` (the five stage tables with one evidence clause per dimension must stay together as the single home of gate criteria). It covers:
  - one line per stage (objectives, KPIs as ids linked to `../09-measurement-kpis/kpi-catalog.md`, entry criteria: the previous stage's exit criteria; Foundation: executive sponsor and program lead named), then one table per stage "Dimension | Exit criterion (evidence clause) | Level | Class | Producing page" with a mandatory controls row (class mandatory control; the stage's mandatory controls are control criteria of its own gate, with a link to the gate scope in `gate-reviews.md`; the row includes "section 05 baseline controls for this stage in place, for the risk tiers in use" linking `../05-security-compliance-responsible-ai/control-baseline.md`, which replaces the Foundation-only "security control baseline" wording; a control already shown by a clause reads "evidenced by the <dimension> clause"; the pipeline-dependent Production controls carry the not-applicable rule), a cross-cutting row, and the seven dimension rows exactly as in the research R3 table, keeping every existing clause's meaning and quoted label, moving "baselines recorded (VAL-L)" from the Foundation cross-cutting row to the Foundation measurement clause, tagging the Controlled pilot extensibility clause "business unit" (the catalog part is met with the organization's catalog evidence under the criterion-level rule), and adding only the changes marked there (Foundation security "agent access test recorded"; Controlled pilot cost "pay-as-you-go billing policy with budget and alerts where pilot groups use metered agents"; Controlled pilot governance "including the sources of pilot connectors"; the four adoption clauses with champion coverage; the five measurement clauses);
  - the Controlled pilot objective "Validate scenarios with named groups: built-in capabilities, skills-only plugins, agents, Cowork, prebuilt connectors, and custom integrations for named pilot groups", noting the change from "built-in capabilities and skills-only plugins first" with a link to the decision log;
  - mandatory controls per stage from the old overview table, plus Foundation "agent access off outside the platform test group" and "Copilot settings reviewed" (link `capabilities-and-controls.md`), and Agentic enterprise "runtime risk monitoring" realized through Microsoft Agent 365 risk signals, which need Microsoft 365 E7 or Agent 365 [S-082];
  - the class rule: security and compliance, reliability, and governance criteria and every mandatory control are control criteria; all others are "other" (link `gate-reviews.md` for conditions);
  - the testable definitions table "Criterion | Stage | Met when" (North Star default, home here);
  - champion coverage per stage (North Star default, home here) with links to `../07-adoption-change/champions-and-community.md` (ratio) and `../09-measurement-kpis/targets-and-thresholds.md` (threshold row);
  - criterion levels, criteria change control, and the clause label rule (North Star defaults, home here);
  - the section 09 gate hold rule linked, not restated (`../09-measurement-kpis/reviews-and-actions.md`);
  - edge case as a short bullet: a criterion that depends on a preview or Frontier feature, or on a feature Microsoft withdraws, uses a generally available alternative or is waived through a section 04 exception with an expiry (link `../04-governance-operating-model/approvals-and-exceptions.md`), and the change follows criteria change control;
  - generic diagram `D-10-03` (stage criteria anatomy: stage → objectives, mandatory controls, KPIs, entry criteria, exit criteria → evidence clause per dimension → level (organization, business unit) → class (mandatory control, control criterion, other) → producing page → assessment status);
  - deferred: "Organization-specific numeric targets per criterion (deepen in an organization-specific annex, outside the North Star)".
- [X] T007 [US1] Create `docs/10-roadmap-maturity/diagrams/stage-criteria.drawio.svg` and embed it in `stage-criteria.md` as `D-10-04` (evidence clause production) with Steps, Legend, Caption, Description, and Sources (depends on T006):
  - **Boundaries**:
    - Microsoft 365 admin center (labeled shape): cost management and spending policies, agent settings, usage reports;
    - Microsoft Agent 365 (`Agent365_scalable` icon): registry with owners;
    - Microsoft Entra ID (icon) and Microsoft Purview (labeled shape): Conditional Access, audit, DSPM;
    - the organization's Azure subscription: Monitor (icon) for integration service levels;
    - program records: AI council records (`People Team` glyph), wave-close summaries (`Calendar Month` glyph), KPI scorecard or store (`Data Bar Vertical` glyph);
    - section 10: stage criteria (`Clipboard Task List` glyph) → stage gate (`Checkmark Circle` glyph).
  - **Numbered steps**:
    1. Cost evidence comes from cost management and spending policies (section 03).
    2. Governance evidence comes from AI council records and the Agent 365 registry (section 04).
    3. Security evidence comes from Microsoft Entra and Microsoft Purview (section 05).
    4. Extensibility evidence comes from the catalog and the release pipeline (section 06).
    5. Adoption evidence comes from wave-close summaries and champion records (section 07).
    6. Integration evidence comes from integration records and Azure Monitor (section 08).
    7. Measurement evidence comes from the KPI scorecard or store (section 09).
    8. Each clause links its producing page, and the gate checks the clauses of the stage it closes.
- [X] T008 [P] [US1] Create `docs/10-roadmap-maturity/maturity-assessment.md` (audience: program lead, AI council, business-unit governance lead, enterprise architect); add a `length-justification` only if the page exceeds 900 words. It covers:
  - the method as numbered steps (set the scope; collect evidence per criterion; mark met, not met, or not applicable; record gaps with owner, producing page, and roadmap item; propose placement or confirm the stage; the AI council receives the result) (North Star default, home here: the assessment method);
  - the assessment record table "Criterion | Level | Status (met, not met, not applicable) | Evidence | Gap | Gap owner | Producing page | Roadmap item" with an illustrative row in placeholders;
  - the trigger and scope table "Trigger | Assessor | Criteria checked | Receives" (rows: before a gate review; a business unit joins; after an organization revert; yearly; first placement; after target confirmed) (North Star default, home here);
  - the placement rule and the not applicable rule (North Star defaults, home here), and criterion levels in business-unit assessments (linking `stage-criteria.md`);
  - the worked example for SC-001: the sample organization is placed in Foundation because the Foundation mandatory control "oversharing assessment" (section 05 control baseline) and the Foundation security clause "baseline controls in place" are unmet; list the unmet Foundation criteria per dimension with owners (workstream owners from `roadmap-planning.md`) and producing pages; the 300 live licenses are brought under Foundation controls or recorded as section 04 exceptions with an expiry; Copilot Chat for all employees stays, provided audit is on and Copilot settings are reviewed; agent access is narrowed to the platform test group;
  - Microsoft sources an assessor uses: the Microsoft Copilot readiness report (eligible users and suggested pilot candidates, the top 25% of non-licensed users by app use; covers Microsoft 365 Copilot licensing only, not Copilot Chat or Cowork; not in government clouds) [S-157]; the DSPM data risk assessment [S-106]; the Agent 365 registry export [S-082]; Conditional Access report-only results [S-490]; Microsoft's Agentic AI adoption maturity model as an optional diagnostic (link `index.md`) [S-484];
  - edge cases as short bullets: capabilities live beyond the placed stage; a small organization with one business unit (not applicable with inventory proof); a merger or reorganization (units assessed again);
  - generic diagram `D-10-05` (assessment and placement: scope → evidence per criterion → met, not met, not applicable (inventory proof) → count from Foundation → first stage not fully met → gaps with owner, producing page, roadmap item → AI council placement decision);
  - deferred: "Assessment questionnaires and tooling (deepen in an organization-specific annex, outside the North Star)".
- [X] T009 [US1] Create `docs/10-roadmap-maturity/diagrams/maturity-assessment.drawio.svg` and embed it as `D-10-06` (assessment evidence from Microsoft sources) (depends on T008):
  - **Boundaries**:
    - Microsoft 365 admin center (labeled shape): Copilot readiness report, agent settings, spending policies;
    - Microsoft Purview (labeled shape): audit status, DSPM data risk assessment;
    - Microsoft Entra ID (icon): Conditional Access report-only and enforced;
    - Microsoft Agent 365 (`Agent365_scalable` icon): registry export;
    - program: program lead (`People` glyph), assessment record (`Clipboard Task List` glyph), roadmap items (`Flag` glyph), AI council (`People Team` glyph).
  - **Numbered steps**:
    1. The readiness report shows eligible users and suggested pilot candidates (Microsoft 365 Copilot only).
    2. The DSPM data risk assessment shows oversharing on the most used sites.
    3. Audit status confirms that Copilot and Cowork interactions are recorded.
    4. Conditional Access results show report-only or enforced policies.
    5. The registry export lists live agents and their owners.
    6. Admin center settings show agent access, spending policies, and Cowork access.
    7. The program lead records the status per criterion and turns gaps into roadmap items.
    8. The AI council receives the result and decides the placement.
- [X] T010 [US1] Resolve and register for the stage criteria in `docs/07-adoption-change/measuring-adoption.md`, `docs/07-adoption-change/champions-and-community.md`, `docs/09-measurement-kpis/targets-and-thresholds.md`, `docs/06-extensibility/release-pipeline.md`, and `docs/12-appendix/` (depends on T006–T009):
  - in `docs/07-adoption-change/measuring-adoption.md`, update the adoption clause labels word for word with `stage-criteria.md`: Controlled pilot "pilot wave closed, an active champion in every pilot team"; Production "light track open, pilot and one further wave closed, support targets met, an active champion in every team of each live wave"; Scale "organization-wide launch done, re-enablement running, champion ratio met across the wave program"; Agentic enterprise "Cowork module, Frontier subset, and Scale champion coverage sustained"; add "champion roster per team" to the producing activity of the four rows; change the link to the gate criteria on that page to `../10-roadmap-maturity/stage-criteria.md`;
  - in `docs/07-adoption-change/champions-and-community.md`, replace "Deferred: Champion coverage targets per maturity stage (deepen in 10-roadmap-maturity)" with `- Champion coverage per stage: adoption clauses in [Stage criteria](../10-roadmap-maturity/stage-criteria.md); thresholds in [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md).` and add "Deferred: Country-specific champion recognition and incentive rules (deepen in an organization-specific annex, outside the North Star)";
  - in `docs/09-measurement-kpis/targets-and-thresholds.md`, add the row `| ADO-L Champion coverage per team | – | 100% of pilot teams | 100% of teams in live waves | 100% of teams meet the section 07 ratio | 100% (Scale coverage sustained) | – | 0 |` after the existing ADO-L rows, and one sentence under the table linking `../07-adoption-change/champions-and-community.md` (ratio) and `../10-roadmap-maturity/stage-criteria.md` (clause);
  - in `docs/06-extensibility/release-pipeline.md`, add to "Release pipeline: update and rollback" one sentence: "North Star default, adjustable: the pipeline releases on a monthly schedule; two consecutive stable monthly releases meet the Production criterion in [Stage criteria](../10-roadmap-maturity/stage-criteria.md)."; keep the page within its length rule;
  - append `D-10-03` to `D-10-06` at the end of `docs/12-appendix/diagram-index.md` (after the last row) with the session-local helper `diagidx_005.py`;
  - add the new source ids cited by the US1 pages (S-490) with `sources_009.py add`, and `Used in` 10 for reused sources (for example S-106, S-112).
- [X] T011 [US1] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US1 files (keeping broken links to sibling section 10 pages, per the Links rule), and run SC-001 and SC-007 from `specs/009-roadmap-maturity/quickstart.md`

**Checkpoint**: US1 complete and independently reviewable (MVP)

---

## Phase 4: User Story 2 - Pass a stage gate with an evidence pack (Priority: P1)

**Goal**: The AI council, the program lead, and the KPI owners get a repeatable gate process and an evidence pack template per gate.

**Independent Test**: For the gate from Controlled pilot to Production, a reader assembles the evidence pack (every item, its producer, its producing page, and its acceptance rule) and states the decision when one control KPI has no data (spec US2, SC-002).

- [X] T012 [P] [US2] Create `docs/10-roadmap-maturity/gate-reviews.md` (audience: AI council, executive sponsor, program lead, security and compliance reviewer, business-unit governance lead); add a `length-justification` only if the page exceeds 900 words. It covers:
  - the gate process as numbered steps: the program lead (or the business-unit governance lead for a unit) assembles the pack; the monthly program review prepares it; the security and compliance reviewer rates the residual risk; the AI council decides at the quarterly steering review or an extra review when the evidence is ready (link `../04-governance-operating-model/decision-rights-and-forums.md` and `../09-measurement-kpis/reviews-and-actions.md`); gate scope (North Star default, home here): the gate checks the exit criteria and mandatory controls of the stage it closes, plus the mandatory controls of all earlier stages;
  - gate names (North Star default, home here), with all five gates written in full;
  - the decision options table "Result | When | What changes | Record" with the seven results (North Star default, home here); target confirmed links `sustain-and-revert.md`; scoped and organization revert link `sustain-and-revert.md`; placement links `maturity-assessment.md`;
  - conditional advance and gate risk acceptance (North Star defaults, home here);
  - the section 09 gate hold rule and its release path through a time-limited section 04 exception, linked, not restated, with the SC-002 case: a control KPI without data holds the gate;
  - the record: the AI council decision record (tool the organization's choice) with the gate decision fields from data-model "Gate decision" (gate and scope; result; named KPI status; conditions "Criterion (class "other" only), owner, due date of at most one quarter"; not-applicable confirmations; residual risk rating and executive sponsor acceptance; business-unit stages set; release path; record), and the section 12 decision log for changes to the model;
  - Microsoft context: Microsoft's Cowork implementation guidance uses per-workflow exit gates with go, hold, or pivot decisions and a pilot charter [S-284]; they run inside a wave for each Cowork workflow and feed the integration and adoption evidence; they are not stage gates;
  - edge case as a short bullet: when the executive sponsor or the AI council changes, decision rights are confirmed again under section 04 before the next gate (link `../04-governance-operating-model/decision-rights-and-forums.md`);
  - generic diagram `D-10-07` (gate decision flow: pack → hold rule check → criteria met? → advance; other criteria unmet → advance with conditions or hold; control criterion unmet → hold; target stage fully met → target confirmed; problem after the stage → scoped revert or organization revert);
  - deferred: "Organization-specific AI council templates and meeting records (deepen in an organization-specific annex, outside the North Star)".
- [X] T013 [US2] Create `docs/10-roadmap-maturity/diagrams/gate-reviews.drawio.svg` and embed it as `D-10-08` (gate forums and records) (depends on T012):
  - **Boundaries**:
    - program: program lead (`People` glyph), monthly program review (`Calendar Month` glyph), evidence pack (`Clipboard Task List` glyph) in the evidence pack store (labeled neutral shape, the organization's choice);
    - AI council (`People Team` glyph) with the executive sponsor and the security and compliance reviewer; decision record (`Document Bullet List` glyph); section 12 decision log (labeled shape); section 04 exception (`Lock Shield` glyph);
    - Microsoft 365 tenant: Microsoft Entra ID (icon) pilot and wave groups; Microsoft 365 admin center (labeled shape) agent access, spending policies, release preferences.
  - **Numbered steps**:
    1. The program lead assembles the evidence pack.
    2. The monthly program review prepares the gate.
    3. The security and compliance reviewer rates the residual risk.
    4. The AI council decides at the quarterly steering review or an extra review; the executive sponsor accepts the residual risk.
    5. The decision record keeps the result, conditions, and not-applicable confirmations.
    6. A held gate is released before recovery only through a time-limited section 04 exception.
    7. After an advance, Microsoft Entra groups and admin center settings widen per the capability unlock table.
    8. Changes to the model go to the section 12 decision log.
- [X] T014 [P] [US2] Create `docs/10-roadmap-maturity/evidence-packs.md` (audience: program lead, AI council, security and compliance reviewer, platform owner, cost owner), with a `length-justification` (four gate templates, the KPI extract layout, and the platform evidence table must stay together so one pack can be assembled from one page). It covers:
  - fixed items and the per-gate templates: one table per gate (Foundation gate, Controlled pilot gate, Production gate, Scale gate) "Item | Content | Producer | Producing page | Acceptance rule | Evidence type (age)", listing the fixed items, the item "mandatory controls of earlier stages" (control KPI status from the KPI extract; dated confirmation by the platform owner and the security and compliance reviewer for controls without a KPI), one item per mandatory control of the closing stage not already evidenced by a clause, and one item per evidence clause of that stage (from `stage-criteria.md`); short variants for placement (all stages' criteria) and target confirmed (the target stage's criteria plus all mandatory controls) (North Star default, home here); the Production gate includes the operational acceptance handover and the "audit retention verified" item with the acceptance rule "a Purview audit retention policy covers Copilot and Cowork records for the period section 05 requires; Audit (Premium) keeps them 180 days by default" [S-454], and states that the two release criteria and the pipeline-dependent mandatory controls are not applicable, with the inventory as proof, when no Medium- or High-tier item exists (link `stage-criteria.md`);
  - the KPI extract layout: one row per KPI the stage names, grouped by dimension, with the section 09 fields linked to `../09-measurement-kpis/reviews-and-actions.md`, not redefined;
  - evidence age, privacy, and retention (North Star defaults, home here);
  - the platform evidence table "Platform | Evidence for the gate | Gates | License (03) | Status (date)" from research R6: Microsoft Agent 365 registry export (core) [S-082], [S-081], [S-024]; Purview audit sample (search criteria, date, "Total results" count, result; search range at most 180 days) [S-103], [S-488]; DSPM data risk assessment export (new DSPM GA; custom results expire after 30 days, so export them into the pack) [S-106], [S-112], [S-491]; SharePoint Advanced Management permission state reports and site access review completion (reports with per-user counts stay out of the pack) [S-092]; Purview DLP for the "Microsoft Copilot, Copilot Chat, and Copilot Cowork" location in simulation, then on [S-101]; Microsoft Entra Conditional Access report-only and enforced results [S-490], [S-465] and access review completion counts from the history report [S-489], [S-202]; Microsoft Entra Agent ID sponsors for High-tier agents [S-116];
  - the group-level rule applied to each platform (counts and summaries, never per-user rows);
  - an owner-supplied evidence row: where Microsoft offers no report (for example Cowork coverage gaps), the producer supplies the evidence with an acceptance rule, as in section 09 (link `../09-measurement-kpis/kpi-catalog.md`);
  - "not documented" items: a group-scoped Conditional Access enforcement report; the retention of Agent 365 registry and risk data (verified 2026-11-24);
  - inconsistencies with dates: Audit (Premium) "up to one year" needs a retention policy for Copilot records [S-454]; registry export described as CSV and Excel [S-082]; DSPM naming ("DSPM for AI (classic)") [S-491];
  - generic diagram `D-10-09` (evidence pack anatomy: fixed items + one item per evidence clause → evidence age check → group-level check → pack → gate decision → kept 3 years);
  - deferred: "Automated assembly of evidence packs from the measurement data store (deepen in 11-continuous-evaluation)".
- [X] T015 [US2] Create `docs/10-roadmap-maturity/diagrams/evidence-packs.drawio.svg` and embed it as `D-10-10` (platform evidence flow) (depends on T014):
  - **Boundaries**:
    - Microsoft 365 tenant: Microsoft Agent 365 (`Agent365_scalable` icon) registry export; Microsoft Purview (labeled shape) audit search, DSPM assessment, DLP; SharePoint Advanced Management (labeled shape) permission reports; Microsoft Entra ID (icon) sign-in logs with Conditional Access results; Microsoft Entra ID Governance (icon) access review history; Microsoft 365 admin center (labeled shape) cost management;
    - measurement: KPI scorecard or store (`Data Bar Vertical` glyph);
    - program: group-level summary step (`Lock Shield` glyph), evidence pack (`Clipboard Task List` glyph) in the evidence pack store (labeled neutral shape, the organization's choice), AI council (`People Team` glyph).
  - **Numbered steps**:
    1. The registry export gives agents, owners, and status.
    2. An audit search gives criteria, date, and the total count for the audit sample.
    3. The DSPM assessment export gives oversharing counts for the top sites.
    4. Permission reports and site access reviews show remediation progress.
    5. Sign-in logs show Conditional Access in report-only or enforced.
    6. Access review history gives completion counts.
    7. Cost management and the KPI scorecard give the cost report and the KPI extract.
    8. Only group-level summaries enter the pack, which goes to the AI council and is kept 3 years.
- [X] T016 [US2] Resolve and register for gates and evidence packs in `docs/07-adoption-change/index.md`, `docs/09-measurement-kpis/reviews-and-actions.md`, and `docs/12-appendix/` (depends on T012–T015):
  - in `docs/07-adoption-change/index.md`, replace "Deferred: Gate evidence templates (deepen in 10-roadmap-maturity)" with `- Gate evidence templates: [Evidence packs](../10-roadmap-maturity/evidence-packs.md).` and add "Deferred: Organization-specific wave calendars and gate dates (deepen in an organization-specific annex, outside the North Star)";
  - in `docs/09-measurement-kpis/reviews-and-actions.md`, replace "Deferred: Sample evidence pack templates per gate, including the KPI extract layout (deepen in 10-roadmap-maturity)" with `- Evidence pack templates and the KPI extract layout: [Evidence packs](../10-roadmap-maturity/evidence-packs.md).` and add "Deferred: Automated production of the KPI extract for evidence packs (deepen in 11-continuous-evaluation)"; change "section 10 keeps the templates" to link `[Evidence packs](../10-roadmap-maturity/evidence-packs.md)`; point the "material KPI breach" link in the gate hold rule to `../10-roadmap-maturity/stage-criteria.md`;
  - append `D-10-07` to `D-10-10` to `docs/12-appendix/diagram-index.md` with `diagidx_005.py`;
  - add the new source ids cited by the US2 pages (S-488, S-489, S-491) with `sources_009.py add`, and `Used in` 10 for reused sources (for example S-092, S-101, S-103, S-116, S-202, S-454, S-465).
- [X] T017 [US2] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US2 files, and run SC-002 from `specs/009-roadmap-maturity/quickstart.md`

**Checkpoint**: US2 complete

---

## Phase 5: User Story 3 - Build and keep the roadmap (Priority: P1)

**Goal**: The program lead, enterprise architects, and platform owners get one roadmap structure that sequences the work of all sections toward the next gates.

**Independent Test**: For an organization entering the Controlled pilot, a reader drafts the roadmap for the next planning horizons with workstreams, items, dependencies, owners, and the gate criterion each item serves (spec US3, SC-003).

- [X] T018 [US3] Create `docs/10-roadmap-maturity/roadmap-planning.md` (audience: program lead, enterprise architect, platform owner, cost owner, security and compliance reviewer, AI council); add a `length-justification` only if the page exceeds 900 words. It covers:
  - the workstream table "Workstream | Owner | Sections | Evidence clauses owned" (North Star default, home here);
  - the roadmap item table "Item | Workstream | Gate criterion served | Owner | Horizon | Depends on | Status" with two illustrative rows in placeholders; status values "planned, in progress, done, held";
  - horizons, target stage, stage durations (with the consistency note: the section 07 pilot wave of 6 to 8 weeks plus the section 09 outcome window in weeks 9 to 12 fit the Controlled pilot range; two monthly release cycles fit Production; Microsoft publishes no program stage durations, verified 2026-11-24), roadmap review and change, and communication (North Star defaults, home here);
  - the critical-path dependency table "Before | After | Required by" with the FR-013 rows: licensing groups and spending policies before a wave (`../03-licensing-and-cost/spending-policy-patterns.md`); Cowork access only through the spending policy group (`../03-licensing-and-cost/spending-policy-patterns.md`, `../05-security-compliance-responsible-ai/identity-and-access.md`); oversharing remediation before broad connector rollout (`../05-security-compliance-responsible-ai/oversharing-remediation.md`, `../08-integration-workflows/integration-patterns.md`); network and identity runbooks verified before a wave (`../08-integration-workflows/network-runbook.md`, `identity-runbook.md`); the governance catalog before extensions are published (`../06-extensibility/publishing-and-catalog.md`); baselines recorded before go-live (`../09-measurement-kpis/value-measurement.md`); plus the Foundation agent access test before agents reach pilot groups (`capabilities-and-controls.md`);
  - planning ahead for Microsoft changes: Message center gives at least 30 days' notice for changes that need admin action and tags major updates and deferred features [S-222]; the Microsoft Copilot Roadmap lists features as in development, rolling out, or launched, and its dates are subject to change [S-487]; release notes describe gradual rollout within a tenant [S-220]; section 11 evaluates (link, placeholder);
  - Microsoft's adoption phases stated once: they run inside each wave (link `../07-adoption-change/adoption-strategy.md`); the stages are program-level gates; note the phase-name inconsistency (Plan, Implement, Adopt, Manage, Improve on the adoption site and Learn versus the Success Kit's four phases, verified 2026-11-24) [S-151] without mapping either to the stages;
  - the roadmap tool is the organization's choice;
  - generic diagram `D-10-11` (workstreams across the three horizons, with critical-path arrows to the next gate);
  - deferred: "Organization-specific roadmaps, target stages, and gate dates (deepen in an organization-specific annex, outside the North Star)".
- [X] T019 [US3] Create `docs/10-roadmap-maturity/diagrams/roadmap-planning.drawio.svg` and embed it as `D-10-12` (Microsoft change intake into the roadmap) (depends on T018):
  - **Boundaries**:
    - Microsoft: Message center (labeled shape), Microsoft Copilot Roadmap (`Globe` glyph, labeled), Microsoft 365 Copilot release notes (`Document Bullet List` glyph);
    - section 11 evaluation (labeled shape, placeholder);
    - Microsoft 365 admin center (labeled shape): release preferences (Frontier, Standard, Deferred); Microsoft Entra ID (icon): Frontier subset and pilot groups;
    - program: roadmap (`Flag` glyph, tool the organization's choice), monthly program review (`Calendar Month` glyph), AI council (`People Team` glyph), employees' quarterly summary (`Mail` glyph).
  - **Numbered steps**:
    1. Message center announces changes at least 30 days ahead when admins must act.
    2. The Microsoft Copilot Roadmap shows features in development, rolling out, or launched.
    3. Section 11 evaluates each change and flags major changes.
    4. The program lead adds planned items to the roadmap horizons.
    5. Release preferences time the rollout: Frontier for the Frontier subset, Standard by default, Deferred where time is needed.
    6. The monthly program review prepares roadmap changes.
    7. The AI council approves the roadmap at the quarterly steering review.
    8. Employees get the quarterly summary of the committed horizon.
- [X] T020 [US3] Register for the roadmap in `docs/12-appendix/` (depends on T018, T019): append `D-10-11` and `D-10-12` to `docs/12-appendix/diagram-index.md` with `diagidx_005.py`; add S-487 with `sources_009.py add`; add `Used in` 10 for S-151, S-220, S-222.
- [X] T021 [US3] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US3 files, and run SC-003 from `specs/009-roadmap-maturity/quickstart.md`

**Checkpoint**: All P1 stories complete

---

## Phase 6: User Story 4 - Sequence Microsoft capabilities and controls by stage (Priority: P2)

**Goal**: Platform owners, security and compliance reviewers, and enterprise architects know which capability may be enabled and which control becomes mandatory at each stage.

**Independent Test**: For Cowork for a business unit, a write-capable connector, and an unattended scheduled agent, a reader names the earliest stage, the prerequisite controls with their home pages, the license, and the status (spec US4, SC-004).

- [X] T022 [US4] Create `docs/10-roadmap-maturity/capabilities-and-controls.md` (audience: platform owner, security and compliance reviewer, enterprise architect, program lead, cost owner), with a `length-justification` (the capability unlock, controls by stage, and release audience tables must stay together to answer "when can we turn this on" in one place). It covers:
  - the capability unlock table "Capability | Pilot groups from | Waves or all users from | Prerequisite controls (home) | Autonomy | License (03) | Status (date)" with the research R8 rows: Copilot Chat prompts (Foundation, all employees; pinned by default and can no longer be unpinned since January 2026) [S-493], [S-486]; agents in Copilot Chat (prebuilt, custom, Agent Builder) (User access options; agents on public data included with Copilot Chat, agents on tenant data pay-as-you-go; creation can't be disabled separately; Researcher and Analyst outside agent settings and licensed only) [S-087], [S-485], [S-265], [S-083]; pay-as-you-go Copilot Chat agents (off by default; billing policy scoped to all users or one group; budget not enforced, alerts are) [S-066], [S-492]; Microsoft 365 Copilot by wave; skills-only plugins from the catalog (Low tier; Controlled pilot for named pilot groups, waves from Production) and personal skills (with Copilot Chat from Foundation and with Cowork access, outside the catalog per `../06-extensibility/publishing-and-catalog.md`); Copilot Cowork (GA for work accounts; access only through a spending policy that selects Cowork; a tenant-wide policy at any limit grants access; customize the default setup before activation) [S-045], [S-006], [S-064]; prebuilt connectors; custom integrations; multi-step or scheduled work with approval (Medium); unattended work (High, Agentic enterprise; Agent 365 risk signals need Microsoft 365 E7 or Agent 365) [S-082];
  - the SC-004 answers readable from the table: Cowork for a business unit (Controlled pilot for named groups; spending policy group, Cowork module; Microsoft 365 Copilot license and usage-based billing; GA); a write-capable connector (Controlled pilot for named groups with integration record, tier approval, and source permissions review; waves from Production); an unattended scheduled agent (Agentic enterprise, High tier);
  - Copilot Chat and agent access, the Foundation agent access enforcement with its tenant test, custom integrations, prebuilt connectors, pay-as-you-go agents, and autonomy per stage (North Star defaults, home here), linking the section 04 autonomy criterion (`../04-governance-operating-model/risk-tiers.md`);
  - the Microsoft controls by stage table "Stage | Microsoft Entra | Microsoft Purview | Microsoft Agent 365 | Microsoft 365 admin center" as a mapping of the `stage-criteria.md` mandatory controls (including the section 05 baseline controls assigned to each stage, for example browsing policies for Cowork browser tasks and retention for Copilot experiences at the Controlled pilot, High-tier agent identities with sponsors and the Insider Risk Management risky AI usage policy at Production) and clauses to the Microsoft settings that realize them (controls mapping, North Star default, home here); settings that realize no mandatory control or clause, for example Agent 365 ownership rules, are labeled "recommended, not a gate criterion": Foundation (security groups for pilot and wave scopes; Conditional Access in report-only [S-490] | audit on, DSPM data risk assessment [S-106] | registry visible, ownership rules [S-082] | agent access to the test group, Agent Builder sharing "No users", Copilot settings reviewed, spending policies customized, pay-as-you-go off [S-087], [S-486]); Controlled pilot (Conditional Access enforced for pilot groups | labeling baseline, DLP for the Copilot location in simulation then on [S-101] | pilot agents registered with owners | agent access and Cowork spending policy for pilot groups, Frontier for the Frontier subset [S-223]); Production (Conditional Access for all users; Entra Agent ID sponsors for High-tier agents [S-116] | audit retention policy verified [S-454] | owners complete, section 05 High-tier Agent 365 controls (fallback manual registry review) | agent access widened per wave, showback); Scale (access reviews of license and spending policy groups [S-202] | DSPM across business units | inventory reconciled | Agent Builder sharing widened); Agentic enterprise (Conditional Access for agents [S-116] | continuous evaluation | risk signals and a tested block [S-082], [S-086] | release preferences reviewed); configuration linked to sections 04 to 06 and 08, not restated;
  - Agent 365 licensing by stage: core registry and block at every stage [S-081]; section 05 High-tier controls from Production (link `../05-security-compliance-responsible-ai/control-baseline.md`); Agent 365 (E7 or stand-alone, `../03-licensing-and-cost/purchasing-and-bundles.md`) required for users of unattended agents at Agentic enterprise;
  - the release audiences table "Audience | Who | From stage | Home" (North Star default, home here): Frontier (preview; tenant setting scoped to all users or specific users and groups; newly published Frontier agents only for enrolled users since 2026-03-29; doesn't override agent settings; no SLA or HIPAA BAA) [S-223], kept away from regulated data (link `../07-adoption-change/champions-and-community.md`); Standard release (default); Deferred release (about 30 days for deferred-eligible major updates of Outlook, OneDrive, SharePoint, Office for the web, Teams, and the admin center; up to 10,000 exceptions; Copilot Chat, agent, and Cowork coverage not documented by Microsoft, verified 2026-11-24) [S-224]; Targeted release retires in January 2027 [S-224];
  - a request to enable a capability before its stage goes through a section 04 exception or a scoped pilot under that stage's controls (link `../04-governance-operating-model/approvals-and-exceptions.md`);
  - "not documented" items: whether User access covers unlicensed Copilot Chat users and pay-as-you-go agents; whether "No users" stops Agent Builder creation (verified 2026-11-24);
  - inconsistencies with dates: Researcher and Analyst outside agent settings [S-083] versus per-agent blocking advice [S-086];
  - generic diagram `D-10-13` (capability unlock sequence: five stage columns with the capabilities that open for pilot groups and for waves, and unattended work only at Agentic enterprise);
  - deferred: "Evaluation of new Microsoft capabilities and their stage placement (deepen in 11-continuous-evaluation)".
- [X] T023 [US4] Create `docs/10-roadmap-maturity/diagrams/capabilities-and-controls.drawio.svg` and embed it as `D-10-14` (Microsoft controls by stage) (depends on T022):
  - **Boundaries**: five stage columns (titled boundary boxes, in order); rows for Microsoft Entra ID (icon), Microsoft Purview (labeled shape), Microsoft Agent 365 (`Agent365_scalable` icon), and the Microsoft 365 admin center (labeled shape); users of Copilot Chat, Microsoft 365 Copilot, and Copilot Cowork (labeled shapes) with `People Audience` glyph.
  - **Numbered steps**:
    1. Foundation: Copilot Chat for all employees with audit on and Copilot settings reviewed.
    2. Foundation: agent access only for the platform test group; Conditional Access in report-only; DSPM assessment.
    3. Controlled pilot: pilot groups get agents, Cowork through a spending policy, and pay-as-you-go agents.
    4. Controlled pilot: Conditional Access enforced and DLP on for pilot groups.
    5. Production: waves widen access; Conditional Access for all users; audit retention verified; owners complete.
    6. Scale: access reviews of license and spending policy groups; Agent Builder sharing widened.
    7. Agentic enterprise: Agent 365 risk signals and a tested block for unattended agents.
    8. Release preferences keep Frontier for the Frontier subset and Standard by default.
- [X] T024 [US4] Register for capabilities and controls in `docs/12-appendix/` (depends on T022, T023): append `D-10-13` and `D-10-14` with `diagidx_005.py`; add S-486, S-492, S-493 with `sources_009.py add`; add `Used in` 10 for reused sources (for example S-006, S-064, S-116, S-490).
- [X] T025 [US4] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US4 files, and run SC-004 from `specs/009-roadmap-maturity/quickstart.md`

**Checkpoint**: US4 complete

---

## Phase 7: User Story 5 - Federate maturity across business units and regions (Priority: P2)

**Goal**: The program lead, business-unit governance leads, and the AI council can bring business units and regions into the model and sequence integrations.

**Independent Test**: A new business unit joins while the organization is at Scale; a reader states its entry requirements, its starting stage, and the evidence for its own gates (spec US5, SC-005).

- [X] T026 [US5] Create `docs/10-roadmap-maturity/federation.md` (audience: program lead, business-unit governance lead, AI council, enterprise architect, security and compliance reviewer); add a `length-justification` only if the page exceeds 900 words. It covers:
  - the stage unit, first business-unit stages, starting stage and fast track, and the failed fast-track check (North Star defaults, home here);
  - the business-unit entry table "Path | When | Entry requirements | Starting stage | Evidence checked | If the check fails" with rows Scale entry with the organization, Controlled pilot start, fast track;
  - entry requirements with links: a named business-unit governance lead (`../04-governance-operating-model/operating-model.md`), wave readiness (`../07-adoption-change/adoption-strategy.md`), the readiness checklists (`../08-integration-workflows/network-runbook.md`, `identity-runbook.md`, `tenant-and-environments.md`);
  - regions: a region holds no stage; residency, legal, and works council requirements (`../05-security-compliance-responsible-ai/compliance-and-privacy.md`, `../08-integration-workflows/tenant-and-environments.md`) are entry requirements before any wave starts there;
  - regulated units: the section 05 regulated-unit pattern; Frontier kept away from regulated data (section 07);
  - the integration rollout sequence table "Order | Integration pattern (08) | Risk tier | Earliest stage | Prerequisite" (North Star default, home here): built-in grounding; read-only Copilot connectors; Cowork connectors and API actions; write-capable connectors and MCP servers; custom-engine agents; multi-agent hand-offs, linking `../08-integration-workflows/integration-patterns.md` and `reference-designs.md` instead of restating them;
  - the financial services example as a short numbered list, building on the compliance evidence worked example in `../08-integration-workflows/worked-examples.md`: read-only research connectors in the pilot; write-capable case actions from Production with High-tier approval; unattended reconciliation only at Agentic enterprise; regulated-unit controls throughout; labeled "Illustrative example";
  - edge cases as short bullets: a unit wants to move faster than the organization (scoped pilot or section 04 exception); agentic work ready in one unit only; a small organization with one unit (not applicable with inventory proof);
  - generic diagram `D-10-15` (business-unit entry paths: joins → entry requirements → Controlled pilot start or fast track (AI council) → own gates → never above the organization's stage; live units at the organization's Production gate → Scale);
  - deferred: "Country-specific residency and works council requirements per region (deepen in 05-security-compliance-responsible-ai)".
- [X] T027 [US5] Create `docs/10-roadmap-maturity/diagrams/federation.drawio.svg` and embed it as `D-10-16` (integration rollout with the financial services example) (depends on T026):
  - **Boundaries**:
    - regulated business unit (`Building` glyph) with its governance lead (`People` glyph);
    - Microsoft 365 tenant: Microsoft 365 Copilot and Copilot Cowork (labeled shapes); Copilot connectors and Cowork connectors (labeled shapes); Microsoft Agent 365 (`Agent365_scalable` icon); Microsoft Entra ID (icon) with agent identities; Microsoft Purview (labeled shape) audit;
    - the organization's Azure subscription: API Management and Function Apps or Container Apps (Azure icons, as in section 08 reference designs) hosting MCP servers;
    - business systems (`Database` glyph) by category (case management, core banking ledger).
  - **Numbered steps**:
    1. Pilot: built-in grounding and read-only research connectors for named pilot groups.
    2. Pilot: source permissions reviewed before each connector.
    3. Production: write-capable case actions through MCP servers with High-tier approval.
    4. Production: agent identities with sponsors for High-tier agents.
    5. Scale: shared hosting and reference designs reused by more business units.
    6. Agentic enterprise: unattended reconciliation with Agent 365 risk signals.
    7. Purview audit records every interaction for the regulated unit.
    8. Each step is gated by the unit's own stage, never above the organization's.
- [X] T028 [US5] Resolve and register for federation in `docs/08-integration-workflows/index.md`, `docs/08-integration-workflows/worked-examples.md`, and `docs/12-appendix/` (depends on T026, T027):
  - in `docs/08-integration-workflows/index.md`, replace "Deferred: Integration rollout sequencing (deepen in 10-roadmap-maturity)" with `- Integration rollout sequencing: [Federation](../10-roadmap-maturity/federation.md).` and add "Deferred: Evaluation of new Microsoft integration capabilities (deepen in 11-continuous-evaluation)";
  - in `docs/08-integration-workflows/worked-examples.md`, replace "Deferred: Integration rollout sequencing per industry (deepen in 10-roadmap-maturity)" with `- Integration rollout sequencing with a financial services example: [Federation](../10-roadmap-maturity/federation.md).`, keeping the existing catalog entry;
  - append `D-10-15` and `D-10-16` with `diagidx_005.py`; add `Used in` 10 for reused sources cited by the page.
- [X] T029 [US5] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US5 files, and run SC-005 from `specs/009-roadmap-maturity/quickstart.md`

**Checkpoint**: US5 complete

---

## Phase 8: User Story 6 - Sustain, re-check, and revert (Priority: P3)

**Goal**: The AI council and the program lead have rules for what happens after a stage is reached, after an incident, and after a Microsoft or policy change.

**Independent Test**: Given a critical incident with an agent while the organization is at Scale, a reader determines whether the stage holds or reverts, which capabilities are withdrawn, and which criteria the targeted re-check covers (spec US6, SC-006).

- [X] T030 [US6] Create `docs/10-roadmap-maturity/sustain-and-revert.md` (audience: AI council, program lead, security and compliance reviewer, platform owner, operations and support); add a `length-justification` only if the page exceeds 900 words. It covers:
  - target reached and sustain checks, including Agentic enterprise sustain (annual stage review, quarterly High-tier recertification per `../04-governance-operating-model/agent-and-extension-lifecycle.md`, continuous evaluation per section 11, the autonomy limits in `capabilities-and-controls.md`) (North Star default, home here);
  - the re-check trigger table "Trigger | Type | Forum | Deadline | Criteria re-checked" with risk and planned triggers, the major Microsoft change test, and the policy change test (North Star defaults, home here); the section 05 severity definition of a critical incident linked (`../05-security-compliance-responsible-ai/incident-response.md`);
  - the revert rule, path back, and business-unit stages in an organization revert (North Star defaults, home here), with the section 05 containment target as the threshold (for example 4 hours for a Critical incident, linked, not restated as a default);
  - the revert actions table "Scope | When | Microsoft control | Communication | Path back": block an agent in the admin center (removes it from users; blocking a SharePoint or Foundry agent affects only Copilot Chat; blocking doesn't revoke connected-service permissions or credentials) [S-086], then disable the agent identity in Microsoft Entra and revoke credentials [S-374]; remove Cowork access by removing users from every spending policy that includes Cowork [S-045]; narrow agent access with User access or per-agent availability [S-087], [S-382]; disconnect or narrow the pay-as-you-go billing policy group (users lose metered agents) [S-492]; pause waves (`../07-adoption-change/adoption-strategy.md`); communication through the section 07 channels (`../07-adoption-change/communication-templates.md`);
  - the SC-006 case: a critical agent incident at Scale holds the next gate and leads to a scoped revert of the agent (block, identity disabled, credentials revoked); organization revert only if a mandatory control fails organization-wide beyond its containment target; the targeted re-check covers the failed criteria and affected controls; the path back without a full gate;
  - a license or budget freeze holds, never reverts;
  - "not documented" items: the time for an agent block to take effect (verified 2026-11-24); containment tests measure it;
  - generic diagram `D-10-17` (re-check and revert flow: trigger → risk or planned → forum and deadline → affected criteria re-checked → met → stage holds; not met → hold, scoped revert, or organization revert (mandatory control failed organization-wide beyond containment) → path back);
  - deferred: "Evaluation of Microsoft changes that trigger targeted re-checks (deepen in 11-continuous-evaluation)".
- [X] T031 [US6] Create `docs/10-roadmap-maturity/diagrams/sustain-and-revert.drawio.svg` and embed it as `D-10-18` (revert controls in Microsoft products) (depends on T030):
  - **Boundaries**:
    - Microsoft 365 admin center (labeled shape): agent block, User access and per-agent availability, spending policies (Cowork), pay-as-you-go billing policy;
    - Microsoft Agent 365 (`Agent365_scalable` icon): registry and risk signals;
    - Microsoft Entra ID (icon): agent identity disabled, credentials revoked, wave groups paused;
    - Microsoft Purview (labeled shape): audit for the investigation;
    - program: AI council (`People Team` glyph), communication (`Mail` glyph), targeted re-check (`Arrow Sync` glyph), path back (`Checkmark Circle` glyph).
  - **Numbered steps**:
    1. A risk signal or incident report reaches operations and support.
    2. The agent is blocked in the admin center.
    3. Its agent identity is disabled and its credentials are revoked in Microsoft Entra.
    4. Cowork access or metered agents are narrowed through spending and billing policies where affected.
    5. Purview audit supports the section 05 investigation.
    6. The AI council decides hold, scoped revert, or organization revert within 10 business days.
    7. Employees are informed through the section 07 channels.
    8. The targeted re-check evidences the failed criteria, and the AI council decides the return.
- [X] T032 [US6] Register for sustain and revert in `docs/12-appendix/` (depends on T030, T031): append `D-10-17` and `D-10-18` with `diagidx_005.py`; add `Used in` 10 for reused sources (for example S-374, S-382).
- [X] T033 [US6] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US6 files, and run SC-006 from `specs/009-roadmap-maturity/quickstart.md`

**Checkpoint**: All user stories complete

---

## Phase 9: Section Overview and Cross-Cutting Updates

**Purpose**: Rewrite the overview, replace the old diagrams, move gate evidence links, and update shared files

- [X] T034 Rewrite `docs/10-roadmap-maturity/index.md` completely as the section overview per `contracts/roadmap-page.md` (audience: program lead, AI council, executive sponsor, enterprise architect, platform owner). It contains:
  - a summary and scope statement (Copilot Studio out of scope; commercial cloud; Microsoft Agent 365, Microsoft Purview, and Microsoft Entra covered where they enable or evidence a stage);
  - the stage summary table "Stage | Objective | Gate it ends with | Typical duration | Main capability unlocked" (durations link `roadmap-planning.md`, objectives link `stage-criteria.md`);
  - the North Star principles as one list, each linking its home page: evidence, not elapsed time (`gate-reviews.md`); controls before capability (`capabilities-and-controls.md`); one home for gate criteria (`stage-criteria.md`); count from Foundation, never skip a gap (`maturity-assessment.md`); the organization's stage caps every business unit (`federation.md`); re-check what changed, never repeat a full gate (`sustain-and-revert.md`);
  - the statement that the five stages are a North Star design; Microsoft's Agentic AI adoption maturity model named once as a Microsoft diagnostic (five levels, five pillars; "not a scorecard") [S-484] with the indicative mapping table "Stage | Typical Microsoft level" (Foundation 100 to 200, Controlled pilot 200, Production 300, Scale 400, Agentic enterprise 400 to 500), labeled "North Star interpretation, indicative", noting that Microsoft assesses levels per pillar and that the Foundation gate already asks for some Level 300 traits; it may inform the target stage and the yearly assessment, never a gate criterion; no Microsoft 365 Copilot-specific maturity model exists (verified 2026-11-24);
  - Microsoft's adoption phases run inside each wave (link `../07-adoption-change/adoption-strategy.md`), stated once;
  - a reading path table "Question | Page" linking all eight pages with the question each answers, covering the five SC-010 questions ("Which stage are we in?" → `maturity-assessment.md`; "What goes into the evidence pack for the next gate?" → `evidence-packs.md`; "When can we turn on write-capable connectors?" → `capabilities-and-controls.md`; "How does a new business unit join?" → `federation.md`; "What happens after a critical agent incident?" → `sustain-and-revert.md`);
  - the role table "Role | Does in section 10" (executive sponsor, AI council, program lead, workstream owners, business-unit governance leads, security and compliance reviewer);
  - key recommendations;
  - known limitations: Frontier and preview items with dates; the Foundation agent access gap and its tenant test; government and sovereign cloud caveats;
  - generic diagram `D-10-01` (maturity path at a glance: five stages, gates named by the stage they close, the target confirmed loop, and the targeted re-check loop), replacing the old stage gates diagram.

  Remove content now homed on subpages: the old stage table (now `stage-criteria.md`), "Evidence-gated progression" (now `gate-reviews.md` and `evidence-packs.md`), "Microsoft controls by stage" (now `capabilities-and-controls.md`), and the old recommendations and diagrams. Replace "Deferred: sample evidence pack templates per gate (deepen in 10-roadmap-maturity)" with a pointer to `evidence-packs.md`; keep the pointers to `../09-measurement-kpis/targets-and-thresholds.md` and the section 07 wave calendar template; add "Deferred: Organization-specific roadmaps, target stages, and gate dates (deepen in an organization-specific annex, outside the North Star)". Replace the old `length-justification` (the stage table has moved); keep one only if the page exceeds 900 words (FR-002).
- [X] T035 Create a new reference-style `docs/10-roadmap-maturity/diagrams/roadmap-landscape.drawio.svg` embedded in `index.md` as `D-10-02`, and delete `docs/10-roadmap-maturity/diagrams/maturity-controls.drawio.svg` (depends on T034):
  - **Boundaries**:
    - program: AI council with the executive sponsor (`People Team` glyph), roadmap (`Flag` glyph), evidence pack (`Clipboard Task List` glyph);
    - users (`People Audience` glyph) of Copilot Chat, Microsoft 365 Copilot, and Copilot Cowork (labeled shapes);
    - Microsoft 365 tenant: Microsoft Entra ID (icon) and Microsoft Entra ID Governance (icon); Microsoft 365 admin center (labeled shape) with agent access, spending policies, and release preferences; Microsoft Purview (labeled shape); Microsoft Agent 365 (`Agent365_scalable` icon).
  - **Numbered steps**:
    1. The AI council sets the target stage and decides each gate.
    2. The roadmap sequences the workstreams toward the next gate.
    3. Microsoft Entra groups scope pilot groups and waves.
    4. Admin center settings unlock capabilities by stage: agent access, Cowork through spending policies, release audiences.
    5. Microsoft Purview and Microsoft Entra controls become mandatory by stage.
    6. Microsoft Agent 365 registers agents and blocks them when needed.
    7. The platforms produce group-level evidence for the pack.
    8. The pack returns to the AI council for the gate decision.
- [X] T036 Move the links that cite gate criteria or stage evidence to `stage-criteria.md` (FR-001). On each line that refers to gate criteria, stage evidence, or an evidence clause and links `../10-roadmap-maturity/index.md`, change the target to `../10-roadmap-maturity/stage-criteria.md` (link text may stay). Related sections links stay on `index.md`. Files: `docs/03-licensing-and-cost/entitlements-and-license-planning.md` (line "gate evidence lives in"), `docs/03-licensing-and-cost/optimization-and-unit-economics.md` ("Gate criteria live in"); `docs/04-governance-operating-model/monitoring-and-improvement.md` (the stage evidence table intro); `docs/05-security-compliance-responsible-ai/control-baseline.md` ("Foundation stage evidence"; also add one sentence after the baseline table: "A change to a control's stage or minimum tier is a stage criteria change and follows the criteria change control in [Stage criteria](../10-roadmap-maturity/stage-criteria.md)."), `compliance-and-privacy.md` ("production stage gate"), `oversharing-remediation.md` ("controlled pilot exit"), `responsible-ai.md` ("Security evidence:" for the agentic enterprise stage); `docs/06-extensibility/maker-enablement.md` (the evidence table intro); `docs/08-integration-workflows/index.md` (the evidence table intro). Skip `docs/07-adoption-change/measuring-adoption.md` and `docs/09-measurement-kpis/reviews-and-actions.md` (done in T010 and T016). Confirm with a search that no line naming "gate criteria", "stage evidence", or "evidence clause" still links `10-roadmap-maturity/index.md`.
- [X] T037 Update `docs/contributing.md` and `docs/README.md` (depends on T034):
  - topic lookup: replace "Exit criteria for a maturity stage" with rows for each section 10 page ("Stage gate criteria and evidence clauses" → `stage-criteria.md`; "Maturity assessment and placement" → `maturity-assessment.md`; "Gate decisions and conditions" → `gate-reviews.md`; "Evidence pack templates" → `evidence-packs.md`; "Roadmap, workstreams, and horizons" → `roadmap-planning.md`; "When a capability can be turned on" → `capabilities-and-controls.md`; "Business units, regions, and integration rollout" → `federation.md`; "Re-checks and reverts" → `sustain-and-revert.md`);
  - follow-up topics: remove the five resolved rows pointing to `10-roadmap-maturity` (07 champion coverage targets per maturity stage; 07 gate evidence templates; 08 integration rollout sequencing, including per industry; 09 evidence pack templates with the KPI extract; 10 sample evidence pack templates per gate);
  - add rows for the new deferred topics, matching each page's deferred wording: 07 country-specific champion recognition and incentive rules → organization-specific annex; 07 wave calendars and gate dates → organization-specific annex; 08 evaluation of new integration capabilities → `11-continuous-evaluation`; 09 automated production of the KPI extract → `11-continuous-evaluation`; 10 organization-specific numeric targets, questionnaires and tooling, AI council templates, roadmaps and gate dates → organization-specific annex; 10 automated assembly of evidence packs, evaluation of new capabilities and their stage placement, evaluation of Microsoft changes that trigger re-checks → `11-continuous-evaluation`; 10 country-specific residency and works council requirements → `05-security-compliance-responsible-ai`;
  - in `docs/README.md`, update the section 10 row purpose ("Stage criteria, maturity assessment, gate reviews and evidence packs, roadmap, capabilities and controls by stage, federation, and re-checks and reverts") and status to match the other deepened sections.
- [X] T038 Update the appendix registers in `docs/12-appendix/` (depends on T034, T035):
  - `docs/12-appendix/diagram-index.md`: replace the old rows D-10-01 "Maturity stage gates" and D-10-02 (Microsoft controls by maturity stage, `maturity-controls.drawio.svg`) in place with the new D-10-01 and D-10-02 titles and source paths; keep D-10-03 to D-10-18 at the end from the story tasks;
  - `docs/12-appendix/traceability.md`: add `10` to the Sections of the "Observability" and "Adoption and enablement" rows, and add the products used as gate evidence to the Observability row: the Agent 365 registry export [S-082], Purview audit search [S-488], access review history [S-489], and Conditional Access report-only results [S-490];
  - `docs/12-appendix/revalidation-checklist.md`, new "Roadmap and maturity items" heading before "How to revalidate":
    - whether admin center User access covers unlicensed Copilot Chat users and pay-as-you-go agents, and whether "No users" stops Agent Builder creation;
    - whether Standard or Deferred release governs Copilot Chat, agents, or Cowork; Targeted release retirement (January 2027);
    - Frontier preview terms (SLA, HIPAA BAA, ISO) and Frontier agents only for enrolled users;
    - agent block propagation time and the block audit event;
    - Agent 365 risk view rollout and the license needed for risk signals;
    - DSPM naming (new DSPM GA versus "DSPM for AI (classic)") and its license matrix;
    - Microsoft adoption phase names (Plan, Implement, Adopt, Manage, Improve versus the Success Kit's four phases) for the section 07 wave mapping;
    - the Agentic AI adoption maturity model levels and pillars;
    - Audit (Premium) default retention for Copilot records (180 days without a policy);
    - the oversharing blueprint structure (three pillars since 2026-11-11);
  - `docs/12-appendix/source-register.md`: refresh the notes of S-081, S-224, S-021, S-221, S-220, and S-222 with their current page dates (verified 2026-11-24), and record in the S-265 note that the URL now redirects to `https://learn.microsoft.com/en-us/plugins/agent-builder-share-manage-agents` (minimal factual corrections);
  - `docs/12-appendix/glossary.md`: confirm every term used on the section 10 pages is defined (T003), and add any missing one.
- [X] T039 Search all of `docs/` for statements that conflict with the new roadmap content and fix them:
  - "re-gate", "Re-run the gate review", or "repeat the gate" (use targeted re-check);
  - "built-in capabilities and skills-only plugins first" as the pilot objective outside a quoted historical record;
  - "advances, holds, or reverts" describing gate results (update to the seven results or link `gate-reviews.md`);
  - "Gate 1" to "Gate 4" numbering, or gate names that point to the stage entered;
  - "not a Microsoft maturity model" or "No Microsoft source defines a maturity model" outside DR-037 (now amended);
  - references to `maturity-controls.drawio.svg` or the old D-10-01 and D-10-02 titles;
  - stage criteria restated or changed outside section 10 (SC-007), and quoted clause labels that don't match `stage-criteria.md`;
  - champion coverage, release cadence, or Agent 365 licensing statements that contradict the new pages.

  Record any substantive correction in `docs/12-appendix/decision-log.md` (Constitution III). Corrections outside section 10 stay minimal and factual, without restructuring (FR-001).

---

## Phase 10: Polish & Validation

- [X] T040 Run `pwsh -File tools/validate-docs.ps1` across all docs and fix remaining failures and warnings; every link between section 10 pages now resolves. Then:
  - confirm that pages above 900 words appear only with a justification;
  - confirm that `git ls-files docs/assets` prints nothing;
  - confirm that only cited ids from S-484 to S-493 are registered;
  - confirm that the quoted clause labels in sections 06, 07, and 08 match `stage-criteria.md` word for word, first-letter case aside, and that no page in sections 03 to 09 adds or changes a gate criterion except through the section 05 control baseline under criteria change control (SC-007);
  - read each section 10 page and confirm that every product or licensing statement carries an `[S-nnn]` citation, every preview, Frontier, conflicting, or changing item has a status and date, each North Star default is labeled on exactly one home page, the maturity model mapping is labeled a North Star interpretation on `index.md` only, and the organization's choices are labeled (SC-008, SC-009).
- [X] T041 Render all section 10 Mermaid diagrams with Mermaid and all section 10 `.drawio.svg` files, and check that:
  - numbered markers match each Steps list and labels do not overlap;
  - diagrams read in grayscale;
  - legends list only the icons and gaps shown;
  - only official icons are used (no Copilot Studio icon, no unofficial logos);
  - the five stage names keep their order, and gates are named by the stage they close.
- [X] T042 Spot-check five roadmap claims in `docs/10-roadmap-maturity/` against Microsoft Learn and record claim, source id, and outcome for the PR description (SC-008):
  - admin center User access offers All users, No users, or Specific users or groups [S-087];
  - Cowork access is granted only through a spending policy that selects Cowork [S-045];
  - Frontier features are preview and can be scoped to specific users and groups [S-223];
  - Agent 365 registry and block are core capabilities, risk signals need Microsoft 365 E7 or Agent 365 [S-081], [S-082];
  - Microsoft's Agentic AI adoption maturity model has five levels and is "not a scorecard" [S-484].
- [X] T043 Run the reader tests in `specs/009-roadmap-maturity/quickstart.md` (SC-001 to SC-006, SC-010) and the completeness and cross-section checks (SC-007, SC-008, SC-009, SC-011), and record the results for the PR description
- [X] T044 Commit `docs/` and `specs/009-roadmap-maturity/` with Conventional Commit messages, push the branch, and open a pull request titled `docs(roadmap): add roadmap and maturity guidance`. Include the constitution compliance check against the five core principles, the spot-check results, and the reader test results, using `--body-file`.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: none
- **Foundational (Phase 2)**: depends on Setup; blocks all stories (glossary, first sources, decisions). New sources are added per story by the register tasks.
- **User Stories (Phases 3–8)**: depend on Foundational. Pages are separate files and can be written in parallel, but shared files are edited one task at a time: `docs/12-appendix/*`, `docs/10-roadmap-maturity/index.md`, and the pages of sections 03 to 09 and 11.
- **Overview and cross-cutting (Phase 9)**: depends on all story pages existing (the reading path and the moved links target them)
- **Polish (Phase 10)**: depends on all previous phases

### User Story Dependencies

- **US1 (P1)**: independent after Foundational; the stage criteria are the base every other page links to.
- **US2 (P1)**: links `stage-criteria.md` (US1) for the clauses in each pack; can be drafted in parallel.
- **US3 (P1)**: links the stage criteria (US1) and the capability page (US4) for the agent access dependency; can be drafted in parallel.
- **US4 (P2)**: independent; its controls table feeds the stage criteria mandatory controls (US1) by link.
- **US5 (P2)**: links the stage criteria (US1) and gate reviews (US2); can be drafted in parallel.
- **US6 (P3)**: links gate reviews (US2), capabilities (US4), and federation (US5); draft in parallel and validate last.

## Parallel Example: After Phase 2

```text
Task: "Create docs/10-roadmap-maturity/stage-criteria.md ..."
Task: "Create docs/10-roadmap-maturity/maturity-assessment.md ..."
Task: "Create docs/10-roadmap-maturity/gate-reviews.md ..."
Task: "Create docs/10-roadmap-maturity/evidence-packs.md ..."
```

`roadmap-planning.md` (T018), `capabilities-and-controls.md` (T022), `federation.md` (T026), and `sustain-and-revert.md` (T030) can also start in parallel. They are not marked `[P]` only because each is the single page of its story. Each diagram task follows its page task, and register tasks run one at a time.

## Implementation Strategy

### MVP (User Story 1)

1. Phases 1 and 2
2. Phase 3 (stage criteria, maturity assessment, adoption label sync, champion row, release cadence)
3. Validate and review (links to later sibling pages stay unresolved until those stories run)

### Incremental Delivery

1. US1 → US2 → US3 (P1: criteria and assessment; gates and evidence packs; roadmap)
2. US4 → US5 (capabilities and controls; federation)
3. US6 (sustain, re-check, and revert)
4. Overview rewrite, link moves, cross-section updates, consistency sweep, and polish, then PR

### Notes

- Never commit icon sets, customer data, tenant identifiers, real dates, or secrets
- Commit after each phase with `type(scope): description`

---

## Phase 11: Convergence

- [X] T045 Add a status label to the "Pay-as-you-go Copilot Chat agents" row of the capability unlock table in `docs/10-roadmap-maturity/capabilities-and-controls.md` (pay-as-you-go billing for Copilot Chat agents carries no preview label; only the Copilot Retrieval API billing is preview, verified 2026-11-24 [S-066]) per FR-015 (partial)
- [X] T046 State Microsoft's adoption phases running inside each wave once, on `docs/10-roadmap-maturity/index.md`, and replace the restatement in `docs/10-roadmap-maturity/roadmap-planning.md` ("Roadmap planning: Microsoft adoption phases") with a link to the overview, keeping only the phase-name inconsistency note there per FR-026 (contradicts)
- [X] T047 Add one sentence to the fixed items intro in `docs/10-roadmap-maturity/evidence-packs.md` that each item in an assembled pack records its date and status (met or not met) per FR-011 and Key Entities: Evidence item (partial)
- [X] T048 Add the recorded rationale to the AI council decision record fields in `docs/10-roadmap-maturity/gate-reviews.md` per Key Entities: Gate decision (partial)
- [X] T049 In the fast-track row of the business-unit entry table in `docs/10-roadmap-maturity/federation.md`, give unit gap conditions an owner and link the conditional advance rule on `gate-reviews.md` (never on mandatory controls or control criteria) per FR-018 (partial)
- [X] T050 Add the target confirmed date and the entry date to the business unit record in the recommendations of `docs/10-roadmap-maturity/federation.md` per Key Entities: Business unit stage record (partial)
