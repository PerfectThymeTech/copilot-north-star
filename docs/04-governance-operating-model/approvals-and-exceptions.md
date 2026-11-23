---
title: Approvals and exceptions
section: 04-governance-operating-model
status: foundation
audience: [platform owner, security and compliance reviewer, business-unit governance lead, AI council, business owner, maker/developer]
last-reviewed: 2026-11-16
diagram-style: reference
---

# Approvals and exceptions

## Summary

Every agent, plugin, skill, connector, and Copilot Cowork scenario follows one approval workflow whose depth depends on its risk tier. The business-unit governance lead approves Low requests within 5 business days, the platform owner Medium requests within 10, and the AI council High requests within 20, after the security and compliance reviewer's review passes (North Star default, adjustable). Nobody approves their own work; when the normal approver is conflicted, the Copilot center of excellence or another business unit's governance lead decides. Deviations from policy become exceptions with an owner, compensating controls, and an expiry of at most 90 days; an unrenewed exception lapses and the control applies again. Administrators publish only approved requests in the Microsoft 365 admin center.

## Purpose and audience

Lets approvers trace a Low, Medium, or High request from intake to publication and handle an exception to expiry. Copilot Studio requests are out of scope.

## Key considerations

### Approval workflow by tier

Decision times run from complete intake to decision (North Star default, adjustable). Tier criteria and minimum evidence: [Risk tiers](./risk-tiers.md).

| Step | Low | Medium | High |
|---|---|---|---|
| Intake | Business owner submits to the business-unit governance lead | Same | Same |
| Classification | Highest triggered criterion wins | Same; third-party and partner agents start here | Same |
| Evidence | Low minimum evidence | Low plus Medium evidence | Medium plus High evidence |
| Review | Business-unit governance lead | Copilot center of excellence | Security and compliance reviewer (must pass) |
| Approval | Business-unit governance lead, 5 days | Platform owner, 10 days | AI council, 20 days |
| Publication | Administrator publishes or deploys to the approved audience [S-083], [S-090] | Same | Same, named groups only |
| Record | Registry owner and tier [S-082]; approval record; recertify in 12 months | Same; 6 months | Same; 3 months |

Enforcement at publication:

- Organization-published agents need admin approval before they reach the store; admins publish or reject submissions [S-083], [S-086].
- Users request access to a plugin, and an administrator approves or rejects on the platform owner's decision [S-084].
- Organization-wide sharing of a user-uploaded Cowork plugin needs tenant administrator approval [S-126].
- The AI Administrator role approves and publishes line-of-business agents [S-095]; keep it away from makers.

### Approval separation of duties

| Conflict | Rule | Alternative approver |
|---|---|---|
| Maker approves own work | Approver is never the maker | Copilot center of excellence or another business unit's governance lead |
| Broad publication | Only an administrator publishes, after approval | Platform owner |
| Sensitive connectors | Security and compliance reviewer approves access | Another reviewer in the security and compliance function |
| Production credentials | Makers hold no production credentials or admin roles | Operations and support |
| Own assurance evidence | Builders never review own tests or threat model | Copilot center of excellence |
| High-risk exceptions | Council members tied to the request recuse | AI council quorum without them |

### Exception process

Record every exception with the [exception template](../12-appendix/exception-template.md) in the organization's exception register.

1. **Request**: the asset owner states scope, rationale, and the requested expiry.
2. **Assessment**: the security and compliance reviewer rates the residual risk.
3. **Compensating controls**: the owner proposes them; without them, the exception is not approved.
4. **Approval**: the AI council approves or rejects; status becomes active.
5. **Expiry**: at most 90 days after approval (North Star default, adjustable).
6. **Review**: the security and compliance reviewer brings the exception to the AI council by its review date; renewal needs a new approval.
7. **Lapse**: an exception not renewed by its expiry lapses automatically; the platform owner reapplies the control, for example by blocking the agent [S-086].

Status values: active, lapsed, closed.

## Recommendations

1. Route every request through one intake and record its tier, approver, and decision dates.
2. Track decisions against the 5, 10, and 20 business-day targets.
3. Name an alternative approver for each business unit before it goes live.
4. Grant publishing roles only to administrators who never build.
5. Approve exceptions only with compensating controls and an expiry of 90 days or less.
6. Let unrenewed exceptions lapse; never extend them silently.

## Diagrams

### D-04-15 – Approval and exception flow

**Tier**: generic

```mermaid
flowchart LR
    R["Request"] --> C{"Risk tier"}
    C -- "Low" --> L["Unit approver (5 days)"]
    C -- "Medium" --> M["Platform approver (10 days)"]
    C -- "High" --> S["Security review"] --> H["Council (20 days)"]
    L --> P["Publish to approved audience"]
    M --> P
    H --> P
    P --> G["Register owner, tier, and record"]
    R -.->|"Deviation from policy"| E["Exception request"]
    E --> A["Assess and add compensating controls"]
    A --> X{"Council decision"}
    X -- "Approved" --> T["Active, expiry at most 90 days"]
    X -- "Rejected" --> J["Control applies"]
    T --> V{"Renewed by expiry?"}
    V -- "Yes" --> T
    V -- "No" --> J
```

**Legend**: Rectangles are steps, diamonds are decisions, the dashed arrow is the exception path, and times are business days (North Star default, adjustable).

**Caption**: Supports routing a request to the right approver and handling a policy deviation until expiry.

**Description**: A request is classified by risk tier. Low goes to the unit approver within 5 days, Medium to the platform approver within 10, and High to a security review and then the council within 20. Approved requests are published to the approved audience and registered with owner, tier, and record. A deviation from policy becomes an exception request, which is assessed and given compensating controls before the council decides. Approved exceptions are active for at most 90 days; renewal restarts the period, otherwise the control applies again. A rejected exception also leaves the control in place.

**Sources**: Facts only: [S-083], [S-086].

### D-04-16 – Approvals and exceptions in the Microsoft 365 admin center

**Tier**: product-specific

![Diagram of approvals and exceptions: a maker submits an agent and a user requests plugin access in the Microsoft 365 admin center; requests go to the approver for their risk tier (business-unit governance lead, platform owner, or AI council); the decision returns to the admin center, where an administrator publishes to the approved audience or rejects; a deviation goes to the exception register, and at expiry the control applies again in the admin center.](./diagrams/approvals-exceptions.drawio.svg)

**Steps**:

1. A maker submits an agent for publication.
2. A user requests access to a plugin.
3. Low requests go to the business-unit governance lead.
4. Medium requests go to the platform owner; plugin access requests (dashed line) also go to the platform owner, who decides availability.
5. High requests go to the AI council after the security review.
6. The approver's decision returns to the admin center.
7. An administrator publishes to the approved audience, rejects, or blocks.
8. The AI council records an approved deviation from policy in the exception register.
9. At expiry, an unrenewed exception lapses and the control applies again in the admin center.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; the dashed line is an unnumbered parallel flow; the official Power Platform icon for Microsoft Agent 365 marks agent requests [S-073]; Microsoft 365 generic glyphs [S-002] for people, requests, approvers, and publication; the Microsoft 365 admin center has no official icon and is a labeled boundary box; the exception register is a governance system, shown as a labeled neutral shape.

**Caption**: Shows where requests enter, who approves them by tier, where the decision is enforced, and how exceptions expire.

**Description**: In the requesters and makers box, a maker submits an agent and a user requests plugin access in the Microsoft 365 admin center. Agent requests go to the approver for their tier: the business-unit governance lead for Low, the platform owner for Medium, and the AI council for High after the security review; plugin access requests go to the platform owner. The decision returns to the admin center, where an administrator publishes to the approved audience, rejects, or blocks. The AI council records approved deviations in the exception register; when an exception expires without renewal, the control applies again in the admin center.

**Sources**: [S-002], [S-073], [S-083], [S-084], [S-086].

## Security, governance, and measurement implications

Approval records and the exception register feed the governance KPIs in [Measurement](../09-measurement-kpis/index.md); production steps are on [Monitoring and improvement](./monitoring-and-improvement.md). Control configuration: [Security](../05-security-compliance-responsible-ai/index.md). Spending limit overrides follow [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md).

## Known limitations and status

- Sharing a Cowork plugin with specific people bypasses admin approval, and no single tenant setting turns off plugin sharing [S-126] (verified 2026-11-16).
- MCP server approval uses the **Requests (preview)** tab [S-084] (preview, verified 2026-11-16).
- The exception register and decision-time tracking are North Star governance artifacts, not Microsoft features.

## Deferred detail

- Deferred: certification evidence templates per tier (deepen in 04-governance-operating-model)
- Approval and exception workflow automation in the service desk: [ITSM integration](../08-integration-workflows/itsm-integration.md)

## Related sections

- [Governance operating model overview](./index.md)
- [Risk tiers](./risk-tiers.md)
- [Decision rights and forums](./decision-rights-and-forums.md)
- [Agent and extension lifecycle](./agent-and-extension-lifecycle.md)
- [Monitoring and improvement](./monitoring-and-improvement.md)
- [Exception template](../12-appendix/exception-template.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-083] Manage agents in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-copilot-agents-integrated-apps
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-090] Agents admin guide for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/copilot/agent-essentials/m365-agents-admin-guide
- [S-095] Microsoft Entra built-in roles: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/permissions-reference
- [S-126] Manage plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-manage-plugins
