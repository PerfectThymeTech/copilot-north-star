# Tasks: Licensing and Cost Management

**Input**: Design documents from `/specs/002-licensing-cost-management/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. Quality is enforced by `tools/validate-docs.ps1` (extended in Phase 2) and the reader tests in [quickstart.md](./quickstart.md).

**Organization**: Tasks are grouped by user story. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: User story the task belongs to (US1–US6)

## Authoring rules that apply to every content task

- Pages in `docs/03-licensing-and-cost/` follow [contracts/section-subpage.md](./contracts/section-subpage.md): front matter with `section: 03-licensing-and-cost`, `status: foundation`, `audience` from the glossary role list, `last-reviewed: 2026-11-15`, `diagram-style: reference`; the ten required headings in order; Summary at most 150 words; 3–7 concise recommendations; at least one `Deferred: <topic> (deepen in <section or page>)` entry; a link back to `./index.md` in Related sections; Microsoft Learn references with `[S-nnn]` ids; 400–900 words outside Diagrams and References.
- Each page has one generic Mermaid diagram and one product-specific `.drawio.svg` diagram in reference-architecture style per [contracts/reference-diagram.md](./contracts/reference-diagram.md): white canvas, titled boundary boxes, official icons with the product name beneath, numbered step markers, and a `**Steps**:` numbered list below the image, plus Legend, Caption, Description, Sources. Uncompressed XML; icons embedded; no reference to `docs/assets/icons/`.
- Tables use the formats in [contracts/cost-artifacts.md](./contracts/cost-artifacts.md). Unit-based models only, no prices; every example number is labeled "Illustrative example" (FR-011).
- Verify every licensing and billing claim on Microsoft Learn (Product Terms for commercial terms) on the authoring date, cite with `[S-nnn]`, and label preview, limited, or changing items with status and date (FR-023). Commercial cloud is assumed.
- Use only official Microsoft icons: Microsoft 365 (S-002), Microsoft Entra (S-003), Azure (S-005), Power Platform (Microsoft Agent 365 icon only; never the Copilot Studio icon). Where no official icon exists (Microsoft 365 Copilot, Copilot Cowork, Microsoft Purview, Microsoft 365 admin center), use a generic Microsoft 365 glyph or a labeled neutral shape and state it in the Legend.
- Copilot Studio appears only as a scope statement. No customer prices, agreement details, tenant identifiers, or non-public information (FR-024).
- Shared files (`docs/12-appendix/*.md`, `docs/04-…/index.md`, `docs/09-…/index.md`, `docs/10-…/index.md`) are edited by one task at a time; tasks touching them are not `[P]`.

---

## Phase 1: Setup

- [X] T001 Confirm the branch is `002-licensing-cost-management`, that `git check-ignore -v docs/assets/icons/powerplatform/Agent365_scalable.svg` reports the file as ignored, and that the local icon sets exist in `docs/assets/icons/` (m365, entra, azure, powerplatform); if the Power Platform set is missing, download it from the official Microsoft Learn page (https://learn.microsoft.com/en-us/power-platform/guidance/icons) into `docs/assets/icons/powerplatform/` without committing it
- [X] T002 Commit the spec artifacts in `specs/002-licensing-cost-management/` with `docs(spec): add licensing and cost management spec, plan, and tasks`

---

## Phase 2: Foundational (Blocking Prerequisites)

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T003 Extend `tools/validate-docs.ps1` so the section-page checks (front matter, headings in order, Deferred entries with `(deepen in …)`, related link, references with source ids, both diagram tiers, diagram block fields, length warning 400–900 words, duplicate headings) run for every `.md` file in `docs/0[1-9]-*/` and `docs/1[01]-*/`, not only `index.md`; diagram ids must stay unique across all pages and match the section number
- [X] T004 Extend `tools/validate-docs.ps1`: when a page's front matter has `diagram-style: reference`, every product-specific diagram block must contain `**Steps**:` followed by at least two numbered list items; run the validator and confirm the existing docs still pass
- [X] T005 Extend the session-local diagram helper (`gen_drawio.py`, kept outside the repository) with a reference-architecture layout per `specs/002-licensing-cost-management/contracts/reference-diagram.md`: white canvas, nested titled boundary boxes, nodes with official icons (sets m365, entra, azure, powerplatform) and the product name beneath, orthogonal connectors with numbered circular markers, uncompressed draw.io XML embedded in `.drawio.svg`; render one sample and review it visually before use
- [X] T006 Add canonical roles to `docs/12-appendix/glossary.md` with a clear split from the existing business owner: `cost owner` (accountable for the budget, spending policies, and reclamation decisions for a scope; often the business owner or a named delegate) and `finance partner` (sets the funding approach, reviews forecasts and allocation); change the business owner summary from "funding" to "funding request" ("Owns the use case value, funding request, and acceptance of risk and support."); add cost terms with verified sources: showback, chargeback, Copilot Credit Pre-purchase Plan (P3), prepaid capacity pack, pay-as-you-go billing policy (Copilot Chat), license reclamation, unit cost
- [X] T007 Add new source rows to `docs/12-appendix/source-register.md` in the section 03 id block, numbered from `S-066` upward (S-066–S-079 are free): Microsoft Power Platform icons (official, with the Agent 365 icon, retrieval date and usage terms, kept local and never committed; `Used in` contains "03 (icons)"), Microsoft Copilot pay-as-you-go service overview, assign licenses in the Microsoft 365 admin center, Microsoft Entra group-based licensing, compare Microsoft 365 E3/E5/E7, Microsoft Copilot service description, Copilot Credit Estimator, and Microsoft Copilot pricing page — each verified on the retrieval date. Do not duplicate existing sources: reuse `S-182` (Microsoft Copilot usage report) and `S-081` (Microsoft Agent 365 service description) and add `03` to their `Used in` column
- [X] T008 Add decision records to `docs/12-appendix/decision-log.md` (next sequential ids): reference-architecture diagram style for section 03 (and recommendation to evaluate for other sections later); Power Platform icon set added for Microsoft Agent 365 (Copilot Studio icon excluded; no official icon for Microsoft 365 Copilot, Cowork, Purview, admin center); unit-based cost models without prices; North Star defaults for license review and reclamation (30 and 60 days on the per-user last activity date) and spending policy alerts (50%, 75%, 90%); cost owner and finance partner roles and their split from business owner; "Cost content placement in placeholder sections" (COS-L and COS-O extended instead of new KPI ids; minimal edits to the placeholder sections 04, 09, 10 — one note line, "Cost evidence:" clauses in Exit criteria, a Deferred pointer; purchasing channels, bundles, and Microsoft Agent 365 licensing split into their own page; **Affects**: 03-licensing-and-cost, 04-governance-operating-model, 09-measurement-kpis, 10-roadmap-maturity)
- [X] T009 Run `pwsh -File tools/validate-docs.ps1` and confirm 0 failures before story work

**Checkpoint**: Validator, helper, roles, sources, and decisions ready

---

## Phase 3: User Story 1 - Plan license subscriptions by persona (Priority: P1) 🎯 MVP

**Goal**: Readers can classify personas into an entitlement, plan purchases per wave, and run the license lifecycle.

**Independent Test**: Classify five sample personas with rationale, list prerequisites, and describe when an unused license is reclaimed (spec US1).

- [X] T010 [P] [US1] Create `docs/03-licensing-and-cost/entitlements-and-license-planning.md` covering current entitlement options (Copilot Chat, which corresponds to the Microsoft 365 Copilot (Basic) tier included with eligible Microsoft 365 licenses without an add-on — verify and cite; Microsoft 365 Copilot (Premium); Cowork access through usage-based billing), naming Microsoft 365 E7 and Microsoft Copilot Business in one line as further routes with a single link to `./purchasing-and-bundles.md` for channels, bundles, and Microsoft Agent 365 licensing (details live only there), using the North Star canonical names and noting Learn's current "Microsoft Copilot" naming (add-on for eligible plans) per research R3, and prerequisite license families with a link to the official list (FR-004); a persona-to-entitlement matrix with columns "Persona | Frequency of use | Needs work-data grounding | Needs delegated multi-step work | Recommended entitlement | Rationale | Review signal" and at least five worked personas whose "Recommended entitlement" is exactly one of "Copilot Chat; Microsoft 365 Copilot (Premium); Microsoft 365 Copilot (Premium) plus Cowork access" (FR-005; worked personas must differ from the ten test personas in `specs/002-licensing-cost-management/quickstart.md`); subscription planning per rollout wave aligned with stage gates and the commercial items to validate (FR-006); generic diagram `D-03-03` (persona-to-entitlement decision)
- [X] T011 [US1] Create the product-specific diagram `docs/03-licensing-and-cost/diagrams/license-planning.drawio.svg` (`D-03-04`; boundaries: Microsoft 365 tenant, Microsoft 365 admin center, commercial agreement; nodes: prerequisite Microsoft 365 licenses, Microsoft 365 Copilot licenses, Microsoft Entra groups, Microsoft Agent 365 with its official icon; numbered steps from purchase to group assignment) and embed it with Steps, Legend, Caption, Description, Sources in `docs/03-licensing-and-cost/entitlements-and-license-planning.md` (depends on T005, T010)
- [X] T012 [P] [US1] Create `docs/03-licensing-and-cost/purchasing-and-bundles.md` covering a short channel overview (Enterprise Agreement, Microsoft Customer Agreement, Cloud Solution Provider as examples: commitment and renewal or true-up timing, mid-term quantity changes, who can buy Copilot Credit plans; anything not stated on an official page is phrased as "confirm with your agreement") (FR-006); bundles such as Microsoft 365 E7 and how to treat bundled licenses in unit cost; Microsoft Agent 365 licensing (stand-alone or included with Microsoft 365 E7, per `S-081`) at overview level with status and date (FR-008); Microsoft Copilot Business for up to 300 users; a link back to `./entitlements-and-license-planning.md`; generic diagram `D-03-05` (purchase decision by channel and bundle)
- [X] T013 [US1] Create the product-specific diagram `docs/03-licensing-and-cost/diagrams/purchasing-and-bundles.drawio.svg` (`D-03-06`; boundaries: commercial agreement (channel), Microsoft 365 admin center (Billing, licenses), Microsoft 365 tenant; nodes: Microsoft 365 E7 bundle, Microsoft 365 Copilot (Premium) add-on, Microsoft Agent 365 with its official icon, Copilot Credit plans; numbered steps from channel choice to available licenses and credits) and embed it in `docs/03-licensing-and-cost/purchasing-and-bundles.md` (depends on T005, T012)
- [X] T014 [P] [US1] Create `docs/03-licensing-and-cost/license-lifecycle.md` covering group-based assignment through Microsoft Entra, the inactivity signal (per-user last activity date in the Microsoft 365 Copilot usage report), the lifecycle states table "purchased (unassigned), assigned, active, inactive 30 days (review), inactive 60 days (reclaim unless justified), reclaimed, reassigned" with signal, action, and approver per state, thresholds labeled "North Star default, adjustable" and applied to the per-user last activity date, and the approval roles (cost owner, platform owner) (FR-007); a note that reclaiming a Microsoft 365 Copilot license also affects Cowork access, stated in one sentence without a link (the link to the spending policy page is added in T025 once that page exists); generic diagram `D-03-07` (license lifecycle states)
- [X] T015 [US1] Create the product-specific diagram `docs/03-licensing-and-cost/diagrams/license-lifecycle.drawio.svg` (`D-03-08`; boundaries: Microsoft 365 admin center (usage report, licenses), Microsoft Entra ID (groups); numbered steps: report, review at 30 days, cost owner decision, group removal at 60 days, reassignment) and embed it in `docs/03-licensing-and-cost/license-lifecycle.md` (depends on T005, T014)
- [X] T016 [US1] Update `docs/12-appendix/diagram-index.md` (`D-03-03`–`D-03-08`), `docs/12-appendix/source-register.md` (`Used in`), and `docs/12-appendix/traceability.md` (add the products shown to the Users and personas and Control plane rows; change only the Realizing product and Sections columns — the Requirements column keeps foundation (001) ids because the validator resolves ids against the 001 spec and this feature adds no components) (depends on T010–T015)
- [X] T017 [US1] Run `pwsh -File tools/validate-docs.ps1`, fix failures in the three US1 pages, and run the US1 independent test (five personas, prerequisites, reclamation)

**Checkpoint**: US1 complete and independently reviewable (MVP)

---

## Phase 4: User Story 2 - Budget and forecast Copilot Credits (Priority: P1)

**Goal**: A business owner can build a four-scenario credit budget, choose funding, and derive limits.

**Independent Test**: Produce a monthly credit budget for one department with four scenarios, a funding approach, and per-persona limits (spec US2).

- [X] T018 [P] [US2] Create `docs/03-licensing-and-cost/credit-budgeting-and-forecasting.md` covering the services billed in Copilot Credits through Microsoft 365 admin center cost management (Cowork in depth; advanced work in SharePoint and OneDrive, Work IQ API, Copilot Managed Runtime, Teams Phone Agent, Code at overview level, as of the verification date) and Copilot Chat pay-as-you-go agents as a separate billing method with billing policies, Azure subscription, budgets, and notifications (FR-009); funding approaches (Copilot Credit Pre-purchase Plan, prepaid capacity packs, pay-as-you-go) with consumption order and trade-offs (FR-010); the forecast worksheet table with columns "Persona | Users | Tasks per user per month | Credits per task | Monthly credits (expected) | Pilot | High volume | Retry load", scenario multipliers, an "Illustrative example", and a link to Microsoft's Copilot Credit Estimator (FR-010a); translating the budget into policy and per-user limits with Microsoft's stated minimum per-user limit (FR-010); a warning that a policy selecting several credit-consuming services needs a budget for all of them, because a Cowork-only forecast understates spend (spec edge case); no prices, link to the official pricing page (FR-011); generic diagram `D-03-09` (forecast to limits flow)
- [X] T019 [US2] Create the product-specific diagram `docs/03-licensing-and-cost/diagrams/credit-funding.drawio.svg` (`D-03-10`; boundaries: Microsoft 365 admin center cost management, Azure subscription, Microsoft 365 admin center billing pay-as-you-go; nodes: Copilot Credit services, spending policy, pre-purchase plan or capacity pack, pay-as-you-go via Azure subscription with the Azure Subscriptions and Cost Management icons, Copilot Chat pay-as-you-go billing policy; numbered steps for funding order and the separate pay-as-you-go path) and embed it in `docs/03-licensing-and-cost/credit-budgeting-and-forecasting.md` (depends on T005, T018)
- [X] T020 [US2] Update `docs/12-appendix/diagram-index.md` (`D-03-09`, `D-03-10`), `docs/12-appendix/source-register.md`, and `docs/12-appendix/traceability.md` for US2, changing only products and sections (depends on T018, T019)
- [X] T021 [US2] Run `pwsh -File tools/validate-docs.ps1`, fix failures in the US2 page, and fill the worksheet for one sample department to confirm the US2 independent test

**Checkpoint**: US1 and US2 work independently

---

## Phase 5: User Story 3 - Design cost controls and spending policies (Priority: P2)

**Goal**: Repeatable spending policy patterns that control access and spend, with clear roles.

**Independent Test**: Design policies for a pilot group and a broad audience and explain access and limits for overlapping policies (spec US3).

- [X] T022 [P] [US3] Create `docs/03-licensing-and-cost/spending-policy-patterns.md` with at least two patterns (pilot group, broad audience) in the format of `contracts/cost-artifacts.md`, each with scope by security group, selected services, policy and per-user limits, alerts at 50%, 75%, and 90% of the monthly policy limit labeled "North Star default", auto-apply setting, billing method, cost owner, and credit-request routing and approver (FR-012); state that a policy selecting Cowork is an access grant, that limits are enforced asynchronously, and the effect on budget headroom (FR-013); three worked overlap cases with who has access and which limits apply (SC-003); the effect on Cowork access when a user loses or has reclaimed the Microsoft 365 Copilot license while still in a policy that selects Cowork (verify on Microsoft Learn; if not documented, state "not documented, verify" with the date) (spec edge case), with a link to `./license-lifecycle.md`; administrative roles to create, edit, and read policies and billing aligned with separation of duties, and the full cost responsibility allocation (activities: set funding approach, approve budget, create and edit spending policies, approve credit requests, review showback, decide reclamation; roles: cost owner, finance partner, platform owner, business owner, AI council) (FR-014); link to `../12-appendix/exception-template.md` for limit overrides; generic diagram `D-03-11` (policy decision flow)
- [X] T023 [US3] Create the product-specific diagram `docs/03-licensing-and-cost/diagrams/spending-policy-patterns.drawio.svg` (`D-03-12`; boundaries: Microsoft Entra ID (security groups), Microsoft 365 admin center cost management (pilot policy, broad policy, credit requests); numbered steps for scope, service selection, limits and alerts, request and approval) and embed it in `docs/03-licensing-and-cost/spending-policy-patterns.md` (depends on T005, T022)
- [X] T024 [US3] Add one line directly under the responsibility table in `docs/04-governance-operating-model/index.md` (no new columns; section 04 is a placeholder): "Cost owner: accountable for budgets, spending policies, and license reclamation; finance partner: sets the funding approach" with a link to `../03-licensing-and-cost/spending-policy-patterns.md`; trim an equivalent number of words elsewhere on the page so it stays within 900 words (FR-014)
- [X] T025 [US3] Update `docs/12-appendix/diagram-index.md` (`D-03-11`, `D-03-12`), `docs/12-appendix/source-register.md`, and `docs/12-appendix/traceability.md` for US3, changing only products and sections; in `docs/03-licensing-and-cost/license-lifecycle.md`, link the license-loss sentence to `./spending-policy-patterns.md` (depends on T014, T022–T024)
- [X] T026 [US3] Run `pwsh -File tools/validate-docs.ps1`, fix failures in the US3 page and section 04, and check the three overlap cases

**Checkpoint**: US1–US3 work independently

---

## Phase 6: User Story 4 - Track usage and allocate cost (Priority: P2)

**Goal**: Cost owners know the sources, attribution dimensions, and monthly review routine.

**Independent Test**: Name the reports, attribution dimensions, cadence, and monthly review agenda (spec US4).

- [X] T027 [P] [US4] Create `docs/03-licensing-and-cost/usage-tracking-and-showback.md` covering data sources (Microsoft Copilot usage report for license utilization, cost management dashboard Overview and Consumption views, credit requests, pay-as-you-go billing in the Microsoft 365 admin center and Azure Cost Management for the Copilot Chat path, read-only roles for finance) with known coverage gaps (FR-015); attribution by policy, user, group, agent, service, and funding source mapped to business units, capabilities, and processes, with showback as the baseline and chargeback as an option (FR-016); the monthly cost review agenda with inputs, attendees (roles), decisions, and records, and a pointer to the quarterly optimization review (FR-017); generic diagram `D-03-13` (consumption to showback flow)
- [X] T028 [US4] Create the product-specific diagram `docs/03-licensing-and-cost/diagrams/usage-tracking.drawio.svg` (`D-03-14`; boundaries: Microsoft 365 admin center (Copilot usage report, cost management), Azure subscription (Cost Management, Cost Analysis icons), finance and cost owners; numbered steps from data collection to monthly review) and embed it in `docs/03-licensing-and-cost/usage-tracking-and-showback.md` (depends on T005, T027)
- [X] T029 [US4] Update `docs/12-appendix/diagram-index.md` (`D-03-13`, `D-03-14`), `docs/12-appendix/source-register.md`, and `docs/12-appendix/traceability.md` (Observability row; products and sections only) for US4 (depends on T027, T028)
- [X] T030 [US4] Run `pwsh -File tools/validate-docs.ps1`, fix failures in the US4 page, and confirm the US4 independent test

**Checkpoint**: US1–US4 work independently

---

## Phase 7: User Story 5 - Optimize licensing and credit spend (Priority: P2)

**Goal**: A recurring optimization playbook and a unit economics model.

**Independent Test**: Produce a quarterly optimization review with at least five levers, each with a signal and action (spec US5).

- [X] T031 [US5] In `docs/09-measurement-kpis/index.md` (a placeholder section; keep edits minimal): extend the existing definitions of `COS-L` (add, for example, license utilization rate, purchased but unassigned licenses, share of policies with alerts and a named cost owner) and `COS-O` (add, for example, licenses reclaimed and reassigned, alongside credits per completed task and budget variance) and their data sources (including the Microsoft Copilot usage report `S-182`), without adding new KPI ids or rows; replace the Deferred entry "unit economics model for Copilot Credits (deepen in 03-licensing-and-cost)" with a one-line pointer to `../03-licensing-and-cost/optimization-and-unit-economics.md`, keeping the other Deferred entries; trim equivalent words so the page stays within 900 words (FR-021, SC-008)
- [X] T032 [US5] Create `docs/03-licensing-and-cost/optimization-and-unit-economics.md` with the optimization levers table "Lever | Signal | Owner | Cadence | Action | KPI" containing at least five levers (license reclamation, purchased but unassigned licenses, limit right-sizing, auto-apply review, retirement of low-value or duplicate extensions, unit-cost improvement), cadence "monthly or quarterly", and each KPI cell being `COS-L` or `COS-O` (FR-018, SC-004); the unit economics table "Metric | Formula (in words) | Inputs | Data sources | Includes external costs" covering cost per active licensed user, credits per successful task, cost per business outcome, and total cost per extension including external hosting, API, connector, and support costs, with how to treat bundles (FR-019); the quarterly optimization review; how to produce each cost gate evidence item, linking to `../10-roadmap-maturity/index.md` without restating gate criteria (FR-020); generic diagram `D-03-15` (optimization cycle) (depends on T031)
- [X] T033 [US5] Create the product-specific diagram `docs/03-licensing-and-cost/diagrams/optimization-levers.drawio.svg` (`D-03-16`; boundaries: Microsoft 365 admin center (usage report, cost management, Microsoft Agent 365 inventory with its official icon), Microsoft Entra ID (groups), Azure (external extension costs); numbered steps mapping signals to levers and actions) and embed it in `docs/03-licensing-and-cost/optimization-and-unit-economics.md` (depends on T005, T032)
- [X] T034 [US5] Update `docs/12-appendix/diagram-index.md` (`D-03-15`, `D-03-16`), `docs/12-appendix/source-register.md`, and `docs/12-appendix/traceability.md` for US5, changing only products and sections (depends on T031–T033)
- [X] T035 [US5] Run `pwsh -File tools/validate-docs.ps1`, fix failures in the US5 page and section 09, and confirm every lever maps to `COS-L` or `COS-O`

**Checkpoint**: US1–US5 work independently

---

## Phase 8: User Story 6 - Govern cost across the maturity path and keep terms current (Priority: P3)

**Goal**: Cost evidence at every stage gate and a revalidation routine for licensing terms.

**Independent Test**: List the cost and licensing evidence per stage gate and the items to revalidate before each design authority (spec US6).

- [X] T036 [US6] In the stage table of `docs/10-roadmap-maturity/index.md` (a placeholder section; no new column or table), append a short clause "Cost evidence: …" (about 3–8 words) to the Exit criteria cell of every stage (for example Foundation: persona entitlement plan and cost owners named; Controlled pilot: pilot spending policy with alerts and forecast; Production: monthly showback running and reclamation active; Scale: unit cost per successful task tracked and optimization review held; Agentic enterprise: total cost per extension reviewed); trim equivalent words in the page prose so it stays within 900 words (FR-020, SC-005)
- [X] T037 [US6] Add licensing and cost items to `docs/12-appendix/revalidation-checklist.md`: license options and prerequisites, services billed in Copilot Credits, minimum per-user limit, funding options, pay-as-you-go services, report availability, Microsoft Agent 365 licensing, official icon availability for Copilot and Cowork (FR-022)
- [X] T038 [US6] Run `pwsh -File tools/validate-docs.ps1`, fix failures in sections 10 and 12, and confirm the US6 independent test

**Checkpoint**: All user stories complete

---

## Phase 9: Section Overview and Cross-Cutting Updates

**Purpose**: Rewrite the overview, replace the old diagrams, and update shared navigation

- [X] T039 Rewrite `docs/03-licensing-and-cost/index.md` completely as the section overview per `contracts/section-subpage.md`: summary, the two cost models (per-user licenses and usage-based Copilot Credits plus the separate Copilot Chat pay-as-you-go path), a reading path table linking all seven pages with the question each answers (SC-009), key recommendations, Known limitations including the caveat that government and sovereign clouds may differ (commercial cloud assumed), and resolution of the section 03 deferred entries for price points (unit-based models, link to official pricing), purchase models (point to `./purchasing-and-bundles.md`), discount programs (out of scope: agreement-specific and not public per FR-024; confirm with the commercial agreement; no new deferred entry), and forecasting (credit-budgeting page) (FR-002, SC-008); new generic diagram `D-03-01` (licensing and cost operating model) replacing the old one
- [X] T040 Replace the product-specific overview diagram with a new reference-style `docs/03-licensing-and-cost/diagrams/licensing-cost-overview.drawio.svg` (`D-03-02`; boundaries: Microsoft 365 tenant, Microsoft 365 admin center (licenses, cost management, pay-as-you-go), Azure subscription, finance and cost owners; numbered steps across license, credit, tracking, and optimization), embed it in `docs/03-licensing-and-cost/index.md`, and delete the old `docs/03-licensing-and-cost/diagrams/entitlement-and-cost.drawio.svg` (depends on T005, T039)
- [X] T041 Update `docs/12-appendix/diagram-index.md` (new titles and source paths for `D-03-01` and `D-03-02`), `docs/12-appendix/source-register.md` (`Used in`), and `docs/12-appendix/decision-log.md` (any discrepancy found between earlier section 03 statements and current Microsoft Learn) (depends on T039, T040)
- [X] T042 Update `docs/contributing.md` (topic lookup rows for license planning, purchasing and bundles, credit forecasting, spending policies, showback, and optimization; remove or re-point the resolved follow-up rows "03 | Price points, discount programs, and purchase models for credits", "03 | Cost forecasting model and per-persona budgets", and "09 | Unit economics model for Copilot Credits") and, if the purpose text changed, the section 03 row in `docs/README.md` (depends on T031, T039)

---

## Phase 10: Polish & Validation

- [X] T043 Run `pwsh -File tools/validate-docs.ps1` across all docs and fix remaining failures and warnings; confirm `git ls-files docs/assets` prints nothing; read each section 03 page and confirm every licensing or billing statement carries an `[S-nnn]` citation and every preview, limited, or changing item has a status and date (SC-006)
- [X] T044 Render all section 03 Mermaid diagrams with Mermaid and all section 03 `.drawio.svg` files; check that numbered markers match each Steps list, labels do not overlap, diagrams read in grayscale, only official icons are used, and no Copilot Studio icon appears (SC-010)
- [X] T045 Spot-check five licensing or billing claims against Microsoft Learn and record claim, source id, and outcome for the PR description (SC-006)
- [X] T046 Run the reader tests in `specs/002-licensing-cost-management/quickstart.md` (SC-001, SC-002, SC-003, SC-009) and record the results for the PR description
- [X] T047 Commit with Conventional Commit messages, push the branch, and open a pull request titled `docs(licensing): add licensing and cost management guidance` with the constitution compliance check, spot-check results, and reader test results

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: none
- **Foundational (Phase 2)**: depends on Setup; blocks all stories (validator, helper, roles, sources, decisions)
- **User Stories (Phases 3–8)**: depend on Foundational; pages are separate files and can be written in parallel, but shared files (`docs/12-appendix/*`, sections 04, 09, 10) are edited one task at a time
- **Overview (Phase 9)**: depends on all story pages existing (the reading path links them)
- **Polish (Phase 10)**: depends on all previous phases

### User Story Dependencies

- **US1, US2 (P1)**: independent after Foundational
- **US3 (P2)**: independent, except T025, which also links from the US1 lifecycle page (needs T014); adds one line to section 04
- **US4 (P2)**: independent
- **US5 (P2)**: extends COS-L and COS-O in section 09 first (T031) so levers can reference them
- **US6 (P3)**: edits section 10; best after US5 so evidence items match the levers and KPIs

### Parallel Opportunities

- Page tasks T010, T012, T014, T018, T022, T027 touch different files and can run together after Phase 2
- Product-specific diagrams for different pages can be generated in parallel once their pages exist

## Parallel Example: After Phase 2

```text
Task: "Create docs/03-licensing-and-cost/entitlements-and-license-planning.md ..."
Task: "Create docs/03-licensing-and-cost/purchasing-and-bundles.md ..."
Task: "Create docs/03-licensing-and-cost/license-lifecycle.md ..."
Task: "Create docs/03-licensing-and-cost/credit-budgeting-and-forecasting.md ..."
Task: "Create docs/03-licensing-and-cost/spending-policy-patterns.md ..."
Task: "Create docs/03-licensing-and-cost/usage-tracking-and-showback.md ..."
```

## Implementation Strategy

### MVP (User Story 1)

1. Phases 1 and 2
2. Phase 3 (license planning, purchasing and bundles, lifecycle)
3. Validate and review

### Incremental Delivery

1. US1 → US2 (P1 stories: licenses and credits)
2. US3 → US4 → US5 (controls, tracking, optimization)
3. US6 (gate evidence, revalidation)
4. Overview rewrite and polish, then PR

### Notes

- Never commit icon sets, prices, or agreement details
- Commit after each phase with `type(scope): description`

## Phase 11: Convergence

- [X] T048 Re-verify on Microsoft Learn the current status of Copilot Managed Runtime (preview per S-006) and Code (Frontier or generally available) and label each with status and verification date wherever the Copilot Credit services are listed in `docs/03-licensing-and-cost/index.md` and `docs/03-licensing-and-cost/credit-budgeting-and-forecasting.md`, updating the source register if a new source is needed per SC-006 (partial)
- [X] T049 Rewrite the **Legend** of each product-specific diagram in `docs/03-licensing-and-cost/` (entitlements-and-license-planning, purchasing-and-bundles, license-lifecycle, credit-budgeting-and-forecasting, spending-policy-patterns, usage-tracking-and-showback, optimization-and-unit-economics) so it lists only the icon sets and icon gaps actually shown in that diagram (drop the Power Platform/Microsoft Agent 365 set and S-073 where the Agent 365 icon is not used, and drop products such as Microsoft Purview that the diagram does not show) per Constitution II and contracts/reference-diagram.md (partial)
## Phase 12: Convergence

- [X] T050 Correct the Microsoft Agent 365 licensing sentence in `docs/02-target-architecture/index.md` (recommendation 3, "Agent 365 is licensed separately per user") so it matches the verified section 03 and section 04 statements (per user, stand-alone or included with Microsoft 365 E7; baseline registry features included with Microsoft 365 plans [S-081], [S-069]) and link it to `../03-licensing-and-cost/purchasing-and-bundles.md`; keep the page within 900 words and add the correction to DR-049 in `docs/12-appendix/decision-log.md` per FR-022 and Constitution III (partial)