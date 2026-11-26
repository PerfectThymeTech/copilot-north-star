---
title: Logical architecture
section: 02-target-architecture
status: foundation
audience: [enterprise architect, platform owner, security and compliance reviewer, maker/developer]
last-reviewed: 2026-11-26
diagram-style: reference
length-justification: The catalog keeps all 44 building blocks with their products, status, stage, and owning page on one page, so every architecture question starts from one table set.
---

# Logical architecture

## Summary

This page holds the component model and the building block catalog of the target architecture for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork. Seven components divide the platform and keep the same names in every layer and diagram: Users and personas, the Microsoft 365 Copilot experience, the Copilot Cowork experience, the Extensibility plane, the Data and action plane, the Control plane, and Observability. Each component holds named building blocks, 44 in total. Every building block names the Microsoft product or capability that realizes it, its status, the maturity stage that introduces it, and the one page in sections 03 to 11 that holds its detail. The catalog describes the full end state, including preview and Frontier building blocks. The seven trust boundaries are named here and described in [Data, identity, and security flows](./data-identity-security-flows.md).

## Purpose and audience

Use this page to place any part of the platform: the component it belongs to, the product that realizes it, and where its detail lives. The enterprise architect owns the component model and keeps its names consistent with the [glossary](../12-appendix/glossary.md) and the [traceability view](../12-appendix/traceability.md). The platform owner configures each building block through its owning page, the security and compliance reviewer sees where controls apply, and makers and developers find where their extensions fit. Copilot Studio is out of scope.

## Key considerations

### Logical architecture: component model

| Component | Purpose | Responsibilities |
|---|---|---|
| Users and personas | The people who use Copilot and Cowork | Personas and scenarios; license entitlements by group; champions and the Frontier subset; makers and developers |
| Microsoft 365 Copilot experience | Copilot in Microsoft 365 apps and Copilot Chat | Assisted work in familiar apps and chat; agents in Copilot; client surfaces; models |
| Copilot Cowork experience | Cowork tasks run on behalf of users | Delegated multi-step tasks with approval; access and budget through spending policies; Cowork models, plugins, skills, and browsing |
| Extensibility plane | Skills, plugins, connectors, and agents | Extension types and the [build standard](../06-extensibility/build-standard.md); release, publishing, and catalog; threat model and vendor review; testing; custom-engine agents |
| Data and action plane | Microsoft Graph, Work IQ, Microsoft 365 content, approved external systems, and custom integration components on Azure | Permission-scoped grounding; connectors and MCP servers; custom integration components; writes to systems of record; ITSM; tenant and residency |
| Control plane | Identity, managed devices, data protection, governance, cost, and lifecycle controls | Identity and devices; data protection and oversharing; agent and extension lifecycle; threat protection; compliance, privacy, and responsible AI; settings and release |
| Observability | Usage, cost, audit, quality, and reliability telemetry, and the measurement data foundation | Usage and cost reports; audit and DSPM for AI; Agent 365 observability; the measurement data foundation; KPIs and reporting views |

### Logical architecture: reading the catalog

- **Licensing**: the baseline, Microsoft 365 E5 plus Microsoft 365 Copilot, applies to every building block ([Solution architecture](./solution-architecture.md)). "(needs …)" names only a plan beyond it. Plans are named, never priced ([section 03](../03-licensing-and-cost/index.md)).
- **Status**: Microsoft's label (GA for generally available, preview, or Frontier) with the date it was verified on Microsoft Learn. "North Star design" marks a building block this architecture defines rather than a product.
- **Stage**: the [maturity stage](../12-appendix/glossary.md) that introduces the building block, from the section 10 [capability unlock table](../10-roadmap-maturity/capabilities-and-controls.md). Later stages extend building blocks ([Dependencies and maturity](./dependencies-and-maturity.md)).
- **Detail**: the one owning page; "also" names other sections that hold part of the detail.
- **Microsoft Agent 365**: its primary component is the Control plane. Publishing and catalog, and Agent 365 observability, use it in a secondary role.
- **Preview and Frontier**: part of the target picture and drawn like any other building block; the status column tells them apart.
- **The organization's choice**: the ITSM tool, the measurement data store, and the hosting technology.

### Logical architecture: Users and personas

| Building block | What it is | Microsoft product or capability | Status (date) | Stage | Detail |
|---|---|---|---|---|---|
| Personas and scenarios | Role-based personas and their priority scenarios | Persona definitions; Microsoft Scenario Library [S-462] | North Star design | Foundation | [Personas and scenarios](../07-adoption-change/personas-and-scenarios.md); also [03](../03-licensing-and-cost/entitlements-and-license-planning.md) |
| Entitlements and group-based licensing | Who gets which license, assigned through groups | Microsoft Entra groups; group-based licensing [S-068] | GA (2026-11-16) | Foundation | [Entitlements and license planning](../03-licensing-and-cost/entitlements-and-license-planning.md) |
| Champions and Frontier subset | Adoption champions and the [Frontier subset](../12-appendix/glossary.md) who try features early | Viva Engage community [S-140]; Frontier program [S-223] | Viva Engage GA; Frontier preview (2026-11-19) | Controlled pilot | [Champions and community](../07-adoption-change/champions-and-community.md) |
| Makers and developers | People who build skills, plugins, and agents ([maker persona](../12-appendix/glossary.md)) | Agent Builder [S-131]; Work IQ Dev Tools [S-134] | Agent Builder GA; Work IQ Dev Tools label inconsistent (2026-11-19) | Controlled pilot | [Maker enablement](../06-extensibility/maker-enablement.md) |

### Logical architecture: Microsoft 365 Copilot experience

| Building block | What it is | Microsoft product or capability | Status (date) | Stage | Detail |
|---|---|---|---|---|---|
| Copilot Chat | Chat for every employee, grounded in the web ([Copilot Chat](../12-appendix/glossary.md)) | Copilot Chat, included with eligible Microsoft 365 plans [S-020] | GA (2026-11-26) | Foundation | [Capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md) |
| Microsoft 365 Copilot (Premium) | Copilot grounded in organizational data in the apps and chat ([Microsoft 365 Copilot](../12-appendix/glossary.md)) | Microsoft 365 Copilot (Premium) [S-020] | GA (2026-11-26) | Controlled pilot | [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md) |
| Client surfaces | Where users reach Copilot: the Microsoft 365 Copilot app on web, Windows, Mac, iOS, and Android; Teams, Outlook, Word, Excel, PowerPoint; Edge; Windows | Microsoft Copilot app [S-110]; unified Copilot app on Windows [S-541]; Microsoft Edge [S-543] | GA (2026-11-26) | Foundation | [Network runbook](../08-integration-workflows/network-runbook.md); also [05](../05-security-compliance-responsible-ai/identity-and-access.md) |
| Agents in Copilot | Prebuilt, Agent Builder, and [declarative agents](../12-appendix/glossary.md) in Copilot | Agents in Microsoft 365 Copilot [S-025]; agent management in the admin center [S-083] | GA (2026-11-19) | Controlled pilot | [Extension types](../06-extensibility/extension-types.md) |
| Pay-as-you-go billing | Metered agent use in Copilot Chat ([pay-as-you-go billing policy](../12-appendix/glossary.md)) | Pay-as-you-go billing (needs an Azure subscription) [S-066] | GA; Retrieval API billing preview (2026-11-16) | Controlled pilot | [Credit budgeting and forecasting](../03-licensing-and-cost/credit-budgeting-and-forecasting.md) |
| Models and AI providers | The models behind Copilot and Cowork, and the providers an admin allows ([approved model list](../12-appendix/glossary.md)) | Microsoft-operated models; AI providers setting: Anthropic [S-231], OpenAI-operated models [S-549], SpaceXAI for Cowork [S-550] | GA (2026-11-26) | Foundation | [Model evaluation](../11-continuous-evaluation/model-evaluation.md); also [05](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |

### Logical architecture: Copilot Cowork experience

| Building block | What it is | Microsoft product or capability | Status (date) | Stage | Detail |
|---|---|---|---|---|---|
| Cowork tasks with approval | Delegated multi-step [Cowork tasks](../12-appendix/glossary.md) that ask before sensitive actions; on the web, Windows and macOS desktop, iOS, and Android | Copilot Cowork (needs Copilot Credits) [S-021], [S-539] | GA (2026-11-26) | Controlled pilot | [Security control baseline](../05-security-compliance-responsible-ai/control-baseline.md) |
| Spending policies | Access grant and budget for Cowork ([spending policy](../12-appendix/glossary.md)) | Spending policies in Microsoft 365 admin center cost management [S-045], [S-063] | GA (2026-11-24) | Controlled pilot | [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md); also [04](../04-governance-operating-model/policy-framework.md), [05](../05-security-compliance-responsible-ai/control-baseline.md), [10](../10-roadmap-maturity/capabilities-and-controls.md) |
| Cowork model templates | Which models a spending policy allows ([model template](../12-appendix/glossary.md)) | Customized model templates on spending policies [S-063], [S-317] | GA (2026-11-24) | Controlled pilot | [Pilots and release timing](../11-continuous-evaluation/pilots-and-release-timing.md) |
| Cowork plugins and skills | Plugins, custom [skills](../12-appendix/glossary.md), and Cowork connectors | Cowork plugins and skills [S-007], [S-125] | GA; MCP Requests tab preview (2026-11-19) | Controlled pilot | [Connectors and actions](../06-extensibility/connectors-and-actions.md) |
| Cowork browsing and files | Browsing in the user's local Edge and file handling in tasks | Cowork browsing (off by default) [S-115]; Cowork file processing [S-119] | GA; labels inconsistent (2026-11-26) | Controlled pilot | [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |

### Logical architecture: Extensibility plane

| Building block | What it is | Microsoft product or capability | Status (date) | Stage | Detail |
|---|---|---|---|---|---|
| Extension types | Skills, [plugins](../12-appendix/glossary.md), connectors, declarative agents, and [custom-engine agents](../12-appendix/glossary.md) | Microsoft 365 Copilot extensibility [S-025], [S-042] | GA; custom skills in declarative agents preview (2026-11-26) [S-537] | Controlled pilot | [Extension types](../06-extensibility/extension-types.md) |
| Build standard and release pipeline | How extensions are built, tested, and released in waves | App manifest; source control and pipeline; Work IQ Dev Tools [S-134] | North Star design; Work IQ Dev Tools label inconsistent (2026-11-19) | Production | [Release pipeline](../06-extensibility/release-pipeline.md) |
| Publishing and catalog | The controlled path to the organization ([Plugins page](../12-appendix/glossary.md), [agent registry](../12-appendix/glossary.md)) | Microsoft Agent 365 registries, secondary role [S-082]; Plugins page [S-084]; governance record | GA; MCP Requests tab preview (2026-11-19) | Controlled pilot | [Publishing and catalog](../06-extensibility/publishing-and-catalog.md) |
| Extension threat model and vendor review | Threats to extensions and the [vendor review](../12-appendix/glossary.md) of third-party extensions | Vendor review questionnaire; red-team sets | North Star design | Controlled pilot | [Extension threat model](../06-extensibility/extension-threat-model.md) |
| Testing and test packs | Quality and safety tests for the organization's agents and extensions ([test pack](../12-appendix/glossary.md)) | Microsoft 365 Copilot Evaluations CLI [S-509]; Microsoft Foundry evaluators [S-510] | Evaluations CLI v2 preview (2026-11-24) | Controlled pilot | [Quality evaluation](../11-continuous-evaluation/quality-evaluation.md); also [06](../06-extensibility/testing-and-operations.md) |
| Custom-engine agents and approved models | Agents the organization hosts, with models from the approved model list | Microsoft Foundry [S-516]; Azure Bot Service and Microsoft 365 Agents SDK [S-262] (needs an Azure subscription) | GA (2026-11-24) | Production | [Testing and operations](../06-extensibility/testing-and-operations.md) |

### Logical architecture: Data and action plane

| Building block | What it is | Microsoft product or capability | Status (date) | Stage | Detail |
|---|---|---|---|---|---|
| Microsoft Graph and Microsoft 365 content | Grounding on content the user can access in SharePoint, OneDrive, Exchange, and Teams ([Microsoft Graph](../12-appendix/glossary.md)) | Microsoft Graph; semantic index [S-022] | GA (2026-11-23) | Foundation | [Integration patterns](../08-integration-workflows/integration-patterns.md) |
| Work IQ | The intelligence layer that grounds Copilot in work context, and its API ([Work IQ](../12-appendix/glossary.md)) | Work IQ [S-043]; Work IQ API (uses Copilot Credits) [S-338] | GA (2026-11-23) | Controlled pilot | [Integration patterns](../08-integration-workflows/integration-patterns.md) |
| Copilot connectors | [Synced](../12-appendix/glossary.md) and [federated connectors](../12-appendix/glossary.md) that bring external content in | Copilot connectors [S-163], [S-164]; Microsoft Graph connector agent | GA; some connectors preview (2026-11-19) | Controlled pilot | [Connectors and actions](../06-extensibility/connectors-and-actions.md); also [08](../08-integration-workflows/integration-patterns.md) |
| Remote MCP servers | [Remote MCP servers](../12-appendix/glossary.md), vendor-hosted or hosted by the organization | Remote MCP servers in Copilot and Cowork [S-137], [S-123] | GA; tool-level control rolling out (2026-11-23) | Controlled pilot | [Reference designs](../08-integration-workflows/reference-designs.md); also [06](../06-extensibility/connectors-and-actions.md) |
| Custom integration components | [Custom integration components](../12-appendix/glossary.md) behind the [central API gateway](../12-appendix/glossary.md) on the [shared hosting platform](../12-appendix/glossary.md) | Azure API Management [S-350]; hosting, the organization's choice [S-355]; Azure Bot Service; Azure Key Vault [S-358]; Azure Monitor and Application Insights [S-369] (needs an Azure subscription) | GA; some MCP hosting options preview (2026-11-20) | Controlled pilot | [Hosting architecture](../08-integration-workflows/hosting-architecture.md) |
| Workflows and systems of record | Writes to business systems under [AI prepares, the system approves](../12-appendix/glossary.md) | Business systems by category, the organization's choice | North Star design | Production | [Workflow design](../08-integration-workflows/workflow-design.md) |
| ITSM integration | Message center and service health into the ITSM tool, and self-service requests back | The organization's ITSM tool; service communications API in Microsoft Graph [S-372] | GA (2026-11-20) | Controlled pilot | [ITSM integration](../08-integration-workflows/itsm-integration.md); also [11](../11-continuous-evaluation/change-intake.md) |
| Tenant, environments, and residency | One production tenant, test audiences, and where data rests | Microsoft 365 Multi-Geo [S-318] or the EU Data Boundary [S-105] | GA (2026-11-20) | Foundation | [Tenant and environments](../08-integration-workflows/tenant-and-environments.md); also [05](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |

### Logical architecture: Control plane

| Building block | What it is | Microsoft product or capability | Status (date) | Stage | Detail |
|---|---|---|---|---|---|
| Identity and access | Sign-in, [Conditional Access](../12-appendix/glossary.md), and agent identities, with least privilege by default | Microsoft Entra ID and Conditional Access [S-108]; [Microsoft Entra Agent ID](../12-appendix/glossary.md) [S-116] | GA; agent risk conditions preview (2026-11-20) | Foundation | [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md); also [08](../08-integration-workflows/identity-runbook.md) |
| Managed devices | Compliant devices, app protection, and browser and web controls at the device boundary | Microsoft Intune [S-542]; Conditional Access; Microsoft Edge for Business [S-543]; Microsoft Entra Internet Access (needs Microsoft Entra Internet Access) [S-387] | GA; tenant restrictions v2 data plane preview (2026-11-20) | Foundation | [Identity runbook](../08-integration-workflows/identity-runbook.md); also [05](../05-security-compliance-responsible-ai/identity-and-access.md) |
| Data protection | [Sensitivity labels](../12-appendix/glossary.md), encryption, and [DLP](../12-appendix/glossary.md) for prompts, responses, and files | Microsoft Purview Information Protection and DLP [S-479], [S-101] | GA; DLP for prompts with sensitive information types preview (2026-11-18) | Controlled pilot | [Data protection](../05-security-compliance-responsible-ai/data-protection.md) |
| Oversharing remediation | Finding and fixing overshared content before each wave | Microsoft Purview [DSPM](../12-appendix/glossary.md) data risk assessments [S-106]; SharePoint Advanced Management [S-092] | GA (2026-11-18) | Controlled pilot | [Oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md); also [04](../04-governance-operating-model/data-governance-oversight.md) |
| Agent and extension lifecycle and security | Registry, availability, blocking, and lifecycle of agents and extensions by [risk tier](../12-appendix/glossary.md) | Microsoft Agent 365 registry, primary role [S-082], [S-086]; tenant-wide tool control [S-084] | GA; tool-level MCP control rolling out (2026-11-19) | Controlled pilot | [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md); also [05](../05-security-compliance-responsible-ai/agent-and-extension-security.md), [06](../06-extensibility/publishing-and-catalog.md) |
| Threat protection and incident response | Detecting and containing prompt injection and [AI incidents](../12-appendix/glossary.md) | Microsoft Defender XDR [S-249]; Defender for Cloud Apps; Defender real-time protection for agents (needs Microsoft Agent 365 or Microsoft 365 E7) [S-227]; Microsoft Sentinel, optional [S-248] | GA; Defender detection of threats to AI agents preview (2026-11-24) | Controlled pilot | [Threat protection](../05-security-compliance-responsible-ai/threat-protection.md); also [11](../11-continuous-evaluation/detection-rules.md) |
| Compliance and privacy | Audit, retention, eDiscovery, residency, and the optional data-handling settings | Microsoft Purview Audit, retention, and eDiscovery [S-041]; AI providers and web search settings [S-230] | GA (2026-11-18) | Foundation | [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| Responsible AI | Impact assessment, human oversight, and transparency ([responsible AI impact assessment](../12-appendix/glossary.md)) | Responsible AI validation checks for declarative agents [S-253] | GA (2026-11-18) | Controlled pilot | [Responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md) |
| Copilot settings and release preferences | Tenant settings, [Frontier](../12-appendix/glossary.md) enrollment, and release preferences that decide when changes reach users | Copilot settings in the Microsoft 365 admin center [S-486]; Message center [S-222]; Standard and Deferred release [S-224]; Frontier [S-223] | GA; Frontier preview; unified release preferences rolling out (2026-11-24) | Foundation | [Pilots and release timing](../11-continuous-evaluation/pilots-and-release-timing.md); also [10](../10-roadmap-maturity/capabilities-and-controls.md) |

### Logical architecture: Observability

| Building block | What it is | Microsoft product or capability | Status (date) | Stage | Detail |
|---|---|---|---|---|---|
| Usage reports and Copilot Dashboard | Usage and adoption reports for admins and leaders ([Microsoft Copilot Dashboard](../12-appendix/glossary.md)) | Microsoft 365 admin center Copilot reports [S-142]; Copilot Dashboard in Viva Insights [S-141] | GA; Agents usage report preview (2026-11-23) [S-256] | Foundation | [Data sources](../09-measurement-kpis/data-sources.md) |
| Cost management and showback | Credit consumption, budgets, and [showback](../12-appendix/glossary.md) by scope | Microsoft 365 admin center cost management [S-062]; Azure Cost Management [S-076] | GA (2026-11-16) | Controlled pilot | [Usage tracking and showback](../03-licensing-and-cost/usage-tracking-and-showback.md); also [09](../09-measurement-kpis/data-sources.md) |
| Audit and DSPM for AI | Audit records of Copilot and Cowork interactions, and DSPM for AI insights | Microsoft Purview Audit [S-103]; DSPM for AI [S-044] | GA (2026-11-24) | Foundation | [Detection rules](../11-continuous-evaluation/detection-rules.md); also [04](../04-governance-operating-model/data-governance-oversight.md), [05](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| Agent 365 observability | Agent activity, risk signals, and Agent Map | Microsoft Agent 365, secondary role; premium insights need Microsoft Agent 365 or Microsoft 365 E7 [S-081], [S-442] | GA; third-party agent observability Frontier preview (2026-11-26) | Controlled pilot | [Monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md); also [09](../09-measurement-kpis/data-sources.md) |
| Measurement data foundation | The [consolidated measurement data store](../12-appendix/glossary.md) and [KPI scorecard](../12-appendix/glossary.md) | Store and pipeline, the organization's choice; Copilot Cost Management API [S-435]; Consumption Dashboard export [S-429] | API beta; export preview (2026-11-24) | Production | [Measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md) |
| KPIs and reporting views | 16 [KPIs](../12-appendix/glossary.md) in eight dimensions and the reporting views built on them | KPI catalog; Cowork Value tab [S-180] | North Star design; Cowork Value tab Frontier (2026-11-23) | Controlled pilot | [KPI catalog](../09-measurement-kpis/kpi-catalog.md) |

### Logical architecture: trust boundaries

The building blocks sit within seven trust boundaries, described with their controls in [Data, identity, and security flows](./data-identity-security-flows.md):

1. **User devices and client surfaces**: managed devices and the apps where users reach Copilot and Cowork.
2. **Microsoft 365 service boundary**, including the EU Data Boundary where it applies: the experiences, Microsoft Graph, and Work IQ.
3. **Tenant**: identities, settings, policies, and registries.
4. **Microsoft-connected services**: optional AI model providers, web search, and Cowork browsing, which process prompts outside the core boundary.
5. **The organization's Azure subscription**: custom integration components and custom-engine agents.
6. **External and vendor-hosted systems**: SaaS, vendor MCP servers, and on-premises systems of record.
7. **AI outside the platform**: unsanctioned AI apps, local agents, other AI platforms, and third-party agents.

## Recommendations

1. Place every new capability in one building block of one component before designing it; when nothing fits, propose a new building block here first.
2. Keep building block names identical to the owning section's terms and the glossary, and update this catalog in the same change as any rename ([contributing guide](../contributing.md)).
3. Check the status column before planning a stage: preview and Frontier building blocks go through the section 11 [adoption decisions](../11-continuous-evaluation/adoption-decisions.md).
4. Plan licensing from the "(needs …)" notes, then confirm the plan in [section 03](../03-licensing-and-cost/index.md).
5. Route detail questions to the owning page, not to this catalog.

## Diagrams

### D-02-05 – Logical architecture

**Tier**: generic

```mermaid
flowchart LR
  U["Users and personas"]
  subgraph EXP["Experiences"]
    M["Microsoft 365 Copilot experience"]
    C["Copilot Cowork experience"]
  end
  E["Extensibility plane"]
  D["Data and action plane"]
  X["Approved external systems"]
  CP["Control plane"]
  O["Observability"]
  U --> M
  U --> C
  M --> E
  C --> E
  M --> D
  C --> D
  E --> D
  D --> X
  CP -.->|"identity, protection, policy, lifecycle"| EXP
  CP -.-> E
  CP -.-> D
  EXP -->|"telemetry"| O
  E -->|"telemetry"| O
  D -->|"telemetry"| O
```

**Legend**: Rectangles are the seven components; the box groups the two experiences; solid arrows show use and data flow; dashed arrows show the controls the Control plane applies; arrows to Observability carry telemetry.

**Caption**: Supports deciding which component a new capability belongs to, and which components it depends on.

**Description**: Users and personas use the Microsoft 365 Copilot experience and the Copilot Cowork experience. Both experiences use extensions from the Extensibility plane and ground and act through the Data and action plane, which the extensions also use; the Data and action plane reaches approved external systems. The Control plane applies identity, data protection, policy, and lifecycle controls to the experiences, the Extensibility plane, and the Data and action plane. The experiences and both planes send telemetry to Observability.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-009, DR-133); no product facts.

### D-02-06 – Components and building blocks

**Tier**: product-specific

![Diagram of the seven components and their main building blocks: Users and personas reach the Microsoft 365 Copilot experience and the Copilot Cowork experience through the client surfaces; the experiences use the Extensibility plane and ground and act through the Data and action plane, with Microsoft Graph, Work IQ, Copilot connectors, Azure API Management, and Microsoft Foundry; the Control plane with Microsoft Entra ID, Microsoft Agent 365, Microsoft Intune, Microsoft Purview, and Microsoft Defender XDR applies controls to every component; every component sends telemetry to Observability, which feeds the program functions.](./diagrams/logical-architecture.drawio.svg)

**Steps**:

1. Users and personas reach both experiences through the client surfaces.
2. The experiences use extensions from the Extensibility plane.
3. The experiences and extensions ground and act through the Data and action plane.
4. The Control plane applies identity, data protection, lifecycle, and threat controls to every component.
5. Every component sends usage, cost, audit, and quality telemetry to Observability.
6. Observability feeds the program functions on [Operations, governance, and adoption](./operations-governance-adoption.md).

**Legend**: Solid boundary boxes are the seven components, and the dashed box is the program around them; numbered markers match the Steps list; dashed arrows are controls. Icons: Microsoft Entra ID [S-003]; Microsoft Agent 365 from the Power Platform set [S-073]; Microsoft Intune, Azure API Management, Microsoft Foundry, and Cost Management from the Azure set [S-005]; Microsoft 365 generic glyphs [S-002]: People for users and personas, Phone Laptop for client surfaces, Wallet Credit Card for spending policies, Toolbox for skills and plugins, Bot for agents, Deploy for the release pipeline, Cloud Database for Copilot connectors, Data Bar Vertical for usage reports, Data Trending for the measurement data foundation, and People Team for the program functions. Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, Microsoft Graph, Work IQ, Microsoft Purview, and Microsoft Defender XDR have no official icon and are labeled neutral shapes. Status: every building block is drawn alike; parts shown here that are preview, Frontier, beta, or rolling out: Extension types (custom skills in declarative agents preview, verified 2026-11-26); Cowork plugins and skills (MCP Requests tab preview, verified 2026-11-19); Copilot connectors (some connectors preview, verified 2026-11-19); Custom integration components (some MCP hosting options preview, verified 2026-11-20); Identity and access (agent risk conditions preview, verified 2026-11-20); Agent and extension lifecycle and security (tool-level MCP control rolling out, verified 2026-11-19); Managed devices (tenant restrictions v2 data plane preview, verified 2026-11-20); Data protection (DLP for prompts with sensitive information types preview, verified 2026-11-18); Threat protection and incident response (Defender detection of threats to AI agents preview, verified 2026-11-24); Usage reports and Copilot Dashboard (Agents usage report preview, verified 2026-11-23); Measurement data foundation (API beta, export preview, verified 2026-11-24). All statuses and dates are in the catalog on this page.

**Caption**: Shows which Microsoft products realize the main building blocks of each component, to support placing a new capability and its realizing product.

**Description**: Each of the seven components is a box with its main building blocks. Users and personas reach the Microsoft 365 Copilot experience (Microsoft 365 Copilot, Copilot Chat, client surfaces) and the Copilot Cowork experience (Copilot Cowork, spending policies). The experiences use the Extensibility plane (skills and plugins, agents, release pipeline) and ground and act through the Data and action plane (Microsoft Graph, Work IQ, Copilot connectors, Azure API Management, Microsoft Foundry). The Control plane (Microsoft Entra ID, Microsoft Agent 365, Microsoft Intune, Microsoft Purview, Microsoft Defender XDR) applies identity, data protection, lifecycle, and threat controls to every component. Every component sends usage, cost, audit, and quality telemetry to Observability (reports, Cost Management, the measurement data foundation), which feeds the program functions.

**Sources**: [S-002], [S-003], [S-005], [S-073]; North Star design ([decision log](../12-appendix/decision-log.md), DR-133)

## Security, governance, and measurement implications

- Every building block is governed through the Control plane: identity and access, data protection, lifecycle by risk tier, and threat protection apply to it, configured in [section 05](../05-security-compliance-responsible-ai/index.md) and governed in [section 04](../04-governance-operating-model/index.md).
- Building blocks that need a plan beyond the baseline (Copilot Credits, Microsoft Agent 365 or Microsoft 365 E7, an Azure subscription) carry cost, which the section 03 [usage tracking and showback](../03-licensing-and-cost/usage-tracking-and-showback.md) tracks.
- Observability building blocks feed the section 09 KPIs; catalog statuses are re-checked with the [revalidation checklist](../12-appendix/revalidation-checklist.md).

## Known limitations and status

- Learn names the product "Microsoft Copilot" and "Microsoft Copilot Chat", while the SLA still says "Microsoft 365 Copilot app"; the glossary names are kept (verified 2026-11-26) [S-020], [S-534].
- Work IQ Dev Tools carries different status labels on different Learn pages (verified 2026-11-19) [S-134].
- Cowork browsing: What's new lists both a Frontier and a generally available entry, and the local browser page has no label (verified 2026-11-26) [S-221], [S-115].
- Statuses change often; each date shows when the status was verified, and the revalidation checklist tracks them.

## Deferred detail

- Deferred: Organization-specific building block choices and owners (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Target architecture overview](./index.md)
- [Context and capabilities](./context-and-capabilities.md)
- [Solution architecture](./solution-architecture.md)
- [Integrations](./integrations.md)
- [Dependencies and maturity](./dependencies-and-maturity.md)
- [Data, identity, and security flows](./data-identity-security-flows.md)
- [Operations, governance, and adoption](./operations-governance-adoption.md)
- [Glossary](../12-appendix/glossary.md)
- [Traceability view](../12-appendix/traceability.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-007] Use plugins with Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugins
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-022] Data, Privacy, and Security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-privacy
- [S-025] Compare declarative and custom engine agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/agents-overview
- [S-041] Data protection and auditing for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/architecture-data-protection-auditing
- [S-042] What Is a Microsoft 365 Copilot Plugin?: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugins-overview
- [S-043] Work IQ overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/
- [S-044] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot & Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/purview/ai-m365-copilot
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-062] Usage-Based Billing and Cost Management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-066] Microsoft Copilot pay-as-you-go overview: https://learn.microsoft.com/en-us/copilot/plan/pay-as-you-go-overview
- [S-068] Manage licenses for groups in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-group-licenses
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-076] Create and manage budgets (Azure Cost Management): https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-acm-create-budgets
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-083] Manage agents in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-copilot-agents-integrated-apps
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-092] SharePoint Advanced Management features in Microsoft Copilot licenses: https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-105] Data Residency for Microsoft 365 Copilot and Copilot Chat: https://learn.microsoft.com/en-us/microsoft-365/enterprise/m365-dr-service-copilot
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-108] Microsoft Entra Conditional Access: Zero Trust policy engine: https://learn.microsoft.com/en-us/entra/identity/conditional-access/overview
- [S-110] Application card: Microsoft Copilot (for organizations): https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-application-card
- [S-115] Copilot Cowork local browser tasks: https://learn.microsoft.com/en-us/copilot/cowork/cowork-local-browser
- [S-116] What is Microsoft Entra Agent ID?: https://learn.microsoft.com/en-us/entra/agent-id/what-is-microsoft-entra-agent-id
- [S-119] Application card: Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card
- [S-123] MCP servers as plugin capabilities: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-type-mcp-servers
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-131] Agent Builder overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/agent-builder
- [S-134] Integrate Work IQ Dev Tools into Microsoft 365 Copilot plugin CI/CD: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-ci-cd
- [S-137] Configure Remote MCP Servers for Microsoft 365 Copilot Plugins: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/configure-plugin-mcp-servers
- [S-140] The Copilot adoption community in Viva Engage: https://learn.microsoft.com/en-us/viva/engage/engage-365-copilot-adoption-platform
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-142] Microsoft Copilot reports for IT admins: https://learn.microsoft.com/en-us/copilot/manage/copilot-admin-reports
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-180] Copilot Cowork usage (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/cowork-usage-report
- [S-221] What's new in Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/whats-new
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-227] Real-time protection for AI agents: https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-real-time-protection
- [S-230] Data, privacy, and security for web search in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/manage-public-web-access
- [S-231] Claude models from Anthropic in Microsoft Online Services: https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor
- [S-248] Plan costs and understand Microsoft Sentinel pricing and billing: https://learn.microsoft.com/en-us/azure/sentinel/billing
- [S-249] Incidents and alerts in the Microsoft Defender portal: https://learn.microsoft.com/en-us/defender-xdr/incidents-overview
- [S-253] Responsible AI Validation Checks for Declarative Agents: https://learn.microsoft.com/en-us/plugins/responsible-ai-validation
- [S-256] Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new
- [S-262] What is the Microsoft 365 Agents SDK: https://learn.microsoft.com/en-us/microsoft-365/agents-sdk/agents-sdk-overview
- [S-317] Choose a model for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-models
- [S-318] Microsoft 365 Multi-Geo: Overview and requirements: https://learn.microsoft.com/en-us/microsoft-365/enterprise/microsoft-365-multi-geo
- [S-338] Work IQ general availability: https://www.microsoft.com/en-us/licensing/news/work-iq-general-availability
- [S-350] Overview of MCP servers in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/mcp-server-overview
- [S-355] Choose an Azure service for your MCP server: https://learn.microsoft.com/en-us/azure/container-apps/mcp-choosing-azure-service
- [S-358] Authenticate to Azure Key Vault: https://learn.microsoft.com/en-us/azure/key-vault/general/authentication
- [S-369] Monitor MCP server traffic in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-mcp-servers
- [S-372] Working with service communications APIs in Microsoft Graph: https://learn.microsoft.com/en-us/graph/api/resources/service-communications-api-overview?view=graph-rest-1.0
- [S-387] What is Global Secure Access?: https://learn.microsoft.com/en-us/entra/global-secure-access/overview-what-is-global-secure-access
- [S-429] Export AI cost metrics from the Consumption Dashboard: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/export-ai-cost-metrics
- [S-435] Copilot usage reports overview (Copilot Cost Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/usage-reports-overview
- [S-442] Data handling, data residency, and compliance in Agent 365 observability: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/data-residency-protection-compliance
- [S-462] Microsoft Scenario Library (Microsoft Adoption): https://adoption.microsoft.com/en-us/scenario-library/
- [S-479] Learn about sensitivity labels in Microsoft Purview Data Map (preview): https://learn.microsoft.com/en-us/purview/data-map-sensitivity-labels
- [S-486] Configure Microsoft Copilot settings in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/copilot/implement/configure-copilot-admin-center
- [S-509] Microsoft 365 Copilot Evaluations CLI overview: https://learn.microsoft.com/en-us/plugins/evaluations-cli-overview
- [S-510] Built-in evaluators reference (Microsoft Foundry): https://learn.microsoft.com/en-us/azure/foundry/concepts/built-in-evaluators
- [S-516] Foundry Models lifecycle and support policy: https://learn.microsoft.com/en-us/azure/foundry/openai/concepts/model-retirements
- [S-534] Service Level Agreement for Microsoft Online Services (WW): https://www.microsoft.com/licensing/docs/view/Service-Level-Agreements-SLA-for-Online-Services
- [S-537] Declarative agent architecture: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/declarative-agent-architecture
- [S-539] Use Copilot Cowork on mobile: https://learn.microsoft.com/en-us/copilot/cowork/cowork-mobile
- [S-541] Deploy the unified Microsoft Copilot application: https://learn.microsoft.com/en-us/windows/client-management/deploy-unified-copilot-app
- [S-542] Supported Microsoft Intune apps: https://learn.microsoft.com/en-us/intune/app-management/ref-protected-apps
- [S-543] Configuring Copilot features (Microsoft Edge management service): https://learn.microsoft.com/en-us/deployedge/microsoft-edge-management-service-copilot-features
- [S-549] OpenAI as a subprocessor in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/implement/openai-subprocessor
- [S-550] Connect to SpaceXAI models (as an independent processor): https://learn.microsoft.com/en-us/copilot/implement/connect-to-ai-models
