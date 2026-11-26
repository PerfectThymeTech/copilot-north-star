---
title: Integrations
section: 02-target-architecture
status: foundation
audience: [enterprise architect, platform owner, maker/developer, security and compliance reviewer]
last-reviewed: 2026-11-26
diagram-style: reference
length-justification: The 11 integration paths stay in one table with direction, boundary, component, and status, so an architect traces any integration from one page.
---

# Integrations

## Summary

This page shows every path by which the platform connects to organizational and external systems: 11 integration paths, each with its direction, the trust boundary it crosses, the component it belongs to, its status, and the page that holds its detail. Microsoft Graph and Work IQ ground answers inside the Microsoft 365 service boundary; Copilot connectors, remote MCP servers, API plugins, and custom integration components on Azure reach other systems; Microsoft Entra, the ITSM tool, Microsoft Agent 365, and the measurement data exports connect the platform's operations. Third-party systems are named by category. Concrete scenarios are traced in the section 08 worked examples, which this page links.

## Purpose and audience

The enterprise architect uses this page to see how a new capability reaches the systems it needs, and which boundaries it crosses. Makers and developers find the path that fits their extension, the platform owner sees what to operate, and the security and compliance reviewer sees where data leaves the Microsoft 365 service boundary. Integration patterns, designs, and operations are homed in [section 08](../08-integration-workflows/index.md); connection mechanics in [section 06](../06-extensibility/connectors-and-actions.md).

## Key considerations

![Illustration of the platform hub, governed by Microsoft Agent 365, reaching vendor-hosted services, business systems of record, and the organization's Azure subscription with Microsoft Foundry and Azure API Management.](./images/integrations-map.svg)

*Illustrative; the diagrams on this page are authoritative.*

### Integrations: integration paths

| Path | Direction | Boundary crossed | Component | Status (date) | Detail |
|---|---|---|---|---|---|
| Microsoft Graph and Work IQ grounding | Copilot and Cowork read content the user can access | None: within the Microsoft 365 service boundary | Data and action plane | GA (2026-11-23) [S-022], [S-338] | [Integration patterns](../08-integration-workflows/integration-patterns.md) |
| Synced Copilot connectors | External content indexed into the tenant | External to Microsoft 365 | Data and action plane | GA (2026-11-19) [S-163] | [Connectors and actions](../06-extensibility/connectors-and-actions.md) |
| Federated Copilot connectors | Live query of the external system with the user's identity | Microsoft 365 to external | Data and action plane | GA; read-only and write statements conflict (2026-11-19) [S-164] | [Connectors and actions](../06-extensibility/connectors-and-actions.md) |
| Vendor-hosted remote MCP servers | Copilot or Cowork calls the vendor's server | Microsoft 365 to an external vendor | Data and action plane | GA, after the vendor review (2026-11-23) [S-137], [S-125] | [Reference designs](../08-integration-workflows/reference-designs.md) |
| Organization-hosted MCP servers and custom integration components | Copilot or Cowork calls the organization's components, which reach systems of record | Microsoft 365 to the Azure subscription to external | Data and action plane | GA; some hosting options preview (2026-11-20) [S-350] | [Hosting architecture](../08-integration-workflows/hosting-architecture.md) |
| API plugins and actions in declarative agents | An agent calls an API | Microsoft 365 to the API host | Extensibility plane | GA (2026-11-19) [S-267] | [Connectors and actions](../06-extensibility/connectors-and-actions.md) |
| Custom-engine agents | Users work with an agent the organization hosts | Microsoft 365 and the Azure subscription, both ways | Extensibility plane | GA (2026-11-24) [S-516], [S-262] | [Hosting architecture](../08-integration-workflows/hosting-architecture.md) |
| ITSM tool | Message center and service health go to the ITSM tool; self-service requests come back | Microsoft 365 and the ITSM tool, both ways | Data and action plane | GA (2026-11-20) [S-372] | [ITSM integration](../08-integration-workflows/itsm-integration.md) |
| Identity integration | Sign-in, Conditional Access, and agent identities | User devices to the tenant | Control plane | GA (2026-11-18) [S-108], [S-116] | [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md) |
| Third-party agents in Microsoft Agent 365 | Agents on other platforms sync into the registry, read-only | External agent platforms to the tenant | Control plane | Sync GA; observability preview (2026-11-26) [S-443] | [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md) |
| Measurement data exports | Reports, Viva Insights, cost management, Purview audit, and business systems feed the measurement data store | Microsoft 365 and Azure to the organization's store | Observability | API beta; exports preview (2026-11-24) [S-435], [S-429] | [Measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md) |

### Integrations: choosing a path

Reuse comes before build: a Microsoft-built connector or a vetted vendor MCP server is preferred over a custom integration component behind the central API gateway; the full preference order is in [integration patterns](../08-integration-workflows/integration-patterns.md). Writes to systems of record follow "AI prepares, the system approves" ([workflow design](../08-integration-workflows/workflow-design.md)). Each integration gets an integration record before admin consent ([integration operations](../08-integration-workflows/integration-operations.md)).

### Integrations: third-party agents

Agents built on other platforms can be registered in Microsoft Agent 365 through connected platforms: sync is manual and read-only, and deletion reconciliation isn't guaranteed [S-443]. Connected platforms are included with the Microsoft cloud subscription, while third-party usage insights and Agent Map need Microsoft Agent 365 or Microsoft 365 E7 [S-081]. Their governance follows the section 04 [agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md), where third-party agents are never below Medium risk.

### Integrations: worked examples

Section 02 has no worked example of its own. Four concrete scenarios are traced through the integration patterns in the section 08 [worked examples](../08-integration-workflows/worked-examples.md): field service on a synced connector, compliance evidence through a federated connector, bid management with a vendor-hosted MCP server, and a customer briefing through a CRM connector and the Work IQ API. The [reference designs](../08-integration-workflows/reference-designs.md) give one design per system category.

## Recommendations

1. Pick the integration path from this table first, then design it with the section 08 pattern it links.
2. Prefer synced or federated connectors and vetted vendor MCP servers before building a custom integration component.
3. Route every organization-built integration through the central API gateway in the organization's Azure subscription.
4. Register third-party agents in Microsoft Agent 365 and treat them as Medium risk or higher.
5. Feed every new integration's usage and cost into the measurement data foundation from its first pilot.

## Diagrams

### D-02-09 – Integration paths

**Tier**: generic

```mermaid
flowchart LR
  subgraph SVC["Microsoft 365 service boundary"]
    EXP["Microsoft 365 Copilot and Copilot Cowork"]
    EXT["Extensibility plane: plugins, skills, agents"]
    GR["Microsoft Graph and Work IQ"]
    CON["Synced and federated Copilot connectors"]
    MC["Message center and service communications"]
  end
  REG["Agent 365 registry"]
  VND["Vendor-hosted MCP servers"]
  subgraph AZ["Organization's Azure subscription"]
    GW["Central API gateway"]
    CIC["Custom integration components and custom-engine agents"]
  end
  SOR["Systems of record"]
  ITSM["ITSM tool"]
  APL["Other agent platforms"]
  MDS["Measurement data store"]
  EXP --> GR
  EXT --> GR
  EXP --> CON
  CON <-->|"index or live query"| SOR
  EXP --> VND
  EXT --> VND
  EXP --> GW
  EXT --> GW
  GW --> CIC
  CIC -->|"AI prepares, the system approves"| SOR
  MC --> ITSM
  ITSM -->|"self-service requests"| MC
  APL -->|"read-only sync"| REG
  SVC -.->|"telemetry"| MDS
```

**Legend**: Boxes are the Microsoft 365 service boundary and the organization's Azure subscription; rectangles are parts of the platform or systems around it; solid arrows are integration paths; labeled arrows give the direction or rule; the dashed arrow is telemetry.

**Caption**: Supports choosing the integration path for a new capability and seeing which boundary it crosses.

**Description**: Microsoft 365 Copilot and Copilot Cowork, and the extensions in the Extensibility plane, ground through Microsoft Graph and Work IQ. Synced and federated Copilot connectors index or query systems of record. The experiences and extensions call vendor-hosted MCP servers, or the central API gateway in the organization's Azure subscription, which fronts the custom integration components and custom-engine agents; writes to systems of record follow "AI prepares, the system approves". Message center and service communications feed the ITSM tool, which returns self-service requests. Other agent platforms sync read-only into the Agent 365 registry, and the service boundary sends telemetry to the measurement data store.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-085, DR-087, DR-090); no product facts.

### D-02-10 – Integration landscape

**Tier**: product-specific

![Diagram of the integration landscape: Microsoft 365 Copilot and Copilot Cowork ground through Microsoft Graph and Work IQ; Copilot connectors index or query SaaS and vendor systems; Cowork calls vendor-hosted MCP servers; custom integration components and custom-engine agents run behind Azure API Management in the organization's Azure subscription, with Microsoft Foundry and Azure Bot Service, and write to on-premises systems of record; Message center and service health reach the ITSM tool; agents from other platforms sync into Microsoft Agent 365; usage, cost, and audit data flow into the measurement data store.](./diagrams/integrations.drawio.svg)

**Steps**:

1. Copilot and Cowork ground through Microsoft Graph and Work IQ.
2. Synced connectors index external content, and federated connectors query it live.
3. Cowork and agents call vendor-hosted MCP servers after the vendor review.
4. Custom integration components and custom-engine agents run behind the central API gateway in the organization's Azure subscription.
5. Writes to systems of record follow "AI prepares, the system approves".
6. Message center and service health reach the ITSM tool; self-service requests come back.
7. Agents from other platforms sync into the Agent 365 registry.
8. Usage, cost, and audit data flow into the measurement data store.

**Legend**: Boundary boxes show the Microsoft 365 service boundary, the tenant, the measurement store, the organization's Azure subscription, and external systems; numbered markers match the Steps list; unnumbered arrows are further connections. Icons: Microsoft Agent 365 from the Power Platform set [S-073]; Azure API Management, Function Apps for custom integration components (the hosting technology is the organization's choice), Microsoft Foundry, and Azure Bot Service from the Azure set [S-005]; Microsoft 365 generic glyphs [S-002]: Cloud Database for Copilot connectors, Building Cloud for SaaS and vendor-hosted MCP servers, Building for on-premises systems of record, Organization for other agent platforms, and Data Trending for the measurement data store. Microsoft 365 Copilot, Copilot Cowork, Microsoft Graph, Work IQ, Message center, and the ITSM tool (the organization's choice) are labeled neutral shapes. Status: every building block is drawn alike; parts shown here that are preview, Frontier, beta, or rolling out: Copilot connectors (some connectors preview, verified 2026-11-19); Remote MCP servers (tool-level control rolling out, verified 2026-11-23); Custom integration components (some MCP hosting options preview, verified 2026-11-20); Agent and extension lifecycle and security (tool-level MCP control rolling out, verified 2026-11-19); Agent 365 observability (third-party agent observability Frontier preview, verified 2026-11-26); Measurement data foundation (API beta, export preview, verified 2026-11-24). All statuses and dates are in the [catalog](./logical-architecture.md).

**Caption**: Shows which Microsoft products carry each integration path, to support integration design and vendor review decisions.

**Description**: In the Microsoft 365 service boundary, Microsoft 365 Copilot and Copilot Cowork ground through Microsoft Graph and Work IQ. Copilot connectors index or query SaaS and vendor systems. Cowork and agents call vendor-hosted MCP servers after the vendor review. In the organization's Azure subscription, custom integration components and custom-engine agents, with Microsoft Foundry and Azure Bot Service, run behind Azure API Management, and writes to on-premises systems of record follow "AI prepares, the system approves". In the tenant, Message center and service health reach the ITSM tool, which returns self-service requests, and agents from other platforms sync into Microsoft Agent 365. Usage, cost, and audit data flow into the measurement data store.

**Sources**: [S-002], [S-005], [S-073]; North Star design ([decision log](../12-appendix/decision-log.md), DR-085, DR-133)

## Security, governance, and measurement implications

- Every path that leaves the Microsoft 365 service boundary crosses a trust boundary with its own controls ([Data, identity, and security flows](./data-identity-security-flows.md)); vendor-hosted servers need the section 06 [vendor review](../06-extensibility/extension-threat-model.md).
- Organization-built integrations use the user's delegated identity or managed identities, and secrets stay in Azure Key Vault ([identity runbook](../08-integration-workflows/identity-runbook.md)).
- Each integration's usage, errors, and cost reach the measurement data foundation, and its service level follows its tier ([integration operations](../08-integration-workflows/integration-operations.md)).

## Known limitations and status

- Learn calls federated connectors read-only on the connectors overview, while the federated connectors page gives write tools a "Needs approval" default (inconsistency, verified 2026-11-19) [S-163], [S-164].
- Agent 365 connected platforms sync manually and read-only, and their observability collection is preview (verified 2026-11-26) [S-443].
- The Copilot Cost Management API is beta without production support (verified 2026-11-24) [S-435].
- MCP tool-level control is rolling out, and the Requests tab is preview (verified 2026-11-19) [S-084].

## Deferred detail

- Deferred: Integration decisions per system and connection settings (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Target architecture overview](./index.md)
- [Logical architecture](./logical-architecture.md)
- [Dependencies and maturity](./dependencies-and-maturity.md)
- [Integration patterns](../08-integration-workflows/integration-patterns.md)
- [Worked examples](../08-integration-workflows/worked-examples.md)
- [Integration operations](../08-integration-workflows/integration-operations.md)
- [Connectors and actions](../06-extensibility/connectors-and-actions.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-022] Data, Privacy, and Security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-privacy
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-108] Microsoft Entra Conditional Access: Zero Trust policy engine: https://learn.microsoft.com/en-us/entra/identity/conditional-access/overview
- [S-116] What is Microsoft Entra Agent ID?: https://learn.microsoft.com/en-us/entra/agent-id/what-is-microsoft-entra-agent-id
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-137] Configure Remote MCP Servers for Microsoft 365 Copilot Plugins: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/configure-plugin-mcp-servers
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-262] What is the Microsoft 365 Agents SDK: https://learn.microsoft.com/en-us/microsoft-365/agents-sdk/agents-sdk-overview
- [S-267] MCP and API plugins for declarative agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-plugins
- [S-338] Work IQ general availability: https://www.microsoft.com/en-us/licensing/news/work-iq-general-availability
- [S-350] Overview of MCP servers in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/mcp-server-overview
- [S-372] Working with service communications APIs in Microsoft Graph: https://learn.microsoft.com/en-us/graph/api/resources/service-communications-api-overview?view=graph-rest-1.0
- [S-429] Export AI cost metrics from the Consumption Dashboard: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/export-ai-cost-metrics
- [S-435] Copilot usage reports overview (Copilot Cost Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/usage-reports-overview
- [S-443] Connected platforms in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/connected-platforms
- [S-516] Foundry Models lifecycle and support policy: https://learn.microsoft.com/en-us/azure/foundry/openai/concepts/model-retirements
