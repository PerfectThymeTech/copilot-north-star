---
title: Identity and access
section: 05-security-compliance-responsible-ai
status: foundation
audience: [platform owner, security and compliance reviewer, enterprise architect, operations and support]
last-reviewed: 2026-12-15
diagram-style: reference
---

# Identity and access

## Summary

Microsoft 365 Copilot and Copilot Cowork act with the signed-in user's permissions. Require multifactor authentication and a compliant device for both. Check Cowork's host separately, including when the user runs a browser task. Use the [identity baseline](./identity-baseline.md) for policy definitions, agent coverage, administrative roles and activation limits.

## Purpose and audience

Platform owners design access policies and role assignments; security and compliance reviewers verify them; enterprise architects align them with the identity design; operations and support handle sign-in issues. Copilot Studio is out of scope.

## Key considerations

### Conditional Access default for Copilot and Cowork

Device management alone doesn't establish compliance. Start the [reference policies](./identity-baseline.md#reference-conditional-access-policies) in report-only mode. Check the Office 365 app group and the Cowork host audience in sign-in logs before enforcement. For agents, [match each request to its token subject](./identity-baseline.md#which-policy-covers-the-request) rather than assuming a user policy covers every call [S-108], [S-113], [S-114], [S-312], [S-322].

E3 supports the basic user controls. Risk-based user policies need Microsoft Entra ID P2, included in E5. Without P2, [manual review](./identity-baseline.md#resolve-human-risk) doesn't enforce a sign-in decision. Check agent entitlements separately [S-107], [S-244].

### Cowork browser tasks and devices

Cowork browser tasks run in a hidden Microsoft Edge tab on the user's device, not in the desktop app or on mobile [S-115]. Conditional Access, DLP and browsing policies still apply [S-006]. The [control baseline](./control-baseline.md) recommends enabling browsing under those controls. Check both tenant permission and the user's Edge profile. Site restrictions can prevent Cowork from acting even when the person can browse the site [S-657].

### Unmanaged and personal devices

Copilot and Cowork require both multifactor authentication and a compliant device. This grant checks compliance, not ownership: it doesn't block a compliant device just because it's personal. For a documented need to use an unmanaged device, follow the [time-limited exception process](./identity-baseline.md#time-limited-exceptions).

### User consent and app permissions

Limit user consent to verified publishers requesting low-impact delegated permissions. The built-in selected-permissions option also admits tenant-registered apps, so it doesn't enforce that boundary alone [S-109]. Route requests outside it to admin review. See [Agent and extension security](./agent-and-extension-security.md).

### Least-privileged administrative roles

Use the [admin task matrix](./identity-baseline.md#admin-tasks) to separate readers from operators. Check the activation profile and licensing outcome before assigning a role. Emergency accounts are for recovery only [S-642].

## Recommendations

1. Confirm [resource coverage and impact](./identity-baseline.md#verify-the-resource-and-impact) for the intended cohort before enforcing the policies.
2. Before each wave, test Copilot, Cowork, and a browser task from compliant and non-compliant devices.
3. Verify that a request outside the user consent boundary reaches the admin consent workflow.
4. Follow the [Privileged Identity Management profiles](./identity-baseline.md#privileged-identity-management). Manual review doesn't authorize blocked tasks.
5. Use the [identity readiness checklist](../08-integration-workflows/identity-runbook.md#identity-runbook-readiness-checklist) to record results before expanding access.

## Diagrams

### D-05-05 – Sign-in decision for the AI assistant

**Tier**: generic

```mermaid
flowchart LR
    U["User signs in"] --> M{"Multifactor authentication passed?"}
    M -- "No" --> B["Access blocked"]
    M -- "Yes" --> R{"Applicable risk checks satisfied?"}
    R -- "No" --> B
    R -- "Yes" --> D{"Device marked compliant?"}
    D -- "No" --> E["Blocked; exception process only"]
    D -- "Yes" --> S["Session to the assistant and agentic system"]
    S --> W["Browser tasks run on the same device under the same policies"]
```

**Legend**: Diamonds are required checks, not an evaluation order. Rectangles are outcomes.

**Caption**: Supports the decision on which identity, risk, and device checks must pass before a user reaches Copilot or Cowork.

**Description**: A user needs multifactor authentication, any applicable risk challenge or remediation, and a compliant device. A failed check prevents access. Browser tasks run on the same device under the same policies.

**Sources**: [S-108], [S-114], [S-622], [S-623], [S-006].

### D-05-06 – Conditional Access and admin roles for Copilot and Cowork

**Tier**: product-specific

![Diagram of identity and access: a user signs in to Microsoft Entra ID, Conditional Access evaluates device compliance from Intune and risk from Microsoft Entra ID Protection, access is granted to Microsoft 365 Copilot and Copilot Cowork, a Cowork browser task runs in Microsoft Edge on the user's device under the same policies, and the Conditional Access Administrator and AI Administrator roles manage policies and Copilot settings.](./diagrams/identity-and-access.drawio.svg)

**Steps**:

1. The user signs in to Microsoft Entra ID from their device.
2. Conditional Access evaluates the sign-in, using device compliance reported through Intune and risk from Microsoft Entra ID Protection (dashed signals).
3. Check access to Microsoft 365 Copilot and Copilot Cowork against their respective resource audiences, including the Cowork host [S-312].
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

- Don't infer Cowork host membership from the Office 365 app list. Verify the audience in the tenant [S-113], [S-312].
- The agent Conditional Access overview has no blanket preview label. Agent-user targeting, agent risk and execution environment conditions remain preview (verified 2026-12-15) [S-322], [S-630].
- Commercial cloud is assumed.

## Deferred detail

- Network and proxy runbook: [Network runbook](../08-integration-workflows/network-runbook.md)
- Tenant restrictions, named locations and readiness checks: [Identity runbook](../08-integration-workflows/identity-runbook.md)
- Deferred: Tenant group IDs and named location ranges (deepen in an organization-specific annex, outside the North Star)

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
- [S-089] Agent management roles and permissions in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-roles-perms
- [S-095] Microsoft Entra built-in roles: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/permissions-reference
- [S-107] How do I apply Zero Trust principles to Microsoft Copilot?: https://learn.microsoft.com/en-us/security/zero-trust/copilots/zero-trust-microsoft-365-copilot
- [S-108] Microsoft Entra Conditional Access: Zero Trust policy engine: https://learn.microsoft.com/en-us/entra/identity/conditional-access/overview
- [S-109] Configure how users consent to applications: https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-user-consent
- [S-113] Office 365 App in Conditional Access reference: https://learn.microsoft.com/en-us/entra/identity/conditional-access/reference-office-365-application-contents
- [S-312] Cowork network endpoints: https://learn.microsoft.com/en-us/copilot/cowork/cowork-network-endpoints
- [S-322] Conditional Access for agents: https://learn.microsoft.com/en-us/entra/identity/conditional-access/agent-id
- [S-657] Manage local browser use for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-manage-local-browser
- [S-114] Plan your Microsoft Entra Conditional Access deployment: https://learn.microsoft.com/en-us/entra/identity/conditional-access/plan-conditional-access
- [S-115] Copilot Cowork local browser tasks: https://learn.microsoft.com/en-us/copilot/cowork/cowork-local-browser
- [S-642] Manage emergency access admin accounts: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/security-emergency-access
- [S-244] Secure autonomous agents with Conditional Access: https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-autonomous-agents
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
