---
feature: 028-identity-baseline
gate: clarify
round: 3
status: open
---

# Open questions: clarify round 3

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot Q1: A, Q2: yes`.
- **In a live agent session**, answer in chat when the agent asks.

`yes` or `recommended` accepts the recommended option. You can also answer in
your own words in five words or fewer for short-answer questions. Write
`defer Qn: <reason>` to defer a low-impact clarify question.

[Rounds 1 and 2](spec.md#clarifications) set the defaults. These questions
cover two licensing gaps, not a change to the Controlled pilot enforcement date.

## Q1: Global Administrator on E3

**Question:** How should an E3 tenant without Privileged Identity Management handle routine tasks that require Global Administrator? (FR-010)

Why it matters: Round 1 reserves Global Administrator for [emergency accounts](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/security-emergency-access) on E3, but [enabling the workflow and granting Microsoft Graph application permissions in it](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-admin-consent-workflow) require this role outside emergencies.

**Recommended:** Option A - Keep emergency accounts for recovery only and avoid relying on someone to remove elevated access manually. This adds a licensing prerequisite for these tasks.

| Option | Description |
| --- | --- |
| A | Require Privileged Identity Management before performing these tasks. Until licensed, mark them blocked. Once licensed, apply the one-hour activation and independent approval from FR-010. |
| B | Amend the E3 fallback to allow a named non-emergency admin a manually approved assignment for one task. A separate role administrator removes it within one hour and records evidence of removal. |
| Short | Provide a different short answer (≤5 words). |

## Q2: App-only agents without risk licensing

**Question:** May approved app-only agents run when E3 plus Agent 365 supports blocking unapproved identities but not blocking High agent risk? (FR-007)

Why it matters: [Microsoft's licensing requirements](https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-autonomous-agents#prerequisites) mean the tenant can enforce the first block at Controlled pilot but cannot evaluate risk for the identities it approves.

**Recommended:** Option A - Keep both protections mandatory for app-only access. Manual review cannot block a newly risky identity at sign-in.

| Option | Description |
| --- | --- |
| A | Enforce the unapproved-agent block with no exclusions until the High-risk block can also be enforced. Mark the unlicensed risk policy *Not created*. |
| B | Enforce the unapproved-agent block with approved exclusions. Mark the risk policy *Not created* and require weekly sponsor and security reviews of approved agents until licensed. |
| Short | Provide a different short answer (≤5 words). |
