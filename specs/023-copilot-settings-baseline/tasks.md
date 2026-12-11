# Tasks: Copilot Settings Baseline

**Input**: Design documents from `specs/023-copilot-settings-baseline/` ([plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md))

**Tests**: The validator checks R1 to R7 are written first and must fail without the content (constitution D3, [contracts/validator-register-checks.md](./contracts/validator-register-checks.md)). Review checks are in [quickstart.md](./quickstart.md).

**Page**: `docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md` (called "the page" below). Each register row is written whole, in both tables, in one task ([contracts/register-page.md](./contracts/register-page.md)).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: The user story the task serves (US1, US2, US3)

## Phase 1: Setup

**Purpose**: Confirm the row list and prepare local icons.

- [X] T001 Re-check the full entry list on [S-486] (all four categories, View all, and the Copilot app experience controls) against the rows in `specs/023-copilot-settings-baseline/contracts/register-page.md`; add any missing entry with its treatment, and correct categories, recording each addition in `specs/023-copilot-settings-baseline/research.md` R2; for each row whose role is Global Administrator (self-service purchases, diagnostics logs, Search), look for a narrower documented role (for example Billing Administrator for purchases) and record the result for data-model.md Setting row.Role in research R3
- [X] T002 [P] Download the official icons D-05-22 needs into the ignored folder `docs/assets/icons/` (icon register rows for the Microsoft 365 admin center, Microsoft Teams, Microsoft Edge, Microsoft Purview, Microsoft Intune, Power Platform, and Fluent UI System Icons [S-559] for services without a product icon), per research R7

---

## Phase 2: Foundational (blocking)

**Purpose**: Checks and records every story relies on.

- [X] T003 Add the block `# ---------- Copilot settings register (specs/023-copilot-settings-baseline) ----------` with checks R1 to R7 to `tools/validate-docs.ps1` per `specs/023-copilot-settings-baseline/contracts/validator-register-checks.md`, enforcing the allowed values of data-model.md Value class and data-model.md Setting row.Approver, and the stage cell rules of data-model.md Setting row.Foundation, Setting row.Controlled pilot, Setting row.Production, Setting row.Scale; run `pwsh -File tools/validate-docs.ps1` and confirm it fails with `Copilot settings register R1:` before the page exists
- [X] T004 [P] Add S-575 to S-586 from research R5 to `docs/12-appendix/source-register.md` (title, URL, 2026-12-11, status, citing sections), re-verify [S-486] and update its note to cover the Copilot actions and Other settings lists, and refresh the verification dates of [S-157], [S-162], [S-223], [S-230], [S-493], and [S-573]
- [X] T005 [P] Add DR-144 – Copilot settings register to `docs/12-appendix/decision-log.md` (home page, value classes including Off (decided), the data-model.md Coverage test, the "not stated on Learn" rule from research R1, the approver split extending the control baseline rule, and the Admin agent's deliberate change from Microsoft's default), with `Affects` naming the page and control baseline

**Checkpoint**: The validator fails only on R1 (page missing); sources and the decision record exist.

---

## Phase 3: User Story 1 - Configure a new tenant from one register (Priority: P1) 🎯 MVP

**Goal**: A platform owner configures every Copilot > Settings entry from one page.

**Independent Test**: For each value row, a reader names the path, role, and single Foundation value without opening another North Star page (SC-005).

- [X] T006 [US1] Create the page with front matter and headings per `specs/023-copilot-settings-baseline/contracts/register-page.md` (section subpage contract, `diagram-style: reference`, `length-justification`), Summary, Purpose and audience, and the subsection `Copilot settings register: rules` (stage reading, data-model.md Value class definitions, the research R1 rule for data-model.md Setting row.Microsoft default, the fixed texts for data-model.md Setting row.Approver and Setting row.Deviate when on Fixed by Microsoft and Linked elsewhere rows, and the data-model.md Coverage test), plus the two empty-headed tables with the exact columns
- [X] T007 [US1] Add the User access rows (Copilot Frontier, Microsoft Copilot self-service purchases, Pin Microsoft Copilot Chat, Pin Microsoft Copilot to the Windows taskbar, Microsoft Copilot in admin centers, Copilot in Bing, Edge, and Windows, Copilot in Edge, Copilot pay-as-you-go billing, Access to usage-based billing experiences) to both tables on the page, filling every field of data-model.md Setting row (Setting, Category, Path or policy, Scope, Microsoft default, Foundation, Controlled pilot, Production, Scale, Class, Role, License, Status, Sources, Why, Trade-off, Deviate when, Approver, Verify, Roll back) from research R2 and R3; the Admin agent row states the deliberate change from Microsoft's default (FR-009), and self-service purchases uses data-model.md Value class Off (decided)
- [X] T008 [US1] Add the Data access rows (Agents, both AI provider rows, Web search for Microsoft Copilot and Copilot Chat, Azure DevOps data in Microsoft 365 Copilot, People Skills in Microsoft Copilot, Recommendations for Microsoft Copilot licensing, Data security and compliance) to both tables on the page, filling every field of data-model.md Setting row; linked rows link to the control baseline default settings or the owning issue without restating a value, and use data-model.md Setting row.Path or policy for the added Cloud Policy path, scope, and role (FR-006, FR-007); People Skills uses data-model.md Value class Off until evaluated and stays Off at every stage until the section 09 privacy review approves a deviation
- [X] T009 [US1] Add the Copilot actions and Other settings rows (Copilot image generation, Screen and camera sharing, Advanced package uploads, Copilot custom dictionary, Copilot diagnostics logs, Copilot in Teams meetings, Copilot in Power Platform and Dynamics 365, Microsoft Security Copilot) to both tables on the page, filling every field of data-model.md Setting row; out-of-scope rows say "Out of scope:" with a link; Copilot diagnostics logs uses data-model.md Value class Off (decided), and Screen and camera sharing names the data-model.md Coverage test (inside the section 11 evaluation) in Setting row.Verify
- [X] T010 [US1] Add the Copilot app rows (Search, Create (brand kit), Copilot key, Create and view Copilot Pages and Copilot Notebooks, Enable code previews for AI-generated content in Microsoft Copilot Chat and Copilot Pages) to both tables on the page, filling every field of data-model.md Setting row, with the Purview coverage and storage facts from research R2; the Pages and Notebooks and code previews rows name the data-model.md Coverage test (Foundation) in Setting row.Verify
- [X] T011 [US1] Add D-05-21 (generic, Mermaid) under Diagrams on the page per `specs/023-copilot-settings-baseline/contracts/diagrams.md`, with node shapes and text tags for data-model.md Value class, legend, caption, description, and sources
- [X] T012 [US1] Create `docs/05-security-compliance-responsible-ai/diagrams/copilot-settings-baseline.drawio.svg` (D-05-22, uncompressed XML, icons from T002) per `specs/023-copilot-settings-baseline/contracts/diagrams.md`, add any new rows to `docs/12-appendix/icon-register.md` first, and embed it on the page with alt text, Steps, legend, caption, description, and sources
- [X] T013 [P] [US1] Add D-05-21 and D-05-22 to `docs/12-appendix/diagram-index.md`
- [X] T014 [US1] Write Recommendations, Security, governance, and measurement implications, Known limitations and status (defaults not stated on Learn, Vision and code preview coverage not stated, the Pages storage difference), Deferred detail (tenant group names and values in the organization-specific annex), Related sections, and References on the page

**Checkpoint**: The register is complete; R1 to R6 pass.

---

## Phase 4: User Story 2 - Check a tenant at each gate review (Priority: P2)

**Goal**: A security and compliance reviewer compares a tenant with the register at each stage gate.

**Independent Test**: Every row has a verification step and a rollback note, every row is on the revalidation checklist, and the gate evidence can point to the register.

- [X] T015 [US2] Add the section `## Copilot settings register items` to `docs/12-appendix/revalidation-checklist.md` with one checkbox per data-model.md Setting row.Setting (data-model.md Revalidation entry), each naming what to re-check (path, default, options, role)
- [X] T016 [P] [US2] Link the register from the "Copilot settings reviewed" mandatory control in `docs/10-roadmap-maturity/maturity-assessment.md` and from the Copilot Chat row and Foundation note in `docs/10-roadmap-maturity/capabilities-and-controls.md`
- [X] T017 [P] [US2] Add the acknowledged item for the manual gate comparison of tenant settings with the register to *Engineering projects: acknowledged items* in `docs/12-appendix/engineering-projects.md` (research R8)

**Checkpoint**: R1 to R7 pass.

---

## Phase 5: User Story 3 - See which defaults are adjustable and who decides (Priority: P3)

**Goal**: The AI council and the platform owner see who approves each deviation.

**Independent Test**: The approver split is stated once next to the control baseline rule, and each row's data-model.md Setting row.Approver follows it.

- [X] T018 [US3] Add the approver split (data-model.md Approver) once to the rules subsection on the page, next to a link to the control baseline rule it extends, and check every row's data-model.md Setting row.Approver and Setting row.Deviate when against it (FR-005, FR-016)
- [X] T019 [P] [US3] Link the register from *Control baseline default settings* and Related sections in `docs/05-security-compliance-responsible-ai/control-baseline.md`, and add a reading path row and a Related sections link in `docs/05-security-compliance-responsible-ai/index.md`
- [X] T020 [P] [US3] Link the register from the catalog entry *Copilot settings and release preferences* in `docs/02-target-architecture/logical-architecture.md` and from the "reviewed" row in `docs/02-target-architecture/dependencies-and-maturity.md`

---

## Phase 6: Polish and cross-cutting

- [X] T021 Run `pwsh -File tools/validate-docs.ps1` and fix every failure; review new warnings (length, traceability labels)
- [X] T022 Run the review checks in `specs/023-copilot-settings-baseline/quickstart.md` and record the results in the pull request description
- [X] T023 State in the pull request description that the engineering projects page is affected (T017), and check the five constitution principles

---

## Dependencies and execution order

- Phase 1 → Phase 2 → Phase 3 (US1) → Phase 4 (US2) and Phase 5 (US3) → Phase 6.
- T003 comes before T006 so R1 to R7 fail first (D3). T012 depends on T002. T013 depends on T011 and T012. T015 depends on T007 to T010 (setting names). T018 depends on T007 to T010.
- US2 and US3 are independent of each other once US1 is done.

## Parallel examples

- Phase 2: T004 and T005 together (different files).
- US1: T013 alongside T014 once both diagrams exist.
- US2: T016 and T017 together. US3: T019 and T020 together.

## Implementation strategy

- **MVP**: Phases 1 to 3 (US1): the register page with both diagrams.
- Then US2 (gate checks) and US3 (approvers and links), then Polish.
- One implement session takes at most one phase and at most 10 tasks; commit each task with its checkbox ticked.

## Phase 7: Convergence

- [ ] T024 For each register row in `docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md` whose Status and Verify cells give neither a propagation time nor "propagation time not stated" (19 rows, Fixed by Microsoft and Linked elsewhere rows included), re-check its cited Learn source and add the time Learn states, or "propagation time not stated", to its Status cell per FR-011 (partial)
- [ ] T025 Correct the propagation bullet in *Known limitations and status* in `docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md`, which says only web search lacks a Learn propagation time, so it names every row without one per FR-011 (contradicts)
- [ ] T026 Link the in-product feedback default in *Control baseline default settings* from the feedback policies named in the Copilot diagnostics logs row of `docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md`, without restating the value, per FR-006 (partial)
