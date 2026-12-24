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
| Empty one cell in the rationale table | T2, naming the setting |
| Delete the "Call recording" row from the configuration table | T3 |
| Remove the date from one Status cell | T4 |
| Delete one checkbox, then separately the link in the section 05 index and the link in compliance and privacy | T5 |

## Reader checks

| # | Try this, using only the new page unless stated | Expected |
|---|---|---|
| V1 | As a platform owner, write down everything needed to configure and assign the regulated regions population. | Every policy, value, path, command, role, rank and check is on the page (SC-004). |
| V2 | For each population, answer from the matrix alone: Copilot during, Copilot after, transcript saved? | Matches the [outcome table](data-model.md#meeting-outcomes) (SC-003). |
| V3 | As a compliance reviewer, list what is kept when no transcript is saved. | Copilot prompts and responses under Purview retention, Facilitator notes, and AI summaries where the recap value doesn't prevent them (FR-007). |
| V4 | A regulated-region employee joins a general workforce meeting. What applies? | The organizer's setting. The employee is asked before a transcript or recording starts. Both the page and the section 07 message say so. |
| V5 | A person is in both custom groups, another has an old direct assignment, and a group assignment is still rolling out. | The first gets the sensitive roles policy. The second keeps the direct assignment until it is removed. Global stays unchanged until both groups are confirmed, and the page says why that differs from Microsoft's order. |
| V6 | Trace the sensitive roles group through Foundation, a wave and an exception for Facilitator. | Not available at any stage without AI council approval. |
| V7 | As a change manager, start at change management's works council section. | One link reaches the message, and the message links to the baseline. |
| V8 | Compare the two diagrams, in normal view and grayscale. | Same three rows, same outcomes, readable without color. |
| V9 | Read all 16 settings for more than one recommended value, or for a missing reason, trade-off or deviation rule. | None (SC-002). The general workforce and regulated region values are marked "North Star default, adjustable", and deviations link to the section 04 exception process (Q37). |
| V10 | Search the page for real tenant, group or policy names. | Placeholders only (FR-016). |
| V11 | As a platform owner, confirm both groups before changing Global: once with the assignments in the Activity log, once without. | With the log: *Completed*, no errors, the expected number of users, then one test user per group. Without it: every member. A general workforce user shows no custom policy, so Global is read directly (Q27). |
| V12 | Look up six cases: a group call, a 1:1 call that becomes a group call, an organizer who sets Copilot to *Off*, Facilitator in a mixed meeting, an unlicensed participant, and a town hall. | The page answers each as the spec's [edge cases](spec.md#edge-cases) do. The section 07 message covers the group call and the organizer's *Off* (Q31). |
| V13 | In a sensitive-role meeting, a general workforce user tries to start a transcript. What happens, and how is it confirmed? | Nobody can start one. The page says that two Learn pages differ and gives the test to run before the wave (Q32). |
| V14 | As a platform owner, set up Facilitator at Foundation, then for a wave with a region the works council hasn't cleared. | Foundation is a scoped pilot for named, licensed AI council and program team members under the Controlled pilot controls, with a link to section 10. The steps say who the group leaves out and how to test it. Planner tracking and PowerPoint creation are marked preview with a date (Q34, Q36). |
| V15 | As a program lead, open the wave readiness checklist in adoption strategy and decide whether a first and a later wave may launch. | One row asks for the Teams policy evidence and links to the page. The page says: two working days before the first wave; before each later wave, recheck the groups and look up every added member (Q35). |

Record the results in the ledger history or on the pull request, not in `tasks.md`.
A static check doesn't prove how a tenant behaves; the page's own test-meeting step
does that.
