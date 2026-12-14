# Tasks: SharePoint oversharing control baseline

**Input**: [Spec](spec.md), [plan](plan.md), [research](research.md),
[records](data-model.md), [contract](contracts/baseline.md), [quickstart](quickstart.md).
Paths below start at the repository root. Begin only after recorded approval.
Run `pwsh -File tools/validate-docs.ps1` before pushing. Capture negative
checks locally and restore valid content before committing each increment.

## Phase 1: Setup

- [X] T001 Check current source, diagram and decision IDs in `docs/12-appendix/source-register.md`, `docs/12-appendix/diagram-index.md` and `docs/12-appendix/decision-log.md`; verify the clean baseline with `tools/validate-docs.ps1`. Use free IDs when publishing, not reserved placeholders. (FR-016, FR-018)

## Phase 2: Foundational prerequisites

- [X] T002 Recheck S-092, S-096 and S-106 against Microsoft and refresh dates and scope in `docs/12-appendix/source-register.md`; cross-check the remaining claims against `specs/030-sharepoint-oversharing-controls/research.md`. Register new sources with their first citation so none are orphaned. (FR-016)
- [X] T003 Record the rationale, rejected alternatives, consequences and affected wave process in `docs/12-appendix/decision-log.md`, including the label-only trade-off, evidence age, discovery versus access, lapse and staged enforcement. (FR-004, FR-018)

## Phase 3: User Story 1 – Remediate before a wave (P1, MVP)

**Goal**: A reviewer can follow one finding from evidence to a verified outcome.
**Independent test**: Quickstart 1, 2, 4 and 6; check both diagrams and
the sample decision against SC-001 through SC-007.

- [X] T004 [US1] Publish `docs/05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md` with the section contract, overview backlink, 13 control rows and paired rationale including delegation. Cover RSS migration, licensing limits, undo, dated sources, placeholders, DSPM weekly/custom export and #32, #29 and #28 boundaries. Follow `data-model.md`: Control or default.stable name, Control or default.configuration row, Control or default.value per stage and Control or default.rationale row. (FR-001–005, FR-011–013, FR-015–018)
  - In this same commit, publish the neutral Mermaid tree, adjacent branch table and OneDrive note, plus the numbered product flow in `docs/05-security-compliance-responsible-ai/diagrams/sharepoint-oversharing-controls.drawio.svg`. Include both diagrams' metadata and matching runbook steps. Show both temporary paths, effective coverage, lapse and verified removal. Follow `data-model.md`: Diagram branch.unique ID, Diagram branch.neutral action, Diagram branch.corresponding control or command row and Diagram branch.runbook step.
  - Register both diagrams in `docs/12-appendix/diagram-index.md`, citations in `docs/12-appendix/source-register.md` and any missing icons in `docs/12-appendix/icon-register.md`. Validate the page before committing.
- [X] T005 [US1] Expand the numbered site remediation runbook and add a synthetic example in `docs/05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md`: compare item grants, distinguish unknown from unlabeled, apply all ratings, check evidence age and reconcile direct checks. Include OneDrive owner deadline, manager escalation and direct link removal. Follow `data-model.md`: Wave finding.wave + site or OneDrive + item + grant, Wave finding.report and date, Wave finding.label evidence, Wave finding.intended and actual audience, Wave finding.rating, Wave finding.owner, Wave finding.due date, Wave finding.action, Wave finding.dated verification and Wave finding.next report reconciliation. (FR-008, FR-012, FR-017)
- [X] T006 [US1] Detail permanent and temporary control decisions, timing, verification, removal and blocking cases in `docs/05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md`. Cite both RCD sources and show how to verify discovery after propagation, not use of an open document. Never count a lapsed exception. (FR-009–010, FR-012)
  - Model the exception example on `data-model.md`: Temporary exception.register ID, Temporary exception.finding, Temporary exception.RCD or stopgap RAC, Temporary exception.owner, Temporary exception.rationale, Temporary exception.compensating controls, Temporary exception.AI council approval, Temporary exception.review date, Temporary exception.expiry, Temporary exception.status, Temporary exception.linked successor and Temporary exception.effectiveness.
  - Model the annual annex record on `data-model.md`: Permanent group restriction.annex ID, Permanent group restriction.site, Permanent group restriction.approved group, Permanent group restriction.security and compliance reviewer, Permanent group restriction.site owner, Permanent group restriction.verification and Permanent group restriction.next group review.
- [X] T007 [US1] Add O3 to `tools/validate-docs.ps1` for the tree and branch table in `docs/05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md`. Prove failure on an omitted or duplicate ID before restoring parity. (FR-012–013, SC-007)
- [X] T008 [US1] Verify both diagrams against the completed examples and numbered steps in `docs/05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md`. Check accessible rendering, registered icons and editable XML in `docs/05-security-compliance-responsible-ai/diagrams/sharepoint-oversharing-controls.drawio.svg`. Align `docs/12-appendix/traceability.md` and add only missing entries to `docs/12-appendix/glossary.md`. (FR-013, FR-018)
- [X] T009 [P] [US1] Link the page from `docs/05-security-compliance-responsible-ai/index.md` and the wave in `docs/05-security-compliance-responsible-ai/oversharing-remediation.md`. Align worked ratings with label evidence, replace the deferral with the runbook link and retain a scoped annex deferral. (FR-001, FR-008, FR-012)
- [X] T010 [P] [US1] Add runbook links in `docs/04-governance-operating-model/data-governance-oversight.md` and Foundation assessment evidence in `docs/10-roadmap-maturity/stage-criteria.md`. Update EP-01 and resolve the content-work row in `docs/12-appendix/engineering-projects.md`; update the topic and deferred lists in `docs/contributing.md`. (FR-014)

## Phase 4: User Story 2 – Complete the owner review (P2)

**Goal**: An owner understands the request, deadline and fallback.
**Independent test**: Quickstart 3 and 4; walk through no owner, silence,
late propagation, an unverified group and a completed fix.

- [X] T011 [US2] Detail how to initiate, complete and track a supported SharePoint site review in `docs/05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md`. Show the 20/10/5 business-day sequence, absent owners, governance lead ownership, decision deadline and pending reviews blocking closure per `data-model.md` Wave finding.review status. Cite report limits and distinguish the local deadline from Microsoft behavior. (FR-003, FR-010, FR-012)
- [X] T012 [US2] Check the worked wave, escalation and exceptions against `docs/05-security-compliance-responsible-ai/oversharing-remediation.md` and `docs/04-governance-operating-model/approvals-and-exceptions.md`; reconcile any mismatched examples in the section 05 pages. (FR-009–010, SC-003–004)

## Phase 5: User Story 3 – Configure Foundation (P3)

**Goal**: A platform owner can apply one baseline at each stage.
**Independent test**: Quickstart 5; verify the six defaults, each policy
transition, Archive fallback and every supplementary SAM recommendation.

- [X] T013 [US3] Add the six sharing defaults and their rationale to `docs/05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md` with current cmdlets, guest extensions and disabled Anyone expiration. Follow `data-model.md`: Control or default.stable name, Control or default.configuration row, Control or default.value per stage, Control or default.rationale row, Control or default.Microsoft default and Control or default.site override limits. Register sources on first use in `docs/12-appendix/source-register.md`. (FR-003–004, FR-006)
- [X] T014 [US3] Add lifecycle stage rows in `docs/05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md` per `data-model.md`: Lifecycle policy.control name, Lifecycle policy.scope, Lifecycle policy.threshold, Lifecycle policy.stage plan, Lifecycle policy.simulation reviewers, Lifecycle policy.active action and Lifecycle policy.recovery. Include eligibility, notifications, Archive fallback, six-month selector caveat and rollback. Check all FR-011 values and licensing against the register. (FR-004, FR-007, FR-011)
- [X] T015 [US3] Extend `tools/validate-docs.ps1` with O1 and O2 from `specs/030-sharepoint-oversharing-controls/contracts/baseline.md`. Confirm missing rows, blank fields, missing dates, duplicate rationale and missing revalidation fail. Restore the complete tables and supply one checkbox per control and sharing default in `docs/12-appendix/revalidation-checklist.md` per `data-model.md`: Control or default.revalidation item. (FR-002–004, FR-006–007, FR-016)

## Phase 6: Polish and cross-cutting checks

- [X] T016 Exercise `specs/030-sharepoint-oversharing-controls/quickstart.md` end to end, verify no real tenant data, check links and diagram rendering, and run `pwsh -File tools/validate-docs.ps1` with no failures or new warnings. Correct feature-specific discrepancies before convergence. (FR-017–018, SC-001–007)

## Dependencies and implementation strategy

Setup → foundation → US1 → US2 → US3 → final verification. US1 is the
first end-to-end review path, not a separate release. Keep page edits
serial. After T008, T009 and T010 can run in parallel. For US2 compare
the two existing policies while drafting T011; run T012 after T011. For
US3 check licensing and the tenant UI references in parallel, then apply
the table edits in order. Each phase builds on the same page; run all
walkthroughs again once it is complete.
