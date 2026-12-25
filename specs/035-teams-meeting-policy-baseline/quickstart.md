# Quickstart: validate the Teams policy baseline

You need the repository, Python 3, PowerShell 7 and a Markdown viewer that renders
Mermaid. No tenant is needed. From the repository root:

```sh
python3 .specify/extensions/agentic/scripts/python/gates.py check --feature-dir specs/035-teams-meeting-policy-baseline
pwsh -File tools/validate-docs.ps1
git diff --check
```

Expected: the ledger is consistent, 0 failures, no new warnings, no whitespace errors.

## The check fails when it should

In a throwaway copy, make each change alone, run the validator and expect the named
failure. Then restore the file.

| Change | Expected failure |
|---|---|
| Rename the values table heading | T1 |
| Repeat the values table heading with a second table that has a different value for one setting; then do the same for the configuration and rationale headings | T1, naming the repeated heading, each time |
| Add a second table under the values table heading | T1 |
| Empty one cell in the rationale table | T2, naming the setting |
| Delete the "Call recording" row from the configuration table | T3 |
| Remove the date from one Status cell | T4 |
| Delete one checkbox, then separately the link in the section 05 index and the link in compliance and privacy | T5 |
| In the works council section of change management, remove the link to the employee message, then separately point it to another heading | T5, both times |

## Reader checks

| # | Try this, using only the new page unless stated | Expected |
|---|---|---|
| V1 | As a platform owner, write down everything needed to configure and assign the regulated regions population. | Every policy, value, path, command, role, rank and check is on the page (SC-004). |
| V2 | For each population, answer from the matrix alone: Copilot during, Copilot after, transcript saved? | Matches the [outcome table](data-model.md#meeting-outcomes) (SC-003). |
| V3 | As a compliance reviewer, list what is kept when no transcript is saved. | Copilot prompts and responses under Purview retention, Facilitator notes, and AI summaries where the recap value doesn't prevent them (FR-007). |
| V4 | A regulated-region employee joins a general workforce meeting. What applies? Compare the complete exception list on the baseline page and in the section 07 employee message. | The organizer's setting. When a transcript or recording starts, the employee is muted and is asked when they want to unmute, use the camera or share content. Both texts say that Teams automatically records agreement and only notifies Teams Rooms, supported third-party video devices and people who join a one-to-one call by phone if participant agreement applies. Phone dial-ins to meetings and group calls are asked when agreement applies. Neither text implies that one-to-one recording is on. |
| V5 | A person is in both custom groups while an assignment is still rolling out. One general workforce user has an old conflicting direct assignment, a second has none but belongs to an older group with its own meeting, events or calling policy, and a third already gets Global. The template policy that a Teams Premium organizer outside the sensitive roles gets hides the sensitive meeting template. | Both groups are confirmed before changing Global; the overlapping member gets the sensitive roles policy. The legacy direct assignment is exported and removed after the group assignments complete; the older group is found in the exported group assignments and the user's `PolicySource`, and is resolved in the same step, for all three policy types. Removing its assignment is preferred; if its shared policy is edited instead, its values are exported and everyone who gets it is checked first. The third user needs no change. An AI council-approved exception stays, also when only some members of an older group have one. The hidden template is shown in that policy, or in step 6 if the policy is Global, without becoming the default there. Leaving a conflicting direct or older group assignment in any population fails confirmation, even if a sampled user already gets the expected policy. |
| V6 | Trace the sensitive roles group through Foundation, a wave and an exception for Facilitator. | Not available at any stage without AI council approval. |
| V7 | As a change manager, start at change management's works council section. | One link reaches the message, and the message links to the baseline. |
| V8 | Compare the two diagrams, in normal view and grayscale. | Same three rows, same outcomes, readable without color. |
| V9 | Read all 16 settings for more than one recommended value, or for a missing reason, trade-off or deviation rule. | None (SC-002). The general workforce and regulated region values are marked "North Star default, adjustable", and deviations link to the section 04 exception process (Q37). |
| V10 | Search the page for real tenant, group or policy names. | Placeholders only (FR-016). |
| V11 | As a platform owner, confirm both groups before changing Global: once with the assignments in the Activity log, once without. | With the log: *Completed*, no errors, the expected number of users, then one test user per group. Without it: every member. In both cases, recheck direct and older group assignments for every policy type and all three populations, and compare the values of both groups' policies with the values table; an unresolved conflict keeps Global unchanged and the wave paused. After changing Global, use general workforce test users whose conflicting direct or older group assignment was removed if possible; no custom policy is returned, so the Global meeting, events and calling values are read directly and compared (Q27). One passing user isn't enough. One test meeting and one 1:1 test call per population confirm the promised results. With the template rolled out, a test on a supported client shows that a Teams Premium organizer outside the sensitive roles can select it without getting it by default, and that a new meeting of a sensitive-role organizer with Teams Premium has it applied with *Allow Copilot* locked. |
| V12 | Look up nine cases: a group call, a 1:1 call that becomes a group call, an organizer who sets Copilot to *Off*, Facilitator in a mixed meeting, an external or unlicensed participant, an external participant under compliance recording, a 1:1 call with a trusted organization, a meeting started from a room account, and a town hall. | The page answers each as the spec's [edge cases](spec.md#edge-cases) do. The section 07 message covers the group call, the organizer's *Off* (Q31) and both recordings by another organization. |
| V13 | Walk through the sensitive-role transcription test and the separate *During and after the meeting* test for a sensitive-role organizer without the locked template (including without Teams Premium). | The page explains the Learn disagreement (Q32). The same eligible tester can start transcription in the general workforce control but not in either sensitive-role meeting. The same licensed participant can use Copilot in the control once transcription starts but not in the unlocked sensitive-role test. A failed control is inconclusive, and a failed or inconclusive required test keeps the wave paused. The employee message describes the same unlocked outcome. |
| V14 | As a platform owner, set up Facilitator at Foundation, with named members in a region the works council has cleared and in one it hasn't, then for a wave with a region it hasn't cleared. | Foundation is a scoped pilot for named, licensed AI council and program team members under the Controlled pilot controls, with a link to section 10. The Facilitator table and the setup steps agree: named members in the cleared region take part, and those in the uncleared region and in sensitive roles don't. The steps say who the group leaves out and how to test it. Planner tracking and PowerPoint creation are marked preview with a date (Q34, Q36). |
| V15 | As a program lead, open the wave readiness checklist in adoption strategy and decide whether a first and a later wave may launch. | One row asks for the Teams policy evidence and links to the page. The page says: two working days before the first wave; before each later wave, recheck the groups and look up every added member (Q35). |
| V16 | As a platform owner, undo a full rollout in which three direct assignments and one older group assignment were removed, one shared policy was edited, one direct assignment was added for an exception, and the template was shown in one template policy. One more user has both changes for the same policy type: their direct assignment was removed and another one was added for an exception. Repeat with all assignments restored but one Global value, then one shared policy value, still set to its rollout value. | Every rollout step has an undo step: Global, removed and added direct assignments, edited shared policies, group assignments and ranks (new ones removed first, then the old ones restored from the highest rank), template policy with its hidden templates and default, Facilitator availability and changed Loop or notes settings. The user with both changes ends on the exported policy after one change, without falling back to a group policy or Global in between. Before resuming, compare the Global and edited shared policy values, the template policies and the restored assignments with the export. Check effective policies for users with a restored or removed direct assignment, every member of a changed older group, and one user per population, including the general workforce. A mismatched Global or shared policy value keeps the wave paused even when all assignments match (FR-008). |

Record the results in the ledger history or on the pull request, not in `tasks.md`.
A static check doesn't prove how a tenant behaves; the page's own test-meeting step
does that.
