---
feature: 028-identity-baseline
gate: clarify
round: 2
status: answered
---

# Open questions: clarify round 2

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot Q1: A, Q2: yes, Q3: B, Q4: A, Q5: A`.
- **In a live agent session**, answer in chat when the agent asks.

`yes` or `recommended` accepts the recommended option. You can also answer in
your own words in five words or fewer for short-answer questions. Write
`defer Qn: <reason>` to defer a low-impact clarify question.

Round 1 answers (Q1 A, Q2 B, Q3 A, Q4 A, Q5 A) are recorded in the spec's
`## Clarifications` section. Facts behind these questions were checked on
Microsoft Learn on 2026-12-14.

## Q1: Admin policy grant controls

**Question:** Which grant controls and enforcement stage should the admin Conditional Access policy use for the roles in the task-to-role matrix? (FR-003 (c))

Why it matters: admin accounts can change every other control in the baseline; the grant control decides whether a phished admin password plus a phone prompt is enough to get in.

**Recommended:** Option A: Microsoft recommends the *Phishing-resistant MFA* authentication strength for admin roles (Learn, updated 2026-03-25), it needs only Entra ID P1 so E5 and E3 tenants get the same policy, and enforcing at Controlled pilot gives admins Foundation to register passkeys.

| Option | Description |
| --- | --- |
| A | `<prefix>-Admins-AllResources-PhishResistantMFA-Device`: include the roles in the role matrix plus Microsoft's recommended admin role list, exclude `<emergency-access-accounts>`, all resources, grant authentication strength *Phishing-resistant MFA* **and** require a compliant device. Report-only at Foundation (admins register passkeys), On from Controlled pilot. Same on E5 and E3. |
| B | Keep the runbook's current row: any multifactor authentication method and a compliant device, report-only then On from Controlled pilot. |
| C | Option A, but enforced only from Production, to give admins two stages to register passkeys. |
| Short | Provide a different short answer (<=5 words) |

## Q2: App-only agent policies

**Question:** At which agent risk level and from which stage should the two app-only agent policies (block unapproved agent identities, and block risky agent identities) be enforced? (FR-003 (d), (e))

Why it matters: the unapproved-agent block is the main control on autonomous agents and doesn't depend on preview features, while the risk policy depends on agent risk, which is preview.

**Recommended:** Option A: it enforces the GA control early, uses Microsoft's documented threshold for agent identities (High), and keeps the preview risk policy in report-only until Production, the same as the agent-user policy you chose in round 1.

| Option | Description |
| --- | --- |
| A | `<prefix>-Agents-AllResources-BlockUnapproved` (all agent identities, exclude `<approved-agents-or-blueprints>`, Block): report-only at Foundation, On from Controlled pilot. `<prefix>-Agents-AllResources-BlockHighRisk` (all agent identities, agent risk High (preview), Block): report-only at Foundation and Controlled pilot, On from Production. |
| B | Option A, but the risk policy blocks agent risk Medium and High, to match the agent-user policy. |
| C | Both policies On from Controlled pilot (risk policy at High). |
| Short | Provide a different short answer (<=5 words) |

## Q3: Admin consent workflow

**Question:** Who should review admin consent requests, and how long should a request stay valid before it expires? (FR-011)

Why it matters: MCP servers and connectors need tenant-wide admin consent, so the reviewers and the expiry decide how fast a maker gets an answer and who is accountable for the permissions granted.

**Recommended:** Option A: a named group keeps reviewers accountable and auditable (being a reviewer grants no rights on Learn), 14 days fits the approval tiers without leaving stale requests, and sending Microsoft Graph application permissions to the AI council matches the High tier.

| Option | Description |
| --- | --- |
| A | Workflow on. Reviewers: a `<consent-reviewers>` group with the platform owner and the security and compliance reviewer, who approve with an eligible least-privileged consent role (the plan verifies it, for example Cloud Application Administrator) through Privileged Identity Management. Microsoft Graph application permissions: the AI council approves, then a Global Administrator grants them (Learn: only Global Administrators can approve these). Email notifications and expiry reminders on; requests expire after 14 days. |
| B | Option A, but requests expire after 30 days. |
| C | Option A, but reviewers are everyone who holds the consent role, instead of a named group. |
| Short | Provide a different short answer (<=5 words) |

## Q4: Target resources of the Copilot and Cowork user policy

**Question:** Which target resources should the Copilot and Cowork user policy (multifactor authentication plus a compliant device) use, given that Learn doesn't say whether the Cowork host app (*Weave / M365 Host App*) is in the Office 365 app group? (FR-003 (a))

Why it matters: if Cowork isn't in the targeted resources, Cowork users can reach Microsoft 365 data without the device check, and the control baseline's "MFA plus compliant device for Copilot and Cowork" isn't met.

**Recommended:** Option A: it keeps the existing North Star default (DR-095) where the product allows it and still covers Cowork by construction when it doesn't; the plan verifies selectability on Learn.

| Option | Description |
| --- | --- |
| A | The Office 365 app group plus *Weave / M365 Host App* selected by its application ID. If the plan finds the app can't be selected, the policy targets All resources for the same users instead, and the change is recorded in the decision log. |
| B | All resources from the start for the same users: simplest and covers Cowork for certain, but extends the device requirement to every app those users reach. |
| C | The Office 365 app group plus *Weave / M365 Host App* if selectable; otherwise the Office 365 app group only, with Cowork recorded as a known limitation and checked in the sign-in logs. |
| Short | Provide a different short answer (<=5 words) |

## Q5: Session controls of the Copilot and Cowork user policy

**Question:** Which session controls should the Copilot and Cowork user policy apply? (FR-008)

Why it matters: session controls decide how often users must sign in again; too short adds prompts without security gain on managed devices, too long keeps a stolen session alive.

**Recommended:** Option A: the policy already requires a compliant device, so the main risk that sign-in frequency addresses (an unmanaged device) is blocked, and the sign-in risk policy from round 1 already forces reauthentication when a session looks risky.

| Option | Description |
| --- | --- |
| A | None: keep Microsoft's default session lifetime. The compliant-device grant excludes unmanaged devices, and the sign-in risk policy forces reauthentication on Medium and High risk. Token protection isn't used because Learn doesn't list Copilot resources (FR-008). |
| B | Sign-in frequency every 12 hours. |
| C | Sign-in frequency every 24 hours and persistent browser session *Never persistent*. |
| Short | Provide a different short answer (<=5 words) |
