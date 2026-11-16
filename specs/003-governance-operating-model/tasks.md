# Tasks: Governance Operating Model

**Input**: Design documents from `/specs/003-governance-operating-model/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. Quality is enforced by `tools/validate-docs.ps1` (extended in Phase 2) and the reader tests in [quickstart.md](./quickstart.md).

**Organization**: Tasks are grouped by user story. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: User story the task belongs to (US1–US6)

## Authoring rules that apply to every content task

- **Page contract.** Pages in `docs/04-governance-operating-model/` follow [contracts/governance-page.md](./contracts/governance-page.md):
  - front matter with `section: 04-governance-operating-model`, `status: foundation`, `audience` from the glossary roles (including `business-unit governance lead` once T006 is done), `last-reviewed` set to the authoring date, and `diagram-style: reference`;
  - the ten required headings in order;
  - Summary of at most 150 words;
  - 3–7 concise recommendations;
  - at least one `Deferred: <topic> (deepen in <section or page>)` entry;
  - a link back to `./index.md` in Related sections;
  - Microsoft Learn references with `[S-nnn]` ids.
- **Length.** About 400–900 words outside Diagrams and References. A page may exceed 900 words only with a one-sentence `length-justification` in its front matter stating the added value (FR-006).
- **Diagrams.** Each page has:
  - one generic Mermaid diagram;
  - one product-specific `.drawio.svg` in reference style per `specs/002-licensing-cost-management/contracts/reference-diagram.md`: white canvas, titled boundary boxes, official icons with the product name beneath, numbered markers, and a `**Steps**:` list that matches the markers;
  - Legend, Caption, Description, and Sources fields.

  The **Legend lists only the icon sets and icon gaps that diagram actually shows**. Generate diagrams with the session-local helper `gen_reference.py` (kept outside the repository), render a PNG, and review it visually before use.
- **Tables.** Use the formats in [contracts/governance-artifacts.md](./contracts/governance-artifacts.md).
- **Default values.** Label them "North Star default, adjustable":
  - decision times of 5, 10, and 20 business days;
  - ownerless agents resolved within 30 days, with the platform owner as temporary owner;
  - exceptions of at most 90 days that lapse automatically;
  - recertification every 12, 6, and 3 months;
  - forum cadences as in [data-model.md](./data-model.md#forum).
- **Risk tiers.** Use exactly Low, Medium, High, and Prohibited. Classification rule: the highest tier triggered by any criterion wins; any Prohibited criterion means Prohibited. Third-party and partner agents are never below Medium.
- **Verification.** Verify every product claim on Microsoft Learn on the authoring date, using the facts in [research.md](./research.md). Cite with `[S-nnn]` and label preview, limited, or changing items with status and date. Where Learn is silent, write "not documented by Microsoft (verified <date>)". Commercial cloud is assumed.
- **One home per topic.** Security control configuration links to `../05-security-compliance-responsible-ai/index.md`, licensing to `../03-licensing-and-cost/` pages, and cost decisions to `../03-licensing-and-cost/spending-policy-patterns.md`. Do not restate them.
- **Icons.**
  - Use only official Microsoft icons: Microsoft Entra (S-003), Azure (S-005, including Identity Governance, Policy, Compliance), Microsoft 365 generic glyphs (S-002), and Power Platform (S-073; Microsoft Agent 365 icon only, never the Copilot Studio icon).
  - Microsoft Purview, Microsoft 365 Copilot, Copilot Cowork, and the Microsoft 365 admin center have no official icon; use a generic glyph or a labeled neutral shape and say so in the Legend. The Wikimedia Purview logo is not official and must not be used.
- **Scope and confidentiality.** Copilot Studio appears only as a scope statement. No customer, tenant, or non-public information (FR-024).
- **Links.** Link only to pages that already exist when the task runs. Links to pages written later are added by the task that creates the target or by the overview task (T041).
- **Shared files.** `docs/12-appendix/*.md`, `docs/01-…/index.md`, `docs/06-…/index.md`, `docs/09-…/index.md`, and `docs/10-…/index.md` are edited by one task at a time; tasks touching them are not `[P]`.

---

## Phase 1: Setup

- [X] T001 Confirm the branch is `003-governance-operating-model`, that `git check-ignore -v docs/assets/icons/powerplatform/Agent365_scalable.svg` reports the icon as ignored, and that the local icon sets exist in `docs/assets/icons/` (m365, entra, azure, powerplatform); confirm the session-local helper `gen_reference.py` runs on a sample spec
- [X] T002 Commit the spec artifacts in `specs/003-governance-operating-model/` with `docs(spec): add governance operating model spec, plan, and tasks`

---

## Phase 2: Foundational (Blocking Prerequisites)

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T003 Extend `tools/validate-docs.ps1` with the optional front-matter field `length-justification` per `specs/003-governance-operating-model/contracts/governance-page.md`:
  - above 900 words with a non-empty single-line justification: a NOTE "accepted: <reason>";
  - above 900 words without one: a WARN;
  - a justification on a page at or below 900 words: a WARN (unnecessary);
  - below 400 words: a WARN.

  Run a temporary negative test page to confirm all cases, delete it, and confirm the existing docs still pass with 0 failures and 0 warnings.
- [X] T004 Update `docs/12-appendix/glossary.md`:
  - add the canonical role `business-unit governance lead` ("Runs intake, first-line approval of Low-tier requests, and local reviews for a business unit.");
  - add the terms `Risk tier` (Low, Medium, High; North Star design, not a Microsoft classification; replaces certification tier), `Prohibited (risk category)`, and `Copilot center of excellence` (central governance body staffed by platform owner, program lead, enterprise architect, and security and compliance reviewer; not a role);
  - add the term `Copilot controls` (Microsoft's framework, formerly "Copilot Control System"), cited [S-085];
  - mark `Certification tier` as retired with "use risk tier";
  - update the AI council role summary to "Decides enterprise AI policy, risk appetite, risk tiers, High-tier approvals, and exceptions."
- [X] T005 Add source row S-085 (Copilot controls overview, cited by the glossary entry from T004) to `docs/12-appendix/source-register.md` in the section 04 id block (after S-084), verified on the retrieval date. The other new sources (S-086 to S-097, titles and URLs in the New sources table of `specs/003-governance-operating-model/research.md`) are added by the register task of the story whose pages first cite them, so no source is ever uncited (the validator fails uncited sources). Add `04` to the `Used in` column of reused sources: S-006, S-044, S-045, S-063, S-100, S-103, S-106, S-126, S-202, S-222.
- [X] T006 Add decision records to `docs/12-appendix/decision-log.md` (next sequential ids):
  - **Risk tiers replace certification tiers**: Low, Medium, High, and Prohibited; highest-criterion rule; third-party minimum Medium; mapping personal→Low, departmental→Medium, enterprise or high-impact→High. Set DR-023 **Status** to `superseded` and reference the new record. **Affects**: 04-governance-operating-model, 06-extensibility, 10-roadmap-maturity.
  - **Business-unit governance lead role and Copilot center of excellence body**.
  - **North Star governance defaults**: decision times, ownerless resolution, exception expiry, recertification, forum cadences, and the alternative approver (Copilot center of excellence or another business unit's governance lead).
  - **Copilot controls mapping**: the framework is renamed from Copilot Control System; the overview does not name Cowork or Agent 365; Copilot Studio controls are excluded.
  - **Aspirational word limit with recorded justification**.
  - **Governance content placement in placeholder sections**: sections 01, 06, 09, and 10 get minimal edits.

  Decision records cite only sources already in the register at this point (S-085 and existing ids).
- [X] T007 Extend `docs/12-appendix/exception-template.md` with a `**Compensating controls**` field, the default "at most 90 days (North Star default, adjustable)" in the Expires guidance, and the rule "An exception that reaches its expiry without renewal lapses and the control applies again"; keep the existing Owner, Rationale, and Expires fields that the validator checks
- [X] T008 Run `pwsh -File tools/validate-docs.ps1` and confirm 0 failures before story work

**Checkpoint**: Validator, glossary, sources, decisions, and exception template ready

---

## Phase 3: User Story 1 - Stand up the governance operating model (Priority: P1) 🎯 MVP

**Goal**: Readers can choose an operating model, name the governance bodies, assign one accountable role per activity, and set up the forum calendar.

**Independent Test**: Draft a governance structure for a five-business-unit enterprise with bodies, mandates, operating model choice, one accountable role per activity, and a forum calendar (spec US1, SC-001, SC-002).

- [X] T009 [P] [US1] Create `docs/04-governance-operating-model/operating-model.md`. It covers:
  - the governance bodies table "Body | Mandate | Members (roles) | Decides | Cadence" with at least four rows: AI council; Copilot center of excellence (staffed by platform owner, program lead, enterprise architect, and security and compliance reviewer); business-unit governance (led by the business-unit governance lead); security and compliance function (FR-007);
  - the AI council charter as a short list: purpose, membership, quorum, decision rights, escalation path, cadence (monthly plus ad hoc for High-tier decisions, North Star default, adjustable) (FR-023);
  - the operating model options table "Option | Choose when | Kept central | Federated | Trade-off" for centralized, federated, and hub-and-spoke, recommending hub-and-spoke as the North Star default. Kept central: enterprise AI policy, risk tiers, High-tier approvals, platform configuration, exceptions. Federated: Low-tier intake and approval, local reviews, adoption (FR-008);
  - one sentence mapping Microsoft's agents center-of-excellence roles to the North Star roles [S-094], noting that no Copilot-specific CoE page exists on Learn (verified date);
  - the edge case of a business unit that wants its own governance;
  - generic diagram `D-04-03` (hub-and-spoke governance structure).
- [X] T010 [US1] Create the product-specific diagram `docs/04-governance-operating-model/diagrams/operating-model.drawio.svg` and embed it in `docs/04-governance-operating-model/operating-model.md` with Steps, Legend, Caption, Description, and Sources (depends on T009). It is `D-04-04`:
  - **Boundaries**: AI council; Copilot center of excellence; business units (two business-unit governance leads); Microsoft 365 admin center.
  - **Nodes**: Microsoft Entra ID (role and group assignments) with its official icon; Microsoft Agent 365 with its official icon; Microsoft 365 admin center controls as a labeled glyph.
  - **Numbered steps**: policy set by the council, platform configuration by the center of excellence, Low-tier decisions by business-unit leads, escalation of High-tier decisions to the council.
- [X] T011 [P] [US1] Create `docs/04-governance-operating-model/decision-rights-and-forums.md`. It covers:
  - the responsibility allocation table with R/A/C/I and **exactly one A per activity**, using canonical role columns (including business-unit governance lead and AI council). High-tier approval: AI council **A**, security and compliance reviewer **R** (its review must pass first). Activities include at least: enterprise AI policy and risk appetite, risk-tier definitions, Low-tier approval, Medium-tier approval, High-tier approval, broad plugin or agent publication, ownerless agent resolution, oversharing remediation, exception approval, data, tool, and permission approval, quarterly recertification, and monitoring and retirement. Cost activities are linked to `../03-licensing-and-cost/spending-policy-patterns.md`, not repeated (FR-009). Copy and adapt the current responsibility table from `index.md` here without editing `index.md` (T041 removes it from the overview);
  - the forums table "Forum | Members | Cadence | Inputs | Decisions | Records", with North Star default, adjustable cadences: AI council monthly plus ad hoc; design authority and publishing board every 2 weeks; business-unit governance review monthly; operations review weekly in pilots and monthly in production; quarterly governance review (FR-010);
  - the separation of duties principle in one sentence (the link to `./approvals-and-exceptions.md` is added by T033 once that page exists);
  - generic diagram `D-04-05` (decision flow from forum to forum).
- [X] T012 [US1] Create the product-specific diagram `docs/04-governance-operating-model/diagrams/decision-rights-and-forums.drawio.svg` and embed it in `docs/04-governance-operating-model/decision-rights-and-forums.md` (depends on T011). It is `D-04-06`:
  - **Boundaries**: governance forums (AI council, design authority and publishing board, business-unit review, operations review); Microsoft 365 admin center (Agent 365 registry, Copilot settings, Cost management); Microsoft Entra ID (admin roles).
  - **Numbered steps**: which forum decides, which administrative role (AI Administrator, Global Administrator, AI Reader per [S-095], [S-089]) applies the decision, and where it is recorded.
- [X] T013 [US1] Update `docs/12-appendix/diagram-index.md` (`D-04-03` to `D-04-06`) and `docs/12-appendix/source-register.md` (add rows S-089, S-094, S-095 if cited by the US1 pages; `Used in`) (depends on T009–T012)
- [X] T014 [US1] Run `pwsh -File tools/validate-docs.ps1`, fix failures in the two US1 pages, and run the US1 independent test and SC-002 from `specs/003-governance-operating-model/quickstart.md`

**Checkpoint**: US1 complete and independently reviewable (MVP)

---

## Phase 4: User Story 2 - Define the policy framework and risk tiers (Priority: P1)

**Goal**: Readers can look up policies, apply risk appetite and scope rules, and classify any request into exactly one tier.

**Independent Test**: Classify the ten sample requests in `quickstart.md` with at least 9 of 10 correct in 15 minutes (spec US2, SC-003).

- [X] T015 [P] [US2] Create `docs/04-governance-operating-model/policy-framework.md`. It covers:
  - the four policy layers (enterprise AI policy, platform policy, solution assurance, lifecycle governance; copied and adapted from `index.md` without editing it, since T041 removes it there);
  - the policy catalog table "Policy area | Layer | Owner | Enforcing capability | Review cadence" with at least: acceptable use; data access and protection (link to section 05); extensibility (agents, plugins, skills, connectors, MCP servers [S-084]); autonomy and human approval for Cowork actions [S-006]; cost (link to section 03) (FR-011);
  - the risk appetite statement structure "Risk category | Appetite (avoid, minimize, accept with controls) | Tolerance indicator | Owner", with organization-specific values as labeled placeholders;
  - the scope decision rules table "Request | Rule | Outcome", with outcomes in scope, out of scope, or escalate. Copilot Studio requests are routed out of scope without design (FR-013, FR-023);
  - generic diagram `D-04-07` (policy layers cascade with the scope decision).
- [X] T016 [US2] Create the product-specific diagram `docs/04-governance-operating-model/diagrams/policy-framework.drawio.svg` and embed it in `docs/04-governance-operating-model/policy-framework.md` (depends on T015). It is `D-04-08`:
  - **Boundaries**: enterprise AI policy (AI council); platform policy (Microsoft 365 admin center: Copilot settings, Agents and Tools settings, Cost management); data policy (Microsoft Purview as a labeled shape, Microsoft Entra ID).
  - **Numbered steps**: each policy layer is enforced by the named capability.
- [X] T017 [P] [US2] Create `docs/04-governance-operating-model/risk-tiers.md`. It covers:
  - the criteria table "Criterion | Low | Medium | High | Prohibited" for audience size, data sensitivity, write or action capability, external connectivity, and autonomy, with these thresholds:
    - audience: personal = Low; team or department = Medium; organization-wide or external = Medium unless another criterion raises it;
    - data: the user's own or public data = Low; internal business data = Medium; confidential or regulated data = High;
    - actions: read-only or drafts presented to the user = Low; writes to the user's own files, mail, or calendar = Medium; sends externally or writes to shared or business systems = High;
    - external connectivity: Microsoft 365 data only = Low; approved connectors or a certified external publisher = Medium; non-certified external services or a write-capable MCP server = High;
    - autonomy: user-initiated with output reviewed by the user = Low; multi-step or scheduled work with approval before sensitive actions (the Cowork default) = Medium; unattended actions without approval = High;
    - consequential automated decisions about people without human review = Prohibited.

    The table MUST classify all ten SC-003 requests in `specs/003-governance-operating-model/quickstart.md` exactly as expected; check each one before finishing;
  - the classification rule, stated verbatim: "the highest tier triggered by any criterion wins; any Prohibited criterion makes the request Prohibited";
  - the tier requirements table "Tier | Minimum evidence | Approver | Decision time | Recertification":
    - Low: business-unit governance lead, 5 business days, 12 months;
    - Medium: platform owner, 10 business days, 6 months;
    - High: AI council accountable after the security and compliance reviewer's review passes (responsible), 20 business days, 3 months;
    - all labeled North Star default, adjustable.

    Evidence is cumulative and covers the certification criteria per tier (FR-012, FR-023);
  - the preview rule: a High-tier request must not rely solely on a preview or cloud-limited governance feature; at least one generally available control or a documented manual control must also apply;
  - the third-party rule: never below Medium; vendor review of data handling, permissions, publisher verification, and support; publisher verification beyond "certified external publishers" is not documented by Microsoft [S-084], [S-097];
  - the mapping from the retired certification tiers;
  - three worked classifications taken from the quickstart cases (for example the organization-wide read-only HR agent = Medium, the Cowork scenario sending external email = High, the personal agent summarizing the user's own mail = Low);
  - generic diagram `D-04-09` (classification decision tree).
- [X] T018 [US2] Create the product-specific diagram `docs/04-governance-operating-model/diagrams/risk-tiers.drawio.svg` and embed it in `docs/04-governance-operating-model/risk-tiers.md` (depends on T017). It is `D-04-10`:
  - **Boundaries**: request intake; classification (criteria); approval by tier (business-unit governance lead, platform owner, AI council after security and compliance review); Microsoft 365 admin center (availability by audience [S-090], Microsoft Agent 365 registry with its official icon).
  - **Numbered steps**: from request to tier to approver to availability scope.
- [X] T019 [US2] Replace the certification tiers in `docs/06-extensibility/index.md` with the new risk tiers:
  - lines with "Certification tiers", personal, departmental, enterprise, and high-impact tier wording (summary, the `### Certification tiers` subsection, worked examples, recommendation 3) become a short subsection "Risk tiers" that links to `../04-governance-operating-model/risk-tiers.md` instead of restating criteria;
  - map the worked examples to Low, Medium, and High;
  - keep the deferred entry for certification evidence templates pointing to section 04;
  - keep the page within 900 words (FR-012, FR-023).
- [X] T020 [US2] In `docs/01-vision-and-scope/index.md`, replace the deferred entries "scope decision rules for borderline products and requests" and "organization-specific principles and risk appetite statement" with pointers to `../04-governance-operating-model/policy-framework.md`. Keep at least one remaining Deferred entry and keep the page within 900 words (FR-023, SC-009).
- [X] T021 [US2] Update `docs/12-appendix/diagram-index.md` (`D-04-07` to `D-04-10`), `docs/12-appendix/source-register.md` (add rows S-090, S-097 if not yet present; `Used in`), and `docs/12-appendix/traceability.md` (Control plane products; requirements keep foundation (001) ids) for US2 (depends on T015–T020)
- [X] T022 [US2] Run `pwsh -File tools/validate-docs.ps1`, fix failures in the US2 pages and sections 01 and 06, and run SC-003 from `quickstart.md`

**Checkpoint**: US1 and US2 work independently

---

## Phase 5: User Story 3 - Govern agents and extensions across their lifecycle (Priority: P2)

**Goal**: Platform owners can move assets through the lifecycle with the right Microsoft control at each stage.

**Independent Test**: Trace a plugin from request to broad publication and an ownerless agent from detection to resolution (spec US3, SC-004).

- [X] T023 [P] [US3] Create `docs/04-governance-operating-model/agent-and-extension-lifecycle.md`. It covers:
  - the lifecycle table "Stage | Gate | Evidence | Approver | Enforcing control" for requested, reviewed (tier assigned), approved, published, monitored, recertified, and retired or blocked. Controls: Agent 365 registry and actions [S-082], [S-086]; availability Just me, Entire organization, or Specific users or groups [S-090]; publisher categories and audience for plugins, skills, and MCP servers [S-084]; MCP Requests tab (preview); tool-level control (rolling out) (FR-014);
  - ownerless agents: registry card [S-082], management rules [S-087], the platform owner as temporary owner, and resolution within 30 days (North Star default, adjustable);
  - unmanaged agents;
  - third-party and partner agents (link to `./risk-tiers.md`) [S-097];
  - the licensing boundary: included with Microsoft 365 plans versus needing Agent 365 or Microsoft 365 E7 [S-081], with a link to `../03-licensing-and-cost/purchasing-and-bundles.md`. Compensating process when advanced capabilities are not licensed: a monthly manual registry review, plus access reviews where licensed (FR-015);
  - Copilot Cowork settings and who decides them (FR-016):
    - access only through spending policies; the Cowork entry under All Agents no longer controls access [S-006], [S-045];
    - organization-wide publication of user-uploaded plugins needs admin approval;
    - blocking applies to everyone;
    - there is no single tenant switch for plugin sharing [S-126];
    - models are disabled tenant-wide, and model templates sit on spending policies [S-006], [S-063];
    - the Cowork Browsing tenant setting;
    - user approval before automated actions [S-006];
  - administrative roles: AI Administrator; AI Reader and Global Reader read-only; AI Administrators cannot configure Conditional Access [S-089], [S-095], [S-086];
  - preview items labeled with date: Shadow AI, local agents, agents with their own identity, with a link to the preview rule in `./risk-tiers.md`;
  - generic diagram `D-04-11` (lifecycle states with the ownerless path).
- [X] T024 [US3] Create the product-specific diagram `docs/04-governance-operating-model/diagrams/agent-lifecycle.drawio.svg` and embed it in `docs/04-governance-operating-model/agent-and-extension-lifecycle.md` (depends on T023). It is `D-04-12`:
  - **Boundaries**: makers and requesters; Microsoft 365 admin center (Agents > All Agents > Registry with the Microsoft Agent 365 icon; Agents > Tools for plugins, skills, and MCP servers; Copilot > Cost management for Cowork access); Microsoft Entra ID (owner and groups).
  - **Numbered steps**: request, approval, publish to audience, monitor, ownerless detection, reassign or block, retire.
- [X] T025 [US3] Update `docs/12-appendix/diagram-index.md` (`D-04-11`, `D-04-12`), `docs/12-appendix/source-register.md` (add rows S-086, S-087, S-088, S-091, S-093 and any of S-089, S-090, S-095, S-097 not yet present; `Used in`), and `docs/12-appendix/traceability.md` (Control plane and Extensibility plane products, changing only products and sections) (depends on T023, T024)
- [X] T026 [US3] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and run SC-004 from `quickstart.md`

**Checkpoint**: US1–US3 work independently

---

## Phase 6: User Story 4 - Oversee data governance and compliance for AI (Priority: P2)

**Goal**: Reviewers know who decides on data risk, which evidence each forum reviews, and the known Cowork gaps.

**Independent Test**: List the Purview and SharePoint evidence reviewed per forum, the owner of each remediation decision, and the Cowork gaps (spec US4).

- [X] T027 [P] [US4] Create `docs/04-governance-operating-model/data-governance-oversight.md`. It covers:
  - oversharing remediation decisions per rollout wave: owner (security and compliance reviewer accountable, site owners responsible), timing (before the wave enters the controlled pilot), and record (FR-017);
  - the evidence table "Evidence | Producing capability | Forum | Cadence":
    - Purview DSPM weekly oversharing data risk assessment of the top 100 sites (custom assessments in preview) [S-106];
    - activity explorer and Audit [S-100], [S-103];
    - Insider Risk Management (risky AI usage) and Communication Compliance [S-044], [S-100];
    - SharePoint Advanced Management data access governance reports, site access review delegated to site owners, restricted content discovery (temporary control), and inactive site and ownership policies, included once at least one Microsoft Copilot license is assigned [S-092];
    - Microsoft Entra access reviews of licensing and policy groups as a North Star practice (Entra ID Governance or Entra Suite required; the link to Copilot groups is not documented by Microsoft) [S-202];
  - Cowork gaps with status and date and a compensating control each: no data classification or Compliance Manager; not in the Apps and agents dashboard or AI observability; labels with user-defined permissions not supported [S-100];
  - control configuration linked to section 05;
  - generic diagram `D-04-13` (evidence to decision loop).
- [X] T028 [US4] Create the product-specific diagram `docs/04-governance-operating-model/diagrams/data-governance.drawio.svg` and embed it in `docs/04-governance-operating-model/data-governance-oversight.md` (depends on T027). It is `D-04-14`:
  - **Boundaries**: Microsoft Purview (DSPM, Audit, Insider Risk Management as labeled shapes); SharePoint Advanced Management (labeled glyph); Microsoft Entra ID Governance (access reviews, with the official Identity Governance icon); governance forums.
  - **Numbered steps**: evidence produced, reviewed by the forum, decision recorded, remediation by site owners.
- [X] T029 [US4] Update `docs/12-appendix/diagram-index.md` (`D-04-13`, `D-04-14`) and `docs/12-appendix/source-register.md` (add rows S-092, S-096; `Used in`) (depends on T027, T028)
- [X] T030 [US4] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and confirm the US4 independent test

**Checkpoint**: US1–US4 work independently

---

## Phase 7: User Story 5 - Run approvals, separation of duties, and exceptions (Priority: P2)

**Goal**: Repeatable approval workflows per tier, enforced separation of duties, and time-bound exceptions.

**Independent Test**: Trace three requests (Low, Medium, High) through intake, review, approval, and publication, and handle one exception from request to expiry (spec US5).

- [X] T031 [P] [US5] Create `docs/04-governance-operating-model/approvals-and-exceptions.md`. It covers:
  - the approval workflow table "Step | Low | Medium | High" (intake, classification, evidence, review, approval, publication, record), with approvers and decision times of 5, 10, and 20 business days (North Star default, adjustable) (FR-018);
  - separation of duties conflicts: a maker approving their own work, broad publication, sensitive connectors, production credentials, own assurance evidence, and High-risk exceptions (copied and adapted from `index.md` without editing it; T041 removes it there). Alternative approvers: the Copilot center of excellence or another business unit's governance lead;
  - the exception process: request, assessment, compensating controls, approval, expiry (at most 90 days, North Star default, adjustable), review, and automatic lapse with the control applying again. Use `../12-appendix/exception-template.md` (FR-019);
  - generic diagram `D-04-15` (approval and exception flow).
- [X] T032 [US5] Create the product-specific diagram `docs/04-governance-operating-model/diagrams/approvals-exceptions.drawio.svg` and embed it in `docs/04-governance-operating-model/approvals-and-exceptions.md` (depends on T031). It is `D-04-16`:
  - **Boundaries**: requesters and makers; approvers by tier; Microsoft 365 admin center (agent requests and approvals [S-086], plugin access requests [S-084], Microsoft Agent 365 icon); exception register (governance system, neutral shape).
  - **Numbered steps**: request, tier-based approval, publish or reject, exception path with expiry.
- [X] T033 [US5] Update `docs/12-appendix/diagram-index.md` (`D-04-15`, `D-04-16`) and `docs/12-appendix/source-register.md` (add any cited new source not yet present, for example S-086; `Used in`), and in `docs/04-governance-operating-model/decision-rights-and-forums.md` link the separation of duties sentence to `./approvals-and-exceptions.md` (depends on T011, T031, T032)
- [X] T034 [US5] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and confirm the US5 independent test

**Checkpoint**: US1–US5 work independently

---

## Phase 8: User Story 6 - Monitor, audit, and continuously improve governance (Priority: P3)

**Goal**: Governance KPIs, periodic reviews, stage gate evidence, and a revalidation routine.

**Independent Test**: List governance KPIs with data sources, periodic reviews with cadence and owner, and governance evidence per maturity stage gate (spec US6).

- [X] T035 [US6] In `docs/09-measurement-kpis/index.md` (placeholder section; minimal edits), extend the definitions of `GOV-L` (add: ownerless agents resolved within 30 days, recertifications on time) and `GOV-O` (add: approval decisions within target time) and their data sources (Agent 365 registry [S-082], exception register, approval records), without new KPI ids or rows. Trim equivalent words so the page stays within 900 words (FR-020).
- [X] T036 [US6] In the stage table of `docs/10-roadmap-maturity/index.md` (placeholder section; no new column), append a short "Governance evidence: …" clause (about 3–8 words) to each stage's Exit criteria. For example:
  - Foundation: bodies, charter, and risk tiers approved.
  - Controlled pilot: approvals within target times, oversharing remediated for the pilot scope.
  - Production: registry owners complete, exceptions within expiry.
  - Scale: business-unit governance leads active, recertification on schedule.
  - Agentic enterprise: High-tier agents recertified quarterly.

  Also replace "Certification tiers" with "Risk tiers" in the Scale controls. Trim prose to stay within 900 words (FR-021, SC-005).
- [X] T037 [US6] Create `docs/04-governance-operating-model/monitoring-and-improvement.md`. It covers:
  - the governance reviews table "Review | Cadence | Owner | Evidence | Capability": monthly registry and ownerless review [S-082]; quarterly recertification by tier; quarterly access reviews [S-202]; operations review; exception review at expiry; incident and audit finding feedback into policy;
  - how each GOV-L and GOV-O measure is produced (link `../09-measurement-kpis/index.md`, do not restate definitions);
  - how to produce each stage's "Governance evidence" clause (link `../10-roadmap-maturity/index.md` without restating gate criteria);
  - revalidation of fast-changing governance features through Message center [S-222] and the revalidation checklist;
  - generic diagram `D-04-17` (governance improvement cycle).

  Depends on T035 and T036.
- [X] T038 [US6] Create the product-specific diagram `docs/04-governance-operating-model/diagrams/governance-monitoring.drawio.svg` and embed it in `docs/04-governance-operating-model/monitoring-and-improvement.md` (depends on T037). It is `D-04-18`:
  - **Boundaries**: Microsoft 365 admin center (Agent 365 registry with its official icon, Message center); Microsoft Entra ID Governance (access reviews); Microsoft Purview (Audit, labeled shape); governance forums (quarterly governance review, AI council).
  - **Numbered steps**: signals, review, decision, policy update.
- [X] T039 [US6] Add governance items to `docs/12-appendix/revalidation-checklist.md`: Copilot controls framing and pillars [S-085]; Agent 365 licensing boundary and preview items [S-081]; registry cards and actions [S-082], [S-086]; plugin, skill, and MCP controls including preview tabs [S-084]; Cowork governance settings [S-006], [S-126]; Purview Cowork support matrix [S-100]; SharePoint Advanced Management with a Copilot license [S-092]; administrative roles [S-095] (FR-022). Also update `docs/12-appendix/diagram-index.md` (`D-04-17`, `D-04-18`) and `docs/12-appendix/source-register.md` (`Used in`).
- [X] T040 [US6] Run `pwsh -File tools/validate-docs.ps1`, fix failures in sections 09, 10, and 12, and confirm the US6 independent test

**Checkpoint**: All user stories complete

---

## Phase 9: Section Overview and Cross-Cutting Updates

**Purpose**: Rewrite the overview, replace the old diagrams, and update shared navigation

- [X] T041 Rewrite `docs/04-governance-operating-model/index.md` completely as the section overview per `contracts/governance-page.md`. It contains:
  - a summary;
  - the governance operating model at a glance (bodies, hub-and-spoke default, policy layers, risk tiers);
  - a reading path table linking all eight pages with the question each answers (SC-008);
  - the compact Copilot controls mapping table "Microsoft pillar | Capability areas | North Star page", noting the former name and that the overview does not name Copilot Cowork or Agent 365 (verified date) [S-085] (FR-008a);
  - key recommendations;
  - known limitations including government and sovereign cloud caveats for Agent 365 [S-081].

  Remove content now homed on subpages (policy layers, responsibility table, separation of duties, inventory) and keep the Agent 365 required-component statement short with a link to the lifecycle page. Resolve the existing Deferred entries (risk tiers resolved to `./risk-tiers.md`; AI council charter resolved to `./operating-model.md`) and keep one entry of its own: `Deferred: certification evidence templates per tier (deepen in 04-governance-operating-model)`. The champion program and support cost allocation entries stay in their source sections (07 and 03); T044 keeps them in the follow-up topics.

  New generic diagram `D-04-01` (governance operating model) replaces the old one (FR-002, SC-009).
- [X] T042 Replace the product-specific overview diagram with a new reference-style `docs/04-governance-operating-model/diagrams/governance-overview.drawio.svg` and embed it in `docs/04-governance-operating-model/index.md`, then delete the old `docs/04-governance-operating-model/diagrams/control-plane.drawio.svg` (depends on T041). It is `D-04-02`:
  - **Boundaries**: governance bodies (AI council, Copilot center of excellence, business-unit governance); Microsoft 365 admin center (Agent 365 registry, Agents > Tools, Copilot settings, Cost management); Microsoft Entra ID (roles, groups, access reviews); Microsoft Purview (labeled shape).
  - **Numbered steps**: across policy, approval, enforcement, evidence, and review.
- [X] T043 Update `docs/12-appendix/diagram-index.md` (new titles and source paths for `D-04-01` and `D-04-02`), `docs/12-appendix/traceability.md` (Control plane row: Agent 365 actions and registry, Entra ID Governance access reviews, SharePoint Advanced Management; products and sections only), and `docs/12-appendix/decision-log.md` (any divergence between earlier section 04 statements and current Learn, for example that the Cowork entry under All Agents no longer controls access) (depends on T041, T042)
- [X] T044 Update `docs/contributing.md`:
  - topic lookup rows for each new governance page (who approves a plugin; risk tiers; ownerless agents; oversharing decisions; exceptions; AI council);
  - follow-up topics: remove the resolved rows "01 | Scope decision rules…", "01 | Organization-specific principles and risk appetite statement", "04 | Risk-tier definitions and certification criteria per tier", and "04 | AI council charter, meeting cadence, and escalation paths"; keep the rows for certification evidence templates, champion program, and support cost allocation; add the new section 04 deferred topics;
  - the conventions paragraph: mention `length-justification`.

  Update the section 04 row purpose in `docs/README.md` (depends on T041).
- [X] T045 Search all docs for statements that conflict with the new governance content and fix them to match: "certification tier", "personal tier", "departmental", "enterprise or high-impact", the "Agents > All Agents" Cowork access control, and the old responsibility table references (for example in `docs/02-target-architecture/index.md`, `docs/03-licensing-and-cost/*.md`, `docs/05-…/index.md`, `docs/06-…/index.md`, `docs/10-…/index.md`). Keep each edited page within 900 words and record any substantive correction in `docs/12-appendix/decision-log.md` (Constitution III).

---

## Phase 10: Polish & Validation

- [ ] T046 Run `pwsh -File tools/validate-docs.ps1` across all docs and fix remaining failures and warnings. Confirm that pages above 900 words appear only as accepted NOTEs with a justification, and that `git ls-files docs/assets` prints nothing. Read each section 04 page and confirm every product or licensing statement carries an `[S-nnn]` citation and every preview, limited, or changing item has a status and date (SC-006, SC-007).
- [ ] T047 Render all section 04 Mermaid diagrams with Mermaid and all section 04 `.drawio.svg` files. Check that:
  - numbered markers match each Steps list;
  - labels do not overlap;
  - diagrams read in grayscale;
  - legends list only the icons and gaps shown;
  - only official icons are used, and no Copilot Studio or Wikimedia icon appears.
- [ ] T048 Spot-check five governance claims against Microsoft Learn and record claim, source id, and outcome for the PR description (SC-006)
- [ ] T049 Run the reader tests in `specs/003-governance-operating-model/quickstart.md` (SC-001, SC-002, SC-003, SC-004, SC-008) and record the results for the PR description
- [ ] T050 Commit with Conventional Commit messages, push the branch, and open a pull request titled `docs(governance): add governance operating model guidance`. Include the constitution compliance check, spot-check results, and reader test results, using `--body-file`.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: none
- **Foundational (Phase 2)**: depends on Setup; blocks all stories (validator, glossary role, first source, decisions, exception template). New sources are added per story by the register tasks.
- **User Stories (Phases 3–8)**: depend on Foundational. Pages are separate files and can be written in parallel, but shared files (`docs/12-appendix/*`, sections 01, 06, 09, 10) are edited one task at a time.
- **Overview (Phase 9)**: depends on all story pages existing (the reading path links them)
- **Polish (Phase 10)**: depends on all previous phases

### User Story Dependencies

- **US1, US2 (P1)**: independent after Foundational
- **US3, US4, US5 (P2)**: independent; US3 and US5 link to `./risk-tiers.md` (US2), so write them after T017 or add the link in T041
- **US6 (P3)**: edits sections 09 and 10 first (T035, T036); best after US1–US5 so the reviews match the pages

### Parallel Opportunities

- Page tasks T009, T011, T015, T017, T023, T027, and T031 touch different files and can run together after Phase 2
- Product-specific diagrams for different pages can be generated in parallel once their pages exist

## Parallel Example: After Phase 2

```text
Task: "Create docs/04-governance-operating-model/operating-model.md ..."
Task: "Create docs/04-governance-operating-model/decision-rights-and-forums.md ..."
Task: "Create docs/04-governance-operating-model/policy-framework.md ..."
Task: "Create docs/04-governance-operating-model/risk-tiers.md ..."
Task: "Create docs/04-governance-operating-model/agent-and-extension-lifecycle.md ..."
Task: "Create docs/04-governance-operating-model/data-governance-oversight.md ..."
Task: "Create docs/04-governance-operating-model/approvals-and-exceptions.md ..."
```

## Implementation Strategy

### MVP (User Story 1)

1. Phases 1 and 2
2. Phase 3 (operating model, decision rights and forums)
3. Validate and review

### Incremental Delivery

1. US1 → US2 (P1 stories: structure, policy, and tiers)
2. US3 → US4 → US5 (lifecycle, data governance, approvals)
3. US6 (monitoring, KPIs, stage gate evidence)
4. Overview rewrite, consistency sweep, and polish, then PR

### Notes

- Never commit icon sets, customer data, or tenant identifiers
- Commit after each phase with `type(scope): description`
