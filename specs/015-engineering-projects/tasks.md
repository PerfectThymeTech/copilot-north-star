# Tasks: Engineering Projects

**Input**: Design documents from `/specs/015-engineering-projects/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. SC-021 requires the validator to fail on deliberately broken copies of the page, so the validator tasks include negative tests N1–N17 ([validator contract](./contracts/validator-portfolio-checks.md#negative-tests)). The session check `check_015.py`, color and grayscale renders, and the reader checks in [quickstart.md](./quickstart.md) complete it.

**Organization**: Tasks are grouped by user story. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: The user story the task belongs to (US1–US5)

## Authoring rules that apply to every task

- **Paths.** The session folder is `C:\Users\mabuss\.copilot\session-state\9b36c187-7e54-41d1-ac03-8b19f3b824d5\files` (short: `<session>`). Nothing under it is committed:
  - tools in `<session>\tools\`, diagram specs in `<session>\specs\`, renders in `<session>\render\`;
  - the portfolio source in `<session>\portfolio-015\`: `projects\EP-nn.json` (one file per project) and `tables\capabilities.json`, `tables\acknowledged.json`, `tables\catalog.json`, `tables\content-work.json`, `tables\product-gaps.json`, `tables\retired.json`;
  - the source map `<session>\sources-015.json`.

  Mark tasks done with `python <session>\tools\mark_015.py <Txxx>`.
- **Source of truth.** `gen_portfolio_015.py` writes these parts of `docs/12-appendix/engineering-projects.md` from the portfolio source, and they're never edited by hand while the feature is built:
  - everything from `### Engineering projects: capabilities used` up to, not including, `## Recommendations`;
  - the Mermaid blocks of D-12-01 and D-12-02;
  - the Steps list of D-12-03;
  - the `## References` list.

  Everything else on the page is hand-written, including `### Engineering projects: how the portfolio is built` and `### Engineering projects: classes and work steps`, which come before `### Engineering projects: capabilities used` (analysis decision 2026-12-04 I1). After the feature, the whole page, including these parts, is maintained by hand, and validator check P10 keeps D-12-01 and D-12-02 in agreement with the entries (P4-G1). Diagrams are regenerated from `<session>\specs\12-engineering-projects.json` with `gen_reference.py`, never edited by hand.
- **Project fields** ([data-model.md](./data-model.md#engineering-project)):
  - **Id**: "`EP-nn`, two digits, assigned in stage order at first publication; never reused or renumbered; new projects take the next free number".
  - **Workstream**: one of "Licensing and cost; Governance and extensibility; Security and compliance; Integration; Adoption, measurement, and continuous evaluation".
  - **Gaps**: one item per documenting page: the page link from `docs/12-appendix/` and up to three of the main gap names on that page, then "and n more" where needed; the inventory holds the full mapping (analysis decision U2). It includes the pages of the automation catalog task rows the project builds (P3-I1) and doesn't count toward the entry's 150 to 250 words (P3-I3).
  - **Dependencies**: project ids placed at the same or an earlier stage, linked North Star prerequisites, or "none"; no cycles (analysis decision I1).
  - **Component**: "One or more of the seven glossary architecture components" (Users and personas, Microsoft 365 Copilot experience, Copilot Cowork experience, Extensibility plane, Data and action plane, Control plane, Observability); no new components.
  - **Owner**: a glossary role that "defaults to the workstream owner". Another role may deliver the project when a cited page assigns the work, written as "program lead (delivered by the platform owner, `[section 09](…)`)".
  - **Stage**: "the earliest stage whose gate needs the project, or, with gate criterion "none", the stage its source page names, or Scale".
  - **Effort**: "S, M, L, or XL (relative, undefined)".
  - **Success measure**: "A section 09 KPI or section 10 exit criterion where one fits; otherwise "Completion check: …""; no new KPIs.
  - **Class**: "Copilot or Cowork", "Combined", or "Automation only", optionally followed by " (planned)". It is always derived from the step labels ([class rule](./data-model.md#work-step)), never typed. For "(planned)", each planned step is replaced by its released fallback's label (a manual procedure counts as Person), and the mark is added when that class differs (analysis decision A1).
  - **Security and compliance**: identities, the most sensitive data, audit evidence, any pre-authorized routine send, and whether regional instances may be needed.
  - **Work steps**: "Three to six numbered steps", each starting with exactly one of `Copilot or Cowork:`, `Tool:`, `Person:`. A `Copilot or Cowork:` step names its capability exactly as in the capabilities used table, what it does, and the reviewer, and cites the source; the license, status, and data boundary live only in the table (analysis decision U1). A `Person:` step names a glossary role, or another actor a North Star page names, with a link to that page, for example the site owner (P4-I3).
- **Copilot and Cowork claims.**
  - Use only the capabilities in [research R3](./research.md#r3-copilot-and-cowork-capabilities-for-work-steps), with their license, status, and source. A new need goes to `<session>\portfolio-decisions-015.txt` and is resolved in T019.
  - Label preview claims "preview" with the date; label announced-only claims "planned", with the announcement source, the date checked, and a released fallback (FR-005).
  - Use the current Learn names, with "formerly" once (R14).
  - Always name the product of a scheduled run, "Cowork scheduled prompt" or "Copilot Chat scheduled prompt", never a bare "scheduled task"; note the rename once, with the drafts-only rule, as "being renamed Copilot Chat scheduled tasks" (P4-I1) (analysis decision 2026-12-04 T1).
  - Catalog enhancements, acknowledged items, and content work rows name capabilities exactly as in the capabilities used table, which covers every capability the page names (analysis decision 2026-12-04 I2).
  - Custom-engine agents and apps that call the Work IQ API are `Tool:` steps.
  - The Microsoft 365 Admin agent is used read-only, for questions and summaries under the admin's own roles, never proposing or confirming a change (R6; analysis decision K1).
- **Scope.**
  - Never name GitHub Copilot.
  - Never propose Copilot Studio, Microsoft Security Copilot (including Copilot in Microsoft Purview, Intune, and Entra), Copilot in Dynamics 365 and Power Platform, pay-as-you-go agents for unlicensed users, or Analyst code execution (R4).
  - No prices, rates, or commercial terms (FR-017).
  - Exclude non-commercial clouds and the organization-specific annex.
- **Identity and data.**
  - Copilot and Cowork run only under the accountable person's own account, with no shared or service accounts, no admin roles, and no tenant, license, or access changes (FR-010).
  - Unattended deterministic work, data movement, admin actions, and row-level data go to automation that runs as its own managed identity.
  - Copilot and Cowork steps read group-level data only (FR-011).
  - Review happens before any output is sent, published, or used in a decision. The single exception is a pre-authorized routine send in a Cowork scheduled prompt, and only when all of these hold: the scenario is Low tier, the recipients are a fixed internal list, the content is group-level, and the action changes no system, configuration, license, or access, and the send isn't itself a decision record: recipients who use its content in a decision review it first in the forum that decides, for example the monthly cost review for showback (analysis decision 2026-12-04 A1).
  - Each pre-authorized routine send has one full record, in the project's Security and compliance field, in the [data model's format](./data-model.md#pre-authorized-routine-send): recipients, Low tier, group-level content, decision use ("none", or the forum, linked, that reviews the content before deciding), owner, rationale, and expiry at the next quarterly review. Its work step names only "pre-authorized routine send to <recipients>" (analysis decision 2026-12-04 U1).
  - Copilot Chat scheduled prompts produce drafts only (R5).
  - These rules apply equally to catalog enhancements, acknowledged items, and content work rows that name a Copilot or Cowork capability, each with a reviewing role. A catalog enhancement counts as part of its building project, whose entry carries the `**Cost consideration**:` line when the enhancement uses Cowork, and any pre-authorized routine send record (P3-U1, P4-U2).
- **Tools named.** These follow research R7:
  - firm defaults by name;
  - optional examples only where a North Star page already names them, marked "(the organization's choice)";
  - generic names for the ITSM tool, the consolidated measurement data store, the evidence pack store, and the assessment and roadmap tools.
- **Sources.**
  - The portfolio source, hand-written page text, and DR-143's entry cite existing sources as `[S-nnn]` and new ones as `[src:<key>]` from `<session>\sources-015.json` (P5-U1).
  - `gen_portfolio_015.py` gives each key without a recorded `id` the next free id from S-566, in first-citation order, records it in `<session>\sources-015.json`, never changes a recorded id (P5-U1), and appends their rows to `docs/12-appendix/source-register.md` in the same run, so every new source is registered in the task that first cites it.
  - It adds "12" to the "Used in" of every cited existing row and rebuilds the page's References.
- **Records.**
  - Decision-log ids stay sequential: DR-143 is next.
  - "- **Amended by**: DR-143 (<date>)" goes after DR-110's Sources line, and DR-110's decision text stays unchanged.
  - Dates are the implementation date (YYYY-MM-DD).
- **Shared files** are edited by one task at a time: `docs/12-appendix/engineering-projects.md`, the other `docs/12-appendix/*.md` pages, `tools/validate-docs.ps1`, `docs/README.md`, and `docs/contributing.md`.
- **Unchanged.** The constitution, the traceability view, section text other than the three Related sections links, existing diagrams, the root README, and the banner. Deferred detail entries, known limitations, and gap statements on section pages stay unchanged (FR-016).
- **Git.** Stage files by explicit path. Each task marks itself done with `mark_015.py` before its commit, and that commit stages `specs/015-engineering-projects/tasks.md`; a task without its own commit goes into the next commit that follows it (P5-G2). A task that changes `specs/015-engineering-projects/gap-inventory.csv` or `gap-inventory-rules.md` stages them in its own commit. Never stage the untracked `docs/11-continuous-evaluation/diagrams/Spec_Descriptions.md`, which isn't part of this feature. Commit trailer: `Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>`.
- **Line endings.** All edited files and generated output use CRLF.
- **Package mirrors.** Python packages come only from `https://packagefeedproxy.microsoft.io/pypi/simple`, and npm packages only from `https://packagefeedproxy.microsoft.io/npm/`.

## Phase 1: Setup

**Purpose**: Tools, the verified sources, and the raw gap inventory.

- [X] T001 Confirm the setup and the baseline for `<session>\tools\` and `docs/`:
  - the branch is `015-engineering-projects`; `pwsh -NoProfile -File tools/validate-docs.ps1` reports 0 failures and 0 warnings; `resvg_py` and Pillow import;
  - create `<session>\tools\mark_015.py` from `mark_014.py`, with the path `specs\015-engineering-projects\tasks.md`;
  - regenerate `docs/11-continuous-evaluation/diagrams/automation-catalog.drawio.svg` from `<session>\specs\11-automation-catalog.json` with `<session>\tools\gen_reference.py` into a temporary folder, and confirm it is byte-identical to the committed file. Stop and report if it differs.
- [X] T002 [P] Re-verify the capability sources of [research R3](./research.md#r3-copilot-and-cowork-capabilities-for-work-steps) and write `<session>\sources-015.json`:
  - fetch every "New" URL in R3, plus S-006, S-021, S-487, S-498, and S-538 (Cowork scheduled prompts, pre-authorization, roadmap, release data);
  - one entry per new source, keyed by a short name (for example `scheduled-prompts`, `researcher`, `analyst`, `notebooks`, `admin-agent`, `planner-agent`, `facilitator`, `excel`, `word`, `agent-builder-knowledge`), with these fields:
    - title;
    - URL;
    - retrieval date;
    - status (`verified` or `preview`);
    - a note giving the page date and the facts relied on: license, status, identity, approval, limits;
    - `id`, left empty; the generator records it on first citation and never changes it (P5-U1);
  - if a fact differs from R3, update the R3 row in `specs/015-engineering-projects/research.md` and note the change in `<session>\sources-015.txt`;
  - don't register anything yet.
- [X] T003 [P] Extend `<session>\tools\extract_015.py` to the [gap inventory contract](./contracts/gap-inventory.md) and write `specs/015-engineering-projects/gap-inventory.csv`:
  - apply the clause merge rules of [research R2](./research.md#r2-exit-criterion-clauses-and-the-engineering-test). Join a fragment back to the clause before it when it:
    - starts with "and" or "or" and completes a list;
    - is a qualifier, for example "for the risk tiers in use", "(evidenced by the security clause)", or "not applicable without Medium- or High-tier items";
    - is a list item of the same noun phrase;
  - apply the source-type precedence "exit criterion clause > Deferred detail > known limitation > manual procedure > organization's choice > Microsoft not documented", and put lower matches in `also`;
  - write the columns `id, page, type, also, text, engineering, disposition, target, rule, reason, snapshot` in UTF-8 with CRLF and RFC 4180 quoting. Leave `engineering`, `disposition`, `target`, `rule`, and `reason` empty, and set `snapshot` to today;
  - print the counts by type. Expect about 100 exit criterion clauses and about 730 rows in total (772 before merging).
- [X] T004 [P] Create `<session>\tools\gen_portfolio_015.py` per the [page contract](./contracts/engineering-projects-page.md) and the [data model](./data-model.md). It reads `<session>\portfolio-015\` and `<session>\sources-015.json`, and:
  - **Validates the input.** It refuses ids that don't match `EP-\d{2}` or are duplicated, missing or empty fields, step counts outside 3–6, unknown step labels, unknown workstreams, stages, effort values, or components, dependencies on unknown ids or on later-stage projects, cycles, catalog rows whose building project isn't an active id, capabilities named in a step or in a catalog, acknowledged, or content work row without a capabilities row, capabilities rows that none of them names, and unknown `[src:<key>]` keys (analysis decision 2026-12-04 I2).
  - **Derives each class** from the step labels (C = `Copilot or Cowork:` steps, T = `Tool:` steps):

    | C | T | Class |
    |---|---|---|
    | ≥ 1 | 0 | Copilot or Cowork |
    | ≥ 1 | ≥ 1 | Combined |
    | 0 | ≥ 1 | Automation only |

    It refuses C = 0 and T = 0, and, for steps marked `"planned": true` with a `"fallback_label"` (`Copilot or Cowork`, `Tool`, or `Person`), computes the class again with each planned step replaced by its fallback label. It appends " (planned)" when that class differs and refuses a fallback version with C = 0 and T = 0.
  - **Writes the portfolio section** of `docs/12-appendix/engineering-projects.md`, replacing everything from `### Engineering projects: capabilities used` up to `## Recommendations`:
    - the capabilities used table: "Capability · Used for · License or billing · Status · Data boundary · Source", one row per capability in `tables\capabilities.json`, under the heading `### Engineering projects: capabilities used`;
    - the summary table: "Id · Name · Workstream · Stage · Effort · Class", ids linked to GitHub heading anchors;
    - one `### Engineering projects: <Stage>` subsection per stage that has projects, in stage order, holding `#### EP-nn – Name` entries in id order;
    - each entry's twelve-field table, in the contract's order, then `**Work steps**:` and the numbered steps, then, when a step or the project's catalog enhancement uses a Cowork capability, the `**Cost consideration**:` line in the data model's wording (P4-U2);
    - `### Engineering projects: catalog task enhancements`, `… acknowledged items`, `… content work`, and `… Microsoft product gaps`, in that order, each written only once every row in its file is complete; until then the subsection is left out (P4-U1). The catalog table's columns are "Task · Building project · Enhancement · Reviewing role", and the acknowledged items subsection opens with one sentence naming the assumed enterprise automation from the `assumed` list in `acknowledged.json`;
    - `### Engineering projects: retired projects`, only when `retired.json` isn't empty.
  - **Writes the diagram parts:**
    - the Mermaid block after the **Tier** line of `### D-12-01 – …` and of `### D-12-02 – …`, only when those headings exist, with node ids `EPnn` and labels starting with `EP-nn` ([diagrams contract](./contracts/diagrams.md); P4-G1);
    - the D-12-03 Steps list (one item per lane) after `### D-12-03 – …`, when present;
    - `<session>\specs\12-engineering-projects.json`.
  - **Resolves sources.** It resolves `[src:<key>]` keys anywhere on the page, hand-written parts included, and in DR-143's entry in `docs/12-appendix/decision-log.md`. A key with a recorded `id` in the source map keeps it; a new key gets the next free id from S-566, in first-citation order, which is recorded and never changed (P5-U1). It appends the new rows to `docs/12-appendix/source-register.md` (status from the source map, "Used in" `12`, and the note), adds "12" to "Used in" of each cited existing row, and rebuilds `## References` as `- [S-nnn] Title: URL` for every id cited on the page, in id order.
  - **Output format.** It writes CRLF, changes nothing else apart from resolving `[src:<key>]` keys and the source register, and is idempotent: a second run produces no diff. It refuses to run when `### Engineering projects: how the portfolio is built` or `### Engineering projects: classes and work steps` lies inside its region (analysis decision 2026-12-04 I1).
- [X] T005 [P] Create `<session>\tools\check_015.py` with the subcommands `inventory`, `diagrams`, and `content`, implementing [quickstart.md](./quickstart.md) scenarios 3, 5, and 6. `inventory` accepts `--portfolio <session>\portfolio-015` in place of the page, so it can run before the page exists. `inventory` also checks that each table row, and each project's Gaps field, links every page of the inventory rows that point to it (analysis decision G2). `content` also flags a bare "scheduled task" or "scheduled prompt" that doesn't name "Cowork" or "Copilot Chat" (analysis decision 2026-12-04 T1). `inventory` reads `tables\catalog.json`, so an automation catalog task row counts for, and is linked from, its building project (P3-I1). `content` also fails an entry outside 150 to 250 words without its Gaps field (P3-I3), a pre-authorized routine send record without its decision use (P3-A1), and a catalog, acknowledged, or content work row that names a Copilot or Cowork capability without a reviewing role (P3-U1). `inventory` fails a "yes" exit criterion clause with the disposition "automation catalog task" (P4-A1), and checks rows that target a table not yet on the page against its file in `<session>\portfolio-015\tables\` (P4-U1). `content` also requires exactly one `**Cost consideration**:` line after the steps of each project whose steps or catalog enhancement use Cowork, and none elsewhere, and leaves that line out of the word count (P4-U2). `content` also fails an unresolved `[src:<key>]` on the page or in DR-143's entry (P5-U1), and `diagrams` fails a D-12 diagram whose Sources line doesn't start with the DR-143 citation (P5-C1). Each failure names the row, project, or step, and any failure exits with code 1.
- [X] T006 Commit `specs/015-engineering-projects/tasks.md`, and `specs/015-engineering-projects/research.md` if T002 changed it (P5-G2), with `docs(spec): add engineering projects tasks`. The spec, plan, research, data model, contracts, and quickstart are already committed.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The judged inventory, the final project list, and the page skeleton with its records. Every story depends on them.

**⚠️ CRITICAL**: No user story work can begin until this phase is complete.

- [X] T007 Judge every exit criterion clause in `specs/015-engineering-projects/gap-inventory.csv` (depends on T003):
  - set `engineering` to `yes: <what must be built>` when the clause's evidence "needs something built or integrated (a data store or pipeline, an automation, an integration, an extension, a report, or a test setup) beyond admin settings, policies, and documents", otherwise `no: <setting, policy, or document>`;
  - a mandatory-control clause "evidenced by" another clause takes that clause's judgment;
  - expect roughly a quarter "yes", including "consolidated measurement data store running", "monthly showback", "pipeline live for Medium and High", "incident containment tested", "tier service levels monitored", "shared hosting platform and reference designs reused across units", "reporting views live for the six audiences", "continuous evaluation", and "model-change regression".
- [X] T008 Decide the final portfolio and write `<session>\portfolio-015\` (depends on T007):
  - start from the candidates in [research R8](./research.md#r8-preliminary-candidate-portfolio);
  - give every automation catalog task a building project: the project that owns its data, or license lifecycle automation (Licensing and cost, from Scale, gate criterion "none") for the monthly inactivity check and the license review notices (analysis decision G1). Write each task's building project into `tables\catalog.json` now, so T009's checks can follow catalog task rows to it (P3-I1);
  - group every "yes" clause, and every Deferred detail entry, manual procedure, organization's-choice item, and known limitation that implies build work, into projects;
  - follow "one coherent, fundable build outcome that one workstream owns". Merge, split, or turn candidates into acknowledged items as the inventory shows, and record each decision in `<session>\portfolio-decisions-015.txt`;
  - one `projects\EP-nn.json` per project, holding: Name, Gaps (per the Gaps rule above), Outcome, Component, Workstream, Owner, Stage, Gate criteria, Dependencies, Effort, and Success measure, under the field rules above;
  - assign ids from EP-01 in stage order (Foundation, Controlled pilot, Production, Scale, Agentic enterprise). Within a stage, order by the Roadmap planning workstream order (Licensing and cost; Governance and extensibility; Security and compliance; Integration; Adoption, measurement, and continuous evaluation), then by name;
  - a project with gate criterion "none" is placed at the stage its source page names (for example the automation catalog's "automated from" stage), or at Scale;
  - check these rules:
    - every workstream has at least one project (FR-018);
    - no two projects deliver the same build outcome;
    - a project depends only on projects at the same or an earlier stage;
    - the dependencies form no cycle;
  - create the other `tables\` files with the item names only (`catalog.json` already holds the eight task names and their building projects), and `tables\capabilities.json` with one row per capability in research R3 (Capability, Used for, License or billing, Status, Data boundary, and source key from `<session>\sources-015.json`). Every acknowledged item gets the relevance "relevance to be judged". Leave `retired.json` empty.
- [X] T009 Assign a disposition to every inventory row and write `specs/015-engineering-projects/gap-inventory-rules.md` (depends on T008):
  - every row gets one disposition (project, acknowledged item, content work, automation catalog task, Microsoft product gap, or excluded), its `target`, and either a `rule` or a `reason`. A row closed by an automation catalog task keeps the disposition "automation catalog task" and counts for the task's building project (P3-I1). An exit criterion clause judged "yes" never takes that disposition: when a catalog task automates it, it gets "project" with the task's building project as target (P4-A1);
  - final rule wording follows the [gap inventory contract](./contracts/gap-inventory.md#rules-file) (GR-1 to GR-6). A section 02 summary takes the disposition of the detailed item (GR-6). A product gap that blocks or limits no project has the target "inventory only";
  - an item on several pages maps to one table row name;
  - the rules file has one table, "Rule · Statement · Rows", with counts computed from the CSV;
  - `python <session>\tools\check_015.py inventory specs/015-engineering-projects/gap-inventory.csv --portfolio <session>\portfolio-015` passes;
  - commit both files with `docs(spec): add engineering projects gap inventory`.
- [X] T010 Create the page skeleton and its records (depends on T009):
  - **`docs/12-appendix/engineering-projects.md`**:
    - front matter exactly as in the [page contract](./contracts/engineering-projects-page.md#front-matter), with `owner: enterprise architect` and `last-reviewed` set to today;
    - `# Engineering projects`, then the ten `##` headings in the validator's order;
    - `## Summary`, at most 150 words;
    - `## Purpose and audience`, as in the contract;
    - under `## Key considerations`, one introductory sentence, then the empty heading `### Engineering projects: capabilities used`, from which the generator fills the page up to `## Recommendations`;
    - `## Recommendations`, with 6 to 8 numbered items;
    - `## Diagrams`, with one sentence (the diagram blocks come in US4 and US5);
    - `## Known limitations and status`;
    - `## Deferred detail`, with at least one `- Deferred: … (deepen in …)` entry;
    - `## Related sections`, with relative links;
    - `## References`, with at least `[S-001]`;
  - **`docs/12-appendix/glossary.md`**: the nine terms of the [records contract](./contracts/records-and-links.md#glossary-docs12-appendixglossarymd) as rows of the main term table after "Automation catalog", in its five-column format, with `[S-001]`;
  - **`docs/12-appendix/decision-log.md`**:
    - append DR-143 with all eight required fields from the [records contract](./contracts/records-and-links.md#dr-143--engineering-project-portfolio). For now, Affects is "10-roadmap-maturity, 11-continuous-evaluation, 12-appendix"; the diagram ids come in T033;
    - add "- **Amended by**: DR-143 (<date>)" after DR-110's Sources line;
  - **`docs/README.md`**: add "engineering projects" to the purpose of the 12 Appendix row, `[engineering projects](./12-appendix/engineering-projects.md)` to the appendix pages line, and the topic row "Engineering projects to run Copilot and Cowork at scale | `[12 Appendix](./12-appendix/engineering-projects.md)`";
  - run the validator (0 failures, 0 warnings), then commit with `docs(appendix): add engineering projects page, glossary terms, and DR-143`.

**Checkpoint**: The inventory is judged and committed, the project list is final, and the page exists and is linked from the documentation home.

---

## Phase 3: User Story 1 - See the engineering portfolio traced to its gaps (Priority: P1) 🎯 MVP

**Goal**: One page lists every engineering project with its gaps, roadmap fields, labeled work steps, class, and security and compliance field.

**Independent Test**: Pick ten inventory rows at random with type "exit criterion clause" and engineering "yes", or type "Deferred detail". Each shows its disposition and target, and the target exists on the page. Every project links at least one gap. From `docs/README.md`, any project is two links away (quickstart scenario 4, steps 1–2; SC-001, SC-002, SC-009).

- [X] T011 [P] [US1] Complete the Foundation and Controlled pilot projects in `<session>\portfolio-015\projects\EP-nn.json`:
  - check that every Gaps link resolves from `docs/12-appendix/`;
  - write the Security and compliance field, for example: "Identities: own account (program lead); managed identity (load step); data: Confidential, group-level; audit: Purview audit; pre-authorized routine sends: none; regional instances: not needed";
  - write three to six labeled work steps under the identity, data, review, and tool rules above. Each step names its capability or tool and its role; each `Copilot or Cowork:` step names its capability as in `tables\capabilities.json` and cites `[S-nnn]` or `[src:<key>]`;
  - keep each entry at about 150 to 250 words, including the field table but not the Gaps field (P3-I3).
- [X] T012 [P] [US1] Complete the Production projects the same way, in their `<session>\portfolio-015\projects\EP-nn.json` files.
- [X] T013 [P] [US1] Complete the Scale and Agentic enterprise projects the same way, including the projects with gate criterion "none". Their Success measure is a section 09 KPI where one fits, otherwise "Completion check: <observable done condition>", for example "manual procedure replaced, runs each cycle, fallback tested".
- [X] T014 [US1] Write the portfolio into the page (depends on T011–T013):
  - in `docs/12-appendix/engineering-projects.md`, after the introductory sentence and right before `### Engineering projects: capabilities used`, add `### Engineering projects: how the portfolio is built`, labeled "North Star default, adjustable". It covers:
    - the six gap source types and the per-clause engineering test;
    - the inventory's snapshot date and row counts, kept with the feature specification and not linked;
    - the dispositions;
    - that the stage criteria don't change and a gate advances on evidence, not on finished projects;
    - that projects are built once and extended per business unit, with regional instances where residency requires;
    - one sentence linking the `[automation catalog](../11-continuous-evaluation/automation-catalog.md)` without listing the tasks or restating their triggers, APIs, or manual procedures (FR-012; P3-D1); T025 adds a link to the catalog task enhancements subsection once that table is on the page (P4-U1);
  - remove any `tables\capabilities.json` row that no step and no catalog, acknowledged, or content work row names yet (T025 adds back the rows US3 needs), then run `python <session>\tools\gen_portfolio_015.py`. It writes the capabilities used table, the summary table, and the stage subsections, registers the new sources in `docs/12-appendix/source-register.md`, and rebuilds References;
  - run the validator (0 failures and 0 warnings, including links and uncited sources) and `check_015.py inventory specs/015-engineering-projects/gap-inventory.csv docs/12-appendix/engineering-projects.md`, and shorten any entry that `check_015.py content` flags for length (P3-I3);
  - commit with `docs(appendix): add engineering project entries`.
- [X] T015 [US1] Add the portfolio block, part 1, to `tools/validate-docs.ps1` per the [validator contract](./contracts/validator-portfolio-checks.md#2-portfolio-block) (depends on T014):
  - add the block `# ---------- Engineering projects portfolio (specs/015-engineering-projects) ----------` after the icon block, with the parsing rules of the contract;
  - add checks P1 (ids), P2 (summary and entries, including each summary link's anchor), P3 (twelve fields, in order, non-empty), P4 (values: workstream, stage, effort, class, glossary components, glossary owner role), and P7 (unknown and later-stage dependencies, catalog building projects that aren't active, and cycles by depth-first search);
  - run negative tests N1, N2, N3, N4, N7, N8, N12, N13, and N17, one at a time, restoring with `git checkout -- docs/12-appendix/engineering-projects.md` after each;
  - the full run reports 0 failures and 0 warnings;
  - commit with `feat(validator): add engineering portfolio structure checks`.

**Checkpoint**: The MVP is complete: the portfolio is traceable, and its structure is enforced.

---

## Phase 4: User Story 2 - Know how Copilot or Cowork applies to each project (Priority: P1)

**Goal**: Every step's Copilot or Cowork answer is complete, sourced, and labeled, and the page explains the classes, the review rule, and the shared security rules.

**Independent Test**: For one project of each class, a reader can state from the entry alone how Copilot or Cowork applies to each step, which tools are involved, who reviews the output, and the source. `check_015.py content` passes (quickstart scenarios 4 and 6; SC-004, SC-005, SC-015, SC-020).

- [X] T016 [US2] In `docs/12-appendix/engineering-projects.md`, between `### Engineering projects: how the portfolio is built` and `### Engineering projects: capabilities used`, write `### Engineering projects: classes and work steps`, with sources. It covers:
  - the class table and rule, including the "(planned)" rule with fallback labels;
  - the three step labels;
  - custom-engine agents and Work IQ API callers counting as tools;
  - the review rule and its single exception, with its bounds and record fields;
  - Cowork scheduled prompts and Copilot Chat scheduled prompts (drafts only);
  - the Microsoft 365 Admin agent read-only, for questions and summaries under the admin's own roles;
  - preview and planned labels with their fallback.
- [X] T017 [US2] Write `## Security, governance, and measurement implications` in `docs/12-appendix/engineering-projects.md` (depends on T016), with the shared rules of the [page contract](./contracts/engineering-projects-page.md#headings-in-order):
  - own account only;
  - no admin roles, and no tenant, license, or access changes;
  - managed identities for unattended automation;
  - group-level data only;
  - review before use, with the bounded exception;
  - the section 06 route and the section 04 risk tier criteria for any extension;
  - regional instances;
  - measurement privacy.
- [X] T018 [P] [US2] Check the applicability of every step in `<session>\portfolio-015\projects\EP-*.json` and fix what fails:
  - **Every `Copilot or Cowork:` step (FR-005)**: names the capability as in the capabilities used table, what it does, and the reviewing role, and cites the source. The capability's row gives the license or billing prerequisite, status, data boundary (the person's permissions, sensitivity labels, DLP), and source, and no row is unused.
  - **Cowork use**: every project whose steps or catalog enhancement use Cowork has the one `**Cost consideration**:` line after its work steps, in the data model's wording, and no step repeats it; no program spending policy is proposed (P4-U2).
  - **Combined projects (FR-006)**: the split between what the tool does and what Copilot or Cowork does is stated.
  - **Automation only projects, and steps that look like Copilot or Cowork work but aren't (FR-007)**: give the reason and the alternative, and say what Copilot or Cowork can still draft.
  - **Labels**: preview claims carry the label and date; planned claims carry the source, the date checked, and a released fallback.
  - **Pre-authorized routine sends**: each records its recipients, Low tier, group-level content, decision use, owner, rationale, and expiry once, in the Security and compliance field in the data model's format, and its step names only the send and its recipients (analysis decision 2026-12-04 U1).
  - **Data and actions**: no step reads row-level or per-user extracts, user-detail reports, or raw audit exports (FR-011), and no Copilot or Cowork step changes configuration, licenses, or access (FR-010).
  - **Extensions**: they follow the section 06 route with the section 04 risk tier criteria and no default tier; no personal skills (FR-022).
  - **Open needs**: resolve those in `<session>\portfolio-decisions-015.txt`.
- [X] T019 [P] [US2] Write the Microsoft product gaps in `<session>\portfolio-015\tables\product-gaps.json` (FR-021):
  - only gaps that block or limit an active project; the candidates are in [research R9](./research.md#r9-preliminary-tables-acknowledged-items-content-work-product-gaps-catalog-enhancements), for example the beta Copilot Cost Management API, the delegated-only package block, and the undocumented offline approval of scheduled Cowork runs;
  - each row gives the gap with its source and verification date, a link to every page that documents it, the affected project ids, the interim workaround or manual procedure, and a link to `[change intake](../11-continuous-evaluation/change-intake.md)`;
  - set the inventory target "inventory only" for every other product gap in `specs/015-engineering-projects/gap-inventory.csv`.
- [X] T020 [US2] Regenerate and check (depends on T016–T019):
  - run `gen_portfolio_015.py`;
  - run `check_015.py content docs/12-appendix/engineering-projects.md` and `check_015.py inventory …`; both pass;
  - run the validator (0 failures, 0 warnings);
  - commit with `docs(appendix): add Copilot and Cowork applicability to engineering projects`.
- [X] T021 [US2] Add the portfolio block, part 2, to `tools/validate-docs.ps1` (depends on T015 and T020):
  - add checks P5 (the `**Work steps**:` list, three to six steps, labels), P6 (class rule; at least one `Copilot or Cowork:` or `Tool:` step), and P9 ("GitHub Copilot", and price patterns with `$`, `€`, `£`, `USD`, `EUR`, or `GBP` next to a number);
  - run negative tests N5, N6, N10, and N15, restoring after each;
  - the full run reports 0 failures and 0 warnings;
  - commit with `feat(validator): add engineering portfolio step and content checks`.

**Checkpoint**: US1 and US2 are complete: every project says how Copilot or Cowork applies, with sources.

---

## Phase 5: User Story 3 - Recognize what the enterprise already automates (Priority: P2)

**Goal**: Gaps that existing automation might close, the eight automation catalog tasks, and content-only gaps are acknowledged with optional Copilot or Cowork help, not planned again.

**Independent Test**:
- Every acknowledged item names its likely mechanism, an enhancement with a source or "none", and a relevance mark that is exactly one of "relevance to be judged", "relevant", or "not relevant".
- All eight catalog tasks are listed.
- No row also appears as a project.
- (SC-007, SC-012, SC-022, SC-023)

- [X] T022 [P] [US3] Write the acknowledged items in `<session>\portfolio-015\tables\acknowledged.json` (FR-008):
  - inclusive: every distinct item that inventory rows with the disposition "acknowledged item" point to. An R9 example that no inventory row points to (for example endpoint management or access reviews) isn't a row; it goes in the `assumed` list, which the subsection's opening sentence names (analysis decision I2);
  - one row per distinct item, linking every page where it appears, with its likely mechanism, an optional Copilot or Cowork enhancement with source and reviewing role (or "none"), and the relevance "relevance to be judged";
  - name each capability exactly as in research R3 and the capabilities used table; T025 adds any missing row (analysis decision 2026-12-04 I2).
- [X] T023 [P] [US3] Write the catalog task enhancements in `<session>\portfolio-015\tables\catalog.json` (FR-012):
  - eight rows, one per automation catalog task, each linking the `[automation catalog](../11-continuous-evaluation/automation-catalog.md)` and the task's home page;
  - each row names its building project, an active id from T008 (analysis decision G1);
  - start from the R9 table and verify each enhancement against R3;
  - the inactivity check and the restricted load step stay "none", with the reason (per-user data, deterministic processing, group changes; FR-010, FR-011);
  - the showback row keeps its pre-authorized routine send within the bounds above: the summary isn't a decision record, and the section 03 monthly cost review reviews it before deciding. Its full record, with the decision use "reviewed in the section 03 monthly cost review before deciding" (P3-A1), goes in the building project's Security and compliance field, which T025 updates (analysis decisions 2026-12-04 A1 and U1);
  - restate no triggers, APIs, or manual procedures;
  - reviewing role, or "–" when the enhancement is "none";
  - name each capability exactly as in research R3 and the capabilities used table; T025 adds any missing row (analysis decision 2026-12-04 I2).
- [X] T024 [P] [US3] Write the content work items in `<session>\portfolio-015\tables\content-work.json` (FR-020):
  - one row per distinct item from the inventory's "content work" rows, linking every page that defers it, for example certification evidence templates per tier (deferred on eight pages), the registry review runbook, and forum agenda and minutes templates;
  - each row gives the drafting capability with its source (for example Facilitator for minutes, or Copilot in Word for templates) and the reviewing and owning glossary role;
  - items needing legal judgment, such as country-specific works council requirements, stay excluded in the inventory with that reason;
  - name each drafting capability exactly as in research R3 and the capabilities used table; T025 adds any missing row (analysis decision 2026-12-04 I2).
- [X] T025 [US3] Publish and link (depends on T022–T024):
  - add any missing `tables\capabilities.json` row, from research R3, for a capability T022 to T024 name, and, for each catalog enhancement that uses Cowork, any pre-authorized routine send's full record in its building project's Security and compliance field; the generator adds the `**Cost consideration**:` line to that project's entry (analysis decisions 2026-12-04 I2, A1, and U1; P3-U1; P4-U2);
  - add to the catalog sentence of `### Engineering projects: how the portfolio is built` a link to `#engineering-projects-catalog-task-enhancements` (P4-U1);
  - run `gen_portfolio_015.py`;
  - add one Related sections link to `../12-appendix/engineering-projects.md` in `docs/11-continuous-evaluation/automation-catalog.md`, leaving its `last-reviewed` date unchanged;
  - run `check_015.py inventory …` and `check_015.py content …` (both pass) and the validator (0 failures, 0 warnings);
  - commit with `docs(appendix): add acknowledged items, catalog enhancements, and content work`.
- [X] T026 [US3] Add the portfolio block, part 3, to `tools/validate-docs.ps1` (depends on T021 and T025):
  - add check P8 (every acknowledged items row's Relevance is exactly "relevance to be judged", "relevant", or "not relevant");
  - run negative tests N9 and N14, restoring after each;
  - the full run reports 0 failures and 0 warnings;
  - commit with `feat(validator): check acknowledged item relevance marks`.

**Checkpoint**: Existing automation, catalog tasks, and content work are acknowledged, with Copilot or Cowork help where documented.

---

## Phase 6: User Story 4 - Sequence the projects on the roadmap (Priority: P2)

**Goal**: The program lead can turn the projects into section 10 roadmap items, in stage and dependency order.

**Independent Test**:
- Copy any project into the Roadmap planning item columns (Item, Workstream, Gate criterion served, Owner, Horizon, Depends on, Status). Every column except Horizon and Status is filled from the entry.
- Every project sits at exactly one stage.
- D-12-02 shows every dependency, with no cycle.
- (SC-010; quickstart scenario 4, step 3)

- [X] T027 [US4] Review the sequencing in `<session>\portfolio-015\projects\EP-*.json`:
  - each project is placed at exactly one stage by the FR-003 rule;
  - dependencies point only to projects at the same or an earlier stage, or to linked North Star prerequisites, and form no cycle;
  - a cross-workstream dependency is listed in both the entry and the dependency data;
  - do the roadmap copy test for every project and record it in `<session>\roadmap-copy-015.txt`;
  - fix any gap, but never renumber an id.
- [X] T028 [US4] Add D-12-02 to `docs/12-appendix/engineering-projects.md` (depends on T027):
  - under `## Diagrams`, add `### D-12-02 – Engineering project dependencies` with `**Tier**: generic`, then run `gen_portfolio_015.py` to write its Mermaid block;
  - add **Legend**, **Caption**, **Description**, and **Sources** per the [diagrams contract](./contracts/diagrams.md#d-12-02--engineering-project-dependencies): an arrow means "must be in place before", the caption supports sequencing prerequisites across workstreams, and the description gives the chains in words, prerequisites first, and the Sources start with `North Star design ([decision log](./decision-log.md), DR-143)` (P5-C1);
  - run `check_015.py diagrams …`: the arrows equal the union of the entries' project dependencies.
- [X] T029 [US4] Link the roadmap pages (depends on T028):
  - add one Related sections link to `../12-appendix/engineering-projects.md` in `docs/10-roadmap-maturity/roadmap-planning.md` and in `docs/10-roadmap-maturity/maturity-assessment.md`, leaving their `last-reviewed` dates unchanged;
  - run the validator (0 failures, 0 warnings);
  - commit with `docs(roadmap): link engineering projects and add their dependency diagram`.

**Checkpoint**: Projects can be planned in order, and the roadmap pages point to them.

---

## Phase 7: User Story 5 - See the portfolio at a glance (Priority: P3)

**Goal**: The portfolio map, the dependency diagram, and a product-specific diagram with register icons, all checked like a section page.

**Independent Test**:
- All three diagrams pass the validator's diagram and icon checks and are legible in grayscale.
- Every active id appears once in D-12-01 and once in D-12-03, and every product shows its register icon.
- (quickstart scenario 5; SC-011)

- [X] T030 [P] [US5] Add D-12-01 to `docs/12-appendix/engineering-projects.md`, before D-12-02:
  - add `### D-12-01 – Engineering portfolio map` with `**Tier**: generic`, then run `gen_portfolio_015.py`. The Mermaid block is `flowchart LR`, with one subgraph per stage. Each node shows id and short name, workstream, and a class mark as text: "[C]" for Copilot or Cowork, "[C+T]" for Combined, "[T]" for Automation only, plus "(planned)" where it applies. There are no edges;
  - add **Legend**, **Caption** ("supports choosing which projects to plan for the organization's next gate"), **Description** (one paragraph per stage), and **Sources**, starting with `North Star design ([decision log](./decision-log.md), DR-143)` (P5-C1).
- [X] T031 [P] [US5] Check the icon register for D-12-03's products:
  - list the products each project's steps use (at most three per project, always including Copilot or Cowork when a step uses them) from the generated `<session>\specs\12-engineering-projects.json`, and compare them with `<session>\register-014.json`;
  - for each missing product, add a row to the rows of `<session>\tools\build_register_014.py`, at the end so existing numbers don't change. Choose the icon by DR-141's five steps (official icon set; product or family logo; feature glyph; third-party logo; concept glyph), with a glyph unique to the row (I-UNI) and its source;
  - only if rows were added, rebuild the map and regenerate `docs/12-appendix/icon-register.md` with `gen_register_page_014.py` and `docs/12-appendix/images/icon-sheet.drawio.svg` with `gen_icon_sheet_014.py`, then run the validator.
- [X] T032 [US5] Generate D-12-03 and its page block (depends on T030 and T031):
  - render `<session>\specs\12-engineering-projects.json` with `gen_reference.py` into `docs/12-appendix/diagrams/engineering-projects.drawio.svg`, following the [diagrams contract](./contracts/diagrams.md#d-12-03--engineering-projects-and-the-microsoft-products-they-combine):
    - five workstream lanes as level-0 groups, with markers 1 to 5;
    - each project as a level-1 group;
    - up to three icon nodes per project, always including Copilot or Cowork when a step uses them, each captioned with the product's register name;
    - no dependency arrows;
  - run `apply_register_014.py --section 12`, then regenerate;
  - run `check_014.py --section 12 --placeholders --consistency --structure --size --legends`. The file is at most 400 KB, and icons are unmodified;
  - render in color and grayscale with `render_011.py` (with and without `--gray`) and review for overlaps, readable captions, and recognizable icons; record the review in `<session>\visual-review-015.txt`;
  - add the page block after D-12-02:
    - `### D-12-03 – Engineering projects and the Microsoft products they combine`, with `**Tier**: product-specific`;
    - `![alt](./diagrams/engineering-projects.drawio.svg)`, with one sentence of alt text per lane naming its projects and products;
    - the generated **Steps** list;
    - **Legend**: lanes, boxes, icons, the "(the organization's choice)" marks, the icon sources with the `[icon register](./icon-register.md)` link, and the DR-142 logo attribution, as on other product-specific diagrams;
    - **Caption**, **Description** (one paragraph per lane), and **Sources** (the DR-143 citation, then icon and capability sources; P5-C1);
  - run `check_015.py diagrams …` (passes);
  - commit with `docs(diagrams): add engineering projects diagrams`.
- [X] T033 [US5] Check the page like a section page (depends on T032):
  - in `tools/validate-docs.ps1`, append `docs/12-appendix/engineering-projects.md` to `$sectionPages` with the `12-appendix` folder as its section, and fail with "docs/12-appendix/engineering-projects.md is missing" if it's absent;
  - add `'12-appendix/engineering-projects.md'` to the light-check list, and mention `specs/015-engineering-projects` in the synopsis;
  - append rows for D-12-01 and D-12-02 ("inline") and D-12-03 (`docs/12-appendix/diagrams/engineering-projects.drawio.svg`) to `docs/12-appendix/diagram-index.md`, all with section "12";
  - in `docs/12-appendix/decision-log.md`, add "D-12-01, D-12-02, D-12-03" to DR-143's Affects, and add to its Sources the new sources the decision relies on as `[src:<key>]`, at least the Copilot Chat scheduled prompts source, and run `gen_portfolio_015.py` to resolve them (P5-U1);
  - fix any section-check failure on the page: Summary, headings, Deferred format, length justification, duplicate headings, diagram fields, or icons;
  - add check P10 (D-12-01 shows every active id exactly once; D-12-02's arrows equal the dependencies between projects) to the portfolio block, per the [validator contract](./contracts/validator-portfolio-checks.md#2-portfolio-block) (P4-G1);
  - run negative tests N11 and N16, restoring after each;
  - the full run reports 0 failures and 0 warnings, with a note accepting the page length;
  - commit with `feat(validator): check the engineering projects page like a section page`.

**Checkpoint**: All five stories are complete, and the page is fully checked by the validator.

---

## Phase 8: Polish & Cross-Cutting Concerns

**Purpose**: Ongoing currency (FR-023), the final page pass, full validation, and the pull request.

- [X] T034 [P] Add the section `## Engineering projects items` to `docs/12-appendix/revalidation-checklist.md`, per the [records contract](./contracts/records-and-links.md#revalidation-checklist-docs12-appendixrevalidation-checklistmd). It opens with "Pages to update: `[Engineering projects](./engineering-projects.md)`" and has checkbox items for:
  - preview claims and their dates;
  - planned claims (S-487);
  - Microsoft product gaps;
  - pre-authorized routine sends (still within the bounds, and renewed or removed);
  - acknowledged items still marked "relevance to be judged" (judge each as relevant or not relevant; P4-G2);
  - the renames Copilot Notebooks to Copilot Workspaces and Copilot Chat scheduled prompts to Copilot Chat scheduled tasks.
- [X] T035 [P] Add the pull-request rule under "Commits and pull requests" in `docs/contributing.md` (FR-023): "a pull request that adds, changes, or removes a Deferred detail entry, a known limitation, or a manual procedure states in its description whether it affects the `[engineering projects page](./12-appendix/engineering-projects.md)`, and updates the page in the same pull request if it does."
- [X] T036 Finish the page `docs/12-appendix/engineering-projects.md` (depends on T033–T035):
  - Summary: at most 150 words;
  - `length-justification`: one sentence;
  - Known limitations and status:
    - preview and planned claims, with dates;
    - the undocumented items: Analyst code execution, offline approval of scheduled Cowork runs, and the billing of agents grounded on uploaded files;
    - the inventory's snapshot date;
    - the interim placement;
  - Deferred detail entries in the `(deepen in …)` format;
  - Related sections cover Roadmap planning, Maturity assessment, Stage criteria, and the Automation catalog;
  - check the page text:
    - "GitHub Copilot" appears zero times;
    - "Copilot Studio" appears only in the scope statement;
    - there are no prices;
  - run `gen_portfolio_015.py` (no diff), `check_015.py content …`, and the validator (0 failures, 0 warnings);
  - commit with `docs(appendix): finish engineering projects page and add revalidation and contributing guidance`.
- [X] T037 Run the full validation and record it in `<session>\validation-015.txt`:
  - the validator reports 0 failures and 0 warnings;
  - negative tests N1 to N17 again, restoring after each;
  - `check_015.py inventory`, `diagrams`, and `content`, with all four tables (catalog task enhancements, acknowledged items, content work, Microsoft product gaps) on the page (P4-U1);
  - quickstart scenarios 1 to 8.

  Fix and re-run until all pass.
- [X] T038 Run the reader checks of quickstart scenario 4 and record them in `<session>\reader-check-015.txt`:
  - ten random inventory rows trace to the page;
  - any project is two links from `docs/README.md`;
  - the roadmap copy works for three projects from different stages;
  - for one project of each class, how Copilot or Cowork applies is stated from the entry alone.
- [X] T039 Check the changed files and open the pull request:
  - `git --no-pager diff --name-only main...HEAD` lists only the plan's [Edits](./plan.md#edits) and `specs/015-engineering-projects/`, and never `docs/11-continuous-evaluation/diagrams/Spec_Descriptions.md`;
  - push `015-engineering-projects` and open the pull request titled `docs(appendix): add engineering projects portfolio`, with its body in `<session>\pr-015-body.md`. The body carries:
    - a summary;
    - the five-principle compliance check;
    - the planning decision on scheduled runs and pre-authorized routine sends;
    - DR-143, and DR-110's amendment;
    - the validator changes, with the negative-test results;
    - the open item that the relevance of the acknowledged items is still to be judged;
    - the note that the untracked `Spec_Descriptions.md` isn't included.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: none. T002 to T005 run in parallel; T006 needs nothing.
- **Foundational (Phase 2)**: T007 needs T003. T008 needs T007, T009 needs T008, and T010 needs T009. It blocks all stories.
- **User stories (Phases 3–7)**: all depend on Foundational.
  - US1 comes first: its entries are the content every later story checks or draws.
  - US2, US3, US4, and US5 build on US1's entries, and their page edits run one task at a time.
- **Polish (Phase 8)**: depends on all stories.

### User Story Dependencies

- **US1 (P1)**: needs T004, T005, T008 to T010. T011 to T013 run in parallel; T014 needs them; T015 needs T014.
- **US2 (P1)**: needs US1 (T014; T015 for T021). T016 then T017 (same page); T018 and T019 run in parallel with them.
- **US3 (P2)**: needs US1. T022 to T024 run in parallel; T025 needs them; T026 needs T021 and T025 (same validator file).
- **US4 (P2)**: needs US1. T027, then T028, then T029.
- **US5 (P3)**: needs US1 and T028, because D-12-03 goes after D-12-02. T030 and T031 run in parallel; T032 needs both; T033 needs T032 and the earlier validator tasks.

### Within Each User Story

- Edit the portfolio source, then regenerate, then check, then commit.
- Validator parts 1, 2, and 3 and the section-loop change go into `tools/validate-docs.ps1` in that order.

## Parallel Example: User Story 1

```text
Task: "Complete the Foundation and Controlled pilot projects"   (T011)
Task: "Complete the Production projects"                         (T012)
Task: "Complete the Scale and Agentic enterprise projects"       (T013)
```

## Parallel Example: After US1

```text
Task: "Check the applicability of every step"             (T018, US2)
Task: "Write the Microsoft product gaps"                  (T019, US2)
Task: "Write the acknowledged items"                      (T022, US3)
Task: "Write the catalog task enhancements"               (T023, US3)
Task: "Write the content work items"                      (T024, US3)
Task: "Check the icon register for D-12-03's products"    (T031, US5)
```

These edit different files in `<session>\portfolio-015\` and the register tooling. Page edits and validator edits stay one at a time.

## Implementation Strategy

### MVP (User Story 1)

1. Phases 1 and 2: tools, verified sources, the judged inventory, the final project list, the page skeleton, and the records.
2. Phase 3: every project with its gaps, roadmap fields, labeled steps, class, and security and compliance field, plus structure checks P1 to P4 and P7.
3. Run the US1 test (quickstart scenario 4, steps 1–2).

### Incremental Delivery

1. US1: a traceable portfolio.
2. US2: complete, sourced Copilot and Cowork answers, the product gaps, and the shared rules.
3. US3: acknowledged items, catalog enhancements, and content work.
4. US4: sequencing and the dependency diagram.
5. US5: the portfolio map and product diagram, with full section-page checks.
6. Polish, then the pull request.

### Notes

- Never commit session tools, the portfolio source, renders, icon files, customer data, tenant identifiers, or secrets.
- Mark tasks done with `mark_015.py <Txxx>` before each commit, which stages `tasks.md` (see the Git authoring rule), and commit at each checkpoint with the message given.

---

## Phase 9: Convergence

- [X] T040 CRITICAL: Add brief shared rules to the "Security, governance, and measurement implications" section of `docs/12-appendix/engineering-projects.md` covering least privilege as the default for every managed identity (as the automation catalog's least-privilege permission), data protection and classification for project stores and Copilot or Cowork output (sensitivity labels and DLP inherited), oversharing hygiene for the content Copilot and Cowork ground on (linking EP-01), and responsible AI for Copilot and Cowork use, keeping the validator at 0 failures and 0 warnings per Constitution IV (partial)
- [X] T041 Restore in EP-08's work steps the note on what Copilot or Cowork can still assist with (for example Copilot in Word drafting lessons learned without personal data), trimming elsewhere so the entry stays within 150 to 250 words, then regenerate and run `check_015.py content` per FR-007 (partial)
- [X] T042 Mark the organization's choices as cited optional examples in the entries and in D-12-03: Azure API Management as the central API gateway in EP-13 (hosting-architecture.md:45), Application Insights in EP-09 (integration-operations.md:60, hosting-architecture.md:50), and Microsoft Sentinel in EP-08, adding each to the project's `choice` list, then regenerate the diagram, re-render in color and grayscale, and run `check_014.py --section 12` per FR-006 (contradicts)
- [X] T043 Add the scope to DR-143's Decision in `docs/12-appendix/decision-log.md`: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork for work or school accounts; Copilot Studio, Microsoft Security Copilot, and Copilot in Dynamics 365 and Power Platform aren't proposed; GitHub Copilot isn't named; non-commercial clouds and the organization-specific annex are excluded, per FR-015 (partial)
- [X] T044 Make each catalog task's building project entry reference the automation catalog and the task's home page: add the catalog link to EP-02 (Message center intake) and EP-14 (evidence pack assembly), and the home page links to EP-05 (usage-tracking-and-showback.md), EP-10 (measuring-adoption.md), EP-11 (reviews-and-actions.md), and EP-12 (communication-templates.md), within each entry's word budget, per FR-012 (partial)
- [X] T045 Align D-12-03's product icons with the products each project's work steps use: name and cite the Microsoft 365 admin center in EP-07, Microsoft Entra ID Governance in EP-12, and SharePoint as the organization's choice in EP-14, or replace each with a product the steps use; then regenerate the spec, Steps list, and description, and run `check_015.py diagrams` per plan: diagrams contract D-12-03 (partial)
- [X] T046 Add the stage criteria page's diagram source, North Star design (DR-104), to D-12-01's Sources line after the DR-143 citation per plan: diagrams contract D-12-01 (partial)

---

## Phase 10: Convergence

- [X] T047 CRITICAL: Qualify and cite the product claims in the Data protection and Oversharing bullets of the "Security, governance, and measurement implications" section of `docs/12-appendix/engineering-projects.md`: label inheritance as section 05 documents it (Copilot: Word, PowerPoint, and Outlook content [S-044]; Cowork: new Word, Excel, PowerPoint, Outlook, and PDF files, highest-priority label wins, none above 50 MB [S-100]), Purview DLP support [S-044], and grounding only on content the person can open [S-022]; then run `gen_portfolio_015.py` (References and "Used in"), `check_015.py content`, and the validator (0 failures, 0 warnings) per Constitution: Architecture Deliverable Standards, source accuracy (partial)

---

## Phase 11: Convergence

- [X] T048 CRITICAL: Cite the Microsoft product facts in work steps of `docs/12-appendix/engineering-projects.md` that no source on the page covers: the credit request redirect through a custom request policy in EP-04 step 4 and in the "No admin notification for new credit requests" workaround [S-065]; app-only Teams chat messages not being supported in EP-12 step 3 [S-532]; and reading team membership through Microsoft Graph in EP-10 step 1 (verify it on Microsoft Learn and register the next free source id if no registered source covers it). Keep each entry within `check_015.py content`'s 150 to 250 words, add the new ids to D-12-03's Sources line, and run `gen_portfolio_015.py`, the `check_015.py` checks, and the validator (0 failures, 0 warnings) per Constitution: Architecture Deliverable Standards, source accuracy (partial)
- [X] T049 CRITICAL: Cite the license tiers and product mechanisms in the acknowledged items table's Likely mechanism column (`<session>\portfolio-015\tables\acknowledged.json`): Purview auto-labeling E5 with the E3 default-label fallback [S-102], Privileged Identity Management E5 [S-107] and Microsoft Entra ID Protection risk policies (the source section 05's identity and access page uses), and access reviews needing Microsoft Entra ID Governance or the Entra Suite [S-202]; then regenerate and run the checks and the validator per Constitution: Architecture Deliverable Standards, source accuracy (partial)

---

## Phase 12: Convergence

- [X] T050 CRITICAL: Cite the two admin center capabilities in `docs/12-appendix/engineering-projects.md` that no supporting source covers: blocking an agent in the Microsoft 365 admin center [S-086] in EP-08 step 3 and in the workaround of the "Agent identity disable and package block are beta" product gap, and the admin center cost export [S-065] in EP-05 step 1 and in the workaround of the "Copilot Cost Management API is beta" product gap. Keep EP-05 and EP-08 within `check_015.py content`'s 150 to 250 words, add any new id to D-12-03's Sources line, and run `gen_portfolio_015.py`, the `check_015.py` checks, `check_014.py --section 12`, the validator (0 failures, 0 warnings), and negative tests N1 to N17 per Constitution: Architecture Deliverable Standards, source accuracy (partial)

---

## Phase 13: Convergence

- [X] T051 CRITICAL: Cite [S-081] in EP-06 step 1 of `docs/12-appendix/engineering-projects.md` for reading the Agent 365 registry through the Microsoft Graph registry API, which needs Agent 365 or Microsoft 365 E7 (data-sources.md:97); [S-082] and [S-378] don't document it. Keep EP-06 within `check_015.py content`'s 150 to 250 words, add [S-081] to D-12-03's Sources line, and run `gen_portfolio_015.py`, the `check_015.py` checks, and the validator (0 failures, 0 warnings) per Constitution: Architecture Deliverable Standards, source accuracy (partial)
- [X] T052 CRITICAL: Cite the organization's-choice examples that no source on the page supports: Azure Logic Apps approvals in EP-04 step 1 (the Logic Apps source the North Star uses, for example [S-398], or reword so only the cited Power Automate approvals [S-383] are named) and Key Vault in EP-13 step 1 [S-358]. Keep both entries within their word budgets, sync D-12-03's Sources line, and run the checks, the validator, and negative tests N1 to N17 per FR-006 and Constitution: Architecture Deliverable Standards, source accuracy (partial)

---

## Phase 14: Convergence

- [X] T053 CRITICAL: Cite the Cowork connector capability (a remote MCP server used by Cowork as a connector in a Cowork plugin) where `docs/12-appendix/engineering-projects.md` relies on it: EP-02 step 2 and the Message center intake catalog row [S-125], the Release Communications MCP server row of the capabilities used table (`tables\capabilities.json` source column) [S-125], and the classes subsection's "Cowork with its skills, plugins, and connectors" [S-007], [S-125]; none of [S-538] or [S-498] documents it, and section 06 cites [S-125] (connectors-and-actions.md:29). Keep EP-02 within `check_015.py content`'s 150 to 250 words, sync D-12-03's Sources line, and run `gen_portfolio_015.py`, the `check_015.py` checks, the validator (0 failures, 0 warnings), and negative tests N1 to N17 per Constitution: Architecture Deliverable Standards, source accuracy (partial)
