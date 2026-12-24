---
feature: 035-teams-meeting-policy-baseline
gate: clarify
round: 2
status: answered
presentation_id: P60-C2
---

# Open questions: clarify round 2

**Presentation ID: `P60-C2`** (spec revision `49f140c`)

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot P60-C2 Q17: A, Q12: recommended, Q13: B`. Include the
  presentation ID `P60-C2`.
- **In a live agent session**, answer in chat when the agent asks.

Name any or all ready IDs (Q12 to Q17) in one reply, across groups.
Omitted items stay open. `Q12: yes` or `Q12: recommended` accepts the
recommendation. Short answers allow five words. These questions set scope and
privacy values, so they can't be deferred.

Facts behind these questions are in the spec's
[facts table](spec.md#facts-checked-during-specify-microsoft-learn-2026-12-24),
checked on Microsoft Learn on 2026-12-24.

## Ready

**Group 1 (Q17, Q12, Q13, Q14, Q15)**

## Q17: Participant agreement in mixed meetings (reopened)

**Question:** Now that mixed meetings are in scope, which meeting policies should ask participants to agree before a meeting is recorded or transcribed?

Why it matters: The prompt follows the organizer, so under your round 1 answer an employee from a works council region isn't asked when a general workforce meeting is transcribed, and those meetings save a transcript by default.

**Recommended:** Option A: It is the only option that asks these employees first in other people's meetings. The cost is a prompt in every recorded or transcribed meeting, and people who answer No can only watch.

| Option | Description |
| --- | --- |
| A | On in all three meeting policies; an organization without works council or regulated regions may turn it Off |
| B | On for regulated regions and sensitive roles, Off for the general workforce |
| C | Keep round 1: On for regulated regions only; the explanation tells employees they aren't asked elsewhere |
| D | Keep round 1 for consent, but change the general workforce Copilot value (Q2) to On (Enabled), so no transcript is saved by default |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-002, FR-005, mixed meetings edge case.
Scope, premises and consequences: spec revision `49f140c`; Learn facts of 2026-12-24. Changes only the meeting half of Q6. Recording consent for calls stays as answered (regulated regions only). D would replace your Q2 answer.

## Q12: Transcription for sensitive roles

**Question:** Should people in sensitive roles be able to transcribe meetings?

Why it matters: The locked template from Q4 keeps Copilot to Only during the meeting, but with transcription On a licensed user can still start a transcript in that meeting.

**Recommended:** Option A: It closes most of the gap in Q4 while Copilot still works during the meeting. The cost is no recap or Copilot after the meeting for this group.

| Option | Description |
| --- | --- |
| A | Off for sensitive roles: Copilot works during the meeting only |
| B | On, with the template also limiting who can record and transcribe to organizers |
| C | On, same as the general workforce |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-002, FR-005, FR-009.
Scope, premises and consequences: spec revision `49f140c`; Learn facts of 2026-12-24. Learn disagrees on whether another participant who can transcribe can still start one in these meetings; the page would show that conflict with its check date.

## Q13: Meeting recording

**Question:** Which populations should be able to record meetings?

Why it matters: Recordings keep voice and video, which is more sensitive than a transcript, and Copilot doesn't need them.

**Recommended:** Option A: Keeps the Microsoft default where the privacy risk is lowest and removes it where works councils or confidentiality matter most. The cost is that those groups need an exception to record training.

| Option | Description |
| --- | --- |
| A | On for the general workforce, Off for regulated regions and sensitive roles |
| B | On for the general workforce and regulated regions, Off for sensitive roles |
| C | Off for all populations |
| D | On for all populations (Microsoft default) |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-002, FR-005.
Scope, premises and consequences: spec revision `49f140c`; Learn facts of 2026-12-24. Sets -AllowCloudRecording per population. The organizer and the person who records both need it On.

## Q14: Event recording and transcription

**Question:** How should recording and transcription be set for Teams events, such as webinars and town halls?

Why it matters: Events have their own policy, and by default they are recorded automatically and can be transcribed.

**Recommended:** Option A: One rule per population is easier to explain and assign. The cost is that regulated regions and sensitive roles may need an exception for broadcast events.

| Option | Description |
| --- | --- |
| A | Same as each population's meeting values for recording and transcription |
| B | Both On for all populations (Microsoft default) |
| C | Transcription as in meetings, recording Off for all populations |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-002, FR-005.
Scope, premises and consequences: spec revision `49f140c`; Learn facts of 2026-12-24. Also adds event recording to the settings in FR-002, which today lists only event transcription. A takes over whatever Q12 and Q13 decide.

## Q15: Call recording

**Question:** Which populations should be able to record 1:1 and phone calls?

Why it matters: Q5 keeps transcripts out of calls; a call recording would save the same conversation another way.

**Recommended:** Option A: Matches your Q5 answer: Copilot helps during the call and nothing is kept. The cost is that teams that must record calls need an exception.

| Option | Description |
| --- | --- |
| A | Off for all populations |
| B | On for the general workforce, Off for the others |
| C | On for all populations, with consent in regulated regions |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-002, FR-005.
Scope, premises and consequences: spec revision `49f140c`; Learn facts of 2026-12-24. Sets -AllowCloudRecordingForCalls. Learn states no default on the pages read. Group calls follow the meeting policy, so Q13 decides those.

**Group 2 (Q16)**

## Q16: People in two populations

**Question:** Which policy should apply to a person who is both in a sensitive role and in a works council or regulated region?

Why it matters: Teams applies only one meeting policy and one calling policy per person, chosen by group rank, so the losing policy's protections are dropped.

**Recommended:** Option A: Needs no extra policy and never weakens a protection. The cost is that sensitive roles outside regulated regions also get the stricter regional values.

| Option | Description |
| --- | --- |
| A | Sensitive roles first, then regulated regions, then Global; the sensitive policies also take any stricter regional value, such as consent |
| B | Regulated regions first, then sensitive roles, then Global |
| C | A fourth, combined policy for people in both groups, ranked first |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-008, User Story 1.
Scope, premises and consequences: spec revision `49f140c`; Learn facts of 2026-12-24. Fixes the group rank order FR-008 requires. With A, sensitive roles also get recording consent for calls, and participant agreement if regulated regions have it.

## Blocked

None.

## Settled

- Q1 to Q5 and Q7 to Q11: option A each, @marvinbuss, [pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8031215513), answered against [the frozen round 1 list](https://github.com/PerfectThymeTech/copilot-north-star/blob/9c8975dfef0f175af2ef87a6a905e825735195ec/specs/035-teams-meeting-policy-baseline/questions.md) (`P60-C1`, spec revision `38a3fc3`). Recorded in the spec's [Clarifications](spec.md#clarifications); the premises still hold.
- Q6, calls half: recording consent for calls is On for regulated regions only (same comment). Q16 option A would extend it to sensitive roles.
- Meeting transcription is On for the general workforce and regulated regions, and AI-generated meeting notes stay on: both follow from Q2, Q3 and Q7, as the spec's Clarifications explain. Not asked; say so in your reply if you disagree.

## Presentation record

```json
{"gate": "clarify", "revision": "49f140c", "presentation_id": "P60-C2", "ready_ids": ["Q17", "Q12", "Q13", "Q14", "Q15", "Q16"], "prior_ids": ["P60-C1"]}
```
