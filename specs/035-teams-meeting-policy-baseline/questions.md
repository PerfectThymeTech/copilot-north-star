---
feature: 035-teams-meeting-policy-baseline
gate: analyze
round: 3
status: answered
presentation_id: P60-A3
---

# Open questions: analyze round 3

**Presentation ID: `P60-A3`** (design revision `572a0ab`)

The agent paused because these decisions need a human. Answer them from any device
(GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot P60-A3 Q28: A, Q29: A, Q30: A`. Include the presentation ID
  `P60-A3`.
- **In a live agent session**, answer in chat when the agent asks.

`Q28: yes` or `Q28: recommended` accepts the recommendation. Short answers allow
ten words. Write `accept Q29: <reason>` to accept a MEDIUM or LOW finding as a known
risk instead. This list doesn't ask for approval to implement.

No answer here changes a policy value, who gets it or the rollout order.

## Analysis scan

```json
{"revision": "572a0ab", "pass": 3, "finding_ids": ["F1", "G1", "O3"]}
```

V1 from pass 2 is fixed. F1, G1 and O3 were already in the design in passes 1 and 2
and were missed.

## Ready

## Q28: Naming every page field in T003

**Question:** How should T003 cover the page fields it doesn't name? (F1, HIGH)

Why it matters: T003 builds the page's three settings tables. It names some of their
fields and covers the others with "the remaining fields of those records". The analysis
rule requires a task to name each field that has a rule, so that none is forgotten and a
reviewer can check it. The unnamed fields include the Microsoft default, stages, admin
center path, PowerShell value, role, license, why, trade-off, deviate when, and privacy
and retention.

**Recommended:** Option A: every rule stays, and the task can be checked field by field.
The cost is a longer task text.

| Option | Description |
| --- | --- |
| A | Reword T003 to name every field from `data-model.md`, with one bullet per table. |
| B | Remove the unnamed fields' own rules from `data-model.md` (such as "one line each" and "not documented on Learn") and rely on the validator checks T1 to T4. Shorter, but those rules would no longer be checked. |
| Short | Your own resolution (10 words or fewer) |

A HIGH finding can't be accepted as a known risk.

Depends on: none. Covers: [FR-001 to FR-006](spec.md#functional-requirements); F1 (HIGH)
in [T003](tasks.md) against the [data model records](data-model.md#records).
Scope, premises and consequences: A changes T003's wording only. B changes
`data-model.md` and T003.

## Q29: Traceability view and glossary

**Question:** Should the traceability view and the glossary be updated together with the new page? (G1, MEDIUM)

Why it matters: `docs/contributing.md` says to update both for anything a new page adds,
and that each component in a diagram has a row in the traceability view. The plan and
tasks name neither file. Today the traceability view doesn't mention Microsoft Teams, and
the glossary has no entry for Facilitator, intelligent recap or the two policy groups. The
validator doesn't catch this.

**Recommended:** Option A: it follows the documented convention, as the last three
baselines did (Agent 365 settings, identity, SharePoint oversharing). The cost is two more
files in the largest task.

| Option | Description |
| --- | --- |
| A | Add both files to the plan and T003, so they ship with the page: the traceability view says how the two diagrams map to its existing components, and the glossary gains Facilitator, intelligent recap, the sensitive roles group and the regulated regions group. |
| B | Update the traceability view only. The page defines the terms itself. |
| C | Accept as a known risk: leave both files unchanged (give a reason). |
| Short | Your own resolution (10 words or fewer) |

Depends on: none. Covers: [FR-017](spec.md#functional-requirements); G1 (MEDIUM) in
[the plan's source list](plan.md#source-after-approval) and T003.
Source: [contributing guide](../../docs/contributing.md#extending-a-section-in-a-later-spec),
step 4, and its *Components and roles* convention.
Scope, premises and consequences: A or B updates `plan.md` and T003. No new component is
added to the architecture.

## Q30: Order of T007 and the final checks

**Question:** Should T007 finish before the final checks in T012? (O3, LOW)

Why it matters: the tasks say T007 can run alongside any task after T003. That includes
T012, which checks everything and may correct the file T007 edits, so the final checks
could miss T007's change.

**Recommended:** Option A: it is one sentence, and the final checks then cover every file.

| Option | Description |
| --- | --- |
| A | State that T007 can run alongside T005 to T011 and must finish before T012. |
| B | Accept as a known risk: keep the order as written (give a reason). |
| Short | Your own resolution (10 words or fewer) |

Depends on: none. Covers: [FR-017](spec.md#functional-requirements); O3 (LOW) in
[Dependencies and order](tasks.md#dependencies-and-order).
Scope, premises and consequences: A changes one sentence in `tasks.md`.

## Blocked

None.

## Settled

- **Q27**: option A, by @marvinbuss in
  [comment 8037976602](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8037976602),
  applied in `572a0ab`.
- **Q25** and **Q26**: option A, by @marvinbuss in
  [comment 8035686072](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8035686072),
  which also confirms Q22 to Q24.
