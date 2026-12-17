---
title: Agent and extension lifecycle
section: 04-governance-operating-model
status: foundation
audience: [platform owner, security and compliance reviewer, business-unit governance lead, maker/developer, AI council]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: Keeps the stage, licensing, and Cowork tables on one page so a platform owner can trace any asset end to end.
---

# Agent and extension lifecycle

## Summary

Every agent, plugin, skill, and MCP server published to the organization moves through seven stages, each with a gate, evidence, one approver, and a Microsoft 365 admin center control that enforces it. Ownerless agents get temporary cover from the platform owner and are blocked on day 30 if unresolved; third-party agents are never below Medium. The registry, basic actions, and tenant-wide tool control come with Microsoft 365 plans; policy templates, observability, and conditions-based rules need Microsoft Agent 365 or Microsoft 365 E7 [S-081], otherwise add a monthly manual registry review. Copilot Cowork access is decided in spending policies [S-006]. Preview features never stand alone as a High-tier control. Personal skills and plugins or Agent Builder agents shared with specific people are user-managed extensions: no tenant control prevents them, so they are controlled after sharing (see [Publishing and catalog](../06-extensibility/publishing-and-catalog.md)).

## Purpose and audience

Platform owners run the lifecycle; tier approvers decide; makers request and own assets. Copilot Studio requests are out of scope.

## Key considerations

### Lifecycle stages and enforcing controls

Agent 365 governance moves from visibility to accountability (an owner per agent) to control [S-091]. Approvers decide; an AI Administrator applies the decision.

| Stage | Gate | Evidence | Approver | Enforcing control |
|---|---|---|---|---|
| Requested | Named owner and purpose | Intake record | business-unit governance lead | Agent requests [S-083]; plugin **Request access** [S-084] |
| Reviewed (tier assigned) | [Risk tier](./risk-tiers.md) set | Criteria record | Tier approver | Registry entry [S-082] |
| Approved | Tier evidence complete | Evidence; vendor review if third party | Low: business-unit governance lead; Medium: platform owner; High: AI council after security and compliance review | Approve or reject submission [S-086]; MCP **Requests (preview, 2026-11-16)** tab [S-084] |
| Published | Audience fits tier | Target group | platform owner | Just me, Entire organization, or Specific users/groups [S-090]; publisher categories and audience [S-084] |
| Monitored | Owner present; usage expected | Registry cards, usage | platform owner | Registry [S-082]; management rules [S-087] |
| Recertified | Every 12, 6, 3 months (North Star default, adjustable) | Owner attestation, findings | Tier approver | Registry review; access reviews where licensed [S-202] |
| Retired or blocked | Unowned, unused, or risky | Decision record | platform owner | Block, delete, restore [S-086]; block plugin or MCP server [S-084] |

### Lifecycle: ownerless and unmanaged agents

- Registry cards show **Agents without owners** and **Unmanaged agents** (outside Agent 365 risk protection and observability) [S-082].
- The platform owner takes temporary responsibility and seeks a permanent owner. If the case is unresolved on day 30 after ownership loss, block the agent manually that day, even if it's in use. If it remains unresolved 30 days after the actual block, the platform owner approves deletion [S-086]. Follow the [ownerless runbook](./agent-365-settings.md#agent-365-ownerless-agents) for timing, evidence and escalation.
- Management rules can reassign ownerless Agent Builder agents to a manager and block unused ownerless agents [S-087].
- Unmanaged agents get an owner and a risk tier, then are onboarded or blocked.

### Lifecycle: third-party and partner agents

They use the same criteria, are never below Medium, and pass a vendor review before the platform owner makes them available ([risk tiers](./risk-tiers.md)). Partner agents are registered and observable in Agent 365 [S-097]. The *built by external publishers* option (verified 2026-12-15) [S-087] doesn't replace publisher verification. See [Agent 365 settings S03–S04](./agent-365-settings.md#agent-365-settings).

### Lifecycle: licensing boundary

- **Included with Microsoft 365 plans**: registry inventory, basic actions (publish, deploy, block, delete, approve, assign, reassign owner), and tenant-wide tool control [S-081].
- **Needs Agent 365 or Microsoft 365 E7**: policy templates [S-088], observability, conditions-based rules, the Graph API, and Entra, Purview, Defender, and Intune extensions [S-081]; registry risk signals [S-082]. Agent identity governance needs E7, or Agent 365 with Entra P1 or Microsoft 365 E3 [S-093].
- **Compensating process**: a monthly manual registry review of owners, unmanaged agents, and usage, plus access reviews of owner and audience groups where licensed [S-202]. Options: [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md).

### Lifecycle: Copilot Cowork settings

| Setting | Control | Decides |
|---|---|---|
| Access | Spending policy scope; the Cowork entry under All Agents no longer controls access [S-006], [S-045] | cost owner ([patterns](../03-licensing-and-cost/spending-policy-patterns.md)) |
| Organization-wide plugin publication | Admin approval of user-uploaded plugins; not needed for sharing with specific people, and there is no single tenant switch for sharing [S-126] | platform owner |
| Plugin block | Applies to everyone, including people it was shared with [S-126] | platform owner |
| Models | Disabled tenant-wide under Copilot > Settings; model templates on spending policies [S-006], [S-063] | platform owner |
| Browser use | Cowork Browsing tenant setting; browser tasks audited [S-006] | platform owner after security and compliance review |
| Automated actions | Users approve before Cowork sends email, posts, or changes shared systems (default) [S-006] | AI council (autonomy policy) |

### Lifecycle: administrative roles

- **AI Administrator**: privileged role that manages Copilot, agents, extensibility, and agent identities, and publishes line-of-business agents [S-095]; with Global Administrator, it approves MCP servers [S-084] and manages agent configurations [S-089].
- **AI Reader and Global Reader**: read-only [S-089], [S-095].
- AI Administrators cannot configure Conditional Access or Entra access package policies [S-086] ([security](../05-security-compliance-responsible-ai/index.md)).
- Assign AI Administrator to platform staff who do not build agents.

### Lifecycle: preview features

Labeled preview in the Agent 365 documentation (verified 2026-11-16) [S-024]: Shadow AI (public preview, Frontier), local agents, agents on multiple tenants, and agents with their own identity. The [preview rule](./risk-tiers.md) applies.

## Recommendations

1. Run every asset through the seven stages; the tier approver decides and an AI Administrator enforces.
2. Publish to the narrowest audience that fits the tier; allow only reviewed publisher categories.
3. Review ownerless and unmanaged cards at each operations review; don't wait for the next review to block an unresolved ownerless agent on day 30.
4. Follow the [ownerless procedure](./agent-365-settings.md#agent-365-ownerless-agents) and review the registry monthly. Use management rules where licensed.
5. Decide Cowork access only in spending policies; record organization-wide plugin approvals.

## Diagrams

### D-04-11 – Lifecycle states with the ownerless path

**Tier**: generic

```mermaid
flowchart LR
    R["Requested"] --> V["Reviewed (tier assigned)"]
    V -- "Prohibited" --> J["Rejected"]
    V --> A{"Approved?"}
    A -- "No" --> J
    A -- "Yes" --> P["Published to audience"]
    P --> M["Monitored"]
    M --> C["Recertified"]
    C --> M
    C -- "not renewed" --> X["Retired or blocked"]
    M -- "owner leaves" --> O["Ownerless: temporary owner"]
    O -- "new owner" --> M
    O -- "unresolved on day 30" --> B["Manually blocked"]
    B -- "still unresolved 30 days after block" --> D["Deleted"]
```

**Legend**: Rectangles are states, the diamond is the approval decision, arrows are transitions; labeled arrows are exception paths.

**Caption**: Supports deciding the next state of any asset, including ownerless ones.

**Description**: A request is reviewed and assigned a risk tier. Prohibited or rejected requests stop. Approved assets are published to an audience and monitored, and recertification returns them to monitoring or retires them. When an agent's owner leaves, a permanent successor returns it to monitoring. If no successor accepts by day 30, block it manually even if it's in use. Delete it only if the case is still unresolved after a further 30 days from the actual block.

**Sources**: Facts only: [S-082], [S-086], [S-087].

### D-04-12 – Agent lifecycle in Microsoft 365 admin center

**Tier**: product-specific

![Microsoft 365 admin center agent lifecycle: approval, scoped publication and monitoring. Permanent reassignment before blocking returns an ownerless agent to monitoring. If unresolved on day 30, block it; delete only if still unresolved 30 days after the actual block. Planned retirement follows a separate notice path.](./diagrams/agent-lifecycle.drawio.svg)

**Steps**:

1. A maker requests an agent, plugin, skill, or MCP server.
2. After the tier approver decides, an AI Administrator approves the request and the asset is listed.
3. The agent is published to an audience of Microsoft Entra ID groups; dashed lines show approved plugins listed under Tools and Cowork access by spending policy scope.
4. The platform owner monitors owners and usage in the registry cards.
5. A removed owner account surfaces the agent under Agents without owners.
6. The platform owner arranges reassignment. A permanent owner who accepts before a block returns the agent to monitoring. Otherwise, if still unresolved and not already blocked on day 30, manually block it that day, even if it's in use.
7. The platform owner approves deletion for an agent still ownerless 30 days after the actual block, or follows the separate retirement path after notice.

**Legend**: Boundary boxes show scopes and admin center pages; numbered markers match the Steps list; dashed lines are unnumbered parallel flows. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Shows which admin center page and approver act at each lifecycle step, including the ownerless path.

**Description**: A maker raises a request in Agents > Tools. After approval, the asset appears in the agent registry or the plugin catalog and is published to Microsoft Entra ID groups; Cowork access comes from spending policy scope under Copilot > Cost management. The registry cards show agents without owners when an owner account is removed. Permanent reassignment before blocking returns the agent to monitoring. If the case is still unresolved on day 30, manually block the agent if not already blocked. Delete only if still unresolved 30 days after the actual block. Planned retirement follows a separate route from the registry after notice.

**Sources**: [S-002], [S-003], [S-073], [S-558], [S-559], [S-045], [S-082], [S-084], [S-086], [S-090].

## Security, governance, and measurement implications

Separation of duties follows [Approvals and exceptions](./approvals-and-exceptions.md); ownerless and recertification measures feed [Monitoring and improvement](./monitoring-and-improvement.md).

## Known limitations and status

- MCP **Requests (preview)** tab; tool-level MCP control is rolling out for specific server types (verified 2026-11-16) [S-084].
- Several Agent 365 capabilities are not available in GCC (verified 2026-11-16); commercial cloud is assumed [S-081].
- The "Copilot administrator role" named for Cowork plugin management is not defined in the Microsoft Entra roles reference (verified 2026-11-16) [S-126], [S-095].

## Deferred detail

- Deferred: certification evidence templates per tier (deepen in 04-governance-operating-model)
- For the registry review runbook, follow the [monthly registry review](./agent-365-settings.md#agent-365-monthly-registry-review).

## Related sections

- [Governance operating model overview](./index.md)
- [Risk tiers](./risk-tiers.md)
- [Approvals and exceptions](./approvals-and-exceptions.md)
- [Data governance oversight](./data-governance-oversight.md)
- [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md)
- [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-083] Manage agents in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-copilot-agents-integrated-apps
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-088] Policy templates: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/policy-template
- [S-089] Agent management roles and permissions in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-roles-perms
- [S-090] Agents admin guide for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/copilot/agent-essentials/m365-agents-admin-guide
- [S-091] How do we start governing agents without slowing innovation?: https://learn.microsoft.com/en-us/microsoft-agent-365/guidance/govern-agents-support-innovation
- [S-093] Governing Agent Identities - Microsoft Entra ID Governance: https://learn.microsoft.com/en-us/entra/id-governance/agent-id-governance-overview
- [S-095] Microsoft Entra built-in roles: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/permissions-reference
- [S-097] Ecosystem partner agents available in Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/third-party-agents
- [S-126] Manage plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-manage-plugins
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
