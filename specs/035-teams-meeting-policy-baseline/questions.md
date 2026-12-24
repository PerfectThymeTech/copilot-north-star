---
feature: 035-teams-meeting-policy-baseline
gate: analyze
round: 1
status: answered
presentation_id: P60-A1
---

# Open questions: analyze round 1

**Presentation ID: `P60-A1`** (design revision `20c226c`)

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot P60-A1 Q25: A, Q26: recommended`. Include the
  presentation ID `P60-A1`.
- **In a live agent session**, answer in chat when the agent asks.

Name one or both ready IDs (Q25, Q26) in one reply. Omitted items stay open.
`Q25: yes` or `Q25: recommended` accepts the recommendation. Short answers
allow ten words. Write `accept Q25: <reason>` to accept the findings behind it as
a known risk instead. This list doesn't ask for approval to implement.

## Analysis scan

```json
{"revision": "20c226c", "pass": 1, "finding_ids": ["O1", "O2", "C1"]}
```

## Ready

## Q25: Rollout order

**Question:** In which order should the policies be rolled out? (O1, O2, MEDIUM)

Why it matters: group assignments can take 24 hours or more to reach a large group. Until
then, its members get whatever the Global policy says.

- **O2**: FR-008 changes Global first. If a tenant's Global policy is stricter today, for
  example with recording off, people in works council regions and sensitive roles would get
  the general workforce values until their own policy arrives.
- **O1**: the spec removes old direct assignments before the group assignment, but the plan
  does it afterwards.

**Recommended:** Option A: nobody in a stricter group runs on the general workforce values
while the change is under way. The cost is that the general workforce waits until the group
assignments are confirmed, and that the order differs from Microsoft's guidance to set
Global first.

| Option | Description |
| --- | --- |
| A | Groups first: create the policies, assign both groups, remove direct assignments, confirm the effective policies, then change Global. The page says why it differs from Microsoft's order. |
| B | Global first, as Microsoft recommends: change Global, remove direct assignments, then assign both groups. The page warns about the gap. |
| Short | Your own resolution (10 words or fewer) |

Depends on: none. Covers: [FR-008 and the direct assignment edge case](spec.md#functional-requirements);
O1 (MEDIUM) in [the plan's rollout](plan.md#risk-rollout-and-recovery) and
O2 (MEDIUM) in [research R3](research.md#r3-assignment-order-and-limits).
Scope, premises and consequences: applies to meeting, events, calling and template
policies. No policy value changes. Either answer updates `spec.md`, `plan.md`,
`research.md`, `data-model.md` and T003.

## Q26: Revalidation entries

**Question:** Should the revalidation checklist entries ship in the same push as the new page? (C1, MEDIUM)

Why it matters: FR-015 wants every setting on the checklist, but the tasks publish the 16
settings in T003 and add their entries one push later, in T004.

**Recommended:** Option A: every pushed state is then complete. The cost is a larger T003,
which is already the biggest task.

| Option | Description |
| --- | --- |
| A | Move T004's checklist entries and check into T003, and retire T004. |
| B | Keep T004 separate. The pull request ends up the same; one commit in between is incomplete. |
| Short | Your own resolution (10 words or fewer) |

Depends on: none. Covers: [FR-015](spec.md#functional-requirements);
C1 (MEDIUM) in [T003 and T004](tasks.md).
Scope, premises and consequences: task order only. No page content changes.

## Blocked

None.

## Settled

None in this round. Q1 to Q24 are recorded in the spec's
[Clarifications](spec.md#clarifications). Q22 to Q24 were decided by @marvinbuss's
advance acceptance in [comment 8034684471](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8034684471)
and can still be changed.
