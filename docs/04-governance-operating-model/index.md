---
title: Governance and operating model
section: 04-governance-operating-model
status: foundation
audience: [platform owner, security and compliance reviewer, business owner, AI council, program lead, enterprise architect]
last-reviewed: 2026-11-13
---

# Governance and operating model

## Summary

Governance for Microsoft 365 Copilot and Copilot Cowork works when decision rights are explicit and enforced by tooling. Use four policy layers, give each decision one accountable role, keep makers from approving their own work, and record every exception with an owner, rationale, and expiry. Microsoft Agent 365 is a required control-plane component for agent and skill inventory and lifecycle; baseline inventory comes with Microsoft 365 plans, advanced features need a separate license.

## Purpose and audience

This section defines who decides what, at which policy layer, and which products enforce it.

## Key considerations

### Policy layers and decision rights

| Layer | Decides | Decision owner |
|---|---|---|
| 1. Enterprise AI policy | Acceptable use, prohibited and high-impact scenarios, autonomy rules, risk tiers | AI council |
| 2. Platform policy | Licenses, Cowork spending, models, browser use, agent, plugin, and connector availability | platform owner |
| 3. Solution assurance | Owner, data classification, permissions, threat model, responsible AI, tests, cost, support | security and compliance reviewer, business owner |
| 4. Lifecycle governance | Inventory, certification, publishing, monitoring, recertification, retirement | platform owner |

### Responsibility allocation

**R** = does the work, **A** = accountable, **C** = consulted, **I** = informed.

| Activity | platform owner | security reviewer | business owner | maker | operations | champion | AI council | program lead | architect |
|---|---|---|---|---|---|---|---|---|---|
| Enterprise AI policy, risk tiers, and exceptions | **C** | **C** | **R** | **I** | **I** | **I** | **A**/**R** | **C** | **C** |
| Platform policy and reference architecture | **A**/**R** | **C** | **I** | **I** | **C** | **I** | **C** | **I** | **R** |
| Use-case value and funding request | **C** | **C** | **A**/**R** | **C** | **I** | **C** | **I** | **C** | **I** |
| Data, tool, and permission approval | **C** | **A**/**R** | **C** | **C** | **I** | **I** | **I** | **I** | **C** |
| Build and maintain | **C** | **C** | **A** | **R** | **C** | **I** | **I** | **I** | **C** |
| Evaluation, release evidence, and publishing | **A**/**R** | **R** | **C** | **R** | **C** | **C** | **I** | **I** | **C** |
| Monitoring, recertification, and retirement | **A** | **C** | **R** | **R** | **R** | **I** | **I** | **I** | **I** |
| Roadmap, adoption, and measurement | **C** | **I** | **C** | **I** | **C** | **R** | **I** | **A**/**R** | **C** |

Cost owner: accountable for budgets, spending policies, and license reclamation; finance partner: sets the funding approach ([details](../03-licensing-and-cost/spending-policy-patterns.md)).

### Separation of duties

Makers must not self-approve broad publication, sensitive connectors, production credentials, high-risk exceptions, or their own assurance evidence. Enforce this in the publishing workflow.

### Inventory and lifecycle

The agent registry in the Microsoft 365 admin center lists Microsoft, partner, organization-published, and creator-shared agents, with owners, usage, and ownerless and unmanaged agents [S-082]. Admins can enable, assign, block, or remove agents [S-083] and control plugin, skill, and MCP server availability by publisher and audience [S-084][S-006]. Record owner, purpose, data classification, permissions, and retention per production extension. Lifecycle: [Extensibility](../06-extensibility/index.md).

### Exceptions

Record every exception (owner, rationale, expiry) with the [exception template](../12-appendix/exception-template.md); close or renew it at expiry.

### Microsoft Agent 365 as a required control-plane component

Microsoft Agent 365 is the control plane for discovering, managing, governing, and securing agents, including third-party agents [S-081][S-024]. Status verified 2026-11-13:

- **Availability**: generally available, Commercial segment, per user [S-024].
- **Licensing**: stand-alone, or included with Microsoft 365 E7 [S-081]; one qualifying user license is needed, preferably Microsoft E5 [S-024].
- **In Microsoft 365 plans**: registry inventory, basic governance actions, rules-based lifecycle automation [S-081].
- **Needs Agent 365 or E7/G7**: policy templates, observability, tenant-wide tool control, and Entra, Purview, Defender, and Intune extensions [S-081].

## Recommendations

1. Adopt the four policy layers with a named owner each; the AI council owns layer 1 and approves risk tiers.
2. Assign one accountable role per activity.
3. Implement Microsoft Agent 365 as the inventory and lifecycle control point; start with the baseline registry and confirm your license first. *Cost: see [Licensing and cost](../03-licensing-and-cost/index.md).*
4. Require a named owner for every agent, skill, and plugin, and review ownerless and unmanaged entries monthly.
5. Route every deviation through the exception template with an expiry.
6. Tier controls by risk; personal experiments carry lighter assurance.

## Diagrams

### D-04-01 – Governance layers and decision flow

**Tier**: generic

```mermaid
flowchart TD
    L1["1 Enterprise AI policy"] --> L2["2 Platform policy"]
    L2 --> L3["3 Solution assurance"]
    L3 --> L4["4 Lifecycle governance"]
    L4 -->|"incidents and findings"| L1
    R["Change request"] --> D{"Within policy?"}
    D -- "Yes" --> L3
    D -- "No" --> E["Exception request: owner, rationale, expiry"]
    E --> C{"Council decision"}
    C -- "Approved" --> X["Time-boxed exception, review at expiry"]
    C -- "Rejected" --> J["Return to maker"]
    X --> L4
```

**Legend**: Rectangles are layers or steps, diamonds are decisions, and the loop from layer 4 to layer 1 is feedback.

**Caption**: Supports the decision on where each rule is set and how deviations are approved.

**Description**: Four policy layers cascade from enterprise AI policy to platform policy, solution assurance, and lifecycle governance, which feeds incidents back to layer 1. A change request is checked against policy. Within policy, it goes to solution assurance. Otherwise, an exception request with owner, rationale, and expiry goes to the council, which approves a time-boxed exception or returns it to the maker.

**Sources**: Facts only: [S-081], [S-083].

### D-04-02 – Control plane with Microsoft products

**Tier**: product-specific

![Diagram of the control plane: Microsoft 365 admin center, Microsoft Agent 365, Microsoft Entra, Microsoft Purview, and cost controls govern the extensibility plane, the Microsoft 365 Copilot experience, and the Copilot Cowork experience.](./diagrams/control-plane.drawio.svg)

**Legend**: The first lane is the control plane and the second is what it governs. Labeled arrows show the control exercised. Entra and cost icons are official; the cost icon is a visual cue for the spending policies set in the Microsoft 365 admin center. Generic Microsoft 365 glyphs are used where no official product icon exists; the label names the product, and Microsoft Purview has a neutral shape.

**Caption**: Shows which product enforces which governance decision, and that Agent 365 is the inventory and lifecycle point.

**Description**: The Microsoft 365 admin center sets availability for the extensibility plane. Microsoft Agent 365 provides its inventory and lifecycle management. Microsoft Entra governs access to the Microsoft 365 Copilot experience and the Copilot Cowork experience. Microsoft Purview applies labels and data loss prevention to Cowork. Cost controls set Cowork access and limits.

**Sources**: [S-002], [S-003], [S-004], [S-005], [S-006], [S-024], [S-081].

## Security, governance, and measurement implications

Identity and data controls: [Security](../05-security-compliance-responsible-ai/index.md). Spending policies and cost roles: [Licensing and cost](../03-licensing-and-cost/index.md). Governance KPIs: [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- Agent 365 (verified 2026-11-13): the Microsoft Graph API, network protection, and most Purview and Defender extensions are not available in GCC; FedRAMP High authorization is pending [S-081]. Commercial cloud is assumed.
- Plugin and MCP governance features evolve; revalidate before each design authority [S-084].

## Deferred detail

- Deferred: risk-tier definitions and certification criteria per tier (deepen in 06-extensibility)
- Deferred: AI council charter, meeting cadence, and escalation paths (deepen in 12-appendix)

## Related sections

- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Extensibility](../06-extensibility/index.md)
- [Exception template](../12-appendix/exception-template.md)

## References

- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-081] Microsoft Agent 365 – Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-083] Manage agents in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-copilot-agents-integrated-apps
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-004] Microsoft Purview referential architecture diagrams (icon gap): https://techcommunity.microsoft.com/blog/microsoft-purview-blog/microsoft-purview-referential-architecture-diagrams/4510925
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
