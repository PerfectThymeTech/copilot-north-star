---
feature: 035-teams-meeting-policy-baseline
gate: clarify
round: 4
status: answered
presentation_id: P60-C4
---

# Open questions: clarify round 4

**Presentation ID: `P60-C4`** (spec revision `11d87af`)

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot P60-C4 Q20: A, Q21: recommended`. Include the
  presentation ID `P60-C4`.
- **In a live agent session**, answer in chat when the agent asks.

Name one or both ready IDs (Q20, Q21) in one reply. Omitted items stay open.
`Q20: yes` or `Q20: recommended` accepts the recommendation. Short answers
allow five words. Both questions decide who gets which privacy setting, so
they can't be deferred.

Facts behind these questions are in the spec's
[facts table](spec.md#facts-checked-during-specify-microsoft-learn-2026-12-24),
checked on Microsoft Learn on 2026-12-24.

## Ready

**Group 1 (Q20, Q21)**

## Q20: Who is in the sensitive roles group

**Question:** Who should belong to the sensitive roles group?

Why it matters: People in this group lose meeting transcription, recording and Facilitator, and no North Star page says who they are, so a platform owner can't build the group from the page.

**Recommended:** Option A: Only people who need the protection lose the features. The cost is that someone must keep a list of names current.

| Option | Description |
| --- | --- |
| A | Named people who regularly handle board matters, personnel cases, legal advice or confidential deals, plus their assistants; their business owner nominates them |
| B | Whole departments: HR, legal and the executive office |
| C | Each organization decides; the page gives examples only |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-005, FR-008.
Scope, premises and consequences: spec revision `11d87af`. In every option the platform owner approves and maintains the group, as the Copilot settings register already does for its groups. B can be filled automatically by department, but removes transcription and recording from many people whose meetings aren't sensitive.

## Q21: Who gets the locked meeting template

**Question:** How should organizers get the template that locks Copilot to Only during the meeting?

Why it matters: Your Q4 answer sets the template for sensitive roles and sensitive meeting types, but managers outside the group also hold personnel meetings, and a template nobody picks protects nothing.

**Recommended:** Option A: The group is protected without having to remember anything, and other organizers can still protect a single meeting. The cost is a Teams Premium license for every organizer who uses it.

| Option | Description |
| --- | --- |
| A | Applied automatically to new meetings of sensitive roles; other organizers with Teams Premium can choose it |
| B | Nobody gets it automatically; every organizer with Teams Premium can choose it |
| C | Applied automatically for sensitive roles; hidden from everyone else |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-009.
Scope, premises and consequences: spec revision `11d87af`; Learn facts of 2026-12-24. Completes Q4 and changes none of its values. The template locks the Copilot option but can't turn transcription off, so in A and B an organizer outside the group could still start a transcript in a meeting that uses it; the page would say so. Without Teams Premium the policy-only fallback applies in every option.

## Blocked

None.

## Settled

- Q18 and Q19: option A each, @marvinbuss, [pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8032746267), answered against [the frozen round 3 list](https://github.com/PerfectThymeTech/copilot-north-star/blob/a3f1837d42dfb534e53b8e815dcc1a225f138810/specs/035-teams-meeting-policy-baseline/questions.md) (`P60-C3`, spec revision `044f016`). Recorded in the spec's [Clarifications](spec.md#clarifications).
- Q12 to Q17: option A each, @marvinbuss, [pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8031545409), answered against [the frozen round 2 list](https://github.com/PerfectThymeTech/copilot-north-star/blob/9714a5af95829ee24f1a0db65eef4c4b55127b5f/specs/035-teams-meeting-policy-baseline/questions.md) (`P60-C2`, spec revision `49f140c`).
- Q1 to Q5 and Q7 to Q11: option A each, @marvinbuss, [pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8031215513), answered against [the frozen round 1 list](https://github.com/PerfectThymeTech/copilot-north-star/blob/9c8975dfef0f175af2ef87a6a905e825735195ec/specs/035-teams-meeting-policy-baseline/questions.md) (`P60-C1`, spec revision `38a3fc3`). Q19 narrows Q7 for sensitive roles.
- Q6 (same comment as Q1): replaced by Q17 for meetings and extended by Q16 for calls.

## Presentation record

```json
{"gate": "clarify", "revision": "11d87af", "presentation_id": "P60-C4", "ready_ids": ["Q20", "Q21"], "prior_ids": ["P60-C1", "P60-C2", "P60-C3"]}
```
