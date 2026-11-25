---
title: Integration and workflows
section: 08-integration-workflows
status: foundation
audience: [enterprise architect, platform owner, maker/developer, security and compliance reviewer, operations and support]
last-reviewed: 2026-11-23
diagram-style: reference
length-justification: The overview carries the reading path for ten pages, the six North Star integration principles, and the integration evidence for all five maturity stages, which readers need in one place before opening a subpage.
---

# Integration and workflows

## Summary

Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork reach business systems through Microsoft Graph and Work IQ, Copilot connectors, remote MCP servers, and custom integration components hosted on Azure. This section is the single home for choosing, designing, preparing, hosting, and operating those integrations, including the link to the IT service management (ITSM) tool. It routes questions to ten pages, states six integration principles, and explains how to produce the integration evidence that section 10 requires. Licensing, governance, security controls, and extension mechanics stay in sections 03 to 06. Copilot Studio is out of scope; the commercial cloud is assumed.

## Purpose and audience

For enterprise architects and platform owners who design integrations, makers and developers who build custom integration components, security and compliance reviewers who approve them, and operations and support teams who run them. Business owners start with the [worked examples](./worked-examples.md) and [workflow design](./workflow-design.md). An "integration" is anything recorded in the one integration inventory; a "custom integration component" is an MCP server, custom-engine agent, connector back end, or automation workflow that the organization or a business unit builds and hosts ([glossary](../12-appendix/glossary.md)).

## Key considerations

### Integration architecture at a glance

- **Patterns**: from built-in Microsoft 365 grounding to Microsoft 365 grounding in other apps and multi-agent hand-offs, with reference designs per system category.
- **Platform foundations**: tenant, residency, and test environments; network endpoints and proxies; identity and Conditional Access, each with a readiness checklist.
- **Workflows**: where Copilot and Cowork prepare work and where people and systems approve it.
- **Hosting**: a shared hosting platform behind the central API gateway, with private connectivity to on-premises systems.
- **Operations**: one inventory, service levels by risk tier, monitoring, and recovery.
- **ITSM**: requests, Message center intake, incidents, and containment in the organization's ITSM tool.
- **Examples**: end-to-end examples per persona and industry.

### Integration principles

Each principle is defined, with its adjustable default, on the linked home page:

1. **Reuse before build**: a built-in capability first, then a Microsoft-built connector, then a reviewed vendor option, and only then a custom integration component ([integration patterns](./integration-patterns.md)).
2. **Live over copy for sensitive data**: index only content whose permissions map from the source; otherwise fetch live with the user's identity ([integration patterns](./integration-patterns.md)).
3. **Delegated identity by default**: integrations act with the signed-in user's permissions, and app-only access is a higher-risk design that needs a tier review ([integration patterns](./integration-patterns.md); implementation in the [identity runbook](./identity-runbook.md)).
4. **"AI prepares, the system approves"**: consequential changes in a system of record go through that system's own approval controls ([workflow design](./workflow-design.md)).
5. **One inventory**: every integration has an integration record and a governance record ([integration operations](./integration-operations.md)).
6. **Shared hosting platform with the central API gateway**: custom integration components run on the shared platform or follow its reference architecture and are published through the gateway; vendor-hosted MCP servers connect directly ([hosting architecture](./hosting-architecture.md)).

### Integration reading path

| Question | Page |
|---|---|
| Which pattern fits a workflow, and when do we build our own? | [Integration patterns](./integration-patterns.md) |
| Which pattern connects our CRM, ERP, or document system? | [Reference designs](./reference-designs.md) |
| Do we need Multi-Geo, and where do we test integrations? | [Tenant and environments](./tenant-and-environments.md) |
| Which endpoints must the proxy allow? | [Network runbook](./network-runbook.md) |
| Which tenant restrictions and Conditional Access policies apply? | [Identity runbook](./identity-runbook.md) |
| Where do humans approve in a Cowork workflow? | [Workflow design](./workflow-design.md) |
| How do we host an MCP server? | [Hosting architecture](./hosting-architecture.md) |
| Who owns an integration, and which service level applies? | [Integration operations](./integration-operations.md) |
| How does a Message center post reach evaluation? | [ITSM integration](./itsm-integration.md) |
| What does an integration look like end to end for a persona? | [Worked examples](./worked-examples.md) |

For a new office, region, or business unit, complete the three readiness checklists in this order: 1. [tenant and environments](./tenant-and-environments.md), 2. [network runbook](./network-runbook.md), 3. [identity runbook](./identity-runbook.md).

### Integration evidence per maturity stage

Section 10 holds the gate criteria ([roadmap and maturity](../10-roadmap-maturity/stage-criteria.md)); this table explains how to produce each "Integration evidence" item.

| Stage | Evidence (section 10 clause) | How to produce it (section 08 page) | Owner |
|---|---|---|---|
| 1. Foundation | Network and identity runbooks verified; integration inventory started | Checklists in the [network runbook](./network-runbook.md) and [identity runbook](./identity-runbook.md); first records per [integration operations](./integration-operations.md) | Platform owner |
| 2. Controlled pilot | Pilot integrations recorded with owner, tier, and reference design | A design from [reference designs](./reference-designs.md); a record per [integration operations](./integration-operations.md) | Business owner of each integration |
| 3. Production | Tier service levels monitored, recovery tested, inventory complete | Monitoring and recovery tests per [integration operations](./integration-operations.md) and [hosting architecture](./hosting-architecture.md) | Operations and support |
| 4. Scale | Shared hosting platform and reference designs reused across units | Business-unit onboarding per [hosting architecture](./hosting-architecture.md); reused [reference designs](./reference-designs.md) | Platform owner |
| 5. Agentic enterprise | High-tier workflow designs current; containment playbooks tested | Current templates per [workflow design](./workflow-design.md); playbook tests per [ITSM integration](./itsm-integration.md) | Business owner; security and compliance reviewer |

## Recommendations

1. Start every integration from a named workflow and the reuse-before-build order.
2. Complete the three readiness checklists before the first pilot wave and again for each new region or business unit.
3. Record every integration in the one inventory before it goes live.
4. Design consequential steps so that Copilot and Cowork prepare the change and the system of record approves it.
5. Host custom integration components on the shared hosting platform behind the central API gateway; connect vendor-hosted MCP servers only after the section 06 vendor review.
6. Route requests, Message center posts, and incidents through the ITSM tool so that every decision is recorded.

## Diagrams

### D-08-01 – Integration architecture at a glance

**Tier**: generic

```mermaid
flowchart LR
    P["People and devices"] --> A["AI assistant and delegated agent"]
    A -->|"ground"| G["Enterprise data graph and intelligence layer"]
    S["Systems of record"] -->|"index or live fetch"| G
    A -->|"tool calls"| GW["Central API gateway"]
    GW --> H["Shared hosting platform"]
    H -->|"private connectivity"| S
    A -.->|"direct"| V["Vendor tool services"]
    A -->|"approval request"| P
    A -->|"record and audit"| R["Inventory and audit"]
    R -->|"operate"| T["Service management tool"]
```

**Legend**: Boxes are logical parts; solid arrows are calls or data flows with the relationship as label. The dashed arrow is a direct call to a vendor service that bypasses the gateway.

**Caption**: Supports deciding which path an integration takes: grounding, indexing or live fetch, tool calls through the gateway or directly to a vendor, and the records and operations around it.

**Description**: People use an AI assistant and a delegated agent. The assistant grounds answers in an enterprise data graph and intelligence layer, into which systems of record are indexed or from which they are fetched live. Tool calls to the organization's own services go through a central API gateway to a shared hosting platform, which reaches systems of record over private connectivity; calls to vendor tool services go directly. The agent asks people to approve actions. Agents, tools, and activity are recorded and audited, and the records feed a service management tool for operations.

**Sources**: facts only (see [S-020], [S-163], [S-164], [S-350])

### D-08-02 – Integration architecture

**Tier**: product-specific

![Diagram of seven boundaries: users and devices; the Microsoft 365 service boundary with Microsoft 365 Copilot and Copilot Chat, Copilot Cowork, Microsoft Graph and Work IQ, the Microsoft Agent 365 registry, Microsoft Purview, and Message center; Microsoft Entra ID; the organization's Azure subscription with the central API gateway in Azure API Management and the shared hosting platform on Azure Container Apps; vendor services with a vendor-hosted MCP server; on-premises with the Microsoft Graph connector agent and a system of record; and IT service management with the ITSM tool. Six numbered steps show grounding, connectors, MCP calls, approval, inventory and audit, and operations.](./diagrams/integration-architecture.drawio.svg)

**Steps**:

1. Microsoft 365 Copilot and Copilot Chat ground answers in Microsoft Graph and Work IQ with the user's permissions.
2. Copilot connectors bring business system content into Microsoft Graph; on-premises sources use the Microsoft Graph connector agent.
3. Copilot Cowork calls custom MCP servers through the central API gateway, which forwards to the shared hosting platform and, over private connectivity, to on-premises systems; vendor-hosted MCP servers are called directly (dashed line).
4. Cowork asks the user to approve actions before it acts.
5. Agents and tools are recorded in the Agent 365 registry, and activity is audited in Microsoft Purview; integration records link to both.
6. Message center posts, requests, and incidents flow into the ITSM tool for operations.

**Legend**: Boxes are boundaries; icons are products with names beneath. Numbered markers follow the steps; dashed lines are supporting flows (sign-in, forwarding, private connectivity, connector agent access, and the direct vendor call). Icons: Azure API Management and Azure Container Apps from the Azure set [S-005], Microsoft Entra ID from the Entra set [S-003], and Microsoft Agent 365 from the Power Platform set [S-073]. Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, Microsoft Graph and Work IQ, Microsoft Purview, Message center, the connector agent, the on-premises system, and the ITSM tool have no official icon in these sets and use generic Microsoft 365 glyphs [S-002]; the vendor-hosted MCP server is a labeled neutral shape.

**Caption**: Supports placing each integration in the right boundary and path, and shows the records and operations that surround it.

**Description**: People sign in with Microsoft Entra ID and use Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork in the Microsoft 365 service boundary. Copilot grounds answers in Microsoft Graph and Work IQ (step 1). Copilot connectors index content into Microsoft Graph; on-premises content reaches it through the Microsoft Graph connector agent (step 2). Cowork calls custom MCP servers through the central API gateway in the organization's Azure subscription, which forwards to the shared hosting platform and over private connectivity to an on-premises system of record; vendor-hosted MCP servers are called directly (step 3). Cowork asks the user to approve actions (step 4). The Agent 365 registry records agents and tools, and Microsoft Purview audits activity (step 5). Message center posts reach the ITSM tool, where requests and incidents are also handled (step 6).

**Sources**: [S-020], [S-021], [S-043], [S-163], [S-328], [S-350], [S-082], [S-371], [S-002], [S-003], [S-005], [S-073]

## Security, governance, and measurement implications

- Every integration follows the section 04 risk tiers and lifecycle ([risk tiers](../04-governance-operating-model/risk-tiers.md)); section 08 adds the integration record, service levels, and hosting rules.
- Connectors widen what Copilot can reach; finish oversharing remediation before broad connector rollout [S-166].
- Controls stay in section 05 ([identity and access](../05-security-compliance-responsible-ai/identity-and-access.md), [data protection](../05-security-compliance-responsible-ai/data-protection.md), [incident response](../05-security-compliance-responsible-ai/incident-response.md)); the runbooks here implement them for network, identity, and containment.
- Extension types, build, release, and the governance catalog stay in section 06 ([publishing and catalog](../06-extensibility/publishing-and-catalog.md)).
- Integration reliability and cost extend REL-L, REL-O, and COS-O in [Measurement and KPIs](../09-measurement-kpis/kpi-catalog.md); prices and billing are in [Licensing and cost](../03-licensing-and-cost/index.md).

## Known limitations and status

- Preview or beta (verified 2026-11-20): Copilot Retrieval API pay-as-you-go billing for unlicensed users [S-341]; tenant restrictions v2 data-plane protection [S-319]; App Service built-in MCP and Container Apps dynamic-sessions MCP [S-354], [S-353]; the Message center Planner connector [S-373]; and the Microsoft Graph beta APIs for agent identity, package block, and cost management, which Microsoft doesn't support in production use [S-375], [S-378], [S-380].
- Inconsistent on Learn (verified 2026-11-20): the connectors overview still describes federated connectors as read-only, while the federated connectors page documents write tools [S-163], [S-164]; API Management MCP pages carry no preview label but don't state general availability [S-350]. The pages that use these facts state the conflicts.
- Generally available (verified 2026-11-20): the Work IQ API, delegated access only, and the Copilot Retrieval API [S-334], [S-338], [S-340].
- Government and sovereign clouds: availability of Cowork, the Work IQ API, federated connectors, and API Management MCP support isn't assessed here; check each service before use [S-020].

## Deferred detail

- Per-system integration reference designs and connector selection: [Reference designs](./reference-designs.md) and [Integration patterns](./integration-patterns.md)
- Network, proxy, and identity configuration runbooks: [Network runbook](./network-runbook.md) and [Identity runbook](./identity-runbook.md)
- Plugin, skill, and connector build and publish mechanics are covered in [Build standard](../06-extensibility/build-standard.md) and [Release pipeline](../06-extensibility/release-pipeline.md).
- Integration KPI dashboards: [Reporting views](../09-measurement-kpis/reporting-views.md).
- Integration rollout sequencing: [Federation](../10-roadmap-maturity/federation.md).
- Covered in [Change intake](../11-continuous-evaluation/change-intake.md).
- Deferred: Government and sovereign cloud availability of integration capabilities (deepen in 12-appendix)

## Related sections

- [Target architecture](../02-target-architecture/index.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Governance and operating model](../04-governance-operating-model/index.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Extensibility](../06-extensibility/index.md)
- [Adoption and change management](../07-adoption-change/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)
- [Continuous evaluation and improvement](../11-continuous-evaluation/index.md)

## References

- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-350] Overview of MCP servers in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/mcp-server-overview
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-043] Work IQ overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/
- [S-328] Microsoft Graph connector agent: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/connector-agent
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-371] List serviceAnnouncement messages: https://learn.microsoft.com/en-us/graph/api/serviceannouncement-list-messages?view=graph-rest-1.0
- [S-166] Secure & Governed Data Foundation for Microsoft Copilot - Foundational Deployment Guidance: https://learn.microsoft.com/en-us/copilot/plan/secure-govern-copilot-foundational-deployment-guidance
- [S-341] Microsoft 365 Copilot Retrieval API pay-as-you-go consumption (preview): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/ai-services/retrieval/paygo-retrieval
- [S-319] Set up tenant restrictions v2: https://learn.microsoft.com/en-us/entra/external-id/tenant-restrictions-v2
- [S-354] Use App Service as a Model Context Protocol server: https://learn.microsoft.com/en-us/azure/app-service/scenario-ai-model-context-protocol-server
- [S-353] Host MCP servers on Azure Container Apps: https://learn.microsoft.com/en-us/azure/container-apps/mcp-overview
- [S-373] Track message center tasks in Planner: https://learn.microsoft.com/en-us/planner/track-message-center-tasks-planner
- [S-375] Update agentIdentity (beta): https://learn.microsoft.com/en-us/graph/api/agentidentity-update?view=graph-rest-beta
- [S-378] Package Management API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/package/overview
- [S-380] Copilot Cost Management API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/overview
- [S-334] Work IQ API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/api-overview
- [S-338] Work IQ general availability: https://www.microsoft.com/en-us/licensing/news/work-iq-general-availability
- [S-340] Microsoft 365 Copilot Retrieval API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/ai-services/retrieval/overview
