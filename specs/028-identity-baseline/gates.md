---
feature: 028-identity-baseline
issue: 28
awaiting: agent
clarify: passed
clarify_rounds: 3
plan: done
tasks: done
analyze: passed
analyze_passes: 2
accepted_risks: 0
approval: approved
approved_by: marvinbuss
implement: done
converge: converged
converge_passes: 1
converge_gap_passes: 0
review_rounds: 9
updated: 2026-12-17
---

# Gate ledger: 028-identity-baseline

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

- 2026-12-13 — specified from issue #28; facts checked on Microsoft Learn 2026-12-13
- 2026-12-13 — clarify round 1: 5 question(s) posted
- 2026-12-14 — clarify round 1: 5 answered, 0 deferred
- 2026-12-14 — clarify round 2: 5 question(s) posted
- 2026-12-14 — clarify round 2: 5 answered, 0 deferred
- 2026-12-14 — clarify round 3: 2 question(s) posted
- 2026-12-14 — clarify round 3: 2 answered, 0 deferred
- 2026-12-14 — clarify passed after 3 round(s); fresh scan found no remaining questions
- 2026-12-14 — plan created or updated
- 2026-12-14 — tasks created or updated
- 2026-12-14 — analyze pass 1: 1 finding(s) posted as questions
- 2026-12-14 — analyze pass 1: @marvinbuss chose Q1 A (PR #53, comment 7715521044); resolved I1 and refreshed the design and T003 before reanalysis
- 2026-12-14 — analyze passed after 2 pass(es); waiting for approval
- 2026-12-14 — approved for implementation by @marvinbuss
- 2026-12-14 — implement session: T001–T001 (Phase 1: Setup)
- 2026-12-14 — paused after T001: Phase 1: Setup done
- 2026-12-15 — resumed: T002
- 2026-12-15 — implement session: T002–T002 (Phase 2: Foundational prerequisites)
- 2026-12-15 — paused after T002: Phase 2: Foundational prerequisites done
- 2026-12-15 — resumed: T003
- 2026-12-15 — implement session: T003–T006 (Phase 3: User Story 1 — Configure the policies (P1, MVP))
- 2026-12-15 — T003–T006: V1 and V3 document walkthroughs complete; I1 and I2 negative cases failed as expected, restored validator clean. No tenant test. DR-145 follows DR-144 on main; check parallel decision IDs on merge.
- 2026-12-15 — paused after T006: Phase 3: User Story 1 — Configure the policies (P1, MVP) done
- 2026-12-15 — resumed: T007
- 2026-12-15 — implement session: T007–T008 (Phase 4: User Story 2 — Check access patterns (P2))
- 2026-12-15 — T007–T008: V2/V3 document walkthroughs checked subject, audience, policy and license cases. Both diagrams rendered in color and grayscale; editable labels match the SVG. No timed human review or tenant test.
- 2026-12-15 — paused after T008: Phase 4: User Story 2 — Check access patterns (P2) done
- 2026-12-15 — resumed: T009
- 2026-12-15 — implement session: T009–T011 (Phase 5: User Story 3 — Approve roles and activation (P3))
- 2026-12-15 — T009–T011: V4 document walkthrough checked 33 operations, profile and rationale links, independent one-hour approvals and six blocked Global Administrator tasks on E3 without PIM. Validator clean. No tenant test.
- 2026-12-15 — paused after T011: Phase 5: User Story 3 — Approve roles and activation (P3) done
- 2026-12-15 — resumed: T012
- 2026-12-15 — implement session: T012–T014 (Phase 6: User Story 4 — Route consent requests (P3))
- 2026-12-15 — T012–T014: V5 document walkthrough verified both rendered section 06 links, section 08 policy and readiness references, ordinary and Graph grant roles, and no grant on missing approval or expiry. I3 rejected broken profiles, missing rationale, incorrect consent settings and incomplete evidence. Restored validator clean. No tenant test.
- 2026-12-15 — paused after T014: Phase 6: User Story 4 — Route consent requests (P3) done
- 2026-12-15 — resumed: T015
- 2026-12-15 — implement session: T015–T016 (Phase 7: Polish and cross-cutting checks)
- 2026-12-15 — T015–T016: I4 caught the missing connector link independently, bad anchors and both legacy tables. V1–V6 document walkthroughs covered 9 policies, 4 license cases, 33 operations, 9 consent settings and 28 rationale keys. Both diagrams legible in grayscale; 35 SVG labels match the editable source. Rechecked Learn evidence. Validator passed without warnings. Timed human review and tenant sign-ins not tested.
- 2026-12-15 — implementation complete
- 2026-12-15 — converged after 1 pass(es); tests green
- 2026-12-15 — T001 evidence, moved from the approved task in tasks.md: on 2026-12-14 at `5e9cd1c` the validator passed (0 failures, 0 warnings); #24 (PR #51) and #25 (PR #52) did not change the topic lookup (section 04 owns agent lifecycle, 05 identity and consent, 06 connector and MCP procedures, 08 the identity runbook). The registers ended at S-592, D-05-22 and DR-144, and PR #54 already used S-593–617, D-05-23/24 and DR-145, so this feature planned S-618+, D-05-25 (generic), D-05-26 (product-specific) and DR-146/147/148 (unreserved; rechecked before each register).
- 2026-12-15 — review round 1: 4 applied, 0 rejected, 0 escalated
- 2026-12-15 — review evidence: checked S-115 and S-657 on Microsoft Learn; traced V6 rationale by policy setting, role task, PIM setting and consent setting against DR-145/146/147 and revalidation. I1 rejected a weakened admin grant, incorrect human-risk E3 fallbacks and altered scope, exclusions, grant and session fields; I2 rejected narrowed agent coverage. Restored docs validator passed with 0 failures and 0 warnings. No tenant test.
- 2026-12-15 — review round 2: 0 applied, 0 rejected, 2 escalated
- 2026-12-15 — review round 3: 3 applied, 0 rejected, 0 escalated
- 2026-12-15 — review round 4: 0 applied, 0 rejected, 2 escalated (triage round limit reached)
- 2026-12-15 — review round 5: 3 applied, 0 rejected, 0 escalated
- 2026-12-15 — review round 6: 0 applied, 0 rejected, 3 escalated (triage round limit reached)
- 2026-12-17 — review round 7: 3 applied, 0 rejected, 0 escalated
- 2026-12-17 — review round 8: 0 applied, 0 rejected, 2 escalated (triage round limit reached)
- 2026-12-17 — review round 9: 2 applied, 0 rejected, 0 escalated
