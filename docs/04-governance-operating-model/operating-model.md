---
title: Governance operating model
section: 04-governance-operating-model
status: foundation
audience: [AI council, platform owner, program lead, enterprise architect, security and compliance reviewer, business-unit governance lead]
last-reviewed: 2026-11-16
diagram-style: reference
---

# Governance operating model

## Summary

Govern Microsoft 365 Copilot and Copilot Cowork through four bodies: the AI council sets policy and decides High-tier requests and exceptions; the Copilot center of excellence runs the platform and decides Medium-tier requests; business-unit governance takes intake and Low-tier decisions; the security and compliance function reviews independently. Use hub-and-spoke by default: keep policy, risk tiers, High-tier approvals, platform configuration, and exceptions central, and federate Low-tier intake and approval, local reviews, and adoption. A business unit that wants its own governance gets only the federated decisions.

## Purpose and audience

The AI council and program lead use this page to set up governance bodies and split decisions between the center and business units. Decision rights per activity and the forum calendar: [Decision rights and forums](./decision-rights-and-forums.md).

## Key considerations

### Governance bodies

| Body | Mandate | Members (roles) | Decides | Cadence |
|---|---|---|---|---|
| AI council | Set enterprise AI direction and risk appetite | AI council; program lead (secretary); security and compliance reviewer (advisory) | Enterprise AI policy, risk tiers, High-tier approvals, exceptions | Monthly plus ad hoc |
| Copilot center of excellence | Run the platform and the policy catalog | platform owner, program lead, enterprise architect, security and compliance reviewer | Platform configuration, Medium-tier approvals, broad publication | Every 2 weeks |
| Business-unit governance | Bring governance close to the work | business-unit governance lead; business owner; adoption champion | Low-tier approvals, local reviews, escalations | Monthly |
| Security and compliance function | Provide independent assurance | security and compliance reviewer; operations and support | Data, tool, and permission approval; High-tier review result | Per request; quarterly |

Cadences are North Star defaults, adjustable. The Copilot center of excellence is a body, not a role.

### AI council charter

- **Purpose**: decide enterprise AI policy, risk appetite, risk tiers, High-tier approvals, and exceptions.
- **Membership**: senior business, risk, and technology leaders holding the AI council role; the program lead acts as secretary; the security and compliance reviewer and enterprise architect advise without a vote.
- **Quorum**: organization-specific; for example, a majority of voting members including the chair.
- **Decision rights**: as listed in the governance bodies table.
- **Escalation path**: business-unit governance lead, then Copilot center of excellence, then AI council; the council escalates risk appetite breaches to executive leadership.
- **Cadence**: monthly, plus ad hoc sessions for High-tier decisions and escalations (North Star default, adjustable).

### Operating model options

| Option | Choose when | Kept central | Federated | Trade-off |
|---|---|---|---|---|
| Centralized | One or two business units, pilot stage, or strict regulation | All decisions | None | Consistent; central bottleneck |
| Federated | Many autonomous, mature business units | Enterprise AI policy only | Approvals, configuration choices, adoption | Fast locally; inconsistent controls |
| Hub-and-spoke (North Star default) | Several business units with mixed maturity | Enterprise AI policy, risk tiers, High-tier approvals, platform configuration, exceptions | Low-tier intake and approval, local reviews, adoption | Balances speed and control; needs clear decision rights |

Medium-tier approvals stay with the platform owner, because they change shared platform configuration.

### Mapping Microsoft's center of excellence roles

Microsoft's agents center of excellence guidance names strategy, governance and risk, platform, build, and adoption roles [S-094]; the North Star maps them to the AI council (executive sponsor, responsible AI lead), business owner, program lead (CoE lead), security and compliance reviewer, platform owner and operations and support, enterprise architect, maker/developer, and adoption champion, because no Copilot-specific center of excellence page exists on Microsoft Learn (verified 2026-11-16).

### Operating model: a business unit that wants its own governance

A business unit may run its own intake, Low-tier approvals, local reviews, and adoption under its business-unit governance lead. It may not redefine risk tiers, approve Medium- or High-tier requests, change tenant-wide configuration, or grant exceptions. Delegating any further decision is an AI council decision, recorded in the decision log.

## Recommendations

1. Charter the AI council with the six elements above before the first pilot.
2. Staff the Copilot center of excellence with named people for its four roles.
3. Adopt hub-and-spoke; start centralized in the pilot stage and federate Low-tier decisions as business units appoint a governance lead.
4. Name one business-unit governance lead per business unit, with an alternate.
5. Record every change to the central or federated split in the decision log.

## Diagrams

### D-04-03 – Hub-and-spoke governance structure

**Tier**: generic

```mermaid
flowchart LR
    C["AI council: policy, risk tiers, High tier, exceptions"] --> H["Central team: platform, Medium tier"]
    H --> P["Platform configuration"]
    H --> S1["Business unit A: intake, Low tier, adoption"]
    H --> S2["Business unit B: intake, Low tier, adoption"]
    S1 -->|"Medium tier"| H
    S2 -->|"High tier"| C
    R["Independent review"] -.->|"review result"| C
    R -.->|"review result"| H
```

**Legend**: Rectangles are bodies or controls; solid arrows show direction and escalation; dashed arrows show review results.

**Caption**: Supports choosing which decisions stay central and which business units take.

**Description**: The AI council sets policy and risk tiers and decides High-tier requests and exceptions. The central team configures the platform and decides Medium-tier requests. Each business unit handles intake, Low-tier approvals, and adoption, and escalates Medium-tier requests to the central team and High-tier requests to the council. An independent review function reports results to both the council and the central team.

**Sources**: Facts only: [S-094].

### D-04-04 – Governance bodies with Microsoft 365 controls

**Tier**: product-specific

![Diagram of the hub-and-spoke operating model: the AI council sets policy for the Copilot center of excellence, which assigns Microsoft Entra ID roles, configures Microsoft 365 admin center controls, and manages agents in Microsoft Agent 365; one business-unit governance lead applies Low-tier decisions through Microsoft Entra groups, and another escalates a High-tier request to the AI council.](./diagrams/operating-model.drawio.svg)

**Steps**:

1. The AI council sets enterprise AI policy and risk tiers for the Copilot center of excellence.
2. The center of excellence manages agent inventory, owners, and lifecycle in Microsoft Agent 365 [S-082].
3. The center of excellence configures Microsoft 365 admin center controls, such as plugin availability by publisher and audience [S-084].
4. The center of excellence assigns administrative roles, such as AI Administrator, and groups in Microsoft Entra ID [S-095].
5. A business-unit governance lead approves a Low-tier request; the approved audience is a Microsoft Entra group used to assign the agent to specific users or groups [S-090].
6. Another business-unit governance lead escalates a High-tier request to the AI council.

**Legend**: Boundary boxes show bodies and the Microsoft 365 tenant; numbered markers match the Steps list; official Microsoft Entra ID [S-003] and Microsoft Agent 365 (Power Platform set) [S-073] icons; Microsoft 365 generic glyphs [S-002] for the bodies and roles; the Microsoft 365 admin center has no official icon and its controls are shown with a generic settings glyph.

**Caption**: Shows which body acts on which Microsoft control and where business units escalate.

**Description**: The AI council sets policy and risk tiers for the Copilot center of excellence. The center of excellence manages agents in Microsoft Agent 365, configures Microsoft 365 admin center controls, and assigns roles and groups in Microsoft Entra ID. One business-unit governance lead approves a Low-tier request through an Entra group that scopes the agent's audience; another escalates a High-tier request to the AI council.

**Sources**: [S-002], [S-003], [S-073], [S-082], [S-084], [S-090], [S-095].

## Security, governance, and measurement implications

Role assignments in Microsoft Entra ID enforce the split between bodies; AI Administrator is a privileged role [S-095], so assign it only to center of excellence staff. Control configuration: [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md). Governance KPIs: [Monitoring and improvement](./monitoring-and-improvement.md).

## Known limitations and status

- Microsoft's center of excellence guidance targets agents in general; a Copilot-specific center of excellence or governance-role page is not documented by Microsoft (verified 2026-11-16) [S-094].
- Quorum and council membership are organization-specific placeholders.

## Deferred detail

- Deferred: champion program (deepen in 07-adoption-change)
- Deferred: council member onboarding and decision templates (deepen in 04-governance-operating-model)

## Related sections

- [Governance operating model overview](./index.md)
- [Decision rights and forums](./decision-rights-and-forums.md)
- [Risk tiers](./risk-tiers.md)
- [Approvals and exceptions](./approvals-and-exceptions.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-090] Agents admin guide for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/copilot/agent-essentials/m365-agents-admin-guide
- [S-094] Define roles, responsibilities, and decision rights: https://learn.microsoft.com/en-us/agents/center-of-excellence/roles-responsibilities
- [S-095] Microsoft Entra built-in roles: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/permissions-reference
