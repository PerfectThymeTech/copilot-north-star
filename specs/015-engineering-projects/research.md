# Research: Engineering Projects

**Date**: 2026-12-03 | **Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

Inputs:
- the spec, with 40 clarification answers in nine rounds and one planning decision (2026-12-03);
- a first-pass extraction of all documented gaps in sections 01 to 11 (session file `gap-inventory-015-draft.csv`, 772 items, not committed);
- a verification pass of Copilot and Cowork capabilities on Microsoft Learn and Microsoft Support (2026-12-03);
- local checks of the validator, the icon register, the source register, the diagram generator, and the section 10 and 11 pages.

Every decision below resolves an open design point in the [plan](./plan.md). The plan has no remaining NEEDS CLARIFICATION.

## R1. Gap inventory: unit, format, and extraction

- **Decision**:
  - The inventory is a committed CSV file, `specs/015-engineering-projects/gap-inventory.csv` (UTF-8, CRLF, one header row), with the columns in [data-model.md](./data-model.md#gap-inventory-row).
  - A session script extracts the items; each item gets exactly one primary source type, in this order of precedence: exit criterion clause, Deferred detail, known limitation, manual procedure, organization's choice, Microsoft not documented. Matches of lower-precedence types are kept in an "also" column, so nothing is counted twice.
  - Units:
    - **Exit criterion clause**: one clause of a section 10 stage criteria row (see R2 for splitting).
    - **Deferred detail**: one "Deferred:" line.
    - **Known limitation**: one bullet under "Known limitations and status".
    - **Manual procedure, organization's choice, Microsoft not documented**: one sentence or table row outside the Known limitations, Deferred detail, Diagrams, Related sections, and References blocks (diagram descriptions only repeat page text).
  - The inventory is dated when built and isn't maintained afterwards (spec FR-002, FR-023).
- **First-pass volumes (2026-12-03)**:

  | Source type | Items |
  |---|---|
  | Known limitation | 326 |
  | Exit criterion clause | 142 (before merging, see R2) |
  | Microsoft not documented | 91 |
  | Deferred detail (organization-specific annex) | 61 |
  | Manual procedure | 56 |
  | Organization's choice | 55 |
  | Deferred detail (other) | 41 |
  | **Total** | **772** |

  The spec's estimate of about 830 counted overlapping matches more than once; 772 is the de-duplicated figure, which the spec now uses (analysis decision I4). Section 10 holds 203 items (142 of them clauses), section 11 101, section 08 90, and section 09 78.
- **Rationale**: CSV keeps 750+ rows reviewable in a diff and sortable for the completeness checks (SC-001, SC-002), and it lives outside `docs/` as FR-002 requires. Precedence makes each item's primary type unambiguous.
- **Alternatives considered**: a Markdown table (unwieldy at this size); a session-only file (completeness couldn't be reviewed in the pull request); counting every pattern match (double counts).

## R2. Exit criterion clauses and the engineering test

- **Decision**:
  - A row's "Exit criterion" cell is split at semicolons and at top-level commas. A fragment is then joined back to the clause before it when it:
    - starts with "and" or "or" and completes a list ("dev, test, and production separation" is one clause);
    - is a qualifier ("for the risk tiers in use", "(evidenced by the security clause)", "not applicable without Medium- or High-tier items");
    - is a list item of the same noun phrase ("bodies, charter, and risk tiers approved" is one clause).
  - Each remaining clause gets the FR-002 test: it needs engineering when its evidence needs something built or integrated (a data store or pipeline, an automation, an integration, an extension, a report, or a test setup) beyond admin settings, policies, and documents. The inventory records "engineering: yes" or "engineering: no" with a short reason.
  - Mandatory-control clauses "evidenced by" another clause take the judgment of that clause.
- **Expected result**: after merging, about 100 clauses. A first reading finds engineering in roughly a quarter of them, for example "consolidated measurement data store running", "monthly showback", "pipeline live for Medium and High", "incident containment tested", "tier service levels monitored", "shared hosting platform and reference designs reused across units", "reporting views live for the six audiences", "continuous evaluation", and "model-change regression". Clauses such as "charter approved", "cost owners named", or "Conditional Access tested in report-only" are settings or documents.
- **Rationale**: the clause is the unit section 10 uses for evidence (spec clarification 2026-12-02), and the merge rules undo splits that the punctuation alone would cause.
- **Alternatives considered**: whole rows (mixes engineering and non-engineering work); punctuation-only splitting (yields fragments such as "test" and "and regression").

## R3. Copilot and Cowork capabilities for work steps

Verified 2026-12-03. "New" marks sources to register (R12); existing ids are already in the source register.

| Capability | What a work step can use it for | License or billing | Status | Identity and approval | Limits | Source |
|---|---|---|---|---|---|---|
| Copilot Chat (with Microsoft 365 Copilot) | Summarize, draft, and reason over files and group-level data the person can open | Microsoft 365 Copilot (Premium) for work data | GA | Signed-in user's permissions | – | [S-020] |
| Copilot Chat scheduled prompts | Recurring drafts, for example a weekly digest; being renamed "scheduled tasks" in Task Hub | Microsoft 365 Copilot license | GA; the Power Platform version retires 2026-12-31 | Runs unattended; approval exists only as prompt wording, so drafts only (planning decision) | 10 active, 50 total per user | New: `learn.microsoft.com/copilot/manage/scheduled-prompts` (2026-11-03) |
| Copilot Cowork tasks | Multi-step work across apps: assemble, draft, file, send with approval | Microsoft 365 Copilot license, usage-based billing, and a spending policy that selects Cowork (Copilot Credits) | GA for work or school accounts | Runs as the user; asks before sending email, posting, or changing a shared system | 50 custom skills; 250,000 characters per message | [S-021], [S-006], [S-538] |
| Cowork scheduled prompts | Recurring Cowork work without the person present | As Cowork | GA | "Runs as the user who created it"; actions can be pre-authorized when the task is created; offline behavior of a run that needs approval isn't documented | 25 scheduled prompts per user | [S-538], [S-006] |
| Cowork skills, plugins, and connectors | Packaged program procedures; MCP connectors to program systems | As Cowork | GA (App skill is Frontier) | Plugin route and tool controls in sections 04 and 06 | Upload limits in [S-258] | [S-007], [S-125], [S-258], [S-123] |
| Researcher agent | Multi-step research over work data and the web with cited reports, for example drafting a feature evaluation brief | Microsoft 365 Copilot license | GA | User's permissions; admins can block it | 25 queries per user per month; 10 to 45 minutes for complex queries | New: `learn.microsoft.com/copilot/manage/researcher-agent` (2026-02-19) |
| Analyst agent | Analysis of attached Excel or CSV files into insights, charts, and tables | Microsoft 365 Copilot license | GA | User's permissions | Code execution isn't documented on Learn or Support (checked 2026-12-03), so the page claims none | New: Microsoft Support "Get started with Analyst" |
| Copilot Notebooks (being renamed Copilot Workspaces from late October 2026) | Workspace that grounds drafts only in the files and pages added, for example an evidence pack draft | Microsoft 365 Copilot or Copilot Chat, plus SharePoint or OneDrive | GA; rename rolling out | User's permissions | Up to 300 sources with Microsoft 365 Copilot | New: Microsoft Support "Get started with Copilot Notebooks" (December 2026) |
| Copilot in Excel and Word | Analyze a group-level extract; draft documents from reference files | Microsoft 365 Copilot (Premium) for priority access | GA; some Word experiences rolling out | User's permissions | – | New: Microsoft Support "Get started with Copilot in Excel"; "Draft and add content with Copilot in Word" |
| Agent Builder and declarative agents | Answer questions from the adoption kit or policy pages; route to support | Microsoft 365 Copilot for licensed users | GA | User's permissions; section 06 route (FR-022) | 100 SharePoint items, 20 uploaded files per agent | [S-131], [S-130], new: `learn.microsoft.com/plugins/agent-builder-add-knowledge` (2026-11-20) |
| Microsoft 365 Admin agent (formerly Copilot in the Microsoft 365 admin center) | Questions and summaries about licenses, settings, service health, and Message center | No additional license for admins | GA | Follows the admin's roles; every write needs explicit admin confirmation | – | New: `learn.microsoft.com/copilot/manage/copilot-ai-admin-agent` (2026-07-09) |
| Planner Agent (formerly Project Manager agent) | Status reports and task execution in program plans | Microsoft 365 Copilot; premium features need Planner Plan 1 or Planner and Project Plan 3 | GA (status reports rolling out) | User's permissions; output goes to a Loop component for review | – | New: Microsoft Support "Access Planner Agent" |
| Facilitator agent | Live notes and Word drafts of AI council and forum meetings | Microsoft 365 Copilot and Teams | Notes and Word drafts GA; Planner tracking preview | Started by a licensed user; scheduled meetings only | Not in 1:1, group chats, or external meetings | New: `learn.microsoft.com/microsoftteams/facilitator-teams` (2026-11-04) |
| Release Communications MCP server | Gives a Cowork connector or agent Microsoft 365 roadmap and release data | – | Available; unauthenticated | – | – | [S-498] |
| Microsoft Copilot Roadmap | Source for "planned" capabilities (FR-005) | – | Estimated dates change; items are removed once GA, cancelled, or postponed | – | – | [S-487] |

- **Decision**: work steps propose only the capabilities in this table, with their status, license, and source. Names follow Microsoft Learn on 2026-12-03, with "formerly" once where Microsoft renamed a capability. Program roles are assumed to hold a Microsoft 365 Copilot license; pay-as-you-go agents for unlicensed users aren't proposed (R4).
- **Rationale**: these are the documented capabilities that fit program work; each step can cite one row (SC-004).
- **Alternatives considered**: citing blogs or announcements (not official Learn or Support sources); listing every Copilot feature (most don't fit program processes).

## R4. Copilot experiences that stay out of the page

- **Decision**: the page doesn't propose:
  - Copilot in Microsoft Purview, Microsoft Intune, or Microsoft Entra, which are Microsoft Security Copilot experiences (verified 2026-12-03 on their Learn pages) and out of scope under DR-139;
  - Agent Builder agents on shared tenant data for unlicensed Copilot Chat users, which are pay-as-you-go through a metering setup that Learn ties to a Copilot Studio subscription;
  - Analyst code execution, which isn't documented on Learn or Support.
- **Rationale**: FR-009 and the constitution's source-accuracy rule.
- **Alternatives considered**: naming them with a caveat (the page would advertise out-of-scope products).

## R5. Scheduled Copilot and Cowork runs and pre-authorized routine sends

- **Decision** (planning decision 2026-12-03, recorded in the spec):
  - A work step may use a Cowork scheduled prompt or a Copilot Chat scheduled prompt under the accountable person's own account.
  - Copilot Chat scheduled prompts produce drafts only.
  - A Cowork scheduled prompt may pre-authorize a routine send only when:
    - the Cowork scenario is Low tier under the section 04 risk tier criteria;
    - the recipients are a fixed internal list named in the project;
    - the content is group-level;
    - the action changes no shared system, tenant configuration, license, or access, and the send isn't itself a decision record: recipients who use its content in a decision review it first in the forum that decides (analysis decision 2026-12-04 A1).
  - Each pre-authorized routine send's work step names it ("pre-authorized routine send to …"), its full record appears once, in the project's Security and compliance field (analysis decision 2026-12-04 U1), and the revalidation checklist lists them for the quarterly review (FR-023).
  - The offline behavior of a scheduled Cowork run that needs approval isn't documented; it goes in the Microsoft product gaps table if a project relies on it.
- **Rationale**: Microsoft documents both capabilities as running unattended under the user's identity, so they don't conflict with FR-010; the bounds keep the exception testable and tied to existing North Star risk tiers.
- **Alternatives considered**: drafting only, with no pre-authorized routine sends (recommended, not chosen); no scheduled runs (would ignore a documented capability the request asks about).

## R6. Microsoft 365 Admin agent

- **Decision**: steps use the Admin agent only for questions and summaries, for example "Summarize all my messages related to Copilot" in Message center, under the admin's own roles. Steps don't use it to change licenses, settings, or access, even though it can propose changes with admin confirmation. Analysis decision K1 records this in FR-010: read-only, under the admin's own roles, never proposing or confirming a change.
- **Rationale**: keeps FR-010 simple and checkable: Copilot never changes tenant configuration, licenses, or access in a program process. The Admin agent is a Microsoft agent, so its steps are labeled "Copilot or Cowork:" (FR-004).
- **Alternatives considered**: allowing confirmed writes (blurs FR-010 and the managed-identity default for licensing group changes in section 11).

## R7. Firm defaults and optional examples

- **Decision**: the page names:
  - as **firm North Star defaults**: Microsoft Graph, Microsoft Entra ID and Entra ID Governance, Microsoft Purview, Microsoft Agent 365, the Microsoft 365 admin center (cost management, spending policies, usage reports, Message center);
  - as **optional examples marked "the organization's choice"**, only where a North Star page already names them: Azure Logic Apps and Power Automate approvals (section 08; Power Automate for approvals only, because managed identities for cloud flows calling Graph aren't documented), Azure Functions, Azure Container Apps, Azure API Management, Azure Key Vault, and Azure Monitor (section 08), Microsoft Sentinel playbooks (section 08), and Microsoft Fabric Dataflow Gen2 and Azure Data Lake (section 09);
  - generically: the ITSM tool, the consolidated measurement data store, the evidence pack store, the assessment and roadmap tools, and the release pipeline tool.
- **Rationale**: FR-006 keeps the organization's choices open; reusing examples the North Star already cites avoids new, unverified claims.
- **Alternatives considered**: introducing new example services (each would need new verification and sources).

## R8. Preliminary candidate portfolio

- **Decision**: the implementation derives the projects from the full inventory. The candidates below come from the first pass and are expected to change as the dispositions are written: some merge, some split, and some become acknowledged items. Ids are assigned only when the portfolio is final, in stage order.

  | Candidate | Workstream | Component | Stage (gate criterion) | Provisional class | Main gaps |
  |---|---|---|---|---|---|
  | Oversharing assessment and remediation at scale | Security and compliance | Control plane | Foundation (oversharing assessment); also Controlled pilot (pilot oversharing remediated) | Combined | Section 05 site remediation runbook; DSPM and SharePoint reports handled manually |
  | Gate evidence workspace: assessment records, evidence pack store, roadmap | Adoption, measurement, and continuous evaluation | Observability | Controlled pilot (KPI extract complete) | Combined | Assessment, roadmap, and evidence pack store tools left to the organization's choice |
  | Request, approval, and exception workflow | Governance and extensibility | Control plane | Controlled pilot (approvals within target times); also Production (exceptions within expiry) | Combined | Approval targets, exception expiry, manual intake |
  | Agent and extension quality evaluation harness | Governance and extensibility | Extensibility plane | Controlled pilot (baseline test sets); also Production (regression, adversarial, security testing), Agentic enterprise (continuous evaluation, model-change regression) | Combined | Section 06 and 11 testing gaps |
  | Support and adoption help agent | Adoption, measurement, and continuous evaluation | Microsoft 365 Copilot experience | Controlled pilot (support channel); also Production (support targets met) | Copilot or Cowork | Support channel and FAQ answered manually |
  | Consolidated measurement platform: store, restricted load step, reporting views | Adoption, measurement, and continuous evaluation (delivered by the platform owner, section 09) | Observability | Production (store running with snapshots); also Scale (reporting views for six audiences) | Combined | Section 09 store, snapshots, short-history sources |
  | Cost data pipeline, showback, and unit cost | Licensing and cost | Observability | Production (monthly showback); also Scale (unit cost per successful task, optimization review) | Combined | Beta cost API, per-service benchmarks, meter-level forecasting |
  | License lifecycle automation: monthly inactivity check, licensing group changes, and license review notices | Licensing and cost | Control plane | Scale (gate criterion "none"; the automation catalog automates license tasks from Scale) | Combined | Catalog tasks that no project owning their data builds (analysis decision G1) |
  | Extension release pipeline for Copilot extensions | Governance and extensibility | Extensibility plane | Production (pipeline live for Medium and High) | Combined | Dev, test, and production separation; release approval |
  | Extension and integration inventory with registry reconciliation | Governance and extensibility | Control plane | Production (registry owners complete; integration inventory complete); also Scale (inventory reconciles, recertification on schedule, retirement tested) | Combined | Registry export automation; governance record fields Agent 365 doesn't hold |
  | AI incident containment playbooks | Security and compliance | Control plane | Production (incident containment tested); also Agentic enterprise (containment playbooks tested) | Automation only | Beta agent identity disable; delegated-only package block |
  | Integration service levels and recovery testing | Integration | Data and action plane | Production (tier service levels monitored, recovery tested) | Combined | Monitoring left to the organization's choice |
  | Audit evidence and retention verification | Security and compliance | Control plane | Production (audit evidence complete, audit retention verified) | Combined | Audit export limits; may become an acknowledged item (security log ingestion) |
  | Champion coverage and re-enablement tooling | Adoption, measurement, and continuous evaluation | Users and personas | Production (active champion in every team); also Scale (champion ratio, re-enablement running) | Combined | Champion roster and coverage tracked manually |
  | Shared hosting platform for integration components | Integration | Data and action plane | Scale (shared hosting platform reused across units) | Automation only | Hosting technology left to the organization's choice |
  | Business-unit onboarding kit | Governance and extensibility | Control plane | Scale (business-unit governance leads active) | Combined | Per-business-unit spending policy change automation (no documented API) |
  | Shared extension templates library | Governance and extensibility | Extensibility plane | Scale (shared templates reused) | Combined | Templates reused across units |
  | Chargeback feed | Licensing and cost | Observability | Scale (gate criterion "none"; source page section 03) | Combined | Chargeback rate cards and internal invoicing rules |
  | Release intelligence and feature evaluation workspace | Adoption, measurement, and continuous evaluation | Control plane | Gate criterion "none"; placed at the stage section 11 names for change intake | Combined | Message center intake, roadmap tracking, evaluation records |
  | Runtime risk signal routing | Security and compliance | Observability | Agentic enterprise (runtime risk monitoring) | Automation only | May become an acknowledged item (security log ingestion) |

  Building projects for the eight catalog tasks (analysis decision G1): Message center intake, the release intelligence and feature evaluation workspace; the monthly inactivity check and licensing group changes, and the license review notices, license lifecycle automation; the monthly re-enablement record, champion coverage and re-enablement tooling; source snapshots and the restricted load step, and the KPI extract, the consolidated measurement platform; evidence pack assembly, the gate evidence workspace; showback, the cost data pipeline.

- **Rationale**: every candidate traces to at least one exit criterion clause or Deferred entry; all five workstreams are covered (FR-018); each is a single build outcome (FR-003).
- **Alternatives considered**: one project per gap (rejected in clarification); fixing the list in the plan (the full inventory may change it).

## R9. Preliminary tables: acknowledged items, content work, product gaps, catalog enhancements

- **Acknowledged items** (inclusive, all marked "relevance to be judged"; only items that inventory rows point to become rows, and examples no documented gap points to are named only in the page's assumption statement, analysis decision I2). Candidates: identity lifecycle (Entra ID Governance lifecycle workflows remove leavers), group-based licensing, ITSM ticket routing, security log ingestion (Purview and Defender alerts into the SIEM), release pipelines (general CI/CD), endpoint management (device compliance for Conditional Access), automatic labeling (Purview auto-labeling), access reviews, and any further item the inventory finds.
- **Content work** (one row per distinct item): certification evidence templates per tier (deferred on eight pages); registry review runbook; forum agenda and minutes templates (Facilitator can draft minutes); council onboarding and decision templates; governance review agendas and evidence pack templates; governance operations runbooks; responsible AI assessment templates; framework-specific control mappings; tenant-specific runbooks (site remediation, incidents); the label taxonomy and DLP policy catalog. Items needing legal judgment, such as country-specific works council requirements, are excluded with that reason.
- **Microsoft product gaps** (only those blocking or limiting a project): Copilot Cost Management API in beta; no documented spending policy management API; Cowork access after license removal not documented; agent identity disable in beta; package block delegated only; the usage report status conflict; the Message center connector in preview and not listing posts; Analyst code execution not documented; offline approval behavior of scheduled Cowork runs not documented.
- **Catalog enhancements** (all eight tasks):

  | Task | Building project (candidate) | Copilot or Cowork enhancement |
  |---|---|---|
  | Message center intake | Release intelligence and feature evaluation workspace | The Admin agent (read-only) or a Cowork scheduled prompt with the Release Communications MCP server drafts a weekly digest for the platform owner |
  | Monthly inactivity check and licensing group changes | License lifecycle automation | None: per-user data and group changes stay with the automation (FR-010, FR-011) |
  | License review notices | License lifecycle automation | Copilot in Word drafts the notice text; sending stays with the automation |
  | Monthly re-enablement record | Champion coverage and re-enablement tooling | Copilot drafts the summary from the group-level record |
  | Source snapshots and the restricted load step | Consolidated measurement platform | None: row-level data and deterministic processing |
  | KPI extract | Consolidated measurement platform | Copilot in Excel or Analyst drafts the narrative from the group-level extract |
  | Evidence pack assembly | Gate evidence workspace | Copilot Notebooks drafts the evidence narrative from the pack's group-level items |
  | Showback | Cost data pipeline, showback, and unit cost | A Low-tier Cowork scheduled prompt sends the monthly group-level summary to the fixed cost owner list (pre-authorized routine send, R5); the summary isn't a decision record, and the section 03 monthly cost review reviews it before deciding (analysis decision 2026-12-04 A1) |

- **Rationale**: shows the implementation what each table holds; the final rows come from the inventory.
- **Alternatives considered**: none; these follow the spec.

## R10. Page structure and validator integration

- **Decision**:
  - The page uses the section page standard (FR-014): front matter with `section: 12-appendix`, `status: foundation`, `diagram-style: reference`, and a `length-justification`; the ten required headings in order.
  - A generated `### Engineering projects: capabilities used` subsection holds one row per capability the steps name, with its license or billing, status, data boundary, and source, so steps don't repeat them (analysis decision U1).
  - The portfolio lives under "Key considerations" as `### Engineering projects: …` subsections, and each project is a `#### EP-nn – Name` heading with a fixed field table and a `**Work steps**:` numbered list ([page contract](./contracts/engineering-projects-page.md)).
  - The validator appends the page to its section page list with the appendix folder as its section, so every section check applies unchanged, including the `D-12-` id prefix and the icon checks. A new portfolio block runs checks P1 to P10 ([validator contract](./contracts/validator-portfolio-checks.md)).
- **Rationale**: reusing the section loop gives FR-014's checks with a small change; the fixed field names make the portfolio machine-checkable (spec clarification 2026-12-02).
- **Alternatives considered**: a separate appendix rule set (duplicates the section checks); free-form entries (can't be checked).

## R11. Diagrams

- **Decision**:
  - D-12-01 "Engineering portfolio map" (generic): a Mermaid flowchart with one subgraph per stage and project nodes labeled with id, short name, workstream, and class mark; no edges.
  - D-12-02 "Engineering project dependencies" (generic): a Mermaid flowchart of the project ids with one arrow per dependency, left to right by stage.
  - D-12-03 "Engineering projects and the Microsoft products they combine" (product-specific): a session diagram spec rendered by the session generator into `docs/12-appendix/diagrams/engineering-projects.drawio.svg`; five workstream lanes, each project a box with up to three icons of its products, always including Copilot or Cowork when a step uses them (analysis decision I3), using register rows; optional examples are labeled "organization's choice" in the Legend. New register rows (for example Microsoft Fabric) are added only if the diagram shows them.
- **Rationale**: matches the spec's three diagrams (clarification 2026-12-02) and the repository's two-tier pattern.
- **Alternatives considered**: drawing D-12-01 in draw.io (the generic tier uses Mermaid throughout).

## R12. Records, sources, and links

- **Decision**:
  - **DR-143** "Engineering project portfolio": gap sources, the engineering test, applicability classes and labels, the acknowledged-item, content work, and product gap rules, scope, interim appendix placement, scheduled runs with pre-authorized routine sends, and the stage placement of projects that no gate criterion needs as an extension of the section 10 roadmap rule.
  - **Glossary**: engineering project, applicability class, work step, acknowledged item, content work item, catalog task enhancement, Microsoft product gap, completion check, pre-authorized routine send.
  - **Sources**: S-566 onward for the new rows in R3 that the page cites; none is registered unless cited (the validator fails on uncited sources).
  - **Revalidation checklist**: an "Engineering projects items" section covering preview claims, planned claims, product gaps, and pre-authorized routine sends.
  - **Contributing guide**: the FR-023 pull-request rule.
  - **Links**: the documentation home (appendix row, appendix pages line, topic table), and the Related sections of Roadmap planning, Maturity assessment, and Automation catalog.
  - **Diagram index**: rows for D-12-01 to D-12-03 with section "12".
- **Rationale**: FR-015, FR-016, FR-023.
- **Alternatives considered**: several decision records (one method decision is easier to amend as a whole).

## R13. Page length

- **Decision**: expected 5,000 to 7,500 words outside Diagrams and References (about 20 projects at 150 to 250 words, plus the shared tables), carried by a one-sentence `length-justification`.
- **Rationale**: the validator accepts long pages with a justification; the spec chose one page (FR-001).
- **Alternatives considered**: subpages per project (rejected in clarification).

## R14. Naming changes found during verification

- **Decision**: the page uses the current Learn names: "Microsoft 365 Admin agent" (formerly Copilot in the Microsoft 365 admin center), "Planner Agent" (formerly Project Manager agent), "Copilot Notebooks", noting the rename to "Copilot Workspaces" that is rolling out, and "scheduled prompts" in Copilot Chat, noting the rename, worded "being renamed Copilot Chat scheduled tasks" (P4-I1). The page always names the product, "Cowork scheduled prompt" or "Copilot Chat scheduled prompt", never a bare "scheduled task" (analysis decision 2026-12-04 T1). Learn now also calls the license "Microsoft Copilot"; the page keeps the glossary's "Microsoft 365 Copilot" as the glossary already records.
- **Rationale**: naming rule in the constitution; the revalidation checklist re-checks the renames.
- **Alternatives considered**: using only new names (readers may still see the old ones in their tenant).
