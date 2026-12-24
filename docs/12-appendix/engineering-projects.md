---
title: Engineering projects
section: 12-appendix
status: foundation
audience: [enterprise architect, platform owner, program lead, cost owner, security and compliance reviewer, business-unit governance lead]
last-reviewed: 2026-12-24
diagram-style: reference
length-justification: The portfolio keeps every project's gaps, roadmap fields, work steps, and Copilot and Cowork answer on one page, so the program lead can turn assessment gaps into roadmap items from one reading.
owner: enterprise architect
---

# Engineering projects

## Summary

This page lists the engineering projects an organization builds to run Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork at scale. Each project closes documented gaps from sections 01 to 11, carries every field a section 10 roadmap item needs, and says in labeled work steps how Copilot or Cowork applies: as the main help, with people reviewing (Copilot or Cowork); together with other tools (Combined); or not at all (Automation only). The portfolio is a North Star default, adjustable: an organization takes on the projects whose gaps its [maturity assessment](../10-roadmap-maturity/maturity-assessment.md) finds, and gates still advance on evidence, not on finished projects. Each project is built once and extended per business unit. Further tables acknowledge automation an enterprise already runs, extend the automation catalog, list content Copilot or Cowork can draft, and name the Microsoft product gaps that limit projects. The appendix placement is interim ([DR-143](./decision-log.md)).

## Purpose and audience

The enterprise architect owns this page and reviews it at each quarterly compliance review. The program lead turns the projects that match the organization's assessment gaps into [roadmap items](../10-roadmap-maturity/roadmap-planning.md) and sets their horizon and status; each workstream owner plans and funds its projects; the cost owner and the security and compliance reviewer use each entry's cost consideration and Security and compliance field. Scope: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork for work or school accounts. Copilot Studio is out of scope ([DR-139](./decision-log.md)), and non-commercial clouds and the organization-specific annex are excluded.

## Key considerations

The subsections below explain how the portfolio is built and how Copilot or Cowork applies, then list the capabilities used, the projects by stage, and the tables that complete the portfolio.

### Engineering projects: how the portfolio is built

North Star default, adjustable. The portfolio comes from six kinds of documented gaps in sections 01 to 11: section 10 exit criterion clauses, Deferred detail entries, known limitations, manual procedures, components left to the organization's choice, and statements that Microsoft doesn't document or provide something. A clause needs engineering when its evidence needs something built or integrated, such as a data store, pipeline, automation, integration, extension, report, or test setup, beyond admin settings, policies, and documents; the test is applied per clause, and 41 of the 119 clauses pass it. A gap inventory of 749 items, a snapshot dated 2026-12-05 kept with the feature specification, gives every item one disposition: project, acknowledged item, content work, automation catalog task, Microsoft product gap, or excluded, with a reason or a recorded rule.

The stage criteria don't change, and a gate advances on evidence, not on finished projects. Each project is built once for the organization: a business unit's gap maps to the same project, which its workstream extends, and a project that stores data deploys a regional instance where residency rules require it. The eight tasks of the [automation catalog](../11-continuous-evaluation/automation-catalog.md) stay there, and each is built by one project, which the [catalog task enhancements](#engineering-projects-catalog-task-enhancements) table names with any Copilot or Cowork addition.

### Engineering projects: classes and work steps

Each project's class follows from its labeled work steps:

| Class | Rule |
|---|---|
| Copilot or Cowork | At least one step is labeled Copilot or Cowork, and every other step is done by a person. |
| Combined | At least one Copilot or Cowork step and at least one Tool step. |
| Automation only | No Copilot or Cowork step: other tools do the work, and people approve or decide. |

Every project has at least one Copilot or Cowork or Tool step; work done only by people is content work or excluded. "Copilot or Cowork:" covers Microsoft's Copilot and Cowork orchestration: Copilot Chat, Microsoft's agents, Agent Builder and declarative agents, and Cowork with its skills, plugins, and connectors [S-007], [S-125]. Custom-engine agents and apps that call the Work IQ API are "Tool:" steps. A step marked planned names its announcement source, the date checked, and a released fallback, and the class shows "(planned)" when it changes once each planned step is replaced by its fallback; a preview claim carries its verification date and a fallback that isn't preview.

The person named in a Copilot or Cowork step reviews its output before it is sent, published, or used in a decision, and Cowork asks for approval before it sends, posts, or changes a shared system [S-021]. Cowork scheduled prompts run unattended as the person who created them [S-538], [S-006]. Their actions can be pre-authorized when they are created, but the portfolio pre-authorizes none: the [section 04 risk tier criteria](../04-governance-operating-model/risk-tiers.md) class unattended actions without approval as High autonomy, and [DR-059](./decision-log.md) keeps Cowork's built-in approvals. A Cowork scheduled prompt drafts or prepares, and the person approves every send. Copilot Chat scheduled prompts, being renamed Copilot Chat scheduled tasks, produce drafts only, because their approval exists only as prompt wording [S-572]. The Microsoft 365 Admin agent is used read-only, for questions and summaries under the admin's own roles, never to propose or confirm a change [S-573].

### Engineering projects: capabilities used

Each Copilot or Cowork capability the portfolio names, with its prerequisite, status, and data boundary, stated once; steps and table rows name the capability and cite its source.

| Capability | Used for | License or billing | Status | Data boundary | Source |
|---|---|---|---|---|---|
| Copilot Chat | Summarize, draft, and reason over files and group-level data the person can open | Microsoft 365 Copilot (Premium) for work data [S-020] | GA | The person's permissions, sensitivity labels, and DLP | [S-020] |
| Copilot Cowork | Multi-step work across apps: assemble, draft, file, and send with the person's approval | Microsoft 365 Copilot, usage-based billing, and a spending policy that selects Cowork; credits fall under the spending policy that already covers the person | GA for work or school accounts | The person's permissions, sensitivity labels, and DLP; runs as the person and asks before sending, posting, or changing a shared system | [S-021], [S-006] |
| Cowork scheduled prompt | Recurring Cowork work without the person present | As Copilot Cowork | GA | The person's permissions, sensitivity labels, and DLP; runs as the person who created it; asks for approval before sending, posting, or changing a shared system, and the North Star pre-authorizes no action; 25 per person; offline approval behavior not documented | [S-538], [S-006] |
| Researcher agent | Multi-step research over work data and the web into cited reports | Microsoft 365 Copilot (Premium), which includes agents that use work data [S-020] | GA | The person's permissions, sensitivity labels, and DLP | [S-566] |
| Analyst agent | Analysis of attached Excel or CSV files into insights, charts, and tables | Microsoft 365 Copilot (Premium), which includes agents that use work data [S-020] | GA; code execution not documented, so none is claimed | The person's permissions, sensitivity labels, and DLP; admins can turn it off | [S-567] |
| Copilot Notebooks | A workspace that grounds drafts only in the files and pages added | Microsoft 365 Copilot or Copilot Chat, plus a SharePoint or OneDrive service plan | GA; being renamed Copilot Workspaces | The person's permissions, sensitivity labels, and DLP; answers from the notebook's references | [S-568] |
| Copilot in Excel | Analyze a group-level extract into tables and summaries | Microsoft 365 Copilot (Premium) for the full experience [S-020] | GA; edit mode on iPad and iPhone rolling out | The person's permissions, sensitivity labels, and DLP; changes stay editable under the person's control | [S-569] |
| Copilot in Word | Draft documents and notices from reference files | An eligible Microsoft 365 subscription or Microsoft 365 Copilot | GA; some experiences rolling out | The person's permissions, sensitivity labels, and DLP; the person keeps, revises, or discards the draft | [S-570] |
| Facilitator | Live notes and Word drafts of council and forum meetings | Included with Microsoft 365 Copilot, with an eligible base license and Teams | Notes and Word documents GA; Planner tracking and PowerPoint creation preview (verified 2026-12-24) | The person's permissions, sensitivity labels, and DLP; started by a licensed user; not in 1:1 or group chats | [S-571] |
| Release Communications MCP server | Microsoft 365 roadmap and release data for a Cowork connector | None | Available; unauthenticated | Public release data only | [S-498], [S-125] |

### Engineering projects: portfolio summary

Every active project once, in id order; the id links to its entry.

| Id | Name | Workstream | Stage | Effort | Class |
|---|---|---|---|---|---|
| [EP-01](#ep-01--oversharing-assessment-and-remediation) | Oversharing assessment and remediation | Security and compliance | Foundation | L | Combined |
| [EP-02](#ep-02--release-intelligence-and-feature-evaluation-workspace) | Release intelligence and feature evaluation workspace | Adoption, measurement, and continuous evaluation | Foundation | M | Combined |
| [EP-03](#ep-03--agent-and-extension-evaluation-harness) | Agent and extension evaluation harness | Governance and extensibility | Controlled pilot | L | Combined |
| [EP-04](#ep-04--request-approval-and-exception-workflow) | Request, approval, and exception workflow | Governance and extensibility | Controlled pilot | M | Combined |
| [EP-05](#ep-05--showback-and-unit-cost-reporting) | Showback and unit cost reporting | Licensing and cost | Production | L | Combined |
| [EP-06](#ep-06--extension-and-integration-inventory) | Extension and integration inventory | Governance and extensibility | Production | L | Combined |
| [EP-07](#ep-07--extension-release-pipeline) | Extension release pipeline | Governance and extensibility | Production | L | Combined |
| [EP-08](#ep-08--ai-incident-detection-and-containment) | AI incident detection and containment | Security and compliance | Production | L | Automation only |
| [EP-09](#ep-09--integration-service-levels-and-recovery-testing) | Integration service levels and recovery testing | Integration | Production | M | Combined |
| [EP-10](#ep-10--champion-coverage-and-re-enablement-tooling) | Champion coverage and re-enablement tooling | Adoption, measurement, and continuous evaluation | Production | M | Combined |
| [EP-11](#ep-11--consolidated-measurement-platform) | Consolidated measurement platform | Adoption, measurement, and continuous evaluation | Production | XL | Combined |
| [EP-12](#ep-12--license-lifecycle-automation) | License lifecycle automation | Licensing and cost | Scale | M | Combined |
| [EP-13](#ep-13--shared-integration-hosting-platform) | Shared integration hosting platform | Integration | Scale | XL | Combined |
| [EP-14](#ep-14--program-records-and-gate-evidence-workspace) | Program records and gate evidence workspace | Adoption, measurement, and continuous evaluation | Scale | M | Combined |

### Engineering projects: Foundation

#### EP-01 – Oversharing assessment and remediation

| Field | Value |
|---|---|
| Gaps | [Data governance oversight](../04-governance-operating-model/data-governance-oversight.md): custom assessment results expire after 30 days; [Oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md): custom assessments beyond the top 100 sites; [Evidence packs](../10-roadmap-maturity/evidence-packs.md): DSPM export before expiry; [Maturity assessment](../10-roadmap-maturity/maturity-assessment.md): custom assessment results expire after 30 days; [Stage criteria](../10-roadmap-maturity/stage-criteria.md): oversharing assessment, pilot oversharing remediated, including the [sources of pilot connectors](../06-extensibility/connector-configuration-guide.md#pre-rollout-checks) |
| Outcome | Every wave site is assessed for oversharing and remediated, with progress tracked per site. |
| Component | Control plane |
| Workstream | Security and compliance |
| Owner | security and compliance reviewer |
| Stage | Foundation |
| Gate criteria | Foundation mandatory controls: oversharing assessment; also Controlled pilot governance: pilot oversharing remediated, including the sources of pilot connectors |
| Dependencies | [Section 05 control baseline](../05-security-compliance-responsible-ai/control-baseline.md); [SharePoint oversharing controls](../05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md) |
| Effort | L |
| Success measure | [SEC-L](../09-measurement-kpis/kpi-catalog.md) (2) wave sites remediated |
| Class | Combined |
| Security and compliance | Identities: own accounts; the security and compliance reviewer's admin role for assessments; data: site and sharing counts, Confidential; audit: Purview Audit; regional instances: not needed |

**Work steps**:

1. Tool: Purview DSPM assesses the top 100 sites by usage weekly. Run custom assessments for other wave SharePoint sites and export their results before the 30-day expiry [S-106].
2. Copilot or Cowork: Copilot in Excel ranks sites for investigation from exported counts only [S-569]. The reviewer checks file labels and actual grants before assigning risk.
3. Copilot or Cowork: Copilot Cowork drafts each site owner's remediation request from the plan, and the security and compliance reviewer approves every send [S-021].
4. Person: Site owners fix permissions. The reviewer follows the [site remediation runbook](../05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md#site-remediation-runbook) to verify fixes or temporary protection, record the wave decision and reconcile the next reports.

**Cost consideration**: Cowork credits fall under the spending policy that already covers each person; no figures (section 03 forecast).

#### EP-02 – Release intelligence and feature evaluation workspace

| Field | Value |
|---|---|
| Gaps | [Change intake and triage](../11-continuous-evaluation/change-intake.md): evaluation record store; [Evaluation criteria](../11-continuous-evaluation/evaluation-criteria.md): evaluation record store; [Pilots and release timing](../11-continuous-evaluation/pilots-and-release-timing.md): early rollout observation, pilot calendar; [Process and currency](../11-continuous-evaluation/process-and-currency.md): process measures from evaluation records |
| Outcome | Microsoft and vendor changes arrive as triaged items with a digest, a cited brief per evaluated feature, and one decided record each. |
| Component | Control plane |
| Workstream | Adoption, measurement, and continuous evaluation |
| Owner | program lead (delivered by the platform owner, [Change intake](../11-continuous-evaluation/change-intake.md)) |
| Stage | Foundation |
| Gate criteria | none (section 08 sets up the ITSM flows, including Message center intake, before the controlled pilot) |
| Dependencies | [ITSM flows](../08-integration-workflows/itsm-integration.md) |
| Effort | M |
| Success measure | [GOV-O](../09-measurement-kpis/kpi-catalog.md) (5) changes announced ahead decided before they reach users |
| Class | Combined |
| Security and compliance | Identities: managed identity (Message center flow); own account (platform owner); data: release information and evaluation records, General; audit: ITSM history and Purview Audit; regional instances: not needed |

**Work steps**:

1. Tool: The section 08 Message center intake ([automation catalog](../11-continuous-evaluation/automation-catalog.md)) reads posts through Microsoft Graph and opens one ITSM item per post, as its own managed identity [S-501].
2. Copilot or Cowork: A Cowork scheduled prompt, with the Release Communications MCP server added as a Cowork connector [S-125] through the section 06 route, drafts a weekly change digest; the platform owner reviews it before sharing [S-538], [S-498].
3. Copilot or Cowork: Researcher agent drafts a cited brief for each feature selected for evaluation; the platform owner reviews it before the decision [S-566].
4. Person: The platform owner links roadmap ids to posts by hand; the decision maker for each record's risk tier decides it, and the program lead hands adoption decisions to section 10.

**Cost consideration**: Cowork credits fall under the spending policy that already covers each person; no figures (section 03 forecast).

### Engineering projects: Controlled pilot

#### EP-03 – Agent and extension evaluation harness

| Field | Value |
|---|---|
| Gaps | [KPI catalog](../09-measurement-kpis/kpi-catalog.md): test set KPIs; [Stage criteria](../10-roadmap-maturity/stage-criteria.md): baseline test sets, regression, adversarial, and security testing (evidenced by the extensibility clause; not applicable without Medium- or High-tier items), continuous evaluation, and 2 more; [Quality evaluation](../11-continuous-evaluation/quality-evaluation.md): accessibility tests, red-team runs, a non-preview red-team path, and 2 more |
| Outcome | Every agent and extension has test sets that run on each release and each model change, with adversarial sets for higher tiers. |
| Component | Extensibility plane |
| Workstream | Governance and extensibility |
| Owner | platform owner |
| Stage | Controlled pilot |
| Gate criteria | Controlled pilot mandatory controls: baseline test sets; also Production: regression, adversarial, and security testing; Agentic enterprise: continuous evaluation, model-change regression, High tier red-teamed at recertification |
| Dependencies | none |
| Effort | L |
| Success measure | [QUA-L](../09-measurement-kpis/kpi-catalog.md) (1) test set coverage and (4) re-tests passed after Microsoft changes |
| Class | Combined |
| Security and compliance | Identities: own accounts; test runner with its own identity (the organization's choice); data: test prompts with synthetic or approved sample data, General; audit: test run records kept with each release; regional instances: not needed |

**Work steps**:

1. Copilot or Cowork: Copilot Chat drafts test prompts and expected answers from each extension's design; the business owner reviews them before they join the test set [S-020].
2. Tool: The organization's test tool runs the sets on each release and model change, for example the Evaluations CLI (preview, verified 2026-11-24) with a manual run as the fallback [S-509].
3. Person: The security and compliance reviewer runs the manual red-team round for High-tier extensions at certification and recertification [S-514].
4. Copilot or Cowork: Analyst agent summarizes pass rates per test set into a release-readiness note; the platform owner reviews it before the release decision [S-567].

#### EP-04 – Request, approval, and exception workflow

| Field | Value |
|---|---|
| Gaps | [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md): exception register and decision times; [ITSM integration](../08-integration-workflows/itsm-integration.md): credit request approval, approval automation tools; [Stage criteria](../10-roadmap-maturity/stage-criteria.md): approvals within target times, exceptions within expiry |
| Outcome | Agent, extension, credit, and exception requests run through one tracked workflow that records decision times and exception expiry. |
| Component | Control plane |
| Workstream | Governance and extensibility |
| Owner | platform owner |
| Stage | Controlled pilot |
| Gate criteria | Controlled pilot governance: approvals within target times; also Production governance: exceptions within expiry |
| Dependencies | [ITSM integration](../08-integration-workflows/itsm-integration.md) |
| Effort | M |
| Success measure | [GOV-O](../09-measurement-kpis/kpi-catalog.md) (3) approvals in time and (2) overdue exceptions |
| Class | Combined |
| Security and compliance | Identities: managed identity (reminders); own accounts; data: request records, General; audit: ITSM and approval history; regional instances: not needed |

**Work steps**:

1. Tool: The organization's ITSM tool takes requests and runs approvals, with Power Automate approvals [S-383] and Azure Logic Apps workflows [S-398] as optional examples (the organization's choice).
2. Tool: The workflow records decision times and each exception's owner, rationale, and expiry, and sends reminders before expiry as its own managed identity.
3. Copilot or Cowork: Copilot Chat drafts the decision summary for each request against the section 04 risk tier criteria; the request's reviewer, or the security and compliance reviewer for exceptions, reviews it before the approver decides [S-020].
4. Person: The approver named in section 04 decides; credit requests are redirected to the ITSM tool for the cost owner's approval [S-065], and the platform owner assigns the credits in the admin center.

### Engineering projects: Production

#### EP-05 – Showback and unit cost reporting

| Field | Value |
|---|---|
| Gaps | [Credit budgeting and forecasting](../03-licensing-and-cost/credit-budgeting-and-forecasting.md): per-service credit benchmarks, pay-as-you-go meter forecasting; [Optimization and unit economics](../03-licensing-and-cost/optimization-and-unit-economics.md): support cost per extension, task success sampling, per-extension cost tagging; [Hosting architecture](../08-integration-workflows/hosting-architecture.md): cost allocation by component tags; [Data sources](../09-measurement-kpis/data-sources.md): admin center cost export, Azure cost exports; [Measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md): Azure cost export loads, cost pipeline; [Stage criteria](../10-roadmap-maturity/stage-criteria.md): monthly showback, showback, unit cost per successful task, and 1 more; [Automation catalog](../11-continuous-evaluation/automation-catalog.md): Showback (catalog task) |
| Outcome | One cost feed gives monthly showback, unit cost per successful task, and cost per extension. |
| Component | Observability |
| Workstream | Licensing and cost |
| Owner | cost owner |
| Stage | Production |
| Gate criteria | Production cost: monthly showback; also Scale: showback, unit cost per successful task; Agentic enterprise: total cost per extension reviewed |
| Dependencies | [EP-11](#ep-11--consolidated-measurement-platform) |
| Effort | L |
| Success measure | [COS-O](../09-measurement-kpis/kpi-catalog.md) (3) credits per successful task; exit criterion [monthly showback](../10-roadmap-maturity/stage-criteria.md) |
| Class | Combined |
| Security and compliance | Identities: managed identity (loads); own account; data: group-level cost and credits, Confidential; audit: load logs; regional instances: per the store |

**Work steps**:

1. Tool: The store loads Cost Management API records daily (beta, no production support; admin center export as fallback [S-065]) and tagged Azure cost exports [S-435], [S-440].
2. Tool: Queries join credits with sampled task success and component tags; a chargeback feed is optional (the organization's choice).
3. Copilot or Cowork: A Cowork scheduled prompt drafts the monthly [showback](../03-licensing-and-cost/usage-tracking-and-showback.md) summary for the cost owners' group, and the cost owner approves the send before Cowork sends it [S-538].
4. Copilot or Cowork: Copilot in Excel drafts per-service credit benchmarks from the group-level extract; the cost owner reviews them for the section 03 forecast [S-569].
5. Person: The cost owner and finance partner decide at the monthly cost review.

**Cost consideration**: Cowork credits fall under the spending policy that already covers each person; no figures (section 03 forecast).

#### EP-06 – Extension and integration inventory

| Field | Value |
|---|---|
| Gaps | [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md): monthly registry review, ownerless-agent review; [Monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md): registry snapshots without Agent 365, monthly registry snapshots; [Extension threat model](../06-extensibility/extension-threat-model.md): vendor tool list checks; [Publishing and catalog](../06-extensibility/publishing-and-catalog.md): registry export automation; [Integration operations](../08-integration-workflows/integration-operations.md): recertification triggers; [Capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md): manual registry review fallback; [Stage criteria](../10-roadmap-maturity/stage-criteria.md): registry owners complete, inventory complete, inventory reconciled with deployed assets (evidenced by the cross-cutting clause), and 4 more |
| Outcome | One inventory reconciles the registry, installed packages, and integrations, and drives owner checks, recertification, and retirement. |
| Component | Control plane |
| Workstream | Governance and extensibility |
| Owner | platform owner |
| Stage | Production |
| Gate criteria | Production governance: registry owners complete; integration: inventory complete; also Scale: inventory reconciled with deployed assets, recertification on schedule, retirement tested; Agentic enterprise: High-tier agents recertified quarterly |
| Dependencies | [EP-04](#ep-04--request-approval-and-exception-workflow) |
| Effort | L |
| Success measure | [GOV-L](../09-measurement-kpis/kpi-catalog.md) (1) owned and reviewed assets and (3) recertifications on time |
| Class | Combined |
| Security and compliance | Identities: managed identity (registry export); own account (platform owner, package reads); data: asset records, General; audit: export history and Purview Audit; regional instances: not needed |

**Work steps**:

1. Tool: A scheduled export reads the Agent 365 registry through the Microsoft Graph registry API as a managed identity where Agent 365 or E7 is licensed [S-081], or a monthly snapshot otherwise [S-082]; the package list comes from the Package Management API (beta, delegated only, verified 2026-11-24) under the platform owner's sign-in, with the admin center as the fallback [S-378].
2. Tool: A reconciliation job automates the [monthly registry review](../04-governance-operating-model/agent-365-settings.md#agent-365-monthly-registry-review) comparison. It checks the export against the integration inventory and governance records, flagging ownerless, unregistered, or changed items, including vendor tool lists.
3. Copilot or Cowork: Copilot Cowork drafts each owner's recertification request from the results, and the platform owner approves every send [S-021].
4. Person: Owners recertify or retire; the platform owner runs retirements through the section 06 route.

**Cost consideration**: Cowork credits fall under the spending policy that already covers each person; no figures (section 03 forecast).

#### EP-07 – Extension release pipeline

| Field | Value |
|---|---|
| Gaps | [Release pipeline for extensions](../06-extensibility/release-pipeline.md): manual packaging, manual approval and rollback, packaging for Low extensions, and 1 more; [KPI catalog](../09-measurement-kpis/kpi-catalog.md): release readiness KPIs; [Stage criteria](../10-roadmap-maturity/stage-criteria.md): dev, test, and production separation, release approval, tested rollback, and 2 more |
| Outcome | Medium- and High-tier extensions ship through separate development, test, and production stages with approval, tests, rollback, and shared templates. |
| Component | Extensibility plane |
| Workstream | Governance and extensibility |
| Owner | platform owner |
| Stage | Production |
| Gate criteria | Production extensibility: pipeline live for Medium and High; mandatory controls: separation, release approval; cross-cutting: tested rollback; also Scale: shared templates reused |
| Dependencies | [EP-03](#ep-03--agent-and-extension-evaluation-harness), [EP-06](#ep-06--extension-and-integration-inventory) |
| Effort | L |
| Success measure | [REL-L](../09-measurement-kpis/kpi-catalog.md) (1) release readiness and [REL-O](../09-measurement-kpis/kpi-catalog.md) (3) change failure rate |
| Class | Combined |
| Security and compliance | Identities: pipeline service connection (the organization's choice); own accounts; data: source and packages, General; audit: pipeline history; regional instances: not needed |

**Work steps**:

1. Tool: The pipeline (Azure DevOps or another tool, the organization's choice) builds packages through development, test, and production stages and runs the EP-03 test sets [S-134].
2. Tool: An approval stage submits the package to the Microsoft 365 admin center, where the tier's approver approves it [S-090], [S-084], records the decision, and keeps the previous version for redeployment, because approval automation and rollback aren't documented [S-268].
3. Copilot or Cowork: Copilot in Word drafts release notes and the catalog description from the change record; the platform owner reviews them before publishing [S-570].
4. Person: The platform owner publishes to the catalog; makers start from the shared templates instead of manual packaging.

#### EP-08 – AI incident detection and containment

| Field | Value |
|---|---|
| Gaps | [Incident response](../05-security-compliance-responsible-ai/incident-response.md): Cowork removal through the spending policy; [ITSM integration](../08-integration-workflows/itsm-integration.md): DLP containment step; [Stage criteria](../10-roadmap-maturity/stage-criteria.md): incident containment tested, runtime risk monitoring, realized through Microsoft Agent 365 risk signals, which need Microsoft 365 E7 or Agent 365 [S-082], tested way to block an agent or remove Cowork access (evidenced by the cross-cutting clause), and 2 more; [Detection rules](../11-continuous-evaluation/detection-rules.md): detection rule content |
| Outcome | Detection rules raise AI incidents; tested playbooks contain Critical detections within minutes and queue other blocks for approval. |
| Component | Control plane, Observability |
| Workstream | Security and compliance |
| Owner | security and compliance reviewer |
| Stage | Production |
| Gate criteria | Production security: incident containment tested; also Agentic enterprise: runtime risk monitoring, tested way to block an agent or remove Cowork access, containment playbooks tested |
| Dependencies | [EP-06](#ep-06--extension-and-integration-inventory) |
| Effort | L |
| Success measure | [SEC-O](../09-measurement-kpis/kpi-catalog.md) (3) AI incidents contained |
| Class | Automation only |
| Security and compliance | Identities: managed identities (playbooks); own accounts; data: per-user audit and alert data, Highly Confidential; audit: SIEM incidents and playbook runs; regional instances: per the SIEM |

**Work steps**:

1. Tool: Rules written in the SIEM (for example Microsoft Sentinel, the organization's choice [S-248]) raise alerts from Purview, Defender, and Agent 365 signals; no Copilot rule templates exist [S-526].
2. Tool: Managed-identity playbooks revoke sessions and disable the agent identity (beta), automatically only for Critical detections and otherwise after approval, with manual fallback [S-376], [S-375].
3. Person: The platform owner approves prepared actions, blocks agents or packages in the admin center [S-086] or the delegated Package Management API (beta) [S-378], and removes users from Cowork spending policies; the security and compliance reviewer checks containment against the [incident response](../05-security-compliance-responsible-ai/incident-response.md) targets.
4. Person: The security and compliance reviewer tests playbooks quarterly; Copilot or Cowork isn't used, as the work needs system identities and per-user data, though Copilot in Word can draft lessons learned without personal data [S-570].

#### EP-09 – Integration service levels and recovery testing

| Field | Value |
|---|---|
| Gaps | [Hosting architecture](../08-integration-workflows/hosting-architecture.md): gateway telemetry; [Integration operations](../08-integration-workflows/integration-operations.md): availability and error alerts; [Data sources](../09-measurement-kpis/data-sources.md): component metrics; [Stage criteria](../10-roadmap-maturity/stage-criteria.md): service levels (evidenced by the integration clause), tier service levels monitored, recovery tested |
| Outcome | Every integration tier has monitored service levels and a scheduled, recorded recovery test. |
| Component | Data and action plane |
| Workstream | Integration |
| Owner | enterprise architect (delivered by operations and support, [Integration operations](../08-integration-workflows/integration-operations.md)) |
| Stage | Production |
| Gate criteria | Production integration: tier service levels monitored, recovery tested; mandatory controls: service levels |
| Dependencies | [EP-06](#ep-06--extension-and-integration-inventory) |
| Effort | M |
| Success measure | [REL-O](../09-measurement-kpis/kpi-catalog.md) (1) availability and (2) recovery within target |
| Class | Combined |
| Security and compliance | Identities: managed identities (monitoring); own accounts; data: component metrics without payloads, General; audit: Azure activity logs and ITSM records; regional instances: per region |

**Work steps**:

1. Tool: Gateway alerts and telemetry, for example Azure Monitor and Application Insights (the organization's choice), track availability and errors per tier [S-395], [S-369].
2. Tool: A recovery test redeploys each tier's components on schedule and records recovery time against the tier target.
3. Copilot or Cowork: Copilot in Excel summarizes the monthly service level export per tier; the enterprise architect reviews it before it is reported [S-569].
4. Person: Operations and support fixes breaches and records them in the ITSM tool.

#### EP-10 – Champion coverage and re-enablement tooling

| Field | Value |
|---|---|
| Gaps | [Stage criteria](../10-roadmap-maturity/stage-criteria.md): an active champion in every team of each live wave, re-enablement running, champion ratio met across the wave program, and 1 more; [Automation catalog](../11-continuous-evaluation/automation-catalog.md): Monthly re-enablement record (catalog task) |
| Outcome | Champion coverage per team and the monthly re-enablement record come from data, not from a hand-kept list. |
| Component | Users and personas |
| Workstream | Adoption, measurement, and continuous evaluation |
| Owner | program lead |
| Stage | Production |
| Gate criteria | Production adoption: an active champion in every team of each live wave; also Scale: re-enablement running, champion ratio met; Agentic enterprise: Scale champion coverage sustained |
| Dependencies | [EP-11](#ep-11--consolidated-measurement-platform) |
| Effort | M |
| Success measure | Exit criterion [an active champion in every team of each live wave](../10-roadmap-maturity/stage-criteria.md) |
| Class | Combined |
| Security and compliance | Identities: managed identity (roster join); own account (program lead); data: group-level coverage counts, General; audit: load logs; regional instances: per the store |

**Work steps**:

1. Tool: A monthly job joins the champion roster with team membership from Microsoft Graph [S-574] and writes group-level coverage counts to the store, as a managed identity.
2. Person: The program lead exports organizational message details by hand each month, because no API reads them [S-291].
3. Copilot or Cowork: Copilot in Excel lists coverage gaps per wave from the group-level counts; the program lead reviews them before champions are recruited [S-569].
4. Copilot or Cowork: Copilot Chat drafts the monthly re-enablement summary from the group-level [re-enablement record](../07-adoption-change/measuring-adoption.md); the program lead reviews it before the monthly program review [S-020].

#### EP-11 – Consolidated measurement platform

| Field | Value |
|---|---|
| Gaps | [Logical architecture](../02-target-architecture/logical-architecture.md): measurement data foundation; [Data sources](../09-measurement-kpis/data-sources.md): Cowork usage report load, consumption query load, communication compliance source, and 3 more; [Measurement and KPIs](../09-measurement-kpis/index.md): manual scorecard until Production; [KPI catalog](../09-measurement-kpis/kpi-catalog.md): KPI scorecard tool, survey uploads; [Measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md): manual scorecard, store technology, Source snapshots and the restricted load step (catalog task), and 4 more; [Reporting views](../09-measurement-kpis/reporting-views.md): reporting tool, scorecard tool; [Value measurement](../09-measurement-kpis/value-measurement.md): survey tool; [Stage criteria](../10-roadmap-maturity/stage-criteria.md): consolidated measurement data store running, with snapshots of short-history sources, reporting views live for the six audiences; [Automation catalog](../11-continuous-evaluation/automation-catalog.md): KPI extract (catalog task) |
| Outcome | A consolidated store keeps snapshots of short-history sources and serves the KPI extract and the six reporting views. |
| Component | Observability |
| Workstream | Adoption, measurement, and continuous evaluation |
| Owner | program lead (delivered by the platform owner, [Measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md)) |
| Stage | Production |
| Gate criteria | Production measurement: consolidated measurement data store running, with snapshots of short-history sources; also Scale: reporting views live for the six audiences |
| Dependencies | [measurement privacy approval](../09-measurement-kpis/measurement-privacy.md) |
| Effort | XL |
| Success measure | Exit criterion [consolidated measurement data store running](../10-roadmap-maturity/stage-criteria.md) |
| Class | Combined |
| Security and compliance | Identities: managed identity (restricted load step); own accounts; data: row-level extracts in the restricted area, group-level tables elsewhere, Highly Confidential; audit: load and access logs; regional instances: may be needed |

**Work steps**:

1. Tool: The restricted load step snapshots row-level extracts (Purview audit, Viva Insights queries including the consumption query, and the monthly Cowork CSV) before they expire; usage summaries and cost data load directly [S-457], [S-428].
2. Tool: The store (technology the organization's choice) builds group-level tables, the KPI extract, and the six reporting views.
3. Copilot or Cowork: Analyst agent drafts the steering review narrative from the group-level [KPI extract](../09-measurement-kpis/reviews-and-actions.md); the program lead reviews it before the review [S-567].
4. Person: The program lead supplies monthly readings of reports without an API and keeps the manual scorecard as the fallback.

### Engineering projects: Scale

#### EP-12 – License lifecycle automation

| Field | Value |
|---|---|
| Gaps | [License lifecycle](../03-licensing-and-cost/license-lifecycle.md): name concealment for the user detail report; [Automation catalog](../11-continuous-evaluation/automation-catalog.md): notices by email |
| Outcome | Inactive licenses are found each month, users get review notices first, and licensing groups change automatically once the cost owner decides. |
| Component | Control plane |
| Workstream | Licensing and cost |
| Owner | cost owner |
| Stage | Scale |
| Gate criteria | none (the automation catalog automates license tasks from Scale) |
| Dependencies | [EP-13](#ep-13--shared-integration-hosting-platform) |
| Effort | M |
| Success measure | [COS-L](../09-measurement-kpis/kpi-catalog.md) (1) license utilization and (2) unassigned licenses |
| Class | Combined |
| Security and compliance | Identities: managed identity (usage reads, group changes, notices); own accounts (cost owner, platform owner); data: per-user usage, Confidential, inside the automation only; audit: Entra audit logs; regional instances: not needed |

**Work steps**:

1. Tool: The monthly inactivity check reads Copilot usage user detail through Microsoft Graph (treated as beta, verified 2026-11-24; the section 03 monthly review as fallback) as a managed identity, as no inactivity trigger exists for lifecycle workflows [S-406], [S-521].
2. Copilot or Cowork: Copilot in Word drafts the notice text from the section 07 [template](../07-adoption-change/communication-templates.md); the cost owner reviews it before the automation uses it [S-570].
3. Tool: The automation sends license review notices by email, because app-only Teams chat messages aren't supported [S-532].
4. Person: The cost owner decides to reclaim each license or records a justification with an expiry.
5. Tool: The automation changes Microsoft Entra ID licensing groups for reclaimed users as a managed identity [S-068].
6. Person: The platform owner removes reclaimed users from Cowork spending policies in the same change, by hand, because no API manages spending policies.

#### EP-13 – Shared integration hosting platform

| Field | Value |
|---|---|
| Gaps | [Logical architecture](../02-target-architecture/logical-architecture.md): hosting technology, custom integration components; [Solution architecture](../02-target-architecture/solution-architecture.md): Azure hosting services; [Hosting architecture](../08-integration-workflows/hosting-architecture.md): hosting design, Azure service choices, hosting design table, and 7 more; [Stage criteria](../10-roadmap-maturity/stage-criteria.md): shared hosting platform and reference designs reused across units; [Automation catalog](../11-continuous-evaluation/automation-catalog.md): automation tool |
| Outcome | One hosting platform with a central API gateway and reference designs serves every unit's integration components. |
| Component | Data and action plane |
| Workstream | Integration |
| Owner | enterprise architect (delivered by the platform owner, [Integration operations](../08-integration-workflows/integration-operations.md)) |
| Stage | Scale |
| Gate criteria | Scale integration: shared hosting platform and reference designs reused across units |
| Dependencies | [EP-09](#ep-09--integration-service-levels-and-recovery-testing) |
| Effort | XL |
| Success measure | [REU-O](../09-measurement-kpis/kpi-catalog.md) (1) shared component reuse |
| Class | Combined |
| Security and compliance | Identities: managed identities; a secrets store (the organization's choice); data: integration payloads per tier, up to Highly Confidential; audit: gateway and Azure activity logs; regional instances: per region where residency requires |

**Work steps**:

1. Tool: Templates deploy the central API gateway, compute, and secrets store, each the organization's choice (for example Azure API Management [S-350], Container Apps or Functions [S-355], and Key Vault [S-358]), per region where residency requires.
2. Tool: Integration components, automation workflows, and custom-engine agents deploy with the same logging, managed identity, and integration record.
3. Copilot or Cowork: Copilot Chat drafts each reference design's documentation from the template and design record; the enterprise architect reviews it before publishing [S-020].
4. Person: The platform owner approves each business unit's onboarding onto the platform, and the enterprise architect checks its design against the defaults.

#### EP-14 – Program records and gate evidence workspace

| Field | Value |
|---|---|
| Gaps | [Reviews and actions](../09-measurement-kpis/reviews-and-actions.md): steering review inputs; [Evidence packs](../10-roadmap-maturity/evidence-packs.md): evidence pack store; [Federation](../10-roadmap-maturity/federation.md): business-unit records; [Gate reviews](../10-roadmap-maturity/gate-reviews.md): AI council decision record; [Maturity assessment](../10-roadmap-maturity/maturity-assessment.md): assessment tool, assessment record; [Roadmap planning](../10-roadmap-maturity/roadmap-planning.md): roadmap tool; [Sustain, re-check, and revert](../10-roadmap-maturity/sustain-and-revert.md): revert decision record |
| Outcome | Assessment, roadmap, decision, and business-unit records live in one workspace that assembles each gate's evidence pack. |
| Component | Observability |
| Workstream | Adoption, measurement, and continuous evaluation |
| Owner | program lead |
| Stage | Scale |
| Gate criteria | none (the automation catalog automates evidence pack assembly from Scale) |
| Dependencies | [EP-11](#ep-11--consolidated-measurement-platform) |
| Effort | M |
| Success measure | Completion check: every gate's evidence pack is assembled without manual collection each cycle, and manual assembly is tested as the fallback |
| Class | Combined |
| Security and compliance | Identities: managed identity (assembly); own accounts; data: group-level evidence, Confidential; audit: store version history and Purview Audit; regional instances: not needed |

**Work steps**:

1. Tool: The organization's chosen store holds the assessment record, roadmap items, AI council decision records, and one record per business unit.
2. Tool: The evidence pack assembly ([automation catalog](../11-continuous-evaluation/automation-catalog.md)) collects the KPI extract, registry export, and assessment exports for each gate, as a managed identity.
3. Copilot or Cowork: Copilot Notebooks drafts each gate's evidence narrative from the pack's group-level items; the program lead reviews it before the gate review [S-568].
4. Copilot or Cowork: Facilitator drafts the AI council's decision notes in the Microsoft Teams gate review; the program lead reviews them before they enter the record [S-571].
5. Person: The AI council decides, and the program lead records the decision.

### Engineering projects: catalog task enhancements

Each [automation catalog](../11-continuous-evaluation/automation-catalog.md) task with the project that builds its automation and an optional Copilot or Cowork addition; triggers, APIs, and manual procedures stay in the catalog.

| Task | Building project | Enhancement | Reviewing role |
|---|---|---|---|
| Message center intake ([catalog](../11-continuous-evaluation/automation-catalog.md); [ITSM integration](../08-integration-workflows/itsm-integration.md)) | [EP-02](#ep-02--release-intelligence-and-feature-evaluation-workspace) | A Cowork scheduled prompt with the Release Communications MCP server as a Cowork connector drafts the weekly change digest [S-538], [S-498], [S-125] | platform owner |
| Monthly inactivity check and licensing group changes ([catalog](../11-continuous-evaluation/automation-catalog.md); [License lifecycle](../03-licensing-and-cost/license-lifecycle.md)) | [EP-12](#ep-12--license-lifecycle-automation) | none: the check reads per-user usage and changes licensing groups, which stay with the automation's managed identity | – |
| License review notices ([catalog](../11-continuous-evaluation/automation-catalog.md); [Communication templates](../07-adoption-change/communication-templates.md)) | [EP-12](#ep-12--license-lifecycle-automation) | Copilot in Word drafts the notice text from the section 07 template; sending stays with the automation [S-570] | cost owner |
| Monthly re-enablement record ([catalog](../11-continuous-evaluation/automation-catalog.md); [Measuring and sustaining adoption](../07-adoption-change/measuring-adoption.md)) | [EP-10](#ep-10--champion-coverage-and-re-enablement-tooling) | Copilot Chat drafts the monthly re-enablement summary from the group-level record [S-020] | program lead |
| Source snapshots and the restricted load step ([catalog](../11-continuous-evaluation/automation-catalog.md); [Measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md)) | [EP-11](#ep-11--consolidated-measurement-platform) | none: row-level data and deterministic processing stay with the restricted load step | – |
| KPI extract ([catalog](../11-continuous-evaluation/automation-catalog.md); [Reviews and actions](../09-measurement-kpis/reviews-and-actions.md)) | [EP-11](#ep-11--consolidated-measurement-platform) | Analyst agent drafts the steering review narrative from the group-level KPI extract [S-567] | program lead |
| Evidence pack assembly ([catalog](../11-continuous-evaluation/automation-catalog.md); [Evidence packs](../10-roadmap-maturity/evidence-packs.md)) | [EP-14](#ep-14--program-records-and-gate-evidence-workspace) | Copilot Notebooks drafts each gate's evidence narrative from the pack's group-level items [S-568] | program lead |
| Showback ([catalog](../11-continuous-evaluation/automation-catalog.md); [Usage tracking and showback](../03-licensing-and-cost/usage-tracking-and-showback.md)) | [EP-05](#ep-05--showback-and-unit-cost-reporting) | A Cowork scheduled prompt drafts the monthly group-level summary for the cost owners' group, and the cost owner approves the send; the monthly cost review reviews the figures before deciding [S-538], [S-006] | cost owner |

### Engineering projects: acknowledged items

The page assumes the enterprise already runs common automation, such as identity lifecycle workflows, group-based licensing, ITSM ticket routing, security log ingestion, release pipelines, endpoint management, automatic labeling, and access reviews. Only gaps that such automation might close are rows; each keeps its relevance mark until the page owner's review.

| Item | Likely mechanism | Copilot or Cowork enhancement | Relevance |
|---|---|---|---|
| ITSM ticket routing ([ITSM integration](../08-integration-workflows/itsm-integration.md)) | The organization's ITSM tool routes each item by category to its owning team and support tier | Copilot Chat drafts the monthly ticket trend summary from the ITSM tool's group-level category counts [S-020] (reviewed by operations and support) | relevance to be judged |
| Security log ingestion ([Threat protection](../05-security-compliance-responsible-ai/threat-protection.md), [Stage criteria](../10-roadmap-maturity/stage-criteria.md), [Detection rules](../11-continuous-evaluation/detection-rules.md)) | The SIEM's connectors ingest Purview and Defender alerts and audit events; the SIEM is the organization's choice | none | relevance to be judged |
| Automatic labeling ([Security control baseline](../05-security-compliance-responsible-ai/control-baseline.md), [Data protection](../05-security-compliance-responsible-ai/data-protection.md)) | Purview auto-labeling policies for sensitive information types (E5) [S-102], or a default label and manual labeling (E3) | none | relevance to be judged |
| Access reviews of licensing and spending-policy groups ([Data governance oversight](../04-governance-operating-model/data-governance-oversight.md), [Monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md)) | Microsoft Entra ID Governance access reviews of the groups [S-202], run quarterly by the security and compliance reviewer | none | relevance to be judged |
| Identity protection and privileged role reviews ([Identity baseline](../05-security-compliance-responsible-ai/identity-baseline.md)) | E5 includes Entra ID P2 [S-107], [S-114]. On E3 without P2, review [risky sign-ins](../05-security-compliance-responsible-ai/identity-baseline.md#resolve-human-risk) weekly. Review [privileged access](../05-security-compliance-responsible-ai/identity-baseline.md#privileged-identity-management) quarterly. Without Privileged Identity Management, manually review named active assignments and keep routine [Global Administrator tasks](../05-security-compliance-responsible-ai/identity-baseline.md#admin-tasks) blocked until licensed (DR-152). | none | relevance to be judged |
| Gate comparison of tenant Copilot settings and Teams policies with their registers ([Copilot settings baseline](../05-security-compliance-responsible-ai/copilot-settings-baseline.md), [Teams policy baseline](../05-security-compliance-responsible-ai/teams-meeting-policy-baseline.md), [Gate reviews](../10-roadmap-maturity/gate-reviews.md)) | A tenant configuration drift tool that exports these settings and the Teams policies with their group assignments, if the organization runs one; otherwise, at each gate, the AI Administrator walks each Copilot settings row's Verify step by hand, and a Teams Reader compares each Teams policy value and group assignment with the page | none | relevance to be judged |

### Engineering projects: content work

Content-only gaps that Copilot or Cowork can draft for a named reviewer; they aren't projects.

| Item | Drafting capability | Reviewer and owner |
|---|---|---|
| Certification evidence templates per tier ([Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md), [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md), [Governance and operating model](../04-governance-operating-model/index.md), [Risk tiers](../04-governance-operating-model/risk-tiers.md), [Build standard for skills and plugins](../06-extensibility/build-standard.md), [Extension threat model](../06-extensibility/extension-threat-model.md), [Extensibility](../06-extensibility/index.md), [Release pipeline for extensions](../06-extensibility/release-pipeline.md), [Testing and operations](../06-extensibility/testing-and-operations.md)) | Copilot Notebooks drafts one template per tier, grounded only in the pages that defer it [S-568] | platform owner |
| Label taxonomy and DLP policy catalog ([Data governance oversight](../04-governance-operating-model/data-governance-oversight.md), [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md), [Security control baseline](../05-security-compliance-responsible-ai/control-baseline.md), [Data protection](../05-security-compliance-responsible-ai/data-protection.md), [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)) | Researcher agent drafts a cited first version from the data protection pages and Microsoft Purview guidance [S-566] | security and compliance reviewer |
| Forum agenda and minutes templates ([Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)) | Copilot in Word drafts the templates [S-570]; Facilitator then drafts each meeting's notes [S-571] | program lead |
| Governance review agendas and evidence pack templates ([Monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md)) | Copilot in Word drafts them from the review calendar and the evidence steps [S-570] | program lead |
| Governance operations runbooks ([Monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md)) | Copilot in Word drafts them from the monitoring page [S-570] | platform owner |
| Council member onboarding and decision templates ([Governance operating model](../04-governance-operating-model/operating-model.md)) | Copilot in Word drafts them from the operating model [S-570] | program lead |
| Policy texts and attestation records ([Policy framework](../04-governance-operating-model/policy-framework.md)) | Copilot in Word drafts the policy texts and the attestation form from the policy framework; each policy area's owner reviews its text [S-570] | AI council |
| Framework-specific control mappings and evidence templates ([Data governance oversight](../04-governance-operating-model/data-governance-oversight.md), [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md), [Data protection](../05-security-compliance-responsible-ai/data-protection.md)) | Researcher agent drafts a cited mapping and evidence template per framework [S-566] | security and compliance reviewer |
| Incident runbooks and admin contact lists ([Incident response](../05-security-compliance-responsible-ai/incident-response.md)) | Copilot in Word drafts the runbooks from the incident response page; contact lists stay manual [S-570] | security and compliance reviewer |
| Local evidence annex for the [site remediation runbook](../05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md#site-remediation-runbook) | Copilot in Word drafts a blank evidence template [S-570]. The reviewer records actual sites, groups and verification results only in the restricted annex. | security and compliance reviewer |
| Responsible AI assessment templates ([Responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md)) | Copilot Notebooks drafts the templates and a worked example per scenario, grounded in the responsible AI page [S-568] | security and compliance reviewer |

### Engineering projects: Microsoft product gaps

Only the gaps that block or limit a project; [change intake](../11-continuous-evaluation/change-intake.md) re-checks each one when Microsoft changes the product.

| Gap | Affected projects | Workaround | Tracking |
|---|---|---|---|
| No API for the Copilot Chat, Cowork, and Agents usage reports [S-405], [S-466] (verified 2026-11-23; [Data sources](../09-measurement-kpis/data-sources.md), [Measurement and KPIs](../09-measurement-kpis/index.md), [Measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md), [Reporting views](../09-measurement-kpis/reporting-views.md)) | [EP-11](#ep-11--consolidated-measurement-platform) | The program lead records monthly readings of these reports, and a named report reader uploads the monthly Cowork CSV through the restricted load step before its window closes | [change intake](../11-continuous-evaluation/change-intake.md) |
| The Copilot Cost Management API is beta, without per-agent or per-policy reports or a generally available export [S-435], [S-062] (verified 2026-11-24; [Integrations](../02-target-architecture/integrations.md), [Optimization and unit economics](../03-licensing-and-cost/optimization-and-unit-economics.md), [Usage tracking and showback](../03-licensing-and-cost/usage-tracking-and-showback.md), [Data sources](../09-measurement-kpis/data-sources.md), [Measurement and KPIs](../09-measurement-kpis/index.md), [Measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md), [Reporting views](../09-measurement-kpis/reporting-views.md), [Automation catalog](../11-continuous-evaluation/automation-catalog.md)) | [EP-05](#ep-05--showback-and-unit-cost-reporting) | The admin center Consumption export [S-065], with the manual monthly procedure as the fallback | [change intake](../11-continuous-evaluation/change-intake.md) |
| Agent identity disable and package block are beta, and package block is delegated only [S-375], [S-378] (verified 2026-11-20; [ITSM integration](../08-integration-workflows/itsm-integration.md)) | [EP-08](#ep-08--ai-incident-detection-and-containment) | An admin blocks the agent in the admin center [S-086]; playbooks are re-tested after beta changes | [change intake](../11-continuous-evaluation/change-intake.md) |
| Connected platforms sync third-party agents manually and read-only [S-443] (verified 2026-11-26; [Integrations](../02-target-architecture/integrations.md), [Data sources](../09-measurement-kpis/data-sources.md)) | [EP-06](#ep-06--extension-and-integration-inventory) | A scheduled manual sync and a monthly registry snapshot | [change intake](../11-continuous-evaluation/change-intake.md) |
| Package approval automation, rollback, and rollout timing aren't documented [S-134], [S-268] (verified 2026-11-19; [Publishing and catalog](../06-extensibility/publishing-and-catalog.md), [Release pipeline for extensions](../06-extensibility/release-pipeline.md), [Testing and operations](../06-extensibility/testing-and-operations.md)) | [EP-07](#ep-07--extension-release-pipeline) | Manual approval recorded in the pipeline; rollback redeploys the previous version; an installation record per package | [change intake](../11-continuous-evaluation/change-intake.md) |
| No API creates or reads organizational messages [S-291] (verified 2026-11-25; [Automation catalog](../11-continuous-evaluation/automation-catalog.md)) | [EP-10](#ep-10--champion-coverage-and-re-enablement-tooling) | A monthly manual export of message details for the re-enablement record | [change intake](../11-continuous-evaluation/change-intake.md) |
| No Copilot-inactivity trigger for lifecycle workflows [S-521] (verified 2026-11-24; [Automation catalog](../11-continuous-evaluation/automation-catalog.md)) | [EP-12](#ep-12--license-lifecycle-automation) | A scheduled monthly check that runs as its own managed identity | [change intake](../11-continuous-evaluation/change-intake.md) |
| No documented API to manage spending policies [S-064] (verified 2026-11-16; [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)) | [EP-12](#ep-12--license-lifecycle-automation) | The platform owner changes policies in the admin center once the cost owner decides; group-scoped policies carry most changes through membership | [change intake](../11-continuous-evaluation/change-intake.md) |
| Cowork access after license removal isn't documented [S-045], [S-075] (verified 2026-11-16; [Entitlements and license planning](../03-licensing-and-cost/entitlements-and-license-planning.md), [Licensing and cost](../03-licensing-and-cost/index.md), [License lifecycle](../03-licensing-and-cost/license-lifecycle.md), [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)) | [EP-12](#ep-12--license-lifecycle-automation) | The platform owner removes the user from Cowork spending policies in the same change as the license | [change intake](../11-continuous-evaluation/change-intake.md) |
| No admin notification for new credit requests [S-063] (verified 2026-11-20; [ITSM integration](../08-integration-workflows/itsm-integration.md)) | [EP-04](#ep-04--request-approval-and-exception-workflow) | Credit requests are redirected to the ITSM tool for the cost owner's approval [S-065], and the platform owner assigns the credits in the admin center | [change intake](../11-continuous-evaluation/change-intake.md) |
| No connector reads Message center, no Roadmap API, and no mapping from roadmap ids to posts [S-222], [S-487] (verified 2026-11-20; [ITSM integration](../08-integration-workflows/itsm-integration.md), [Change intake and triage](../11-continuous-evaluation/change-intake.md), [Process and currency](../11-continuous-evaluation/process-and-currency.md)) | [EP-02](#ep-02--release-intelligence-and-feature-evaluation-workspace) | Graph service announcements into the ITSM tool, the Release Communications MCP server for roadmap data, and roadmap ids linked by hand | [change intake](../11-continuous-evaluation/change-intake.md) |
| No Copilot detection rule templates or Graph API for Agent 365 risk signals [S-526], [S-082] (verified 2026-11-24; [Detection rules](../11-continuous-evaluation/detection-rules.md)) | [EP-08](#ep-08--ai-incident-detection-and-containment) | Rules the organization writes in its SIEM, and risk signals read in the portal during triage | [change intake](../11-continuous-evaluation/change-intake.md) |
| No control to pin a model, and not every model change is announced [S-504] (verified 2026-11-24; [Adoption decisions](../11-continuous-evaluation/adoption-decisions.md), [Evaluation criteria](../11-continuous-evaluation/evaluation-criteria.md), [Continuous evaluation and improvement](../11-continuous-evaluation/index.md), [Model evaluation](../11-continuous-evaluation/model-evaluation.md)) | [EP-03](#ep-03--agent-and-extension-evaluation-harness) | The regression set runs after every announced model change and on a fixed schedule | [change intake](../11-continuous-evaluation/change-intake.md) |
| Evaluators for skills and connectors and unattended evaluation credentials aren't documented, and the plugin tool-call evaluators are preview [S-509], [S-134] (verified 2026-11-24; [Quality evaluation](../11-continuous-evaluation/quality-evaluation.md)) | [EP-03](#ep-03--agent-and-extension-evaluation-harness) | Scripted test sets and the preview plugin evaluators, run interactively where unattended credentials aren't documented | [change intake](../11-continuous-evaluation/change-intake.md) |
| No task completion flag or cost per completed task [S-141], [S-161] (verified 2026-11-23; [KPI catalog](../09-measurement-kpis/kpi-catalog.md)) | [EP-05](#ep-05--showback-and-unit-cost-reporting) | Task success sampled for the unit cost calculation | [change intake](../11-continuous-evaluation/change-intake.md) |

## Recommendations

1. Start from the maturity assessment: take on only the projects whose gaps it finds, and copy each into a section 10 roadmap item.
2. Build each project once for the organization, and extend it per business unit and, where residency requires, per region.
3. Keep every manual procedure as the fallback behind the automation that replaces it.
4. Review every Copilot or Cowork output before it is sent, published, or used in a decision.
5. Approve every Cowork send, post, or change; pre-authorize no action, because section 04 classes unattended actions without approval as High autonomy.
6. Judge the acknowledged items' relevance at the next quarterly review.
7. Re-check preview, planned, and product gap claims each quarter through the revalidation checklist.

## Diagrams

The diagrams show the portfolio by stage and workstream, the dependencies between projects, and the Microsoft products each project combines with Copilot and Cowork.

### D-12-01 – Engineering portfolio map

**Tier**: generic

```mermaid
flowchart LR
  subgraph ST1["Foundation"]
    direction TB
    EP01["EP-01 Oversharing remediation<br/>Security and compliance<br/>[C+T]"]
    EP02["EP-02 Release intelligence<br/>Adoption, measurement, and continuous evaluation<br/>[C+T]"]
  end
  subgraph ST2["Controlled pilot"]
    direction TB
    EP03["EP-03 Evaluation harness<br/>Governance and extensibility<br/>[C+T]"]
    EP04["EP-04 Requests and exceptions<br/>Governance and extensibility<br/>[C+T]"]
  end
  subgraph ST3["Production"]
    direction TB
    EP05["EP-05 Showback and unit cost<br/>Licensing and cost<br/>[C+T]"]
    EP06["EP-06 Inventory and recertification<br/>Governance and extensibility<br/>[C+T]"]
    EP07["EP-07 Release pipeline<br/>Governance and extensibility<br/>[C+T]"]
    EP08["EP-08 Detection and containment<br/>Security and compliance<br/>[T]"]
    EP09["EP-09 Service levels and recovery<br/>Integration<br/>[C+T]"]
    EP10["EP-10 Champion coverage<br/>Adoption, measurement, and continuous evaluation<br/>[C+T]"]
    EP11["EP-11 Measurement platform<br/>Adoption, measurement, and continuous evaluation<br/>[C+T]"]
  end
  subgraph ST4["Scale"]
    direction TB
    EP12["EP-12 License lifecycle<br/>Licensing and cost<br/>[C+T]"]
    EP13["EP-13 Shared hosting platform<br/>Integration<br/>[C+T]"]
    EP14["EP-14 Program records<br/>Adoption, measurement, and continuous evaluation<br/>[C+T]"]
  end
```

**Legend**: Outer boxes are the maturity stages the projects are placed at; each rectangle is one project, with its id, short name, and workstream, and a class mark: [C] for Copilot or Cowork, [C+T] for Combined, and [T] for Automation only. The map has no arrows; D-12-02 shows the dependencies.

**Caption**: Supports choosing which projects to plan for the organization's next gate.

**Description**: At Foundation, oversharing remediation (EP-01, Security and compliance) and release intelligence (EP-02, Adoption, measurement, and continuous evaluation) are both Combined.

At Controlled pilot, the evaluation harness (EP-03) and requests and exceptions (EP-04), both Governance and extensibility, are Combined.

At Production, seven projects run: showback and unit cost (EP-05, Licensing and cost); inventory and recertification (EP-06) and the release pipeline (EP-07), both Governance and extensibility; detection and containment (EP-08, Security and compliance), the only Automation only project; service levels and recovery (EP-09, Integration); and champion coverage (EP-10) and the measurement platform (EP-11), both Adoption, measurement, and continuous evaluation. All but EP-08 are Combined.

At Scale, license lifecycle (EP-12, Licensing and cost), the shared hosting platform (EP-13, Integration), and program records (EP-14, Adoption, measurement, and continuous evaluation) are Combined. No project is placed at Agentic enterprise.

**Sources**: North Star design ([decision log](./decision-log.md), DR-143); stages: North Star design (DR-104), as on [Stage criteria](../10-roadmap-maturity/stage-criteria.md); [S-001].

### D-12-02 – Engineering project dependencies

**Tier**: generic

```mermaid
flowchart LR
  EP01["EP-01 Oversharing remediation"]
  EP02["EP-02 Release intelligence"]
  EP03["EP-03 Evaluation harness"]
  EP04["EP-04 Requests and exceptions"]
  EP05["EP-05 Showback and unit cost"]
  EP06["EP-06 Inventory and recertification"]
  EP07["EP-07 Release pipeline"]
  EP08["EP-08 Detection and containment"]
  EP09["EP-09 Service levels and recovery"]
  EP10["EP-10 Champion coverage"]
  EP11["EP-11 Measurement platform"]
  EP12["EP-12 License lifecycle"]
  EP13["EP-13 Shared hosting platform"]
  EP14["EP-14 Program records"]
  EP11 --> EP05
  EP04 --> EP06
  EP03 --> EP07
  EP06 --> EP07
  EP06 --> EP08
  EP06 --> EP09
  EP11 --> EP10
  EP13 --> EP12
  EP09 --> EP13
  EP11 --> EP14
```

**Legend**: Rectangles are the active projects, each with its id and short name; an arrow means "must be in place before" and points from the prerequisite to the project that needs it. North Star prerequisites that aren't projects stay in the entries.

**Caption**: Supports sequencing prerequisites across workstreams so they start in time.

**Description**: The request, approval, and exception workflow (EP-04) comes before the extension and integration inventory (EP-06), which comes before the extension release pipeline (EP-07), AI incident detection and containment (EP-08), and integration service levels and recovery testing (EP-09); the release pipeline also needs the agent and extension evaluation harness (EP-03). Integration service levels come before the shared integration hosting platform (EP-13), which comes before license lifecycle automation (EP-12). The consolidated measurement platform (EP-11) comes before showback and unit cost reporting (EP-05), champion coverage and re-enablement tooling (EP-10), and the program records and gate evidence workspace (EP-14). Oversharing assessment and remediation (EP-01) and the release intelligence and feature evaluation workspace (EP-02) depend on no other project. Four arrows cross workstreams: EP-06 to EP-08 and EP-09, EP-13 to EP-12, and EP-11 to EP-05.

**Sources**: North Star design ([decision log](./decision-log.md), DR-143); [S-001].

### D-12-03 – Engineering projects and the Microsoft products they combine

**Tier**: product-specific

![Diagram of the engineering projects in five workstream lanes, each project box showing the Microsoft products it combines with Copilot and Cowork. Licensing and cost: EP-05 showback and unit cost with Copilot Cowork, cost management in the Microsoft 365 admin center, and Azure Cost Management, and EP-12 license lifecycle with Microsoft Graph, Microsoft Entra ID, and Microsoft 365 Copilot. Governance and extensibility: EP-03 evaluation harness with Copilot Chat, Analyst agent, and a developer tool; EP-04 requests and exceptions with Copilot Chat and, as the organization's choice, Power Automate and Azure Logic Apps; EP-06 inventory and recertification with Copilot Cowork, Microsoft Agent 365, and Microsoft Graph; and EP-07 release pipeline with Azure DevOps as the organization's choice, Microsoft 365 Copilot, and the Microsoft 365 admin center. Security and compliance: EP-01 oversharing remediation with Copilot Cowork, Data Security Posture Management (DSPM) for AI, and SharePoint, and EP-08 detection and containment with Microsoft Sentinel as the organization's choice, Microsoft Agent 365, and Microsoft Defender XDR. Integration: EP-09 service levels and recovery with Azure Monitor and Application Insights as the organization's choice, and Microsoft 365 Copilot, and EP-13 shared hosting platform with Azure API Management and Azure Container Apps as the organization's choice, and Copilot Chat. Adoption, measurement, and continuous evaluation: EP-02 release intelligence with Copilot Cowork, Researcher agent, and Message center; EP-10 champion coverage with Microsoft Graph, organizational messages, and Copilot Chat; EP-11 measurement platform with Microsoft Purview Audit, Viva Insights, and Analyst agent; and EP-14 program records with Microsoft 365 Copilot and Microsoft Teams.](./diagrams/engineering-projects.drawio.svg)

**Steps**:

1. Licensing and cost: EP-05 Showback and unit cost (Copilot Cowork, Cost management (Microsoft 365 admin center), Azure Cost Management); EP-12 License lifecycle (Microsoft Graph, Microsoft Entra ID, Microsoft 365 Copilot).
2. Governance and extensibility: EP-03 Evaluation harness (Copilot Chat, Analyst agent, Developer tool); EP-04 Requests and exceptions (Copilot Chat, Power Automate (the organization's choice), Azure Logic Apps (the organization's choice)); EP-06 Inventory and recertification (Copilot Cowork, Microsoft Agent 365, Microsoft Graph); EP-07 Release pipeline (Azure DevOps (the organization's choice), Microsoft 365 Copilot, Microsoft 365 admin center).
3. Security and compliance: EP-01 Oversharing remediation (Copilot Cowork, Data Security Posture Management (DSPM) for AI, SharePoint); EP-08 Detection and containment (Microsoft Sentinel (the organization's choice), Microsoft Agent 365, Microsoft Defender XDR).
4. Integration: EP-09 Service levels and recovery (Azure Monitor (the organization's choice), Application Insights (the organization's choice), Microsoft 365 Copilot); EP-13 Shared hosting platform (Azure API Management (the organization's choice), Azure Container Apps (the organization's choice), Copilot Chat).
5. Adoption, measurement, and continuous evaluation: EP-02 Release intelligence (Copilot Cowork, Researcher agent, Message center); EP-10 Champion coverage (Microsoft Graph, Organizational messages, Copilot Chat); EP-11 Measurement platform (Microsoft Purview Audit, Viva Insights, Analyst agent); EP-14 Program records (Microsoft 365 Copilot, Microsoft Teams).

**Legend**: Numbered lanes are the five workstreams and match the Steps list; dashed boxes are the projects, titled with id and short name; icons are the Microsoft products each project combines with Copilot and Cowork, at most three per project, captioned with their register names; products marked "(the organization's choice)" are optional examples. There are no arrows; D-12-02 shows the dependencies. Icons ([icon register](./icon-register.md)): Microsoft Entra [S-003], Azure [S-005], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Supports seeing which Microsoft products each workstream's projects rely on.

**Description**: In Licensing and cost, showback and unit cost (EP-05) loads cost management data from the Microsoft 365 admin center, through the beta Copilot Cost Management API with the admin center export as the fallback, and Azure Cost Management exports; a Cowork scheduled prompt drafts the monthly summary, which the cost owner approves before it is sent, and Copilot in Excel, part of Microsoft 365 Copilot, drafts the credit benchmarks. License lifecycle (EP-12) reads usage through Microsoft Graph and, once the cost owner decides, changes Microsoft Entra ID licensing groups for reclaimed users, and Copilot in Word, part of Microsoft 365 Copilot, drafts the notice text.

In Governance and extensibility, the evaluation harness (EP-03) has Copilot Chat draft test prompts and Analyst agent summarize pass rates, while a developer tool, such as the Evaluations CLI, runs the test sets. Requests and exceptions (EP-04) runs approvals in the ITSM tool, with Power Automate approvals and Azure Logic Apps workflows as optional examples, and Copilot Chat drafts each decision summary. Inventory and recertification (EP-06) exports the Microsoft Agent 365 registry through Microsoft Graph and reads package data under the platform owner's sign-in, and Copilot Cowork drafts each owner's recertification request. The release pipeline (EP-07) builds packages in Azure DevOps or another tool and submits them to the Microsoft 365 admin center, where the tier's approver approves them, and Copilot in Word, part of Microsoft 365 Copilot, drafts the release notes.

In Security and compliance, oversharing remediation (EP-01) runs Data Security Posture Management (DSPM) for AI assessments of SharePoint sites; Copilot in Excel ranks the exported sites, and Copilot Cowork drafts each site owner's remediation request for approval. Detection and containment (EP-08), the only Automation only project, raises alerts in the organization's SIEM, with Microsoft Sentinel as an optional example, from Microsoft Defender XDR, Purview, and Microsoft Agent 365 signals, and its playbooks revoke sessions and disable agent identities, while the platform owner approves and runs agent and package blocks.

In Integration, service levels and recovery (EP-09) tracks availability with gateway alerts and telemetry, for example Azure Monitor and Application Insights as the organization's choice, and Copilot in Excel, part of Microsoft 365 Copilot, summarizes the monthly export. The shared hosting platform (EP-13) deploys the central gateway and compute, for example Azure API Management and Azure Container Apps as the organization's choice, and Copilot Chat drafts each reference design's documentation.

In Adoption, measurement, and continuous evaluation, release intelligence (EP-02) brings Message center posts into the ITSM tool through Microsoft Graph; a Cowork scheduled prompt drafts the weekly change digest, and Researcher agent drafts feature briefs. Champion coverage (EP-10) joins the champion roster with team membership from Microsoft Graph, organizational messages details are exported by hand, and Copilot Chat drafts the re-enablement summary. The measurement platform (EP-11) snapshots Microsoft Purview Audit and the Viva Insights custom consumption query through the restricted load step and loads usage reports directly, and Analyst agent drafts the steering review narrative. Program records (EP-14) keeps the records in the organization's chosen store; Copilot Notebooks drafts gate narratives, and Facilitator drafts the AI council's decision notes in the Microsoft Teams gate review.

**Sources**: North Star design ([decision log](./decision-log.md), DR-143); icons [S-002], [S-003], [S-005], [S-073], [S-558], [S-559]; products and capabilities [S-020], [S-021], [S-065], [S-068], [S-081], [S-082], [S-084], [S-086], [S-090], [S-106], [S-125], [S-134], [S-248], [S-268], [S-291], [S-350], [S-355], [S-358], [S-369], [S-375], [S-376], [S-378], [S-383], [S-395], [S-398], [S-406], [S-428], [S-435], [S-440], [S-457], [S-498], [S-501], [S-509], [S-514], [S-521], [S-526], [S-532], [S-538], [S-566], [S-567], [S-568], [S-569], [S-570], [S-571], [S-574].

## Security, governance, and measurement implications

Every project follows these rules; each entry's Security and compliance field adds only its identities, most sensitive data, audit evidence, and whether it needs regional instances.

- **Identity**: Copilot and Cowork run only under the accountable person's own account, with that person's permissions, licenses, and Conditional Access; no shared or service account is licensed for them. They hold no admin roles and change no tenant configuration, licenses, or access; an accountable person, or an automation with its own managed identity, does that, as the [automation catalog](../11-continuous-evaluation/automation-catalog.md) defaults set.
- **Least privilege**: Zero Trust and least privilege are the default. Each managed identity holds only the least-privilege permission the [automation catalog](../11-continuous-evaluation/automation-catalog.md) names, with recorded admin consent and an integration record, and people act in a project only with the roles their step needs.
- **Unattended work**: deterministic processing, data movement, admin actions, and row-level data go to automation that runs as its own managed identity; a Cowork scheduled prompt may draft or prepare, and the person approves any send.
- **Data**: Copilot and Cowork steps read group-level data only, such as the KPI extract, reporting views, and evidence pack items. Row-level and per-user extracts, user-detail reports, and raw audit exports stay with the [restricted load step](../09-measurement-kpis/measurement-data-foundation.md), and no step evaluates individual employees ([measurement privacy](../09-measurement-kpis/measurement-privacy.md)).
- **Data protection**: Copilot and Cowork respect sensitivity labels, encryption usage rights, and Purview DLP [S-044], [S-100]. New content takes the highest-priority label of its sources only where Microsoft documents inheritance: Word, PowerPoint, and Outlook content from Copilot [S-044], and new Word, Excel, PowerPoint, Outlook, and PDF files from Cowork, which applies no label above 50 MB and doesn't yet inherit user-defined permission labels [S-100]. Output without an inherited label is labeled by hand, as [data protection](../05-security-compliance-responsible-ai/data-protection.md) sets, and each project store carries the label its Security and compliance field names.
- **Oversharing**: Copilot surfaces only content the person can at least view [S-022], and Cowork runs as the person [S-006], so the sites a project's steps read are assessed and remediated first, as [EP-01](#ep-01--oversharing-assessment-and-remediation) does for each wave ([oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md)).
- **Review**: output is reviewed before it is sent, published, or used in a decision, and no Cowork action is pre-authorized.
- **Responsible AI**: each Copilot or Cowork use gets the [responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md) assessment its risk tier requires, a named person reviews every output, and no step makes a consequential automated decision about people, which the [section 04 criteria](../04-governance-operating-model/risk-tiers.md) prohibit.
- **Extensions**: a project that builds or adds an agent, plugin, skill, or connector follows the [section 06 route](../06-extensibility/release-pipeline.md), with its risk tier from the [section 04 criteria](../04-governance-operating-model/risk-tiers.md) and no default tier; personal skills aren't used for program processes.
- **Residency**: a project that stores data deploys a regional instance of the same design where residency rules require it, and only group-level results are combined centrally.
- **Cost**: Cowork use falls under each person's existing spending policy; entries with Cowork use carry a cost consideration for the section 03 forecast, and no program spending policy is added.

## Known limitations and status

- The gap inventory behind this page is a snapshot dated 2026-12-05; it is kept with the feature specification and isn't maintained.
- The appendix placement is interim; moving the page into a section is a new decision ([DR-143](./decision-log.md)).
- Preview and beta claims carry their verification dates: the Evaluations CLI (2026-11-24) [S-509], Facilitator's Planner tracking and PowerPoint creation (2026-12-24) [S-571], the Copilot Cost Management API, agent identity disable, and package block (2026-11-20 to 2026-11-24) [S-435], [S-375], [S-378], and the Copilot usage user detail report and the Package Management API, which the automation catalog treats as beta (2026-11-24) [S-406], [S-445]. No step is marked planned at first publication; the [revalidation checklist](./revalidation-checklist.md) re-checks these claims each quarter.
- Microsoft doesn't document code execution in Analyst agent (verified 2026-12-05) [S-567], so no step relies on it.
- Microsoft doesn't document what a Cowork scheduled prompt does when an action needs approval and its creator is offline (verified 2026-12-05) [S-538], [S-006]; so every Cowork send waits for the person's approval, and no step relies on an unattended send.
- Microsoft doesn't document whether agents grounded only on uploaded files are billed for Copilot Chat users without a Microsoft 365 Copilot license (verified 2026-12-05) [S-066]; no step uses such agents for those users.

## Deferred detail

- Deferred: organization-specific sizing, funding, and horizons of each project (deepen in the organization-specific annex)

## Related sections

- [Roadmap planning](../10-roadmap-maturity/roadmap-planning.md)
- [Maturity assessment](../10-roadmap-maturity/maturity-assessment.md)
- [Stage criteria](../10-roadmap-maturity/stage-criteria.md)
- [Automation catalog](../11-continuous-evaluation/automation-catalog.md)
- [Change intake](../11-continuous-evaluation/change-intake.md)

## References

- [S-001] Researcher's draft: Microsoft 365 Copilot + Cowork North Star Architecture and Adoption Plan (20261113_162045): Local file, not committed (docs/reference/)
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-007] Use plugins with Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugins
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-022] Data, Privacy, and Security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-privacy
- [S-044] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot & Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/purview/ai-m365-copilot
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-062] Usage-Based Billing and Cost Management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-064] Set up usage-based billing for Copilot Credits: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-setup
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-066] Microsoft Copilot pay-as-you-go overview: https://learn.microsoft.com/en-us/copilot/plan/pay-as-you-go-overview
- [S-068] Manage licenses for groups in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-group-licenses
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-075] User subscription licenses and usage-based billing: https://learn.microsoft.com/en-us/copilot/plan/user-subscription-license-usage-based-billing
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-090] Agents admin guide for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/copilot/agent-essentials/m365-agents-admin-guide
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-102] Copilot controls security and governance: https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-controls/copilot-controls-security-governance
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-107] How do I apply Zero Trust principles to Microsoft Copilot?: https://learn.microsoft.com/en-us/security/zero-trust/copilots/zero-trust-microsoft-365-copilot
- [S-114] Plan your Microsoft Entra Conditional Access deployment: https://learn.microsoft.com/en-us/entra/identity/conditional-access/plan-conditional-access
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-134] Integrate Work IQ Dev Tools into Microsoft 365 Copilot plugin CI/CD: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-ci-cd
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-161] AI Adoption Category in Adoption Score: https://learn.microsoft.com/en-us/microsoft-365/admin/adoption/ai-adoption-score
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
- [S-248] Plan costs and understand Microsoft Sentinel pricing and billing: https://learn.microsoft.com/en-us/azure/sentinel/billing
- [S-268] Monitor, update, and retire your plugin or agent: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/improve-plugin
- [S-291] Organizational messages in Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/misc/organizational-messages-microsoft-365
- [S-350] Overview of MCP servers in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/mcp-server-overview
- [S-355] Choose an Azure service for your MCP server: https://learn.microsoft.com/en-us/azure/container-apps/mcp-choosing-azure-service
- [S-358] Authenticate to Azure Key Vault: https://learn.microsoft.com/en-us/azure/key-vault/general/authentication
- [S-369] Monitor MCP server traffic in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-mcp-servers
- [S-375] Update agentIdentity (beta): https://learn.microsoft.com/en-us/graph/api/agentidentity-update?view=graph-rest-beta
- [S-376] user: revokeSignInSessions: https://learn.microsoft.com/en-us/graph/api/user-revokesigninsessions?view=graph-rest-1.0
- [S-378] Package Management API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/package/overview
- [S-383] Get started with Power Automate approvals: https://learn.microsoft.com/en-us/power-automate/get-started-approvals
- [S-395] Monitor Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-api-management
- [S-398] Authenticate workflow connections to protected Azure resources by using managed identities in Azure Logic Apps: https://learn.microsoft.com/en-us/azure/logic-apps/authenticate-with-managed-identity
- [S-405] copilotReportRoot resource type (Copilot usage reports API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/reports/resources/copilotreportroot
- [S-406] copilotReportRoot: getMicrosoft365CopilotUsageUserDetail: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/reports/copilotreportroot-getmicrosoft365copilotusageuserdetail
- [S-428] Create a custom consumption query (Viva Insights): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/ai-cost-query
- [S-435] Copilot usage reports overview (Copilot Cost Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/usage-reports-overview
- [S-440] Tutorial: Create and manage Cost Management exports: https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-improved-exports
- [S-443] Connected platforms in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/connected-platforms
- [S-445] List Copilot packages (Package Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/package/copilotpackages-list
- [S-457] Create auditLogQuery (Microsoft Graph): https://learn.microsoft.com/en-us/graph/api/security-auditcoreroot-post-auditlogqueries
- [S-466] Working with Microsoft 365 usage reports in Microsoft Graph (beta): https://learn.microsoft.com/en-us/graph/api/resources/report?view=graph-rest-beta
- [S-487] Microsoft Copilot Roadmap: https://www.microsoft.com/en-us/microsoft-365/roadmap
- [S-498] Release Communications MCP Server: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/mrc-mcp
- [S-501] serviceUpdateMessage resource type: https://learn.microsoft.com/en-us/graph/api/resources/serviceupdatemessage?view=graph-rest-1.0
- [S-504] Understanding AI functionality and models in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/plan/ai-models-overview
- [S-509] Microsoft 365 Copilot Evaluations CLI overview: https://learn.microsoft.com/en-us/plugins/evaluations-cli-overview
- [S-514] Planning red teaming for large language models and their applications: https://learn.microsoft.com/en-us/azure/foundry/openai/concepts/red-teaming
- [S-521] Lifecycle workflow built-in tasks: https://learn.microsoft.com/en-us/entra/id-governance/lifecycle-workflow-tasks
- [S-526] Detect and investigate threats to AI agents (preview): https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-detection-protection
- [S-532] Send chatMessage in a channel or a chat: https://learn.microsoft.com/en-us/graph/api/chatmessage-post?view=graph-rest-1.0
- [S-538] Use Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/use-cowork
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
- [S-566] Get started with Researcher agent in Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/manage/researcher-agent
- [S-567] Get started with Analyst in Microsoft Copilot: https://support.microsoft.com/en-us/microsoft-365-copilot/get-started-with-analyst-in-microsoft-365-copilot
- [S-568] Get started with Microsoft Copilot Notebooks: https://support.microsoft.com/en-us/microsoft-365-copilot/get-started-with-microsoft-365-copilot-notebooks
- [S-569] Get started with Copilot in Excel: https://support.microsoft.com/en-us/excel/copilot/get-started-with-copilot-in-excel
- [S-570] Draft and add content with Copilot in Word: https://support.microsoft.com/en-us/word/copilot/draft-and-add-content-with-copilot-in-word
- [S-571] Set up Facilitator in Microsoft Teams: https://learn.microsoft.com/en-us/microsoftteams/facilitator-teams
- [S-572] Manage scheduled prompts for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/manage/scheduled-prompts
- [S-573] Use Microsoft 365 Admin agent: https://learn.microsoft.com/en-us/copilot/manage/copilot-ai-admin-agent
- [S-574] List group members: https://learn.microsoft.com/en-us/graph/api/group-list-members?view=graph-rest-1.0
