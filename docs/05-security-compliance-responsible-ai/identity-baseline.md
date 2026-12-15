---
title: Identity baseline for Copilot, Cowork, and agents
section: 05-security-compliance-responsible-ai
status: foundation
audience: [platform owner, security and compliance reviewer, enterprise architect]
last-reviewed: 2026-12-15
length-justification: Keeping the policy definitions, licensing gates, sign-in tests and exception rules together lets an operator reconstruct the rollout without guessing which controls apply.
---

# Identity baseline for Copilot, Cowork, and agents

## Summary

Start with the identity in the token, not the name of the app. A delegated request is a user's request. A background agent using its own identity needs two independent checks: approval and risk. An agent with a user account needs a separate policy. Check licenses first, observe sign-ins in report-only mode and enforce only after confirming the intended resource and subject.

## Purpose and audience

The platform owner configures Microsoft Entra Conditional Access as Conditional Access Administrator. The security and compliance reviewer checks coverage before each wave. These are [North Star recommendations for the commercial cloud (DR-145)](../12-appendix/decision-log.md#dr-145--conditional-access-by-token-subject), not Microsoft defaults [S-114], [S-244].

## Key considerations

- Use an owner-specific `<prefix>`. Map equivalent existing policies instead of duplicating them. Keep stronger existing enforcement in place during testing [S-114], [S-624].
- Protect recovery access. Test at least two cloud-only emergency accounts independently and exclude them from every human policy. Never use them for routine administration [S-642].
- For administrators, include every [identity and access role](./identity-and-access.md) and every role in [Microsoft's recommended set](https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-admin-phish-resistant-mfa). Use `<admins>` to cover holders not matched by directory role targeting, including custom and administrative-unit-scoped assignments. Register passkeys during Foundation and test before and after role activation [S-628], [S-637].

## Recommendations

### Reference Conditional Access policies

Read **License** and **E3 fallback** before the four stage columns. P1 and P2 are Microsoft Entra ID plans; Microsoft 365 E3 includes P1 and E5 includes P2. Check separate entitlements before applying a fallback. *Not created* never means protected. MFA strength means the built-in *Multifactor authentication* strength. Where two grants appear, require **all** selected controls. Leave unlisted conditions unset [S-107], [S-108], [S-625], [S-626].

| Policy | Assignments | Exclusions | Resources | Conditions | Grant | Session | Foundation | Controlled pilot | Production | Scale | License | E3 fallback | Status and date | Sources |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `<prefix>-Copilot-MFA-Device` | `<copilot-and-cowork-users>` by wave | `<emergency-access-accounts>` | Office 365 app group plus Weave / M365 Host App by ID; [verify audience](#verify-the-resource-and-impact) | Any platform and location | MFA and compliant device | None (default lifetime; device grant excludes unmanaged devices) | Report-only | On | On | On | P1 (E3/E5) | Same | Verified 2026-12-15 | [S-113], [S-312], [S-626] |
| `<prefix>-Users-SignInRisk` | All users | `<emergency-access-accounts>` | All resources | Medium and High sign-in risk | MFA strength | Every time | Report-only | On | On | On | P2 (E5) | Not created; weekly review | Verified 2026-12-15 | [S-622], [S-628] |
| `<prefix>-Internal-UserRisk` | All users | `<emergency-access-accounts>`; All guests and external users | All resources | High user risk | Require risk remediation (MFA strength) | Every time (automatic) | Report-only | On | On | On | P2 (E5) | Not created; weekly review | Verified 2026-12-15 | [S-623], [S-627] |
| `<prefix>-External-UserRisk` | All guests and external users | `<emergency-access-accounts>` | All resources | High user risk | Block | None (blocked) | Report-only | On | On | On | P2 (E5) | Not created; weekly review | Verified 2026-12-15 | [S-628], [S-629] |
| `<prefix>-Admins-AllResources-PhishResistantMFA-Device` | Matrix and recommended roles plus `<admins>` | `<emergency-access-accounts>` | All resources | Any | Phishing-resistant MFA strength and compliant device | None (retain default lifetime after both grants) | Report-only | On | On | On | P1 (E3/E5) | Same | Verified 2026-12-15 | [S-637], [S-626] |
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

### Recommendation rationale

Each row covers the named policy's scope, controls and timing. **Operational** changes to existing group membership or timing within a stage need the platform owner and security and compliance reviewer. **Exception** means an AI council decision under the process above, including any weaker grant, wider exclusion or unmanaged access. Neither route substitutes for licensing.

| Policy key | Enterprise reason | Trade-off | When to deviate and who approves |
|---|---|---|---|
| Copilot-MFA-Device | Cover both audiences without extra session prompts. | Unmanaged devices lose access; the fallback affects other apps. | A critical unmanaged workflow requires an exception. |
| Users-SignInRisk | Challenge suspicious attempts across services. | Repeated prompts can interrupt guests. | Adjust rollout timing for failed trust tests: operational. |
| Internal-UserRisk | Resolve the threat without forcing every user through password reset. | Hybrid users need writeback. | Delay within the stage for writeback testing: operational. |
| External-UserRisk | Stop access the tenant cannot remediate. | Recovery depends on another organization. | A critical partner exclusion requires an exception. |
| Admins | Protect privileged access even outside admin portals. | Administrators need enrolled devices and strong credentials. | Adjust membership after role changes: operational. |
| BlockUnapproved | Deny unknown identities regardless of risk. | Without risk enforcement even approved agents stop. | After blueprint scope changes, the platform owner and security and compliance reviewer narrow coverage to reviewed identities. |
| BlockHighRisk | Stop compromised identities even after approval. | A false positive interrupts automation. | Adjust activation timing for impact testing: operational; keep approval exclusions empty. |
| BlockRisk | Test account-specific targeting through pilot before blocking. | Risk is observed, not blocked, during pilot. | Accelerate testing after an incident: operational. |
| Exception | Bound exposure to the approved location and time. | Requires monitoring and removal. | Renew only for a continuing documented need: new exception. |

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
