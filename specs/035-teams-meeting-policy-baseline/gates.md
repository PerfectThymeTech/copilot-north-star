---
feature: 035-teams-meeting-policy-baseline
issue: 35
awaiting: agent
clarify: passed
clarify_rounds: 4
plan: done
tasks: done
analyze: passed
analyze_passes: 6
accepted_risks: 0
approval: approved
approved_by: marvinbuss
implement: done
converge: pending
converge_passes: 0
converge_gap_passes: 0
review_rounds: 0
updated: 2026-12-24
---

# Gate ledger: 035-teams-meeting-policy-baseline

This file records the human-gated loops for this feature. Agents update the
front matter with `.specify/extensions/agentic/scripts/python/gates.py`, and
the `SDD gates` CI check reads it before merge. Don't mark a gate as passed
on the human's behalf.

| Key | Meaning |
| --- | --- |
| `awaiting` | Who must act next: `human` (open questions), `agent`, or `none` |
| `clarify` | `passed` only when a fresh clarify scan finds **no** remaining questions |
| `analyze` | `passed` only when a fresh analyze pass reports **no** unresolved findings |
| `accepted_risks` | LOW/MEDIUM analyze findings that the human explicitly accepted (listed below) |
| `approval` | The human approved the plan and tasks for implementation |
| `converge` | `/speckit-converge` reported `Converged` |
| `converge_gap_passes` | Nonconverging passes since the last explicit answer to the converge gate, across sessions |
| `review_rounds` | Rounds of automated review triage on the pull request (decisions are in the PR's triage summary comments) |

## Accepted risks

<!-- One bullet per accepted finding: `- <ID> (<SEVERITY>) <summary> — accepted by @user on YYYY-MM-DD: <reason>` -->

## History

- 2026-12-24 — specified from issue #35; facts re-checked on Microsoft Learn 2026-12-24; 3 markers left for clarify
- 2026-12-24 — clarify round 1: 11 question(s) posted (presentation P60-C1, spec revision 38a3fc3)
- 2026-12-24 — resumed on the P60-C1 reply (PR #60 issuecomment-8031215513); scope compared with issue #35, the reply, artifacts and the diff: high-risk track unchanged, one edge case (mixed meetings) added
- 2026-12-24 — clarify round 1: 11 answered, 0 deferred (@marvinbuss, PR #60 issuecomment-8031215513)
- 2026-12-24 — round 1 record: frozen list P60-C1 at 9c8975d (specs/035-teams-meeting-policy-baseline/questions.md); answers integrated in cbf258a; Q6 reopened because participant agreement follows the organizer
- 2026-12-24 — clarify round 2: 6 question(s) posted (presentation P60-C2, spec revision 49f140c): Q12 to Q17; Q17 replaces the meeting half of Q6
- 2026-12-24 — resumed from PR comment 8031545409 (P60-C2); compared issue #35 with the spec and full diff: scope and high-risk track unchanged
- 2026-12-24 — clarify round 2: 6 answered, 0 deferred
- 2026-12-24 — round 2 rescan: intelligent recap without a saved transcript and Facilitator for sensitive roles have no value; both affect privacy, so they go to round 3
- 2026-12-24 — clarify round 3: 2 question(s) posted as P60-C3 (spec revision 044f016)
- 2026-12-24 — resumed from PR comment 8032746267 (P60-C3); compared issue #35 with the spec and full diff: scope and high-risk track unchanged
- 2026-12-24 — clarify round 3: 2 answered, 0 deferred
- 2026-12-24 — round 3 rescan: membership of the sensitive roles group and availability of the locked template have no value; both decide who gets which privacy setting, so they go to round 4
- 2026-12-24 — clarify round 4: 2 question(s) posted as P60-C4 (spec revision 11d87af)
- 2026-12-24 — resumed: clarify round 4 answers (PR #60 comment 8034684471). Scope compared with issue #35, spec and full diff: unchanged, high-risk track kept, no approved design yet
- 2026-12-24 — clarify round 4: 2 answered, 0 deferred (P60-C4, PR #60 comment 8034684471)
- 2026-12-24 — round 4 rescan: 3 gaps (Q22 expiry, Q23 regulated group membership, Q24 voice and face enrollment) recorded with the recommended option, decided by @marvinbuss's advance acceptance in PR #60 comment 8034684471
- 2026-12-24 — clarify passed after 4 round(s); fresh scan found no remaining questions
- 2026-12-24 — spec corrected while planning: the Q23 regulated regions group covers every user, licensed or not, because the meeting value follows the organizer; roles for Facilitator and AI-generated notes and group assignment limits added. clarify reopened
- 2026-12-24 — clarify passed: Q23 stays the recommended option under the advance acceptance in PR #60 comment 8034684471; no other gap found
- 2026-12-24 — plan created or updated
- 2026-12-24 — tasks created or updated
- 2026-12-24 — analyze pass 1 started
- 2026-12-24 — analyze pass 1: 3 finding(s) posted as questions (P60-A1: Q25 covers O1 and O2, Q26 covers C1); no CRITICAL or HIGH findings; 17 of 17 requirements and 5 of 5 success criteria have tasks; size within limits. The advance acceptance in comment 8034684471 covered the clarify rescan, so these are asked
- 2026-12-24 — resumed on the P60-A1 reply (PR #60 issuecomment-8035686072). Compared issue #35, the reply, the artifacts and the full diff: scope and high-risk track unchanged, no approved design yet
- 2026-12-24 — analyze pass 1: 2 answered (@marvinbuss, PR #60 issuecomment-8035686072): Q25 A (groups first, Global last) resolves O1 and O2; Q26 A (T004 moves into T003) resolves C1. He also confirmed Q22 to Q24 and stated that this is not approval to implement. Frozen list P60-A1 at 1444b75 (design revision 20c226c)
- 2026-12-24 — clarify, plan, tasks and analyze reopened: Q25 changes FR-008, the plan and the design; Q26 changes the tasks
- 2026-12-24 — clarify passed: rescan after Q25 found no remaining questions; FR-010 and FR-013 wording aligned with Q7 and Q9, no value changed; requirements checklist 16 of 16
- 2026-12-24 — plan updated for Q25: groups first, Global last; recovery restores Global first
- 2026-12-24 — tasks updated: T003 takes over T004 (Q26), T006 records Q25; T004 is retired, 11 tasks
- 2026-12-24 — analyze pass 2 on 71ce634: O1, O2 and C1 fixed; 17 of 17 requirements covered, size within limits; 1 finding (V1, MEDIUM: the plan's success check can't confirm group completion and misreads Global) posted as Q27, presentation P60-A2
- 2026-12-24 — resumed on the P60-A2 reply (PR #60 issuecomment-8037976602). Compared issue #35, the reply, the artifacts and the full diff: scope and high-risk track unchanged, no approved design yet
- 2026-12-24 — analyze pass 2: 1 answered (@marvinbuss, PR #60 issuecomment-8037976602): Q27 A (Activity log, then one test user per group, with a member-by-member fallback; read Global itself) resolves V1. Frozen list P60-A2 at c72a637 (design revision 71ce634)
- 2026-12-24 — clarify, plan, tasks and analyze reopened: Q27 is recorded in the spec and changes the plan, research, tasks and quickstart
- 2026-12-24 — clarify passed: rescan after Q27 found no remaining questions; one scenario's wording aligned with FR-008, no requirement or value changed; requirements checklist 16 of 16
- 2026-12-24 — plan updated for Q27: both groups are confirmed in the Activity log, with a member-by-member fallback; Global is read directly; members added before later waves are looked up one by one
- 2026-12-24 — tasks updated for Q27: T003 names the confirmation steps, T006 records Q27, T012 runs V11; still 11 tasks
- 2026-12-24 — analyze pass 3 on 572a0ab: 3 finding(s) posted as questions (F1 HIGH, G1 MEDIUM, O3 LOW; Q28 to Q30, presentation P60-A3). Round 2 (P60-A2) is preserved at 572a0ab
- 2026-12-24 — resumed on the P60-A3 reply (PR #60 issuecomment-8038227279). Compared issue #35, the reply, the artifacts and the full diff: scope and high-risk track unchanged, no approved design yet
- 2026-12-24 — analyze pass 3: 3 answered (@marvinbuss, PR #60 issuecomment-8038227279): Q28 A resolves F1, Q29 A resolves G1, Q30 A resolves O3. The comment comes from the maintainer's account and says his coordinating Copilot session posted it under his standing instruction to apply all recommended options. Applied as fixes only: no risk accepted, no policy value changed. It states that it is not implementation approval, so approval needs his own explicit reply. Frozen list P60-A3 at 218bbb9 (design revision 572a0ab)
- 2026-12-24 — plan, tasks and analyze reopened: Q29 changes the plan's source table; Q28 and Q30 reword the tasks
- 2026-12-24 — plan updated for Q29: traceability view and glossary ship with the page
- 2026-12-24 — tasks updated: T003 names every field from the data model and adds the traceability view and glossary; T007 finishes before T012; still 11 tasks
- 2026-12-24 — analyze pass 4 on 80701a7: 3 finding(s) posted as questions (E1 MEDIUM, I1 MEDIUM, D1 LOW; Q31 to Q33, presentation P60-A4). F1, G1 and O3 are fixed. Round 3 (P60-A3) is preserved at 80701a7
- 2026-12-24 — resumed on the P60-A4 reply (PR #60 issuecomment-8038452767). Compared issue #35, the reply, the artifacts and the full diff: scope and high-risk track unchanged, no approved design yet
- 2026-12-24 — analyze pass 4: 3 answered (@marvinbuss, PR #60 issuecomment-8038452767): Q31 A resolves E1, Q32 A resolves I1, Q33 A resolves D1. The comment comes from the maintainer's account and says his coordinating Copilot session posted it under his standing instruction. Applied as fixes only: no risk accepted, no policy value changed. It states that it is not implementation approval. It also asks for a full cross-check in the next pass. Frozen list P60-A4 at 10a1634 (design revision 80701a7)
- 2026-12-24 — clarify, plan, tasks and analyze reopened: Q32 corrects a spec edge case and FR-006, and changes the plan; Q31 and Q33 reword the tasks
- 2026-12-24 — clarify rescan after Q31 to Q33: no contradiction and no new question; plan and tasks rechecked against the changed spec, with two companion edits (follow-up row in the plan's source table, Q32 in T006)
- 2026-12-24 — analyze pass 5 on bf4a0df: full cross-check of 17 requirements, 13 edge cases, 5 success criteria, the data model and docs/contributing.md. 9 finding(s) posted as 4 questions (I2, E2 to E6 MEDIUM; E7, C2, V2 LOW; Q34 to Q37, presentation P60-A5). E1, I1 and D1 are fixed. Round 4 (P60-A4) is preserved at 10a1634. Size: 11 tasks, 3 story phases, largest 4, no limit exceeded
- 2026-12-24 — resumed on the P60-A5 reply (PR #60 issuecomment-8038756999). Compared issue #35, the reply, the artifacts and the full diff: scope and high-risk track unchanged, no approved design yet
- 2026-12-24 — analyze pass 5: 4 answered (@marvinbuss, PR #60 issuecomment-8038756999): Q34 A resolves I2, Q35 A resolves E2 and E3, Q36 A resolves E4, Q37 A resolves E5, E6, E7, C2 and V2. The comment comes from the maintainer's account and says his coordinating Copilot session posted it under his standing instruction. Applied as fixes only: no risk accepted, no policy value changed. It states that it is not implementation approval, and asks to list Q34 with Q22 to Q24 in the approval request so that he can still change it. Frozen list P60-A5 at 55d6178 (design revision bf4a0df)
- 2026-12-24 — clarify, plan, tasks and analyze reopened: Q34 to Q37 are recorded in the spec; Q34 to Q36 change the plan; all four reword or add tasks
- 2026-12-24 — clarify rescan after Q34 to Q37: the answers add no value and contradict no requirement; FR-010 is unchanged because Q34 explains how its Foundation value fits section 10; no new question. Plan and tasks rechecked: one new task (T013), 12 in total
- 2026-12-24 — Q37 A completed: T003 also names three points its requirements already state (precedence rule in FR-008, template choice for other organizers in FR-009, AI council exception in FR-010), and the data model names the consent point of T010. No requirement or value changed
- 2026-12-24 — analyze pass 6 on design revision 9f38e4b: 0 findings. Rechecked 17 requirements, 13 edge cases, 5 success criteria, data model fields, task order, planned pushes and size (12 tasks, no limit exceeded), and the North Star pages on stages, exceptions, licensing, controls and waves
- 2026-12-24 — analyze passed after 6 pass(es); waiting for approval
- 2026-12-24 — approval question Q38 posted as P60-A6 on design revision 9f38e4b
- 2026-12-24 — approved for implementation by @marvinbuss (PR #60 issuecomment-8039543225): explicit approve and P60-A6 Q38 A for design revision 9f38e4b, confirming Q22, Q23, Q24 and Q34 and the Q28 to Q37 answers. Posted by the Copilot app from his account; the comment says he was asked directly and made this decision
- 2026-12-24 — compared issue #35, the approval comment, the approved design at 9f38e4b and the full diff: spec, plan, tasks, data model, research and quickstart unchanged since approval; scope and high-risk track unchanged; no unchecked checklist item
- 2026-12-24 — implement session: T001-T001 (Phase 1: Setup)
- 2026-12-24 — T001: clean start on main 39548f5 (0 commits behind). validate-docs.ps1 reports 0 failures and 0 warnings before any change. Highest IDs in use: S-673, DR-152, D-05-26. DR-153, S-674, D-05-27 and D-05-28 are free, and no other open pull request adds content (only Dependabot #58), so later tasks keep the planned IDs. The new page does not exist yet
- 2026-12-24 — paused after T001: Phase 1: Setup done
- 2026-12-24 — resumed: T002; scope recheck: issue #35 unchanged; spec, plan, research, data model and quickstart unchanged since approved 9f38e4b; T002 is approved work, no new impact
- 2026-12-24 — implement session: T002-T002 (Phase 2: Foundational)
- 2026-12-24 — T002: S-571, S-633 and S-104 re-verified on Microsoft Learn on 2026-12-24; all stay verified and none contradicts a spec value. S-571 (updated 2026-12-09): Planner tracking and PowerPoint creation are preview. S-633 (updated 2026-11-25): four Copilot values and the Microsoft default unchanged. S-104 (updated 2026-12-08), read in full: it has no Teams meeting section, so T003 cites S-633 for retention of meeting prompts and responses, and S-104 only for the retention location and processing. No old S-571 date remains in docs/.
- 2026-12-24 — paused after T002: Phase 2: Foundational done
- 2026-12-24 — resumed: T003; scope recheck: issue #35 unchanged; spec, plan, research, data model and quickstart unchanged since approved 9f38e4b; the diff adds only T002's source dates; T003, T005, T006, T007 and T013 are approved work, no new impact
- 2026-12-24 — implement session: T003-T013 (Phase 3: User Story 1; T003, T005, T006, T007, T013)
- 2026-12-24 — T003 done: page, D-05-27, D-05-28, 27 source rows (S-674 to S-700), 16 revalidation items, traceability and glossary; validator 0 failures; on a throwaway copy the renamed values heading failed T1, empty trade-off T2, missing row T3, missing date T4, deleted checkbox T5
- 2026-12-24 — T005 done: section 05 index and settings register link the page; T5 checks both links. Removing either link on a throwaway copy fails T5; no #35 deferral is left in docs/; validator 0 failures, 0 warnings
- 2026-12-24 — T006 done: DR-153 records the values, Q22 to Q25, Q27, Q32 and Q34 with rejected alternatives; page cites it and names voice and face enrollment as a separate decision (S-701); one-home and follow-up rows added, the latter matching the page's deferred entry; validator 0 failures, 0 warnings
- 2026-12-24 — T007 done: the gate comparison item in engineering-projects.md covers Teams policies and links the page; without a drift tool a Teams Reader compares values and assignments by hand; portfolio checks P1 to P10 pass, validator 0 failures, 0 warnings
- 2026-12-24 — T013 done: one Teams policies row in the wave readiness checklist names the first-wave and later-wave evidence and links the page's assignment steps, with the confirmation steps right after; V15 can be answered from the row and the page; validator resolves the file link, anchor checked by script, 0 failures, 0 warnings
- 2026-12-24 — paused after T013: Phase 3: User Story 1 done
- 2026-12-24 — resumed: T008; scope recheck: issue #35 unchanged; spec, plan, research, data model and quickstart unchanged since approved 9f38e4b; T008 and T009 are approved work, no new impact
- 2026-12-24 — implement session: T008-T009 (Phase 4: User Story 2)
- 2026-12-24 — T008: matrix, retention section and six edge cases added to the page. V2, V3 and V12 answered from the page alone; the matrix agrees with data-model.md Meeting outcomes, D-05-27 and D-05-28; validator 0 failures, 0 warnings; new anchors resolve. Re-read on Learn: S-633, S-674, S-675, S-684, S-571, S-691, S-678, S-104. Two facts corrected or added without changing a North Star value: Microsoft default for Meeting recording is On in the Global policy (S-676), not 'not stated' (FR-003), also in the revalidation checklist; Facilitator isn't supported in external meetings (S-571)
- 2026-12-24 — T009: compliance-and-privacy.md links to the page's retention section and in Related sections; T5 entry added. T5 failed before the link was added, passes with it, and fails again on a throwaway copy without it; validator 0 failures, 0 warnings
- 2026-12-24 — paused after T009: Phase 4: User Story 2 done
- 2026-12-24 — resumed: T010; scope recheck: issue #35 unchanged; spec, plan, research, data model and quickstart unchanged since approved 9f38e4b; T010 and T011 are approved work, no new impact
- 2026-12-24 — implement session: T010-T011 (Phase 5: User Story 3)
- 2026-12-24 — T010 done: T5 failed before the template existed, passes with it, and fails again with the link removed on a throwaway copy; 'eight' now only describes Microsoft's premade email templates. Consent wording made exact against S-679 in the message and the baseline page: people are asked before they are recorded or transcribed, not before the recording starts. No value changed. Validator 0 failures, 0 warnings
- 2026-12-24 — T011 done: V7 passes: one link from the works council section reaches the message (anchor checked by script) and the message links to the baseline page. V4 passes: page and message both give the organizer rule and the consent prompt. The V12 group call and organizer Off cases are in the message. Validator 0 failures, 0 warnings
- 2026-12-24 — paused after T011: Phase 5: User Story 3 done
- 2026-12-24 — resumed: T012; scope recheck: issue #35 unchanged; spec, plan, research, data model and quickstart unchanged since approved 9f38e4b; tasks differ only in ticks; no new impact
- 2026-12-24 — implement session: T012 (Phase 6: Final checks)
- 2026-12-24 — T012 done: quickstart V1-V15 checked on the final text. V1-V7 and V10-V15 as expected. V8: D-05-27 and D-05-28 rendered and read in color and grayscale; three rows, outcomes match the matrix. Two gaps found and fixed: the Intelligent recap row in the rationale table gave a planned state change instead of a deviation rule (V9, FR-004), and D-05-28 lacked the Purview icon the plan names (registered glyph added, with legend and step 3). Validator: 0 failures, 0 warnings. Negative checks T1-T5 each fail with the named check. New anchors verified by script
- 2026-12-24 — implementation complete: scope rechecked against the final diff; issue, spec, plan, data model, quickstart and research unchanged since 9f38e4b, tasks differ only in ticks; every changed docs page is named in the plan or tasks
