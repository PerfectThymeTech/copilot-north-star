---
feature: 035-teams-meeting-policy-baseline
gate: clarify
round: 1
status: answered
presentation_id: P60-C1
---

# Open questions: clarify round 1

**Presentation ID: `P60-C1`** (spec revision `38a3fc3`)

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot P60-C1 Q1: A, Q2: recommended, Q5: B`. Include the
  presentation ID `P60-C1`.
- **In a live agent session**, answer in chat when the agent asks.

Name any or all ready IDs (Q1–Q11) in one reply, across groups. Omitted items
stay open. `Q2: yes` or `Q2: recommended` accepts the recommendation. Short
answers allow five words. Write `defer Qn: <reason>` to defer a low-impact
question; questions about scope, privacy, acceptance criteria and the visual
structure can't be deferred.

Facts behind these questions are in the spec's
[facts table](spec.md#facts-checked-during-specify-microsoft-learn-2026-12-24),
checked on Microsoft Learn on 2026-12-24.

## Ready

**Group 1 (Q1–Q5)**

## Q1: Page home

**Question:** Where should the Teams policy baseline live?

Why it matters: Readers and the register link to one home, and the choice decides which section's conventions and diagram IDs apply.

**Recommended:** Option A: It is a privacy and retention decision; the settings register and identity baseline it links to are in section 05, and the settings baseline is already over 8,000 words.

| Option | Description |
| --- | --- |
| A | New section 05 page next to the Copilot settings baseline |
| B | New section in section 08 tenant and environments |
| C | Extend the Copilot settings baseline page itself |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-001.
Scope, premises and consequences: spec revision `38a3fc3`; Learn facts of 2026-12-24. Decides the page path, its diagram IDs and the links from sections 05 and 07.

## Q2: Meeting Copilot, general workforce

**Question:** Which meeting policy Copilot value should the Global policy (general workforce) use?

Why it matters: This value applies to every licensed user without a custom policy and decides whether meeting transcripts are kept by default.

**Recommended:** Option A: Keeps the recap value that drives adoption while removing the enforced transcript, so organizers decide per meeting.

| Option | Description |
| --- | --- |
| A | On with transcript saved by default (EnabledWithTranscriptDefaultOn): recap after meetings, organizers can opt out |
| B | On (Enabled): Only during the meeting by default, organizers can save a transcript |
| C | Keep Microsoft default (EnabledWithTranscript): transcript required, enforced |
| D | Off (Disabled): organizers can still turn it on |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-005.
Scope, premises and consequences: spec revision `38a3fc3`; Learn facts of 2026-12-24. Sets the North Star value and rationale recorded in spec.md and the baseline page.

## Q3: Meeting Copilot, works council or regulated regions

**Question:** Which meeting policy Copilot value should works council or regulated regions use?

Why it matters: Works councils and regulators judge transcript retention; this is the variant the AI council can adjust per region.

**Recommended:** Option A: No transcript is kept unless an organizer chooses it, which is the most defensible default for co-determination; the region's works council requirements are already a wave entry requirement (section 10).

| Option | Description |
| --- | --- |
| A | On (Enabled): Only during the meeting by default; organizers may save a transcript |
| B | Off (Disabled) until a works council agreement; organizers can still change it |
| C | Same value as the general workforce |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-005.
Scope, premises and consequences: spec revision `38a3fc3`; Learn facts of 2026-12-24. Sets the North Star value and rationale recorded in spec.md and the baseline page.

## Q4: Meeting Copilot, sensitive roles and templates

**Question:** How should Copilot be set for sensitive roles and meeting types (for example HR or board meetings)?

Why it matters: HR, legal and board meetings carry the highest privacy risk, and only templates can lock the organizer option.

**Recommended:** Option A: Only a locked template stops organizers from changing the option; Off in a policy is only a default that organizers can override.

| Option | Description |
| --- | --- |
| A | On (Enabled) policy plus Teams Premium templates locking Only during the meeting; policy-only fallback without Premium |
| B | Off (Disabled) policy for sensitive roles, no templates |
| C | Same value as the general workforce, no templates |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-005, FR-009.
Scope, premises and consequences: spec revision `38a3fc3`; Learn facts of 2026-12-24. Option A needs Teams Premium for templates; the page gives a policy-only fallback without it.

## Q5: Copilot in calls

**Question:** Which calling policy Copilot and call transcription values should apply?

Why it matters: Calls follow a separate calling policy, so without a value the Microsoft defaults apply silently.

**Recommended:** Option A: Both are Microsoft defaults, so calls keep Copilot help without saving any transcript, which matches ad hoc call expectations.

| Option | Description |
| --- | --- |
| A | Copilot On (Enabled), call transcription Off for all populations: Copilot only during calls, nothing retained |
| B | Copilot On with call transcription On for the general workforce; Off for regulated regions and sensitive roles |
| C | Copilot On for the general workforce; Copilot Off for regulated regions and sensitive roles |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-005.
Scope, premises and consequences: spec revision `38a3fc3`; Learn facts of 2026-12-24. Sets the North Star value and rationale recorded in spec.md and the baseline page.

**Group 2 (Q6–Q10)**

## Q6: Recording and transcription consent

**Question:** Should participants be asked to agree before recording and transcription (meeting participant agreement and call explicit recording consent)?

Why it matters: Consent prompts are a common works council request and appear in the Purview audit log.

**Recommended:** Option A: Consent is recorded in the Purview audit log where co-determination needs it, without adding a prompt to every meeting elsewhere.

| Option | Description |
| --- | --- |
| A | Turn on for works council or regulated regions only; keep Microsoft default Off elsewhere |
| B | Turn on for all populations |
| C | Keep the Microsoft default Off everywhere |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-002, FR-005.
Scope, premises and consequences: spec revision `38a3fc3`; Learn facts of 2026-12-24. Option A or B adds a consent prompt before recording or transcription in the affected meetings and calls.

## Q7: Facilitator by stage

**Question:** When should Facilitator be available?

Why it matters: Facilitator notes are stored as transcript data in OneDrive and the North Star already uses it for AI council notes.

**Recommended:** Option A: Matches the engineering projects use for council notes and the wave rollout; notes are transcript data, so regulated regions follow their entry requirement.

| Option | Description |
| --- | --- |
| A | Foundation: AI council and program team only (engineering projects use); then each wave's licensed users; regulated regions after works council clearance |
| B | Allowed for all licensed users from Foundation (Microsoft default) |
| C | Blocked until a section 11 evaluation |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-010.
Scope, premises and consequences: spec revision `38a3fc3`; Learn facts of 2026-12-24. Sets the North Star value and rationale recorded in spec.md and the baseline page.

## Q8: Admin role

**Question:** Which admin role should configure the Teams meeting and calling policies?

Why it matters: The issue and the identity baseline name different roles; the page must name one least-privileged role.

**Recommended:** Option A: The issue and the merged identity baseline disagree; least privilege and the existing identity baseline favor Teams Communications Administrator.

| Option | Description |
| --- | --- |
| A | Teams Communications Administrator, as the identity baseline already states |
| B | Teams Administrator, as the issue states |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-014.
Scope, premises and consequences: spec revision `38a3fc3`; Learn facts of 2026-12-24. Option B would contradict the identity baseline's role register and needs a correction there.

## Q9: Diagram structure and reading

**Question:** Should the diagrams read left to right as policy value, then organizer default option, then transcript saved, then Copilot during and after the meeting?

Why it matters: The diagram's structure decides what a reader sees at a glance about a policy value.

**Recommended:** Option A: It is the reading the issue asks for: a reader follows one policy value to its outcome at a glance.

| Option | Description |
| --- | --- |
| A | Yes: left-to-right decision flow as the issue describes, one row per North Star policy value |
| B | A grid: policy values as columns, organizer options as rows, Copilot availability in cells |
| C | One swimlane per population showing its policy and resulting experience |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-013, visual decision.
Scope, premises and consequences: spec revision `38a3fc3`; Learn facts of 2026-12-24. Decides the layout of both diagrams and the spec's Visual decision line.

## Q10: Diagram requirement

**Question:** Are the two diagrams (generic and product-specific) required for this page?

Why it matters: This records whether the diagram and its index entry are required deliverables.

**Recommended:** Option A: The issue's acceptance criteria and the two-tier diagram convention in docs/contributing.md call for both.

| Option | Description |
| --- | --- |
| A | Required: both diagrams with legend, caption and sources |
| B | Not required: the matrix table is enough |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-013, diagram decision.
Scope, premises and consequences: spec revision `38a3fc3`; Learn facts of 2026-12-24. Recorded as the spec's Diagram decision line; B would drop both diagrams and their index entries.

**Group 3 (Q11)**

## Q11: User-facing explanation in section 07

**Question:** Where in section 07 should the user-facing explanation of meeting and call Copilot behavior live?

Why it matters: Change managers need one plain-language explanation for employees and works councils.

**Recommended:** Option A: Change managers reuse templates; the works council link puts it where consultations start.

| Option | Description |
| --- | --- |
| A | A short message template in communication templates, linked from the works council part of change management |
| B | A paragraph in change management (works councils) only |
| C | A section on the new baseline page, linked from section 07 |
| Short | Provide a different short answer (5 words) |

Depends on: none. Covers: FR-012.
Scope, premises and consequences: spec revision `38a3fc3`; Learn facts of 2026-12-24. Decides which section 07 page gains the explanation and links.

## Blocked

None.

## Settled

- Custom dictionary owner and update process: settled by the one-home rule (`docs/contributing.md`); the Copilot settings register already owns it (platform owner, AI Administrator) and the baseline links there (FR-011). Not asked.

## Presentation record

```json
{"gate": "clarify", "revision": "38a3fc3", "presentation_id": "P60-C1", "ready_ids": ["Q1", "Q2", "Q3", "Q4", "Q5", "Q6", "Q7", "Q8", "Q9", "Q10", "Q11"], "prior_ids": []}
```
