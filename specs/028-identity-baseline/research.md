# Identity baseline: evidence and design choices

Microsoft Learn, rechecked 2026-12-15 (commercial cloud). See the [initial fact checks](spec.md#facts-checked-during-specify-microsoft-learn-2026-12-13). Bracketed IDs refer to the [source register](../../docs/12-appendix/source-register.md). Linked IDs S-618–652 are provisional, allowing for PR #54 through S-617. Recheck availability and URL duplication before adding each source with its first citation. Use the check date for `Retrieved`, not the article update dates below. Reflect preview and limited status with the check date where cited. The stage dates, thresholds, expiry periods and licensing fallbacks are North Star decisions, not service defaults.

## Resource coverage

- **Decision**: Keep DR-095. Include the Office 365 app group and select *Weave / M365 Host App* by matching its commercial-cloud application ID from [S-312]. If it cannot be selected, use *All resources* for the same users, record that wider scope and review impact before enforcement. Cite the published ID rather than copying a GUID into `docs/`.
- **Rationale**: [S-113] lists Enterprise Copilot Platform and Copilot Data Platform, not Weave. [S-312] (updated 2026-11-18) identifies the worldwide token audience, not suite membership. The [S-618 resource picker](https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-cloud-apps) depends on the tenant's service principal. Check the tenant's Office 365 list and selected resource, then a Cowork sign-in's **Resource → Audience**, matching policy and report-only result [S-619 sign-in logs](https://learn.microsoft.com/en-us/entra/identity/conditional-access/troubleshoot-conditional-access), [S-490]. [S-114] recommends at least a week of observation before enforcement. No tenant was queried.
- **Rejected**: suite membership by inference, a client name or [S-620 What If](https://learn.microsoft.com/en-us/entra/identity/conditional-access/what-if-tool) alone cannot establish service dependencies. Targeting all applications unconditionally broadens the compliant-device requirement. [S-621 Token Protection](https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-token-protection) lists neither Copilot nor Cowork as protected resources. Native Teams support doesn't extend to those resources; browser support is preview for Azure Resource Manager.

## Risk and agent subjects

- **Decision**: At Medium or High [S-622 sign-in risk](https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-risk-based-sign-in), require the *Multifactor authentication* strength and *Every time*. At High [S-623 user risk](https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-risk-based-user), require adaptive remediation with MFA strength for internal users and separately block guests and external users until risk is resolved. Check MFA registration and hybrid password writeback before enforcement ([S-624 prerequisites](https://learn.microsoft.com/en-us/entra/id-protection/howto-identity-protection-configure-risk-policies)). [S-107] and [S-108] establish E3/P1 and E5/P2. E3 alone gets the [S-625 limited P1 report](https://learn.microsoft.com/en-us/entra/id-protection/overview-identity-protection), not sign-in risk levels. Check separate Entra Suite entitlements before applying the unlicensed fallback.
- **Rationale**: [S-626 Grant controls](https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-grant) distinguish *Require password change* from *Require risk remediation*. The latter automatically applies authentication strength and *Every time*. The [S-627 remediation flow](https://learn.microsoft.com/en-us/entra/id-protection/concept-identity-protection-policies) requires a secure password change for password compromise; passwordless risk without password compromise triggers session revocation and reauthentication. It does **not** support guests or external users, who are included in [S-628 All users](https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-users-groups). Match the exclusion and block across all guest and external types, including external members. [S-629 B2B recovery](https://learn.microsoft.com/en-us/entra/id-protection/concept-identity-protection-b2b) depends on the home organization. Test the independent sign-in policy against [S-647 cross-tenant MFA trust](https://learn.microsoft.com/en-us/entra/identity/authentication/concept-authentication-strength-external-users).
- **Rejected**: overlapping remediation grants have precedence rules, not additive coverage. A combined sign-in and user risk condition misses independent events.
- **Decision**: Map delegated requests to human policies [S-322]. Separate app-only approval and High-risk blocks [S-244], [S-527] from the [S-630 agent-user block](https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-agent-user). The blueprint's Graph provisioning request and intermediate token exchange aren't policy checks on downstream access. API-key access isn't covered.
- **Rationale**: E3 plus Agent 365 can block all agent identities without agent risk licensing. Use no approval exclusions until the High-risk block is **On**. Without the base license, describe registry and sponsor review separately, not as enforced Conditional Access. Do not create agent users without risk licensing.
- **Rejected**: a shared exclusion would exempt approved identities from risk checks. Manual reviews cannot enforce a decision at sign-in. A user policy does not target agent-user accounts.

| Evidence rechecked 2026-12-15 | Implication for FR-003 and FR-017 |
| --- | --- |
| [S-322] updated 2026-12-10; [S-244] updated 2026-10-07 | The dedicated overview no longer carries a blanket preview notice. Older guidance [S-108] and [S-628 assignments](https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-users-groups) still says preview. State documented support, not an inferred GA date. Base license: E7 or Agent 365 with P1/E3. |
| [S-630 agent users](https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-agent-user) and [S-646 targeting](https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-target-agent-identities), updated 2026-12-07 | Agent-user targeting and execution environments are preview. *All users* and group assignments don't cover agent users. Correction to the initial fact check: **Block** is the only control for agent identities, not every agent-user scenario. Managed endpoints also support compliance grants. FR-003(f) still uses **Block** at Medium and High agent risk. |
| [S-527] updated 2026-12-11, *Risky agents (preview)* | Label agent risk preview on both risk rows. ID Protection for agents requires E7 or Agent 365 with P2/E5. Dynamic agent risk requires E7 specifically. Refresh the older register note and revalidation checklist when citing this in section 05. |

## Role selection and activation

| Task | Recommended route and scope of evidence |
| --- | --- |
| Copilot, agents and tools | AI Administrator for Copilot, agent identities [S-095], Claude provider settings [S-231] and agent management [S-089]; AI Reader for supported reads. Map [S-087] settings to documented operations. AI Administrator doesn't configure Conditional Access or access packages [S-086]; use Conditional Access Administrator and Identity Governance Administrator respectively [S-095]. |
| Usage-based billing access requests | **AI Administrator**. [S-591] updated 2026-12-14 now names this narrower role. Reconcile the older Global Administrator note in [Copilot settings](../../docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md) and the register at publication. This changes the evidence, not the request audience or FR-009's least-privilege rule. |
| Cowork spending | Link access [S-045] to the spending policy. AI Administrator for scope and limits; Billing Administrator for creation and billing setup [S-064]. Do not infer billing rights from AI administration. |
| Connectors and gateways | AI Administrator for synced deployment [S-274] and [S-593 management](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/manage-connector), and for custom federated setup [S-260]. Check source permissions [S-330] and separate SSO prerequisites [S-260]. Use Search Administrator for [S-595 prebuilt federated availability](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/manage-federated-connectors), including staging and disabling at retirement. Tool gateway connections are Frontier preview [S-255]; [S-648 gateway guidance](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-tools-gateway) doesn't establish a universal Global Administrator requirement. |
| Teams and Cloud Policy | [S-632 Teams Communications Administrator](https://learn.microsoft.com/en-us/microsoftteams/using-admin-roles) covers [S-633 meeting policies](https://learn.microsoft.com/en-us/microsoftteams/copilot-teams-transcription) without full Teams administration; Teams Reader for review. [S-634 Office Apps Administrator](https://learn.microsoft.com/en-us/microsoft-365-apps/admin-center/overview-cloud-policy) for Cloud Policy; Global Reader has limited functionality. |
| Purview DLP | [S-101] distinguishes the Data Security AI Admin role from the **Data Security AI Admins** role group. In commercial tenants assign a security group to the [S-635 Purview role group](https://learn.microsoft.com/en-us/purview/purview-permissions), then activate eligible membership with [S-636 PIM for Groups](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/groups-discover-groups). Direct Purview assignments don't support PIM activation. Exclude dynamic, synchronized and restricted management administrative unit groups. Check for overlapping unscoped Entra grants. |
| Identity protection | Conditional Access Administrator for policies, Security Reader for the report, Security Administrator for agent risk disposition [S-527]. Cover matrix admins and the [S-637 recommended admin roles](https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-admin-phish-resistant-mfa). [S-628 Role targeting](https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-users-groups) misses custom and administrative-unit-scoped roles; use an explicit admin group where needed. Verify coverage before and after activation. |

**Decision and rationale**: [S-638 PIM settings](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-how-to-change-default-settings) support 1–24 hours, MFA, justification, eligibility expiry and [S-639 independent approval](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-approval-workflow). The 12-month expiry is a North Star limit, not a Microsoft default. MFA can be satisfied by an existing claim; do not promise a fresh prompt. Privileged Role Administrator configures Entra role settings and [S-640 quarterly role reviews](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-create-roles-and-resource-roles-review).

Check [S-641 PIM licensing](https://learn.microsoft.com/en-us/entra/id-governance/licensing-fundamentals) separately from risk licensing. P2 covers [S-649 group activation](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/groups-role-settings), not automated [S-650 PIM for Groups access reviews](https://learn.microsoft.com/en-us/entra/id-governance/create-access-review-pim-for-groups) (preview, updated 2026-12-08; requires ID Governance or Entra Suite). Retain quarterly manual review where automation is unavailable.

**Rejected**: standing Global Administrator and manual elevation for routine E3 work conflict with round 3. [S-642 Emergency accounts](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/security-emergency-access) are for recovery only. Until PIM is licensed mark routine Global Administrator tasks blocked, not Microsoft product restrictions.

## Consent

**User consent**: [S-109]'s built-in low-impact policy also allows tenant-registered apps. For FR-011, use Privileged Role Administrator via Microsoft Graph to assign a [S-651 custom consent policy](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/manage-app-consent-policies) requiring a verified publisher **and** low-impact delegated permissions in the same condition set. Check for broader parallel user-consent policies; one allowing policy suffices. Cloud Application Administrator [S-652 classifies eligible permissions](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-permission-classifications) as low impact.

**Admin consent**: Global Administrator enables the [S-643 workflow](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-admin-consent-workflow). Pre-designate reviewers before requests arrive; designation adds no grant rights. Use Cloud Application Administrator for supported ordinary [S-644 workflow grants](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/review-admin-consent-requests). Only a designated Global Administrator reviewer can grant Microsoft Graph application permissions in this workflow, after AI council approval. Apply FR-010 to setup and these grants. Keep notifications and reminders on and expire requests after 14 days.

**MCP**: [S-084] documents AI Administrator for Tools → Requests (preview). Registration approval and tenant-wide consent are distinct actions. [S-645 Direct tenant consent](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/grant-admin-consent) has different role rules; don't use it to bypass the workflow.

## Product diagram assignments

Reuse the [icon register](../../docs/12-appendix/icon-register.md) and its [numbered sheet](../../docs/12-appendix/images/icon-sheet.drawio.svg). Keep the registered product label beside the unmodified icon; put the policy or action in adjacent text. No standalone PIM or agent-user icon is registered.

| Diagram element | Register rows and sources |
| --- | --- |
| Delegated user and apps | 162 Users [S-002]; 1 Microsoft 365 Copilot and 3 Copilot Cowork share the family logo [S-558] under DR-142. |
| App-only identity and API | 40 Microsoft Entra ID (Agent identity) [S-003]; 101 API [S-559]. |
| Agent user and resource | 97 Agent [S-002], labeled with its own user account as subject; 11 SharePoint [S-559] as the example resource. |
| Admin and activation | 46 Microsoft Entra roles [S-005]; 41 Microsoft Entra ID Governance [S-003] with PIM activation as the action; 23 Microsoft 365 admin center [S-559]. |
| Policy and risk checks | 43 Conditional Access and 42 Microsoft Entra ID Protection [S-005]. |

[S-002] is a limited, archived Microsoft 365 glyph source (checked 2026-12-15). [S-559] supplies Fluent glyphs, not product logos.

## I3 review evidence (2026-12-15)

In a disposable copy of `fa01a00`, `pwsh -NoProfile -File tooling/ci/run-validate-docs.ps1 -Root <copy>` passed after each of the two isolated deletions below. With the updated validator, each deletion left all policy and profile rows intact and produced exactly one failure (exit 1, no warnings):

| Only rationale row removed | Diagnostic |
| --- | --- |
| Copilot and admin device grant | `Identity I3: missing recommendation rationale for 'Copilot and admin device grant'` |
| PIM: MFA on every activation | `Identity I3: missing recommendation rationale for 'PIM: MFA on every activation'` |

Restoring the original page byte for byte gave exit 0, no failures and no warnings. I3 checks key coverage and row structure; [V6](quickstart.md) still assesses the prose.

## Connector setup review evidence (2026-12-15)

In a disposable copy, the old validator passed without the guide link. I4 now fails once if only the shared consent link is removed or moved into synced setup. Restoring it before both paths passed with no warnings. For [V5](quickstart.md), the rendered MCP, connector overview and shared setup links all reached the same section 05 workflow and checklist. The walkthrough confirmed the ordinary grant role, prior AI council approval and Global Administrator for Graph application grants, and no grant for missing evidence, missing approval or a request expired after 14 days. The section 08 procedure and readiness rows still link to the policy table.

## FR-009 task coverage review evidence (2026-12-15)

Removing only `Set Copilot in Teams meeting policies` in a disposable copy left the Standard profile, Workload rationale and other operations intact. The previous validator passed. The updated I3 returned exit 1 with one failure: `Identity I3: missing admin task area: Teams policies for Copilot`. Renaming the operation to `Manage Teams meeting policies for Copilot` passed, as did restoring the original page byte for byte (exit 0, no warnings). [V4](quickstart.md) checks that the matched operations actually cover each area.

## SC-006 timed review (2026-12-15)

The security and compliance reviewer reported **4 minutes 50 seconds total** for the three V2 mappings using the identity baseline at `9e290ede91faac0c9beba8d3c5cac7e56f56544f`, under the five-minute target. This is separate from the earlier untimed walkthrough.

| Request | Token subject | Policies identified | Resource |
| --- | --- | --- | --- |
| Delegated mailbox | Signed-in user | `Copilot-MFA-Device` where in scope, `Users-SignInRisk` and the applicable `Internal-UserRisk` or `External-UserRisk`. Agent identity policies do not apply. | Mailbox data |
| Approved High-risk app-only | Agent identity | Approval exempts the identity from `Agents-AllResources-BlockUnapproved`, but `Agents-AllResources-BlockHighRisk` still denies access from Controlled pilot. | Protected API |
| Agent user | Agent's own user account | `AgentUsers-AllResources-BlockRisk` is report-only through Controlled pilot and enforced from Production. Neither All users nor the blueprint covers this account. | SharePoint file |

This result covers the timed mapping exercise only, not diagram checks or tenant tests.

## Recovery access review (2026-12-17)

In a disposable copy of `e87fd15`, replacing only the `Exception-<name>` policy's Exclusions cell with `None` passed. With the corrected validator the same change produced exactly one I1 failure naming the required `<emergency-access-accounts>` exclusion. Restoring the page byte for byte passed without warnings. The reference policy and the section 08 compliant-versus-unmanaged readiness check are unchanged; the overview now distinguishes compliance from ownership.

## User consent configuration review (2026-12-17)

With the summary unchanged, setting only `clientApplicationsFromVerifiedPublisherOnly` to `false` passed at `e87fd15` but failed I3 after the correction. The disposable copy also failed I3 independently for `application` instead of `delegated`, `high` instead of `low`, fields split across rows, an additional include row and a duplicate heading. Each case produced one failure. The restored page passed with no warnings. The rendered setup link points to the single three-field configuration; no tenant policy was changed.

## Grant combination review (2026-12-17)

At `abad4bf`, changing the shared instruction from all to one selected control passed. In a disposable copy of the correction, changing only the combination to `Require one of the selected controls` failed I1 separately for `Copilot-MFA-Device` and `Admins-AllResources-PhishResistantMFA-Device`. Each run reported one incorrect Grant for that policy and no warnings. Both control names stayed intact. Restoring the page byte for byte passed without warnings.

## PIM activation review (2026-12-17)

At `abad4bf`, making only MFA or only business justification optional in the activation instructions passed. In a disposable copy of the correction, changing one activation setting from `Required` to `Optional` at a time failed I3 for both fields independently in each of Standard, Group and Restricted. All six runs exited 1 with exactly one failure naming the profile and setting. Restoring the original page byte for byte passed with no warnings. The existing MFA claim caveat, approval rules, activation limits and E3 fallback remain unchanged.
