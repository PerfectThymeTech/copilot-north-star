---
title: Governance and operating model
section: 04-governance-operating-model
status: foundation
audience: [AI council, platform owner, security and compliance reviewer, business-unit governance lead, business owner, program lead, enterprise architect]
last-reviewed: 2026-12-15
diagram-style: reference
---

# Governance and operating model

## Summary

Governance for Microsoft 365 Copilot and Copilot Cowork works when decision rights are explicit and enforced by Microsoft controls. The North Star default is a hub-and-spoke operating model: an AI council sets enterprise AI policy and risk appetite, a Copilot center of excellence runs the platform, and business-unit governance leads handle intake and Low-tier approvals. Every request gets one risk tier (Low, Medium, High) or is Prohibited, and the tier sets evidence, approver, decision time, and recertification. Microsoft Agent 365, the Microsoft 365 admin center, Microsoft Entra, and Microsoft Purview enforce the decisions and produce the evidence that the governance forums review. This page is the entry point; eight pages hold the detail.

## Purpose and audience

Shows the operating model at a glance and routes each governance question to the page that answers it.

## Key considerations

### Governance at a glance

- **Bodies**: AI council (policy, risk tiers, High-tier approvals, exceptions); Copilot center of excellence (platform owner, program lead, enterprise architect, security and compliance reviewer); business-unit governance; security and compliance function.
- **Operating model**: hub-and-spoke by default; policy, risk tiers, High-tier approvals, platform configuration, and exceptions stay central.
- **Policy layers**: enterprise AI policy, platform policy, solution assurance, lifecycle governance.
- **Risk tiers**: the highest tier triggered by audience, data, actions, external connectivity, or autonomy wins; third-party agents are never below Medium.
- **Defaults** (North Star default, adjustable): decisions in 5, 10, or 20 business days; recertification every 12, 6, or 3 months; exceptions of at most 90 days; ownerless agents resolved within 30 days.

### Governance reading path

| Question | Page |
|---|---|
| Which bodies govern, and which operating model fits? | [Operating model](./operating-model.md) |
| Who is accountable for each activity, and which forum decides? | [Decision rights and forums](./decision-rights-and-forums.md) |
| Which policy applies, and is a request in scope? | [Policy framework](./policy-framework.md) |
| Which risk tier is this request, and who approves it? | [Risk tiers](./risk-tiers.md) |
| How do agents and plugins move from request to retirement, including ownerless agents? | [Agent and extension lifecycle](./agent-and-extension-lifecycle.md) |
| Which agent settings, rules and policy templates apply at each stage and risk tier? | [Agent 365 settings baseline](./agent-365-settings.md) |
| Who decides on oversharing, and which evidence is reviewed? | [Data governance oversight](./data-governance-oversight.md) |
| How do approvals, separation of duties, and exceptions work? | [Approvals and exceptions](./approvals-and-exceptions.md) |
| How is governance monitored and improved? | [Monitoring and improvement](./monitoring-and-improvement.md) |

### Mapping to Copilot controls

Microsoft's framework is Copilot controls (formerly Copilot Control System) [S-085]. Its overview does not name Copilot Cowork or Microsoft Agent 365 (verified 2026-11-16); the North Star maps them. Copilot Studio controls are out of scope.

| Microsoft pillar | Capability areas | North Star page |
|---|---|---|
| Security and governance | Data security, AI security, compliance and privacy | [Data governance oversight](./data-governance-oversight.md), [Policy framework](./policy-framework.md) |
| Management controls | Licensing and metering, agent lifecycle, customization | [Agent and extension lifecycle](./agent-and-extension-lifecycle.md), [Risk tiers](./risk-tiers.md) |
| Measurement and reporting | Adoption and impact | [Monitoring and improvement](./monitoring-and-improvement.md) |

### Microsoft Agent 365 as a required control-plane component

Microsoft Agent 365 is the inventory and lifecycle control point for agents, including third-party agents [S-024], [S-081]. Microsoft 365 includes registry inventory and individual actions such as publishing, blocking and reassigning an owner. Conditions-based lifecycle rules, policy templates, agent observability and the Entra, Purview and Defender extensions require Agent 365 or Microsoft 365 E7 [S-081]. Check [policy prerequisites](./agent-365-settings.md#agent-365-prerequisites) for additional requirements. Detail: [Agent and extension lifecycle](./agent-and-extension-lifecycle.md); licensing: [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md).

## Recommendations

1. Adopt the hub-and-spoke model and charter the AI council before the controlled pilot.
2. Classify every request with the risk tiers and route it to its approver.
3. Assign exactly one accountable role per activity and enforce separation of duties in the publishing workflow.
4. Use the agent registry as the single inventory; resolve ownerless agents within 30 days (North Star default, adjustable) [S-082].
5. Give every exception an owner, compensating controls, and an expiry of at most 90 days.
6. Review governance evidence quarterly and feed findings back into policy.

## Diagrams

### D-04-01 – Governance operating model

**Tier**: generic

```mermaid
flowchart LR
    C["AI council: policy, risk appetite, risk tiers"] --> E["Center of excellence: platform and catalog"]
    B["Business-unit governance: intake, Low tier"] --> E
    E --> T{"Risk tier"}
    T -- "Low" --> B
    T -- "Medium" --> E
    T -- "High" --> C
    E --> P["Controls: publish, configure, assign"]
    P --> V["Evidence: inventory, audit, reviews"]
    V --> Q["Quarterly governance review"]
    Q --> C
```

**Legend**: Rectangles are governance bodies, controls, evidence, and reviews; the diamond routes a request by risk tier; the loop from review to the AI council is continuous improvement.

**Caption**: Supports the decision on which body decides each risk tier and how evidence returns to policy.

**Description**: The AI council sets policy, risk appetite, and risk tiers for the Copilot center of excellence; business-unit governance sends requests to it. Each request is tiered: Low goes back to business-unit governance, Medium is decided by the center of excellence, and High by the AI council. Approved requests are enforced by controls that publish, configure, and assign access. Those controls produce inventory, audit, and review evidence for the quarterly governance review, which feeds the AI council.

**Sources**: Facts only: [S-085].

### D-04-02 – Governance operating model with Microsoft controls

**Tier**: product-specific

![Diagram of governance with Microsoft controls: the AI council sets policy for the Copilot center of excellence, business-unit governance escalates requests, the center of excellence publishes through the Microsoft Agent 365 agent registry and Agents > Tools, configures Copilot settings and Cost management, and assigns Microsoft Entra roles and groups; Microsoft Purview and Entra access reviews feed an evidence pack and decision log that the AI council reviews.](./diagrams/governance-overview.drawio.svg)

**Steps**:

1. The AI council sets policy, risk appetite, and risk tiers for the Copilot center of excellence.
2. Business-unit governance approves Low-tier requests and escalates Medium and High requests.
3. The center of excellence publishes approved agents in the agent registry and plugins, skills, and MCP servers in Agents > Tools [S-082], [S-084].
4. It configures Copilot settings and Cost management, where spending policies grant Cowork access [S-006].
5. It assigns administrative roles and groups in Microsoft Entra ID; access reviews run where Entra ID Governance is licensed [S-202].
6. Microsoft Purview produces DSPM and audit evidence for the evidence pack and decision log [S-100].
7. The AI council reviews the evidence each quarter and updates policy.

**Legend**: Boundary boxes show governance bodies, Microsoft 365 admin center, Microsoft Entra ID, Microsoft Purview, and governance records; numbered markers match the Steps list; dashed lines are unnumbered related flows. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows which Microsoft control enforces each governance decision and where its evidence returns.

**Description**: In the governance bodies box, the AI council directs the Copilot center of excellence and business-unit governance escalates to it. In the Microsoft 365 admin center, the center of excellence publishes through the Microsoft Agent 365 agent registry and Agents > Tools, and configures Copilot settings and Cost management. In Microsoft Entra ID, it assigns roles and groups; Entra ID Governance access reviews feed the governance records. Microsoft Purview evidence also flows into the evidence pack and decision log, which returns to the AI council for the quarterly review.

**Sources**: [S-002], [S-003], [S-004], [S-006], [S-073], [S-082], [S-084], [S-100], [S-202], [S-559].

## Security, governance, and measurement implications

Control configuration: [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md). Cost decisions and cost roles: [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md). Governance KPIs GOV-L and GOV-O: [Measurement](../09-measurement-kpis/kpi-catalog.md). Stage gate evidence: [Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md).

## Known limitations and status

- Microsoft Agent 365 (verified 2026-11-16): the Microsoft Graph API, network protection, and most Purview and Defender extensions are not available in GCC; FedRAMP High authorization is pending [S-081]. Commercial cloud is assumed.
- Copilot controls does not cover Copilot Cowork or Agent 365 by name (verified 2026-11-16) [S-085].
- Plugin, MCP server, and Cowork governance features change often; revalidate before each design authority review [S-084], [S-083].
- Risk tiers, bodies, forums, and defaults are North Star designs, not Microsoft guidance.

## Deferred detail

- Deferred: certification evidence templates per tier (deepen in 04-governance-operating-model)

## Related sections

- [Target architecture](../02-target-architecture/index.md)
- [Operating model](./operating-model.md)
- [Risk tiers](./risk-tiers.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Extensibility](../06-extensibility/index.md)
- [Exception template](../12-appendix/exception-template.md)

## References

- [S-085] Copilot controls overview: https://learn.microsoft.com/en-us/copilot/implement/copilot-controls-overview
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-081] Microsoft Agent 365 – Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-083] Manage agents in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-copilot-agents-integrated-apps
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-004] Microsoft Purview referential architecture diagrams (Microsoft Community Hub): https://techcommunity.microsoft.com/blog/microsoft-purview-blog/microsoft-purview-referential-architecture-diagrams/4510925
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
