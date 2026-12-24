---
feature: 035-teams-meeting-policy-baseline
gate: clarify
round: 3
status: answered
presentation_id: P60-C3
---

# Open questions: clarify round 3

**Presentation ID: `P60-C3`** (spec revision `044f016`)

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot P60-C3 Q18: A, Q19: recommended`. Include the
  presentation ID `P60-C3`.
- **In a live agent session**, answer in chat when the agent asks.

Name one or both ready IDs (Q18, Q19) in one reply. Omitted items stay open.
`Q18: yes` or `Q18: recommended` accepts the recommendation. Short answers
allow five words. Both questions set privacy values, so they can't be deferred.

Facts behind these questions are in the spec's
[facts table](spec.md#facts-checked-during-specify-microsoft-learn-2026-12-24),
checked on Microsoft Learn and Microsoft Support on 2026-12-24.

## Ready

**Group 1 (Q18, Q19)**

## Q18: AI summary without a transcript

**Question:** Should Teams save an AI summary after meetings that have no saved transcript?

Why it matters: By default, when Copilot is set to Only during the meeting, Teams can still save a summary in the organizer's OneDrive that names people and what they said, so your round 1 and 2 answers don't yet keep these meetings free of a written record.

**Recommended:** Option A: Only during the meeting then means the same for everyone: Teams saves no summary, which is easy to explain to works councils. The cost is that organizers who don't want a transcript get no written recap.

| Option | Description |
| --- | --- |
| A | No, in all three meeting policies: recap only for transcribed meetings. Until that setting reaches the tenant, recap is fully off for regulated regions and sensitive roles |
| B | No for regulated regions and sensitive roles (same interim rule), yes for the general workforce |
| C | Yes for all populations (Microsoft default); summaries expire after 120 days |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-002, FR-005.
Scope, premises and consequences: spec revision `044f016`; Learn facts of 2026-12-24. Adds intelligent recap to the settings in FR-002. Meetings with a saved transcript keep their recap in every option. The setting that separates the two meeting types is still rolling out; the older switch turns recap off for both. In round 2, Q12 said sensitive roles would get no recap; with C they would.

## Q19: Facilitator for sensitive roles

**Question:** Should people in sensitive roles be able to use Facilitator?

Why it matters: Facilitator saves shared AI notes in OneDrive, even in a meeting set to run without a transcript, and your round 1 answer gives it to every licensed user in a wave, including sensitive roles.

**Recommended:** Option A: Matches your answer to keep these meetings without a transcript. The cost is that this group takes its own notes.

| Option | Description |
| --- | --- |
| A | No, at every stage; the AI council can approve an exception |
| B | Yes, with their wave, same as the general workforce |
| C | Yes, but only from the Production stage |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-010.
Scope, premises and consequences: spec revision `044f016`; Learn and Support facts of 2026-12-24. Narrows Q7 for sensitive roles only. Facilitator follows the person who starts it, so with A a licensed presenter from another population could still start it in these meetings; the page would say so. AI council notes still work if a council member outside this group starts Facilitator.

## Blocked

None.

## Settled

- Q12 to Q17: option A each, @marvinbuss, [pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8031545409), answered against [the frozen round 2 list](https://github.com/PerfectThymeTech/copilot-north-star/blob/9714a5af95829ee24f1a0db65eef4c4b55127b5f/specs/035-teams-meeting-policy-baseline/questions.md) (`P60-C2`, spec revision `49f140c`). Recorded in the spec's [Clarifications](spec.md#clarifications).
- Q1 to Q5 and Q7 to Q11: option A each, @marvinbuss, [pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8031215513), answered against [the frozen round 1 list](https://github.com/PerfectThymeTech/copilot-north-star/blob/9c8975dfef0f175af2ef87a6a905e825735195ec/specs/035-teams-meeting-policy-baseline/questions.md) (`P60-C1`, spec revision `38a3fc3`). Q19 could narrow Q7 for sensitive roles; the rest of Q7 stands.
- Q6 (same comment as Q1): replaced by Q17 for meetings and extended by Q16 for calls.

## Presentation record

```json
{"gate": "clarify", "revision": "044f016", "presentation_id": "P60-C3", "ready_ids": ["Q18", "Q19"], "prior_ids": ["P60-C1", "P60-C2"]}
```
