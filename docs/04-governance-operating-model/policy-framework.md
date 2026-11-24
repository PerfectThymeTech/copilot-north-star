---
title: Policy framework
section: 04-governance-operating-model
status: foundation
audience: [AI council, enterprise architect, platform owner, security and compliance reviewer, business-unit governance lead]
last-reviewed: 2026-11-16
diagram-style: reference
length-justification: The policy catalog, risk appetite structure, and scope decision rules are required together so the AI council can approve one complete framework.
---

# Policy framework

## Summary

Policies for Microsoft 365 Copilot and Copilot Cowork sit in four layers: enterprise AI policy, platform policy, solution assurance, and lifecycle governance. Each layer has one owner, and each policy area names the Microsoft capability that enforces it, so rules do not stay on paper. A risk appetite statement records how much risk the organization accepts per category and how it will notice a breach. Scope decision rules route every borderline request to in scope, out of scope, or escalate before any design work starts; Copilot Studio requests are out of scope. Risk tiers then set the assurance for in-scope requests.

## Purpose and audience

The AI council approves the layers, risk appetite, and scope rules. The enterprise architect and platform owner map them to enforcing capabilities. Business-unit governance leads apply the scope rules at intake.

## Key considerations

### Policy layers

| Layer | Decides | Decision owner |
|---|---|---|
| 1. Enterprise AI policy | Acceptable use, autonomy rules, risk appetite, risk tiers, Prohibited uses | AI council |
| 2. Platform policy | Models, browsing, agent, plugin, skill, and connector availability, spending policies | platform owner |
| 3. Solution assurance | Owner, data, permissions, tests, and evidence per request | approver by [risk tier](./risk-tiers.md) |
| 4. Lifecycle governance | Inventory, publishing, monitoring, recertification, retirement | platform owner |

A higher layer constrains the lower ones; findings from layer 4 feed back to layer 1. The layers map to the pillars of Copilot controls (formerly Copilot Control System): security and governance, management controls, and measurement and reporting [S-085].

### Policy catalog

| Policy area | Layer | Owner | Enforcing capability | Review cadence |
|---|---|---|---|---|
| Acceptable use | 1 | AI council | Purview Communication Compliance and Insider Risk Management [S-044], [S-100] | Yearly |
| Data access and protection | 2 | security and compliance reviewer | Purview labels and DLP [S-044], SharePoint Advanced Management [S-092]; configuration in [section 05](../05-security-compliance-responsible-ai/index.md) | Quarterly |
| Extensibility (agents, plugins, skills, connectors, MCP servers) | 2 | platform owner | Publisher and audience availability, MCP server approval [S-084]; agent availability [S-090] | Quarterly |
| Autonomy and human approval (Cowork) | 1 | AI council | Cowork approval before email, posts, or shared-system changes; Cowork Browsing setting [S-006]; consequential system-of-record changes follow [AI prepares, the system approves](../08-integration-workflows/workflow-design.md) | Quarterly |
| Cost | 2 | cost owner | Spending policies [S-063]; see [spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md) | Monthly |
| Ownership and recertification | 4 | platform owner | Agent registry, ownerless view [S-082]; management rules [S-087] | Quarterly |

Review cadences are North Star default, adjustable; quarterly reviews run in the quarterly governance review. Cowork asks the user for approval before an automated task sends email, posts a message, or changes a shared system [S-006]; an admin setting to change this prompt is not documented by Microsoft (verified 2026-11-16), so the autonomy policy relies on it plus user training.

### Risk appetite statement

Values in italics are organization-specific placeholders; replace them.

| Risk category | Appetite | Tolerance indicator | Owner |
|---|---|---|---|
| Oversharing of sensitive content | *minimize* | *n* overshared sites open after the remediation window (SEC-L) | security and compliance reviewer |
| Unattended or external actions | *minimize* | *n* High-tier scenarios without a human approval step | AI council |
| Third-party extensions | *accept with controls* | *n* partner agents without vendor review | platform owner |
| Consequential decisions about people | *avoid* | Zero Prohibited uses in production | AI council |
| Cost overrun | *accept with controls* | Budget variance beyond the COS-O threshold ([Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md)) | cost owner |
| Ownerless or stale assets | *minimize* | Ownerless agents unresolved after 30 days (GOV-L) | platform owner |

### Scope decision rules

| Request | Rule | Outcome |
|---|---|---|
| Microsoft 365 Copilot, Copilot Chat, or Cowork use, agent, plugin, skill, or connector | Governed in the Microsoft 365 admin center | in scope |
| Partner or third-party agent | Same criteria, never below Medium, vendor review | in scope |
| Build on Copilot Studio | Not covered by this North Star | out of scope |
| Non-Microsoft AI service outside Microsoft 365 | Acceptable use applies; no design | out of scope |
| Use matching a Prohibited criterion | Not allowed at any tier | out of scope |
| Preview or cloud-limited feature as the only control | Needs a generally available or manual control | escalate |
| New capability not in the catalog | Owner and layer unclear | escalate |
| Government cloud tenant | Commercial cloud assumed | escalate |

Out-of-scope requests are routed out without design work and recorded at intake. Escalations go to the AI council.

## Recommendations

1. Approve the four layers and the policy catalog in the AI council, with one owner per layer.
2. Name an enforcing capability for every policy area; a policy without one is a gap to close or an [exception](./approvals-and-exceptions.md).
3. Fill in the risk appetite placeholders and link each tolerance indicator to a measure.
4. Apply the scope rules at intake before assigning a [risk tier](./risk-tiers.md).
5. Review the catalog in the quarterly governance review and after Microsoft changes announced in Message center [S-222].

## Diagrams

### D-04-07 – Policy layers and scope decision

**Tier**: generic

```mermaid
flowchart LR
    R["New request"] --> S{"Scope rules"}
    S -- "Out of scope" --> O["Route out, record at intake"]
    S -- "Escalate" --> C["AI council decides"]
    C --> S
    S -- "In scope" --> T["Assign risk tier"]
    L1["1 Enterprise AI policy"] --> L2["2 Platform policy"]
    L2 --> L3["3 Solution assurance"]
    L3 --> L4["4 Lifecycle governance"]
    L4 -->|"findings"| L1
    L1 -.->|"sets rules"| S
    T --> L3
```

**Legend**: Rectangles are steps or layers, the diamond is the scope decision, the dotted arrow shows policy setting the rules, and the loop from layer 4 to layer 1 is feedback.

**Caption**: Supports deciding whether a request is in scope and which policy layer governs it next.

**Description**: Enterprise AI policy sets the scope rules. A new request is checked against them: out-of-scope requests are routed out and recorded; unclear requests go to the AI council and return to the scope check; in-scope requests get a risk tier and enter solution assurance. The four layers cascade from enterprise AI policy to platform policy, solution assurance, and lifecycle governance, which feeds findings back to layer 1.

**Sources**: Facts only: [S-085].

### D-04-08 – Policy enforcement by layer

**Tier**: product-specific

![Diagram of policy enforcement: the AI council approves enterprise AI policy, which is enforced through Copilot settings, Agents and Tools settings, and Cost management in the Microsoft 365 admin center, and through Microsoft Purview and Microsoft Entra ID for data policy; the agent registry feeds lifecycle findings back into the enterprise AI policy.](./diagrams/policy-framework.drawio.svg)

**Steps**:

1. The AI council approves the enterprise AI policy (layer 1).
2. Copilot settings enforce model availability and Cowork browsing (layer 2).
3. Agents and Tools settings enforce extensibility policy by publisher category and audience (layer 2).
4. Cost management enforces cost policy through spending policies (layer 2).
5. Microsoft Purview enforces data access and protection policy with labels and DLP, and its audit supplies assurance evidence (layers 2 and 3).
6. Microsoft Entra ID groups scope who receives each capability (layer 2).
7. The agent registry in Microsoft Agent 365 feeds ownership and lifecycle findings back into the enterprise AI policy (layer 4).

**Legend**: Boundary boxes show policy scopes; numbered markers match the Steps list; official Microsoft Entra ID icon [S-003] and Microsoft Agent 365 icon from the Power Platform set [S-073]; Microsoft 365 generic glyphs [S-002] for the AI council, policy, settings, and cost management; Microsoft Purview has no official icon and is a labeled dashed neutral shape.

**Caption**: Shows which Microsoft capability enforces each policy layer, so every policy area has an enforcement point.

**Description**: In the enterprise AI policy box, the AI council approves the enterprise AI policy. In the Microsoft 365 admin center, the policy is enforced through Copilot settings (models, Cowork browsing), Agents and Tools settings (publisher category, audience, MCP approval), and Cost management (spending policies). In the data policy box, Microsoft Purview applies labels, DLP, and audit, and Microsoft Entra ID groups scope availability. The agent registry in Microsoft Agent 365 returns ownership and lifecycle findings to the enterprise AI policy.

**Sources**: [S-002], [S-003], [S-006], [S-044], [S-063], [S-073], [S-082], [S-084].

## Security, governance, and measurement implications

Control configuration for data, identity, and responsible AI: [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md). Who decides each policy: [Decision rights and forums](./decision-rights-and-forums.md). Tolerance indicators use the GOV, SEC, and COS measures in [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- Copilot controls does not name Copilot Cowork or Microsoft Agent 365 in its scope (verified 2026-11-16) [S-085].
- MCP server Requests tab is in preview, and tool-level MCP control is rolling out (verified 2026-11-16) [S-084].
- Commercial cloud is assumed.

## Deferred detail

- Control configuration per policy area: [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md)
- Deferred: organization-specific policy texts and attestation records (deepen in 04-governance-operating-model)

## Related sections

- [Governance operating model overview](./index.md)
- [Risk tiers](./risk-tiers.md)
- [Decision rights and forums](./decision-rights-and-forums.md)
- [Approvals and exceptions](./approvals-and-exceptions.md)
- [Vision and scope](../01-vision-and-scope/index.md)
- [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-044] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot & Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/purview/ai-m365-copilot
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-085] Copilot controls overview: https://learn.microsoft.com/en-us/copilot/implement/copilot-controls-overview
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-090] Agents admin guide for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/copilot/agent-essentials/m365-agents-admin-guide
- [S-092] SharePoint Advanced Management features in Microsoft Copilot licenses: https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
