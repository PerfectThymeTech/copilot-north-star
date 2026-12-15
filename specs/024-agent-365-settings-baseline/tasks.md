# Tasks: Microsoft Agent 365 settings baseline

**Inputs:** [Spec](./spec.md), [plan](./plan.md), [research](./research.md),
[data model](./data-model.md), [contract](./contracts/baseline.md) and
[walkthroughs](./quickstart.md). Paths are repository-relative. `[P]` means
independent work in separate files within the phase. No implementation until
the ledger records approval. Write each register entry with its rationale.

## Phase 1: Setup

- [X] T001 Recheck the [research](./research.md) against Learn in `docs/12-appendix/source-register.md`: update S-081, S-082, S-083, S-086, S-087, S-088, S-089, S-322 and S-485 with dates and notes, identify missing sources for T004 and qualify the older S-259 label without misquoting it. Record dates and sources checked for unverified licenses or release status, unresolved defaults and role limitations rather than guessing (FR-003, FR-020, FR-021, FR-022).
- [X] T002 [P] Confirm free section 04 diagram IDs in `docs/12-appendix/diagram-index.md` and check `docs/12-appendix/icon-register.md` for the admin center and Agent 365 labels. Register only missing mappings and prepare unmodified icons in ignored `docs/assets/icons/` (FR-018).

## Phase 2: Foundational checks

- [X] T003 Add A1–A3 from the [contract](./contracts/baseline.md#mechanical-checks) in `tools/validate-docs.ps1` with the existing table reader. Confirm failure without the page. Check structure, keys, joins, stage syntax, evidence and checklist correspondence per `data-model.md` `Row.key`, `Row.value`, `Row.evidence`. Reject extra actions and incomplete *Unverified* fields (FR-002, FR-003, FR-004, FR-021, FR-022, FR-024; SC-001, SC-004, SC-008).
- [X] T004 Create `docs/04-governance-operating-model/agent-365-settings.md` with required front matter, sections, linked homes, table headings, stage and tier reading rules, placeholder convention, evidence and exception rules per `data-model.md` `Row.key`, `Row.value`, `Row.evidence`, `Row.deviationApprover`. Register Agent requests and missing prerequisite sources under free IDs in `docs/12-appendix/source-register.md` with their first citations in References. Include named security, privacy, compliance and monitoring implications (FR-001, FR-003, FR-004, FR-005, FR-006, FR-021, FR-022, FR-023, FR-024; SC-002, SC-004, SC-007).

## Phase 3: User Story 1 — Configure settings (P1, MVP)

**Independent test:** [Platform owner](./quickstart.md#platform-owner--us1-sc-001-sc-002-sc-004-sc-005-sc-007).
Resolve a setting for each stage, including the exception at Scale.

- [X] T005 [US1] Write S01–S08 in `docs/04-governance-operating-model/agent-365-settings.md` per `data-model.md` `Setting.scope`, `Setting.tags`. Limit Foundation to the platform test group including designated makers. Link Sharing to section 10 then section 06 and state its limitation. Require proof the exception group cannot install or use unreviewed agents before council approval; otherwise keep external publishers off. Include expiry, weekly review, blocking, template pointer, feedback recipients and tag remapping. Cite the effective paths and dates (FR-002, FR-006, FR-007, FR-008, FR-012, FR-013, FR-023; SC-001, SC-005, SC-007).
- [X] T006 [US1] Complete S09–S13 in `docs/04-governance-operating-model/agent-365-settings.md` per `data-model.md` `Setting.scope`. Distinguish the five rules' triggers, eligible agents, review before running, manual alternatives and one-time template operation. Review requests older than 30 days weekly. Run S13 only if every affected request has a recorded tier rejection; otherwise skip the batch, apply recorded rejections individually and refer undecided requests to their tier approvers. Run the US1 walkthrough on settings (FR-009, FR-010, FR-014; SC-002, SC-005).
- [X] T007 [P] [US1] Correct the publisher label, verification date and source in `docs/04-governance-operating-model/risk-tiers.md`, `docs/06-extensibility/publishing-and-catalog.md` and `docs/06-extensibility/extension-threat-model.md`. Link risk tiers, publishing and `docs/06-extensibility/maker-enablement.md` to the new home (FR-019, FR-020; SC-007).
- [X] T008 [P] [US1] Replace issue placeholders in both Agents rows of `docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md`, keeping the linked classification. Link `docs/10-roadmap-maturity/capabilities-and-controls.md` and preserve both licensed and unlicensed negative tests outside the Foundation platform test group. Check R1–R7 (FR-008, FR-019; SC-005, SC-007).

## Phase 4: User Story 2 — Apply tier controls (P2)

**Independent test:** Run the security reviewer walkthrough in
[quickstart](./quickstart.md) for all tiers, with and without premium licenses.

- [X] T009 [US2] Populate the twelve default policy rows and prerequisites in `docs/04-governance-operating-model/agent-365-settings.md` per `data-model.md` `Policy.prerequisites`. Map the four service families, setup before publication, automatic versus manual steps, SharePoint reports and site controls, dated status and per-policy compensation (FR-011, FR-021; SC-003, SC-004).
- [X] T010 [US2] Add the three custom policy rows and tier mapping in `docs/04-governance-operating-model/agent-365-settings.md` per `data-model.md` `Policy.prerequisites`. Explain S-322 licensing, direct Entra controls, specialist roles, custom availability, S-087/S-088 differences and verification after a bulk run. Hold High publication without verified licenses, Entra authentication and runtime enforcement, even after manual review. Run the US2 walkthrough (FR-009, FR-011, FR-016, FR-021; SC-003).
- [X] T011 [P] [US2] Correct the conditions-based rule license in `docs/04-governance-operating-model/index.md` against S-081, link the baseline and keep core actions separate from template licensing (FR-001, FR-003, FR-011; SC-004).

## Phase 5: User Story 3 — Operate the registry (P3)

**Independent test:** Use the AI council walkthrough in [quickstart](./quickstart.md)
to trace approval, incident containment, recovery and the monthly review.

- [X] T012 [US3] Write request, action and decision tables in `docs/04-governance-operating-model/agent-365-settings.md` per `data-model.md` `Request.state`, `Action.approval`. Limit actions to A01–A10; explain related operations only for scope or reversibility and leave export to T015. Require a recorded tier decision for each rejection, including S13, and check the mixed-batch walkthrough. Include Microsoft-only installation requests, host and type limits, consent, propagation, incident exception and fresh tier decisions (FR-002, FR-009, FR-014, FR-015; SC-001).
- [X] T013 [US3] Build the S-089 permissions and specialist matrix in `docs/04-governance-operating-model/agent-365-settings.md` per `data-model.md` `Role.assignment`. Distinguish product permissions from recommended holders, link activation fallback and #28, and document the S-086/S-088 conflict (FR-016; SC-001, SC-004).
- [X] T014 [US3] Write the ownerless procedure in `docs/04-governance-operating-model/agent-365-settings.md` per `data-model.md` `Review.timeline`. Include account departure, temporary cover, manager eligibility, manual deadlines, unavailable actions, deletion approval and the separate recovery window (FR-006, FR-010, FR-015; SC-007).
- [X] T015 [US3] Write the monthly export, field list, reconciliation and escalation procedure in `docs/04-governance-operating-model/agent-365-settings.md` per `data-model.md` `Review.record`, `Setting.tags`. Link monitoring and catalog, test ambiguous entries and run the US3 walkthrough (FR-013, FR-017; SC-006).
- [X] T016 [US3] Replace the runbook deferral with a link in `docs/04-governance-operating-model/agent-and-extension-lifecycle.md`. Remove only the completed writing row from `docs/12-appendix/engineering-projects.md` and point EP-06 to the procedure (FR-001, FR-017; SC-006, SC-007).
- [X] T017 [P] [US3] Create the editable, uncompressed `docs/04-governance-operating-model/diagrams/agent-365-settings.drawio.svg` using the [diagram contract](./contracts/baseline.md#diagrams), official icons and approved controls. Verify the ownerless branch, return path and grayscale license markers (FR-018; SC-008).
- [X] T018 [US3] Add the neutral Mermaid flow and embed T017 in `docs/04-governance-operating-model/agent-365-settings.md`. Supply metadata, alt text, numbered Steps, decision captions and sources, and index each once in `docs/12-appendix/diagram-index.md` (FR-018; SC-008).

## Phase 6: Polish and cross-cutting verification

- [X] T019 [P] Add exactly one dated-source review item per register key in `docs/12-appendix/revalidation-checklist.md` per `data-model.md` `Row.key`, `Row.evidence`. Name each unverified license or status in that item's checks and confirm the row gives the tenant check and safe fallback. Update the existing Copilot Agents item instead of duplicating it (FR-021, FR-022; SC-004).
- [X] T020 [P] Update `docs/12-appendix/glossary.md`, `docs/12-appendix/traceability.md` and `docs/12-appendix/decision-log.md` for new terms, component links and decisions with alternatives and consequences. Reference the decisions from `docs/04-governance-operating-model/agent-365-settings.md` (FR-018, FR-022, FR-024; SC-007, SC-008).
- [X] T021 Run `pwsh -File tools/validate-docs.ps1`, the negative checks and all walkthroughs in `specs/024-agent-365-settings-baseline/quickstart.md`. Confirm all tables against Learn, one actionable value with reasons, no unsupported claims or tenant data, navigable links, both rendered diagrams and clean diff (FR-001 through FR-024; SC-001 through SC-008).

## Dependencies and execution order

Setup → foundational checks → US1 → US2 → US3 → final checks. The stories
share a page, so serialize edits to it. The diagram can use the approved
model independently but must match the finished actions at T018.

| Parallel example | Independent work |
| --- | --- |
| Setup | T001 and T002 |
| US1 | T007 and T008 alongside T005; check destinations after T006 |
| US2 | T011 alongside T009 |
| US3 | T017 alongside T012; T018 needs both T016 and T017 |
| Final | T019 and T020 before T021 |

## Implementation strategy

Start with the US1 lookup as the first usable increment, then complete risk
controls and operations. Check each story independently. The full validator
will report missing rows until the remaining tables and checklist are in
place; distinguish these expected omissions from regressions. Don't ship a
partial register. Run convergence only after all tasks are complete.

## Phase 7: Convergence

- [ ] T022 In `docs/04-governance-operating-model/agent-365-settings.md`, state beside S01–S04 that both publisher access and User access apply to agents and plugins, cite [S-087], and point plugin-specific controls to issue #25 without duplicating them. Check the scope at Foundation and Scale and rerun `pwsh -File tools/validate-docs.ps1` per spec Edge Cases (shared agent and plugin access), FR-008 (partial).
