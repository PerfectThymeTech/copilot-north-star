---
title: Hosting architecture
section: 08-integration-workflows
status: foundation
audience: [maker/developer, platform owner, enterprise architect]
last-reviewed: 2026-11-23
diagram-style: reference
length-justification: The five hosting defaults and the hosting design table must sit together so a developer can label every hosting choice in one pass.
---

# Hosting architecture

## Summary

Custom integration components (MCP servers, custom-engine agents, connector back ends, and automation workflows) run on infrastructure the organization chooses. Microsoft requires public HTTPS, TLS 1.2 or later, a supported transport, and, for Agents SDK agents, Azure Bot Service with token validation in the agent. This page is the home of five North Star defaults: the hosting model (a shared hosting platform behind a central API gateway), direct connection to vendor-hosted MCP servers, on-premises access, hosting region, and logging. A hosting design table separates Microsoft requirements from the organization's choices. Model selection is in section 11.

## Purpose and audience

Makers and developers produce hosting designs; platform owners run the shared hosting platform and approve business-unit hosting; enterprise architects check designs against the defaults. Service levels and the integration record are in [Integration operations](./integration-operations.md). Copilot Studio is out of scope.

## Key considerations

### Hosting architecture: Microsoft requirements

A remote MCP server needs public HTTPS with TLS 1.2 or later and a transport the target host supports [S-137]; Cowork connectors need Streamable HTTP and under 30 seconds per tool call [S-125]. A Microsoft 365 Agents SDK agent needs an Azure Bot Service resource with an app registration and a hosted messaging endpoint [S-343], and the agent validates the token on every request (signature, issuer, exact audience, expiry) [S-393]. Everything else, including every Azure service here, is the organization's choice.

### Hosting architecture: North Star defaults

- **Hosting model** (North Star default, adjustable): the default is a shared hosting platform operated by the platform team (central API gateway, shared monitoring and networking, components deployed through the section 06 [release pipeline](../06-extensibility/release-pipeline.md)). Business units may host their own custom integration components when they follow the reference architecture, publish them through the central API gateway, meet the [tier service levels](./integration-operations.md), and have an integration record. Custom-engine agents' messaging endpoints are also fronted by the central API gateway where the channel lets the organization set the endpoint (Azure Bot Service with the Microsoft 365 Agents SDK calls the gateway, which forwards to the agent) [S-343], while Foundry-published agents use Foundry's managed channel [S-344]; in both cases their calls to organizational systems and tools go through the gateway. Any other hosting needs a section 04 [exception](../04-governance-operating-model/approvals-and-exceptions.md).
- **Vendor-hosted direct connection** (North Star default, adjustable): vendor-hosted MCP servers are connected directly, not through the central API gateway, and are governed by the section 06 [vendor review](../06-extensibility/extension-threat-model.md), admin center tool approval [S-084], the Agent 365 tools registry [S-255], and Purview DLP [S-101].
- **On-premises access** (North Star default, adjustable): on-premises systems are never exposed directly to the internet; synced connectors use the Microsoft Graph connector agent [S-328]; live access goes through a custom integration component behind the central API gateway over private connectivity (site-to-site VPN or ExpressRoute) [S-362], [S-363].
- **Hosting region** (North Star default, adjustable): the same geography as the data the component processes (the tenant's primary data location or, for [Multi-Geo](./tenant-and-environments.md), the satellite geography of the users served); cross-geography or global services need a recorded section 04 exception with a section 05 [residency check](../05-security-compliance-responsible-ai/compliance-and-privacy.md).
- **Logging** (North Star default, adjustable): metadata only by default (operation, status, latency, correlation id, pseudonymous user id); content logging (prompts, tool inputs and outputs) only temporarily for troubleshooting, approved by the security and compliance reviewer, 30-day retention, automatic switch-off.

In front of an Azure Bot Service messaging endpoint, the gateway forwards the `Authorization` header unchanged, so the agent still validates the Azure Bot Service token itself [S-393]; this gateway placement is not documented by Microsoft (verified 2026-11-23).

### Hosting architecture: hosting design table

| Area | North Star default or option | Microsoft requirement or organization's choice | Source |
|---|---|---|---|
| Endpoint | Public HTTPS, TLS 1.2+, supported transport; Cowork: Streamable HTTP, under 30 seconds per call | Microsoft requirement | [S-137], [S-125] |
| Compute | Container Apps or App Service for custom servers; Functions for lightweight tools (MCP extension, Streamable HTTP; Premium avoids cold starts); App Service built-in MCP: preview (verified 2026-11-20) | Organization's choice | [S-355], [S-352], [S-353], [S-354] |
| Automation workflows | Custom integration components (for example ITSM automations on Azure Logic Apps): same hosting model, region, logging, managed identity, and integration record; Power Automate only for approval steps; service level per [automation identities](./itsm-integration.md) | Organization's choice | [S-357] |
| Custom-engine agents | Agents SDK with Azure Bot Service behind the gateway, or Foundry publishing (managed channel); Agent 365 SDK adds identity and observability, not hosting [S-345]; own models, no preview label (verified 2026-11-20); selection in [section 11](../11-continuous-evaluation/model-evaluation.md) | Bot Service and agent token validation: Microsoft requirement; the rest: organization's choice | [S-343], [S-344], [S-393], [S-263] |
| Central API gateway | API Management exposes a REST API as an MCP server or governs an existing one (MCP 2025-06-18 or later); classic and v2 tiers; Entra token validation inbound; credential manager outbound; policies per MCP server | Organization's choice | [S-348], [S-349], [S-350], [S-351] |
| Authentication | On-behalf-of for user access (user principals only); managed identities otherwise; preconfigured client ID (Entra ID has no Dynamic Client Registration); plugin authentication options | Client registration and plugin options: Microsoft requirement; design: organization's choice | [S-359], [S-357], [S-356], [S-138] |
| Secrets | Key Vault through a managed identity | Organization's choice | [S-358] |
| Private networking | Private endpoints; API Management v2 virtual network integration or classic injection. Optional: allow-list the static egress list (declarative agents, federated connectors) and Cowork ranges, not agent-to-agent callers; refresh on the seven-day notice; token validation stays mandatory | Organization's choice | [S-360], [S-361], [S-333], [S-312] |
| Resilience and scaling | Defaults in [Integration operations](./integration-operations.md). Zones: API Management Premium (classic), also multi-region, Premium v2 and Standard v2; Container Apps at creation, with a virtual network; Functions Flex Consumption and Premium. Geographies are residency boundaries; region pairs don't fail over automatically | Organization's choice | [S-364], [S-365], [S-366], [S-367], [S-368] |
| Monitoring and logging | API Management MCP telemetry to Application Insights excludes tool arguments and results unless payload logging is on | Organization's choice | [S-369] |
| Environments | [Tenant and environments](./tenant-and-environments.md); section 06 [release pipeline](../06-extensibility/release-pipeline.md) | Linked North Star defaults | – |
| Cost | Showback by component tags, central funding, or chargeback under the section 03 option; no default ([Usage tracking and showback](../03-licensing-and-cost/usage-tracking-and-showback.md)) | Organization's choice | [S-370] |

Licensing: custom-engine agent hosting is an extra cost [S-263]; Agent 365 observability needs Microsoft 365 E7 or Agent 365 [S-081] ([Licensing and cost](../03-licensing-and-cost/index.md)).

### Hosting architecture: edge cases

- A custom integration component serves several geographies: one instance per geography, or a section 04 exception with a section 05 residency check.
- Troubleshooting needs request content: the security and compliance reviewer approves temporary content logging (in API Management, payload logging for that MCP server [S-369]), kept 30 days and switched off automatically.

## Recommendations

1. Host custom integration components on the shared hosting platform and publish each through the central API gateway.
2. Write each hosting design with the table above, labeling every row.
3. Validate Entra tokens at the gateway; custom-engine agents still validate Azure Bot Service tokens; IP allow-listing is only defense in depth.
4. Use on-behalf-of for user access, managed identities otherwise, and Key Vault for remaining secrets.
5. Deploy zone-redundant in the data's geography; add a second region for High-tier and business-critical components.

## Diagrams

### D-08-15 – Hosting layers for custom integration components

**Tier**: generic

```mermaid
flowchart LR
    H["Client hosts: assistant, task agent, chat channel"] -->|"token"| G["Central API gateway: token check, policies, metadata logs"]
    G --> C["Compute: tool servers, agents, workflows"]
    C --> I["Secrets and workload identity"]
    C --> B["Cloud back ends over private endpoints"]
    C -->|"private connectivity"| P["On-premises systems"]
    H -.->|"direct, after vendor review"| V["Vendor-hosted tool server"]
```

**Legend**: Boxes are layers; solid arrows are governed calls through the gateway; the dashed arrow is a direct call that bypasses the gateway.

**Caption**: Supports placing every custom integration component behind one gateway and deciding which calls may bypass it.

**Description**: Client hosts (an AI assistant, a task agent, or a chat channel) call the central API gateway with a token. The gateway checks the token, applies policies, logs metadata, and forwards to compute that runs tool servers, agents, and workflows. Compute uses a secrets store and a workload identity, reaches cloud back ends over private endpoints, and reaches on-premises systems over private connectivity. Only vendor-hosted tool servers are called directly, after a vendor review.

**Sources**: [S-137], [S-343], [S-350], [S-360], [S-362]

### D-08-16 – Reference hosting architecture on Azure

**Tier**: product-specific

![Reference hosting architecture: inside the Microsoft 365 service boundary, Microsoft 365 Copilot and Copilot Cowork sign in with Microsoft Entra ID; Cowork calls Azure API Management as the central API gateway, and Microsoft 365 Copilot reaches a custom-engine agent through Azure Bot Service, which calls the gateway; the gateway forwards to Azure Container Apps (or Azure Functions), which uses a managed identity and Azure Key Vault, reaches Azure back ends through private endpoints and the on-premises line-of-business system over site-to-site VPN or ExpressRoute, logs metadata to Application Insights, and fails over to a dashed second region in the same geography; Cowork calls a vendor-hosted MCP server directly](./diagrams/hosting-architecture.drawio.svg)

**Steps**:

1. Copilot Cowork calls the central API gateway with a Microsoft Entra token; for a custom-engine agent, Microsoft 365 Copilot reaches Azure Bot Service, which calls the gateway, and the gateway forwards to the agent, which validates the Azure Bot Service token itself.
2. Azure API Management validates the token, applies policies, and forwards to Azure Container Apps (or to Azure Functions for lightweight tools, dashed).
3. The compute calls downstream APIs on behalf of the user and reads secrets from Azure Key Vault through a managed identity.
4. Through the virtual network, private endpoints reach Azure back ends, and site-to-site VPN or ExpressRoute reaches the on-premises line-of-business system.
5. The gateway logs metadata to Application Insights (Log Analytics workspace, dashed).
6. High-tier and business-critical components fail over to region B in the same geography.
7. Copilot Cowork calls a vendor-hosted MCP server directly, not through the gateway.

**Legend**: Boundary boxes are trust boundaries: the Microsoft 365 service boundary, the organization's Azure subscription with region A (solid) and region B (dashed, same geography), on-premises, and vendor services. Numbered markers match the Steps list; unnumbered dashed connectors are supporting flows, the dashed connector 6 is the standby failover path, and unnumbered solid connectors continue step 4. Official Microsoft Entra ID icon [S-003]. Official Azure icons [S-005] for Bot Services, API Management Services, Container Apps Environments, Function Apps, Managed Identities, Key Vaults, Private Endpoints, Application Insights, Log Analytics Workspaces, and ExpressRoute Circuits (standing for site-to-site VPN or ExpressRoute); all are the organization's choice except Azure Bot Service on the Agents SDK path. Microsoft 365 Copilot and Copilot Cowork have no official icon and use generic Microsoft 365 glyphs, as does the line-of-business system (Database glyph) [S-002]; the vendor-hosted MCP server has no official icon and is a labeled neutral shape.

**Caption**: Supports a hosting design that separates Microsoft requirements from the organization's choices and shows where the gateway, private connectivity, logging, and the second region sit.

**Description**: Microsoft 365 Copilot and Copilot Cowork sit inside the Microsoft 365 service boundary with Microsoft Entra ID. Cowork calls Azure API Management in region A of the organization's Azure subscription; for a custom-engine agent, Copilot reaches Azure Bot Service, which calls the gateway. The gateway validates the token and forwards to Azure Container Apps, with Azure Functions as the option for lightweight tools. The compute uses a managed identity for Azure Key Vault, reaches Azure back ends through private endpoints and the on-premises line-of-business system over site-to-site VPN or ExpressRoute, and the gateway logs metadata to Application Insights and Log Analytics. Region B in the same geography holds a second gateway and Container Apps for failover. Cowork calls a vendor-hosted MCP server directly.

**Sources**: [S-002], [S-003], [S-005], [S-125], [S-343], [S-350], [S-357], [S-358], [S-360], [S-362], [S-363], [S-364], [S-369], [S-393]

## Security, governance, and measurement implications

Hosting designs are evidence for the section 04 [tier review](../04-governance-operating-model/risk-tiers.md); controls come from [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md) and [Data protection](../05-security-compliance-responsible-ai/data-protection.md). Gateway metadata feeds the signals on [Integration operations](./integration-operations.md) and the KPIs in [Measurement and KPIs](../09-measurement-kpis/index.md).

## Known limitations and status

- API Management MCP pages carry no preview label but don't state general availability: not documented by Microsoft (verified 2026-11-20) [S-350].
- Preview (verified 2026-11-20): App Service built-in MCP [S-354]; Container Apps dynamic sessions MCP [S-353]; protected resource metadata [S-356]. Azure Functions hosting of servers built with the official MCP SDKs is also preview, on the Flex Consumption plan only (verified 2026-11-23) [S-401].
- Learn conflict (verified 2026-11-20): API keys aren't supported for declarative-agent MCP plugins [S-138] and are listed but not yet available in Cowork [S-125].
- Government and sovereign clouds are not assessed.

## Deferred detail

- Covered in [Model evaluation](../11-continuous-evaluation/model-evaluation.md).
- Deferred: Organization-specific Azure landing zone and quota configuration for custom-engine agents (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Integration and workflows overview](./index.md)
- [Integration patterns](./integration-patterns.md)
- [Tenant and environments](./tenant-and-environments.md)
- [Network runbook](./network-runbook.md)
- [Identity runbook](./identity-runbook.md)
- [Integration operations](./integration-operations.md)
- [ITSM integration](./itsm-integration.md)
- [Connectors and actions](../06-extensibility/connectors-and-actions.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-137] Configure Remote MCP Servers for Microsoft 365 Copilot Plugins: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/configure-plugin-mcp-servers
- [S-138] Configure authentication for MCP and API plugins in agents in Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-authentication
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-263] Custom Engine Agents for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-custom-engine-agent
- [S-312] Cowork network endpoints: https://learn.microsoft.com/en-us/copilot/cowork/cowork-network-endpoints
- [S-328] Microsoft Graph connector agent: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/connector-agent
- [S-333] Static IP addresses for MCP and federated connectors: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-network-requirements
- [S-343] Bring custom engine agents to Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/bring-agents-to-copilot
- [S-344] Publish agents to Microsoft Copilot and Teams: https://learn.microsoft.com/en-us/azure/foundry/agents/how-to/publish-copilot
- [S-345] Microsoft Agent 365 SDK: https://learn.microsoft.com/en-us/microsoft-agent-365/developer/agent-365-sdk
- [S-348] Expose REST API in API Management as an MCP server: https://learn.microsoft.com/en-us/azure/api-management/export-rest-mcp-server
- [S-349] Expose and govern an existing MCP server: https://learn.microsoft.com/en-us/azure/api-management/expose-existing-mcp-server
- [S-350] Overview of MCP servers in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/mcp-server-overview
- [S-351] Secure access to MCP servers in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/secure-mcp-servers
- [S-352] Model context protocol bindings for Azure Functions: https://learn.microsoft.com/en-us/azure/azure-functions/functions-bindings-mcp
- [S-353] Host MCP servers on Azure Container Apps: https://learn.microsoft.com/en-us/azure/container-apps/mcp-overview
- [S-354] Use App Service as a Model Context Protocol server: https://learn.microsoft.com/en-us/azure/app-service/scenario-ai-model-context-protocol-server
- [S-355] Choose an Azure service for your MCP server: https://learn.microsoft.com/en-us/azure/container-apps/mcp-choosing-azure-service
- [S-356] Configure MCP server authorization in App Service: https://learn.microsoft.com/en-us/azure/app-service/configure-authentication-mcp
- [S-357] Managed identities for Azure resources: https://learn.microsoft.com/en-us/entra/identity/managed-identities-azure-resources/overview
- [S-358] Authenticate to Azure Key Vault: https://learn.microsoft.com/en-us/azure/key-vault/general/authentication
- [S-359] Microsoft identity platform and OAuth 2.0 On-Behalf-Of flow: https://learn.microsoft.com/en-us/entra/identity-platform/v2-oauth2-on-behalf-of-flow
- [S-360] What is a private endpoint?: https://learn.microsoft.com/en-us/azure/private-link/private-endpoint-overview
- [S-361] Virtual network concepts for Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/virtual-network-concepts
- [S-362] About Azure VPN Gateway: https://learn.microsoft.com/en-us/azure/vpn-gateway/vpn-gateway-about-vpngateways
- [S-363] Azure ExpressRoute overview: https://learn.microsoft.com/en-us/azure/expressroute/expressroute-introduction
- [S-364] Reliability in Azure API Management: https://learn.microsoft.com/en-us/azure/reliability/reliability-api-management
- [S-365] Reliability in Azure Container Apps: https://learn.microsoft.com/en-us/azure/reliability/reliability-azure-container-apps
- [S-366] Reliability in Azure Functions: https://learn.microsoft.com/en-us/azure/reliability/reliability-functions
- [S-367] What are Azure regions?: https://learn.microsoft.com/en-us/azure/reliability/regions-overview
- [S-368] Azure region pairs and nonpaired regions: https://learn.microsoft.com/en-us/azure/reliability/regions-paired
- [S-369] Monitor MCP server traffic in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-mcp-servers
- [S-370] Use tags to organize your Azure resources: https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/tag-resources
- [S-393] Prepare an agent for production: https://learn.microsoft.com/en-us/microsoft-365/agents-sdk/production-ready-agent/production-ready-agent
- [S-401] Self-hosted remote MCP server on Azure Functions (public preview): https://learn.microsoft.com/en-us/azure/azure-functions/self-hosted-mcp-servers
