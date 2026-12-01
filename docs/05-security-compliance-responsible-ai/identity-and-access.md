---
title: Identity and access
section: 05-security-compliance-responsible-ai
status: foundation
audience: [platform owner, security and compliance reviewer, enterprise architect, operations and support]
last-reviewed: 2026-11-18
diagram-style: reference
length-justification: The access defaults, Cowork host app requirement, and role table stay together with the pointers to the section 08 network and identity runbooks so a reviewer can verify identity controls from one page.
---

# Identity and access

## Summary

Microsoft 365 Copilot and Copilot Cowork act with the signed-in user's permissions, so access conditions and admin privileges set the blast radius. The North Star default requires multifactor authentication plus a managed or compliant device for both, with no unmanaged access. Policies target the Office 365 app group, which contains the Copilot platform apps; Microsoft does not document a separate Cowork target. Cowork browser tasks run in Microsoft Edge on the user's device under the same policies. Restrict user consent to verified publishers, and give each admin task the least-privileged documented role.

## Purpose and audience

Platform owners design access policies and role assignments; security and compliance reviewers verify them; enterprise architects align them with the identity design; operations and support handle sign-in issues. Copilot Studio is out of scope.

## Key considerations

### Conditional Access default for Copilot and Cowork

- **North Star default, adjustable**: multifactor authentication plus a managed or compliant device (grant control "Device marked as compliant") for both Microsoft 365 Copilot and Copilot Cowork; no access from unmanaged devices [S-114].
- **Target**: the Office 365 app group, which includes "Enterprise Copilot Platform" and "Copilot Data Platform"; the list is subject to change [S-113]. Also permit the Cowork host app (verified 2026-11-20) [S-312]; see [DR-095](../12-appendix/decision-log.md).
- **Rollout**: Conditional Access combines identity, device, and risk signals [S-108]. Start in report-only mode or with policy impact, then enforce [S-114].
- **License**: multifactor authentication and Intune compliance are E3 capabilities; risk-based Conditional Access needs Microsoft Entra ID P2, included in E5 [S-107], [S-114]. E3 fallback: the same policy without risk conditions, plus manual review of risky sign-ins ([Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md)).

### Cowork browser tasks and devices

Cowork browser tasks run in a hidden Microsoft Edge tab on the user's device, not in the desktop app or on mobile [S-115]. They inherit your Conditional Access, DLP, and tenant browsing policies and respect Edge allow, block, and view-only lists [S-006]. Microsoft turns Cowork browsing off by default [S-115]; the North Star default turns it on with these controls ([Control baseline](./control-baseline.md)).

### Unmanaged and personal devices

Unmanaged and personal devices are denied (North Star default, adjustable). A business need follows [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md), is recorded in the [exception template](../12-appendix/exception-template.md), and gets a separate policy scoped to the exception group.

### User consent and app permissions

By default, users can consent to apps for permissions that don't need admin consent [S-109]. Set "Allow user consent for apps from verified publishers, for selected permissions" for permissions you classify as low impact, and turn on the admin consent workflow [S-109]. Plugins and connectors that request delegated access depend on this ([Agent and extension security](./agent-and-extension-security.md)).

### Least-privileged administrative roles

Verified 2026-11-18. Global Administrator can do every task but is for emergencies [S-089].

| Task | Least-privileged role | Needs a more privileged role when |
|---|---|---|
| Copilot settings | AI Administrator [S-095] | Web search policy (Cloud Policy service): role not documented by Microsoft (verified 2026-11-18) [S-230] |
| AI providers (Anthropic) | AI Administrator [S-231] | None documented |
| Agents (approve, block, owner) | AI Administrator; AI Reader to view [S-089] | Conditional Access or access package policies for agents [S-086] |
| Plugins, skills, MCP servers | AI Administrator [S-084] | None documented |
| Spending policies (scope, limits) | AI Administrator or License Administrator [S-064] | Creating a policy or setting billing methods: Billing Administrator [S-064] |
| Conditional Access, including agents | Conditional Access Administrator [S-095], [S-244] | Entra ID Protection settings: Security Administrator [S-095] |
| User consent settings | Privileged Role Administrator (Microsoft Graph) [S-109] | Using the Entra admin center: Global Administrator [S-109] |
| Agent identities | AI Administrator [S-095] | Access packages: Identity Governance Administrator [S-095] |
| Purview policies | DLP for Copilot and Cowork: Data Security AI Admins role group [S-101] | Other Purview policies: Compliance Administrator [S-095] |

## Recommendations

1. Require multifactor authentication and a compliant device for the Office 365 app group; run the policy in report-only mode for the pilot group, then enforce before the controlled pilot.
2. Before each wave, test Copilot, Cowork, and a browser task from compliant and non-compliant devices.
3. Allow user consent only for verified publishers and low-impact permissions, with the admin consent workflow on.
4. Assign these roles through Privileged Identity Management (E5; E3 fallback: quarterly manual review of assignments) [S-107].
5. Grant unmanaged-device access only as a time-limited exception.

## Diagrams

### D-05-05 – Sign-in decision for the AI assistant

**Tier**: generic

```mermaid
flowchart LR
    U["User signs in"] --> M{"Multifactor authentication passed?"}
    M -- "No" --> B["Access blocked"]
    M -- "Yes" --> R{"Sign-in risk acceptable? (where licensed)"}
    R -- "No" --> B
    R -- "Yes" --> D{"Managed or compliant device?"}
    D -- "No" --> E["Blocked; exception process only"]
    D -- "Yes" --> S["Session to the assistant and agentic system"]
    S --> W["Browser tasks run on the same device under the same policies"]
```

**Legend**: Diamonds are checks in the order they are evaluated; rectangles are outcomes.

**Caption**: Supports the decision on which identity, risk, and device checks must pass before a user reaches Copilot or Cowork.

**Description**: A user signs in. Failing multifactor authentication blocks access. Where licensed, an unacceptable sign-in risk also blocks access. An unmanaged or non-compliant device is blocked and can only be allowed through the exception process. A user who passes all checks gets a session to the AI assistant and the agentic system, and browser tasks run on the same device under the same policies.

**Sources**: Facts only: [S-108], [S-114], [S-006].

### D-05-06 – Conditional Access and admin roles for Copilot and Cowork

**Tier**: product-specific

![Diagram of identity and access: a user signs in to Microsoft Entra ID, Conditional Access evaluates device compliance from Intune and risk from Microsoft Entra ID Protection, access is granted to Microsoft 365 Copilot and Copilot Cowork, a Cowork browser task runs in Microsoft Edge on the user's device under the same policies, and the Conditional Access Administrator and AI Administrator roles manage policies and Copilot settings.](./diagrams/identity-and-access.drawio.svg)

**Steps**:

1. The user signs in to Microsoft Entra ID from their device.
2. Conditional Access evaluates the sign-in, using device compliance reported through Intune and risk from Microsoft Entra ID Protection (dashed signals).
3. Access is granted to Microsoft 365 Copilot and Copilot Cowork (Office 365 app group).
4. A Cowork browser task runs in Microsoft Edge on the user's device under the same policies.
5. The Conditional Access Administrator manages the Conditional Access policies.
6. The AI Administrator manages Copilot settings, agents, and AI providers.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; dashed connectors are unnumbered signals. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003], Azure [S-005]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Shows where access to Copilot and Cowork is decided and which least-privileged roles manage it.

**Description**: In users and devices, a user signs in to Microsoft Entra ID. Intune reports device compliance to Microsoft Entra ID, and Microsoft Entra ID Protection supplies risk to Conditional Access, which grants access to Microsoft 365 Copilot and Copilot Cowork in Microsoft 365. Cowork runs browser tasks in Microsoft Edge on the user's device, under the same policies. In administrators, the Conditional Access Administrator manages Conditional Access, and the AI Administrator manages Copilot.

**Sources**: [S-002], [S-003], [S-005], [S-006], [S-089], [S-095], [S-113], [S-114], [S-558], [S-559].

## Security, governance, and measurement implications

These are identity-layer controls in the [Control baseline](./control-baseline.md). Decision rights follow [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md). Users under the Conditional Access default feed SEC-L in [Measurement](../09-measurement-kpis/kpi-catalog.md).

## Known limitations and status

- Cowork host app membership in the Office 365 app group: not documented by Microsoft (verified 2026-11-20) [S-312]; the group can change [S-113].
- Agent risk in Conditional Access is preview (verified 2026-11-18) [S-244].
- Commercial cloud is assumed.

## Deferred detail

- Network and proxy runbook: [Network runbook](../08-integration-workflows/network-runbook.md)
- Reference Conditional Access policies and named locations: [Identity runbook](../08-integration-workflows/identity-runbook.md)
- Deferred: Tenant-specific Conditional Access values and named location ranges (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Security, compliance, and responsible AI overview](./index.md)
- [Control baseline](./control-baseline.md)
- [Agent and extension security](./agent-and-extension-security.md)
- [Incident response](./incident-response.md)
- [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)
- [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-064] Set up usage-based billing for Copilot Credits: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-setup
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-089] Agent management roles and permissions in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-roles-perms
- [S-095] Microsoft Entra built-in roles: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/permissions-reference
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-107] How do I apply Zero Trust principles to Microsoft Copilot?: https://learn.microsoft.com/en-us/security/zero-trust/copilots/zero-trust-microsoft-365-copilot
- [S-108] Microsoft Entra Conditional Access: Zero Trust policy engine: https://learn.microsoft.com/en-us/entra/identity/conditional-access/overview
- [S-109] Configure how users consent to applications: https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-user-consent
- [S-113] Office 365 App in Conditional Access reference: https://learn.microsoft.com/en-us/entra/identity/conditional-access/reference-office-365-application-contents
- [S-312] Cowork network endpoints: https://learn.microsoft.com/en-us/copilot/cowork/cowork-network-endpoints
- [S-114] Plan your Microsoft Entra Conditional Access deployment: https://learn.microsoft.com/en-us/entra/identity/conditional-access/plan-conditional-access
- [S-115] Copilot Cowork local browser tasks: https://learn.microsoft.com/en-us/copilot/cowork/cowork-local-browser
- [S-230] Data, privacy, and security for web search in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/manage-public-web-access
- [S-231] Claude models from Anthropic in Microsoft Online Services: https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor
- [S-244] Secure autonomous agents with Conditional Access: https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-autonomous-agents
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
