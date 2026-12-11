---
feature: 023-copilot-settings-baseline
gate: clarify
round: 2
status: answered
---

# Open questions: clarify round 2

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot Q1: A, Q2: yes, Q3: A, Q4: recommended`.
- **In a live agent session**, answer in chat when the agent asks.

`yes` or `recommended` accepts the recommended option. You can also answer in
your own words in five words or fewer for short-answer questions. Write
`defer Qn: <reason>` to defer a low-impact clarify question.

Round 1 answers (Q1–Q5: A) are recorded in `spec.md` under
`## Clarifications`.

## Q1: The issue's proposed values

**Question:** Should the register adopt the issue's remaining proposed values as the North Star values, changed only where plan research finds a verified fact that differs (each change recorded with its reason and shown at analyze)? (FR-004, FR-009)

Why it matters: The issue calls its values "proposals for clarify to confirm or change", and so far only the Admin agent value has been confirmed.

**Recommended:** Option A: The proposals already apply section 02's "off until evaluated" rule to new data flows and keep everyday productivity features on, so the register stays opinionated without a second design pass.

| Option | Description |
| --- | --- |
| A | Adopt as proposed: Frontier scoped to the section 07 champion subset; self-service purchases prevented; taskbar pin on for all users at the section 07 launch; Azure DevOps data off until evaluated, then engineering groups; People Skills off until the privacy review; licensing recommendations on; image generation on; Vision off until evaluated, then on; advanced package uploads scoped to the release pipeline identities and a maker test group; custom dictionary on, owned by the platform owner; diagnostics logs only for support cases after a security review; Pages and Notebooks on once Purview coverage is verified; brand kit on, owned by the brand team |
| B | Adopt them, but treat every user-facing AI capability that creates new content (image generation, Pages and Notebooks) as off until a section 11 evaluation, like Vision |
| Short | Name the rows to change (<=5 words) |

## Q2: Value for code previews in Copilot Chat and Copilot Pages

**Question:** What North Star value should the Cloud Policy *Enable code previews for AI-generated content in Microsoft Copilot Chat and Copilot Pages* have? (FR-002, FR-008)

Why it matters: The issue doesn't propose a value. The setting lets users run AI-generated code previews and build lightweight apps, it's Enabled by Microsoft default, and the Learn admin page for it doesn't describe where those apps are stored or how labels and sharing apply to them.

**Recommended:** Option B: Running AI-generated code is a new capability, and section 02 keeps new tools off until evaluated. A section 11 evaluation can confirm storage, sharing, and label coverage before broad use.

| Option | Description |
| --- | --- |
| A | Same as Pages and Notebooks: on for all users once Purview coverage is verified; the AI council approves deviations |
| B | Off from Foundation until a section 11 evaluation, then on for all users from Controlled pilot; earlier use needs the AI council; recorded as a deliberate change from Microsoft's default |
| C | Off for most users; on only for a maker group (the section 06 maker audience) from Controlled pilot |
| Short | Provide a different short answer (<=5 words) |

## Q3: The app experience *Search* entry

**Question:** How should the register treat the Copilot app's *Search* entry, which Learn says is managed as Microsoft Search under Settings > Search & intelligence, including item insights? (FR-002)

Why it matters: This entry covers a whole Microsoft Search configuration area, not one Copilot setting. Item insights use people's activity signals, which is a works council topic, and the issue's scope is Copilot > Settings and the Cloud Policy settings it links to.

**Recommended:** Option A: A link row keeps the register complete for gate reviews without setting values for a configuration area that's outside the issue's scope and whose effect on Copilot Learn doesn't describe.

| Option | Description |
| --- | --- |
| A | Link-only row (Linked elsewhere): the path, the role, and a link to Microsoft Search and item insights on Learn, with no North Star value |
| B | Link row for Microsoft Search setup, plus a North Star value for item insights: on (the Microsoft default), with a works council deviation the AI council approves |
| C | Link row for Microsoft Search setup, plus item insights off until the section 09 privacy review, like People Skills |
| Short | Provide a different short answer (<=5 words) |

## Q4: Approver for a self-service purchase deviation

**Question:** Who should approve a deviation from "prevent self-service purchases" (for example, "trials only" during a funded discovery phase)? (FR-005)

Why it matters: The issue names the cost owner, but the round 1 approver split (Q5) names only the AI council and the platform owner.

**Recommended:** Option A: License spend is a cost decision, and the section 04 decision rights already send cost activities to the cost owner through the section 03 cost responsibility allocation.

| Option | Description |
| --- | --- |
| A | The cost owner, as the issue proposes, for settings that change license spend; FR-005 names the cost owner as a third approver for these settings |
| B | The platform owner (an operational deviation under the round 1 split), after consulting the cost owner |
| C | The AI council |
| Short | Provide a different short answer (<=5 words) |

You can reply with the option letter (e.g., "A"), accept the recommendation by saying "yes" or "recommended", or provide your own short answer.
