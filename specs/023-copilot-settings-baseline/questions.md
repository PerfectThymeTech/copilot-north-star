---
feature: 023-copilot-settings-baseline
gate: clarify
round: 1
status: answered
---

# Open questions: clarify round 1

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot Q1: A, Q2: yes, Q3: B, Q4: recommended, Q5: A`.
- **In a live agent session**, answer in chat when the agent asks.

`yes` or `recommended` accepts the recommended option. You can also answer in
your own words in five words or fewer for short-answer questions. Write
`defer Qn: <reason>` to defer a low-impact clarify question.

## Q1: Home of the settings register

**Question:** Which section should own the Copilot settings register page? (FR-001)

Why it matters: The home decides which page's decision rules (who may change a default) the register inherits and where reviewers look at each gate.

**Recommended:** Option A: The section 05 control baseline already owns the North Star default settings and the rule for who may change them, so a sibling page keeps one rule and one home.

| Option | Description |
| --- | --- |
| A | New page in section 05: `docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md`, linked from the control baseline default settings |
| B | New page in section 08: next to [tenant and environments](../../docs/08-integration-workflows/tenant-and-environments.md), as tenant configuration |
| C | Extend the existing section 05 control baseline page with a new register table instead of a new page |
| Short | Provide a different short answer (<=5 words) |

You can reply with the option letter (e.g., "A"), accept the recommendation by saying "yes" or "recommended", or provide your own short answer.

## Q2: Structure and reading of the settings map diagrams

**Question:** Should the two diagrams follow the issue's settings map: Copilot > Settings categories on the left, the services some settings hand off to on the right, and every setting marked with its North Star value class? (FR-012)

Why it matters: The diagrams are the visual a reader takes in first; their structure decides what a platform owner sees at a glance and must stay readable in grayscale.

**Recommended:** Option A: It matches the issue's expected visual and answers "where is each setting changed, and what's our value" in one view. Value classes use a marker shape and a text tag, not color alone, so they read in grayscale.

| Option | Description |
| --- | --- |
| A | Settings map as in the issue. Left: the four categories (User access, Data access, Copilot actions, Other settings) plus the Copilot app experience controls, each listing its settings. Right: the handoff services (Microsoft 365 Apps admin center Cloud Policy, Teams admin center, Edge management service, Purview, Viva, and any others kept in scope after Q3). Each setting carries a value class tag: On, Scoped to groups, Off until evaluated, Fixed by Microsoft, or Linked elsewhere. Generic diagram uses neutral labels; product-specific diagram uses the official icons |
| B | Stage view: one column per maturity stage (Foundation to Scale) showing which settings change value at each stage, with handoff services in a footer band |
| C | Both: the settings map (A) as the product-specific diagram and the stage view (B) as the generic diagram |
| Short | Provide a different short answer (<=5 words) |

You can reply with the option letter (e.g., "A"), accept the recommendation by saying "yes" or "recommended", or provide your own short answer.

## Q3: Entries Microsoft Learn lists beyond the issue's table

**Question:** Which entries that Microsoft Learn lists under Copilot > Settings, but the issue's table doesn't, should become register rows? (FR-002)

Why it matters: The acceptance criteria require "every setting Learn documents", and Learn (checked 2026-12-11) also lists Copilot in Bing, Edge, and Windows (information only), Copilot in Edge (link to Edge configuration policies), Copilot pay-as-you-go billing (link to Billing & usage), Copilot in Power Platform and Dynamics 365 (link), Data security and compliance (link to Purview), a Microsoft Security Copilot entry (separate portal), and app experience controls (Search, Create brand kit, Copilot key, and a second Pages Cloud Policy for code previews). Learn doesn't show the issue's "Access to usage-based billing experiences" entry on that page.

**Recommended:** Option A: A complete register is what a gate reviewer can check against; one-line link rows cost little and prevent "is this missing or out of scope?" questions, while out-of-scope topics still get no North Star value here.

| Option | Description |
| --- | --- |
| A | Every entry Learn lists becomes a row. Configurable entries in scope get a North Star value; link-only entries owned elsewhere (Edge, #34; pay-as-you-go billing, #36; Purview) link to their home; out-of-scope entries (Power Platform and Dynamics 365, Security Copilot) are listed as out of scope with a link; the code previews Cloud Policy gets a value with Pages and Notebooks. The usage-based billing row stays as a link to #27 with status "not shown on the Learn page, 2026-12-11" |
| B | Only the issue's table plus the code previews Cloud Policy; the other Learn entries are listed in one "Not covered" note under Known limitations |
| C | Only configurable settings (any entry that only links or informs is left out) |
| Short | Provide a different short answer (<=5 words) |

You can reply with the option letter (e.g., "A"), accept the recommendation by saying "yes" or "recommended", or provide your own short answer.

## Q4: North Star value for the Microsoft 365 Admin agent

**Question:** What North Star value should *Microsoft Copilot in admin centers* (the Microsoft 365 Admin agent) have, given that Microsoft pre-installs it for all admins and every write action needs admin confirmation? (FR-009)

Why it matters: The issue proposes "off until evaluated", but the verified facts ([S-573], 2026-12-11) show Microsoft's default is effectively on for every admin, the agent acts only within each admin's Microsoft Entra roles, and Learn doesn't say whether the setting can be scoped to groups. Turning it off is a change from Microsoft's default that the AI council would own.

**Recommended:** Option A: Section 02's rule keeps new tools that act on the tenant off until evaluated; an agent that can change tenant settings through natural language carries prompt injection and misconfiguration risk, and the section 11 evaluation can be short because roles and confirmation already limit it.

| Option | Description |
| --- | --- |
| A | Off from Foundation until a section 11 evaluation, then on for all admins at Controlled pilot (tenant-wide, because group scoping isn't documented); deviation (earlier use) needs the AI council |
| B | Keep Microsoft's default (on for all admins) from Foundation, recorded as a decision: existing Entra roles and confirmation for every write action are the control; the section 11 evaluation runs in parallel |
| C | On at Foundation only for read-only admin roles (Global Reader and reports readers) through role assignment, then all admins after the evaluation |
| Short | Provide a different short answer (<=5 words) |

You can reply with the option letter (e.g., "A"), accept the recommendation by saying "yes" or "recommended", or provide your own short answer.

## Q5: Who approves a deviation from a register value

**Question:** Who should approve a deviation from a North Star value in the register: the AI council for every setting, or split by the kind of setting? (FR-005, FR-016)

Why it matters: User story 3 needs one named approver per row; the control baseline rule names the AI council for its defaults, and the issue allows "the AI council or the platform owner".

**Recommended:** Option A: It keeps the control baseline rule for anything that changes data flows, providers, or AI capabilities, and avoids sending routine operational changes (group membership, pinning, dictionary entries) to the council.

| Option | Description |
| --- | --- |
| A | Split: the AI council approves deviations for settings that change a data flow, a provider, or a user-facing AI capability (for example web search, AI providers, Azure DevOps data, People Skills, image generation, Vision, Admin agent, Frontier scope); the platform owner approves operational deviations (pinning timing, custom dictionary, membership of the groups a row already scopes to, diagnostics log submissions) |
| B | The AI council approves every deviation, as for the control baseline defaults |
| C | The platform owner approves every deviation and reports them to the AI council at each gate review |
| Short | Provide a different short answer (<=5 words) |

You can reply with the option letter (e.g., "A"), accept the recommendation by saying "yes" or "recommended", or provide your own short answer.
