---
feature: 024-agent-365-settings-baseline
gate: clarify
round: 1
status: answered
---

# Open questions: clarify round 1

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot Q1: A, Q2: yes, Q3: B, Q4: A, Q5: A`.
- **In a live agent session**, answer in chat when the agent asks.

`yes` or `recommended` accepts the recommended option. You can also answer in
your own words in five words or fewer for short-answer questions. Write
`defer Qn: <reason>` to defer a low-impact clarify question.

Facts used below were checked on Microsoft Learn on 2026-12-13 (see the
*Facts checked during specify* table in `spec.md`). Later rounds will cover
agent feedback sharing, the tag taxonomy, registry action approvals, and the
roles matrix.

## Q1: Third-party agents and the *built by external publishers* category

**Question:** Which North Star value should *Allow agents and plugins built by external publishers* take at each stage, and how is one vetted third-party agent made available? (FR-007)

Why it matters: Turning the category on shows every external agent and plugin in the Agent store at once, but section 04 says third-party agents are never below Medium and need a vendor review first; Learn doesn't document a per-agent exception, and the agent request workflow supports only Microsoft-built agents (admins can't approve third-party agents there).

**Recommended:** Option A: it keeps the section 04 rule (no third-party agent before a vendor review) without relying on an undocumented exception, and makes turning the whole category on a recorded AI council decision with compensating controls.

| Option | Description |
| --- | --- |
| A | Off at every stage. Plan research looks for a documented per-agent path (for example, deploying one external agent while the category is off); if Learn documents one, the baseline uses it for each vetted agent. If not, turning the category on is a deviation the AI council approves, with compensating controls: User access stays group-scoped, installed external agents are reviewed weekly, and any agent without a vendor review is blocked. |
| B | Off at Foundation and Controlled pilot; on from Production, with a weekly registry check that blocks every external agent or plugin that hasn't passed a vendor review. |
| C | Off at Foundation; on from Controlled pilot for pilot groups only (through User access), with the vendor review done before a business unit uses the agent rather than before it's visible. |
| Short | Provide a different short answer (<=5 words) |

## Q2: When User access widens to all users

**Question:** At which stage should Agents > Settings > User access move from specific groups to All users? (FR-008)

Why it matters: User access decides who can use and install any agent or plugin, including Microsoft-built ones, so the stage it widens sets the audience of every agent in the tenant; the issue says "specific groups that follow the section 07 waves until Production", which can be read either way.

**Recommended:** Option A: a group that grows with each section 07 wave reaches the whole organization at the organization-wide launch without a separate switch, keeps a single lever to pause the rollout during Production, and moves to Microsoft's default (All users) only once the program is stable at Scale.

| Option | Description |
| --- | --- |
| A | Specific users or groups at Foundation (platform team and makers), Controlled pilot (pilot groups), and Production (groups that follow the section 07 waves); All users from Scale. |
| B | Specific users or groups at Foundation and Controlled pilot; All users from Production. |
| C | Specific users or groups at every stage, so new joiners get agents only after onboarding adds them to the group. |
| Short | Provide a different short answer (<=5 words) |

## Q3: Policy template per risk tier

**Question:** Which policy template should the baseline require for Low, Medium, and High tier agents? (FR-011)

Why it matters: Microsoft's default template is generally available, but Learn says custom templates (the only way to add Conditional Access for agents, access packages, and custom security attributes) are preview, Frontier-only, and "custom policies aren't yet supported", and section 04 forbids a High-tier control that relies only on a preview feature.

**Recommended:** Option A: it uses only the generally available template at every tier and still gives High-tier agents Conditional Access and access packages, applied in Microsoft Entra where they don't depend on a preview template.

| Option | Description |
| --- | --- |
| A | Microsoft's default template at every tier; for Medium and High, every default policy that needs setup (SharePoint admin center, Defender, Purview) is configured before publishing. High adds Conditional Access for agents and access packages configured directly in Microsoft Entra (contents in #28), not through a custom template, until custom templates are generally available; revalidation then moves them into a High-tier custom template. Without Agent 365 or Microsoft 365 E7, each tier uses the monthly manual registry review and the section 05 controls. |
| B | Default template for Low and Medium; a High-tier custom template (Conditional Access, access packages, custom security attributes) now, in Frontier tenants, backed by the same Entra policies applied directly so the High tier doesn't rely only on the preview. |
| C | Default template for Low; one custom template for Medium and High. |
| Short | Provide a different short answer (<=5 words) |

## Q4: Structure of the two lifecycle diagrams

**Question:** Should the generic and product-specific diagrams show the agent lifecycle left to right (requested, approved, published, operating, ownerless, retired or blocked), with each step labeled with the Agents > Settings control or registry action that enforces it? (FR-018)

Why it matters: The diagrams are what a platform owner and the AI council read first, so their structure decides what they see at a glance: the order of the lifecycle, the control behind each step, and which steps need Agent 365 or Microsoft 365 E7.

**Recommended:** Option A: it's the reading the issue describes, and adding the approver and a license marker per step answers user stories 1 and 3 in one view.

| Option | Description |
| --- | --- |
| A | One lifecycle row, left to right: Requested → Approved → Published → Operating → Ownerless → Retired or blocked. Each step box names the enforcing control (for example *Agents > All agents > Requests*, *Publish to store* with a policy template, *User access* and *Agent and plugin access*, *agent management rules*, *Block* and *Delete*) and the approver; a marker shape and text tag show whether the step needs Agent 365 or Microsoft 365 E7 (readable in grayscale). The generic diagram uses neutral labels; the product-specific diagram uses official icons. |
| B | A two-column map: Agents > Settings entries and registry actions on the left, lifecycle states on the right, with a line from each control to the state it enforces. |
| C | Swimlanes by role (maker, tier approver, AI Administrator, platform owner), with the lifecycle steps running across the lanes. |
| Short | Provide a different short answer (<=5 words) |

## Q5: Which agent management rules run, and how often

**Question:** Which agent management rules should the North Star run, how often, and with which value of N for stale publish requests? (FR-009, FR-010)

Why it matters: The rules are how Agent 365 meets the 30-day ownerless target at scale; the cadence decides whether the target holds, and *Install Microsoft agents* installs for all users, which conflicts with the narrowest-audience rule if run too early.

**Recommended:** Option A: a weekly run keeps every ownerless agent inside the 30-day target with room for the manager to respond, N = 30 days is longer than the High-tier decision time (20 business days), and holding back tenant-wide installs keeps the narrowest-audience rule.

| Option | Description |
| --- | --- |
| A | From the stage Agent 365 or Microsoft 365 E7 is licensed (otherwise the monthly manual review): run *Reassign ownerless Agent Builder agents to manager* weekly; the platform owner becomes temporary owner of other ownerless agents. Run *Block ownerless agents without usage* weekly for agents still ownerless after 30 days; delete them after a further 30 days blocked. Run *Reject publish requests older than N days* weekly with N = 30. Run *Install Microsoft agents* only from Scale, only for Microsoft agents the catalog approves for everyone. Run *Apply template* once after a template or tier change. |
| B | The same rules, but run monthly as part of the registry review (less admin effort; some ownerless agents exceed 30 days). |
| C | Reassign weekly and reject stale requests (N = 30), but no automatic block: the platform owner decides each block of an ownerless agent manually. |
| Short | Provide a different short answer (<=5 words) |
