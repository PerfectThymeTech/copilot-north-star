---
title: Integration operations
section: 08-integration-workflows
status: foundation
audience: [platform owner, operations and support, business owner]
last-reviewed: 2026-11-23
diagram-style: reference
length-justification: The page is the single home of the inventory and service-level defaults and keeps the record, service levels, and signals together.
---

# Integration operations

## Summary

An integration stays safe and useful only while someone owns, watches, and recertifies it. This page is the single home of two North Star defaults: one inventory, with an integration record in the section 06 catalog for every integration, and service levels and resilience for custom integration components by risk tier, including the business-critical classification. It lists operating signals, including unexpected consumption cost, and explains how Microsoft Agent 365 and Microsoft Purview support integrations.

## Purpose and audience

For platform owners (inventory, shared hosting platform), operations and support (signals, recovery), and business owners (ownership, classification, recertification). Hosting: [Hosting architecture](./hosting-architecture.md); ITSM flows: [ITSM integration](./itsm-integration.md). Copilot Studio is out of scope.

## Key considerations

### Integration operations: one inventory

North Star default, adjustable: every integration (Microsoft-built connector, vendor-hosted MCP server or vendor connector, custom integration component, or reverse-direction consumer) gets an integration record, a governance record in the [section 06 catalog](../06-extensibility/publishing-and-catalog.md) (owner, risk tier, business-critical classification, service level, hosting model, recertification date), linked to its Agent 365 registry entry where one exists. Section 08 is the single home of this rule; the section 06 catalog page links here. The record moves through the section 04 lifecycle stages (Requested, Approved, Published, Monitored, Recertified, Retired or blocked) at the tier cadences in [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md).

| Field | Content | Source (registry or governance record) |
|---|---|---|
| Type | Microsoft-built connector; vendor-hosted MCP server or vendor connector; custom integration component (including automation workflows); reverse-direction consumer ([rule](./integration-patterns.md)) | Record |
| Owner | Business owner (use case); application owner (custom integration component) | Agent registry for agents [S-082]; record for Tools entries [S-255] |
| Risk tier | [Section 04 tier](../04-governance-operating-model/risk-tiers.md) | Record |
| Business-critical classification | Yes or no, from the business impact analysis | Record |
| Service level | Tier service level (custom integration components only) | Record |
| Hosting model | Shared hosting platform, business-unit hosted, vendor-hosted, or Microsoft-run ([hosting model](./hosting-architecture.md)) | Record |
| Recertification date | Tier cadence (section 04) | Record |
| Agent 365 registry link | Agent or Tools registry entry, where one exists | Registry |
| Vendor review | Date and outcome ([section 06](../06-extensibility/extension-threat-model.md)): vendor-hosted MCP servers, vendor connectors, non-Microsoft reverse-direction consumers | Record |
| Consented API permissions | Reverse-direction consumers (granted only after the record exists [S-337]); app-only automation identities | Record |
| Billing link | Copilot Credits, pay-as-you-go, or metered APIs ([section 03](../03-licensing-and-cost/usage-tracking-and-showback.md)) | Record |

### Integration operations: service levels and resilience

North Star default, adjustable, for custom integration components only; vendor-hosted and Microsoft-built options follow their contract or Microsoft's service terms:

| Tier | Availability | Recovery | Monitoring | Resilience |
|---|---|---|---|---|
| Low | Best effort | Best effort | Best effort | Zone redundancy |
| Medium | 99.5% monthly | Within 1 business day | Business hours | Zone redundancy |
| High | 99.9% monthly | Within 4 hours | Around the clock | Zone redundancy and a second region |

- Zone redundancy in one region is the default for every tier; High-tier components and components a business-critical process depends on also enable a second region in the same geography, covered by the recovery test.
- Business-critical follows the organization's existing business impact analysis or business continuity classification; the business owner records it in the integration record and the platform owner confirms it.
- Automation workflows follow the service level recorded in their integration record, per the [automation identities default](./itsm-integration.md).
- No North Star response-time target: components stay within documented host limits, for example under 30 seconds per Cowork MCP call [S-125].

### Integration operations: operating signals

| Signal | Source (status) | Owner | Threshold or trigger | Action |
|---|---|---|---|---|
| Gateway availability and error rate | API Management metrics and Azure Monitor alerts [S-395]; telemetry in Application Insights [S-369] (the organization's choice) | Operations and support | Below the recorded service level; errors above threshold | ITSM alert to the owner; recover within the tier target |
| HTTP 429 rate | Gateway logs; Copilot connectors API throttling [S-332] | Operations and support | Sustained throttling | Back-off retries ([workflow design](./workflow-design.md)); tune per-MCP-server rate limits [S-350] |
| Registry status | Agent and Tools registries [S-082], [S-255] | Platform owner | Blocked, ownerless, or differs from the record | Correct the record; section 04 ownerless process |
| Audit events | Purview audit [S-103], [S-381] | Security and compliance reviewer | Unexpected plugin use or admin block | Review; [incident response](../05-security-compliance-responsible-ai/incident-response.md) if misuse is suspected |
| Credit consumption | Copilot > Cost Management [S-065] | Cost owner | Section 03 budget alerts | [Credit budgeting](../03-licensing-and-cost/credit-budgeting-and-forecasting.md) |
| Unexpected consumption cost | Cost Management [S-065]; Azure costs by tag [S-370]; metered API bills | Cost owner | Growth beyond forecast (Copilot Credits, pay-as-you-go, metered APIs) | ITSM ticket to the cost owner |
| Change or recertification trigger | Record; [section 06 triggers](../06-extensibility/testing-and-operations.md) | Business owner | Trigger or due date | Recertify; retire or block |

The ITSM tool is the organization's choice. Edge case: when integration consumption costs grow unexpectedly, the cost owner follows the section 03 budgets and alerts ([Credit budgeting and forecasting](../03-licensing-and-cost/credit-budgeting-and-forecasting.md), [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)).

### Integration operations: Microsoft Agent 365 support

Microsoft Agent 365 is generally available for the commercial segment [S-024]. Registry inventory, basic governance, and tenant-wide tool control come with Microsoft 365 plans; observability and the Graph registry API need Microsoft 365 E7 or Agent 365 [S-081] ([plans](../03-licensing-and-cost/purchasing-and-bundles.md)).

- **Registry**: the Tools registry lists plugins, skills, MCP servers, and connectors [S-255]; the record links the entry.
- **Tool controls**: blocking an MCP server disables all its tools; per-tool allow or block is rolling out (verified 2026-11-20) [S-084].
- **Agent identities**: Microsoft Entra Agent ID gives agents their own identities; extending Entra security features to agents needs Agent 365 [S-116] ([Identity runbook](./identity-runbook.md)).
- **Activity visibility**: Activity metrics cover Agent Builder, SharePoint, and Agents Toolkit agents, not Cowork (verified 2026-11-20) [S-382].

### Integration operations: Microsoft Purview support

- **Audit**: CopilotInteraction records, including Cowork, carry the plugin used (`AISystemPlugin`) and accessed resources under Audit (Standard) [S-103]; admin agent events include BlockedAgent [S-381]; federated connector activity can be audited [S-164]. MCP-specific audit fields: not documented by Microsoft (verified 2026-11-20).
- **DLP and labels**: DLP for the Copilot and Cowork location covers prompts, labeled content, and web search [S-101]; DLP for plugin, MCP, or connector content: not documented by Microsoft (verified 2026-11-20).
- **AI data security posture**: DSPM inventories AI apps and agents, including Agent 365 [S-112]; Cowork isn't on the AI observability page [S-100].

Configuration and licenses stay in sections 04 to 06: [lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md), [data protection](../05-security-compliance-responsible-ai/data-protection.md), [control baseline](../05-security-compliance-responsible-ai/control-baseline.md), [publishing and catalog](../06-extensibility/publishing-and-catalog.md).

## Recommendations

1. Create the integration record before go-live and before admin consent for a reverse-direction consumer.
2. Record the business-critical classification before the hosting design is approved.
3. Set a threshold for every operating signal at go-live; route alerts through the ITSM tool.
4. Run the recovery test before go-live and at each recertification, including second-region failover where required.
5. Reconcile the inventory with the Agent 365 registries monthly.
6. Route unexpected consumption growth to the cost owner.

## Diagrams

### D-08-17 – Integration operating loop

**Tier**: generic

```mermaid
flowchart LR
  R["Integration record"] --> M["Monitor signals"]
  M -- "threshold crossed" --> A["Alert the owner"]
  A --> V["Recover within the tier target"]
  V --> M
  M -- "due date or trigger" --> C{"Recertify?"}
  C -- "pass" --> R
  C -- "fail, no owner, or no longer needed" --> X["Retire or block"]
```

**Legend**: Rectangles are operating activities; the diamond is the recertification decision; labeled arrows are the events that move an integration between them.

**Caption**: Supports deciding the next operating action for an integration: keep monitoring, recover, recertify, or retire or block.

**Description**: Each integration starts with an integration record and is then monitored. When a signal crosses its threshold, the owner is alerted and recovers the component within the tier target, and monitoring continues. At the recertification date or on a trigger, the owner recertifies: a pass updates the record; a failure, a missing owner, or no further need leads to retirement or a block.

**Sources**: North Star design; registry block and delete actions [S-084], [S-086]

### D-08-18 – Integration operations in Microsoft 365 and Azure

**Tier**: product-specific

![Diagram of integration operations: the owners create the integration record in the section 06 catalog and links it to the Microsoft Agent 365 agent and tools registries in the Microsoft 365 admin center; Azure API Management sends gateway telemetry to Application Insights, and Azure Monitor alerts open a ticket in the ITSM tool that reaches the owners; Microsoft Purview audit evidence is linked to the record; at the tier cadence the owners recertify and update the record, and block or retire the integration through the registry.](./diagrams/integration-operations.drawio.svg)

**Steps**:

1. The owners create the integration record in the section 06 catalog and link it to the Microsoft Agent 365 registry entry.
2. Azure API Management sends gateway telemetry to Application Insights, and Azure Monitor alerts when a signal crosses its threshold.
3. The alert reaches the owners as a ticket in the ITSM tool.
4. Microsoft Purview audit evidence is linked to the integration record.
5. At the tier cadence, the owners recertify and update the record.
6. The owners block or retire the integration through the registry.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; unnumbered connectors continue the preceding step. Official Azure icons [S-005] for Azure API Management, Application Insights, and Azure Monitor; the official Microsoft Agent 365 icon from the Power Platform set [S-073]; generic Microsoft 365 glyphs [S-002] for the integration record (Clipboard Task List) and the owners (People). The Microsoft 365 admin center, Microsoft Purview, and the ITSM tool have no official icon: the admin center is a labeled boundary box, and Purview audit and DLP and the ITSM ticket are labeled neutral shapes.

**Caption**: Shows which product supplies each record, signal, and control, from creating the integration record to blocking or retiring the integration.

**Description**: In the Microsoft 365 admin center, the integration record links to the Microsoft Agent 365 agent and tools registries. In the organization's Azure subscription, Azure API Management sends telemetry to Application Insights, and Azure Monitor alerts open a ticket in the ITSM tool, which reaches the owners (business owner, platform owner, operations and support). Microsoft Purview audit and DLP evidence is linked to the record. The owners recertify at the tier cadence by updating the record, and block or retire the integration through the registry.

**Sources**: [S-002], [S-005], [S-073], [S-084], [S-103], [S-255], [S-369], [S-395]

## Security, governance, and measurement implications

- Tiers: [Risk tiers](../04-governance-operating-model/risk-tiers.md). Containment of a misused integration: [ITSM integration](./itsm-integration.md), [Incident response](../05-security-compliance-responsible-ai/incident-response.md). Signal sources keep the metadata-only [logging default](./hosting-architecture.md).
- Service-level attainment, recovery tests, and metered consumption feed REL-L, REL-O, and COS-O ([Measurement and KPIs](../09-measurement-kpis/kpi-catalog.md)). Stage evidence: [Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md).

## Known limitations and status

All verified 2026-11-20.

- API Management MCP pages carry no preview label but don't state general availability [S-350].
- Not documented by Microsoft: host limits for MCP calls outside Cowork. Further gaps and rolling-out items are labeled under Agent 365 and Purview support.
- Some Agent 365 capabilities aren't available in GCC [S-081]; government and sovereign clouds are caveats.

## Deferred detail

- Integration service-level dashboards: [Reporting views](../09-measurement-kpis/reporting-views.md).
- Deferred: Organization-specific service level agreements and support contracts for custom integration components (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Integration and workflows overview](./index.md)
- [Hosting architecture](./hosting-architecture.md)
- [ITSM integration](./itsm-integration.md)
- [Workflow design](./workflow-design.md)
- [Publishing and catalog](../06-extensibility/publishing-and-catalog.md)
- [Testing and operations](../06-extensibility/testing-and-operations.md)
- [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-112] Learn about Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about
- [S-116] What is Microsoft Entra Agent ID?: https://learn.microsoft.com/en-us/entra/agent-id/what-is-microsoft-entra-agent-id
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-332] Copilot connectors API limits: https://learn.microsoft.com/en-us/graph/connecting-external-content-api-limits
- [S-337] Work IQ API permissions: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/permissions
- [S-350] Overview of MCP servers in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/mcp-server-overview
- [S-369] Monitor MCP server traffic in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-mcp-servers
- [S-370] Use tags to organize your Azure resources: https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/tag-resources
- [S-381] Audit log activities: https://learn.microsoft.com/en-us/purview/audit-log-activities
- [S-382] Agent details in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-details
- [S-395] Monitor Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-api-management
