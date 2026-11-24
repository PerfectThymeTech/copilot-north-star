---
title: Worked examples
section: 08-integration-workflows
status: foundation
audience: [program lead, business owner, enterprise architect]
last-reviewed: 2026-11-23
diagram-style: reference
length-justification: Four examples with one decision table each must sit together so readers can compare them and adapt the closest one.
---

# Worked examples

## Summary

Four cross-industry examples apply the North Star end to end: manufacturing field service (facilities technician, Copilot Chat), financial services compliance evidence (compliance officer, Copilot Cowork), public sector or construction bid management (bid manager, Cowork), and professional services customer briefing (sales account manager, Microsoft 365 Copilot). Each combines persona and entitlement, workflow, integration pattern, extension type and risk tier, controls, adoption wave, and KPIs, each linked to its single home. A closing paragraph shows how to adapt the closest example to another industry.

## Purpose and audience

For program leads choosing workflows per wave, business owners judging value and controls, and enterprise architects checking fit. Business systems are named by category only; Copilot Studio is out of scope.

## Key considerations

### Worked example 1: manufacturing field service

A facilities technician looks up work orders and repair procedures on a phone.

| Element | Decision | Single home |
|---|---|---|
| Persona and entitlement | Facilities technician on Copilot Chat (work content only when provided [S-020]); agent use under the Copilot Chat agents pay-as-you-go policy [S-066] | [Personas](../07-adoption-change/personas-and-scenarios.md); [entitlements](../03-licensing-and-cost/entitlements-and-license-planning.md); [pay-as-you-go](../03-licensing-and-cost/credit-budgeting-and-forecasting.md) |
| Workflow | Ask the approved maintenance agent; read-only | [Workflow design](./workflow-design.md) |
| Pattern and connection option | Microsoft-built synced connector (for example a database connector) through the Microsoft Graph connector agent [S-328]; source permissions mapped; pay-as-you-go tenants get connector grounding in agents only [S-330] | [Integration patterns](./integration-patterns.md); [hosting](./hosting-architecture.md) |
| Extension type and tier | Declarative agent with the connector as knowledge; Medium (internal data) | [Extension types](../06-extensibility/extension-types.md); [risk tiers](../04-governance-operating-model/risk-tiers.md) |
| Controls | Identity and access baseline; permission-trimmed answers; Microsoft Purview audit [S-103] | [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md) |
| Adoption wave | Light track; agent pinned to the technician group | [Adoption strategy](../07-adoption-change/adoption-strategy.md) |
| KPIs | ADO-L, VAL-O (time to diagnose), QUA-O, COS-O | [KPIs](../09-measurement-kpis/kpi-catalog.md) |
| Adaptation note | Utilities, hospitals, retail; a cloud maintenance system needs no connector agent | [Reference designs](./reference-designs.md) |

### Worked example 2: financial services compliance evidence

A compliance officer delegates quarterly evidence collection; the system of record keeps sign-off.

| Element | Decision | Single home |
|---|---|---|
| Persona and entitlement | Compliance officer; Microsoft 365 Copilot (Premium) plus Cowork access [S-045] | [Personas](../07-adoption-change/personas-and-scenarios.md); [entitlements](../03-licensing-and-cost/entitlements-and-license-planning.md) |
| Workflow | Cowork gathers evidence live and drafts the pack; the user approves sharing; the approver signs off in the repository ("AI prepares, the system approves") | [Workflow design](./workflow-design.md) |
| Pattern and connection option | Federated connector (live, user's identity, no indexing [S-164]); Microsoft-built, else vendor after review; needs a Copilot license or Microsoft 365 E7, not pay-as-you-go [S-330] | [Integration patterns](./integration-patterns.md) |
| Extension type and tier | Connector used by Cowork; High (regulated data); workflow design template mandatory | [Extension types](../06-extensibility/extension-types.md); [risk tiers](../04-governance-operating-model/risk-tiers.md) |
| Controls | Labels and DLP [S-101]; Purview audit of connector [S-164] and Cowork [S-100]; writes need user approval [S-164] | [Data protection](../05-security-compliance-responsible-ai/data-protection.md) |
| Adoption wave | Pilot or standard wave after the Cowork module | [Adoption strategy](../07-adoption-change/adoption-strategy.md); [training](../07-adoption-change/training-curriculum.md) |
| KPIs | VAL-O (evidence cycle time), QUA-O, SEC-O, COS-O | [KPIs](../09-measurement-kpis/kpi-catalog.md) |
| Adaptation note | Insurance, pharma, energy: recurring audit or regulator packs | [Reference designs](./reference-designs.md) |

### Worked example 3: public sector or construction bid management

A bid manager delegates tender assembly through the portal's vendor-hosted MCP server.

| Element | Decision | Single home |
|---|---|---|
| Persona and entitlement | Bid manager; Premium plus Cowork access [S-045] | [Personas](../07-adoption-change/personas-and-scenarios.md); [entitlements](../03-licensing-and-cost/entitlements-and-license-planning.md) |
| Workflow | Cowork collects tender documents and drafts the bid pack in SharePoint; after the user approves, it creates a draft submission, which the bid manager submits in the portal | [Workflow design](./workflow-design.md) |
| Pattern and connection option | Vendor-hosted MCP server, connected directly after the vendor review; Cowork needs Streamable HTTP and under 30 seconds per tool call [S-125] | [Integration patterns](./integration-patterns.md); [hosting](./hosting-architecture.md) |
| Extension type and tier | Plugin with skills and the remote MCP connector; High (write-capable vendor MCP server); workflow design template mandatory | [Extension types](../06-extensibility/extension-types.md); [risk tiers](../04-governance-operating-model/risk-tiers.md) |
| Controls | Vendor review; Requests tab approval (preview, verified 2026-11-20) [S-084]; Tools registry block [S-255] (tenant-wide tool control is included with Microsoft 365 plans [S-081]); write confirmation [S-125]; DLP [S-101] | [Agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md); [threat model](../06-extensibility/extension-threat-model.md) |
| Adoption wave | Standard wave after the Cowork module | [Adoption strategy](../07-adoption-change/adoption-strategy.md) |
| KPIs | VAL-O (bid cycle time), QUA-O, COS-O, GOV-L | [KPIs](../09-measurement-kpis/kpi-catalog.md) |
| Adaptation note | Engineering, defense, grants; without a vendor MCP server, apply the preference order | [Integration patterns](./integration-patterns.md) |

### Worked example 4: professional services customer briefing

A sales account manager prepares a customer briefing from mail, meetings, and CRM data.

| Element | Decision | Single home |
|---|---|---|
| Persona and entitlement | Sales account manager; Premium, including connector grounding [S-330] | [Personas](../07-adoption-change/personas-and-scenarios.md); [entitlements](../03-licensing-and-cost/entitlements-and-license-planning.md) |
| Workflow | Copilot drafts the briefing; the user reviews it; read-only | [Workflow design](./workflow-design.md) |
| Pattern and connection option | Microsoft-built CRM connector (primary path); synced only under the synced connector rule, else federated | [Integration patterns](./integration-patterns.md) |
| Extension type and tier | Connector, no custom build; Medium read-only, High where CRM content is labeled confidential | [Extension types](../06-extensibility/extension-types.md); [risk tiers](../04-governance-operating-model/risk-tiers.md) |
| Controls | Labels and DLP [S-101]; CRM permissions; Copilot audit [S-103] | [Data protection](../05-security-compliance-responsible-ai/data-protection.md) |
| Adoption wave | Premium standard wave | [Adoption strategy](../07-adoption-change/adoption-strategy.md) |
| KPIs | ADO-O, VAL-O (preparation time), QUA-O, SEC-L | [KPIs](../09-measurement-kpis/kpi-catalog.md) |
| Adaptation note | Banking, consulting, manufacturing sales | [Reference designs](./reference-designs.md) |

**Variant: the CRM's own assistant calls the Work IQ API.** It is a non-Microsoft AI tool, so the [reverse-direction rule](./integration-patterns.md) applies: a section 06 [vendor review](../06-extensibility/extension-threat-model.md); at least Medium tier ([risk tiers](../04-governance-operating-model/risk-tiers.md)); the user's delegated identity, as application-only authentication isn't supported [S-334]; an integration record before admin consent to its permissions [S-337]; and Work IQ API billing in Copilot Credits, independent of Copilot licensing [S-043], [S-338] ([credit budgeting](../03-licensing-and-cost/credit-budgeting-and-forecasting.md)). Add COS-O.

### Worked examples: adapting to another industry

Choose by entitlement and action type, not industry name: read-only grounding follows example 1 (Copilot Chat) or 4 (Premium); delegated multi-step work ending in a system of record follows example 2 (connector) or 3 (vendor MCP server). Then swap the system category ([Reference designs](./reference-designs.md)), re-run the preference order and synced connector rule, re-classify the tier, and keep the other links. Record the result in an organization-specific annex.

## Recommendations

1. Start from the closest example by entitlement and action type.
2. Re-run the preference order and synced connector rule for each new system.
3. Classify the tier with the section 04 criteria; a write-capable vendor MCP server or confidential data means High and a mandatory template.
4. Link every decision to its single home; keep industry variants in an annex.
5. Choose section 09 KPI ids and record baselines before the wave.

## Diagrams

### D-08-21 – Worked example anatomy

**Tier**: generic

```mermaid
flowchart LR
  P["Persona and entitlement (03, 07)"] --> W["Workflow with approval points (08)"]
  W --> T["Pattern and connection option (08)"]
  T --> X["Extension type and risk tier (06, 04)"]
  X --> C["Controls (05)"]
  C --> A["Adoption wave (07)"]
  A --> K["KPIs (09)"]
  K --> N["Adaptation note for another industry"]
```

**Legend**: Boxes are the elements of a worked example in table order; the section number in brackets is each element's single home; arrows show the order in which decisions are made.

**Caption**: Supports building or adapting a worked example by deciding each element in order and linking it to its home section.

**Description**: A worked example starts with a persona and its entitlement, then designs the workflow with its approval points, chooses the integration pattern and connection option, sets the extension type and risk tier, applies controls, places the rollout in an adoption wave, and selects KPIs. An adaptation note closes the example for readers in another industry.

**Sources**: North Star structure only; no product facts.

### D-08-22 – Field service: approved agent on a synced connector in Copilot Chat

**Tier**: product-specific

![Diagram of the field service example: on-premises, the connector agent indexes work orders from the maintenance system into the Microsoft Graph index; a facilities technician on a mobile device asks an approved agent in Copilot Chat, which grounds on the index with permission trimming; agent use is billed through a pay-as-you-go billing policy to the organization's Azure subscription, and cost and usage feed the KPI scorecard.](./diagrams/example-field-service.drawio.svg)

**Steps**:

1. The connector agent crawls the maintenance system and indexes work orders with their access control lists into the Microsoft Graph index.
2. The technician asks the approved agent in Copilot Chat from a mobile device.
3. The agent grounds on the index, and the answer is trimmed to the technician's permissions.
4. Agent use is billed through the pay-as-you-go billing policy to the Azure subscription.
5. Cost and usage feed the KPI scorecard (ADO-L, VAL-O, QUA-O, COS-O).

**Legend**: Boundary boxes show the field site, the Microsoft 365 service boundary, on-premises, the organization's Azure subscription, and the program; numbered markers match the Steps list; the dashed connector (unnumbered) is the crawl of the source. Official Azure Cost Management icon [S-005]. Copilot Chat, the approved agent, the Microsoft Graph index, and the connector agent have no official icon and use generic Microsoft 365 glyphs (Chat, Bot, Search, Desktop Tower) [S-002], as do the technician, mobile device, and maintenance system; the KPI scorecard is a labeled neutral shape.

**Caption**: Shows how a Copilot Chat user reaches on-premises data through an approved agent without a Premium license, and where the cost lands.

**Description**: On-premises, the connector agent crawls the maintenance system and indexes work orders with their permissions into the Microsoft Graph index inside the Microsoft 365 service boundary. The facilities technician asks the approved agent in Copilot Chat from a mobile device; the agent grounds on the index and answers within the technician's permissions. Agent use is billed through the pay-as-you-go billing policy to the organization's Azure subscription, and cost and usage data feed the KPI scorecard.

**Sources**: [S-002], [S-005], [S-020], [S-066], [S-328], [S-330].

### D-08-23 – Compliance evidence: Copilot Cowork with a federated connector

**Tier**: product-specific

![Diagram of the compliance evidence example: Copilot Cowork gathers evidence live from the evidence repository through a federated Copilot connector, drafts the evidence pack, and the compliance officer approves sharing; the approver signs off in the evidence repository, the system of record; Microsoft Purview audits the connector activity.](./diagrams/example-compliance-evidence.drawio.svg)

**Steps**:

1. Cowork gathers evidence live from the evidence repository through the federated connector, with the user's identity.
2. Cowork drafts the evidence pack.
3. The compliance officer approves sharing the pack to the repository in Cowork.
4. The approver signs off in the evidence repository, the system of record.
5. Purview audits the connector and Cowork activity.

**Legend**: Boundary boxes show the compliance team, the Microsoft 365 service boundary, and the evidence repository; numbered markers match the Steps list. Copilot Cowork, the federated Copilot connector, and Microsoft Purview have no official icon and are labeled neutral shapes; generic Microsoft 365 glyphs [S-002] show people, the evidence pack, and the repository.

**Caption**: Shows where the user approves in Cowork and where the system of record approves, so the High-tier workflow keeps its existing sign-off.

**Description**: Inside the Microsoft 365 service boundary, Copilot Cowork uses a federated Copilot connector to read the evidence repository live with the compliance officer's identity and drafts the evidence pack. The compliance officer approves sharing the pack; the approver then signs off in the repository, which stays the system of record. Microsoft Purview audits the connector and Cowork activity.

**Sources**: [S-002], [S-006], [S-100], [S-164].

### D-08-24 – Bid management: Copilot Cowork with a vendor-hosted MCP server

**Tier**: product-specific

![Diagram of the bid management example: the platform owner approves the tender portal's vendor-hosted MCP server, registered in the Microsoft Agent 365 Tools registry; Copilot Cowork collects tender documents through the MCP server and drafts the bid pack in SharePoint; the bid manager approves; the MCP server creates the submission as a draft in the tender portal.](./diagrams/example-bid-management.drawio.svg)

**Steps**:

1. After the vendor review, the MCP server is approved and registered in the Agent 365 Tools registry.
2. Cowork collects tender documents through the MCP server.
3. Cowork drafts the bid pack in SharePoint.
4. The bid manager approves in Cowork.
5. The submission is created as a draft in the tender portal; the bid manager submits it there.

**Legend**: Boundary boxes show the organization, the Microsoft 365 service boundary, and vendor services; numbered markers match the Steps list; the dashed connector (unnumbered) is the platform owner's approval. Official Microsoft Agent 365 icon from the Power Platform set [S-073]. Copilot Cowork, the MCP server, and the tender portal have no official icon and are labeled neutral shapes; generic Microsoft 365 glyphs [S-002] show people and the SharePoint bid pack.

**Caption**: Shows that a vendor-hosted MCP server is connected directly after approval and that the portal submission stays a draft until the bid manager submits it.

**Description**: The platform owner approves the tender portal's vendor-hosted MCP server after the vendor review, and it appears in the Microsoft Agent 365 Tools registry. Copilot Cowork collects tender documents through the server and drafts the bid pack in SharePoint. After the bid manager approves, the server creates the submission as a draft in the tender portal, where the bid manager submits it.

**Sources**: [S-002], [S-073], [S-084], [S-125], [S-255].

### D-08-25 – Customer briefing: CRM connector and the Work IQ API variant

**Tier**: product-specific

![Diagram of the customer briefing example: a Microsoft-built CRM connector brings the CRM account into Microsoft Graph, and Microsoft 365 Copilot drafts the briefing for the sales account manager from mail, meetings, and connector content; in the alternative path, the CRM-hosted assistant calls the Work IQ API with the user's delegated identity.](./diagrams/example-customer-briefing.drawio.svg)

**Steps**:

1. The Microsoft-built connector grounds Copilot in the CRM account.
2. Copilot drafts the briefing from mail, meetings, and CRM content in Microsoft Graph.
3. Alternative path: the CRM-hosted assistant calls the Work IQ API with the user's delegated identity.

**Legend**: Boundary boxes show sales, the Microsoft 365 service boundary, and vendor services; numbered markers match the Steps list; dashed connectors (unnumbered) show the account manager using the CRM assistant and Work IQ reading Microsoft Graph. Microsoft 365 Copilot, the CRM connector, and the Work IQ API have no official icon and are labeled neutral shapes; generic Microsoft 365 glyphs [S-002] show the account manager, Microsoft Graph (Search), the CRM (Database), and the CRM-hosted assistant (Apps).

**Caption**: Shows the primary connector path and the reverse-direction variant, so the reader can see which one needs a vendor review.

**Description**: The sales account manager asks Microsoft 365 Copilot for a briefing. A Microsoft-built CRM connector brings the account into Microsoft Graph, and Copilot drafts the briefing from mail, meetings, and CRM content. Alternatively, the account manager works in the CRM, whose assistant, a non-Microsoft AI tool, calls the Work IQ API with the user's delegated identity to read the same Microsoft 365 context.

**Sources**: [S-002], [S-043], [S-163], [S-330], [S-334].

## Security, governance, and measurement implications

- Every integration here, including the CRM assistant, gets an integration record ([Integration operations](./integration-operations.md)).
- No example adds a custom integration component; if an adaptation does, [hosting](./hosting-architecture.md) and service level rules apply.
- KPIs feed the [section 09 scorecard](../09-measurement-kpis/index.md); costs are tracked per [Usage tracking and showback](../03-licensing-and-cost/usage-tracking-and-showback.md), and cost attribution is the organization's choice.

## Known limitations and status

Verified 2026-11-20.

- Examples and KPI choices are North Star illustrations, not Microsoft guidance.
- Learn conflict: the connectors overview still calls federated connectors read-only, while the federated connectors page documents write tools with user approval [S-163], [S-164]; example 2 treats any repository write as a user-approved draft.
- API key support differs: not for declarative-agent MCP plugins [S-138], listed but not yet available in Cowork [S-125].
- Preview or rolling out: the MCP server Requests tab [S-084], per-tool control [S-255], and the Work IQ MCP `retrieve` tool [S-336].
- Commercial cloud is assumed.

## Deferred detail

- Deferred: Full industry scenario and persona catalogs (deepen in an organization-specific annex, outside the North Star)
- Integration rollout sequencing with a financial services example: [Federation](../10-roadmap-maturity/federation.md).

## Related sections

- [Integration and workflows overview](./index.md)
- [Integration patterns](./integration-patterns.md)
- [Reference designs](./reference-designs.md)
- [Workflow design](./workflow-design.md)
- [Personas and scenarios](../07-adoption-change/personas-and-scenarios.md)
- [Entitlements and license planning](../03-licensing-and-cost/entitlements-and-license-planning.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-043] Work IQ overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-066] Microsoft Copilot pay-as-you-go overview: https://learn.microsoft.com/en-us/copilot/plan/pay-as-you-go-overview
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-138] Configure authentication for MCP and API plugins in agents in Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-authentication
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-328] Microsoft Graph connector agent: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/connector-agent
- [S-330] Prerequisites for deploying Copilot connectors: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/prerequisites
- [S-334] Work IQ API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/api-overview
- [S-336] Work IQ MCP overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/mcp/overview
- [S-337] Work IQ API permissions: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/permissions
- [S-338] Work IQ general availability: https://www.microsoft.com/en-us/licensing/news/work-iq-general-availability
