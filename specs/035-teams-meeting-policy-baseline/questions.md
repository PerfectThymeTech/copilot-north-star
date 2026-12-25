---
feature: 035-teams-meeting-policy-baseline
gate: analyze
round: 7
status: answered
---

# Open questions: approval of the corrected design

Design revision: `e56d40d`. Last approved revision: `9f38e4b`.

The review found mistakes in the design, so it changed and needs your approval again.
Analyze pass 7 checked all of it and found nothing left to fix. Approval is the only open
question, and it needs @marvinbuss's own explicit reply. A standing instruction to apply
recommended options doesn't count. Answer from any device:

- **On the pull request**, comment `@copilot approve` or `@copilot Q39: A`.
- **In a live agent session**, answer in chat when the agent asks.

## Analysis scan

```json
{"revision": "e56d40d", "pass": 7, "finding_ids": []}
```

The pass compared the 17 requirements, 16 edge cases and 5 success criteria in the spec,
every data model rule, the steps in `docs/contributing.md` and the constitution with the
plan and all 14 tasks.

## Q39: Implementation approval

**Question:** Do you approve the corrected spec, plan and tasks for implementation?

Why it matters: once you approve, the two new tasks start automatically, followed by a full
convergence check. Until then, the employee message still says that people are
asked before they are recorded, which is wrong, and neither the message nor the page says
that room and video devices are only notified. No checklist has unchecked items.

**No policy value, population, stage or rollout order changes.** Participant agreement
stays On in all three policies.

| Option | Description |
| --- | --- |
| A | Approve: start implementation |
| B | Request changes (describe them) |

### What changed in the design since `9f38e4b`

| Topic | Approved text | Corrected text | Where |
| --- | --- | --- | --- |
| When people are asked for consent | Asked before recording or transcription starts | Muted when it starts, then asked when they want to unmute, use the camera or share content | Spec facts, mixed meetings; data model; quickstart V4 |
| Devices | Not mentioned | Teams Rooms, third-party video devices and phones in 1:1 calls are consented automatically and only notified. Some endpoints that can't show the prompt are view-only | Spec facts, mixed meetings; data model; quickstart V4 |
| Recordings by other organizations | Not mentioned | Our policies bind our own people only. An external participant's organization can make a compliance recording, and someone in a trusted organization can record a 1:1 call | Spec facts, FR-007, FR-012, edge cases; plan; quickstart V12 |
| Export before the rollout | Current policies | Also group assignments with rank, and direct assignments with user, policy type and policy name | FR-008; plan; data model; quickstart V16 |
| Recovery | Global, then group assignments | Every rollout step is undone, including removed direct assignments, the template policy and Facilitator's availability. The wave resumes only when effective policies match the export | FR-008; plan; data model; quickstart V16 |
| Transcription Off for the organizer | Nobody can start a transcript | The same, but the test meeting must confirm it, because two Learn pages differ | Spec edge cases; data model |
| Teams Rooms or shared device account | Not mentioned | An account in neither group is on Global. Learn doesn't say which values its meetings take, so test it | Spec edge cases; quickstart V12 |
| Facilitator notes | Labels aren't inherited; unlicensed users see the notes | Also: notes labeled outside Teams can't be opened in Teams, and external participants don't see the notes | Spec facts, edge cases |
| Works council link (check T5) | Not checked | The validator fails if the link is missing or points to another heading | Plan; data model; quickstart failure table |
| First valid confirmation of decisions | Older notes count advance acceptance | A new ledger entry names your first valid reply: P60-A1 for Q22 to Q24, P60-A6 for Q28 to Q37. The older notes stay as written | Spec clarifications; [gates.md](gates.md) |

The sources and the rejected alternatives are in [research R3 and R11](research.md).

### New tasks

- **T014** aligns the consent wording on the page and in the employee message, and adds the
  limit on other organizations' recordings to decision record DR-153.
- **T015** runs all 16 quickstart checks again and compares the result with FR-007, FR-008
  and FR-012.

T001 to T013 are done. Their text is unchanged.

### What changed on the published pages since `9f38e4b`

- **T001 to T013** built the feature: the baseline page with two diagrams, the employee
  message, DR-153, the links from sections 05 and 07, the wave readiness row, the register
  and checklist entries, and validator checks T1 to T5.
- **Review round 1** corrected the template and Facilitator setup steps, limited the template
  rollout to sensitive roles, explained what the template lock doesn't prevent, and added a
  control meeting to the transcription test.
- **This session** corrected the page and the employee message where the approved design
  already allowed it: the limits on recording by other organizations, what is kept after 1:1
  and group calls, who sees Facilitator's notes, the export and the seven recovery steps. It
  also added source S-704, extended two revalidation items and made T5 check the works
  council link.

Earlier decisions and links to the replies are in the [spec](spec.md#clarifications).
