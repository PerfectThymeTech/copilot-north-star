# Tasks: North Star Documentation Foundation

**Input**: Design documents from `/specs/001-north-star-docs-foundation/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. Quality is enforced by the structural validator `tools/validate-docs.ps1` (built in Phase 2) and the maintainer review in [quickstart.md](./quickstart.md).

**Organization**: Tasks are grouped by user story so each story's sections can be written, validated, and delivered independently. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: User story the task belongs to (US1–US7)
- Every task names exact file paths

## Authoring rules that apply to every content task

- Follow [contracts/section-page.md](./contracts/section-page.md): front matter (`audience` values from the glossary's role list); headings in the required order; `Summary` no more than 150 words; 3 to 7 concise numbered `Recommendations` focused on the core action, with a one-sentence inline note on assumptions, trade-offs, alternatives, or cost only where material; at least one `Deferred: <topic> (deepen in <section or page>)` entry; at least one related-section link; about 400–900 words excluding diagrams and references.
- Every content section (01–11) has one generic and one product-specific diagram per [contracts/diagram.md](./contracts/diagram.md): id `D-<section number>-<nn>` (`00` for the entry page), tier, legend, caption, description, and sources. Generic diagrams are inline Mermaid; product-specific diagrams are `.drawio.svg` files that embed unmodified official Microsoft icons and never reference `docs/assets/icons/`.
- Components named in diagrams use glossary names and get a row in `docs/12-appendix/traceability.md` ([contracts/traceability.md](./contracts/traceability.md)).
- Verify every product claim against current Microsoft Learn pages (commercial cloud assumed), cite it with `[S-nnn]`, and label preview, limited, or regional items with status and verification date (FR-019).
- Use the researcher's draft (`docs/reference/*.pdf`, source `S-001`) as input only; record any divergence from official sources as a decision record in `docs/12-appendix/decision-log.md` (FR-020).
- Use "declarative agent" as the canonical agent-type term. Copilot Studio appears only in scope statements, or as a short factual note in the glossary, decision log, or source register (FR-021). No secrets, tenant identifiers, customer data, or non-public information (FR-023).
- Official icon sets are never committed (FR-025).
- Shared files (`source-register.md`, `diagram-index.md`, `glossary.md`, `decision-log.md`, `traceability.md`) are edited by one task at a time; story tasks that update them are not marked `[P]`.

---

## Phase 0: Prerequisite (constitution amendment)

**Purpose**: Deliver the constitution v1.2.0 amendment through its own pull request, as the constitution's Governance section requires, before the docs work starts

- [X] T000 Deliver the constitution v1.2.0 amendment (concise recommendations, Principle V) on its own branch and pull request, separate from this feature: commit `.specify/memory/constitution.md` with `docs(constitution): relax recommendation rule (v1.2.0)`, and put in the PR description a Sync Impact Report (version change 1.1.0 → 1.2.0, modified principle V, no sections added or removed), the rationale (keep recommendations focused; notes only where material), and the migration impact (none for existing documents); obtain maintainer approval and merge before T001

---

## Phase 1: Setup

**Purpose**: Working branch, ignore rules, and local icon assets

- [X] T001 After T000 has merged, update `main` and create and switch to the feature branch `001-north-star-docs-foundation` from it (specs/ is currently untracked on `main` and carries over)
- [X] T002 Add `docs/assets/icons/*` to `.gitignore` (keep the existing `docs/reference/*` and `.specify` rules) and confirm with `git check-ignore -v` that `docs/assets/icons/x.svg` and `docs/reference/x.pdf` are ignored while `docs/README.md`, `docs/01-vision-and-scope/index.md`, `docs/01-vision-and-scope/diagrams/x.drawio.svg`, `docs/12-appendix/traceability.md`, `tools/validate-docs.ps1`, and `specs/001-north-star-docs-foundation/spec.md` are not
- [X] T003 Download the official icon sets locally into the ignored `docs/assets/icons/` (Microsoft 365 architecture icons and templates, Microsoft Entra architecture icons, Microsoft Purview reference-diagram icons, Azure architecture icons), confirming each set's current download location and usage terms on Microsoft Learn or the Microsoft-published page on the day of download, and import them into a local draw.io custom library (hediet.vscode-drawio) for authoring (icons embed into a diagram when used, so the diagram file is self-contained); do not commit any icon files (FR-025). Configure the draw.io extension to save uncompressed XML so `.drawio.svg` diffs stay readable (embedded icons increase file size, so embed only the icons a diagram uses). Icon source order: (1) an official downloadable set; (2) where none exists for a product (for example Microsoft Purview or newer Cowork capabilities), icons taken from Microsoft's published reference diagrams for that product, with the page URL and retrieval date recorded in the source register; (3) otherwise a labeled neutral shape, with the gap recorded in the source register and in the diagram legend

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The validator and the shared registers every section relies on

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T004 Create `tools/validate-docs.ps1` (PowerShell 7, no external dependencies) with parameters, a summary report that separates failures from warnings, exit code 0 on success and non-zero on failure, and the section-page checks from `specs/001-north-star-docs-foundation/contracts/section-page.md` for `docs/01-*` through `docs/11-*` `index.md` only: front matter keys (`title`, `section` equal to folder name, `status` of `foundation` or `deferred`, `audience` values present in the glossary's role list, `last-reviewed` as `YYYY-MM-DD`), required headings in order, a `Deferred:` entry that names where the detail would be added, and a related-section link; add warnings (not failures) for a Summary over 150 words, a page outside about 400–900 words, and duplicate headings or duplicated topic text across pages
- [X] T005 Extend `tools/validate-docs.ps1` with the diagram checks from `specs/001-north-star-docs-foundation/contracts/diagram.md`: each diagram block has Tier, Legend, Caption, Description, and Sources; referenced `.drawio.svg` files exist, contain draw.io content metadata stored as uncompressed XML, and do not reference `docs/assets/icons/`; sections 01–11 each contain both `generic` and `product-specific` diagrams; `docs/README.md` contains a generic `D-00-nn` diagram; every diagram id appears exactly once in `docs/12-appendix/diagram-index.md` (reused diagrams are linked, not re-indexed)
- [X] T006 Extend `tools/validate-docs.ps1` with link, source, and register checks: all relative Markdown links resolve; every `[S-nnn]` cited in a page exists in `docs/12-appendix/source-register.md`; the register table parses with unique ids, valid `YYYY-MM-DD` dates, and statuses from `verified`, `preview`, `limited`, `unverified`, `draft-only`; the decision log parses per `specs/001-north-star-docs-foundation/contracts/decision-record.md`; `docs/12-appendix/traceability.md` parses per `specs/001-north-star-docs-foundation/contracts/traceability.md` with component names unique and present in the glossary; `docs/12-appendix/exception-template.md` contains owner, rationale, and expiry fields; add light checks (file exists, title heading, resolving links) for `docs/README.md`, `docs/contributing.md`, and every `docs/12-appendix/*.md`
- [X] T007 Extend `tools/validate-docs.ps1` with content-safety checks: fail on GUID-like tenant identifiers and common secret patterns in `docs/**` (excluding ignored paths); fail if any file under `docs/assets/` or `docs/reference/` is tracked by Git (`git ls-files`); list every "Copilot Studio" occurrence outside the allowed locations (scope statements; short factual notes in the glossary, decision log, and source register) for manual review; print a final pass/fail summary
- [X] T008 [P] Create `docs/12-appendix/source-register.md` per `specs/001-north-star-docs-foundation/contracts/source-register.md` with the columns Id, Title, URL, Retrieved, Status, Used in, Notes, and seed rows: `S-001` the researcher's draft (`draft-only`); `S-002` Microsoft 365 architecture icons and templates; `S-003` Microsoft Entra architecture icons; `S-004` Microsoft Purview reference architecture diagrams and icons; `S-005` Azure architecture icons — each icon-set row with the Microsoft Learn or Microsoft-published URL confirmed in T003, the retrieval date, and in Notes the usage terms (no cropping, rotating, recoloring, or distortion) and that the files are kept locally and never committed
- [X] T009 [P] Create `docs/12-appendix/glossary.md` seeded with official product names (Microsoft 365 Copilot, Copilot Chat, Cowork, skill, plugin, connector, no-code agent, declarative agent, custom-engine agent, Microsoft Agent 365, Microsoft Entra, Microsoft Purview, Microsoft Graph, Work IQ), the shared architecture component names used across layers, and a canonical role list (platform owner, security and compliance reviewer, business owner, maker/developer, operations and support, adoption champion, AI council, program lead, enterprise architect), each with definition, source id, preferred name, and deprecated synonyms; note that Copilot Studio is out of scope
- [X] T010 [P] Create `docs/12-appendix/decision-log.md` per `specs/001-north-star-docs-foundation/contracts/decision-record.md` with `DR-001` (inline Mermaid for generic diagrams, accepted, research R3), `DR-002` (`.drawio.svg` for product-specific diagrams, accepted, research R4), `DR-003` (Copilot Studio excluded from the design basis and draft Copilot Studio content removed or reframed, accepted), `DR-004` (researcher's draft used as input only, accepted), `DR-005` (official icon sets kept local and gitignored, embedded only in diagrams, accepted, research R5), and `DR-006` (concise recommendations with inline notes, constitution v1.2.0, accepted, research R12)
- [X] T011 [P] Create `docs/12-appendix/diagram-index.md` with a table of Diagram id, Title, Tier, Section, Source path or `inline`, and an empty body ready for entries
- [X] T012 [P] Create `docs/12-appendix/traceability.md` per `specs/001-north-star-docs-foundation/contracts/traceability.md` with the table header (Component, Capability, Realizing product, Sections, Requirements) and an introduction explaining the Principle III rule
- [X] T013 [P] Create `docs/12-appendix/exception-template.md` per `specs/001-north-star-docs-foundation/contracts/exception-record.md` with the template, rules, and guidance that every exception has an owner, a rationale, and an expiry, and that real exceptions are not stored in the docs
- [X] T014 Run `pwsh -File tools/validate-docs.ps1` and confirm the script executes and reports the expected missing-section failures (not script errors); fix any script defects

**Checkpoint**: Validator runs; registers exist; icons are local and ignored — story work can begin

---

## Phase 3: User Story 1 - Navigate the North Star at a glance (Priority: P1) 🎯 MVP

**Goal**: A single entry point states the vision and scope, indexes every section, and shows generic and product-specific overview diagrams; sections 01 and 02 give the vision and layered architecture.

**Independent Test**: In a maintainer walkthrough as a first-time reader, state the scope, name the main sections, and open any section from `docs/README.md` within 10 minutes (SC-002).

### Implementation for User Story 1

- [X] T015 [P] [US1] Create `docs/01-vision-and-scope/index.md` covering the North Star vision, in-scope (Microsoft 365 Copilot and Cowork) and out-of-scope (Copilot Studio, scope statement only) boundaries, guiding principles from the constitution, audiences and roles (from the glossary), the cloud assumption (commercial cloud, caveats for others), and a map of the six requested topics to sections; include generic Mermaid diagram `D-01-01` (North Star pillars and scope boundary) per FR-001, FR-002, FR-021
- [X] T016 [P] [US1] Create `docs/02-target-architecture/index.md` presenting the five layered views (context and capabilities, logical, product-specific solution, data/identity/security flows, operations/governance/adoption) with component names identical across layers and matching `docs/12-appendix/glossary.md`, and linking to `docs/12-appendix/traceability.md`; include generic Mermaid diagrams `D-02-01` (capability context) and `D-02-02` (logical architecture with experience, extensibility, data/action, and control planes) per FR-006
- [X] T017 [US1] Create the product-specific diagram `docs/01-vision-and-scope/diagrams/north-star-scope.drawio.svg` (id `D-01-02`) with embedded official icons and embed it in `docs/01-vision-and-scope/index.md` with the diagram block (depends on T015)
- [X] T018 [US1] Create the product-specific solution diagram `docs/02-target-architecture/diagrams/solution-overview.drawio.svg` (id `D-02-03`) with embedded official icons and embed it in `docs/02-target-architecture/index.md` with the diagram block (depends on T016)
- [X] T019 [US1] Create `docs/README.md` as the entry point with vision, scope, intended audiences, reading order, a table linking to all twelve sections with purpose and status (`foundation` or `deferred`), a generic overview diagram `D-00-01` (Mermaid), and a link to product-specific diagram `D-02-03` using its original id (depends on T015, T016, T018)
- [X] T020 [US1] Update the root `README.md` to link to `docs/README.md` and state the scope in one sentence
- [X] T021 [US1] Update the shared registers for sections 01, 02, and the entry page: `docs/12-appendix/source-register.md` (Microsoft Learn sources with retrieval dates, status, and `Used in`), `docs/12-appendix/diagram-index.md` (`D-00-01`, `D-01-01`, `D-01-02`, `D-02-01`–`D-02-03`), `docs/12-appendix/glossary.md` (new component names), and `docs/12-appendix/traceability.md` (one row per component shown in these diagrams) (depends on T015–T019)
- [X] T022 [US1] Run `pwsh -File tools/validate-docs.ps1`, fix failures in sections 01 and 02 and the entry page, then perform the maintainer walkthrough from `specs/001-north-star-docs-foundation/quickstart.md` step 2 and record the outcome for the PR description (SC-002)

**Checkpoint**: User Story 1 is complete and independently reviewable — MVP

---

## Phase 4: User Story 2 - Governance, security, and compliance baseline (Priority: P1)

**Goal**: Licensing and cost controls, governance and operating model, and security, compliance and responsible AI baselines are documented with controls, roles, and exit criteria for the foundation stage.

**Independent Test**: Using sections 03–05 alone, list the mandatory controls, accountable roles, and foundation-stage exit criteria.

### Implementation for User Story 2

- [X] T023 [P] [US2] Create `docs/03-licensing-and-cost/index.md` covering entitlement models for Microsoft 365 Copilot and Cowork, cost controls and budgeting, showback, unit-cost thinking, and an instruction to validate commercial terms against Product Terms (FR-009); include generic Mermaid diagram `D-03-01` (entitlement and cost control flow)
- [X] T024 [P] [US2] Create `docs/04-governance-operating-model/index.md` covering decision rights, four policy layers, roles (from the glossary) and a responsibility allocation (decision, does, consulted, informed), separation of duties, inventory, exceptions (linking to `docs/12-appendix/exception-template.md` and stating that every exception has an owner, a rationale, and an expiry), lifecycle, and Microsoft Agent 365 as a required control-plane component with availability and licensing status labeled and dated (FR-007); include generic Mermaid diagram `D-04-01` (governance layers and decision flow)
- [X] T025 [P] [US2] Create `docs/05-security-compliance-responsible-ai/index.md` covering identity and access, data classification and protection, oversharing remediation, audit and retention, regulatory and data-residency considerations, responsible AI responsibilities, and Cowork-specific considerations with a "Known limitations" block for any support gaps (FR-008); include generic Mermaid diagram `D-05-01` (data protection and identity flow)
- [X] T026 [US2] Create the product-specific diagram `docs/03-licensing-and-cost/diagrams/entitlement-and-cost.drawio.svg` (id `D-03-02`) with embedded official icons and embed it in `docs/03-licensing-and-cost/index.md` (depends on T023)
- [X] T027 [US2] Create the product-specific diagram `docs/04-governance-operating-model/diagrams/control-plane.drawio.svg` (id `D-04-02`; Microsoft 365 admin center, Agent 365, Entra, Purview, cost controls) with embedded official icons and embed it in `docs/04-governance-operating-model/index.md` (depends on T024)
- [X] T028 [US2] Create the product-specific diagram `docs/05-security-compliance-responsible-ai/diagrams/protection-flow.drawio.svg` (id `D-05-02`; Entra, Purview sensitivity labels and DLP, audit, Copilot and Cowork) with embedded official icons and embed it in `docs/05-security-compliance-responsible-ai/index.md` (depends on T025)
- [X] T029 [US2] In `docs/12-appendix/decision-log.md`, verify the draft's licensing terminology (for example "add-on" versus Basic/Premium naming), Cowork billing, and Purview support-matrix claims against Microsoft Learn and record each divergence as a decision record with the draft statement, verified statement, and resolution (FR-020, SC-008)
- [X] T030 [US2] Update the shared registers for sections 03–05: `docs/12-appendix/source-register.md`, `docs/12-appendix/diagram-index.md` (`D-03-01`, `D-03-02`, `D-04-01`, `D-04-02`, `D-05-01`, `D-05-02`), `docs/12-appendix/glossary.md`, and `docs/12-appendix/traceability.md` (depends on T023–T029)
- [X] T031 [US2] Run `pwsh -File tools/validate-docs.ps1`, fix failures in sections 03–05, and confirm that the mandatory controls, accountable roles, and foundation exit criteria can be derived from sections 03–05 alone (maintainer check using the security perspective in the quickstart checklist)

**Checkpoint**: User Stories 1 and 2 both work independently

---

## Phase 5: User Story 3 - Scale extensibility with agents and Cowork skills (Priority: P2)

**Goal**: Guidance to choose among built-in capability, skill, plugin/connector, no-code agent, declarative agent, and custom-engine agent, with a repeatable lifecycle from intake to retirement.

**Independent Test**: Classify three sample business needs into the right extension type and walk each through the lifecycle stages.

### Implementation for User Story 3

- [X] T032 [P] [US3] Create `docs/06-extensibility/index.md` covering the Extension Type decision guidance, the lifecycle (intake, triage, design, build, evaluate, certify, deploy, operate, recertify or retire) with required evidence per stage, certification tiers (personal, departmental, enterprise or high-impact), reuse and catalog practices, recertification triggers, and Known limitations for preview or limited Cowork plugin and skill features with status and dates; Copilot Studio is stated as out of scope; include generic Mermaid diagrams `D-06-01` (extension type decision tree) and `D-06-02` (lifecycle) per FR-010
- [X] T033 [US3] Create the product-specific diagram `docs/06-extensibility/diagrams/extension-landscape.drawio.svg` (id `D-06-03`; Cowork skills and plugins, connectors, no-code agents, declarative and custom-engine agents, Agent 365 inventory) with embedded official icons and embed it in `docs/06-extensibility/index.md` (depends on T032)
- [X] T034 [US3] Add three worked classification examples (sample business needs mapped to an extension type and lifecycle path) as a short subsection in `docs/06-extensibility/index.md`, marking depth beyond the examples as `Deferred:` with where it would be added (depends on T032)
- [X] T035 [US3] Update the shared registers for section 06: `docs/12-appendix/source-register.md`, `docs/12-appendix/diagram-index.md` (`D-06-01`–`D-06-03`), `docs/12-appendix/glossary.md`, `docs/12-appendix/traceability.md`, and `docs/12-appendix/decision-log.md` (any draft divergences about plugin, skill, or agent packaging) (depends on T032–T034)
- [X] T036 [US3] Run `pwsh -File tools/validate-docs.ps1`, fix failures in section 06, and verify the independent test with the three worked examples

**Checkpoint**: User Story 3 is complete and independently reviewable

---

## Phase 6: User Story 4 - Drive adoption across teams and departments (Priority: P2)

**Goal**: Adoption and change plan plus integration guidance so a change lead can derive a first rollout plan for one department.

**Independent Test**: Derive audience, enablement activities, communication cadence, support path, and feedback mechanism for one department from sections 07 and 08 alone.

### Implementation for User Story 4

- [X] T037 [P] [US4] Create `docs/07-adoption-change/index.md` covering personas, use-case enablement, champions, training and support, communication planning, feedback loops, and a culture of continuous learning across multiple teams and departments (FR-011); include generic Mermaid diagram `D-07-01` (adoption journey and feedback loop)
- [X] T038 [P] [US4] Create `docs/08-integration-workflows/index.md` covering how Microsoft 365 Copilot and Cowork fit into existing tools and workflows and the readiness considerations (FR-012); include generic Mermaid diagram `D-08-01` (integration patterns)
- [X] T039 [US4] Create the product-specific diagram `docs/07-adoption-change/diagrams/adoption-enablers.drawio.svg` (id `D-07-02`; show at least one concrete Microsoft product flow, for example champion and community channels in Microsoft Teams, Microsoft 365 Copilot in the apps, and usage reporting back to the adoption team — verify product names against Microsoft Learn; a minimal diagram is acceptable) with embedded official icons and embed it in `docs/07-adoption-change/index.md` (depends on T037)
- [X] T040 [US4] Create the product-specific diagram `docs/08-integration-workflows/diagrams/integration-landscape.drawio.svg` (id `D-08-02`; Microsoft 365 apps, Microsoft Graph and Work IQ, connectors and external systems) with embedded official icons and embed it in `docs/08-integration-workflows/index.md` (depends on T038)
- [X] T041 [US4] Add a one-department rollout example (audience, enablement, communication cadence, support path, feedback mechanism) to `docs/07-adoption-change/index.md` (depends on T037)
- [X] T042 [US4] Update the shared registers for sections 07 and 08: `docs/12-appendix/source-register.md`, `docs/12-appendix/diagram-index.md` (`D-07-01`, `D-07-02`, `D-08-01`, `D-08-02`), `docs/12-appendix/glossary.md`, and `docs/12-appendix/traceability.md` (depends on T037–T041)
- [X] T043 [US4] Run `pwsh -File tools/validate-docs.ps1`, fix failures in sections 07 and 08, and confirm the rollout plan can be derived (maintainer check using the adoption perspective in the quickstart checklist)

**Checkpoint**: User Stories 1–4 each work independently

---

## Phase 7: User Story 5 - Measure impact with metrics and KPIs (Priority: P2)

**Goal**: A KPI framework with dimensions, leading and outcome indicators, data sources, coverage gaps, and review cadence.

**Independent Test**: Select KPIs for a pilot, identify where each is measured, and state the review cadence from section 09 alone.

### Implementation for User Story 5

- [X] T044 [P] [US5] Create `docs/09-measurement-kpis/index.md` defining the eight KPI dimensions (adoption, business value, quality, security and compliance, reliability, cost, reuse, governance), each KPI with dimension, type (`leading` or `outcome`), definition, data source, review cadence, and known coverage gap; state that no single report covers everything and name the combined sources; link maturity-stage exit criteria to KPIs (FR-013); include generic Mermaid diagram `D-09-01` (measurement framework and review cadence)
- [X] T045 [US5] Create the product-specific diagram `docs/09-measurement-kpis/diagrams/measurement-sources.drawio.svg` (id `D-09-02`; Microsoft 365 admin center reports, Copilot analytics, Purview, cost management) with embedded official icons and embed it in `docs/09-measurement-kpis/index.md` (depends on T044)
- [X] T046 [US5] Update the shared registers for section 09: `docs/12-appendix/source-register.md`, `docs/12-appendix/diagram-index.md` (`D-09-01`, `D-09-02`), `docs/12-appendix/glossary.md`, and `docs/12-appendix/traceability.md` (depends on T044, T045)
- [X] T047 [US5] Run `pwsh -File tools/validate-docs.ps1`, fix failures in section 09, and verify that a pilot KPI set can be selected with data source and cadence

**Checkpoint**: User Stories 1–5 each work independently

---

## Phase 8: User Story 6 - Roadmap and continuous evaluation (Priority: P3)

**Goal**: A staged maturity path with evidence-gated progression, a repeatable process for evaluating new features, and a revalidation checklist.

**Independent Test**: Place the organization on the maturity path, name the next stage's entry criteria, and describe how a new feature is evaluated and adopted.

### Implementation for User Story 6

- [X] T048 [P] [US6] Create `docs/10-roadmap-maturity/index.md` defining the Maturity Stage path (Foundation, Controlled pilot, Production, Scale, Agentic enterprise), each stage with objectives, mandatory controls, KPIs (linked to section 09), and explicit exit criteria; entry criteria equal the previous stage's exit criteria; progression is gated on evidence (FR-014); include generic Mermaid diagram `D-10-01` (stage gates)
- [X] T049 [P] [US6] Create `docs/11-continuous-evaluation/index.md` describing the repeatable process to monitor, assess, pilot, adopt, or decline new features, with owners and decision criteria (FR-015); include generic Mermaid diagram `D-11-01` (feature evaluation flow)
- [X] T050 [P] [US6] Create `docs/12-appendix/revalidation-checklist.md` listing the items to re-verify before each design authority: Product Terms and licensing guide, Cowork access and credit policy behavior, Purview Cowork support matrix, plugin manifest and tooling versions and authentication options, Agent 365 availability, preview-to-GA transitions, and regional or cloud limitations, plus the information-currency statement and the sources to re-check first (FR-016)
- [X] T051 [US6] Create the product-specific diagram `docs/10-roadmap-maturity/diagrams/maturity-controls.drawio.svg` (id `D-10-02`; show at least one concrete Microsoft product flow, for example the Microsoft controls introduced at each stage across Microsoft Entra, Microsoft Purview, and the Microsoft 365 admin center — verify product names against Microsoft Learn; a minimal diagram is acceptable) with embedded official icons and embed it in `docs/10-roadmap-maturity/index.md` (depends on T048)
- [X] T052 [US6] Create the product-specific diagram `docs/11-continuous-evaluation/diagrams/feature-intake.drawio.svg` (id `D-11-02`; show at least one concrete Microsoft product flow, for example release information and the Microsoft 365 admin center message center feeding the evaluation, pilot-ring, and adoption decision flow — verify product names against Microsoft Learn; a minimal diagram is acceptable) with embedded official icons and embed it in `docs/11-continuous-evaluation/index.md` (depends on T049)
- [X] T053 [US6] Update the shared registers for sections 10 and 11 and the revalidation checklist: `docs/12-appendix/source-register.md`, `docs/12-appendix/diagram-index.md` (`D-10-01`, `D-10-02`, `D-11-01`, `D-11-02`), `docs/12-appendix/glossary.md`, and `docs/12-appendix/traceability.md` (depends on T048–T052)
- [X] T054 [US6] Run `pwsh -File tools/validate-docs.ps1`, fix failures in sections 10, 11, and the revalidation checklist, and verify that the next-stage entry criteria can be stated and a sample new feature can be processed

**Checkpoint**: User Stories 1–6 each work independently

---

## Phase 9: User Story 7 - Extend the foundation in later specs (Priority: P3)

**Goal**: Contributor guidance so later specs add depth to a specific section without restructuring.

**Independent Test**: Place at least 9 of 10 sample topics in their home section within 5 minutes and know which conventions apply (SC-007).

### Implementation for User Story 7

- [X] T055 [US7] Create `docs/contributing.md` covering section ownership (one home per topic), a topic-to-home-section lookup table with at least ten sample topics, conventions (section contract, concise recommendations, diagram standards and icon rules including that icon sets are never committed, citations and status labels, terminology, glossary roles and components, traceability rows), how later specs extend a section (using `Deferred:` markers and adding pages inside the section folder), a consolidated list of follow-up topics derived from every section's `Deferred:` entries and grouped by section, the Conventional Commits rule `type(scope): description` with examples, the PR checklist against the five constitution principles, and how to run `tools/validate-docs.ps1` (FR-004, FR-005, FR-024)
- [X] T056 [US7] Link `docs/contributing.md` from `docs/README.md` and ensure every section's `Deferred detail` block names the section or page where each deferred topic would be added (touches `docs/README.md` and each `docs/NN-*/index.md`) (depends on T055)
- [X] T057 [US7] Run `pwsh -File tools/validate-docs.ps1`, then run the contributor test from `specs/001-north-star-docs-foundation/quickstart.md` step 2.4 with ten sample topics and record the result

**Checkpoint**: All user stories are complete

---

## Phase 10: Polish & Cross-Cutting Concerns

**Purpose**: Whole-set consistency and release readiness

- [X] T058 Run `pwsh -File tools/validate-docs.ps1` across all of `docs/` and fix any remaining failures; review warnings; confirm exit code 0
- [X] T059 Review every "Copilot Studio" occurrence listed by the validator and confirm each is a scope statement or a short factual note in the glossary, decision log, or source register (FR-021, SC-005)
- [X] T060 Confirm every product claim has a source id and status label, and spot-check five claims against Microsoft Learn (SC-004); confirm every draft-versus-official discrepancy is in `docs/12-appendix/decision-log.md` or `docs/12-appendix/source-register.md` (SC-008)
- [X] T061 Confirm component and role names are consistent across all layers and sections, every component in a diagram has a row in `docs/12-appendix/traceability.md` (constitution Principle III), and each of the six requested topics traces to a section and requirement (SC-006)
- [X] T062 Confirm diagrams are legible in grayscale, have alt text and descriptions, icons are unmodified official icons, each `.drawio.svg` opens without `docs/assets/icons/`, and `git ls-files docs/assets` prints nothing (constitution Principle II, SC-003, FR-025)
- [X] T063 Perform the single-maintainer sign-off using the per-role reviewer checklist in `specs/001-north-star-docs-foundation/quickstart.md`, confirm the consolidated follow-up topic list exists in `docs/contributing.md` (SC-009), and record the results for the PR description
- [X] T064 Run the full validation in `specs/001-north-star-docs-foundation/quickstart.md`, commit with Conventional Commit messages, and open the PR with a description that includes the principle compliance check and the maintainer sign-off

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: Depends on T000 (the constitution amendment merged); T003 needs network access to Microsoft Learn
- **Foundational (Phase 2)**: Depends on Setup — blocks all user stories
- **User Stories (Phases 3–9)**: Depend on Foundational; section pages for different stories are different files and can proceed in parallel, but shared register files (`source-register.md`, `diagram-index.md`, `glossary.md`, `decision-log.md`, `traceability.md`) are updated by one task at a time
- **Polish (Phase 10)**: Depends on all desired user stories

### User Story Dependencies

- **US1 (P1)**: After Foundational; no dependency on other stories
- **US2 (P1)**: After Foundational; uses US1 component names (glossary) but writes different files
- **US3 (P2)**: After Foundational; references the control plane from US2 via links only
- **US4 (P2)**: After Foundational; independent
- **US5 (P2)**: After Foundational; roadmap (US6) links to its KPIs
- **US6 (P3)**: After Foundational; links to KPIs in US5, so finish US5 first or link to the section and complete KPI references afterwards
- **US7 (P3)**: After Foundational; best after other stories so the topic lookup table and follow-up topic list are accurate

### Within Each User Story

- Section page → product-specific diagram embedded in the page → shared-register update → validator run
- Shared-register tasks run after the story's pages and diagrams exist

### Parallel Opportunities

- T008–T013 can run in parallel with each other and with T004–T007
- Section page tasks on different files across stories: T015, T016, T023, T024, T025, T032, T037, T038, T044, T048, T049, T050
- Product-specific diagrams in different section folders can be created in parallel once their pages exist

---

## Parallel Example: Foundational and User Story 2

```text
# Foundational registers together:
Task: "Create docs/12-appendix/source-register.md ..."
Task: "Create docs/12-appendix/glossary.md ..."
Task: "Create docs/12-appendix/decision-log.md ..."
Task: "Create docs/12-appendix/diagram-index.md ..."
Task: "Create docs/12-appendix/traceability.md ..."
Task: "Create docs/12-appendix/exception-template.md ..."

# User Story 2 pages together:
Task: "Create docs/03-licensing-and-cost/index.md ..."
Task: "Create docs/04-governance-operating-model/index.md ..."
Task: "Create docs/05-security-compliance-responsible-ai/index.md ..."
```

---

## Implementation Strategy

### MVP First (User Story 1 only)

1. Complete Phase 1 (Setup) and Phase 2 (Foundational)
2. Complete Phase 3 (User Story 1): entry page, vision and scope, target architecture
3. **Stop and validate**: validator passes for sections 01 and 02; the maintainer walkthrough passes (SC-002)
4. Open a PR for review if desired

### Incremental Delivery

1. Setup + Foundational → validator, registers, local icons ready
2. US1 → navigation and architecture (MVP)
3. US2 → governance, security, licensing and cost
4. US3 → extensibility; US4 → adoption and integration; US5 → KPIs
5. US6 → roadmap, evaluation, revalidation; US7 → contributor guide
6. Polish → whole-set review, PR

### Notes

- `[P]` tasks touch different files with no dependency on incomplete tasks
- The validator must pass for every completed story before its checkpoint
- Never commit secrets, tenant identifiers, non-public information, or icon sets
- Commit after each task or logical group using `type(scope): description`

---

## Phase 11: Convergence

- [X] T065 Trim each section page under `docs/01-vision-and-scope/` through `docs/11-continuous-evaluation/` (`index.md`) to about 900 words outside diagrams and references, starting with 06 (about 1,300), 09, 11, 04, 01, and 10, moving surplus detail into `Deferred:` entries; keep the Summary at 150 words or less per FR-003 and SC-001 (partial)
- [X] T066 Change the word-count warning in `tools/validate-docs.ps1` to warn outside 400–900 words, matching `specs/001-north-star-docs-foundation/contracts/section-page.md`, and re-run it so any remaining overage is visible per plan: validator (partial)
- [X] T067 Render all 14 inline Mermaid diagrams (in `docs/README.md` and sections 01–11 `index.md`) with a Mermaid renderer and fix any syntax or layout errors per Constitution II (partial)
- [X] T068 Review all 11 `.drawio.svg` diagrams under `docs/*/diagrams/` rendered, fix overlapping edge labels and crossing arrows (for example `docs/06-extensibility/diagrams/extension-landscape.drawio.svg` and `docs/04-governance-operating-model/diagrams/control-plane.drawio.svg`) by re-laying out in draw.io, and confirm each is understandable in grayscale per FR-017, T062, and Constitution II (partial)
- [X] T069 Spot-check five product claims across sections 03–06 against current Microsoft Learn pages and record the result (claim, source id, outcome) in the PR #3 description per SC-004 and T060 (partial)
- [X] T070 Merge the 16 groups of duplicate source rows in `docs/12-appendix/source-register.md` (same URL under several ids, for example S-020, S-060, and S-161) into one id each and update every `[S-nnn]` citation in `docs/**` and the cross-references in `docs/12-appendix/decision-log.md`, per the source-register contract (partial)
- [X] T071 Extend `tools/validate-docs.ps1` with the missing contract checks: traceability section and requirement ids exist, decision-log `Affects` ids exist, every source-register row is cited or is `draft-only` or an icon set, and a warning when a diagram component label is absent from `docs/12-appendix/traceability.md`, per contracts/traceability.md, decision-record.md, source-register.md, and diagram.md (partial)
- [X] T072 Condense the Capability and Realizing product cells in `docs/12-appendix/traceability.md` so each component has one concise capability and one product list with `[S-nnn]`, per contracts/traceability.md (partial)
- [X] T073 Review and remove DR-010 (diagram helper bug) from `docs/12-appendix/decision-log.md`, since the helper is not part of the repository and the entry is not a product or design decision (unrequested)

---

## Phase 12: Convergence

- [X] T074 Re-route edges in `docs/07-adoption-change/diagrams/adoption-enablers.drawio.svg` (D-07-02) and `docs/08-integration-workflows/diagrams/integration-landscape.drawio.svg` (D-08-02) so no two edges share a vertical segment, then re-check `docs/06-extensibility/diagrams/extension-landscape.drawio.svg` (D-06-03) and view the three unviewed diagrams (`north-star-scope`, `entitlement-and-cost`, `feature-intake`), keeping labels, titles, descriptions, and diagram ids unchanged per FR-017 and Constitution II (partial)
- [X] T075 Remove the duplicate loose `Deferred:` line at line 70 of `docs/06-extensibility/index.md` (outside `## Deferred detail`) and keep the entry in `## Deferred detail` per FR-004 (unrequested)
