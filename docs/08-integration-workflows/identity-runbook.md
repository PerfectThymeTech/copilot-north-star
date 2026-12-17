---
title: Identity runbook
section: 08-integration-workflows
status: foundation
audience: [security and compliance reviewer, platform owner]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: Keeping tenant restrictions, named locations, identity ownership and the readiness checklist together lets a reviewer verify each wave in one pass.
---

# Identity runbook

## Summary

Use this runbook to verify Microsoft Entra ID readiness for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork. Section 05 defines the [reference Conditional Access policies](../05-security-compliance-responsible-ai/identity-baseline.md#reference-conditional-access-policies). This runbook covers tenant restrictions v2 for personal and foreign-tenant accounts, named locations, and identities for agents and custom integration components. Its readiness checklist is the third platform checklist on the [overview](./index.md). Only tenant-specific values belong in the organization annex.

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

Use the [section 05 policy table](../05-security-compliance-responsible-ai/identity-baseline.md#reference-conditional-access-policies) for assignments, exclusions, licenses and stage states. Map existing policies to it and fill placeholders from the annex. Follow the test environment rules in [Tenant and environments](./tenant-and-environments.md). Check the token subject for each access pattern, not just the agent's registry entry [S-322].

### Identity runbook: named locations

Named locations hold public IP ranges, countries or regions, or the Global Secure Access compliant network [S-320], which needs Global Secure Access licensing and the client or a remote network [S-321]. Use them only as conditions that implement a section 05 control or a recorded exception, never instead of multifactor authentication or device compliance. For a new office, add `<office egress range>` and `<country>` to the locations in use, or connect the office as a remote network.

### Identity runbook: identities for agents and custom integration components

| Identity type | Used for | Lifecycle owner | Source (status) |
|---|---|---|---|
| Agent identity (Microsoft Entra Agent ID) with a sponsor | App-only access; test both approval and risk checks | Sponsor, with the platform owner | [S-116]; lifecycle policies preview (verified 2026-11-20); agent risk preview [S-244] (verified 2026-12-15) |
| Agent user | Agent signs in with its own user account | platform owner | [S-630]; targeting and agent risk preview (verified 2026-12-15) |
| Disabled agent identity | Containment ([ITSM integration](./itsm-integration.md)) | operations and support | Entra admin center [S-374] |
| Managed identity | Azure-hosted custom integration components and automation workflows | Application owner | [S-357] |
| Delegated on-behalf-of access | A custom integration component calling a downstream API as the user | Application owner | [S-359]; delegated scopes and user principals only |

### Identity runbook: readiness checklist

| Area | Check | Evidence | Owner | Single home |
|---|---|---|---|---|
| Identity | Tenant restrictions option recorded; personal-account Copilot sign-in blocked | Decision record; test sign-in | platform owner | [Data protection](../05-security-compliance-responsible-ai/data-protection.md) |
| Identity | Human and admin policies match the stage; recovery access tested | License check, report-only results and enforced sign-ins where due | security and compliance reviewer | [Reference policies](../05-security-compliance-responsible-ai/identity-baseline.md#reference-conditional-access-policies) |
| Identity | Named locations or remote network cover the new office | Annex values | platform owner | [Named locations](#identity-runbook-named-locations) |
| Identity | Cowork task succeeds on a compliant device; unmanaged test matches the expected denial when enforced | Sign-in audience and policy result | operations and support | [Reference policies](../05-security-compliance-responsible-ai/identity-baseline.md#reference-conditional-access-policies) |
| Identity | Delegated, app-only and agent-user tests match their subjects, stage and license; sponsors assigned | Sign-ins, exclusions, sponsor list and unlicensed gaps | platform owner | [Reference policies](../05-security-compliance-responsible-ai/identity-baseline.md#reference-conditional-access-policies); [agent security](../05-security-compliance-responsible-ai/agent-and-extension-security.md) |
| Identity | Custom integration components use managed identity and on-behalf-of | Integration record | maker/developer | [Connectors and actions](../06-extensibility/connectors-and-actions.md) |

## Recommendations

1. Choose the tenant restrictions option with the security and compliance reviewer, record it, and block personal-account Copilot access through tenant restrictions v2, never by blocking `copilot.cloud.microsoft`.
2. Review report-only impact with the security and compliance reviewer before enabling each licensed policy at its [baseline stage](../05-security-compliance-responsible-ai/identity-baseline.md#reference-conditional-access-policies). Record missing licenses and compensating controls, not a successful enforcement result [S-114], [S-490].
3. [Verify the Cowork audience](../05-security-compliance-responsible-ai/identity-baseline.md#verify-the-resource-and-impact) under the chosen scope. Don't infer coverage from the suite name [S-113], [S-312].
4. Check sponsors and test that approval never exempts an app-only agent from risk enforcement. Verify delegated access as the user and agent-user access separately [S-244], [S-322], [S-630] (agent risk and agent-user targeting preview, verified 2026-12-15).
5. Give each custom integration component a managed identity, use on-behalf-of for user data, and record both in its integration record ([Integration operations](./integration-operations.md)).

## Diagrams

### D-08-11 – Sign-in checks

**Tier**: generic

```mermaid
flowchart LR
    R["Sign-in or token request"] --> T{"Account from an allowed tenant? (tenant restrictions)"}
    T -- "No" --> B["Blocked"]
    T -- "Yes" --> S{"Token subject"}
    S -- "App-only identity" --> A{"Passes approval and risk checks?"}
    A -- "No" --> B
    A -- "Yes" --> G["Token issued"]
    S -- "Agent user" --> AU{"Passes agent account policy?"}
    AU -- "No" --> B
    AU -- "Yes" --> G
    S -- "User, or agent on behalf of a user" --> C{"Applicable user policies met?"}
    C -- "No" --> B
    C -- "Yes" --> L{"Location condition met? (named location, where used)"}
    L -- "No" --> B
    L -- "Yes" --> G
```

**Legend**: Diamonds are logical checks, rectangles are requests and outcomes. Paths assume licensed, enforced controls.

**Caption**: Supports the decision on which identity checks a sign-in passes before Copilot, Cowork, or an agent gets a token.

**Description**: After tenant restrictions, app-only requests must pass both approval and risk checks. An agent user meets its own account policy. A person or delegated request meets the applicable human policies, including named location conditions where used.

**Sources**: [S-319], [S-320], [S-322], [S-244], [S-630] (agent risk and agent-user targeting preview, verified 2026-12-15).

### D-08-12 – Identity controls for Copilot, Cowork, agents, and custom integration components

**Tier**: product-specific

![Tenant restrictions block a personal or foreign account. Conditional Access checks the user for Copilot and Cowork and evaluates approval and risk for an app-only agent. A component on Azure Container Apps uses a managed identity and acts on behalf of a user.](./diagrams/identity-runbook.drawio.svg)

**Steps**:

1. A personal or foreign-tenant account signs in; Global Secure Access or the corporate proxy (the organization's choice) signals tenant restrictions, and the tenant restrictions v2 policy blocks the sign-in (dashed).
2. The user on a compliant device passes the applicable human policies, including named locations where used.
3. Conditional Access permits the Cowork host app, and Microsoft 365 Copilot through the Office 365 app group (dashed).
4. Conditional Access evaluates app-only approval and risk separately. Approval alone doesn't grant access [S-244] (agent risk preview, verified 2026-12-15).
5. A custom integration component on Azure Container Apps uses its managed identity (dashed) and exchanges the user's token with Microsoft Entra ID on behalf of the user.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; dashed connectors are unnumbered supporting flows. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003], Azure [S-005]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Shows where each identity check acts and which identity agents and custom integration components use.

**Description**: Global Secure Access or a corporate proxy, the organization's choice, signals tenant restrictions. Microsoft Entra ID blocks the personal account. Conditional Access checks the user for the Cowork host app and Microsoft 365 Copilot, and checks approval and risk for the app-only agent. In the organization's Azure subscription, a custom integration component on Container Apps uses a managed identity and exchanges tokens with Microsoft Entra ID on behalf of the user.

**Sources**: [S-002], [S-003], [S-005], [S-113], [S-312], [S-319], [S-322], [S-357], [S-359], [S-389], [S-558], [S-559].

## Security, governance, and measurement implications

Each policy implements a control from the [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md); exceptions follow [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md) and its exception record. Agent identities follow the [risk tiers](../04-governance-operating-model/risk-tiers.md). A verified identity runbook is Foundation evidence in the [roadmap](../10-roadmap-maturity/stage-criteria.md), and Conditional Access coverage feeds [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- The Office 365 app list doesn't establish coverage for Weave / M365 Host App (verified 2026-12-15) [S-113], [S-312].
- Preview (verified 2026-11-20): tenant restrictions v2 data plane and Windows enforcement [S-319].
- The Conditional Access for agents overview doesn't label the whole feature preview. Agent-user targeting, agent risk and execution environment conditions are preview (verified 2026-12-15) [S-322], [S-630].
- Conditional Access doesn't apply to agents that use API keys [S-322].
- Government clouds: Cowork uses a different application ID in GCC [S-312]; app-specific personal-account blocking is limited to the Entra public cloud [S-319].

## Deferred detail

- Deferred: Tenant group IDs, named location ranges and sign-in evidence (deepen in the organization-specific annex).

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
- [S-490] Conditional Access report-only mode: https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-report-only
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
- [S-630] Secure agent users with Conditional Access (preview, verified 2026-12-15): https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-agent-user
