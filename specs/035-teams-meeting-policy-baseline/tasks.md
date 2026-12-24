# Tasks: Teams meeting and calling policy baseline for Copilot

**Input**: [Spec](spec.md), [plan](plan.md), [research](research.md),
[data model](data-model.md), [quickstart](quickstart.md). Paths start at the
repository root. Begin only after recorded approval.

**Every task** is one pushed commit. Before pushing, run
`pwsh -File tools/validate-docs.ps1` (the command in `Project checks`) and expect
0 failures and no new warnings, on top of the task's own check. Record results in
the ledger history or on the pull request, never in this file. "The page" is
`docs/05-security-compliance-responsible-ai/teams-meeting-policy-baseline.md`.

## Phase 1: Setup

- [X] T001 Confirm a clean start and the next free source, decision and diagram IDs in `docs/12-appendix/source-register.md`, `docs/12-appendix/decision-log.md` and `docs/12-appendix/diagram-index.md`; log the result with `gates.py log`. If DR-153, S-674, D-05-27 or D-05-28 is taken, use the next free one in every later task. (FR-013, FR-015, FR-017)
  Check: `pwsh -File tools/validate-docs.ps1` reports 0 failures before any change.

## Phase 2: Foundational

- [X] T002 Re-verify S-571, S-633 and S-104 on Microsoft Learn and update their date, status and scope in `docs/12-appendix/source-register.md`; read the Teams meeting section of S-104 in full. In the same commit, align the dated Facilitator text that cites S-571 in `docs/12-appendix/engineering-projects.md` and `docs/12-appendix/revalidation-checklist.md`. If a page contradicts a value in the spec, stop and ask. (FR-015)
  Check: all three rows show the check date, and a search for the old S-571 date finds no stale status.

## Phase 3: User Story 1 – Configure and assign the policies (P1, MVP)

**Goal**: a platform owner can set up and assign one population from the page.
**Independent test**: quickstart V1, V5, V6, V9 to V11 and V13 to V15.

- [X] T003 [US1] Publish the page with the section 05 page structure, a one-sentence `length-justification` in its front matter and both diagrams, and make the new register check pass. (FR-001–006, FR-008–011, FR-013–017)
  - First add checks T1 to T4 and the checkbox half of T5 from `data-model.md` to `tools/validate-docs.ps1` and see T1 fail because the page is missing. Don't push that state.
  - Write the population rules, with the organizer rule for mixed meetings, per `data-model.md` Population.membership, Population.maintainer, Population.policy placeholder and Population.rank. Mark the general workforce and regulated region values "North Star default, adjustable", and say that sensitive roles take every stricter regional value. State the precedence rule: direct assignment, then group rank, then Global. Beside the values, state the two main privacy effects from `plan.md` Impact (Q37).
  - Write the values table for the 16 settings per `data-model.md` Setting value.setting name, Setting value.Microsoft default, Setting value.value per population and Setting value.stages. Use the values in FR-005 and the interim recap value from `research.md` R7. Where Learn states no default, write "not stated on Learn (date)" per FR-003. Next to the call values, say that a group call takes Copilot from the calling policy but transcription, recording and consent from the meeting policy (Q31).
  - Write the configuration table per `data-model.md` Setting configuration.setting name, Setting configuration.admin center path, Setting configuration.PowerShell cmdlet with parameter and value, Setting configuration.role, Setting configuration.license, Setting configuration.status with date and Setting configuration.sources. Use the "conflicting" consent status and the difference between Learn's pages on the meeting Copilot values from `research.md` R6, name Teams Reader as the role for checking (Q37), and use the "not stated on Learn" rule for roles from R5. Where Learn has no parameter, write "not documented on Learn".
  - Write the rationale table per `data-model.md` Setting rationale.setting name, Setting rationale.why, Setting rationale.trade-off, Setting rationale.deviate when, Setting rationale.approver and Setting rationale.privacy and retention. Say that an organization without works council or regulated regions may turn participant agreement Off, and link deviations to the exception process in `docs/04-governance-operating-model/approvals-and-exceptions.md` (Q37).
  - Write the assignment steps (export, create, both groups, direct assignments, confirm, Global last), how to confirm both groups and Global per `plan.md` Success and failure checks with the Activity log fallback (Q27), why the order differs from Microsoft's, the group limits, the test meeting per population with the transcript test for sensitive roles (Q32), and the recovery steps from `plan.md`. Include both timing rules from `plan.md` Rollout: finish at least two working days before the first wave, and before each later wave recheck the groups and look up every added member (Q35).
  - Describe the locked template with its Teams Premium fallback: it is applied automatically for sensitive roles, other organizers with Teams Premium can choose it, it needs Teams Premium for each organizer who uses it, and can't turn transcription off (Q37).
  - Write the Facilitator table per `data-model.md` Facilitator stage.stage and Facilitator stage.availability, with Foundation as a scoped pilot linked to the early-use rule in `docs/10-roadmap-maturity/capabilities-and-controls.md` (Q34), the AI council exception for sensitive roles, the setup steps and test from `plan.md` Rollout, and Planner tracking and PowerPoint creation marked preview with the check date (Q36).
  - Add the Mermaid diagram, `docs/05-security-compliance-responsible-ai/diagrams/teams-meeting-policy-baseline.drawio.svg` with a numbered **Steps** list beside it (Q37), both rows in `docs/12-appendix/diagram-index.md`, and every newly cited page in `docs/12-appendix/source-register.md`. Embed only registered icons.
  - Under Deferred detail, add one entry in the form `Deferred: <topic> (deepen in <place>)`: tenant group names, membership lists and assignment evidence, in the organization-specific annex (Q33).
  - Add the "Teams policy register items" section with one checkbox per setting to `docs/12-appendix/revalidation-checklist.md`.
  - Add a paragraph after the component table in `docs/12-appendix/traceability.md` that maps both diagrams to existing components, and add Facilitator, intelligent recap, the sensitive roles group and the regulated regions group to `docs/12-appendix/glossary.md`.
  Check: the validator passes; the first four rows of the quickstart's failure table, and deleting one checkbox, each fail with the named check on a throwaway copy. The traceability view names both diagram IDs, and the glossary defines all four terms.
- [X] T005 [US1] Link the page from `docs/05-security-compliance-responsible-ai/index.md`, and point the "Copilot in Teams meetings" row of `docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md` to it instead of issue #35. Add both links to check T5 in `tools/validate-docs.ps1` (Q37), and keep the row's own revalidation item in `docs/12-appendix/revalidation-checklist.md` consistent. (FR-012)
  Check: removing either link on a throwaway copy fails T5, and a search of `docs/` finds no "#35" deferral.
- [X] T006 [US1] Record the decisions, rejected alternatives and consequences as one decision record in `docs/12-appendix/decision-log.md`, including the spec's Q22 to Q25, Q27, Q32 and Q34, and cite it from the page. Add the topic to the one-home table in `docs/contributing.md`, and the page's deferred topic to its "Follow-up topics" table (Q33). (FR-017)
  Check: the validator accepts the new ID, sections and diagram IDs, and the follow-up row matches the page's deferred entry.
- [X] T007 [P] [US1] Extend the "Gate comparison of tenant Copilot settings" item in `docs/12-appendix/engineering-projects.md` to compare Teams policies with the page. (FR-017)
  Check: the portfolio checks P1 to P10 in the validator pass.
- [X] T013 [P] [US1] Add one row to the wave readiness checklist in `docs/07-adoption-change/adoption-strategy.md`: Teams policies, with the evidence the page asks for before a first and a later wave, linked to the page (Q35). (FR-008)
  Check: the validator resolves the link, and V15 can be answered from the row and the page.

## Phase 4: User Story 2 – Know what is retained (P2)

**Goal**: a reviewer can tell what is kept, where and for how long.
**Independent test**: quickstart V2, V3 and V12.

- [X] T008 [US2] Add the three-row matrix with a link to the Learn table, and the retention and privacy section, to the page. Follow `data-model.md` Meeting outcome.meeting value and Meeting outcome.results; cover every FR-007 point and link to the section 05 retention guidance and #31. Say that two Learn pages differ on who can start a transcript when the organizer's transcription is Off, and which one the page follows (Q32). Cover six edge cases from the spec (Q31): a group call, a 1:1 call that becomes a group call, an organizer who sets Copilot to *Off*, Facilitator in a mixed meeting, an external or unlicensed participant, and a town hall. Match the wording in both diagrams' descriptions. (FR-006, FR-007)
  Check: V2, V3 and V12 can be answered from the page alone, and the matrix agrees with both diagrams.
- [X] T009 [US2] Link the page from `docs/05-security-compliance-responsible-ai/compliance-and-privacy.md` and add that link to T5 in `tools/validate-docs.ps1`. (FR-012)
  Check: removing the link on a throwaway copy fails T5.

## Phase 5: User Story 3 – Explain it to employees and works councils (P3)

**Goal**: one plain-language message states what Copilot does in meetings and calls.
**Independent test**: quickstart V4 and V7.

- [X] T010 [US3] Add the "Copilot in your meetings and calls" template to `docs/07-adoption-change/communication-templates.md` per `data-model.md` Employee message.fields, link it to the page, change "eight templates" to nine wherever that page says it, and add the link to T5 in `tools/validate-docs.ps1`. Say when Copilot runs, whether a transcript is kept, what can be kept without one, who sees prompts and responses, that people are asked before a meeting is recorded or transcribed (Q37), that the organizer's setting applies to everyone, that a group call can be recorded or transcribed under the meeting policy although a 1:1 call can't, how an organizer turns Copilot off, and that this also turns off recording and transcription (Q31). (FR-012)
  Check: removing the link on a throwaway copy fails T5, and "eight" no longer describes the templates.
- [X] T011 [US3] Link the template from the works council part of `docs/07-adoption-change/change-management.md`. (FR-012)
  Check: V7 works in one click each way.

## Phase 6: Final checks

- [X] T012 Run every step of `specs/035-teams-meeting-policy-baseline/quickstart.md`, look at both rendered diagrams, and fix what fails in the files above. Log the results with `gates.py log`. (SC-001–005)
  Check: V1 to V15 give the expected results, the ledger check passes and `git diff --check` is clean.

## Phase 7: Review corrections

**Goal**: the consent wording matches the corrected design, and every check passes again.
**Independent test**: quickstart V4 and V16, and the works council row of its failure table.

- [ ] T014 Align the participant agreement wording in the page (mixed meetings, the rationale row and the Teams Rooms edge case) and in the "Copilot in your meetings and calls" message in `docs/07-adoption-change/communication-templates.md`, per `data-model.md` Employee message.fields and `research.md` R11. This replaces the "asked before" wording that T010 took from Q37: people are muted when recording or transcription starts and asked when they unmute, use the camera or share content; Teams Rooms, third-party video devices and phones in 1:1 calls are consented automatically and only notified. Keep participant agreement On in all three policies. In the same commit, add to the consequences of DR-153 in `docs/12-appendix/decision-log.md` that the policies bind our own people only, so another organization can still record. (FR-005, FR-007, FR-012, FR-017)
  Check: V4 gives the same answer from the page and the message, and a search of both files finds no statement that everyone is asked, or asked before recording starts. DR-153 agrees with the page's section on recordings by other organizations.
- [ ] T015 Run every step of `specs/035-teams-meeting-policy-baseline/quickstart.md` again, compare the page, the message and check T5 with the corrected FR-007, FR-008 and FR-012, and fix what fails in the files above. Log the results with `gates.py log`. (FR-007, FR-008, FR-012, SC-001–005)
  Check: V1 to V16 give the expected results, every row of the failure table fails as named on a throwaway copy, the ledger check passes and `git diff --check` is clean.

## Dependencies and order

T001 → T002 → T003 → T005 → T006 (the validator file is shared, so T003, T005, T009
and T010 run one after another). T004 is retired: its work is in T003 (Q26).
T007 and T013 can run alongside T005 to T011 once T003 is done, and must finish
before T012 (Q30, Q35). After T006:
T008 → T009, then T010 → T011, then T012. After the corrected design is approved:
T014 → T015.

**Parallel example**: T007 and T013 with T006, because they edit different files.

**Strategy**: US1 is the smallest useful version, but the pull request is merged
only when all three stories are done. T003 is the largest task because the
validator accepts a section 05 page only with both diagrams, their index rows and
registered sources, and because the revalidation entries, traceability view and
glossary ship with the page.
