# Tasks: Identity baseline for Copilot, Cowork, and agents

**Inputs**: [spec](spec.md), [plan](plan.md), [research](research.md), [model](data-model.md), [contract](contracts/baseline.md), [checks](quickstart.md). Paths are repository-relative. Start only after recorded approval. Each task includes its validation, a checked task and one commit.

## Phase 1: Setup

- [X] T001 Verify `tools/validate-docs.ps1` passes on the starting tree. Check current owners and any changes from #24/#25 in `docs/contributing.md`; confirm free source, diagram and decision IDs against `docs/12-appendix/source-register.md`, `docs/12-appendix/diagram-index.md` and `docs/12-appendix/decision-log.md`. Record the starting result and allocations beside this task.

  - 2026-12-14, `5e9cd1c`: validator passed (0 failures, 0 warnings). Neither #24 (PR #51) nor #25 (PR #52) changed the topic lookup. Section 04 owns agent lifecycle, 05 identity and consent, 06 connector and MCP procedures, and 08 the identity runbook.
  - The registers end at S-592, D-05-22 and DR-144. PR #54 already uses S-593–617, D-05-23/24 and DR-145. Plan for new sources from S-618, D-05-25 (generic), D-05-26 (product-specific) and DR-146/147/148 (policies, roles and activation, consent). Recheck before writing each register; these IDs aren't reserved.

## Phase 2: Foundational prerequisites

- [X] T002 Recheck `specs/028-identity-baseline/research.md` against Learn, including analysis decisions, Cowork targeting, role scopes, licensing and preview dates. Map citations to existing or next free IDs and verify official icon assignments in `docs/12-appendix/icon-register.md`. Record changes to evidence in the research artifact; stop for a gate reset if intent changes. Do not commit uncited register rows or loose icons. (FR-017/018)

## Phase 3: User Story 1 — Configure the policies (P1, MVP)

**Goal and independent test**: Reconstruct the reference policies, impact review and stage transitions from one page. Run V1 and V3.

- [X] T003 [US1] In `tools/validate-docs.ps1` demonstrate missing-page failure for I1, then deliver `docs/05-security-compliance-responsible-ai/identity-baseline.md` with the page contract, nine required FR-003(a–g) rows, Cowork evidence, risk prerequisites, exception lifecycle, session limits and rationale. Apply [data-model.md](data-model.md) `Policy.name pattern`, `Policy.Subject and inclusions`, `Policy.exclusions`, `Policy.grant combination`, `Policy.session controls`, `Policy.four stage states`, `Policy.license`, `Policy.E3 behavior`, `Recommendation.record key and setting` and `Recommendation.value`. Test internal remediation and the guest/external block separately from sign-in risk using V1 and the I1 negative cases; restore valid rows. Include both FR-016 diagrams now for page validation: inline Mermaid and `docs/05-security-compliance-responsible-ai/diagrams/identity-baseline.drawio.svg`. Add cited sources and both index entries in `docs/12-appendix/source-register.md` and `docs/12-appendix/diagram-index.md`; align `docs/12-appendix/icon-register.md`, `docs/12-appendix/glossary.md` and `docs/12-appendix/traceability.md` as needed. Run I1 and the validator before committing. (FR-001–008, FR-016–018)
- [X] T004 [P] [US1] Add the I2 negative cases and stage/eligibility checks in `tools/validate-docs.ps1` per `specs/028-identity-baseline/contracts/baseline.md`. Prove a delayed High-risk block and an unlicensed exclusion fail, restore and rerun. (FR-003/007)
- [X] T005 [P] [US1] Link the new page from `docs/05-security-compliance-responsible-ai/index.md` and the identity rows in `docs/05-security-compliance-responsible-ai/control-baseline.md`. Record the policy decision, wider-scope fallback and updated DR-095 ownership in `docs/12-appendix/decision-log.md`; link from `docs/05-security-compliance-responsible-ai/identity-baseline.md`. (FR-014/019)
- [X] T006 [P] [US1] Replace the policy table in `docs/08-integration-workflows/identity-runbook.md` with the policy anchor. Align readiness, rollout, diagram text, availability and annex language. Keep named locations and tenant restrictions. Verify no second policy table. (FR-015/017)

## Phase 4: User Story 2 — Check access patterns (P2)

**Goal and independent test**: Identify each subject, policy and resource in under five minutes; run V2 and V3.

- [X] T007 [US2] Add the adjacent coverage guide in `docs/05-security-compliance-responsible-ai/identity-baseline.md` including multi-pattern agents, API keys, blueprint provisioning and compensating controls. Reconcile both diagrams and `docs/05-security-compliance-responsible-ai/diagrams/identity-baseline.drawio.svg` with [data-model.md](data-model.md) `Access pattern.lane`, `Access pattern.applicable policy keys` and the Admins profile. Verify crossed markers, labels, grayscale, editability and sources. (FR-004/016)
- [X] T008 [P] [US2] Update `docs/12-appendix/revalidation-checklist.md` for subject coverage, host app, agent-user targeting, risk, session limitations and changed product facts. Distinguish overview status from preview conditions. (FR-017/020)

## Phase 5: User Story 3 — Approve roles and activation (P3)

**Goal and independent test**: Map each task to one role and its activation and fallback; run V4.

- [X] T009 [US3] Move the role table from `docs/05-security-compliance-responsible-ai/identity-and-access.md` to `docs/05-security-compliance-responsible-ai/identity-baseline.md` and cover every FR-009 task, read scope, escalation reason, profiles and rationale. Apply [data-model.md](data-model.md) `Admin task.operation`, `Admin task.activation profile`, `Admin task.E3 outcome`, `Activation profile.profile name`, `Activation profile.assignment type and expiry`, `Activation profile.maximum activation`, `Activation profile.approvers` and `Activation profile.review cadence`. Include blocked Global Administrator tasks, recovery-only accounts and PIM prerequisites. Register new citations in `docs/12-appendix/source-register.md`. (FR-005/006/009/010)
- [X] T010 [P] [US3] Keep overview defaults and device guidance, correct preview labels and narrow Deferred detail in `docs/05-security-compliance-responsible-ai/identity-and-access.md`. Link the baseline and align the 05/08 lookup and follow-up rows in `docs/contributing.md`. (FR-013/017)
- [X] T011 [P] [US3] Record role and activation decisions in `docs/12-appendix/decision-log.md` and link them in `docs/05-security-compliance-responsible-ai/identity-baseline.md`. Align manual reviews and blocked tasks in `docs/12-appendix/engineering-projects.md`. (FR-010/019)

## Phase 6: User Story 4 — Route consent requests (P3)

**Goal and independent test**: Follow either procedure to one consent decision and evidence checklist; run V5.

- [X] T012 [US4] Add user consent, workflow, reviewer and grant responsibilities, reminders, expiry, E3 restrictions, evidence and rationale to `docs/05-security-compliance-responsible-ai/identity-baseline.md` per [data-model.md](data-model.md) `Consent setting.setting name`, `Consent setting.value`, `Consent setting.reviewers`, `Consent setting.decision owner` and `Consent setting.grant role`. Register sources and link the decision in `docs/12-appendix/source-register.md` and `docs/12-appendix/decision-log.md`. (FR-005/006/011/019)
- [X] T013 [P] [US4] Link both MCP hosting and connector recommendations in `docs/06-extensibility/connectors-and-actions.md` to `#consent-and-evidence` on the baseline. Check each rendered link independently. (FR-012)
- [X] T014 [P] [US4] Add I3 coverage to `tools/validate-docs.ps1` for role/profile relationships, consent evidence and recommendation keys. Verify the negative fixtures in `specs/028-identity-baseline/contracts/baseline.md`, then restore. (FR-005/006/009–011)

## Phase 7: Polish and cross-cutting checks

- [ ] T015 Add I4 in `tools/validate-docs.ps1` for inbound links and duplicate tables. Demonstrate failure with a missing procedure link, then restore. (FR-012–015)
- [ ] T016 Complete changed-fact tracking in `docs/12-appendix/revalidation-checklist.md` and run `specs/028-identity-baseline/quickstart.md` V1–V6 plus `pwsh -File tools/validate-docs.ps1`. Record evidence and outstanding human checks on the PR; do not claim a live tenant test. (FR-017–020, SC-001–007)

## Dependencies and implementation strategy

T001 → T002 → US1 (T003 then T004–T006) → US2 and US3 → US4 → T015 → T016. Deliver US1 first; both diagrams land with the new page because the validator requires both at creation. Reuse their keys in later stories. The MVP is a review checkpoint, not permission to ship a partial baseline.

**Parallel examples**: after T003 run T004, T005 and T006 on distinct files. T008 can run beside T007. After T009 run T010 and T011 together. After T012 run T013 and T014 together. Serialize edits to the same page, register or validator and integrate one task per commit. In cloud sessions stop at the phase boundary.
