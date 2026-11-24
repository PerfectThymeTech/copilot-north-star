---
title: Identity runbook
section: 08-integration-workflows
status: foundation
audience: [security and compliance reviewer, platform owner]
last-reviewed: 2026-11-23
diagram-style: reference
length-justification: Keeping the tenant restrictions options, policy table, identity table, and readiness checklist together lets a reviewer configure and verify identity in one pass.
---

# Identity runbook

## Summary

This runbook configures Microsoft Entra ID for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork and implements the section 05 identity and access controls without redefining them. It covers tenant restrictions v2 for personal and foreign-tenant accounts (the enforcement option is the organization's choice), a reference Conditional Access policy set with placeholders, named locations, and identities for agents and custom integration components. Its readiness checklist is the third platform checklist on the [overview](./index.md). Tenant-specific values stay in an organization-specific annex.

## Purpose and audience

Platform owners configure tenant restrictions, Conditional Access, and workload identities; security and compliance reviewers check that each policy implements a section 05 control and sign off the checklist. Copilot Studio is out of scope. Commercial cloud is assumed; government cloud differences are caveats.

## Key considerations

### Identity runbook: tenant restrictions option

Tenant restrictions v2 stops users on the organization's devices or networks from signing in with personal Microsoft accounts or accounts of other tenants. The enforcement option is the organization's choice; the North Star sets no default.

| Option | Decryption needed | License | Status (verified 2026-11-20) | Trade-off |
|---|---|---|---|---|
| Universal tenant restrictions v2 through Global Secure Access | None | Entra ID P1 or P2 [S-319]; Global Secure Access license [S-389] | Authentication plane generally available [S-319] | All devices and platforms with the Global Secure Access client or a remote network; Microsoft traffic profile needed [S-389] |
| Proxy header injection | Documented sign-in domains only, for example `login.microsoftonline.com` [S-319] | Entra ID P1 or P2 [S-319] | Authentication plane generally available [S-319] | Only proxied traffic; the documented exception to the [TLS bypass default](./network-runbook.md); breaks macOS Platform SSO with untrusted proxy certificates [S-319] |

- Data-plane protection and Windows device enforcement are preview (verified 2026-11-20) [S-319].
- To stop personal-account use of Copilot, block the three Microsoft Copilot applications (web, desktop, mobile) for the Microsoft accounts organization; the mobile application ID is shared with Office and OneDrive, so blocking it can affect their personal sign-ins [S-319]. Don't block `copilot.cloud.microsoft` for this purpose [S-040], [S-160].
- App-specific blocking of personal accounts works only in the Entra public cloud (Worldwide and GCC) [S-319].
- Prices and plans: [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md).

### Identity runbook: reference Conditional Access policies

These policies implement the multifactor authentication and compliant device default in [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md) and the agent identity control in [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md). Exclude `<emergency access accounts>` from every policy and encode the owner in the name [S-114].

| Policy name | Users or groups | Target apps | Conditions | Grant controls | Rollout |
|---|---|---|---|---|---|
| `<prefix>-Copilot-MFA-Device` | `<pilot group>`, then all users | Office 365 app group [S-113]; Cowork host app [S-312] | Any platform and location | MFA and compliant device | Report-only for the pilot group, then On; all users by wave |
| `<prefix>-Admins-MFA-Device` | Roles in the section 05 role table | All resources | Any | MFA and compliant device | Report-only, then On |
| `<prefix>-Agents-BlockUnapproved` | All agent identities; exclude `<approved agents or blueprints>` | All resources | Optional agent risk (preview, verified 2026-11-20) | Block | Report-only, then On [S-244] |
| `<prefix>-Exception-<name>` | `<exception group>` | Per the exception record | `<named location>` | Per the exception | Time-limited; report-only first |

- The Office 365 app group includes Enterprise Copilot Platform and related Copilot resources, and its contents can change [S-113]. The Cowork host app (Weave / M365 Host App) is Cowork's token audience, and policies must permit it [S-312].
- Agents acting on behalf of a user meet the user's policies; agent identity policies cover only the agent's own tokens; agents using API keys bypass Conditional Access [S-322].
- Conditional Access for agents needs Microsoft 365 E7, or Agent 365 with Entra ID P1 or Microsoft 365 E3; agent risk needs Entra ID P2 or Microsoft 365 E5 [S-322], [S-244].
- Changes follow the test environments default on [Tenant and environments](./tenant-and-environments.md).

### Identity runbook: named locations

Named locations hold public IP ranges, countries or regions, or the Global Secure Access compliant network [S-320], which needs Global Secure Access licensing and the client or a remote network [S-321]. Use them only as conditions that implement a section 05 control or a recorded exception, never instead of multifactor authentication or device compliance. For a new office, add `<office egress range>` and `<country>` to the locations in use, or connect the office as a remote network.

### Identity runbook: identities for agents and custom integration components

| Identity type | Used for | Lifecycle owner | Source (status) |
|---|---|---|---|
| Agent identity (Microsoft Entra Agent ID) with a sponsor | Agents with their own identity (High-tier control) | Sponsor, with the platform owner | [S-116]; lifecycle policies and agent risk preview (verified 2026-11-20) |
| Conditional Access for agents | Blocking unapproved agent identities | platform owner | [S-322]; agent risk and execution environments preview (verified 2026-11-20) |
| Disabled agent identity | Containment ([ITSM integration](./itsm-integration.md)) | operations and support | Entra admin center [S-374] |
| Managed identity | Azure-hosted custom integration components and automation workflows | Application owner | [S-357] |
| Delegated on-behalf-of access | A custom integration component calling a downstream API as the user | Application owner | [S-359]; delegated scopes and user principals only |

### Identity runbook: readiness checklist

| Area | Check | Evidence | Owner | Single home |
|---|---|---|---|---|
| Identity | Tenant restrictions option recorded; personal-account Copilot sign-in blocked | Decision record; test sign-in | platform owner | [Data protection](../05-security-compliance-responsible-ai/data-protection.md) |
| Identity | Reference policies report-only, then enforced | Report-only results | security and compliance reviewer | [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md) |
| Identity | Named locations or remote network cover the new office | Annex values | platform owner | [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md) |
| Identity | Cowork host app permitted; Cowork task succeeds on a compliant device | Sign-in log | operations and support | [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md) |
| Identity | Unapproved agent identities blocked; sponsors assigned | Policy; sponsor list | platform owner | [Agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md) |
| Identity | Custom integration components use managed identity and on-behalf-of | Integration record | maker/developer | [Connectors and actions](../06-extensibility/connectors-and-actions.md) |

## Recommendations

1. Choose the tenant restrictions option with the security and compliance reviewer, record it, and block personal-account Copilot access through tenant restrictions v2, never by blocking `copilot.cloud.microsoft`.
2. Create the reference policies with values from the annex, run them report-only, then enforce for the pilot group and extend by wave.
3. Include the Cowork host app in every Copilot policy and test a Cowork task from a compliant device.
4. Where licensed, block all agent identities except approved ones, and give each approved agent a sponsor.
5. Give each custom integration component a managed identity, use on-behalf-of for user data, and record both in its integration record ([Integration operations](./integration-operations.md)).

## Diagrams

### D-08-11 – Sign-in checks

**Tier**: generic

```mermaid
flowchart LR
    R["Sign-in or token request"] --> T{"Account from an allowed tenant? (tenant restrictions)"}
    T -- "No" --> B["Blocked"]
    T -- "Yes" --> S{"Token subject"}
    S -- "Agent's own identity" --> A{"Approved agent?"}
    A -- "No" --> B
    A -- "Yes" --> G["Token issued"]
    S -- "User, or agent on behalf of a user" --> C{"Access policy met? (MFA, compliant device)"}
    C -- "No" --> B
    C -- "Yes" --> L{"Location condition met? (named location, where used)"}
    L -- "No" --> B
    L -- "Yes" --> G
```

**Legend**: Diamonds are checks in evaluation order; rectangles are outcomes.

**Caption**: Supports the decision on which identity checks a sign-in passes before Copilot, Cowork, or an agent gets a token.

**Description**: A sign-in or token request first meets tenant restrictions: an account from a tenant that isn't allowed is blocked. The token subject then decides the path. An agent using its own identity is blocked unless it is approved. A user, or an agent acting on behalf of a user, must meet the access policy (multifactor authentication and a compliant device), and, where a policy uses one, the named location condition. Requests that pass get a token.

**Sources**: Facts only: [S-319], [S-320], [S-322].

### D-08-12 – Identity controls for Copilot, Cowork, agents, and custom integration components

**Tier**: product-specific

![Diagram of the identity runbook: a personal or foreign-tenant account is blocked by the tenant restrictions v2 policy, signaled through Global Secure Access or a corporate proxy; a user on a compliant device passes Conditional Access, which permits Microsoft 365 Copilot and the Cowork host app; an agent identity is blocked by Conditional Access unless approved; a custom integration component on Azure Container Apps uses a managed identity and exchanges tokens with Microsoft Entra ID on behalf of the user](./diagrams/identity-runbook.drawio.svg)

**Steps**:

1. A personal or foreign-tenant account signs in; Global Secure Access or the corporate proxy (the organization's choice) signals tenant restrictions, and the tenant restrictions v2 policy blocks the sign-in (dashed).
2. The user on a compliant device passes Conditional Access (multifactor authentication and compliant device, named locations where used).
3. Conditional Access permits the Cowork host app, and Microsoft 365 Copilot through the Office 365 app group (dashed).
4. An agent identity is blocked by Conditional Access unless it is approved.
5. A custom integration component on Azure Container Apps uses its managed identity (dashed) and exchanges the user's token with Microsoft Entra ID on behalf of the user.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; dashed connectors are unnumbered supporting flows. Official Microsoft Entra ID icon [S-003]; official Azure icons for Global Secure Access, Conditional Access, Container Apps, and Managed Identities [S-005], with Azure hosting shown as the organization's choice. Microsoft 365 Copilot, Copilot Cowork, the personal account, the user, and the agent use generic Microsoft 365 glyphs [S-002] because they have no official icon; the tenant restrictions v2 policy and the corporate proxy are labeled neutral shapes.

**Caption**: Shows where each identity check acts and which identity agents and custom integration components use.

**Description**: In users and agents, a personal or foreign-tenant account, a user on a compliant device, and an agent sign in. Global Secure Access or a corporate proxy, the organization's choice, signals tenant restrictions, and the tenant restrictions v2 policy in Microsoft Entra ID blocks the personal account. Conditional Access checks the user and permits the Cowork host app and Microsoft 365 Copilot in the Microsoft 365 service boundary. Conditional Access blocks the agent identity unless it is approved. In the organization's Azure subscription, a custom integration component on Container Apps uses a managed identity and exchanges tokens with Microsoft Entra ID on behalf of the user.

**Sources**: [S-002], [S-003], [S-005], [S-113], [S-312], [S-319], [S-322], [S-357], [S-359], [S-389].

## Security, governance, and measurement implications

Each policy implements a control from the [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md); exceptions follow [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md) and its exception record. Agent identities follow the [risk tiers](../04-governance-operating-model/risk-tiers.md). A verified identity runbook is Foundation evidence in the [roadmap](../10-roadmap-maturity/stage-criteria.md), and Conditional Access coverage feeds [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- Not documented by Microsoft (verified 2026-11-20): whether the Cowork host app is part of the Office 365 app group [S-113], [S-312]; whether Cowork runs as an agent identity.
- Preview (verified 2026-11-20): tenant restrictions v2 data plane and Windows enforcement [S-319]; agent risk and agent execution environment conditions [S-322].
- Conditional Access doesn't apply to agents that use API keys [S-322].
- Government clouds: Cowork uses a different application ID in GCC [S-312]; app-specific personal-account blocking is limited to the Entra public cloud [S-319].

## Deferred detail

- Deferred: Tenant-specific Conditional Access values and named location ranges (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Integration and workflows overview](./index.md)
- [Tenant and environments](./tenant-and-environments.md)
- [Network runbook](./network-runbook.md)
- [Hosting architecture](./hosting-architecture.md)
- [ITSM integration](./itsm-integration.md)
- [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md)
- [Agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md)
- [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-040] Security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/security-microsoft-copilot
- [S-113] Office 365 App in Conditional Access reference: https://learn.microsoft.com/en-us/entra/identity/conditional-access/reference-office-365-application-contents
- [S-114] Plan your Microsoft Entra Conditional Access deployment: https://learn.microsoft.com/en-us/entra/identity/conditional-access/plan-conditional-access
- [S-116] What is Microsoft Entra Agent ID?: https://learn.microsoft.com/en-us/entra/agent-id/what-is-microsoft-entra-agent-id
- [S-160] Microsoft Copilot requirements: https://learn.microsoft.com/en-us/copilot/plan/microsoft-copilot-requirements
- [S-244] Secure autonomous agents with Conditional Access: https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-autonomous-agents
- [S-312] Cowork network endpoints: https://learn.microsoft.com/en-us/copilot/cowork/cowork-network-endpoints
- [S-319] Set up tenant restrictions v2: https://learn.microsoft.com/en-us/entra/external-id/tenant-restrictions-v2
- [S-320] Network assignment in Conditional Access policy: https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-assignment-network
- [S-321] Enable compliant network check with Conditional Access: https://learn.microsoft.com/en-us/entra/global-secure-access/how-to-compliant-network
- [S-322] Conditional Access for agents: https://learn.microsoft.com/en-us/entra/identity/conditional-access/agent-id
- [S-357] Managed identities for Azure resources: https://learn.microsoft.com/en-us/entra/identity/managed-identities-azure-resources/overview
- [S-359] Microsoft identity platform and OAuth 2.0 On-Behalf-Of flow: https://learn.microsoft.com/en-us/entra/identity-platform/v2-oauth2-on-behalf-of-flow
- [S-374] Manage agent identities in your organization: https://learn.microsoft.com/en-us/entra/agent-id/manage-agent-identities-admin
- [S-389] Global Secure Access and Universal Tenant Restrictions: https://learn.microsoft.com/en-us/entra/global-secure-access/how-to-universal-tenant-restrictions
