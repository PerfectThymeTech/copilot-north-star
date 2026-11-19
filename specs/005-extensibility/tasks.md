# Tasks: Extensibility

**Input**: Design documents from `/specs/005-extensibility/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. Quality is enforced by `tools/validate-docs.ps1` and the reader tests in [quickstart.md](./quickstart.md).

**Organization**: Tasks are grouped by user story. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: User story the task belongs to (US1–US6)

## Authoring rules that apply to every content task

- **Page contract.** Pages in `docs/06-extensibility/` follow [contracts/extensibility-page.md](./contracts/extensibility-page.md):
  - front matter with `section: 06-extensibility`, `status: foundation`, `audience` from the glossary roles, `last-reviewed` set to the authoring date, and `diagram-style: reference`;
  - the ten required headings in order;
  - Summary of at most 150 words;
  - 3–7 concise recommendations;
  - at least one `Deferred: <topic> (deepen in <section or page>)` entry;
  - a link back to `./index.md` in Related sections;
  - Microsoft Learn references with `[S-nnn]` ids.
- **Length.** About 400–900 words outside Diagrams and References; the limit is aspirational. A page (including an edited page in another section) may exceed 900 words only with a one-sentence `length-justification` in its front matter stating the added value (FR-006).
- **Diagrams.** Each page has one generic Mermaid diagram and one product-specific `.drawio.svg` in reference style per `specs/002-licensing-cost-management/contracts/reference-diagram.md`:
  - white canvas, titled boundary boxes, official icons with the product name beneath, numbered markers, and a `**Steps**:` list that matches the markers;
  - Legend, Caption, Description, and Sources; the **Legend lists only the icon sets and icon gaps that diagram actually shows**;
  - generate with the session-local helper `gen_reference.py` (kept outside the repository), render a PNG, and review it visually before use;
  - ids follow reading order: index D-06-01/02, extension types 03/04, build standard 05/06, release pipeline 07/08, connectors and actions 09/10, threat model 11/12, publishing and catalog 13/14, testing and operations 15/16, maker enablement 17/18.
- **Tables.** Use the formats in [contracts/extensibility-artifacts.md](./contracts/extensibility-artifacts.md). Keep cells short; table text counts toward length.
- **North Star defaults.** Label each "North Star default, adjustable" on its single home page and link there from other pages:
  - maker personas (home: `maker-enablement.md`): business makers build skills and no-code agents at Low and Medium tier only; pro developers build plugins, declarative agents, connectors, and MCP integrations at any tier; the platform team builds custom-engine agents, shared connectors and MCP servers, and templates; High-tier extensions are always built or reviewed by pro developers or the platform team; a plugin package that contains only skills counts as a skill (business makers may build it at Low and Medium), while any package with a connector, MCP server, or agent is a pro developer plugin;
  - MCP hosting (home: `connectors-and-actions.md`): organization-hosted (platform team or a named application owner) at any tier; vendor-hosted only after the vendor review and never below Medium; servers run by individual makers or set up ad hoc are not allowed;
  - pipeline (home: `release-pipeline.md`): Medium and High extensions published to the organization through the Microsoft 365 admin center require source control and the automated pipeline (business makers' Medium-tier skills-only plugins use a shared pipeline run by the platform team: the maker commits skill files to a template repository, and the pipeline validates, packages, and tests); Low extensions published to the organization are recommended to use source control and may be packaged manually with a catalog entry;
  - catalog (home: `publishing-and-catalog.md`): for extensions published to the organization, Microsoft Agent 365 agent and tools registries are the system of record; a lightweight governance record holds the owner of Tools registry entries, risk tier, recertification date, support contact, reuse count, and catalog status and links to the registry entry; the version of plugins, skills, and MCP servers comes from the package manifest in source control, and the governance record links to the source repository;
  - adversarial testing depth (home: `extension-threat-model.md`): Low maker self-check against the threat list; Medium review against the threat model by a pro developer or the platform team; High red-team test before release and at each recertification, reviewed by the security and compliance reviewer;
  - custom-engine agents (home: `extension-types.md`): never below Medium tier;
  - user-managed extensions (home: `publishing-and-catalog.md`): personal skills ("Only you" in Cowork; personal skills in Copilot Chat) plugins shared with specific people, and Agent Builder agents shared with specific people (Agents > Settings > Sharing limits only org-wide sharing, not direct sharing) are user-managed and outside the catalog and pipeline, because no tenant control prevents them (sharing with specific people needs no admin approval; no single tenant setting turns it off) [S-126]; the controls apply after the fact: block publishers, plugins, or MCP servers in Agents > Tools (a block applies to everyone, including people it was shared with); DLP; audit of plugin activity, including interactions with shared plugins (Copilot activities; a share event itself is not documented); monthly review of shared items in the registries (the Agent registry shows "Shared by creator"); no size threshold is enforceable, so acceptable-use guidance asks users to publish to the organization through the admin center instead of sharing widely; built-in limits: a shared plugin can only do what the underlying Microsoft 365 controls allow, sharing grants the recipient no access they do not already have, and plugin connectors cannot be authorized on a user's behalf [S-126]; publishing to the organization is the only controlled path; the user-managed stance is recorded as a known product gap with compensating controls (owner: platform owner; revalidated at every review and re-decided when Microsoft adds a sharing control);
  - Agent Builder org-wide sharing (home: `maker-enablement.md`): Agents > Settings > Sharing (org-wide sharing only) set to Specific users or groups (business makers who completed maker training), expanded to All users at the Scale stage; Learn's default is All users [S-265];
  - retirement (home: `publishing-and-catalog.md`): 30 days' notice to current users with a named replacement or migration steps before retirement or a breaking new major version; immediate removal allowed for security incidents through section 05 incident response.
- **Single homes.** Risk tiers, approvers, lifecycle gates, recertification cadence, the third-party rule, and the ownerless process link to `../04-governance-operating-model/` pages (`risk-tiers.md` for tiers, approvers, and the third-party rule; `agent-and-extension-lifecycle.md` for lifecycle gates, recertification cadence, and the ownerless process; `approvals-and-exceptions.md`; `decision-rights-and-forums.md`). Security controls, Entra Agent ID, detection, and incident response link to `../05-security-compliance-responsible-ai/` pages (`agent-and-extension-security.md`, `identity-and-access.md`, `threat-protection.md`, `incident-response.md`, `data-protection.md`). Licensing and credits link to `../03-licensing-and-cost/` pages. Never restate their tables. Verify the target file name exists before linking.
- **Licensing labels.** Label every catalog, governance, and tool control with its license per [S-081], reusing the DR-013 wording, and link `../03-licensing-and-cost/` instead of restating prices: **included with Microsoft 365 plans**: Agent Registry inventory and basic governance actions (publish, deploy, block, delete, approve, assign to users or groups, reassign owner); **Agent 365 or Microsoft 365 E7**: policy templates, tenant-wide control of which tools and MCP servers agents can access, Purview DLP that blocks agents from sensitive content, and Defender blocking of tool invocations. Agent 365 stays a required North Star component, so no separate fallback is written. Some items are not available in GCC (label as a caveat).
- **Verification.** Verify every product claim on Microsoft Learn on the authoring date, using the facts in [research.md](./research.md) (R2–R10). Cite with `[S-nnn]`; label preview, rolling-out, or limited items with status and date; where Learn is silent write "not documented by Microsoft (verified <date>)". State the Learn conflicts with the verification date:
  - Work IQ Dev Tools (`wiqd` CLI) status (re-verified 2026-11-18): "generally available" on the plugin prerequisites page and the MCP and API plugins page; "preview" on the Cowork development page; "preview … experimental, prerelease" on the federated connectors overview [S-267], [S-125], [S-164];
  - federated Copilot connector write tools ("Needs approval" by default) versus the overview page that still says read-only [S-164], [S-260];
  - "Plugin Builder (formerly Agent Builder)" on one Cowork page versus "Agent Builder" everywhere else; the North Star keeps "Agent Builder".
- **Terminology.** Use Learn terms: plugin (installable package; agents are a type of plugin), the Plugins page (formerly Agent Store), agent action (API and MCP plugins), Copilot connector (synced or federated), Cowork connector (remote MCP server), Work IQ Dev Tools, Microsoft 365 Agents Toolkit, Microsoft 365 Agents SDK, Agent Builder. "No-code agent" is the North Star name for a declarative agent built in Agent Builder (DR-019).
- **Code samples.** Short manifest fragments and folder trees only, with placeholder values (`contoso`, `<tenant-id>` never filled in); no full projects, secrets, or tenant identifiers.
- **Icons.** Official icons only: Microsoft 365 generic glyphs (S-002), Microsoft Entra (S-003; Entra ID), Azure (S-005; App Services, Function Apps, Container Apps, API Management Services, Key Vault, Azure DevOps, Application Insights, Monitor), Power Platform (S-073; Microsoft Agent 365 icon only, never Copilot Studio). Skills, plugins, declarative agents, custom-engine agents, Copilot Cowork, Microsoft 365 Copilot, the Microsoft 365 admin center, Microsoft Purview, MCP servers, GitHub, and Work IQ Dev Tools have no official icon in these sets: use a generic glyph or labeled neutral shape and say so in the Legend. Azure icons depict hosting only as the organization's choice, never as a Microsoft requirement.
- **Scope and confidentiality.** Copilot Studio appears only as a scope statement. Azure hosting architecture for custom-engine agents and MCP servers is deferred. No customer, tenant, or non-public information (FR-024).
- **Links.** Link only to pages that already exist when the task runs, except sibling pages in section 06 listed in the plan (all exist before validation).
- **Shared files.** `docs/12-appendix/*.md`, `docs/05-…/*.md`, `docs/08-…/index.md`, `docs/09-…/index.md`, `docs/10-…/index.md`, `docs/contributing.md`, and `docs/README.md` are edited by one task at a time; tasks touching them are not `[P]`.
- **Sources.** New source rows are added by the register task of the story whose pages first cite them (titles and URLs in the New sources table of [research.md](./research.md)), so no source is ever uncited. Section 06 ids S-129, S-134, S-135, S-137, S-138, S-139 go in the section 06 block; S-250 onward go after S-249 in the overflow block. Add `06` to the `Used in` column of reused sources when first cited.

---

## Phase 1: Setup

- [X] T001 Confirm the branch is `005-extensibility`, that `git check-ignore -v docs/assets/icons/azure` reports the icons as ignored, that the icons named in the authoring rules exist locally (for example `10035-icon-service-App-Services.svg`, `10029-icon-service-Function-Apps.svg`, `10042-icon-service-API-Management-Services.svg`, `10261-icon-service-Azure-DevOps.svg`, `00012-icon-service-Application-Insights.svg`, a Key Vault and a Container Apps icon in `docs/assets/icons/azure`, and the Microsoft Agent 365 icon in `docs/assets/icons/powerplatform`), and that the session-local helper `gen_reference.py` runs on a sample spec
- [X] T002 Commit the spec artifacts in `specs/005-extensibility/` with `docs(spec): add extensibility spec, plan, and tasks`

---

## Phase 2: Foundational (Blocking Prerequisites)

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T003 Update `docs/12-appendix/glossary.md` (terms only, no new roles):
  - update `Plugin`: an installable package that adds capabilities; a single packaged skill is also a plugin; agents are a type of plugin; users find plugins on the Plugins page (formerly Agent Store); add citations [S-042], [S-254];
  - update `Declarative agent`: pro-code tools are Work IQ Dev Tools (recommended) or Microsoft 365 Agents Toolkit [S-129];
  - update `Custom-engine agent`: built with Microsoft 365 Agents SDK or other SDKs, hosted by the organization; add citation [S-263];
  - add `Plugins page` (user-facing catalog in Microsoft 365 Copilot with Built by Microsoft, Built by your org, and Agents for your team) [S-254];
  - add `Agent action` (API plugin or MCP plugin that a declarative agent calls; not independently installable) [S-267];
  - add `Remote MCP server` (Model Context Protocol server that runs outside the package, reached over public HTTPS, owned by the service owner) [S-137];
  - add `Work IQ Dev Tools` (`wiqd` CLI; recommended pro-code tool for plugins and declarative agents; status differs between Learn pages) [S-129];
  - add `Governance record` (North Star record per extension that holds fields the Agent 365 registries do not document);
  - add `Maker persona` (business maker, pro developer, platform team; North Star);
  - add `Vendor review` (North Star questionnaire for external services and partner extensions);
  - add `User-managed extension` (North Star term: a personal skill, or a plugin or Agent Builder agent shared with specific people; outside the catalog and pipeline because no tenant control prevents it; controlled after sharing by blocking, DLP, audit, and registry review) [S-126].
- [X] T004 Add source rows S-129, S-134, S-137 (section 06 block) and S-254, S-255, S-260, S-263, S-267 (overflow block after S-249) to `docs/12-appendix/source-register.md`, verified on the retrieval date with page date and a short note from [research.md](./research.md). These are cited by the glossary (T003) or decision records (T005). Add `06` to `Used in` for S-081, S-082, and S-164 if missing. Other new sources are added by each story's register task.
- [X] T005 Add decision records to `docs/12-appendix/decision-log.md` (next sequential ids from DR-065), citing only sources already in the register:
  - **Plugin terminology and Plugins page**: agents are a type of plugin; Agent Store renamed Plugins page; API and MCP plugins are agent actions; the glossary updated; "Plugin Builder (formerly Agent Builder)" appears on one Cowork page, the North Star keeps "Agent Builder" [S-042], [S-254], [S-267];
  - **Work IQ Dev Tools as default pro-code tooling**: Agents Toolkit for existing projects and custom-engine agents; status conflict on Learn (generally available versus preview and experimental, re-verified 2026-11-18) labeled with date; High-tier releases follow the section 04 preview rule [S-129], [S-267], [S-125], [S-164];
  - **North Star extensibility defaults**: maker personas, MCP hosting by tier, pipeline required for Medium and High, red-team depth by tier, custom-engine agents never below Medium, 30-day retirement notice [S-134], [S-137];
  - **Catalog = Agent 365 registries plus governance record** for extensions published to the organization: the Tools registry documents Name, Status, Type, Publisher, but not owner or version; the Agent registry includes owner and version; the governance record holds the owner of Tools registry entries, and their version comes from the package manifest in source control, and the governance record links to the source repository [S-255], [S-082];
  - **Publishing to the organization is the only controlled path**: sharing with specific people needs no admin approval and no tenant switch turns it off, so personal skills, user-shared plugins, and Agent Builder agents shared with specific people are user-managed; controls apply after the fact (block in Agents > Tools, DLP, audit of plugin activity, monthly registry review including "Shared by creator" agents) plus the documented limits on shared plugins; owner platform owner, revalidated at every review and re-decided when Microsoft adds a sharing control; no size threshold; Medium and High extensions published to the organization need the pipeline, with a platform team shared pipeline for business makers' skills-only plugins; Medium tiering of skills-only plugins follows the section 04 criteria (actions through Cowork, audience, data sensitivity, autonomy) [S-126], [S-084];
  - **Licensing of catalog and tool controls**: Agent Registry inventory and basic governance actions are included with Microsoft 365 plans; tenant-wide tool and MCP server control, policy templates, agent DLP, and Defender tool-invocation blocking need Agent 365 or E7; consistent with DR-013 [S-081];
  - **Agent Builder sharing limited to trained business makers**: Specific users or groups instead of Microsoft's default All users, expanded to All users at the Scale stage;
  - **Federated connector write tools**: write tools default to "Needs approval"; the connector overview still says read-only (stale) [S-164], [S-260];
  - **Source id overflow for section 06**: S-129, S-134, S-135, S-137 to S-139, then S-250 onward;
  - **Extensibility content placement and diagram replacement**: REU-L and REU-O extended in 09; "Extensibility evidence:" per stage in 10; deferred entries re-pointed in 05 and 08; the foundation diagrams D-06-01 to D-06-03 replaced by D-06-01 to D-06-18 (the D-06-03 reference in DR-019 is historical).
- [X] T006 Run `pwsh -File tools/validate-docs.ps1` and confirm 0 failures before story work

**Checkpoint**: Glossary, first sources, and decisions ready

---

## Phase 3: User Story 1 - Choose the right extension type (Priority: P1) 🎯 MVP

**Goal**: A reader picks exactly one extension type and its host for a request and knows the implications.

**Independent Test**: For ten sample requests, pick the intended type and host for at least 9 (spec US1, SC-001).

- [X] T007 [US1] Create `docs/06-extensibility/extension-types.md`. It covers:
  - the decision path as numbered yes/no questions, smallest suitable type first (built-in → skill → plugin → connector → no-code agent → declarative agent → custom-engine agent), ending in exactly one type; Copilot Studio requests routed out of scope without design (FR-007);
  - the comparison table "Type | Hosts | Built by | Hosting and compliance owner | Distribution unit | Reach | Cost | Typical min tier" for all seven types, with host facts from research R3: skills in Cowork (up to 50 custom skills), Copilot Chat (generally available), declarative agents (up to 8 per agent, not reusable across agents, sandboxed scripts without network); Cowork plugins (up to 20 skills and 10 connectors per package, not on Cowork mobile); Agent Builder (no external-service actions, not in Teams group or 1:1 chats); declarative agents (schema 1.9, up to 10 actions); custom-engine agents (Agents SDK in C#, JavaScript, Python; organization hosting at additional cost; app manifest 1.21 or later) [S-121], [S-132], [S-133], [S-258], [S-125], [S-131], [S-139], [S-263], [S-262]; Cost links to `../03-licensing-and-cost/` and capability availability by license versus usage-based billing [S-269]; Typical min tier links to `../04-governance-operating-model/risk-tiers.md` (FR-008);
  - a custom-engine agent subsection: when to choose one, what the organization owns (hosting, models, data handling, compliance evidence), how it is published and governed in Microsoft 365 (Agent 365 registry, audience, appears under Built by your org, tier never below Medium, North Star default, adjustable), tooling (Microsoft 365 Agents SDK, Agents Toolkit); Azure hosting architecture deferred (FR-008a) [S-263], [S-262], [S-025];
  - "Cowork is an agentic system, not an agent" [S-006];
  - sample requests with their expected type and host, including the three worked examples from the current overview (weekly status format → skill; Cowork tasks updating a line-of-business system → plugin with skills plus a remote MCP connector, High, runtime owned by the MCP server owner; loan approval with own models and proactive triggers → custom-engine agent, High with human review of each decision, Prohibited without it), so T035 only removes them from the overview;
  - generic diagram `D-06-03` (decision path as a flowchart).
- [X] T008 [US1] Create `docs/06-extensibility/diagrams/extension-types.drawio.svg` and embed it in `extension-types.md` with Steps, Legend, Caption, Description, and Sources (depends on T007). It is `D-06-04`:
  - **Boundaries**: Microsoft 365 hosts (Microsoft 365 Copilot, Copilot Chat, Copilot Cowork as generic glyphs); Microsoft-run extensions (skills, plugins, no-code and declarative agents as labeled shapes on Copilot's orchestrator); organization-run (custom-engine agent and remote MCP server as labeled shapes, optional Azure App Services icon labeled "organization's choice"); Microsoft Agent 365 (official icon: agent and tools registries).
  - **Numbered steps**: request, smallest type chosen, runs in host, organization-hosted parts, registered in Agent 365.
- [X] T009 [US1] Update `docs/12-appendix/diagram-index.md` (add `D-06-03`, `D-06-04` rows; the old D-06-03 row is replaced in T040) and `docs/12-appendix/source-register.md` (add rows for new ids first cited by the page, for example S-139, S-258, S-262, S-269; `Used in`) (depends on T007, T008)
- [X] T010 [US1] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US1 files, and run SC-001 from `specs/005-extensibility/quickstart.md`

**Checkpoint**: US1 complete and independently reviewable (MVP)

---

## Phase 4: User Story 2 - Build skills and plugins to an enterprise standard (Priority: P1)

**Goal**: Makers and developers build reviewable, reproducible extensions and release them through a pipeline.

**Independent Test**: For a sample Cowork plugin with two skills and one remote MCP connector, produce a build plan covering structure, manifest version, environments, pipeline stages, and release evidence (spec US2, SC-002).

- [X] T011 [P] [US2] Create `docs/06-extensibility/build-standard.md`. It covers:
  - the authoring standard table "Element | Rule | Why" (FR-009) for:
    - skill structure: `skills/<name>/SKILL.md` with front matter `name` (1–64 characters, kebab-case, matches the folder) and `description` (1–1,024 characters); body under about 5,000 tokens; `references/` loaded on demand; `scripts/` executed (Agent Skills open standard) [S-121], [S-125];
    - instruction quality (one job per skill, clear trigger description, examples, no conflicting rules);
    - plugin package: app manifest (1.28 to 1.30; latest 1.30), `color.png` 192×192, `outline.png` 32×32, `agentSkills` up to 20, `agentConnectors` up to 10; Claude `commands/`, `agents/`, `hooks/` not supported [S-125], [S-250];
    - declarative agent manifest: schema 1.9, instructions up to 8,000 characters, 1–10 actions, up to 12 conversation starters, optional `sensitivity_label` [S-139];
    - data protection: Copilot Chat skill files are stored in tenant-scoped SharePoint Embedded containers and keep their sensitivity labels; user-defined permissions and Double Key Encryption aren't supported [S-133]; label behavior for skills in Cowork and declarative agents is "not documented by Microsoft (verified <date>)"; set `sensitivity_label` on declarative agents that handle labeled content [S-139]; label and DLP configuration links to `../05-security-compliance-responsible-ai/data-protection.md`;
    - dependency declaration (connectors, MCP servers, APIs, owners) [S-122];
    - must not embed: secrets (credentials referenced through a vault `referenceId`), personal data, tenant identifiers [S-137], [S-125];
    - required developer privacy and terms URLs; manifest root rejects unknown fields [S-125];
  - versioning rules: semantic version in the manifest, bump on every release, a breaking change is a new major version that triggers the retirement notice in `publishing-and-catalog.md`;
  - tooling with status and date: Work IQ Dev Tools (recommended, status conflict labeled), Agents Toolkit (existing projects and custom-engine agents), Agent Builder (no-code); pin tool and schema versions and label preview items (US2/AC3) [S-129], [S-261];
  - a short folder tree and manifest fragment with placeholder values;
  - generic diagram `D-06-05` (package anatomy: plugin, skills, connectors, manifest, icons).
- [X] T012 [US2] Create `docs/06-extensibility/diagrams/build-standard.drawio.svg` and embed it in `build-standard.md` (depends on T011). It is `D-06-06`:
  - **Boundaries**: maker workstation (Work IQ Dev Tools and Agents Toolkit as labeled shapes); plugin package (manifest, icons, skills, connector declarations as labeled shapes); external services (remote MCP server as a labeled shape; Azure Key Vault official icon for credentials, labeled "organization's choice").
  - **Numbered steps**: author skills, declare connectors, reference credentials from the vault, set version, validate locally.
- [X] T013 [P] [US2] Create `docs/06-extensibility/release-pipeline.md`. It covers:
  - environments (development, test, production): separate test and production tenants are optional on Learn; Microsoft 365 Developer Program sandbox eligibility is limited [S-134];
  - the pipeline requirement for extensions published to the organization (North Star default, adjustable), including the platform team's shared pipeline for business makers' Medium-tier skills-only plugins (template repository; the pipeline validates, packages, and tests; approval and publishing follow the tier), and the statement that personal and user-shared extensions are user-managed and outside the pipeline (link `publishing-and-catalog.md`) (FR-010);
  - the pipeline table "Stage | Checks | Evidence (Low / Medium / High) | Owner" for validate (`wiqd plugin validate --mode source|package|marketplace`, same App Validation Library as upload; responsible AI validation blocks publishing on failure), package (version bump, `publish --dry-run`), test (tests by tier in `testing-and-operations.md`), approve (approver by tier links to `../04-governance-operating-model/risk-tiers.md`; the pipeline does not automate administrator approval), publish (audience in `publishing-and-catalog.md`) [S-134], [S-135], [S-253];
  - GitHub Actions and Azure Pipelines fragments exist on Learn; Agents Toolkit CI/CD templates for Agents Toolkit projects [S-134], [S-264]; refresh-token pipeline authentication "not yet released or fully validated" (status, date) [S-134];
  - update and rollback: Learn does not document package replacement or rollback for manual upload; do not assume a new upload replaces an entry or keeps its availability settings; North Star practice: redeploy the previous package version and verify availability settings [S-268]; Cowork users re-share an updated plugin [S-007];
  - pinning preview tooling and schema versions with status and date, and the section 04 preview rule for High-tier releases (link `../04-governance-operating-model/risk-tiers.md`): because Learn conflicts on whether Work IQ Dev Tools is generally available and the Requests tab is preview (re-verified 2026-11-18), every High-tier release adds a generally available or manual control next to any preview tool or feature (validation on upload in the Microsoft 365 admin center and manual review of the approval record) [S-134], [S-084];
  - generic diagram `D-06-07` (stages with tier gates).
- [X] T014 [US2] Create `docs/06-extensibility/diagrams/release-pipeline.drawio.svg` and embed it in `release-pipeline.md` (depends on T013). It is `D-06-08`:
  - **Boundaries**: source control (GitHub as a labeled shape or Azure DevOps official icon); pipeline (validate, package, test, approve stages with Work IQ Dev Tools as a labeled shape); Microsoft 365 tenants (test and production; Microsoft 365 admin center as a labeled shape with Requests and approval); Microsoft Agent 365 (official icon).
  - **Numbered steps**: pull request validation, candidate package, test tenant, admin approval by tier, publish to audience, registry entry, rollback by redeploying the previous version.
- [X] T015 [US2] In `docs/08-integration-workflows/index.md`, replace the deferred entry "Plugin, skill, and connector build and publish mechanics" with a pointer to `../06-extensibility/build-standard.md` and `../06-extensibility/release-pipeline.md`, keeping the other Deferred entries. Then update `docs/12-appendix/diagram-index.md` (`D-06-05` to `D-06-08`) and `docs/12-appendix/source-register.md` (add S-135, S-250, S-253, S-261, S-264, S-268 and any other new id cited; `Used in`) (depends on T011–T014)
- [X] T016 [US2] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and run SC-002 from `quickstart.md`

**Checkpoint**: US1 and US2 work independently

---

## Phase 5: User Story 3 - Connect data and actions safely (Priority: P2)

**Goal**: Developers and reviewers choose a connection pattern, authentication, and hosting owner, and assess threats and vendors.

**Independent Test**: For a sample plugin that writes to a line-of-business system through a remote MCP server, select the pattern, authentication, hosting owner, threats with mitigations, and vendor review items (spec US3, SC-003).

- [X] T017 [P] [US3] Create `docs/06-extensibility/connectors-and-actions.md`. It covers:
  - the pattern table "Pattern | Permissions | Freshness | Data processed | Runtime owner | Status" (FR-011) for:
    - synced Copilot connector: indexed into Microsoft Graph with ACLs; crawl 15 minutes to 12 hours; incremental crawls do not update permissions; data in the tenant region; deployed by AI Administrator [S-163];
    - federated Copilot connector: live through MCP with the user's identity; write tools default to "Needs approval" (overview page conflict stated); custom federated connectors created by Global Administrator or AI Administrator; changes take up to 10 minutes [S-164], [S-260];
    - Cowork connector (remote MCP server): public HTTPS, TLS 1.2+, Streamable HTTP, under 30 seconds per call [S-137], [S-125];
    - API action in a declarative agent (API plugin) [S-267];
  - the MCP server hosting table "Host | Allowed tiers | Condition" (North Star default, adjustable) and the edge case: a personal maker MCP server blocks approval until it moves to an organization-hosted or reviewed vendor-hosted runtime (FR-012);
  - authentication: package-level `None`, `OAuthPluginVault`, `ApiKeyPluginVault` (not in Cowork), dynamic client registration (Cowork only), `AzureKeyVault` (1.29+), `ConnectionVault` (dev preview); declarative-agent MCP actions support Entra SSO, OAuth 2.0, DCR, none (no API key) [S-138], [S-137]; North Star preference: user-delegated Entra SSO or OAuth with vault-stored credentials, application identity only with least privilege; identity configuration links to `../05-security-compliance-responsible-ai/identity-and-access.md`;
  - confirmation: Copilot asks before first sending data to a plugin; data-modifying tools require confirmation; `readOnlyHint` and `x-openai-isConsequential` drive it; Cowork treats tools without annotations as destructive [S-257], [S-125];
  - identity and data protection per extension type: user-delegated versus application identity for each pattern; Microsoft Entra Agent ID is documented for agents built with the Agent 365 SDK and not for declarative or Agents SDK custom-engine agents ("not documented by Microsoft (verified <date>)") [S-116]; the Purview DLP location "Microsoft Copilot, Copilot Chat, and Copilot Cowork" applies to prompts and responses, with no DLP specific to declarative agents documented [S-101]; configuration links to `../05-security-compliance-responsible-ai/agent-and-extension-security.md` and `data-protection.md` (Constitution IV);
  - data leaving the Microsoft 365 service boundary: calls to remote MCP servers and APIs fall under the service owner's terms and need the vendor review when vendor-hosted (link `extension-threat-model.md`) [S-252];
  - generic diagram `D-06-09` (pattern choice: ground versus act, indexed versus live).
- [X] T018 [US3] Create `docs/06-extensibility/diagrams/connectors-and-actions.drawio.svg` and embed it in `connectors-and-actions.md` (depends on T017). It is `D-06-10`:
  - **Boundaries**: Microsoft 365 service boundary (Microsoft 365 Copilot and Copilot Cowork as generic glyphs; Microsoft Graph index for synced connectors); Microsoft Entra (Entra ID official icon for SSO and OAuth); organization-hosted runtime (remote MCP server labeled shape; Azure Function Apps, Container Apps, or API Management official icons labeled "organization's choice"; Key Vault); vendor-hosted runtime (neutral shape, outside the boundary).
  - **Numbered steps**: synced crawl with ACLs, federated live call with user identity, MCP call authenticated, confirmation for write tools, data leaves the boundary to the vendor under its terms.
- [X] T019 [P] [US3] Create `docs/06-extensibility/extension-threat-model.md`. It covers:
  - the threat table "Scenario | Affects | Low | Medium | High | Detection (section 05)" with at least: prompt injection through instructions or grounded content; over-permissioned tools; data exfiltration through actions; malicious or compromised MCP server; skill instruction tampering; supply-chain risk in dependencies; plus unannotated destructive MCP tools and a vendor service changing without notice (FR-013) [S-252], [S-257], [S-125]; detection links to `../05-security-compliance-responsible-ai/threat-protection.md` and response to `incident-response.md`; mitigation cells use Purview DLP and audit (`AISystemPlugin`, `CreatePlugin`) where they apply, linking section 05 for configuration [S-101], [S-103];
  - Microsoft guidance: untrusted sources in custom actions enable prompt injection; enable only agents with trusted knowledge and trusted APIs; no sensitive operations without human intervention [S-252]; responsible AI validation categories (harmful actions, provoking arguments, bypassing guidelines, copyright) [S-253]; store validation guidelines [S-266];
  - adversarial testing depth by tier (North Star default, adjustable) with red-team scenario prompts per threat (short examples, no working exploits);
  - the vendor review questionnaire table "Area | Question | Evidence | Fail condition" covering data handling and residency, permissions, publisher verification (Partner Center verified publisher; Microsoft 365 App Compliance Program: Publisher Attestation, Microsoft 365 Certification) [S-252], security posture, support, change notification, exit and data deletion; applies to vendor-hosted MCP servers, external APIs, and partner extensions; consistent with the section 04 third-party rule (never below Medium) (FR-014); the "certified external publishers" category in admin access settings is not defined on Learn (verified <date>) [S-084];
  - generic diagram `D-06-11` (threat points along prompt → skill → tool → external service).
- [X] T020 [US3] Create `docs/06-extensibility/diagrams/extension-threat-model.drawio.svg` and embed it in `extension-threat-model.md` (depends on T019). It is `D-06-12`:
  - **Boundaries**: user and content (generic glyphs: mail, documents, web); Copilot host (Microsoft 365 Copilot and Copilot Cowork); extension (skills, plugin, MCP tool as labeled shapes); external services (organization-hosted and vendor-hosted labeled shapes); controls (Microsoft 365 admin center Agents > Tools as a labeled shape; Microsoft Purview as a labeled shape for DLP and audit; Microsoft Agent 365 official icon).
  - **Numbered steps**: injected content, tampered skill, over-permissioned tool call, exfiltration attempt, confirmation and DLP stop it, block in Agents > Tools.
- [X] T021 [US3] In section 05, replace the deferred entries that point to 06 with pointers: `docs/05-security-compliance-responsible-ai/agent-and-extension-security.md` (threat models and vendor review → `../06-extensibility/extension-threat-model.md`; add "Deferred: plugin and agent test packs and evaluation metrics (deepen in 11-continuous-evaluation)" so the page keeps a Deferred entry), `threat-protection.md`, `index.md`, and `responsible-ai.md` (threat model → `../06-extensibility/extension-threat-model.md`); each page keeps at least one Deferred entry (FR-023). Then update `docs/12-appendix/diagram-index.md` (`D-06-09` to `D-06-12`) and `docs/12-appendix/source-register.md` (add S-138, S-252, S-257, S-266 and any other new id cited; `Used in`) (depends on T017–T020)
- [X] T022 [US3] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and run SC-003 from `quickstart.md`

**Checkpoint**: US1–US3 work independently

---

## Phase 6: User Story 4 - Publish, distribute, and catalog extensions (Priority: P2)

**Goal**: Platform owners publish to the right audience, keep one catalog, and retire cleanly.

**Independent Test**: Trace an approved plugin from approval to publication for a group, its catalog entry, a version update, and its retirement, naming the control at each step (spec US4, SC-004).

- [X] T023 [US4] Create `docs/06-extensibility/publishing-and-catalog.md`. It covers:
  - publishing paths: share for testing; publish to the organization (admin approval in the Requests tab); publish publicly through Partner Center; tenant-distributed packages skip store validation [S-251], [S-125];
  - admin controls: Agents > Settings > Agent and plugin access by publisher category (Microsoft, your organization, certified external publishers); per plugin All users, No users, or Specific users and groups; Requests tab (preview; tool-level control rolling out); blocking applies to new conversations; a single skill in a package cannot be blocked, so package skills that may need separate control separately [S-259], [S-255], [S-126], [S-084]; Agent Builder sharing settings (Agents > Settings > Sharing) [S-265]; approvers link to `../04-governance-operating-model/risk-tiers.md` (FR-015);
  - where users find extensions: the Plugins page (Built by your org, Agents for your team) [S-254];
  - user-managed extensions (personal skills, plugins shared with specific people, and Agent Builder agents shared with specific people): documented behavior, the after-the-fact controls (including the monthly review of "Shared by creator" agents), the documented limits on shared plugins, no enforceable threshold, publishing to the organization as the only controlled path, and the known-gap record with owner and revalidation (North Star default, adjustable; Constitution IV) [S-126], [S-084], [S-082];
  - the license label for each control used on the page (Agent Registry and basic governance actions included with Microsoft 365 plans; tenant-wide tool and MCP server control, policy templates, agent DLP, and Defender tool-invocation blocking need Agent 365 or E7) [S-081];
  - the catalog fields table "Field | Source (registry or governance record) | Required for" for owner, version, hosts, dependencies, risk tier, audience, support contact, status, reuse count, recertification date; Tools registry columns Name, Status, Type, Publisher (owner and version not documented), so the governance record holds the owner and the version comes from the package manifest in source control, and the governance record links to the source repository; Agent registry includes version and owner [S-255], [S-082]; catalog model (North Star default, adjustable) (FR-016);
  - the search-before-build rule (reuse, configure, extend, build new) [S-122]; partner or store agent duplicating an internal extension: catalog decides reuse versus retire;
  - status lifecycle draft → in review → published → deprecated → retired; blocked is reachable from published or deprecated (Agents > Tools block or security incident), and unblocking returns to published or moves to retired;
  - the trace from approval to retirement as a short numbered list naming the control at each step, including **update and rollback** (version bump through `release-pipeline.md`, verify availability settings after upload, redeploy the previous version to roll back) so SC-004 can be answered from this page [S-268];
  - retirement: 30 days' notice with a named replacement or migration steps (North Star default, adjustable); immediate removal for security incidents through `../05-security-compliance-responsible-ai/incident-response.md`; Learn retirement steps (stop distribution and access, clean up plugin-only resources, keep shared ones) [S-128];
  - ownerless extensions follow the section 04 process;
  - generic diagram `D-06-13` (status lifecycle).
- [X] T024 [US4] Create `docs/06-extensibility/diagrams/publishing-and-catalog.drawio.svg` and embed it in `publishing-and-catalog.md` (depends on T023). It is `D-06-14`:
  - **Boundaries**: makers (share for testing; Cowork user sharing); Microsoft 365 admin center (labeled shape: Agents > Settings, Tools, Requests); Microsoft Agent 365 (official icon: agent and tools registries); governance record (labeled shape); users (Plugins page in Microsoft 365 Copilot, generic glyph).
  - **Numbered steps**: submit for org publish, approve request, set audience, registry entry plus governance record, users install from the Plugins page, monthly shared-plugin review, retire with notice.
- [X] T025 [US4] Update `docs/12-appendix/diagram-index.md` (`D-06-13`, `D-06-14`) and `docs/12-appendix/source-register.md` (add S-251, S-259, S-265 and any other new id cited; `Used in`) (depends on T023, T024)
- [X] T026 [US4] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and run SC-004 from `quickstart.md`

**Checkpoint**: US1–US4 work independently

---

## Phase 7: User Story 5 - Test, operate, and recertify extensions (Priority: P2)

**Goal**: Extensions are tested by tier before release and monitored after it, with clear recertification triggers.

**Independent Test**: For a sample declarative agent, list pre-release tests by tier, at least four post-release signals with sources, and the recertification triggers (spec US5, SC-005).

- [X] T027 [US5] Create `docs/06-extensibility/testing-and-operations.md`. It covers:
  - the pre-release test table "Test | Low | Medium | High" for functional, permission and data boundary (including a connector that indexes broader permissions than intended), adversarial (depth from `extension-threat-model.md`), host compatibility (host limits per `extension-types.md`), and cost (FR-017); detailed test packs and evaluation metrics deferred to 11-continuous-evaluation;
  - test mechanics: developer mode in Copilot Chat, sideloading with "Upload custom apps" enabled, Cowork "Only you" upload, dev tunnels for local MCP servers [S-135];
  - the post-release signals table "Signal | Source | Owner | Cadence" (FR-018): usage (Agents usage report, preview; declarative, SharePoint, and custom-engine agents; 7 or 30 days) [S-256]; audit (`AgentId`, `AgentName`, `AISystemPlugin`, `CreatePlugin`, `DeletePlugin`; Cowork does not show provider details) [S-103]; credit consumption per agent in Cost Management [S-065]; quality (user feedback, test set reruns); incidents (link `../05-security-compliance-responsible-ai/incident-response.md`); Agent 365 licenses are needed only for third-party agent observability [S-081];
  - recertification triggers: change of owner, model, data source, permissions, connector or MCP server, host, policy, or business process; cadence links to section 04 (do not restate) (US5/AC3);
  - generic diagram `D-06-15` (test → release → monitor → recertify loop).
- [X] T028 [US5] Create `docs/06-extensibility/diagrams/testing-and-operations.drawio.svg` and embed it in `testing-and-operations.md` (depends on T027). It is `D-06-16`:
  - **Boundaries**: test tenant or developer mode (Microsoft 365 Copilot generic glyph); production (Microsoft 365 admin center labeled shape: Agents usage report, Cost Management); Microsoft Purview (labeled shape: audit); Microsoft Agent 365 (official icon); organization-hosted MCP server monitoring (Application Insights official icon labeled "organization's choice").
  - **Numbered steps**: tests by tier, release, usage and cost signals, audit review, trigger detected, recertification in section 04.
- [X] T029 [US5] Update `docs/12-appendix/diagram-index.md` (`D-06-15`, `D-06-16`) and `docs/12-appendix/source-register.md` (add S-256 and any other new id cited; `Used in` for S-065, S-081, S-103) (depends on T027, T028)
- [X] T030 [US5] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and run SC-005 from `quickstart.md`

**Checkpoint**: US1–US5 work independently

---

## Phase 8: User Story 6 - Scale extensibility across the enterprise (Priority: P3)

**Goal**: The program runs extensibility as a managed portfolio with enabled makers and measurable reuse.

**Independent Test**: Outline a maker enablement model and reuse and cost measures for an organization with five business units (spec US6).

- [X] T031 [US6] Create `docs/06-extensibility/maker-enablement.md`. It covers:
  - the persona table "Persona | Permitted types | Tiers | Training and templates | Support" (North Star default, adjustable) (FR-019), including the boundary rule: a plugin package that contains only skills counts as a skill (business makers may build it at Low and Medium), while any package with a connector, MCP server, or agent is a pro developer plugin [S-042]; Learn does not prescribe maker personas (verified <date>); documented enablers are Agent Builder sharing settings (All users by default, Specific users or groups, No users) and the "Upload custom apps" policy [S-265], [S-135]; the North Star default for Agent Builder sharing (Specific users or groups for trained business makers, All users at the Scale stage); and a short explanation of why a skills-only plugin can be Medium or High under the section 04 criteria (Cowork actions with the user's permissions, audience, data sensitivity, autonomy), linking `../04-governance-operating-model/risk-tiers.md`;
  - shared templates and components owned by the platform team (skill templates, plugin scaffolds, shared MCP servers), a maker community, and the search-before-build rule from `publishing-and-catalog.md`;
  - reuse and cost measures linked to REU-L and REU-O in `../09-measurement-kpis/index.md` and cost per extension in section 03 (US6/AC2);
  - how to produce each "Extensibility evidence:" item in the section 10 stage table, using the exact clauses added by T038 (Foundation: extension types and maker personas agreed; Controlled pilot: catalog live, pilot extensions recorded with tier; Production: pipeline live for Medium and High, threat model applied; Scale: shared templates reused, retirement tested, Agent Builder sharing widened; Agentic enterprise: High tier red-teamed at recertification), linking `../10-roadmap-maturity/index.md` without restating gate criteria (FR-021, SC-010);
  - generic diagram `D-06-17` (personas to types and tiers).
- [X] T032 [US6] Create `docs/06-extensibility/diagrams/maker-enablement.drawio.svg` and embed it in `maker-enablement.md` (depends on T031). It is `D-06-18`:
  - **Boundaries**: business makers (Agent Builder, skills); pro developers (Work IQ Dev Tools, Agents Toolkit as labeled shapes); platform team (templates, shared MCP servers, custom-engine agents); catalog (Microsoft Agent 365 official icon plus governance record); community (Viva Engage generic glyph if available, otherwise labeled shape).
  - **Numbered steps**: search catalog, pick template, build within persona limits, review by tier, publish, reuse counted.
- [X] T033 [US6] Update `docs/12-appendix/diagram-index.md` (`D-06-17`, `D-06-18`) and `docs/12-appendix/source-register.md` (any new id cited; `Used in`) (depends on T031, T032)
- [X] T034 [US6] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and confirm the US6 independent test

**Checkpoint**: All user stories complete

---

## Phase 9: Section Overview and Cross-Cutting Updates

**Purpose**: Rewrite the overview, replace the old diagrams, and update shared files

- [X] T035 Rewrite `docs/06-extensibility/index.md` completely as the section overview per `contracts/extensibility-page.md`. It contains:
  - a summary and scope statement (Copilot Studio out of scope; Azure hosting of custom-engine agents and MCP servers deferred);
  - the extension landscape in brief (skills, plugins, connectors and actions, agents; agents are a type of plugin; Plugins page) [S-042], [S-254];
  - the end-to-end lifecycle (intake, design, build, validate, approve, publish, operate, recertify or retire) with one line per step linking the page that covers it [S-136];
  - a reading path table "Question | Page" linking all eight pages with the question each answers, covering the five SC-008 questions;
  - key recommendations; known limitations (preview and conflicting items with dates; government and sovereign cloud caveats, for example declarative agents vary by cloud [S-130]).
  Remove content now homed on subpages (types list, the three worked examples already moved to `extension-types.md` by T007, risk tier text, catalog, triggers). Keep the deferred entries "Certification evidence templates per tier (deepen in 04-governance-operating-model)", "Worked examples per persona and industry (deepen in 08-integration-workflows)", and "Plugin and agent test packs and evaluation metrics (deepen in 11-continuous-evaluation)"; remove the resolved "Plugin CI/CD, packaging, and manifest version guidance" entry (FR-002, FR-023). New generic diagram `D-06-01` (extensibility at a glance) replaces the old decision tree; the old D-06-02 Mermaid lifecycle is removed.
- [X] T036 Create a new reference-style `docs/06-extensibility/diagrams/extensibility-overview.drawio.svg` embedded in `index.md` as `D-06-02`, and delete `docs/06-extensibility/diagrams/extension-landscape.drawio.svg` (depends on T035):
  - **Boundaries**: makers (business makers, pro developers, platform team); build and release (source control, pipeline, Work IQ Dev Tools as labeled shapes); Microsoft 365 (Microsoft 365 Copilot, Copilot Chat, Copilot Cowork; Microsoft 365 admin center); Microsoft Agent 365 (official icon: registries); data and actions (Copilot connectors, remote MCP servers, APIs; Azure icons only as the organization's choice).
  - **Numbered steps**: choose type, build, release, publish, use, operate and recertify.
- [X] T037 In `docs/09-measurement-kpis/index.md` (placeholder section; minimal edits), extend `REU-L` (add: catalog coverage of production extensions, search-before-build checks recorded) and `REU-O` (add: reuse count per shared component, duplicates retired) and their data sources (Agent 365 registries, governance record), without new KPI ids or rows (FR-020). In REU-O, replace [S-220] with [S-256] (Agents usage report, preview, verified 2026-11-18) and change the note "Report not verified (2026-11-13)" to the preview status with date; remove S-220 from the page's References only if no other citation remains on the page (S-220 stays cited in section 11). Add a decision record in `docs/12-appendix/decision-log.md` (next id) that supersedes DR-036 with the verified report page [S-256]. Keep the existing `length-justification` accurate.
- [X] T038 In the stage table of `docs/10-roadmap-maturity/index.md` (no new column), append a short "Extensibility evidence: …" clause (3–12 words) to each stage's Exit criteria (Foundation: extension types and maker personas agreed; Controlled pilot: catalog live, pilot extensions recorded with tier; Production: pipeline live for Medium and High, threat model applied; Scale: shared templates reused, retirement tested, Agent Builder sharing widened; Agentic enterprise: High tier red-teamed at recertification) (FR-021, SC-010). Keep the existing `length-justification` accurate.
- [X] T039 Update `docs/contributing.md`: topic lookup rows for each new section 06 page (for example "Skill versus plugin versus agent" → `extension-types.md`, "Release a plugin" → `release-pipeline.md`, "Connect a line-of-business system" → `connectors-and-actions.md`, "Find approved extensions" → `publishing-and-catalog.md`, "Recertify an extension" → `testing-and-operations.md`); follow-up topics: remove the resolved rows "05 | Threat model and red-team scenarios for skills and plugins", "05 | Vendor review questionnaire for external services", "06 | Plugin CI/CD, packaging, and manifest version guidance", and "08 | Plugin, skill, and connector build and publish mechanics"; keep "06 | Certification evidence templates per tier", "06 | Worked examples per persona and industry", "06 | Plugin and agent test packs and evaluation metrics"; add any new section 06 deferred topics (for example Azure hosting architecture for custom-engine agents and MCP servers) and the new 05 deferred entry from T021. Update the section 06 row purpose in `docs/README.md` (depends on T035)
- [X] T040 Update `docs/12-appendix/diagram-index.md` (replace the old rows D-06-01 "Extension type decision tree", D-06-02 "Extension lifecycle", D-06-03 "Extension landscape" with the new D-06-01 and D-06-02 titles and source paths, and keep D-06-03 to D-06-18 from the story tasks), `docs/12-appendix/traceability.md` (Extensibility plane products: Plugins page, Work IQ Dev Tools, Agents SDK, federated connectors, remote MCP server hosting, Agent 365 registries plus governance record; products and sections only, requirement ids stay from feature 001), and `docs/12-appendix/revalidation-checklist.md` (new "Extensibility items" heading: Work IQ Dev Tools status, app manifest and declarative agent schema versions, federated connector write support, Agent Builder versus Plugin Builder naming, Tools registry fields, Requests tab and tool-level control rollout, Cowork plugin limits, Entra Agent ID scope for declarative and custom-engine agents, package update and rollback documentation, a tenant control for sharing plugins with specific people (re-decide the user-managed stance if it appears), the Agent 365 licensing split for registry, governance, and tool controls [S-081], and the Agents usage report preview status [S-256]) (depends on T035, T036)
- [X] T041 Search all docs for statements that conflict with the new extensibility content and fix them: references to `extension-landscape.drawio.svg` or the old D-06-01 to D-06-03 titles (outside historical decision records), "Agent Store" used as the current name, Agents Toolkit described as the only pro-code tool, federated connectors described as read-only, Cowork plugin limits, and extensibility statements in `docs/02-target-architecture/index.md`, `docs/04-governance-operating-model/*.md`, `docs/05-security-compliance-responsible-ai/agent-and-extension-security.md`, `docs/08-integration-workflows/index.md`, and `docs/10-roadmap-maturity/index.md`. In `docs/04-governance-operating-model/agent-and-extension-lifecycle.md`, align the statement that every agent, plugin, skill, and MCP server moves through the seven stages: the stages apply to extensions published to the organization, while personal and user-shared extensions are user-managed and controlled after the fact (link `../06-extensibility/publishing-and-catalog.md`). Record any substantive correction in `docs/12-appendix/decision-log.md` (Constitution III). Corrections outside section 06 stay minimal and factual, without restructuring (FR-001).

---

## Phase 10: Polish & Validation

- [X] T042 Run `pwsh -File tools/validate-docs.ps1` across all docs and fix remaining failures and warnings. Confirm that pages above 900 words appear only as accepted NOTEs with a justification, and that `git ls-files docs/assets` prints nothing. Read each section 06 page and confirm every product or licensing statement carries an `[S-nnn]` citation, every preview, limited, conflicting, or changing item has a status and date, and each North Star default is labeled on exactly one home page (SC-006, SC-007).
- [X] T043 Render all section 06 Mermaid diagrams with Mermaid and all section 06 `.drawio.svg` files. Check that numbered markers match each Steps list, labels do not overlap, diagrams read in grayscale, legends list only the icons and gaps shown, and only official icons are used (no Copilot Studio, no third-party logos, Azure icons labeled as the organization's choice).
- [X] T044 Spot-check five extensibility claims against Microsoft Learn (Cowork plugin package limits, declarative agent schema 1.9 limits, federated connector write tools default, Work IQ Dev Tools status, Tools registry columns) and record claim, source id, and outcome for the PR description (SC-006)
- [X] T045 Run the reader tests in `specs/005-extensibility/quickstart.md` (SC-001 to SC-005, SC-008) and the cross-section checks (SC-009, SC-010), and record the results for the PR description
- [X] T046 Commit with Conventional Commit messages, push the branch, and open a pull request titled `docs(extensibility): add extensibility guidance`. Include the constitution compliance check, spot-check results, and reader test results, using `--body-file`.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: none
- **Foundational (Phase 2)**: depends on Setup; blocks all stories (glossary, first sources, decisions). New sources are added per story by the register tasks.
- **User Stories (Phases 3–8)**: depend on Foundational. Pages are separate files and can be written in parallel, but shared files (`docs/12-appendix/*`, sections 05 and 08) are edited one task at a time.
- **Overview and cross-cutting (Phase 9)**: depends on all story pages existing (the reading path links them)
- **Polish (Phase 10)**: depends on all previous phases

### User Story Dependencies

- **US1, US2 (P1)**: independent after Foundational
- **US3, US4, US5 (P2)**: independent; US4 and US5 link the release pipeline (US2) and threat model (US3) pages, which exist before validation
- **US6 (P3)**: independent; links the catalog page (US4) and sections 09 and 10

## Parallel Example: After Phase 2

```text
Task: "Create docs/06-extensibility/extension-types.md ..."
Task: "Create docs/06-extensibility/build-standard.md ..."
Task: "Create docs/06-extensibility/release-pipeline.md ..."
Task: "Create docs/06-extensibility/connectors-and-actions.md ..."
Task: "Create docs/06-extensibility/extension-threat-model.md ..."
```

`publishing-and-catalog.md` (T023), `testing-and-operations.md` (T027), and `maker-enablement.md` (T031) can also start in parallel; they are not marked `[P]` only because each is the single page of its story. Each diagram task follows its page task; register tasks run one at a time.

## Implementation Strategy

### MVP (User Story 1)

1. Phases 1 and 2
2. Phase 3 (extension types)
3. Validate and review

### Incremental Delivery

1. US1 → US2 (P1: extension types, build standard, release pipeline)
2. US3 → US4 → US5 (connectors and threat model, publishing and catalog, testing and operations)
3. US6 (maker enablement)
4. Overview rewrite, cross-section updates, consistency sweep, and polish, then PR

### Notes

- Never commit icon sets, customer data, or tenant identifiers
- Commit after each phase with `type(scope): description`

## Phase 11: Convergence

- [X] T047 Add license labels per [S-081] to the remaining control mentions: Agent Builder org-wide sharing (Agents > Settings > Sharing) in `docs/06-extensibility/maker-enablement.md` ("Not listed in [S-081]", as on the publishing page) and the block in Agents > Tools in the rollback step of `docs/06-extensibility/release-pipeline.md` (basic governance action, included with Microsoft 365 plans), adding the [S-081] reference line where missing, per plan: licensing labels authoring rule (partial)
