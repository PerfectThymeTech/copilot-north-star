---
feature: 035-teams-meeting-policy-baseline
gate: analyze
round: 6
status: answered
presentation_id: P60-A6
---

# Open questions: approval to implement

**Presentation ID: `P60-A6`** (design revision `9f38e4b`)

Analyze pass 6 found nothing left to fix. The only open question is approval, and it needs
@marvinbuss's own explicit reply. A standing instruction to apply recommended options
doesn't count. Answer from any device:

- **On the pull request**, comment `@copilot approve` or `@copilot P60-A6 Q38: A`.
- **In a live agent session**, answer in chat when the agent asks.

## Analysis scan

```json
{"revision": "9f38e4b", "pass": 6, "finding_ids": []}
```

## Q38: Implementation approval

**Question:** Do you approve the spec, plan, and tasks for implementation?

Why it matters: implementation starts automatically once you approve. No checklist has
unchecked items.

| Option | Description |
| --- | --- |
| A | Approve: start implementation |
| B | Request changes (describe them) |

### Choices you can still change

Approving also confirms these. To change one, choose B and name it.

| Choice | Recorded decision | What changing it means |
| --- | --- | --- |
| Q22: how long meeting records are kept | Recordings, transcripts and AI summaries expire after 120 days in all three meeting policies, unless a works council agreement or a retention rule from #31 needs something else. | A policy value changes, so the design is checked again. |
| Q23: who is in the regulated regions group | Every user, with or without a Copilot license, in a country or region where works council consultation is required or where legal and privacy teams call for the stricter values, plus every user in a regulated business unit. | Who gets the stricter values changes, so the design is checked again. |
| Q24: voice and face enrollment | Not set by this baseline. The page says so and names it as a separate decision. | The baseline gains a setting, so the design is checked again. |
| Q34: Facilitator at Foundation | A scoped pilot for named AI council and program team members with Copilot licenses, under the Controlled pilot controls. | The alternative, option B, starts Facilitator at Controlled pilot for everyone. |

Earlier decisions and links to the replies are in the [spec](spec.md#clarifications) and
the history in [gates.md](gates.md).
