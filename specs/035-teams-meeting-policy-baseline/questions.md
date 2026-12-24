---
feature: 035-teams-meeting-policy-baseline
gate: analyze
round: 2
status: answered
presentation_id: P60-A2
---

# Open questions: analyze round 2

**Presentation ID: `P60-A2`** (design revision `71ce634`)

The agent paused because this decision needs a human. Answer it from any device
(GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot P60-A2 Q27: A`. Include the presentation ID `P60-A2`.
- **In a live agent session**, answer in chat when the agent asks.

`Q27: yes` or `Q27: recommended` accepts the recommendation. Short answers allow
ten words. Write `accept Q27: <reason>` to accept the finding as a known risk
instead. This list doesn't ask for approval to implement.

## Analysis scan

```json
{"revision": "71ce634", "pass": 2, "finding_ids": ["V1"]}
```

O1, O2 and C1 from pass 1 are fixed. V1 was already in the plan in pass 1 and was missed.

## Ready

## Q27: Confirming the group policies

**Question:** How should the platform owner confirm that both groups have their policies before changing Global? (V1, MEDIUM)

Why it matters: the order you chose in Q25 is only safe if this check is reliable. The
plan checks one test user per population with `Get-CsUserPolicyAssignment`, and that
falls short in two ways:

- One test user doesn't show that the assignment has reached everyone else in the group.
- The plan expects a policy name for the general workforce user too. Learn says the
  command returns nothing for a user on Global, so a correct setup would look like a failure.

**Recommended:** Option A: it covers the whole group without a script. The cost is relying
on Microsoft's status, and two Learn pages disagree on whether the log lists assignments
made with PowerShell, so the page needs a fallback.

| Option | Description |
| --- | --- |
| A | Use the Teams admin center's Activity log: every group assignment shows *Completed* without errors, for the expected number of users. Then check one test user per group. If the log doesn't list an assignment, check every member. For the general workforce, expect no custom policy and read the Global policy itself. |
| B | Check every member of both groups with PowerShell, one user at a time, and read the Global policy itself. Most certain, but slow for a large regulated regions group. |
| C | Accept as a known risk: keep the plan's check as it is (give a reason). |
| Short | Your own resolution (10 words or fewer) |

Depends on: none. Covers: [FR-008](spec.md#functional-requirements); V1 (MEDIUM) in
[the plan's success and failure checks](plan.md#risk-rollout-and-recovery) and T003.
Sources, read on 2026-12-24:
[Get-CsUserPolicyAssignment](https://learn.microsoft.com/en-us/powershell/module/microsoftteams/get-csuserpolicyassignment),
[policy assignment overview](https://learn.microsoft.com/en-us/microsoftteams/policy-assignment-overview#view-your-policy-assignments-in-the-activity-log) (log includes PowerShell group assignments),
[Activity log](https://learn.microsoft.com/en-us/microsoftteams/activity-log) (log leaves out PowerShell assignments).
Scope, premises and consequences: applies to meeting, events, calling and template
policies. No policy value and no rollout order changes. A or B updates `plan.md`,
`research.md`, `quickstart.md` and T003.

## Blocked

None.

## Settled

- **Q25** and **Q26**: option A, by @marvinbuss in
  [comment 8035686072](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8035686072),
  which also confirms Q22 to Q24.
- Q1 to Q24 are recorded in the spec's [Clarifications](spec.md#clarifications).
