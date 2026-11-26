---
title: Solution architecture
section: 02-target-architecture
status: foundation
audience: [enterprise architect, platform owner, security and compliance reviewer, cost owner]
last-reviewed: 2026-11-26
diagram-style: reference
length-justification: The products by boundary, the license baseline, tenancy, and the quality attributes stay together so one page answers which products run where, under which licenses, and with what service quality.
---

# Solution architecture

## Summary

This page names the Microsoft products and services that realize the target architecture, where they run, and under which licenses. Products are grouped by four boundaries: the Microsoft 365 service, the tenant, the organization's Azure subscription, and user devices. The license baseline is Microsoft 365 E5 plus Microsoft 365 Copilot, with Microsoft Agent 365, stand-alone or in Microsoft 365 E7, for the premium agent controls the Agentic enterprise stage needs; Copilot Credits cover metered use. One production tenant, with Microsoft 365 Multi-Geo or the EU Data Boundary, holds the platform. A quality attributes table states what Microsoft provides for availability, service health, limits, resilience, and scale, and what the organization designs for. Prices and configuration stay in sections 03 to 11.

## Purpose and audience

The enterprise architect uses this page to choose products and check tenancy and residency. The platform owner sees where each product is configured, the security and compliance reviewer checks residency and service quality, and the cost owner sees which plans the architecture needs. License planning and prices are in [section 03](../03-licensing-and-cost/index.md).

## Key considerations

### Solution architecture: products by boundary

| Boundary | Microsoft products and services | License (03) |
|---|---|---|
| Microsoft 365 service boundary | Microsoft 365 Copilot and Copilot Chat [S-020]; Copilot Cowork [S-021]; Microsoft Graph and the semantic index [S-022]; Work IQ [S-043]; Copilot connectors [S-163] | Copilot Chat with eligible Microsoft 365 plans; Microsoft 365 Copilot; Copilot Credits for Cowork and metered agents |
| Tenant | Microsoft 365 admin center: Copilot settings, spending policies, release preferences [S-486], [S-063]; Microsoft Entra ID and Conditional Access [S-108]; Microsoft Purview [S-041]; Microsoft Defender XDR [S-249]; Microsoft Agent 365 [S-081] | Microsoft 365 E5; Microsoft Agent 365 or Microsoft 365 E7 for premium agent controls |
| The organization's Azure subscription | Azure API Management [S-350]; hosting, the organization's choice [S-355]; Microsoft Foundry and Azure Bot Service [S-516], [S-262]; Azure Key Vault [S-358]; Azure Monitor and Application Insights [S-369]; Azure Cost Management [S-076] | Azure consumption; pay-as-you-go billing for agents in Copilot Chat [S-066] |
| User devices | Microsoft Copilot app [S-110]; Microsoft 365 apps; Microsoft Edge for Business [S-543]; Microsoft Intune [S-542]; Microsoft Entra Internet Access [S-387] | Microsoft 365 E5 for Intune; a Microsoft Entra Internet Access license |

### Solution architecture: license baseline

- **Baseline**: Microsoft 365 E5 plus Microsoft 365 Copilot for licensed users [S-069]; Copilot Chat for other users with eligible plans [S-020].
- **Premium agent controls**: Microsoft Agent 365, stand-alone or in Microsoft 365 E7, for controls such as Defender real-time protection for agents and premium agent insights, which the Agentic enterprise stage needs [S-081], [S-227]. Tenant-wide tool control is included with Microsoft 365 plans.
- **Metered use**: Copilot Credits, prepaid or pay-as-you-go on an Azure subscription, for Cowork and metered agents [S-062], [S-066].
- **Fallbacks and prices**: E3 fallbacks are in the section 05 [control baseline](../05-security-compliance-responsible-ai/control-baseline.md); plans and bundles are in [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md). No prices appear here.

### Solution architecture: tenancy and residency

- One production tenant holds the platform; testing uses scoped test audiences in it ([tenant and environments](../08-integration-workflows/tenant-and-environments.md)).
- Multinational organizations use Microsoft 365 Multi-Geo [S-318], except where they rely on the EU Data Boundary, because Multi-Geo customers aren't in its scope (DR-086).
- Copilot and Copilot Chat keep the Microsoft 365 data residency commitments; Cowork stores prompts and responses at rest in-country only for 15 listed geographies, and Cowork files and skills follow SharePoint and OneDrive residency [S-105]. Within the EU Data Boundary, Cowork supports only GPT models [S-317]. Detail: [compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md).

### Solution architecture: quality attributes

No new targets are set here; each attribute links the section that holds the detail.

| Attribute | What Microsoft provides (source, status) | What the organization designs for | Detail |
|---|---|---|---|
| Availability | A financially backed SLA covers Microsoft 365 Copilot prompts in Copilot Chat in the Microsoft 365 Copilot app on Microsoft-hosted models. Copilot Cowork, Microsoft Agent 365, unlicensed Copilot Chat, Copilot connectors, Work IQ, and the Copilot APIs have no SLA entry, and preview features are excluded (verified 2026-11-26) [S-534] | Service levels by tier for its own integration components | [Integration operations](../08-integration-workflows/integration-operations.md) |
| Service health and continuity | Incidents and post-incident reports in Service health, planned maintenance in Message center [S-535]; generic Microsoft 365 resilience [S-536]; Copilot can call other regions under high load [S-022]. Copilot-specific recovery objectives: not documented by Microsoft (verified 2026-11-26) | Incident triage and containment; service health routed to the ITSM tool | [Incident response](../05-security-compliance-responsible-ai/incident-response.md); [ITSM integration](../08-integration-workflows/itsm-integration.md) |
| Service limits and throttling | Declarative agent instructions up to 8,000 characters [S-139]; plugin output truncated at an undisclosed token window [S-537]; Cowork messages up to 250,000 characters, 50 custom skills, and 25 scheduled prompts per user [S-538]; Retrieval API 200 requests per user per hour [S-340]; connector quotas without numbers [S-540]. Cowork concurrency and run time, Chat API throttling, MCP timeouts in declarative agents, and the connector index quota: not documented by Microsoft (verified 2026-11-26) | Extensions and integrations within the limits; Cowork credit limits are enforced asynchronously | [Build standard](../06-extensibility/build-standard.md); [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md) |
| Resilience of organization-hosted parts | Remote MCP servers for Cowork use HTTPS with TLS 1.2 or later [S-125]; Azure services document their own reliability [S-364] | Hosting platform, gateway, tier service levels, business-critical classification | [Hosting architecture](../08-integration-workflows/hosting-architecture.md); [Integration operations](../08-integration-workflows/integration-operations.md) |
| Scale | Up to 50 Agent 365 tags per organization [S-087]; agent identity quotas in Microsoft Entra [S-551]. Maximum numbers of spending policies and registry agents: not documented by Microsoft (verified 2026-11-26) | Adoption waves, business-unit federation, and Copilot Credit capacity | [Adoption strategy](../07-adoption-change/adoption-strategy.md); [Federation](../10-roadmap-maturity/federation.md); [Credit budgeting and forecasting](../03-licensing-and-cost/credit-budgeting-and-forecasting.md) |

### Solution architecture: product naming

Learn now names the product "Microsoft Copilot" (formerly Microsoft 365 Copilot) and "Microsoft Copilot Chat", and the unified app on Windows is "Microsoft Copilot" [S-020], [S-541]; the SLA still says "Microsoft 365 Copilot app" [S-534]. This North Star keeps the glossary names (DR-025, DR-028; verified 2026-11-26).

## Recommendations

1. License from the baseline, and add Microsoft Agent 365 or Microsoft 365 E7 only for the stages and users that need premium agent controls.
2. Keep one production tenant, and record the choice between Multi-Geo and the EU Data Boundary as a decision.
3. Set service levels for the organization's own integration components by tier, because Microsoft's SLA covers only Microsoft 365 Copilot.
4. Design extensions within the documented limits, and test where Microsoft documents none.
5. Plan Copilot Credit capacity with the section 03 forecast before each wave.

## Diagrams

### D-02-07 – Solution layers

**Tier**: generic

```mermaid
flowchart LR
  DEV["User devices and client surfaces"]
  subgraph SVC["Microsoft 365 service boundary"]
    EXP["Experiences: Copilot, Copilot Chat, Cowork"]
    GR["Microsoft Graph and Work IQ"]
  end
  MCS["Microsoft-connected services<br/>AI model providers, web search, Cowork browsing"]
  subgraph TEN["Tenant"]
    CFG["Copilot settings, policies, and registry"]
  end
  subgraph AZ["Organization's Azure subscription"]
    GW["Central API gateway"]
    CIC["Custom integration components and custom-engine agents"]
  end
  EXT["External and vendor-hosted systems"]
  DEV --> EXP
  EXP --> GR
  EXP -.->|"where enabled"| MCS
  CFG -.->|"configures"| EXP
  EXP --> GW
  GW --> CIC
  CIC --> EXT
  EXP -->|"connectors and MCP"| EXT
```

**Legend**: Boxes are the Microsoft 365 service boundary, the tenant, and the organization's Azure subscription; rectangles are layers of products; solid arrows are requests and data; dashed arrows are configuration and optional processing.

**Caption**: Supports deciding where a part of the platform runs and which boundary its data crosses.

**Description**: User devices and client surfaces reach the experiences in the Microsoft 365 service boundary, which ground through Microsoft Graph and Work IQ. Where enabled, Microsoft-connected services beside the service boundary process prompts. The tenant's Copilot settings, policies, and registry configure the experiences. Requests to organization-built integrations pass the central API gateway to custom integration components and custom-engine agents in the organization's Azure subscription, which reach external systems; connectors and MCP servers also reach external and vendor-hosted systems.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-086, DR-087, DR-133); no product facts.

### D-02-08 – Solution architecture

**Tier**: product-specific

![Diagram of the solution architecture: on managed devices with Microsoft Intune, users sign in through Microsoft Entra ID and reach Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork, which ground through Microsoft Graph, Microsoft 365 content, and Work IQ; admins set Copilot settings, spending policies, and release preferences in the Microsoft 365 admin center; Microsoft Purview and Microsoft Defender XDR protect and audit; Microsoft Agent 365 governs agents and tools; custom integration components and custom-engine agents run in the organization's Azure subscription behind Azure API Management, with Microsoft Foundry, Azure Bot Service, and Azure Monitor; integrations reach SaaS, vendor MCP servers, and on-premises systems.](./diagrams/solution-architecture.drawio.svg)

**Steps**:

1. Users sign in on managed devices through Microsoft Entra ID.
2. Microsoft 365 Copilot and Copilot Cowork ground through Microsoft Graph and Work IQ.
3. Admins set Copilot settings, spending policies, and release preferences in the admin center.
4. Microsoft Purview and Microsoft Defender protect and audit the data and interactions.
5. Microsoft Agent 365 governs agents and tools.
6. Custom integration components and custom-engine agents run in the organization's Azure subscription behind API Management.
7. Integrations reach SaaS, vendor, and on-premises systems.

**Legend**: Boundary boxes show user devices, the tenant, the Microsoft 365 service boundary, the organization's Azure subscription, and external systems; numbered markers match the Steps list; unnumbered arrows are access and further connections. Icons: Microsoft Entra ID [S-003]; Microsoft Agent 365 from the Power Platform set [S-073]; Microsoft Intune, Azure API Management, Function Apps for the hosting of custom integration components (the hosting technology is the organization's choice), Microsoft Foundry, Azure Bot Service, and Azure Monitor from the Azure set [S-005]; Microsoft 365 generic glyphs [S-002]: Phone Laptop for managed devices and client surfaces, Database for Microsoft 365 content, Building Cloud for SaaS and vendor MCP servers, and Building for on-premises systems. Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, Microsoft Graph, Work IQ, the Microsoft 365 admin center, Microsoft Purview, and Microsoft Defender XDR have no official icon and are labeled neutral shapes. Status: every building block is drawn alike; parts shown here that are preview, Frontier, beta, or rolling out: Managed devices (tenant restrictions v2 data plane preview, verified 2026-11-20); Identity and access (agent risk conditions preview, verified 2026-11-20); Copilot settings and release preferences (Frontier preview, unified release preferences rolling out, verified 2026-11-24); Data protection (DLP for prompts with sensitive information types preview, verified 2026-11-18); Threat protection and incident response (Defender detection of threats to AI agents preview, verified 2026-11-24); Agent and extension lifecycle and security (tool-level MCP control rolling out, verified 2026-11-19); Custom integration components (some MCP hosting options preview, verified 2026-11-20); Remote MCP servers (tool-level control rolling out, verified 2026-11-23). All statuses and dates are in the [catalog](./logical-architecture.md).

**Caption**: Shows which Microsoft products run in which boundary, to support product, tenancy, and hosting decisions.

**Description**: Users on managed devices with Microsoft Intune sign in through Microsoft Entra ID and reach Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork in the Microsoft 365 service boundary, which ground through Microsoft Graph, Microsoft 365 content, and Work IQ. In the tenant, admins set Copilot settings, spending policies, and release preferences in the Microsoft 365 admin center; Microsoft Purview and Microsoft Defender XDR protect and audit the data and interactions; Microsoft Agent 365 governs agents and tools. Custom integration components and custom-engine agents run in the organization's Azure subscription behind Azure API Management, with Microsoft Foundry, Azure Bot Service, and Azure Monitor. Integrations reach SaaS, vendor MCP servers, and on-premises systems.

**Sources**: [S-002], [S-003], [S-005], [S-073]; North Star design ([decision log](../12-appendix/decision-log.md), DR-133)

## Security, governance, and measurement implications

- The license baseline decides which controls exist: the E5 security baseline in section 05, and the premium agent controls that need Microsoft Agent 365 or Microsoft 365 E7.
- The choice between Multi-Geo and the EU Data Boundary needs the security and compliance reviewer's acceptance, recorded as a decision (DR-086).
- Processes that need guaranteed availability can't rely on a Microsoft SLA for Cowork, Agent 365, or the Copilot APIs; section 08 classifies business-critical integrations ([integration operations](../08-integration-workflows/integration-operations.md)).

## Known limitations and status

- Cowork is excluded from the SLA by inference only: the SLA doesn't define "consumptive features", and Cowork is billed in Copilot Credits (verified 2026-11-26) [S-534].
- Learn names the product "Microsoft Copilot" while the SLA says "Microsoft 365 Copilot app" (inconsistency, verified 2026-11-26) [S-020], [S-534].
- Cowork skill limits differ across Learn pages for different authoring paths (inconsistency, verified 2026-11-26) [S-538], [S-125].
- Government and sovereign clouds differ: OpenAI-operated models aren't available there (verified 2026-11-26) [S-549], and Frontier and Deferred release aren't available in government clouds (verified 2026-11-24) [S-224].

## Deferred detail

- Deferred: Government and sovereign cloud architecture variants (deepen in 12-appendix)
- Deferred: Organization-specific sizing and capacity plans (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Target architecture overview](./index.md)
- [Logical architecture](./logical-architecture.md)
- [Data, identity, and security flows](./data-identity-security-flows.md)
- [Integrations](./integrations.md)
- [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md)
- [Security control baseline](../05-security-compliance-responsible-ai/control-baseline.md)
- [Tenant and environments](../08-integration-workflows/tenant-and-environments.md)
- [Hosting architecture](../08-integration-workflows/hosting-architecture.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-022] Data, Privacy, and Security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-privacy
- [S-041] Data protection and auditing for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/architecture-data-protection-auditing
- [S-043] Work IQ overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/
- [S-062] Usage-Based Billing and Cost Management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-066] Microsoft Copilot pay-as-you-go overview: https://learn.microsoft.com/en-us/copilot/plan/pay-as-you-go-overview
- [S-069] Compare Copilot in E3, E5, and E7: https://learn.microsoft.com/en-us/copilot/plan/compare-copilot-e3-e5-e7
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-076] Create and manage budgets (Azure Cost Management): https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-acm-create-budgets
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-105] Data Residency for Microsoft 365 Copilot and Copilot Chat: https://learn.microsoft.com/en-us/microsoft-365/enterprise/m365-dr-service-copilot
- [S-108] Microsoft Entra Conditional Access: Zero Trust policy engine: https://learn.microsoft.com/en-us/entra/identity/conditional-access/overview
- [S-110] Application card: Microsoft Copilot (for organizations): https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-application-card
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-139] Declarative agent schema 1.9 for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/declarative-agent-manifest-1.9
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-227] Real-time protection for AI agents: https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-real-time-protection
- [S-249] Incidents and alerts in the Microsoft Defender portal: https://learn.microsoft.com/en-us/defender-xdr/incidents-overview
- [S-262] What is the Microsoft 365 Agents SDK: https://learn.microsoft.com/en-us/microsoft-365/agents-sdk/agents-sdk-overview
- [S-317] Choose a model for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-models
- [S-318] Microsoft 365 Multi-Geo: Overview and requirements: https://learn.microsoft.com/en-us/microsoft-365/enterprise/microsoft-365-multi-geo
- [S-340] Microsoft 365 Copilot Retrieval API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/ai-services/retrieval/overview
- [S-350] Overview of MCP servers in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/mcp-server-overview
- [S-355] Choose an Azure service for your MCP server: https://learn.microsoft.com/en-us/azure/container-apps/mcp-choosing-azure-service
- [S-358] Authenticate to Azure Key Vault: https://learn.microsoft.com/en-us/azure/key-vault/general/authentication
- [S-364] Reliability in Azure API Management: https://learn.microsoft.com/en-us/azure/reliability/reliability-api-management
- [S-369] Monitor MCP server traffic in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-mcp-servers
- [S-387] What is Global Secure Access?: https://learn.microsoft.com/en-us/entra/global-secure-access/overview-what-is-global-secure-access
- [S-486] Configure Microsoft Copilot settings in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/copilot/implement/configure-copilot-admin-center
- [S-516] Foundry Models lifecycle and support policy: https://learn.microsoft.com/en-us/azure/foundry/openai/concepts/model-retirements
- [S-534] Service Level Agreement for Microsoft Online Services (WW): https://www.microsoft.com/licensing/docs/view/Service-Level-Agreements-SLA-for-Online-Services
- [S-535] Service health and continuity: https://learn.microsoft.com/en-us/office365/servicedescriptions/office-365-platform-service-description/service-health-and-continuity
- [S-536] Resiliency and continuity: https://learn.microsoft.com/en-us/compliance/assurance/assurance-resiliency-and-continuity
- [S-537] Declarative agent architecture: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/declarative-agent-architecture
- [S-538] Use Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/use-cowork
- [S-540] Manage Microsoft Graph connections: https://learn.microsoft.com/en-us/graph/connecting-external-content-manage-connections
- [S-541] Deploy the unified Microsoft Copilot application: https://learn.microsoft.com/en-us/windows/client-management/deploy-unified-copilot-app
- [S-542] Supported Microsoft Intune apps: https://learn.microsoft.com/en-us/intune/app-management/ref-protected-apps
- [S-543] Configuring Copilot features (Microsoft Edge management service): https://learn.microsoft.com/en-us/deployedge/microsoft-edge-management-service-copilot-features
- [S-549] OpenAI as a subprocessor in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/implement/openai-subprocessor
- [S-551] Service limits and restrictions (Microsoft Entra ID): https://learn.microsoft.com/en-us/entra/identity/users/directory-service-limits-restrictions
