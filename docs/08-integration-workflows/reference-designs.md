---
title: Reference designs
section: 08-integration-workflows
status: foundation
audience: [enterprise architect, platform owner, business owner]
last-reviewed: 2026-11-23
diagram-style: reference
---

# Reference designs

## Summary

Seven vendor-neutral reference designs show how Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork reach common system categories. Each applies the "reuse before build" preference order and names the pattern, connection option, identity, controls, tier, and owner. Vendor-hosted MCP servers connect directly after the vendor review; custom integration components sit behind the central API gateway; writes to systems of record follow "AI prepares, the system approves". On-premises systems use the Microsoft Graph connector agent for indexing and private connectivity for live access.

## Purpose and audience

Enterprise architects start from the matching row; platform owners check connection and hosting; business owners confirm owner and tier. Designs are category-level, resolving the per-system reference designs and connector selection catalog; vendor-specific configurations stay organization-specific. Copilot Studio is out of scope.

## Key considerations

### Reference designs by system category

Apply the [preference order](./integration-patterns.md), starting with the connectors gallery; licensing per pattern is on that page too. "Vendor-hosted" means connected directly after the section 06 [vendor review](../06-extensibility/extension-threat-model.md); "custom" means a custom integration component behind the central API gateway ([Hosting architecture](./hosting-architecture.md)). Writes follow ["AI prepares, the system approves"](./workflow-design.md). Controls: [control baseline](../05-security-compliance-responsible-ai/control-baseline.md); tiers: [risk tiers](../04-governance-operating-model/risk-tiers.md).

| System category | Pattern | Connection option | Identity | Controls (05) | Tier (04) | Owner |
|---|---|---|---|---|---|---|
| Customer relationship management | Federated connector; Cowork MCP server for updates | Vendor-hosted, direct | User, OAuth 2.0 | DLP, Conditional Access, audit | Medium; High for writes | Business owner; application owner |
| Enterprise resource planning | Remote MCP server or agent action; writes as drafts | Vendor-hosted, direct, if offered; else custom over private connectivity | User, delegated through the component | DLP, audit, system segregation of duties | High | Business owner; application owner |
| IT service management | Synced connector for knowledge; MCP server for tickets | Microsoft-built connector; vendor-hosted, direct | User | DLP, audit | Medium; High for ticket writes | Operations and support; application owner |
| Document and records management | Synced connector | Microsoft-built connector; connector agent for on-premises shares | Source permissions mapped | Labels, DLP, oversharing remediation | Medium; High for regulated records | Business owner; application owner |
| Human resources | Federated connector; changes as requests | Vendor-hosted, direct | User | Labels, DLP, Conditional Access | High | Business owner; application owner |
| Communications | In-app; synced connector for other channels | Built-in; Microsoft-built connector | User | DLP, retention, Conditional Access | Low; High if sending externally | Platform owner |
| Data and analytics platforms | Federated connector or MCP server, live | Vendor-hosted, direct; else custom | User, source row-level security | DLP, audit | Medium; High for regulated data | Business owner; application owner |

Section 04 tiers: third parties at least Medium; business-system writes and confidential or regulated data High.

### Reference design connector sources

The connectors gallery separates connectors built and supported by Microsoft from partner-built connectors, whose support models vary [S-329]. A Microsoft-built connector is option 2 of the preference order; a partner-built connector is a vendor connector (option 3), needing the vendor review and a support contact in its integration record ([one inventory](./integration-operations.md)). Classify by who builds and supports a connector, not by its gallery list.

For setup and validation, see the [connector configuration guide](../06-extensibility/connector-configuration-guide.md).

### Reference design for on-premises systems

On-premises systems are never exposed directly to the internet ([on-premises access](./hosting-architecture.md)).

- **Indexing**: synced connectors need the Microsoft Graph connector agent on a Windows host in the source network: outbound 443, up to three connections per agent, and no proxy authentication [S-328]. The [network runbook](./network-runbook.md) covers the proxy exception.
- **Live access**: a custom integration component behind the central API gateway reaches the system over site-to-site VPN or ExpressRoute ([Hosting architecture](./hosting-architecture.md)).

### Reference design edge cases and build rules

- A regulated business unit needing stricter rules follows the section 05 [regulated business unit pattern](../05-security-compliance-responsible-ai/control-baseline.md#control-baseline-for-regulated-business-units) and the section 04 [risk tiers](../04-governance-operating-model/risk-tiers.md).
- Extension type and build rules stay in [Extension types](../06-extensibility/extension-types.md) and [Connectors and actions](../06-extensibility/connectors-and-actions.md).

## Recommendations

1. Start from the matching row; record deviations in the integration record.
2. Check the gallery for a Microsoft-built connector first.
3. Connect a vendor-hosted MCP server only after its vendor review passes.
4. Design writes to systems of record as drafts or requests approved in that system.
5. Plan connector agent hosts and private connectivity before onboarding on-premises systems.

## Diagrams

### D-08-05 – System categories and connection options

**Tier**: generic

```mermaid
flowchart LR
  COM["Communications"] --> B["1 Built-in capability"]
  DOC["Document and records management"] --> M["2 Platform-provider connector"]
  ITSM["IT service management"] -- "knowledge" --> M
  ITSM -- "tickets" --> V["3 Vendor-hosted service after review, direct"]
  CRM["Customer relationship management"] --> V
  HR["Human resources"] --> V
  DA["Data and analytics platforms"] --> V
  ERP["Enterprise resource planning"] -- "if offered" --> V
  ERP -- "otherwise or on premises" --> C["4 Own build behind the gateway"]
  DA -. "no vendor service" .-> C
```

**Legend**: Left rectangles are system categories; right rectangles are connection options numbered in preference order. Solid arrows are the default option; the dashed arrow is a fallback; arrow labels name the condition.

**Caption**: Supports choosing the default connection option for a system category before detailed design.

**Description**: Communications uses the built-in capability. Document and records management, and IT service management knowledge, use a platform-provider connector. Customer relationship management, human resources, data and analytics platforms, and IT service management tickets use a vendor-hosted service after review, connected directly. Enterprise resource planning uses a vendor-hosted service if one is offered; otherwise, or when the system is on premises, it uses an own build behind the gateway. Data and analytics platforms fall back to an own build when no vendor service exists.

**Sources**: [S-163], [S-329]

### D-08-06 – Reference designs in Microsoft 365 and Azure

**Tier**: product-specific

![Diagram of reference designs: a Microsoft-built connector indexes a cloud document management system into the Microsoft Graph index, Copilot Cowork connects directly to a vendor's CRM MCP server, Microsoft 365 Copilot reaches an on-premises ERP system through Azure API Management, a custom integration component on Azure Container Apps with Azure Key Vault, and Azure VPN Gateway, the Microsoft Graph connector agent indexes an on-premises file share, and a write to the ERP is created as a draft that an ERP approver approves in the ERP.](./diagrams/reference-designs.drawio.svg)

**Steps**:

1. A Microsoft-built connector indexes the cloud document management system into the Microsoft Graph index, with permissions mapped from the source.
2. Copilot Cowork connects directly to the vendor's CRM MCP server after the vendor review (dashed: the server acts on the CRM).
3. Microsoft 365 Copilot reaches the on-premises ERP system through Azure API Management, the central API gateway, and a custom integration component on Azure Container Apps that reads secrets from Azure Key Vault and connects over site-to-site VPN through Azure VPN Gateway (dashed hops).
4. The Microsoft Graph connector agent on a Windows host indexes an on-premises file share over outbound 443 (dashed: it reads the share).
5. A write to the ERP is created as a draft, and an ERP approver approves it in the ERP.

**Legend**: Boundary boxes show trust scopes; numbered markers match the Steps list; dashed connectors are unnumbered supporting flows. Icons ([icon register](../12-appendix/icon-register.md)): Azure [S-005]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Shows the three connection options side by side and how on-premises systems are indexed and reached without direct internet exposure.

**Description**: The Microsoft 365 service boundary holds Microsoft 365 Copilot, Copilot Cowork, and the Microsoft Graph index. In the vendor SaaS box, a Microsoft-built connector indexes the document management system, and Cowork calls the vendor's CRM MCP server directly. In the organization's Azure subscription, Azure API Management fronts a custom integration component on Azure Container Apps, which uses Azure Key Vault and Azure VPN Gateway. On premises, the ERP system receives drafts that an ERP approver approves, and the connector agent indexes a file share.

**Sources**: [S-002], [S-005], [S-125], [S-328], [S-329], [S-350], [S-362], [S-558], [S-559]

## Security, governance, and measurement implications

- Each design starts the tier approval ([Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)); each resulting integration gets an integration record ([one inventory](./integration-operations.md)).
- Vendor-hosted options process data under vendor terms, checked in the vendor review.
- Integration usage feeds [Measurement and KPIs](../09-measurement-kpis/index.md).

## Known limitations and status

- Learn's Microsoft-built list includes other publishers, and some connectors are preview; check each at design time (verified 2026-11-20) [S-329], [S-163].
- Multi-Geo behavior of synced connectors is not documented by Microsoft (verified 2026-11-20); connector content is stored in the tenant's region [S-275].

## Deferred detail

- Deferred: Vendor-specific connector setup and MCP configurations (deepen in the organization's annex).
- Integration usage dashboards: [Reporting views](../09-measurement-kpis/reporting-views.md).

## Related sections

- [Integration and workflows overview](./index.md)
- [Integration patterns](./integration-patterns.md)
- [Workflow design](./workflow-design.md)
- [Hosting architecture](./hosting-architecture.md)
- [Worked examples](./worked-examples.md)
- [Connectors and actions](../06-extensibility/connectors-and-actions.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-275] Microsoft 365 Copilot connectors FAQ: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/frequently-asked-questions
- [S-328] Microsoft Graph connector agent: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/connector-agent
- [S-329] Copilot connectors gallery: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/connectors-gallery
- [S-350] Overview of MCP servers in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/mcp-server-overview
- [S-362] About Azure VPN Gateway: https://learn.microsoft.com/en-us/azure/vpn-gateway/vpn-gateway-about-vpngateways
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
