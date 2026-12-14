---
feature: 028-identity-baseline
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

Facts behind these questions were checked on Microsoft Learn on 2026-12-13
(see the spec's *Facts checked during specify* table). Later rounds will cover
the admin policy's authentication strength, the stage at which the app-only
agent block is enforced, the consent reviewers and request expiry, and the
deviation approvers.

## Q1: Home of the identity baseline

**Question:** Where should the reference Conditional Access policies, the task-to-role matrix with Privileged Identity Management settings, and the consent configuration live? (FR-001)

Why it matters: it decides which pages the change creates or grows, where the section 06 and section 08 links point, and how the length rule applies.

**Recommended:** Option A: the identity and access page is already over 900 words with a length justification, and these three tables would roughly double it. A new page follows the precedent of the Copilot settings baseline (`copilot-settings-baseline.md`), and identity and access keeps its summary defaults and links to it.

| Option | Description |
| --- | --- |
| A | A new section 05 page, `docs/05-security-compliance-responsible-ai/identity-baseline.md`, linked from identity and access and from the control baseline. Identity and access keeps its defaults in summary form, and its role table moves to the new page. |
| B | New subsections inside `identity-and-access.md`: one longer page, and the existing role table grows in place. |
| C | Split: the Conditional Access policies on a new page; the role matrix, Privileged Identity Management, and consent stay in identity and access. |
| Short | Provide a different short answer (<=5 words) |

## Q2: Structure of the two diagrams

**Question:** Should both diagrams (generic and product-specific) use the three lanes the issue describes, Delegated (on-behalf-of), App-only, and Agent user, each read left to right as token subject, then the Conditional Access policy that targets it, then the resource? (FR-016)

Why it matters: a reader must see at a glance which policy covers which agent; the structure decides what the diagrams show and how the review checks them.

**Recommended:** Option A: it's the issue's expected reading, and the two "doesn't apply" markers show the two mistakes reviewers most need to catch (an agent identity policy doesn't cover a delegated agent, and an all-users policy doesn't cover an agent user).

| Option | Description |
| --- | --- |
| A | Three horizontal lanes (Delegated, App-only, Agent user). Each lane: token subject → the policy name pattern(s) that target it → the resource (Copilot, Cowork host app, Microsoft 365 data, MCP server). Two "doesn't apply" markers (dashed line with a cross and a text label, not color alone): agent identity policy → delegated lane, and all-users policy → agent user lane. Legend for the line and marker styles. |
| B | The same three lanes plus a fourth lane for admins (admin policy and Privileged Identity Management activation). |
| C | One small diagram per access pattern (three per tier) instead of one diagram with three lanes. |
| Short | Provide a different short answer (<=5 words) |

## Q3: Agent-user access pattern

**Question:** What should the North Star recommend for agents that sign in with their own agent user account (agent user targeting and agent risk are preview on Learn, policies for all users don't include agent users, and the only grant control is Block)? (FR-003 (f))

Why it matters: without a policy, agent users have no Conditional Access at all, because user policies don't apply to them; with one, the baseline depends on two preview features.

**Recommended:** Option A: it's Microsoft's documented example, it fills the gap user policies leave, and report-only until Production keeps two preview features from blocking agents before the pilot has shown their effect.

| Option | Description |
| --- | --- |
| A | A reference policy `<prefix>-AgentUsers-AllResources-BlockRisk`: include *All agent users* (preview), all resources, agent risk Medium and High (preview), grant Block. Report-only at Foundation and Controlled pilot, On from Production. License: Microsoft 365 E7, or Agent 365 with Entra ID P2 or Microsoft 365 E5; without it, the North Star doesn't create agent users. |
| B | "Not used": the North Star doesn't create agent users until agent user targeting is GA; an agent user is a deviation the AI council approves. |
| C | Option A plus a second policy that blocks all agent users except approved ones, selected by a custom security attribute `<approved-agent-attribute>`. |
| Short | Provide a different short answer (<=5 words) |

## Q4: Risk-based policies for users

**Question:** Which sign-in risk and user risk policies should the baseline recommend, and whom should they cover? (FR-003 (b))

Why it matters: risk policies are the main defence against a stolen session reaching Copilot and Cowork, and the scope decides whether the baseline touches policies beyond Copilot users.

**Recommended:** Option A: these are the thresholds Microsoft recommends, risk is a property of the account rather than the app, so scoping it to Copilot users only would leave the same stolen account open elsewhere; a tenant that already has equivalent policies maps them instead of creating duplicates.

| Option | Description |
| --- | --- |
| A | Two policies for all users (Copilot users included), all resources, excluding `<emergency-access-accounts>`: sign-in risk Medium and High → require multifactor authentication with sign-in frequency *Every time*; user risk High → require a secure password change (or the risk remediation control where the plan finds it available) with sign-in frequency *Every time*. Report-only at Foundation, On from Controlled pilot. E5 (Entra ID P2). E3 fallback: no risk policies; a weekly manual review of risky sign-ins by the security and compliance reviewer. |
| B | The same thresholds, but scoped to `<copilot-users>` and the Office 365 app group and Cowork host app only. |
| C | Stricter: sign-in risk High → Block, Medium → multifactor authentication; user risk Medium and High → secure password change. |
| Short | Provide a different short answer (<=5 words) |

## Q5: Privileged Identity Management settings

**Question:** Which Privileged Identity Management settings should apply to the privileged roles in the task-to-role matrix? (FR-010)

Why it matters: these settings decide how long an admin holds Copilot, agent, and Conditional Access rights and who must approve the most powerful roles.

**Recommended:** Option A: no standing access and short activations limit the blast radius of a stolen admin session, while approval only for the two roles that can grant every other role avoids slowing routine Copilot administration.

| Option | Description |
| --- | --- |
| A | Eligible assignments only (no standing active assignment except the two `<emergency-access-accounts>`); every activation needs multifactor authentication and a justification; maximum activation 4 hours, or 1 hour for Global Administrator and Privileged Role Administrator, which also need approval by `<pim-approvers>` (not the requester); eligible assignments expire after 12 months, with quarterly access reviews. E3 fallback (no Privileged Identity Management): named active assignments only, Global Administrator only through the emergency accounts, and a quarterly manual review. |
| B | The same, but the Microsoft default maximum activation (8 hours) for every role and approval only for Global Administrator. |
| C | Option A, plus approval for every privileged role in the matrix. |
| Short | Provide a different short answer (<=5 words) |
