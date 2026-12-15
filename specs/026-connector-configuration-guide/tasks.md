# Tasks: Initial Copilot Connector Configuration Guide

**Input**: [Spec](./spec.md), [plan](./plan.md), [research](./research.md), [data model](./data-model.md), [page contract](./contracts/guide.md) and [walkthroughs](./quickstart.md). Paths below are relative to the repository root. Implementation requires explicit approval.

## Phase 1: Setup

- [X] T001 Recheck the Learn pages in `specs/026-connector-configuration-guide/research.md` and update existing entries in `docs/12-appendix/source-register.md`, including S-274 and S-331 dates, Custom setup and delete/re-create. Verify roles, licensing, availability and section coverage. Reserve free source, diagram and decision IDs; add new sources only with their first citation. Surface material differences before changing a recommended value. (FR-005, FR-016)

## Phase 2: Foundational

- [X] T002 Record the rationale, rejected alternatives and consequences of the setup, access, exception, crawl and staged-release decisions in `docs/12-appendix/decision-log.md`. Link the section 04 tier and exception process. Define the connection evidence to retain per `data-model.md`: `Decision.connection`, `Decision.source`, `Decision.owners`, `Decision.pattern`, `Decision.tier`, `Decision.region`, `Decision.classification`, `Decision.scope`, `Decision.access`, `Decision.mapping`, `Decision.properties`, `Decision.cadence`, `Decision.audience`, `Decision.wave`, `Decision.exception`. Use no tenant data. (FR-004, FR-006, FR-007, FR-017, FR-018)

## Phase 3: User Story 1 — Set up the first connectors (P1, MVP)

**Independent test**: V1. Check the intended experience and audience before source selection, verify rights by action, reject sensitive field retrieval, trace each applicable setting to one justified default and recover a wrong access choice.

- [X] T003 [P] [US1] Create `docs/06-extensibility/diagrams/connector-configuration-guide.drawio.svg` with editable XML and unmodified registered icons per `contracts/guide.md`. Show the service account, admin center connector, Graph index with item ACLs, per-user answer and intermediate gates. Verify rendering and grayscale. (FR-014, SC-006)
- [X] T004 [P] [US1] Add one checkbox per contracted step under Connector configuration items in `docs/12-appendix/revalidation-checklist.md`, including role, default, access, scope evidence, availability and schedule rechecks. (FR-016)
- [ ] T005 [US1] Add settings and rationale checks to `tools/validate-docs.ps1` per the [contract](./contracts/guide.md); confirm they fail without the guide. In the same change create `docs/06-extensibility/connector-configuration-guide.md` with the subpage structure, eleven settings and rationale, dated citations and no real identifiers. Check licensing before selection, verify rights by action and exclude sensitive fields from retrieval. Implement `data-model.md` fields `Setting.step`, `Setting.pattern`, `Setting.path`, `Setting.default`, `Setting.role`, `Setting.value`, `Setting.reason`, `Setting.tradeOff`, `Setting.deviation`, `Setting.approver`, `Setting.status`, `Setting.date`, `Setting.sources`. Include explicit access choice and recovery, vault ownership, schema attributes and labels, crawl defaults, discovery template, federated staging and documented Cowork controls. Register newly cited Learn pages in `docs/12-appendix/source-register.md`. Embed T003 alongside neutral Mermaid with legends, sources, captions, descriptions and numbered product steps. Add both to `docs/12-appendix/diagram-index.md`. Run V1 and the settings negative checks. (FR-001–008, FR-013–014, FR-016–018, SC-001–003, SC-006)
- [ ] T006 [US1] Link the guide from `docs/06-extensibility/index.md` and `docs/06-extensibility/connectors-and-actions.md`, updating Deferred detail and the periodic crawl pointer. Link back from the guide and retain only vendor-specific steps for the annex. (FR-001, FR-013, FR-015, SC-005)

## Phase 4: User Story 2 — Validate and widen safely (P2)

**Independent test**: V2–V4. File the six outcomes and distinguish a genuine denial, verified exclusion and inconclusive evidence. Never advance a blocked wave.

- [ ] T007 [US2] Add the six-check table rules in `tools/validate-docs.ps1`, confirm failure before adding the table in `docs/06-extensibility/connector-configuration-guide.md`, and deliver both together. Implement `data-model.md` fields `Validation.connection`, `Validation.wave`, `Validation.check`, `Validation.owner`, `Validation.method`, `Validation.expected`, `Validation.outcome`, `Validation.date`, `Validation.evidence`. Include the immutable access warning, two-user synced/live tests, approved "Everyone" scope comparison with independent index and result evidence, and section 05 closure. Register new validation sources in `docs/12-appendix/source-register.md`. Run V2, V3 and the duplicate-check test. (FR-006, FR-008–010, FR-016, SC-004)
- [ ] T008 [US2] Add validation → pilot → broad rollout, scoping limits, exit decisions, rollback and adoption, risk, value and cost measures in `docs/06-extensibility/connector-configuration-guide.md` per `data-model.md`: `Rollout.connection`, `Rollout.step`, `Rollout.audience`, `Rollout.stage`, `Rollout.owner`, `Rollout.entry`, `Rollout.exit`. Link section 11 scoping controls and section 10 capabilities. Run V4. (FR-010, FR-011, SC-003–005)
- [ ] T009 [P] [US2] Link the checks from `docs/05-security-compliance-responsible-ai/oversharing-remediation.md`, `docs/10-roadmap-maturity/stage-criteria.md` (Controlled pilot governance row) and EP-01 in `docs/12-appendix/engineering-projects.md`, preserving the closure rules. (FR-010, FR-015, SC-004, SC-005)

## Phase 5: User Story 3 — Operate and retire (P3)

**Independent test**: V5. Show who acts on a failed crawl, when a permission fix is effective and when retirement can be closed.

- [ ] T010 [US3] In `docs/06-extensibility/connector-configuration-guide.md` add daily operations review, state, last sync, counts and errors, retry, containment and escalation, on-demand full crawl and applicable retest after remediation, live failures and verified retirement including registry updates per `data-model.md`: `Decision.retirement`. Cite and register any remaining operational sources in `docs/12-appendix/source-register.md`. Run V5. (FR-007, FR-008, FR-012, FR-016)
- [ ] T011 [P] [US3] Link `docs/08-integration-workflows/reference-designs.md` to the guide, aligning Deferred detail with the vendor annex. Confirm the guide points back to the reference designs, agent and network guidance. (FR-013, FR-015, SC-005)

## Phase 6: Polish and cross-cutting checks

- [ ] T012 Run V1–V6 and negative checks in `specs/026-connector-configuration-guide/quickstart.md`. Check every claim, placeholder, decision and link, inspect both diagrams, and verify labels against `docs/12-appendix/glossary.md`, `docs/12-appendix/icon-register.md` and `docs/12-appendix/traceability.md`, updating only for new terms or variants. Run `pwsh -File tools/validate-docs.ps1` with zero failures. (FR-014–018, SC-001–006)

## Dependencies and implementation strategy

T001 → T002 → (T003 ∥ T004) → T005 → T006 → T007 → (T008 ∥ T009) → (T010 ∥ T011) → T012. `[P]` means independent file work within the indicated pair. US1 pairs the visual with the revalidation list, US2 pairs rollout with inbound links after the checklist, and US3 pairs operations with section 08 navigation. Serialize edits to the shared page. Use US1 as the first testable increment, not permission to deploy. Add validation before operations so recovery reuses both evidence paths. Run the existing validator before each push.
