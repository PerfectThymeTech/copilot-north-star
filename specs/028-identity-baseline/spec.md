# Feature Specification: Identity Baseline for Copilot, Cowork, and Agents

**Feature Branch**: `copilot/feature-identity-baseline-copilot-cowork`

**Created**: 2026-12-13

**Status**: Draft

**Issue**: #28

**Input**: User description: "Issue #28: [Feature]: Identity baseline for Copilot, Cowork, and agents (Conditional Access policies, admin roles, PIM, consent). An identity configuration baseline with a reference set of Conditional Access policies (name pattern, users and agents, target resources, conditions, grant and session controls, exclusions, and state per stage), an admin role matrix with Privileged Identity Management settings, and a consent configuration, with exactly one opinionated recommended value per setting, its reason, trade-off, and deviation rule. Tenant-specific values stay as `<placeholders>`."

## Context

Section 05 [identity and access](../../docs/05-security-compliance-responsible-ai/identity-and-access.md) and the [control baseline](../../docs/05-security-compliance-responsible-ai/control-baseline.md) set the intent: multifactor authentication plus a compliant device for Copilot and Cowork on the Office 365 app group, report-only first, user consent limited to verified publishers, named admin roles, Privileged Identity Management, and agent sponsors. The section 08 [identity runbook](../../docs/08-integration-workflows/identity-runbook.md) holds a four-row reference policy table and tenant restrictions. The section 05 *Deferred detail* entry still defers "Tenant-specific Conditional Access values" to an organization annex, so the North Star has no reusable policy definitions: no session controls, no risk-based policies, no policy per agent access pattern, no task-to-role matrix with Privileged Identity Management settings, and no admin consent workflow configuration that the section 06 MCP and connector procedures can rely on. Constitution principle I doesn't accept a design that stays conceptual without stating how it's realized at scale.

### Facts checked during specify (Microsoft Learn, 2026-12-13)

| Fact | Finding | Source |
|---|---|---|
| Agent access patterns | Three patterns, each with its own token subject and policy target: on-behalf-of (delegated) targets users and groups; app-only targets the agent identity or agent identity blueprint; agent-user access targets the agent's user account. "Create separate policies for each token subject." A policy that targets an agent identity doesn't apply to the agent's user account, and the reverse. Page updated 2026-12-10. | [S-322] |
| Delegated agents | "Because the signed-in user is the token subject in this flow, Conditional Access evaluates policies assigned to that user … Selecting an agent identity as the policy subject doesn't cover agent requests made on behalf of the user." The OBO token exchange is itself evaluated. | [S-322] |
| Agent Conditional Access status and licensing | The overview page shows licensing (Microsoft 365 E7, or Microsoft Agent 365 with at least Microsoft Entra P1 or Microsoft 365 E3) and no preview banner. Preview parts named on the related pages: agent user targeting, agent risk, and the agent execution environments condition. Conditional Access doesn't apply when a blueprint gets a Graph token to create an agent identity or agent user, or when an agent uses API keys. | [S-322], [S-244], new source (agent users) |
| App-only agents | Recommended policy: block all agent identities, exclude the approved agent identities or blueprints (object picker or custom security attributes), target all resources, report-only first. Agent risk-based policies need Microsoft Entra ID P2 or Microsoft 365 E5 with Agent 365, or E7. Role: at least Conditional Access Administrator. Page updated 2026-10-07. | [S-244] |
| Agent users | Agent user targeting is preview. Policies that target all users don't include agent user accounts, and group-based inclusion and exclusion aren't supported: target "All agent users", individual agent users, or custom security attributes. The only grant control is Block. Microsoft's example blocks agent users at medium and high agent risk (preview). Device compliance applies only to agents on an Intune-managed Windows 365 Cloud PC for Agents. Page updated 2026-12-07. | new source: https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-agent-user |
| ID Protection for agents | Page title "Risky agents (preview)", updated 2026-12-11. ID Protection for agents needs Microsoft 365 E7, or Agent 365 with at least Entra ID P2 or Microsoft 365 E5; Dynamic agent risk needs E7. Security Administrator confirms or dismisses agent risk; Conditional Access Administrator configures risk-based policies; AI Administrator, AI Reader, and Global Reader can view the report. | [S-527] |
| Cowork host app | Cowork uses one Microsoft application as the token audience for all service requests: *Weave / M365 Host App*, application ID `6ab48b67-cd74-4ad4-81af-5932984589be`. Conditional Access policies must permit it. Learn doesn't say whether it's in the Office 365 app group. Page updated 2026-11-18. | [S-312], [S-113] |
| Admin consent workflow | Turning it on needs Global Administrator. Reviewers are users, groups, or roles; designating a reviewer doesn't grant rights to approve. Only Global Administrators can approve requests for Microsoft Graph app roles (application permissions). Settings: notifications, expiry reminders, and request expiry in days; it can take up to an hour to apply. Page updated 2026-02-19. | new source: https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-admin-consent-workflow |
| Token protection | A session control supported for native apps on Exchange Online, SharePoint Online, and Microsoft Teams (and Azure Virtual Desktop and Windows 365 on Windows); browser support is preview and limited to Azure Resource Manager. Learn doesn't list Copilot resources. Page updated 2026-08-20. | new source: https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-token-protection |
| Admin authentication strength | Microsoft recommends a policy that requires the built-in *Phishing-resistant MFA* authentication strength for at least 14 admin roles (including Global Administrator, Privileged Role Administrator, Conditional Access Administrator, Security Administrator, Application Administrator, and Cloud Application Administrator), with emergency access accounts excluded and methods registered first to avoid lockout. It works with Privileged Identity Management's MFA on activation. Page updated 2026-03-25 (checked 2026-12-14). | new source: https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-admin-phish-resistant-mfa |
| Agent identity risk threshold | Microsoft's example for app-only agents blocks all agent identities at agent risk High (preview), all resources, report-only first (checked 2026-12-14). | [S-244] |
| User risk (verified 2026-12-14) | *Require risk remediation* adapts to the threat and authentication method. It doesn't support guests or external users. | [Risk-based policies](https://learn.microsoft.com/en-us/entra/id-protection/concept-identity-protection-policies#require-risk-remediation-control), [B2B risk](https://learn.microsoft.com/en-us/entra/id-protection/concept-identity-protection-b2b) |
| Still to verify in plan research | Whether the Weave / M365 Host App can be selected as a target resource; the Privileged Identity Management role settings (maximum activation, MFA, justification, approval) and their defaults; the least-privileged role for Copilot connectors, Teams policies for Copilot, and granting tenant-wide consent. | — |

## Clarifications

<!-- Answers from the clarify loop are recorded here, one `### Session YYYY-MM-DD` per session. -->

### Session 2026-12-14

- Q: Where should the reference Conditional Access policies, the task-to-role matrix with Privileged Identity Management settings, and the consent configuration live? → A: A new section 05 page, `docs/05-security-compliance-responsible-ai/identity-baseline.md`, linked from identity and access and from the control baseline. Identity and access keeps its defaults in summary form, and its role table moves to the new page.
- Q: Should both diagrams (generic and product-specific) use the three lanes the issue describes, each read left to right as token subject, then the Conditional Access policy that targets it, then the resource? → A: B: the same three lanes (Delegated, App-only, Agent user, with the two "doesn't apply" markers and the legend) plus a fourth lane for admins that shows the admin policy and Privileged Identity Management activation.
- Q: What should the North Star recommend for agents that sign in with their own agent user account? → A: A reference policy `<prefix>-AgentUsers-AllResources-BlockRisk`: include *All agent users* (preview), all resources, agent risk Medium and High (preview), grant Block; report-only at Foundation and Controlled pilot, On from Production; license Microsoft 365 E7, or Agent 365 with Entra ID P2 or Microsoft 365 E5; without that license, the North Star doesn't create agent users.
- Q: Which sign-in risk and user risk policies should the baseline recommend, and whom should they cover? → A: Cover all users (Copilot users included), all resources, excluding `<emergency-access-accounts>`. Sign-in risk Medium and High requires multifactor authentication with sign-in frequency *Every time*. Analysis pass 1 below supersedes the original single High user risk policy. Report-only at Foundation, On from Controlled pilot. Needs Entra ID P2 (Microsoft 365 E5). E3 fallback: no risk policies, and a weekly manual review of risky sign-ins by the security and compliance reviewer.
- Q: Which Privileged Identity Management settings should apply to the privileged roles in the task-to-role matrix? → A: Eligible assignments only (no standing active assignment except the two `<emergency-access-accounts>`); every activation needs multifactor authentication and a justification; maximum activation 4 hours, or 1 hour for Global Administrator and Privileged Role Administrator, which also need approval by `<pim-approvers>` (not the requester); eligible assignments expire after 12 months, with quarterly access reviews. E3 fallback: named active assignments only, Global Administrator only through the emergency accounts, and a quarterly manual review.

**[Round 2](https://github.com/PerfectThymeTech/copilot-north-star/pull/53#issuecomment-7693977004)**

- Q: Which grant controls and enforcement stage should the admin policy use? → A: Require both phishing-resistant MFA and a compliant device across all resources for the matrix roles and Microsoft's recommended admin roles, excluding emergency accounts. On E3 and E5, register passkeys during Foundation (report-only) and enforce from Controlled pilot.
- Q: When should the two app-only blocks take effect, and at what risk level? → A: Both start report-only at Foundation and turn On from Controlled pilot. Block unapproved identities and independently block High agent risk. Preview status alone does not delay enforcement.
- Q: Who reviews admin consent requests and when do they expire? → A: The platform owner and security and compliance reviewer form `<consent-reviewers>`. Enable the workflow, emails and expiry reminders, with a 14-day expiry. Use the least-privileged eligible consent role through Privileged Identity Management. For Microsoft Graph application permissions, the AI council approves first and a Global Administrator grants consent.
- Q: Which resources should the Copilot and Cowork user policy target? → A: The Office 365 app group plus *Weave / M365 Host App* by application ID. If the host app can't be selected, target *All resources* for the same users instead and record the change in the decision log.
- Q: Which session controls should the Copilot and Cowork user policy apply? → A: None. Keep Microsoft's default session lifetime; the separate risk policies retain their own reauthentication requirements where licensed.

**[Round 3](https://github.com/PerfectThymeTech/copilot-north-star/pull/53#issuecomment-7714388948)**

- Q: How should E3 tenants without Privileged Identity Management handle routine Global Administrator tasks? → A: Block those tasks until Privileged Identity Management is licensed. Then require independent approval and a maximum one-hour activation. Emergency accounts are for recovery only.
- Q: May approved app-only agents run on E3 plus Agent 365 without agent risk licensing? → A: No. Mark the High-risk policy *Not created* and enforce the unapproved-agent block without exclusions until the High-risk policy is On.

**[Analysis pass 1, I1](https://github.com/PerfectThymeTech/copilot-north-star/pull/53#issuecomment-7715521044)**

- Q: How should High user risk apply to passwordless and external users? → A: Replace the universal password change with adaptive risk remediation for internal users and a separate block for guests and external users until risk is resolved.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Create and enforce the reference Conditional Access policies (Priority: P1)

A platform owner (acting with the Conditional Access Administrator role) creates the reference Conditional Access policies for Copilot users, admins, and each agent access pattern in report-only mode, reviews their impact, and turns each one on at the stage the baseline names. For each policy the page shows the name pattern, the users or agents it assigns, the target resources, the conditions, the grant and session controls, the exclusions, the state per stage, the license, the status with its verification date, and the sources, with one recommended value per setting and its reason, trade-off, and deviation rule.

**Why this priority**: This is the core gap. Without reusable policy definitions, every tenant re-derives the same policies, and the control baseline's "MFA plus compliant device" control has no testable configuration.

**Independent Test**: Take the reference policy table and, for each policy, confirm that a reader can create the policy in report-only mode and name the stage at which it's turned on, without opening another North Star page.

**Acceptance Scenarios**:

1. **Given** a tenant at Foundation, **When** the platform owner reads any reference policy, **Then** the row states exactly one value per setting and one state per stage (report-only, On, or Not created), not a list of options.
2. **Given** an E3 tenant, **When** the platform owner reads a policy that needs Microsoft Entra ID P2 or Agent 365, **Then** the row names the license and the E3 fallback.
3. **Given** the Cowork host app, **When** the platform owner reads the user policy, **Then** the row names *Weave / M365 Host App* and says how its coverage is verified.
4. **Given** High user risk from Controlled pilot with P2, **When** the owner checks a non-emergency account, **Then** exactly one user risk row applies: internal users remediate according to the threat, while guests and external users are blocked until risk is resolved.

---

### User Story 2 - Check that every access pattern is covered (Priority: P2)

A security and compliance reviewer checks that delegated, app-only, and agent-user access are each covered by a policy that targets the right token subject, and that no access pattern is left without a policy.

**Why this priority**: A policy that targets the wrong subject (for example, an agent identity for a delegated agent) looks like coverage but enforces nothing. Reviewers need a way to tell.

**Independent Test**: For each of the three access patterns, confirm the page names the token subject, the policy that targets it, and the resource, and that the two diagrams show the same mapping.

**Acceptance Scenarios**:

1. **Given** an agent that reads a user's mailbox on the user's behalf, **When** the reviewer checks coverage, **Then** the page says the user policies cover it and an agent identity policy doesn't.
2. **Given** an approved app-only agent with High risk and the required licenses, **When** the reviewer checks Controlled pilot, **Then** the approval excludes it only from the unapproved-agent block; the separate High-risk policy still blocks it.
3. **Given** an agent with its own user account, **When** the reviewer checks coverage, **Then** the page names the agent-user policy, notes that policies for all users don't include agent users, and says the North Star doesn't create agent users without the license that policy needs.
4. **Given** E3 plus Agent 365 without agent risk licensing, **When** the reviewer checks Controlled pilot, **Then** the High-risk policy is *Not created* and the unapproved-agent block is On with no exclusions, even for approved identities or blueprints.

---

### User Story 3 - Approve admin roles and their Privileged Identity Management settings (Priority: P3)

The AI council approves which admin roles exist for Copilot, Cowork, and Agent 365 tasks, and who holds them through Privileged Identity Management, using one task-to-role matrix.

**Why this priority**: Roles set the blast radius of every other control. The current role table covers nine tasks without Privileged Identity Management settings.

**Independent Test**: For each task in the matrix, confirm a reader can name the least-privileged role, the read-only alternative where one exists, and the Privileged Identity Management settings for that role.

**Acceptance Scenarios**:

1. **Given** a task such as configuring Copilot DLP, **When** the AI council reads the matrix, **Then** the row names the least-privileged role and when a more privileged role is needed.
2. **Given** Global Administrator, **When** the AI council reads the matrix, **Then** the role appears only for the tasks where Learn requires it, and its Privileged Identity Management settings include approval.
3. **Given** E3 without Privileged Identity Management, **When** a task requires Global Administrator, **Then** the matrix marks it blocked, not eligible for a manual assignment or use of an emergency account.

---

### User Story 4 - Approve MCP servers and connectors through admin consent (Priority: P3)

A platform owner configures the admin consent workflow once, with named reviewers and an evidence checklist, and the section 06 MCP and connector procedures link to it.

**Why this priority**: MCP server approval needs tenant-wide admin consent, and the section 06 procedures have nowhere to send a consent request.

**Independent Test**: Follow the section 06 MCP server procedure and confirm it links to the consent configuration, which names the reviewers, the approver for Microsoft Graph application permissions, the request expiry, and the evidence checklist.

**Acceptance Scenarios**:

1. **Given** a request for Microsoft Graph application permissions, **When** a reviewer checks the workflow, **Then** it requires AI council approval before a Global Administrator grants consent in Microsoft Entra. Reviewer membership alone grants no consent rights.
2. **Given** an MCP server request, **When** the maker follows section 06, **Then** the procedure links to the consent workflow and its evidence checklist.

---

### Edge Cases

- An agent uses more than one access pattern: it needs a policy for each token subject it uses ([S-322]).
- An agent uses API keys, or a blueprint creates an agent identity: Conditional Access doesn't apply, and the page says which control covers it instead.
- A tenant has Microsoft 365 E3 without Agent 365: the agent policies can't be created; the page states the fallback (the agent registry approval and sponsor reviews in section 04 and 05).
- A tenant has Agent 365 but neither Entra ID P2 nor Microsoft 365 E5 (nor E7): the agent-user policy can't use agent risk, so the North Star doesn't create agent users.
- A policy for "all users" is expected to cover agent users: it doesn't, and the page says so.
- Don't assume the Office 365 app group covers Cowork. For either target scope in FR-003 (a), verify in the sign-in logs that the policy applies to the Cowork host app.
- To prevent lockout, every policy targeting human users or admins excludes `<emergency-access-accounts>`.
- A preview condition (agent risk, agent user targeting) changes behavior or becomes GA: the row's status and verification date put it on the revalidation checklist.
- A tenant already has equivalent risk-based policies: the page says to keep one policy per control and map the existing one, not to create a duplicate.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The North Star MUST have one identity configuration baseline in section 05 that holds the reference Conditional Access policies, the task-to-role matrix with Privileged Identity Management settings, and the consent configuration. Its home is a new page, `docs/05-security-compliance-responsible-ai/identity-baseline.md`, linked from identity and access and from the control baseline. The role table on identity and access moves to this page.
- **FR-002**: The reference Conditional Access policy table MUST have one row per policy, and each row MUST give: the name pattern (with `<prefix>` and other `<placeholders>`), the users, groups, or agents assigned, the exclusions (at least `<emergency-access-accounts>` for user and admin policies), the target resources, the conditions, the grant controls, the session controls (or "none" with a reason), the state for Foundation, Controlled pilot, Production, and Scale, the license with its E5 and E3 variant, the status with its verification date, and at least one source id.
- **FR-003**: The table MUST include, as a minimum:
  - (a) Require multifactor authentication and a compliant device for Copilot and Cowork users, report-only at Foundation and On from Controlled pilot. Target the Office 365 app group plus *Weave / M365 Host App* selected by its application ID. If plan research finds the host app can't be selected, target *All resources* for the same users instead and record the scope change in the decision log.
  - (b) Three separate risk policies target all resources, exclude `<emergency-access-accounts>`, start report-only at Foundation and turn On from Controlled pilot. Map equivalent policies rather than duplicating them. All three need Entra ID P2 (Microsoft 365 E5). On E3 without P2, mark all three *Not created*; the security and compliance reviewer reviews risky sign-ins weekly.
    - **Medium and High sign-in risk**: require multifactor authentication for all users, including guests and external users.
    - **High user risk, internal**: select all users except guests and external users. Require risk remediation with the *Multifactor authentication* strength. Describe secure password change for password compromise, and session revocation followed by reauthentication for passwordless risk without password compromise.
    - **High user risk, guests and external users**: include all guest and external user types. Block access until risk is resolved. Direct B2B users to their home organization for remediation.
  - (c) `<prefix>-Admins-AllResources-PhishResistantMFA-Device`: cover the roles in the matrix plus Microsoft's recommended admin roles. Exclude `<emergency-access-accounts>`. Require both the *Phishing-resistant MFA* authentication strength and a compliant device for all resources. On both E3 and E5, use report-only at Foundation while admins register passkeys, then On from Controlled pilot.
  - (d) `<prefix>-Agents-AllResources-BlockUnapproved`: Block all agent identities on all resources regardless of risk. Report-only at Foundation, On from Controlled pilot. Exclude `<approved-agents-or-blueprints>` only once (e) is On.
  - (e) `<prefix>-Agents-AllResources-BlockHighRisk`: Block all agent identities, including approved ones, on all resources when ID Protection for agents reports High agent risk (preview). Where licensed, report-only at Foundation, On from Controlled pilot; otherwise *Not created* (FR-007).
  - (f) An agent-user policy, `<prefix>-AgentUsers-AllResources-BlockRisk`: include *All agent users* (preview), all resources, agent risk Medium and High (preview), grant Block; report-only at Foundation and Controlled pilot, On from Production; Microsoft 365 E7, or Agent 365 with Entra ID P2 or Microsoft 365 E5, and without that license the North Star doesn't create agent users.
  - (g) The time-limited exception policy pattern.
- **FR-004**: The page MUST state, next to the policy table, which policy covers each agent access pattern: delegated (on-behalf-of) agents are covered by the user policies because the user is the token subject, and an agent identity policy doesn't cover them; app-only agents are covered by policies that target agent identities or blueprints; agent users are covered only by a policy that targets agent users, because policies for all users don't include them.
- **FR-005**: Each setting in the baseline (each policy setting, each role matrix row, and each consent setting) MUST state exactly one recommended North Star value, per stage where the value changes, never a list of options without a recommendation.
- **FR-006**: Each recommended value MUST give, in one line each, why it's right for an enterprise, the trade-off it accepts, and the condition under which a customer should deviate and who approves the deviation. A deviation that weakens a grant control, widens an exclusion, or allows unmanaged access follows [Approvals and exceptions](../../docs/04-governance-operating-model/approvals-and-exceptions.md) with an exception record; an operational deviation (enforcement timing within a stage, membership of a group a policy already targets) is approved by the platform owner with the security and compliance reviewer.
- **FR-007**: Each policy that needs a license beyond Microsoft 365 E3 MUST name it: Microsoft Entra ID P2 or Microsoft 365 E5 for user risk-based policies; Microsoft 365 E7, or Microsoft Agent 365 with at least Microsoft Entra P1 or Microsoft 365 E3 for agent policies; and Microsoft 365 E7, or Agent 365 with at least Entra ID P2 or Microsoft 365 E5 for agent risk. Each such row MUST give the E3 fallback.
  - On E3 plus Agent 365 without agent risk licensing, mark FR-003 (e) *Not created* at every stage. Enforce FR-003 (d) from Controlled pilot with no exclusions. Neither registry approval nor manual review permits app-only access while (e) is unavailable or report-only.
- **FR-008**: Session controls MUST be stated per policy. The Copilot and Cowork user policy adds none: keep Microsoft's default session lifetime. The compliant-device grant excludes unmanaged devices. In FR-003 (b), set sign-in frequency to *Every time* for sign-in risk. Internal user risk remediation applies *Every time* automatically. The guest and external user block adds no session control because access is denied. Token protection MUST NOT be recommended for the Copilot or Cowork resources while Learn doesn't list them as supported; the page records this as a known limitation with its verification date.
- **FR-009**: The baseline MUST have a task-to-role matrix that covers at least: Copilot settings; Cowork spending policies; Agent 365 settings, agents, and tools (plugins, skills, MCP servers); Copilot connectors; Copilot DLP; Teams policies for Copilot; Cloud Policy; Conditional Access, including agents; ID Protection and agent risk; user consent settings and the admin consent workflow; and read-only review. Each row MUST give the least-privileged role, the read-only role where one exists, and when a more privileged role is needed. Global Administrator MUST appear only where Learn requires it and documents no narrower role, with the reason in the cell.
- **FR-010**: Each privileged role in the matrix MUST have Privileged Identity Management settings: assignment type (eligible or active), maximum activation length, MFA on activation, justification, approval and approvers where required, and the review cadence. The North Star values are: eligible assignments only, with no standing active assignment except the two `<emergency-access-accounts>`; multifactor authentication and a justification on every activation; maximum activation 4 hours, or 1 hour for Global Administrator and Privileged Role Administrator; approval by `<pim-approvers>` (never the requester) for Global Administrator and Privileged Role Administrator only; eligible assignments that expire after 12 months; and quarterly access reviews.
  - On E3 without Privileged Identity Management, mark routine Global Administrator tasks **blocked**, including enabling the admin consent workflow and granting Microsoft Graph application permissions in it (FR-011). Reserve emergency accounts for recovery only. Once licensed, apply the one-hour maximum and independent approval above. For other roles without Privileged Identity Management, use named active assignments with quarterly manual review.
- **FR-011**: The baseline MUST limit user consent to verified publishers and low-impact permissions. Enable the admin consent workflow, email notifications and expiry reminders. Requests expire after 14 days. Assign `<consent-reviewers>` (the platform owner and the security and compliance reviewer) and provide a request evidence checklist. Reviewers activate the least-privileged eligible consent role verified for the request through Privileged Identity Management (E3 without it: see FR-010). For Microsoft Graph application permissions, require prior AI council approval; only a Global Administrator can grant consent in the workflow.
- **FR-012**: The section 06 MCP server and connector procedures MUST link to the consent configuration and its evidence checklist instead of restating them.
- **FR-013**: The section 05 identity and access page MUST link to the baseline and MUST NOT restate its values: it keeps its defaults in summary form, and its role table moves to the baseline; its *Deferred detail* entry MUST be narrowed so that North Star reference values live in the docs and only tenant-specific values (group IDs, named location ranges) stay in the organization annex. The contributing follow-up topics table MUST match.
- **FR-014**: The section 05 control baseline MUST link the identity and access rows to the baseline.
- **FR-015**: The section 08 identity runbook MUST link to the baseline's reference policy table instead of repeating it. Tenant restrictions, named locations, and the identity readiness checklist stay in the runbook, and the checklist rows MUST point to the baseline where they check a baseline policy.
- **FR-016**: The baseline MUST have a generic (vendor-neutral) diagram and a product-specific diagram with official icons. Both MUST show four lanes, read left to right: three agent access patterns (Delegated (on-behalf-of), App-only, and Agent user), each showing the token subject, the policy name pattern(s) that target it, and the resource (Copilot, the Cowork host app, Microsoft 365 data, or an MCP server); and an Admins lane showing the admin, Privileged Identity Management activation, the admin policy, and the admin portals. Two "doesn't apply" markers (a dashed line with a cross and a text label, not color alone) show that an agent identity policy doesn't cover the Delegated lane and that an all-users policy doesn't cover the Agent user lane. Each diagram has a legend for the line and marker styles, a caption, and sources, and is legible in grayscale.
- **FR-017**: Every product fact MUST be verified on Microsoft Learn and cited with a source id in the source register; preview items MUST be labeled with their verification date. The agent Conditional Access status MUST be re-verified and the existing "preview" labels on the identity and access page and the identity runbook corrected where Learn no longer marks them preview.
- **FR-018**: The baseline MUST NOT contain tenant identifiers, real group names, or IP ranges; tenant-specific values are `<placeholders>`.
- **FR-019**: Each significant North Star decision the baseline introduces (the reference policy set, the role and Privileged Identity Management settings, the consent workflow) MUST be recorded in the decision log and referenced from the page.
- **FR-020**: Changed facts and new rows that depend on preview features MUST be added to the revalidation checklist.

### Out of scope

- Tenant restrictions enforcement (the organization's choice, section 08).
- Intune compliance policy contents.
- Entra Agent ID lifecycle policies beyond Conditional Access (the Agent 365 settings issue, #24, covers templates).
- Copilot Studio environments.

### Key Entities

- **Reference Conditional Access policy**: name pattern, assignment (users and groups, roles, agent identities or blueprints, or agent users), exclusions, target resources, conditions, grant controls, session controls, state per stage, license, status, sources, and the reason, trade-off, and deviation line.
- **Agent access pattern**: delegated, app-only, or agent user; each has one token subject and maps to the policies that target that subject.
- **Role matrix row**: task, least-privileged role, read-only role, more privileged role and when, Privileged Identity Management settings, sources.
- **Privileged Identity Management setting**: assignment type, maximum activation, MFA, justification, approval and approvers, assignment expiry, review cadence, and E3 variant.
- **Consent configuration**: user consent setting, admin consent workflow settings, reviewers, approver rule for Microsoft Graph application permissions, evidence checklist.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of the reference policies give every field FR-002 lists, with one value per setting and one state per stage, and the documentation validator passes.
- **SC-002**: Each of the three agent access patterns maps to exactly one named policy set, the Admins lane maps to the admin policy and Privileged Identity Management activation, and the page text and both diagrams show the same mapping.
- **SC-003**: 100% of the role matrix rows give a least-privileged role and a source, and every privileged role has Privileged Identity Management settings and an E3 variant.
- **SC-004**: 100% of the settings with a North Star value give a reason, a trade-off, and a deviation condition with its approver, one line each.
- **SC-005**: The section 08 identity runbook holds no copy of the reference policy table, and the section 06 MCP and connector procedures link to the consent configuration.
- **SC-006**: A security and compliance reviewer can determine which policy covers a given agent from the page alone, in under five minutes.
- **SC-007**: No page in the change contains a tenant identifier, a real group name, or an IP range.

## Assumptions

- The maturity stages are those in section 10: Foundation, Controlled pilot, Production, and Scale.
- `<emergency-access-accounts>` are the tenant's two cloud-only break-glass accounts; their configuration is outside this feature.
- FR-003 (a) retains the grants and report-only rollout in [DR-095](../../docs/12-appendix/decision-log.md) even if the Cowork host app requires a broader resource scope.
- The Agent 365 settings baseline (#24) owns agent templates and lifecycle policies; this feature links to it and sets only Conditional Access for agents.
- The MCP consent work in #25 owns the section 06 procedure text; this feature adds the consent configuration and the links. If #25 hasn't merged, the link goes into the current section 06 procedures.
- Microsoft's first-party application name and ID for the Cowork host app are public on Learn and aren't tenant identifiers.
