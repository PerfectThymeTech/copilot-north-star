---
title: Microsoft Agent 365 settings baseline
section: 04-governance-operating-model
status: foundation
audience: [platform owner, security and compliance reviewer, AI council]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: Keeping stage values, prerequisites and fallback actions together lets administrators check a decision without losing its license or approval conditions.
---

# Microsoft Agent 365 settings baseline

## Summary

Start with the agent's [risk tier](./risk-tiers.md) and the program's [maturity stage](../10-roadmap-maturity/stage-criteria.md). Use **Agents > Settings** in the Microsoft 365 admin center to configure access and controls. Use **Agents > All agents** to review requests and act on registry entries [S-087], [S-082], [S-593]. A setting can make an action possible. It doesn't authorize the action or a wider audience.

## Purpose and audience

The platform owner selects the configuration for each rollout wave. The security and compliance reviewer verifies prerequisites and evidence. The AI council uses the decision record to distinguish who approved a change from who made it. The [agent and extension lifecycle](./agent-and-extension-lifecycle.md) remains the policy home.

## Key considerations

### Agent 365: reading the register

1. Find the **Key** in [Settings](#agent-365-settings) (S), [Policies](#agent-365-policies) (P), [Requests](#agent-365-requests) (Q), [Actions](#agent-365-actions) (A) or [Roles](#agent-365-roles) (R). **Path**, **Options** and **Microsoft default** describe the product, not the recommendation.
2. Read one stage column, then apply **Tier**. An explicit tier override takes precedence. A later stage never relaxes a tier requirement. *Same* repeats the immediately preceding stage. Agentic enterprise inherits Scale. Use the narrowest approved audience in the [wave plan](../07-adoption-change/adoption-strategy.md#adoption-strategy-wave-plan). Replace groups such as `<pilot-group>` only in the tenant's change record.
3. *Linked* means use the decision at the linked home. For Agent Builder sharing follow [Foundation enforcement](../10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement), then [maker enablement](../06-extensibility/maker-enablement.md#documented-enablers). Use [tier requirements](./risk-tiers.md#risk-tier-requirements) for approvers and recertification, and the [ownerless target](./agent-and-extension-lifecycle.md#lifecycle-ownerless-and-unmanaged-agents) for follow-up.
4. Look up the same key in [Rationale](#agent-365-rationale) for the reason, trade-off and conditions for a deviation. Check [Prerequisites](#agent-365-prerequisites) for a policy, [Decisions](#agent-365-decisions) for a request or action, and [Permissions](#agent-365-permissions) for a role. **Role** names the least-privileged executor, not the decision approver. If a required record is missing, hold the change.

### Agent 365: Settings

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

### Agent 365: Policies

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

### Agent 365: Requests

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

### Agent 365: Actions

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

### Agent 365: Roles

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

### Agent 365: Rationale

| Key | Why | Trade-off | Deviate when | Deviation approver |
| --- | --- | --- | --- | --- |

### Agent 365: Prerequisites

| Key | Portal | Prerequisite role | Setup | Lowest tier | Fallback |
| --- | --- | --- | --- | --- | --- |

### Agent 365: Decisions

| Key | Preconditions | Decision approver | Effect |
| --- | --- | --- | --- |

### Agent 365: Permissions

| Key | Insights | Registry | Settings | Manage | Holder | Assignment |
| --- | --- | --- | --- | --- | --- | --- |

## Recommendations

Check **License** and **Status** before applying a value. Microsoft 365 includes basic registry actions. Conditions-based rules and policy templates require Microsoft Agent 365 or Microsoft 365 E7 [S-081]. An unavailable control isn't an Off setting. Verify the effective result with test accounts before broadening access.

Check permissions in the portal that enforces each policy. For example, an access package manager can use only resources already in the catalog [S-594]. Defining a custom security attribute and assigning its value require different permissions [S-595]. Don't infer those permissions from an agent management role [S-089].

Follow the [Copilot settings approval split](../05-security-compliance-responsible-ai/copilot-settings-baseline.md#copilot-settings-register-rules). The AI council approves changes to who can install external agents, data flows or tier security controls. The platform owner approves operational adjustments such as tag grouping, run timing or membership within an approved group scope. For a linked value, follow its home.

Record the owner, rationale, compensating controls, approval and expiry in the [exception record](../12-appendix/exception-template.md). A policy exception still requires the [exception process](./approvals-and-exceptions.md#exception-process). Keep makers separate from approvers. For urgent containment follow [incident response](../05-security-compliance-responsible-ai/incident-response.md#incident-containment-actions).

## Diagrams

See the [lifecycle states and approval gates](./agent-and-extension-lifecycle.md#diagrams) for the policy behind the controls.

## Security, governance, and measurement implications

- **Security:** Verify [Microsoft Entra access](../05-security-compliance-responsible-ai/identity-and-access.md) and remove excessive source permissions. Conditional Access for agents doesn't cover API-key calls [S-322]. Hold High-tier publication until licensing, Entra authentication and runtime enforcement of Conditional Access and access packages are proven. Manual inventory review can't enforce access.
- **Privacy and compliance:** Minimize personal data in feedback and exports. Apply [Microsoft Purview sensitivity labels and data loss prevention](../05-security-compliance-responsible-ai/data-protection.md). Retain approval and audit evidence within [retention and residency rules](../05-security-compliance-responsible-ai/compliance-and-privacy.md), not in this repository.
- **Monitoring:** Compare actual audiences with approved scope. Route drift and overdue ownership decisions to [governance reviews](./monitoring-and-improvement.md#governance-reviews) and unsafe output to the [responsible AI review](../05-security-compliance-responsible-ai/responsible-ai.md).

## Known limitations and status

Commercial cloud, checked 2026-12-15. *Not applicable* means the field has no product meaning. *Not stated on Learn (date)* means the default wasn't documented. Record the observed tenant value before changing it.

Date each availability claim. When sources are silent or disagree, mark only the affected **License** or **Status** field `Unverified (YYYY-MM-DD); Check: …; Fallback: …`. Cite the sources checked, specify the tenant test and safe alternative, and name the affected field in the key's [revalidation item](../12-appendix/revalidation-checklist.md). Never infer general availability from silence or rely solely on preview, Frontier-only or unverified controls at High.

## Deferred detail

- Deferred: Conditional Access policy contents and privileged role activation design ([issue #28](https://github.com/PerfectThymeTech/copilot-north-star/issues/28)) (deepen in [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md)).

## Related sections

- [Governance operating model overview](./index.md)
- [Approvals and exceptions](./approvals-and-exceptions.md)
- [Publishing and catalog](../06-extensibility/publishing-and-catalog.md)

## References

- [S-081] Microsoft Agent 365 service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent registry: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-083] Manage agents: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-copilot-agents-integrated-apps
- [S-086] Agent actions: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-087] Agent settings: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-088] Policy templates: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/policy-template
- [S-089] Agent management roles and permissions: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-roles-perms
- [S-095] Microsoft Entra built-in roles: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/permissions-reference
- [S-322] Conditional Access for Agents in Microsoft Entra: https://learn.microsoft.com/en-us/entra/identity/conditional-access/agent-id
- [S-593] Agent requests: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-requests
- [S-594] Create an access package in entitlement management: https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-access-package-create
- [S-595] Custom security attributes in Microsoft Entra ID: https://learn.microsoft.com/en-us/entra/fundamentals/custom-security-attributes-overview
