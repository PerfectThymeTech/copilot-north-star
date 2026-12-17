---
title: Identity baseline for Copilot, Cowork, and agents
section: 05-security-compliance-responsible-ai
status: foundation
audience: [platform owner, security and compliance reviewer, enterprise architect, AI council]
last-reviewed: 2026-12-15
length-justification: Keeping policy definitions, licensing gates, sign-in tests and role activation together lets reviewers trace each operation to its controls and fallback.
---

# Identity baseline for Copilot, Cowork, and agents

## Summary

Start with the identity in the token, not the name of the app. A delegated request is a user's request. A background agent using its own identity needs two independent checks: approval and risk. An agent with a user account needs a separate policy. Check licenses first, observe sign-ins in report-only mode and enforce only after confirming the intended resource and subject. For MCP servers and connectors, check [consent and evidence](#consent-and-evidence) before deployment.

## Purpose and audience

The platform owner configures Microsoft Entra Conditional Access as Conditional Access Administrator. The security and compliance reviewer checks coverage before each wave. These are [North Star recommendations for the commercial cloud (DR-151)](../12-appendix/decision-log.md#dr-151--conditional-access-by-token-subject), not Microsoft defaults [S-114], [S-244].

## Key considerations

- Use an owner-specific `<prefix>`. Map equivalent existing policies instead of duplicating them. Keep stronger existing enforcement in place during testing [S-114], [S-624].
- Protect recovery access. Test the two cloud-only `<emergency-access-accounts>` independently and exclude them from every human policy. Never use them for routine administration [S-642].
- For administrators, include every [matrix role](#admin-tasks) and every role in [Microsoft's recommended set](https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-admin-phish-resistant-mfa). Use `<admins>` to cover holders not matched by directory role targeting, including custom and administrative-unit-scoped assignments. Register passkeys during Foundation and test before and after role activation [S-628], [S-637].

## Recommendations

### Reference Conditional Access policies

Read **License** and **E3 fallback** before the four stage columns. P1 and P2 are Microsoft Entra ID plans; Microsoft 365 E3 includes P1 and E5 includes P2. Check separate entitlements before applying a fallback. *Not created* never means protected. MFA strength means the built-in *Multifactor authentication* strength. Leave unlisted conditions unset [S-107], [S-108], [S-625], [S-626].

| Policy | Assignments | Exclusions | Resources | Conditions | Grant | Session | Foundation | Controlled pilot | Production | Scale | License | E3 fallback | Status and date | Sources |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `<prefix>-Copilot-MFA-Device` | `<copilot-and-cowork-users>` by wave | `<emergency-access-accounts>` | Office 365 app group plus Weave / M365 Host App by ID; [verify audience](#verify-the-resource-and-impact) | Any platform and location | Require all the selected controls: MFA and compliant device | None (default lifetime; device grant excludes unmanaged devices) | Report-only | On | On | On | P1 (E3/E5) | Same | Verified 2026-12-15 | [S-113], [S-312], [S-626] |
| `<prefix>-Users-SignInRisk` | All users | `<emergency-access-accounts>` | All resources | Medium and High sign-in risk | MFA strength | Every time | Report-only | On | On | On | P2 (E5) | Not created; weekly review | Verified 2026-12-15 | [S-622], [S-628] |
| `<prefix>-Internal-UserRisk` | All users | `<emergency-access-accounts>`; All guests and external users | All resources | High user risk | Require risk remediation (MFA strength) | Every time (automatic) | Report-only | On | On | On | P2 (E5) | Not created; weekly review | Verified 2026-12-15 | [S-623], [S-627] |
| `<prefix>-External-UserRisk` | All guests and external users | `<emergency-access-accounts>` | All resources | High user risk | Block | None (blocked) | Report-only | On | On | On | P2 (E5) | Not created; weekly review | Verified 2026-12-15 | [S-628], [S-629] |
| `<prefix>-Admins-AllResources-PhishResistantMFA-Device` | Matrix and recommended roles plus `<admins>` | `<emergency-access-accounts>` | All resources | Any | Require all the selected controls: phishing-resistant MFA strength and compliant device | None (retain default lifetime after both grants) | Report-only | On | On | On | P1 (E3/E5) | Same | Verified 2026-12-15 | [S-637], [S-626] |
| `<prefix>-Agents-AllResources-BlockUnapproved` | All agent identities | `<approved-agents-or-blueprints>` only while BlockHighRisk is On | All resources | Any risk | Block | None (blocked) | Report-only | On | On | On | E7 or Agent 365 with P1 (E3/E5) | Not created without Agent 365; with Agent 365 but no P2: no exclusions | Verified 2026-12-15 | [S-244], [S-322] |
| `<prefix>-Agents-AllResources-BlockHighRisk` | All agent identities including approved | None (approval never waives risk) | All resources | High agent risk | Block | None (blocked) | Report-only | On | On | On | E7 or Agent 365 with P2 (E5) | Not created; no approval exclusions | Preview 2026-12-15 | [S-244], [S-527] |
| `<prefix>-AgentUsers-AllResources-BlockRisk` | All agent users | None (all accounts in scope) | All resources | Medium and High agent risk | Block | None (blocked) | Report-only | Report-only | On | On | E7 or Agent 365 with P2 (E5) | Not created; no agent users | Preview 2026-12-15 | [S-630], [S-646], [S-527] |
| `<prefix>-Exception-<name>` | `<exception-group>` | `<emergency-access-accounts>` | `<approved-resource>` | Outside `<approved-named-location>` | Block | None (blocked) | Not created | Not created | Not created | Not created | P1 (E3/E5) | Same | Verified 2026-12-15 | [S-114], [S-618], [S-626] |

### Which policy covers the request?

Match each request to a lane in the [diagrams](#diagrams). Policy names below omit `<prefix>-`. An agent that reads a mailbox for a user and later calls an API as itself uses **both** the delegated and app-only lanes. Record the subject, audience and matching policies for each call separately [S-322].

| Lane and example resource | Token subject | Policies to check |
|---|---|---|
| Delegated (on-behalf-of): mailbox read through Copilot or Cowork | Signed-in user | `Copilot-MFA-Device` for the targeted cohort and audience; `Users-SignInRisk` and the applicable `Internal-UserRisk` or `External-UserRisk`. Agent identity policies don't apply [S-322]. |
| App-only: protected API | Agent identity, targeted individually or through its blueprint | `Agents-AllResources-BlockUnapproved` and `Agents-AllResources-BlockHighRisk`. Approval excludes an identity only from the first block. The second still blocks it at High risk from Controlled pilot [S-244], [S-527] (risk preview, verified 2026-12-15). |
| Agent user: SharePoint file | Agent's own user account | `AgentUsers-AllResources-BlockRisk` is report-only through Controlled pilot and On from Production. Neither *All users* nor the identity's blueprint covers this account [S-322], [S-630] (targeting and risk preview, verified 2026-12-15). |
| Admins: Microsoft 365 admin center | Administrator | Activate the eligible role through Privileged Identity Management (PIM), then check `Admins-AllResources-PhishResistantMFA-Device` alongside applicable user policies. On E3 without PIM, block routine Global Administrator work; review other named active assignments quarterly [S-637], [S-638]. |

**Where Conditional Access doesn't apply** [S-322]:

- For a service using an API key without an Entra token, verify the [section 06 controls](../06-extensibility/connectors-and-actions.md#authentication-and-authorization-patterns): named owner, least privilege, vault storage and rotation. Don't count the caller's sign-in as coverage of the service.
- A blueprint's Microsoft Graph token for creating an agent identity or agent user isn't a downstream access check. Verify [lifecycle approval and registration](../04-governance-operating-model/agent-and-extension-lifecycle.md#lifecycle-stages-and-enforcing-controls) and the [identity sponsor](./agent-and-extension-security.md#agent-identities-with-microsoft-entra-agent-id) before use. For an intermediate exchange at the public token exchange endpoint, verify the final resource request instead.

**Check licenses.** Without E7 or Microsoft Agent 365, create none of the three agent policies, even on E5. Require [registry approval and sponsor review](./agent-and-extension-security.md); neither enforces a sign-in decision. Without agent risk licensing, don't create agent users. With Agent 365 on E3 without P2, enforce BlockUnapproved without exclusions from Controlled pilot. With risk licensing, turn on BlockHighRisk **before** excluding approved identities or blueprints from BlockUnapproved. Withdraw those exclusions before disabling risk enforcement or losing the license [S-244], [S-527] (risk preview, verified 2026-12-15).

### Verify the resource and impact

1. Check the tenant's Office 365 list for Enterprise Copilot Platform and Copilot Data Platform [S-113]. Match Weave / M365 Host App to the worldwide application ID in [Cowork network endpoints](https://learn.microsoft.com/en-us/copilot/cowork/cowork-network-endpoints) [S-312]. Select it explicitly. If unavailable, target **All resources** for that same cohort. Record the wider impact in the tenant decision log and repeat the review [S-618].
2. Observe at least a week in *Report-only*. Run Copilot and Cowork separately from compliant and unmanaged devices. In sign-in logs retain the subject, **Resource → Audience**, policy name, report-only result and expected grant failure or success. Confirm the Cowork audience under either scope. A client name or What If result alone misses service dependencies [S-114], [S-619], [S-620], [S-490].
3. The platform owner and reviewer investigate unexpected blocks and missing matches, retest recovery accounts and sign off before switching to *On*. Hold the wave if evidence is missing. Repeat the tests and check enforced results. Report-only records impact; it never blocks [S-490]. See [session limitations](#known-limitations-and-status).

### Resolve human risk

Register MFA before rollout, enable password writeback for hybrid remediation and test external MFA trust [S-624], [S-647]. Select **Every time** for sign-in frequency at Medium and High sign-in risk, including guests. This policy is independent of user risk [S-622].

- **High internal user risk:** choose *Require risk remediation*, not *Require password change*. The control applies MFA strength and Every time automatically. Password compromise requires a secure password change. For passwordless risk without password compromise, sessions are revoked and the user signs in again [S-623], [S-626], [S-627].
- **High external user risk:** select the same complete set of guest and external types, including external members, in the internal exclusion and external inclusion. Block until resolved. Direct B2B users to their home organization for recovery; the resource tenant can't remediate their home account [S-628], [S-629].
- **E3 without P2:** the security and compliance reviewer checks risky sign-ins weekly, records actions and escalates unresolved cases. The limited P1 report lacks risk levels; manual review cannot replace enforcement [S-625].

### Time-limited exceptions

Leave the exception pattern absent. If a business-critical task needs a location restriction as compensation, follow [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md#exception-process). Record owner, rationale, scope, residual risk, compensating controls and expiry (at most 90 days). After AI council approval, test the restriction in report-only mode, then enforce it before applying the exact approved scope change. Keep other grants in force. An extra grant can't override a block [S-626], [S-627]. At expiry restore baseline coverage first, remove the exception and verify sign-ins.

### Admin tasks

The AI council approves [roles and named holders (DR-152)](../12-appendix/decision-log.md#dr-152--admin-roles-and-activation-limits). Choose **one row per operation**, not the union of a team's permissions. Apply its [activation profile](#privileged-identity-management) and [rationale key](#recommendation-rationale) at every stage. On E3 without PIM, **Named** means a named active assignment with quarterly manual review. **Blocked** means wait for PIM, not a Microsoft product restriction. Neither fallback supplies a missing workload license.

For review alone use the reader column, never the change role. **Evidence** means no dedicated reader for that step was identified in the cited guidance (verified 2026-12-15); have the operator supply the change record. A reader can't grant consent. For Copilot controls managed elsewhere, follow the specific operation below rather than the general [Copilot settings](./copilot-settings-baseline.md) row [S-095].

| Operation | Least-privileged role | Read-only scope | Escalation or boundary | Profile | E3 without PIM | Rationale | Sources |
|---|---|---|---|---|---|---|---|
| Review Copilot and agent inventory | AI Reader | Settings and registry | For cross-service configuration review use the next row, not write access. | Standard | Named | Review | [S-095], [S-089] |
| Review configuration across Microsoft 365 | Global Reader | Supported settings only | No changes; use the workload reader for unsupported pages. | Standard | Named | Review | [S-095], [S-486] |
| Change Copilot settings in Microsoft 365 | AI Administrator | AI Reader: Copilot settings | Cloud Policy and Teams have separate owners below. | Standard | Named | AI | [S-095], [S-486] |
| Enable or disable the Anthropic provider | AI Administrator | AI Reader: Copilot settings | No elevation for the provider switch. | Standard | Named | AI | [S-231], [S-095] |
| Set who may request usage-based billing | AI Administrator | AI Reader: Copilot settings | Requests don't grant access or create a policy. | Standard | Named | AI | [S-591], [S-095] |
| Edit Cowork spending policy scope, alerts and limits | AI Administrator | AI Reader: consumption only | Including users grants access; creation is separate. | Standard | Named | AI | [S-045], [S-064] |
| Create a spending policy and set its billing method | Billing Administrator | AI Reader: consumption only | AI Administrator can't create policies. Use an existing subscription. | Standard | Named | Workload | [S-064] |
| Set Copilot self-service purchases via MSCommerce | Billing Administrator | Evidence | No portal elevation needed for this route. | Standard | Named | Workload | [S-587] |
| Submit Copilot diagnostic logs for an approved support case | Global Administrator | Evidence | The submission procedure requires Global Administrator and names no narrower role. | Restricted | Blocked | Required | [S-584] |
| Manage Microsoft Search settings | Search Administrator | Evidence | Item insights privacy is separate. | Standard | Named | Workload | [S-095] |
| Change item insights privacy in the admin center | Global Administrator | Evidence | Learn specifies Global Administrator only for these toggles. | Restricted | Blocked | Required | [S-589] |
| Configure Agent 365 settings and management rules | AI Administrator | AI Reader: agent inventory | Access packages and Conditional Access require separate roles. | Standard | Named | AI | [S-087], [S-089], [S-086] |
| Approve, block or assign an agent owner | AI Administrator | AI Reader: registry | Check supported actions for that agent type; don't elevate for an unavailable action. | Standard | Named | AI | [S-089], [S-086] |
| Manage Entra agent identities and blueprints | AI Administrator | AI Reader: identity properties | No authority to change Conditional Access. | Standard | Named | AI | [S-095], [S-086] |
| Configure tenant-wide access package policies for agents | Identity Governance Administrator | Security Reader: entitlement management | AI administration doesn't cover access packages. | Standard | Named | Workload | [S-086], [S-095] |
| Manage plugins, skills and MCP servers, including registration requests | AI Administrator | AI Reader: extensibility inventory | Registration isn't tenant consent. Requests: preview, verified 2026-12-15. | Standard | Named | AI | [S-084], [S-095] |
| Connect Azure AI Gateway | Global Administrator | Evidence | The connection explicitly excludes AI Administrator. | Restricted | Blocked | Required | [S-653] |
| Connect LiteLLM Gateway | Global Administrator | Evidence | The Microsoft 365 connection requires this role, not a LiteLLM role. | Restricted | Blocked | Required | [S-654] |
| Connect Databricks Unity Gateway | AI Administrator | Evidence | Separate Databricks permissions still apply. | Standard | Named | AI | [S-655] |
| Deploy and manage synced connectors; set up custom federated connectors | AI Administrator | AI Reader: extensibility inventory only | Verify source permissions and separate Entra single sign-on registration for custom federated setup. | Standard | Named | AI | [S-593], [S-260], [S-330], [S-095] |
| Stage, enable or disable prebuilt federated connectors | Search Administrator | Evidence | Disable to retire. Staging can't widen User access; no broader role is needed. | Standard | Named | Workload | [S-595] |
| Edit Copilot and Cowork DLP in Purview | Data Security AI Admin via Data Security AI Admins | View-Only DLP Compliance Management: settings and reports | No prompt or response access; other locations need a separate permissions review. | Group | Named | Workload | [S-101], [S-635], [S-656] |
| Set Copilot in Teams meeting policies | Teams Communications Administrator | Teams Reader: policies, not user meeting details | Full Teams administration isn't needed. | Standard | Named | Workload | [S-632], [S-633] |
| Set Cloud Policy, including web search | Office Apps Administrator | Global Reader: supported Apps admin center views | Use the Apps admin center, not the Copilot shortcut for authority. | Standard | Named | Workload | [S-634], [S-230] |
| Configure Conditional Access, including agent and risk policies | Conditional Access Administrator | Security Reader: standard policy properties | Disposing of agent risk is separate. | Standard | Named | Workload | [S-095], [S-244], [S-527] |
| Update ID Protection settings | Security Administrator | Security Reader: ID Protection | Change Conditional Access rules through the preceding row. | Standard | Named | Workload | [S-095] |
| Investigate the Risky agents report | Security Reader | Report only | Disposition requires the next row. | Standard | Named | Review | [S-527] |
| Confirm compromise, confirm safe or dismiss agent risk | Security Administrator | Security Reader: report | Report access cannot change the risk decision. | Standard | Named | Workload | [S-527] |
| Classify eligible delegated permissions as low impact | Cloud Application Administrator | Evidence | Classification doesn't assign a consent policy. | Standard | Named | Workload | [S-652] |
| Configure and assign the user consent policy via Microsoft Graph | Privileged Role Administrator | Global Reader: standard policy properties | Use Graph rather than elevating for the portal. | Restricted | Named | Directory | [S-109], [S-651], [S-095] |
| Enable the admin consent workflow | Global Administrator | AI Reader: request policy | Only Global Administrator can turn it on. | Restricted | Blocked | Required | [S-643], [S-095] |
| Grant ordinary admin consent in the workflow | Cloud Application Administrator | Evidence | Must be a designated reviewer. Use the next row if any Microsoft Graph application permission is requested. | Standard | Named | Workload | [S-644], [S-645] |
| Grant Microsoft Graph application permissions in the workflow | Global Administrator | Evidence | Only a designated Global Administrator reviewer can grant these. Require prior AI council approval. | Restricted | Blocked | Required | [S-643], [S-644] |
| Configure Entra role settings and create role reviews in PIM | Privileged Role Administrator | Security Reader: PIM properties | Without PIM, review assignments manually; the feature itself is unavailable. | Restricted | Named; manual review only | Directory | [S-638], [S-640], [S-095] |

Gateway connections are preview and requirements vary by integration [S-648], [S-653], [S-654], [S-655]. Agent risk is preview [S-527]. Both checked 2026-12-15. The role column covers Microsoft 365, not permissions on the connected service.

### Privileged Identity Management

License eligible holders, approvers, people under review and reviewers. Microsoft Entra ID P2 (included in E5) covers PIM and PIM for Groups; check ID Governance entitlements separately on E3 [S-641]. Configure these North Star limits per role, not per person. An existing MFA claim may satisfy the activation requirement. Test the admin Conditional Access policy separately [S-638], [S-649].

| Profile | Assignment and expiry | Maximum activation | MFA on every activation | Business justification on every activation | Approval | Access review | E3 without PIM |
|---|---|---|---|---|---|---|---|
| Standard | Eligible only, 12 months | 4 hours | Required | Required | None | Quarterly | Named |
| Group | Eligible membership only, 12 months | 4 hours | Required | Required | None | Quarterly | Named membership |
| Restricted | Eligible only, 12 months | 1 hour | Required | Required | Independent member of `<pim-approvers>`, never the requester | Quarterly | Privileged Role Administrator: Named; Global Administrator: Blocked |

- Apply **Standard** to Entra readers too. Apply **Restricted** only to Global Administrator and Privileged Role Administrator. Test independent approval before removing standing access [S-639]. With PIM, the only standing active assignments are the two recovery-only Global Administrator accounts [S-642]. Without it, never substitute recovery access or a manual grant for a blocked task.
- For **Group**, assign a dedicated cloud security group to the Purview role group in the commercial cloud. Make membership eligible through PIM for Groups, not by direct Purview assignment. Use a separate group with just the view-only role for DLP readers. Exclude dynamic, synchronized and restricted management administrative unit groups. Remove overlapping grants that would retain access after expiry [S-635], [S-636], [S-649], [S-656].
- Quarterly, the security and compliance reviewer reconciles active and eligible assignments with the AI council's approved list. Record removals and require a fresh decision before renewal. Review group membership manually; automated PIM for Groups reviews are preview and require ID Governance or Entra Suite, not P2 alone (verified 2026-12-15) [S-640], [S-641], [S-650].

### Consent and evidence

Use these settings at every stage ([DR-150](../12-appendix/decision-log.md#dr-150--consent-for-mcp-servers-and-connectors)). The platform owner coordinates setup. Look up each operation separately in [Admin tasks](#admin-tasks). The setting names also identify the [rationale](#recommendation-rationale).

| Setting | North Star value | Admin task | Sources |
|---|---|---|---|
| Permission classification | Low only for reviewed delegated permissions that don't require admin consent | Classify eligible delegated permissions as low impact | [S-652] |
| User consent | Verified publisher AND low-impact delegated permissions only | Configure and assign the user consent policy via Microsoft Graph | [S-109], [S-651] |
| Admin consent workflow | On | Enable the admin consent workflow | [S-643] |
| Reviewers | `<consent-reviewers>`: platform owner and security and compliance reviewer | Enable the admin consent workflow | [S-643] |
| Email notifications | On | Enable the admin consent workflow | [S-643] |
| Expiry reminders | On | Enable the admin consent workflow | [S-643] |
| Request expiry | 14 days | Enable the admin consent workflow | [S-643] |
| Ordinary grant | Designated Cloud Application Administrator after tier approval | Grant ordinary admin consent in the workflow | [S-644], [S-645] |
| Graph application grant | Designated Global Administrator after prior AI council approval | Grant Microsoft Graph application permissions in the workflow | [S-643], [S-644] |

1. **Set the user boundary.** The built-in low-impact option also admits tenant-registered apps. Read the current authorization policy first. Create a custom permission grant policy with the [user consent include condition set](#user-consent-include-condition-set) below. Assign the custom policy for user self-consent, remove broader self-consent allowances and preserve unrelated assignments. Test that an unverified tenant app can't obtain user consent [S-109], [S-651].
2. **Configure requests.** As Global Administrator, open **Entra ID → Enterprise apps → Consent and permissions → Admin consent settings**. Apply the workflow rows above, save and verify with a test request. Assign reviewers before intake: new reviewers can't act on earlier requests. Reviewer membership alone grants no consent rights [S-643].
3. **Separate registration from consent.** For an MCP server, record the AI Administrator's registration decision in **Agents → Tools → Requests** (preview, verified 2026-12-15). Approval doesn't replace the required tenant-wide Entra consent [S-084]. For a connector, check the actual permissions requested. When admin consent is needed, submit the request from the app's consent prompt. Don't deploy while a required grant is missing [S-643].
4. **Decide before granting.** The security and compliance reviewer checks the evidence below and approves access for sensitive connectors. Observe [separation of duties](../04-governance-operating-model/approvals-and-exceptions.md#approval-separation-of-duties) and obtain the [tier owner's decision](../04-governance-operating-model/approvals-and-exceptions.md#approval-workflow-by-tier). If **any Microsoft Graph application permission** is requested, obtain prior AI council approval regardless of tier. A designated reviewer opens **Enterprise apps → Activity → Admin consent requests → My Pending** and compares the full permission list with the approved scope. Deny incomplete or mismatched requests with a reason. Never grant on missing approval or expiry; submit a new request after expiry [S-643], [S-644].
5. **Grant only the approved scope.** The designated reviewer activates the grant role above using its [PIM profile](#privileged-identity-management). On E3 without PIM, use the named, quarterly reviewed assignment for ordinary grants in an existing workflow. Workflow setup and Graph application grants are **blocked**. Don't substitute direct tenant consent or recovery accounts [S-643], [S-644], [S-645].

**Evidence checklist** — keep one record per request. Complete the first four checks before granting; close the record even for denial or expiry.

- [ ] **Request**: request owner, app and publisher, verification status, connector or MCP registration, business purpose and intended audience.
- [ ] **Permissions**: target API, delegated versus application permissions, need for each scope and least privilege review against narrower alternatives.
- [ ] **Data**: data classification and residency, Purview DLP and oversharing review, responsible AI assessment and risk tier.
- [ ] **Decision**: reviewer, tier decision owner, dated approval or rejection and reason, prior AI council approval for Graph application permissions, request expiry and revocation owner.
- [ ] **Outcome**: grant evidence (actor, active role, time and actual permissions) or no-grant reason, and audit location. Request expiry isn't a revocation plan for an existing grant.

### User consent include condition set

Apply all three fields in **one** include condition set. Do not split them across sets: a match on just one set can allow consent [S-651].

| permissionType | permissionClassification | clientApplicationsFromVerifiedPublisherOnly |
|---|---|---|
| delegated | low | true |

### Recommendation rationale

Policy keys cover the settings named in each row; shared keys below cover the grants, sessions, rollout and fallbacks they name. Admin tasks use the matrix's Rationale column; PIM settings use the profile and shared PIM keys. Consent settings use their setting names. Status, sources and license prerequisites are product facts, not settings. **Operational** changes to existing group membership or timing within a stage need the platform owner and security and compliance reviewer. **Exception** means an AI council decision under the [exception process](#time-limited-exceptions), including any weaker grant, wider exclusion or unmanaged access. Neither route substitutes for licensing.

| Key | Enterprise reason | Trade-off | When to deviate and who approves |
|---|---|---|---|
| Copilot-MFA-Device | Target the rollout cohort on every platform and location, across both Copilot and Cowork audiences. | Cohort membership and actual resource coverage need testing. | Update cohort membership as waves change: operational. If the Cowork host cannot be selected, log and retest the All resources fallback and obtain platform owner and reviewer sign-off; it affects other apps too. |
| Copilot-MFA-Device: MFA grant | Require a second factor so a password alone cannot open either service. | Users must register and may need another prompt. | Weaken the grant only for a documented critical need with a compensating control: exception. |
| Admins | Protect matrix and recommended roles everywhere, without platform or location carve-outs; use `<admins>` for assignments role targeting misses. | Broad scope affects administrators outside admin portals. | Update existing `<admins>` membership after role changes: operational. Reduced coverage needs an exception. |
| Admins: phishing-resistant MFA grant | Protect privileged access against phishing with a stronger authentication method. | Administrators need compatible credentials before enforcement. | If critical admin work cannot use a supported method, assess a compensating control through an exception; do not use recovery accounts for routine work. |
| Copilot and admin device grant | Require a compliant device as well as MFA so a valid sign-in alone is insufficient. | Unmanaged devices lose access. | A critical unmanaged workflow requires an exception with a compensating control. |
| Copilot and admin sessions | Keep the default lifetime after both grants succeed; avoid redundant prompts. | No extra periodic reauthentication from these policies. | If a documented residual risk warrants a shorter session, the AI council approves the change after impact testing. |
| Copilot, admin and exception policies: E3 fallback | Keep the same policy settings on E3 and E5 because both include P1; don't drop device checks on E3. | Both tiers still need enrollment and impact testing. | If P1 is missing, the platform owner and reviewer hold rollout until licensed; no weaker policy substitutes for the baseline. |
| Human emergency exclusions | Preserve recovery access in every human policy, including the exception pattern. | Recovery accounts need separate protection and monitoring. | Replace an account after failed recovery testing with AI council approval; no routine use or additional exclusions without an exception. |
| Users-SignInRisk | Challenge Medium- and High-risk sign-ins with MFA for everyone, including guests, across all resources, independently of user risk. | External MFA trust must work to avoid guest disruption. | Adjust timing within the stage for failed trust tests: operational. Reducing the challenge or coverage needs an exception. |
| Users-SignInRisk: Every time | Recheck MFA on risky attempts rather than relying on a prior session. | Repeated prompts can interrupt work. | Relax the frequency only for a documented critical disruption with a compensating control: exception. |
| Internal-UserRisk | Require MFA-backed remediation at High user risk across all resources for internal users; route guests to their separate block. | Hybrid remediation depends on writeback. | Adjust timing within the stage for writeback testing: operational. Changing the internal or external split or weakening remediation needs an exception. |
| Internal-UserRisk: automatic Every time | Use the remediation control's session requirement so an existing session cannot satisfy remediation. | Users must reauthenticate as part of recovery. | No independent session deviation; changing the remediation grant needs an exception. |
| External-UserRisk | Block High-risk guests and external users on all resources because the resource tenant cannot remediate their home accounts. | Recovery depends on another organization. | A critical partner exclusion requires an exception with a compensating control. |
| Human risk policies: E3 without P2 | Leave all three Not created and review risky sign-ins weekly instead of claiming unlicensed enforcement. | Manual review lacks risk levels and cannot block sign-ins. | Move to enforced policies only with P2 and rollout sign-off from the platform owner and reviewer. |
| BlockUnapproved | Include every agent identity on every resource and block unapproved access at any risk. | Without the independent High-risk block, even approved identities stay blocked. | Keep all agent identities included. The platform owner and security and compliance reviewer update only the approved list while BlockHighRisk is On; otherwise leave exclusions empty. A wider exclusion requires a recorded AI council exception and cannot waive the High-risk block. |
| BlockHighRisk | Block High-risk identities on every resource, including approved identities, with no exclusions. | A false positive interrupts automation. | Adjust testing and timing within the stage: operational. Never exclude approved identities or leave approval exclusions in place without this block On. |
| BlockRisk | Block Medium- and High-risk agent users separately on every resource with no exclusions. | A false positive interrupts the account's work. | Use the exception process for a proposed change to scope or risk thresholds; never treat all-user policies as a substitute. |
| Agent approval and risk blocks: E3 fallback | Without Agent 365 leave agent policies Not created; with Agent 365 but no P2 keep the approval block On from pilot without exclusions and do not create risk policies or agent users. | Registry and sponsor review cannot enforce sign-ins; app-only access stays blocked in the no-P2 case. | Require the applicable license and platform owner and reviewer sign-off before rollout; no exception substitutes for the High-risk block. |
| Block policies: sessions | Add no session controls to the external user, agent and exception blocks because matching access is denied. | Blocking interrupts work rather than allowing a shorter session. | No independent session deviation; a proposed change to the grant requires an exception and cannot waive the agent risk gate. |
| Human and app-only policies: rollout | Observe impact in Foundation, then enforce licensed policies from Controlled pilot through Scale. | Report-only cannot stop access in Foundation; unexpected results can hold a wave. | Adjust timing within a stage for impact testing: operational; never allow approval exclusions before BlockHighRisk is On. |
| Agent-user policy: rollout | Observe account-specific targeting through Controlled pilot; enforce from Production through Scale. | Risk is observed, not blocked, in the pilot. | If targeting evidence is incomplete, the platform owner and reviewer hold the wave and repeat tests; don't count report-only as enforcement. |
| Exception | Leave the policy absent at every stage unless a critical task needs it; then block the approved group and resource outside the approved named location until expiry. | The location restriction can interrupt work and needs monitoring and removal. | Activate or renew only for a continuing documented need and the exact approved scope: exception. |
| Review | Inspect evidence without changing the control. | Some views are incomplete. | If a required view is missing, the AI council approves a documented broader reader. |
| AI | Keep AI operations with the AI service owner. | The role spans multiple AI services. | When Learn supports a narrower task role, the AI council approves the switch. |
| Workload | Delegate to the service that owns the control. | Cross-service changes need handoffs. | Where a documented scoped role covers the operation, the AI council approves narrower delegation. |
| Directory | Keep tenant policy changes with the privileged role owner. | Even a short activation has directory-wide impact. | If a supported narrower role becomes available, the AI council approves reassignment. |
| Required | Reserve tenant-wide privilege for documented prerequisites. | Work waits for approval and licensing. | Replace the role only when Learn documents a narrower route and the AI council approves. |
| Standard | Limit routine work to four hours per activation without an independent approval step. | Long changes need reactivation; there is no second-person check at activation. | For sensitive work, the AI council can shorten the window or require independent approval. |
| Group | Use eligible group membership where the Purview role cannot activate directly; share the Standard window and approval setting for routine work. | Group changes can delay access and must not leave a parallel standing grant. | If native activation becomes supported, the AI council approves migration; the Standard limits still apply to routine work. |
| Restricted | Limit tenant-wide exposure to one hour per activation. | Longer work must be broken up or reactivated. | For unusually sensitive tasks, the AI council can shorten the window; do not extend it for convenience. |
| Restricted: independent approval | Require an independent member of `<pim-approvers>` so the requester cannot authorize tenant-wide access. | An unavailable approver delays work. | For coverage gaps, change approver membership through operational approval; never self-approve. |
| PIM: eligible only | Remove standing privilege across all profiles; retain only the recovery-account exception. | Authorized users must activate before work. | A documented request for standing privilege requires an exception; recovery accounts are never a substitute. |
| PIM: 12-month eligibility | Expire eligibility so recurring duties still need periodic reauthorization. | Renewals add administration and missed renewals can interrupt work. | For shorter or time-bound duties, the AI council approves a shorter assignment or a fresh renewal decision. |
| PIM: MFA on every activation | Require a second factor before privilege is activated, even for an eligible holder. | Extra prompts are possible without a valid MFA claim. | A proposed weakening needs a recorded AI council exception and compensating protection. |
| PIM: justification on every activation | Record the business purpose against each privileged activation for audit and review. | Operators must document their intent, including for urgent work. | If free-text reasons are inadequate, the AI council can require a work-item reference; keep justification mandatory. |
| Quarterly review and Named fallback | Reconcile active and eligible assignments quarterly; without PIM, review named active non-Global Administrator assignments manually. | Reviews take time, and manual review leaves standing privilege between checks. | After a role change, the platform owner and security and compliance reviewer bring the review forward. |
| E3 without PIM: blocked Global Administrator tasks | Block routine Global Administrator work until time-limited, independently approved activation is available. | Workflow setup, Graph application consent and other affected work must wait. | Obtain PIM and AI council approval for the role and holder; do not substitute a standing or recovery assignment. |
| Recovery accounts | Keep an independent recovery path if activation fails. | Standing privilege needs separate monitoring. | If recovery testing fails, the AI council approves replacement, never routine use. |
| Permission classification | Limit self-service to reviewed scopes. | Each new scope needs review. | After a data-use change, the AI council approves removing a low classification. |
| User consent | Require publisher assurance as well as limited access. | Even internal apps may need review. | For regulated workloads the AI council can require admin consent for all apps. |
| Admin consent workflow | Keep decisions and grants traceable. | Requests can delay deployment. | If intake fails, the AI council can pause onboarding, not bypass approval. |
| Reviewers | Combine operational and data protection expertise. | Both functions need cover. | For absence or turnover, replace members through operational approval. |
| Email notifications | Alert reviewers when work arrives. | Adds mail volume. | If delivery fails, the platform owner and security and compliance reviewer add queue checks. |
| Expiry reminders | Surface requests at risk of lapsing. | Reminders can duplicate follow-up. | For time-critical releases the platform owner and security and compliance reviewer add earlier follow-up. |
| Request expiry | Limit decisions based on stale evidence. | Longer tier reviews may require resubmission. | For rapidly changing scopes the AI council can shorten the window. |
| Ordinary grant | Keep routine grants out of the most privileged role. | Delegated permissions still need scope review. | For unusually broad access the AI council can require its own prior approval. |
| Graph application grant | Separate business approval from the tenant-wide grant. | Two decisions can delay deployment. | If a delegated scope suffices, the AI council can return the request for redesign, never waive approval. |

## Diagrams

### D-05-25 – Policy selection by token subject

**Tier**: generic

```mermaid
flowchart LR
    D["Delegated<br/>Signed-in person"] --> U["MFA-Device + SignInRisk<br/>Internal or external UserRisk"] --> Data["Mailbox data"]
    I["Agent identity policy"] -. "× doesn't apply" .-> D
    A["App-only<br/>Autonomous identity"] --> B["BlockUnapproved<br/>+ BlockHighRisk"] --> API["Protected API"]
    G["Agent user<br/>Own account"] --> R["BlockRisk<br/>On from Production"] --> File["Requested file"]
    H["All users policy"] -. "× doesn't apply" .-> G
    P["Admins<br/>Administrator"] --> J["Activate eligible role"] --> C["Admins · phishing-resistant<br/>MFA + compliant device"] --> Portal["Admin portal"]
```

**Legend**: Solid arrows trace applicable checks toward the resource. Dashed arrows with × mark policies that don't apply. Short keys match the policy names above. MFA means multifactor authentication.

**Caption**: Choose the subject before deciding what to enforce.

**Description**: A delegated request follows the person, not an autonomous identity. App-only approval never waives the risk check. An agent account needs its own check, not All users. Administrators activate privilege and meet the admin policy. Without eligible activation on E3, routine Global Administrator work stays blocked.

**Sources**: [S-322], [S-626], [S-622], [S-623], [S-629], [S-244], [S-630] (agent risk and agent-user targeting preview, verified 2026-12-15), [S-637], [S-638].

### D-05-26 – Microsoft Entra policy targets

**Tier**: product-specific

![Four paths through Conditional Access: delegated user to Copilot and Cowork, agent identity to an API, agent account to SharePoint, and administrator through role activation to the admin center](./diagrams/identity-baseline.drawio.svg)

**Legend**: Read each lane left to right. Solid arrows show evaluation, not guaranteed access. Dashed links with × rule out a policy. Names omit the common `<prefix>-`.

**Caption**: Verify that each resource sign-in matches the intended Conditional Access policies.

**Description**: Human policies protect delegated Microsoft 365 data access. Approval never exempts an app-only agent from High risk. Only agent-user targeting covers the agent's own account. Privileged Identity Management (PIM) activates admin roles before portal work; without PIM, routine Global Administrator work is blocked by this baseline [S-638].

**Sources**: [S-113], [S-312], [S-322], [S-622], [S-623], [S-629], [S-244], [S-527], [S-630] (agent risk and agent-user targeting preview, verified 2026-12-15), [S-637], [S-638]. Icons: [S-002] (limited, verified 2026-12-15), [S-003], [S-005], [S-558], [S-559].

## Security, governance, and measurement implications

For each wave the platform owner reports matched test sign-ins divided by expected matches, by subject and resource. Require full coverage of licensed controls before expansion. Track unlicensed gaps and expiring exceptions separately.

## Known limitations and status

As verified 2026-12-15, Token Protection lists neither Copilot nor Cowork as supported resources. Don't enable it for these targets [S-621]. The agent overview [S-322] documents support without a blanket preview notice; this isn't a GA announcement. Agent-user targeting and agent risk remain **preview** (verified 2026-12-15). Dynamic agent risk specifically needs E7 [S-630], [S-527].

## Deferred detail

- Deferred: Tenant group IDs, application selections, evidence and named location ranges (deepen in the organization-specific annex).

## Related sections

- [Security, compliance, and responsible AI](./index.md)
- [Identity runbook](../08-integration-workflows/identity-runbook.md)

## References

See the [source register](../12-appendix/source-register.md) for resource selection [S-618], sign-in evidence [S-619], risk policies [S-622], [S-623], agent subjects [S-322] and administrator protection [S-637].
