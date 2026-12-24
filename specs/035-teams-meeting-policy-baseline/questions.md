---
feature: 035-teams-meeting-policy-baseline
gate: analyze
round: 4
status: answered
presentation_id: P60-A4
---

# Open questions: analyze round 4

**Presentation ID: `P60-A4`** (design revision `80701a7`)

The agent paused because these decisions need a human. Answer them from any device
(GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot P60-A4 Q31: A, Q32: A, Q33: A`. Include the presentation ID
  `P60-A4`.
- **In a live agent session**, answer in chat when the agent asks.

`Q31: yes` or `Q31: recommended` accepts the recommendation. Short answers allow
ten words. Write `accept Q33: <reason>` to accept a finding as a known risk instead.
This list doesn't ask for approval to implement.

No answer here changes a policy value, who gets it or the rollout order.

## Analysis scan

```json
{"revision": "80701a7", "pass": 4, "finding_ids": ["E1", "I1", "D1"]}
```

F1, G1 and O3 from pass 3 are fixed. E1, I1 and D1 were already in the design in
passes 1 to 3 and were missed.

## Ready

## Q31: Edge cases that no task covers

**Question:** Should the tasks name the six edge cases that they leave out? (E1, MEDIUM)

Why it matters: the spec describes these cases, but no task puts them on the page, so
they could be forgotten. The group call matters most. The page will say "Call
transcription: Off" and "Call recording: Off" for everyone, but those two settings cover
1:1 calls only. Group calls follow the meeting policy, so a general workforce group call
can be recorded and transcribed. Without that note, the page and the employee message
could tell a works council something untrue.

| Edge case in the spec | What the page has to say |
| --- | --- |
| Group call | Copilot follows the calling policy; transcription, recording and consent follow the meeting policy. |
| 1:1 call that becomes a group call | The recording and transcript stay with the original 1:1 chat. |
| Organizer sets Copilot to *Off* | Recording and transcription are turned off too. |
| Facilitator in a mixed meeting | It follows the person who starts it, so people from stricter groups can be in its notes. |
| External or unlicensed participant | Unlicensed users can't use Copilot or start Facilitator, but they see Facilitator's shared notes. |
| Town hall | Only organizers, co-organizers and presenters can use Copilot. |

**Recommended:** Option A: every case the spec describes then has a task and a check. The
cost is a few more lines on the page.

| Option | Description |
| --- | --- |
| A | Name all six in the tasks: T003 puts the group call note next to the call values, T008 adds all six to the page, and T010 adds the group call and organizer *Off* cases to the employee message. Add one reader check to the quickstart. |
| B | Add only the group call, in the same three places. The other five stay in the spec only. |
| C | Accept as a known risk: leave the tasks unchanged (give a reason). |
| Short | Your own resolution (10 words or fewer) |

Depends on: none. Covers: [Edge Cases](spec.md#edge-cases) and
[FR-005, FR-007 and FR-012](spec.md#functional-requirements); E1 (MEDIUM) in
[T003, T008 and T010](tasks.md).
Scope, premises and consequences: A or B changes `tasks.md` and `quickstart.md` only.

## Q32: Can anyone start a transcript when the organizer's transcription is Off?

**Question:** Which statement should the design use for a meeting whose organizer has
transcription Off? (I1, MEDIUM)

Why it matters: this decides what the page can promise for meetings that sensitive roles
organize. The design contradicts itself:

- The spec's edge case says another participant who can transcribe can still start a
  transcript.
- The data model says no transcript can start.

Microsoft Learn is the cause. The
[transcription page](https://learn.microsoft.com/en-us/microsoftteams/meeting-transcription-captions)
says both the organizer and the person who starts the transcript need transcription on.
The [Copilot page](https://learn.microsoft.com/en-us/microsoftteams/copilot-teams-transcription)
says another participant with permission can start one, and doesn't say whose policy is Off.
Both pages were checked on 2026-12-24.

**Recommended:** Option A: the transcription page is the only one that names the
organizer, and a test covers the remaining doubt. The cost is one more test per tenant.

| Option | Description |
| --- | --- |
| A | Use the transcription page's rule: if the organizer's transcription is Off, nobody can start a transcript. If only an attendee's is Off, someone else can. Correct the spec's edge case, say on the page that the two Learn pages differ, and add a test before the wave: a general workforce user tries to start a transcript in a sensitive-role test meeting and can't. |
| B | Use the cautious reading: say that a transcript might still be started by someone else, and correct the data model and matrix to match. |
| C | Accept as a known risk: leave both statements (give a reason). |
| Short | Your own resolution (10 words or fewer) |

Depends on: none. Covers: [Edge Cases](spec.md#edge-cases) and
[FR-006](spec.md#functional-requirements); I1 (MEDIUM) in
[the outcome table](data-model.md#meeting-outcomes).
Scope, premises and consequences: A changes `spec.md`, `plan.md`, `tasks.md` and
`quickstart.md`; B changes `spec.md`, `data-model.md` and `tasks.md`. Either one edits the
spec, so the clarify scan, plan and tasks are checked again before the next analysis.

## Q33: Deferred topics of the new page

**Question:** Should the tasks say which topics the new page defers, and list them in the
contributing guide? (D1, LOW)

Why it matters: section 05 pages have a "Deferred detail" part, and the "Follow-up topics"
table in `docs/contributing.md` collects those entries. The identity and SharePoint
baselines updated that table. No task here mentions either one.

**Recommended:** Option A: it follows the documented convention. The cost is one entry on
the page and one table row.

| Option | Description |
| --- | --- |
| A | T003 adds one deferred entry: tenant group names, membership lists and assignment evidence, kept in the organization-specific annex. T006 adds the matching row to the follow-up table. |
| B | Accept as a known risk: leave the tasks unchanged (give a reason). |
| Short | Your own resolution (10 words or fewer) |

Depends on: none. Covers: [FR-017](spec.md#functional-requirements); D1 (LOW) in
[T003 and T006](tasks.md).
Scope, premises and consequences: `tasks.md` only.

## Blocked

None.

## Settled

- **Q28**, **Q29** and **Q30**: option A, from @marvinbuss's account in
  [comment 8038227279](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8038227279),
  applied in `80701a7`.
- **Q25**, **Q26** and **Q27**: option A, by @marvinbuss. The links to his replies are in
  the history in [gates.md](gates.md). Q22 to Q24 stay as he confirmed them.
