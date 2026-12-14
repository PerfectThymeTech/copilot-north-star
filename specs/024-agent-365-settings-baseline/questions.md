---
feature: 024-agent-365-settings-baseline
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

For each question, reply with the option letter, say `yes` or `recommended`
to accept the recommendation, or give your own answer in five words or fewer.

[Round 1 decisions](./spec.md#session-2026-12-14) stand. The options below
are proposed North Star rules, not Microsoft defaults.

## Q1: The ownerless-agent deadline

**Question:** How should the platform owner meet the 30-day deadline if the next weekly rule run or monthly manual review falls after it? (FR-010)

Why it matters: [Section 04](../../docs/04-governance-operating-model/agent-and-extension-lifecycle.md#lifecycle-ownerless-and-unmanaged-agents) requires resolution within 30 days, but the weekly rule only catches unused agents still ownerless after 30 days.

**Recommended:** Option A - Track each deadline from the loss of ownership and manually block unresolved cases on day 30. This preserves the full reassignment window regardless of license or review day.

| Option | Description |
| --- | --- |
| A | At owner departure, set a day-30 follow-up. Assign a new owner by then or manually block unresolved agents on day 30, including those with usage. |
| B | Act at the last review before the deadline, even if that means blocking earlier. If no review falls in the window, act at owner departure. |
| Short | Provide a different short answer (<=5 words) |

In both options, temporary ownership doesn't reset the deadline. Keep the weekly
unused-agent rule as a backstop and count the further 30 days to deletion from
the actual block, not from the loss of ownership.

## Q2: Agent feedback sharing

**Question:** When, if ever, should agent developers receive users' ratings and comments? (FR-012)

Why it matters: This setting controls who receives feedback, not whether users can rate agents or send [in-product feedback to Microsoft](../../docs/05-security-compliance-responsible-ai/control-baseline.md#control-baseline-default-settings).

**Recommended:** Option A - Select reviewed internal agents from Controlled pilot onward so makers can improve them without sending comments to external publishers by default.

| Option | Description |
| --- | --- |
| A | *No agents* at Foundation; *Selected agents* from Controlled pilot, limited to reviewed organization-built agents. External sharing requires a vendor review and an AI council exception. |
| B | *No agents* throughout. Route feedback through internal support instead. |
| C | *No agents* through Controlled pilot; *Selected agents* from Production for reviewed organization-built agents only. Never include external publishers. |
| Short | Provide a different short answer (<=5 words) |

## Q3: Registry action approvals

**Question:** Which actions need another decision from the risk-tier approver after an agent is approved? (FR-015)

Why it matters: Repeating approval for routine operations adds delay, but restoring access or widening the audience can change the risk.

**Recommended:** Option A - Keep routine actions with the platform owner and require fresh approval before restoring access or changing the approved scope.

In both options the tier approver decides requests, including updates and
reactivations. An AI Administrator carries out the decisions. For an
[incident](../../docs/05-security-compliance-responsible-ai/incident-response.md#incident-containment-actions),
block immediately and record the decision afterward. Otherwise, the platform
owner approves blocks in advance. The platform owner approves deletion after
the [retirement notice](../../docs/06-extensibility/publishing-and-catalog.md#catalog-retirement)
or the ownerless process, as applicable.

| Option | Description |
| --- | --- |
| A | Platform owner approves publication, deployment, pinning and owner assignment within scope. Return to the tier approver for unblock, restore or a scope change. |
| B | Also require a fresh tier decision for each deployment, pin or permanent owner change, even within scope. Keep temporary assignment and in-scope publication with the platform owner. |
| Short | Provide a different short answer (<=5 words) |

## Q4: Read access and privileged roles

**Question:** Should platform reviewers have standing AI Reader access or activate it only when they need it? (FR-016)

Why it matters: Reviewers need registry visibility without permission to change settings or approve their own work.

**Recommended:** Option A - Activate AI Reader for each review so access ends when the review window closes.

Both options reserve AI Administrator for non-maker operators, use separate
specialist roles for template prerequisites, and make those write roles
eligible for activation through Privileged Identity Management rather than
permanent. Neither assigns Global Administrator for routine work. Follow
[section 05's fallback](../../docs/05-security-compliance-responsible-ai/identity-and-access.md#recommendations)
where activation isn't licensed; #28 owns the policy.

| Option | Description |
| --- | --- |
| A | AI Reader is eligible only. Reviewers activate it for each review. |
| B | Allow standing AI Reader for daily operations reviewers by documented exception. Other reviewers activate it on demand. |
| Short | Provide a different short answer (<=5 words) |

## Q5: Tags across business units

**Question:** How should the platform owner represent business units when tenant tags cannot cover every unit individually? (FR-013)

Why it matters: The 50-tag tenant limit includes risk, ownership and lifecycle tags, and users can apply tags that differ from the approved catalog record.

**Recommended:** Option A - Group units by parent division so users can still filter by ownership rather than searching a single “Other” category.

Both options reserve three risk tags (Low, Medium, High) and six state tags
(Draft, In review, Published, Deprecated, Blocked, Retired). The platform
owner reconciles user-applied tags against the [section 06 catalog](../../docs/06-extensibility/publishing-and-catalog.md) monthly and retires
obsolete tags only after remapping affected agents.

| Option | Description |
| --- | --- |
| A | Use up to 41 ownership tags. Group units under parent divisions as needed; record the exact unit in the catalog. |
| B | Use up to 40 individual unit tags and one shared “Other” tag. Look up the exact unit in the catalog. |
| Short | Provide a different short answer (<=5 words) |
