---
feature: 035-teams-meeting-policy-baseline
gate: analyze
round: 5
status: answered
presentation_id: P60-A5
---

# Open questions: analyze round 5

**Presentation ID: `P60-A5`** (design revision `bf4a0df`)

The agent paused because these decisions need a human. Answer them from any device
(GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot P60-A5 Q34: A, Q35: A, Q36: A, Q37: A`. Include the
  presentation ID `P60-A5`.
- **In a live agent session**, answer in chat when the agent asks.

`Q34: yes` or `Q34: recommended` accepts the recommendation. Short answers allow
ten words. Write `accept Q34: <reason>` to accept a finding as a known risk instead.
This list doesn't ask for approval to implement.

No recommended option changes a Teams policy value, who gets it or the rollout order.

## Analysis scan

```json
{"revision": "bf4a0df", "pass": 5, "finding_ids": ["I2", "E2", "E3", "E4", "E5", "E6", "E7", "C2", "V2"]}
```

E1, I1 and D1 from pass 4 are fixed. As requested, this pass compared every item in these
sources with the plan and tasks:

- the 17 requirements, 13 edge cases and 5 success criteria in the spec
- the 7 records, 16 settings and 5 checks in the data model
- the steps in `docs/contributing.md`

It also compared the design with the North Star pages that own a related rule, which is
how I2 and E3 were found. All nine findings were already in the design in earlier passes.

## Ready

## Q34: Facilitator at Foundation

**Question:** How should Facilitator at Foundation fit section 10's rule on early use?
(I2, MEDIUM)

Why it matters: in Q7 you gave Facilitator to the AI council and program team at
Foundation. Facilitator needs a Microsoft 365 Copilot license, and
[section 10](../../docs/10-roadmap-maturity/capabilities-and-controls.md) opens that
license from Controlled pilot. It allows earlier use only through a section 04 exception
or a scoped pilot under that stage's controls. The design mentions neither, so the new
page would seem to contradict section 10.

**Recommended:** Option A: it keeps your Q7 answer and uses a route that section 10
already allows. The cost is that the Controlled pilot controls must be in place for this
small group before it starts.

| Option | Description |
| --- | --- |
| A | Keep Q7. The page describes Foundation use as a scoped pilot: named AI council and program team members with Copilot licenses, under the Controlled pilot controls, with a link to section 10's rule. Section 10 doesn't change. |
| B | Start Facilitator at Controlled pilot for everyone, including the AI council and program team. This replaces the Foundation part of Q7. |
| C | Accept as a known risk: leave the page without an explanation (give a reason). |
| Short | Your own resolution (10 words or fewer) |

Depends on: none. Covers: [FR-010](spec.md#functional-requirements); I2 (MEDIUM) in
[T003](tasks.md).
Scope, premises and consequences: A changes `plan.md`, `tasks.md` and `quickstart.md`. B
also changes `spec.md`, so the clarify scan is repeated.

## Q35: Policy checks before each wave

**Question:** Should the tasks cover the policy checks before each wave? (E2 and E3, both
MEDIUM)

Why it matters: the spec says assignment must be complete before every wave. The plan sets
two rules for that, but no task puts them on the page:

- Finish at least two working days before the first wave.
- Before each later wave, recheck the groups and look up every added member.

The wave readiness checklist in
[adoption strategy](../../docs/07-adoption-change/adoption-strategy.md) also has no row
for Teams policies, and that list decides whether a wave launches. A wave could start with
people still on the wrong policy.

**Recommended:** Option A: the check then sits where the launch decision is made. The cost
is one more section 07 page in this pull request.

| Option | Description |
| --- | --- |
| A | T003 adds both rules to the steps. A new task adds one row to the wave readiness checklist that links to the page. The quickstart gets one reader check. |
| B | T003 adds both rules to the page only. The wave readiness checklist stays as it is. |
| Short | Your own resolution (10 words or fewer) |

Depends on: none. Covers: [FR-008](spec.md#functional-requirements); E2 (MEDIUM) in
[T003](tasks.md) and [Rollout](plan.md#risk-rollout-and-recovery); E3 (MEDIUM), no task.
Scope, premises and consequences: `plan.md`, `tasks.md` and `quickstart.md`. A brings the
total to 12 tasks.

## Q36: Facilitator setup steps

**Question:** Should the page give the steps to set up and check the Facilitator group?
(E4, MEDIUM)

Why it matters: Teams can only list who gets Facilitator; it can't exclude anyone. The
group itself therefore has to leave out sensitive roles and regions that the works council
hasn't cleared. T003 asks only for a table of who gets it at each stage. Without the
steps, an administrator could add a whole wave, including people who must not have it. The
task also doesn't ask for the preview marking on Planner tracking and PowerPoint creation.

**Recommended:** Option A: a platform owner can then finish the setup from this page
alone, as the spec requires. The cost is a few more lines.

| Option | Description |
| --- | --- |
| A | T003 adds the steps: create the `<Facilitator group>`, leave out both sets of people, make the app available to that group only, and test that a sensitive-role user can't start it. It also marks the two preview features with their check date. The quickstart gets one reader check. |
| B | T003 adds one sentence on who the group leaves out, plus the preview marking. |
| C | Accept as a known risk: leave the tasks unchanged (give a reason). |
| Short | Your own resolution (10 words or fewer) |

Depends on: none. Covers: [FR-010 and SC-004](spec.md#functional-requirements); E4
(MEDIUM) in [T003](tasks.md) and [research R4](research.md).
Scope, premises and consequences: `plan.md`, `tasks.md` and `quickstart.md`.

## Q37: Remaining required points

**Question:** Should the tasks name the remaining required points? (E5 and E6, MEDIUM;
E7, C2 and V2, LOW)

Why it matters: the spec, plan or contributing guide requires each point below, but the
task that writes the text doesn't name it, so it could be forgotten. The first matters
most to works councils.

| Finding | Task | What it would name |
| --- | --- | --- |
| E5 (MEDIUM) | T010 | The employee message says that people are asked before a meeting is recorded or transcribed. |
| E6 (MEDIUM) | T003 | The general workforce and regulated region values are marked "North Star default, adjustable". An organization without works council or regulated regions may turn participant agreement Off. |
| E7 (LOW) | T003 | Sensitive roles take every stricter regional value. The locked template is applied automatically for them, needs Teams Premium for each organizer and can't turn transcription off. Teams Reader is the role for checking. Learn's pages differ on the meeting Copilot values. The two main privacy effects appear next to the values. |
| C2 (LOW) | T003 | The page states why it is longer than 900 words, has numbered steps beside the product diagram, and links deviations to the section 04 exception process. |
| V2 (LOW) | T005 | Check T5 also fails if the section 05 index stops linking to the page. |

**Recommended:** Option A: every required point then has a task that names it. The cost is
longer task text.

| Option | Description |
| --- | --- |
| A | Name every point in the task shown, and update T5 in the data model for V2. |
| B | Name only E5 and E6. E7, C2 and V2 stay open until you accept each one as a known risk with a reason. |
| Short | Your own resolution (10 words or fewer) |

Depends on: none. Covers:
[FR-005, FR-008, FR-009, FR-012, FR-014 and FR-017](spec.md#functional-requirements); E5,
E6, E7, C2 and V2 in [T003, T005 and T010](tasks.md).
Scope, premises and consequences: `tasks.md`, `data-model.md` and `quickstart.md`.

## Blocked

None.

## Settled

- **Q31**, **Q32** and **Q33**: option A, from @marvinbuss's account in
  [comment 8038452767](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8038452767),
  applied in `bf4a0df`.
- **Q25** to **Q30**: option A. The links to the replies are in the history in
  [gates.md](gates.md). Q22 to Q24 stay as @marvinbuss confirmed them.
