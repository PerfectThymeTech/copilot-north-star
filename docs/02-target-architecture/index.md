---
title: Target architecture
section: 02-target-architecture
status: foundation
audience: [enterprise architect, platform owner, security and compliance reviewer, program lead, executive sponsor]
last-reviewed: 2026-11-26
diagram-style: reference
length-justification: The overview carries the four routing tables the page contract requires, for components, reading path, detail by section, and roles, so every reader finds the next page from one place.
---

# Target architecture

## Summary

The target architecture is one platform with two experiences: the Microsoft 365 Copilot experience and the Copilot Cowork experience. Both run on a shared Extensibility plane and Data and action plane, under one Control plane and one Observability component. This section presents the platform in seven views and summarizes sections 03 to 11, which hold the detail; every building block links its owning page there. It assumes the commercial cloud and a single production tenant, and Copilot Studio is out of scope. Start with the North Star enterprise architecture and the poster below, then follow the reading path.

## Purpose and audience

This is the architecture home of the North Star. Enterprise architects keep names and designs consistent, platform owners and security and compliance reviewers find the products and controls of each part, program leads plan stages, and executive sponsors present the platform on one page. Terms are defined in the [glossary](../12-appendix/glossary.md).

## Key considerations

![Illustration of one platform: the Microsoft 365 Copilot and Copilot Cowork experiences rise from shared layered planes under a protective dome, with Microsoft Entra ID and Microsoft Agent 365 above it, people on Microsoft Intune managed devices, and usage flowing to a dashboard.](./images/platform-hero.svg)

*Illustrative; the diagrams on this page are authoritative.*

### Target architecture: components at a glance

| Component | What it does | Main Microsoft products | Detail |
|---|---|---|---|
| Users and personas | The people who use Copilot and Cowork, by persona and license group | Microsoft Entra ID groups; group-based licensing in the Microsoft 365 admin center [S-068] | [Users and personas](./logical-architecture.md#logical-architecture-users-and-personas) |
| Microsoft 365 Copilot experience | Assisted work in familiar apps and chat | Microsoft 365 Copilot; Copilot Chat [S-020] | [Microsoft 365 Copilot experience](./logical-architecture.md#logical-architecture-microsoft-365-copilot-experience) |
| Copilot Cowork experience | Delegated multi-step tasks that ask before sensitive actions | Copilot Cowork; spending policies [S-021], [S-045] | [Copilot Cowork experience](./logical-architecture.md#logical-architecture-copilot-cowork-experience) |
| Extensibility plane | Skills, plugins, connectors, and agents, built once for both experiences | Microsoft 365 Copilot extensibility [S-042]; Microsoft Foundry for custom-engine agents | [Extensibility plane](./logical-architecture.md#logical-architecture-extensibility-plane) |
| Data and action plane | Permission-scoped grounding and actions on Microsoft 365 content and approved external systems | Microsoft Graph; Work IQ [S-043]; Copilot connectors; Azure API Management | [Data and action plane](./logical-architecture.md#logical-architecture-data-and-action-plane) |
| Control plane | Identity, devices, data protection, lifecycle, threat, and release controls for every component | Microsoft Entra; Microsoft Intune; Microsoft Purview; Microsoft Defender XDR; Microsoft Agent 365 [S-040], [S-024] | [Control plane](./logical-architecture.md#logical-architecture-control-plane) |
| Observability | Usage, cost, audit, and quality telemetry for the program | Copilot reports [S-142]; Copilot Dashboard in Viva Insights; Microsoft Purview Audit; cost management | [Observability](./logical-architecture.md#logical-architecture-observability) |

### Target architecture: reading path

| Question | Page |
|---|---|
| What does the platform do, for whom, and why is it shaped this way? | [Context and capabilities](./context-and-capabilities.md) |
| Which components and building blocks make up the platform? | [Logical architecture](./logical-architecture.md) |
| Which Microsoft products realize it, under which licenses, where? | [Solution architecture](./solution-architecture.md) |
| How does the platform reach other systems? | [Integrations](./integrations.md) |
| What must exist first, and what arrives at which stage? | [Dependencies and maturity](./dependencies-and-maturity.md) |
| Where does data go, and which controls apply on the way? | [Data, identity, and security flows](./data-identity-security-flows.md) |
| Who runs the platform, and how does it stay current? | [Operations, governance, and adoption](./operations-governance-adoption.md) |

For concrete scenarios traced through the architecture, see the section 08 [worked examples](../08-integration-workflows/worked-examples.md).

### Target architecture: where the detail lives

| Question | Section |
|---|---|
| How is it licensed, and what does it cost? | [03 Licensing and cost](../03-licensing-and-cost/index.md) |
| Who decides, approves, and owns what? | [04 Governance and operating model](../04-governance-operating-model/index.md) |
| How are data, identities, and agents protected? | [05 Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md) |
| How are skills, plugins, and agents built and released? | [06 Extensibility](../06-extensibility/index.md) |
| How do people learn and adopt it? | [07 Adoption and change management](../07-adoption-change/index.md) |
| How does it connect to other systems and workflows? | [08 Integration and workflows](../08-integration-workflows/index.md) |
| How is success measured? | [09 Measurement and KPIs](../09-measurement-kpis/index.md) |
| What arrives when, and how does the program mature? | [10 Roadmap and maturity](../10-roadmap-maturity/index.md) |
| How does it stay current as Microsoft changes it? | [11 Continuous evaluation and improvement](../11-continuous-evaluation/index.md) |

### Target architecture: roles

| Role | Uses section 02 to |
|---|---|
| enterprise architect | Keep component and building block names consistent, and check a new capability against the catalog |
| platform owner | See which products and controls realize each building block, and where they run |
| security and compliance reviewer | Follow data through the trust boundaries and see which controls apply |
| program lead | See what arrives at which stage, and which program function runs each part |
| executive sponsor | Present the platform on one page with the poster and the North Star enterprise architecture |

## Recommendations

1. Use the seven component names and the catalog's building block names unchanged in every design ([logical architecture](./logical-architecture.md)).
2. Build extensions, data access, controls, and telemetry once on the shared planes for both experiences ([integrations](./integrations.md)).
3. Treat the Control plane as required from Foundation, realized by Microsoft Entra, Microsoft Purview, and Microsoft Agent 365. Agent 365 is per user, stand-alone or in Microsoft 365 E7; baseline registry features come with Microsoft 365 plans [S-081] ([solution architecture](./solution-architecture.md); [purchasing](../03-licensing-and-cost/purchasing-and-bundles.md)).
4. Resolve oversharing before widening access, because grounding follows existing permissions and adds no boundary of its own [S-022] ([data, identity, and security flows](./data-identity-security-flows.md)).
5. Check a capability's dependencies and stage before planning it ([dependencies and maturity](./dependencies-and-maturity.md)).
6. Name an owner for each program function before the Controlled pilot stage ([operations, governance, and adoption](./operations-governance-adoption.md)).

## Diagrams

### D-02-01 – Platform at a glance

**Tier**: generic

```mermaid
flowchart TB
  U["Users and personas"]
  subgraph PLAT["One platform"]
    subgraph EXP["Two experiences"]
      M["Microsoft 365 Copilot experience"]
      W["Copilot Cowork experience"]
    end
    C["Control plane"]
    subgraph SP["Shared planes"]
      X["Extensibility plane"]
      D["Data and action plane"]
    end
    O["Observability"]
  end
  S["Approved external systems"]
  P["Program functions"]
  U --> EXP
  EXP --> X
  EXP --> D
  X --> D
  D --> S
  C -.->|"controls"| EXP
  C -.->|"controls"| SP
  EXP -- "telemetry" --> O
  SP -- "telemetry" --> O
  O --> P
  P -.->|"run and govern"| PLAT
```

**Legend**: Rectangles are the seven components, approved external systems, and the program functions; the outer group is the platform, and the inner groups hold the two experiences and the two shared planes. Solid arrows show use, data flow, or telemetry; dashed arrows show control and governance applied to the components.

**Caption**: Supports explaining the platform in one picture: two experiences on shared planes, under one Control plane and Observability.

**Description**: Users and personas use the two experiences, the Microsoft 365 Copilot experience and the Copilot Cowork experience. The experiences call the shared planes, the Extensibility plane and the Data and action plane; the Extensibility plane also calls the Data and action plane, which reaches approved external systems. The Control plane applies controls to the experiences and the shared planes. The experiences and the shared planes send telemetry to Observability, which feeds the program functions; the program functions run and govern the platform.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-133); no product facts.

### D-02-02 – Architecture on a page

**Tier**: product-specific

![Poster of the architecture as a grid: rows are the seven components and columns the seven trust boundaries, from user devices and client surfaces, through the Microsoft 365 service boundary, the tenant, Microsoft-connected services, and the organization's Azure subscription, to external and vendor-hosted systems and AI outside the platform. Each main building block sits in its cell with its icon or a labeled shape, and eight numbered arrows show the main flows.](./diagrams/architecture-on-a-page.drawio.svg)

**Steps**:

1. Users on managed devices reach the experiences through the client surfaces.
2. Microsoft 365 Copilot and Copilot Chat assist in familiar apps; Copilot Cowork runs delegated tasks with approval.
3. Extensions from the Extensibility plane add skills, plugins, connectors, and agents.
4. The Data and action plane grounds and acts on Microsoft 365 content and approved external systems, including components in the organization's Azure subscription.
5. The Control plane applies identity, data protection, lifecycle, threat, and release controls.
6. Optional AI model providers, web search, and Cowork browsing process prompts outside the core boundary where enabled, each under its processor role as Microsoft documents it.
7. AI outside the platform is discovered, governed, or blocked.
8. Observability collects usage, cost, audit, and quality telemetry for the program.

**Legend**: Colored bands are the seven components, alternating light and darker so they stay distinct in grayscale; dashed columns are the seven trust boundaries. Labels are the catalog names. Numbered markers sit on the arrows and match the Steps list; dashed arrows apply controls, and arrows without a number continue a step. Status: every building block is drawn alike; parts shown here that are preview, Frontier, beta, or rolling out: Extension types (custom skills in declarative agents preview, verified 2026-11-26); Publishing and catalog (MCP Requests tab preview, verified 2026-11-19); Cowork plugins and skills (MCP Requests tab preview, verified 2026-11-19); Copilot connectors (some connectors preview, verified 2026-11-19); Remote MCP servers (tool-level control rolling out, verified 2026-11-23); Custom integration components (some MCP hosting options preview, verified 2026-11-20); Identity and access (agent risk conditions preview, verified 2026-11-20); Managed devices (tenant restrictions v2 data plane preview, verified 2026-11-20); Data protection (DLP for prompts with sensitive information types preview, verified 2026-11-18); Agent and extension lifecycle and security (tool-level MCP control rolling out, verified 2026-11-19); Threat protection and incident response (Defender detection of threats to AI agents preview, verified 2026-11-24); Copilot settings and release preferences (Frontier preview, unified release preferences rolling out, verified 2026-11-24); Usage reports and Copilot Dashboard (Agents usage report preview, verified 2026-11-23); Measurement data foundation (API beta, export preview, verified 2026-11-24). All statuses and dates are in the [catalog](./logical-architecture.md). The stage that introduces each building block is there too. Icons: Microsoft Entra ID [S-003], for entitlements and group-based licensing and for identity and access; Microsoft Agent 365 from the Power Platform set [S-073], for publishing and catalog and for agent and extension lifecycle and security; Microsoft Intune, Microsoft Foundry, Azure API Management, and Cost Management from the Azure set [S-005]; Microsoft 365 generic glyphs [S-002]: People Community for personas and scenarios, Phone Laptop for client surfaces, Toolbox for Cowork plugins and skills, Wallet Credit Card for spending policies, Apps for extension types, Cloud Database for Copilot connectors, Building for workflows and systems of record, Building Cloud for remote MCP servers, Settings for Copilot settings and release preferences, Globe for AI outside the platform, Data Bar Vertical for usage reports and the Copilot Dashboard, and Data Trending for the measurement data foundation. Copilot Chat, Microsoft 365 Copilot, Copilot Cowork, AI model providers, Cowork browsing, Microsoft Graph, Work IQ, Microsoft Purview, and Microsoft Defender XDR have no official icon and are labeled neutral shapes, with the product in italics where the label is a building block.

**Caption**: Shows the whole platform on one page, with each main building block in its component and trust boundary, to support steering discussions.

**Description**: Each row is one of the seven components and each column one of the seven trust boundaries. Users on managed devices reach Copilot Chat, Microsoft 365 Copilot, and Copilot Cowork through the client surfaces, and Cowork runs delegated tasks with approval; extension types add skills, plugins, connectors, and agents, and custom-engine agents run in the organization's Azure subscription. The Data and action plane grounds on Microsoft Graph, Microsoft 365 content, Work IQ, and Copilot connectors, and custom integration components in the Azure subscription act on workflows and systems of record; remote MCP servers are vendor-hosted. In the tenant, the Control plane applies identity, data protection, lifecycle, release, and threat controls, and the lifecycle controls govern publishing and the catalog. Where enabled, AI model providers and Cowork browsing process prompts in Microsoft-connected services. AI outside the platform belongs to no component; it sits in the Control plane row because the Control plane discovers, governs, or blocks it. Building blocks that span boundaries are drawn where their distinctive part runs: models and AI providers and Cowork browsing and files in Microsoft-connected services, and cost management and showback in the Azure subscription; the measurement data foundation, whose store is the organization's choice, is drawn in the tenant. Audit and cost data flow into the measurement data foundation.

**Sources**: [S-002], [S-003], [S-005], [S-073]; North Star design ([decision log](../12-appendix/decision-log.md), DR-133, DR-134)

### D-02-17 – North Star enterprise architecture

**Tier**: product-specific

![North Star enterprise architecture: the eleven sections as numbered cards, 01 to 06 down the left and 07 to 11 down the right; in the middle, the seven components with their main building blocks and official icons, from Users and personas and the two experiences through the Extensibility plane, the Data and action plane, and the Control plane, with Observability as a column; along the bottom, the five maturity stages from Foundation to Agentic enterprise, each ending with a stage gate.](./diagrams/enterprise-architecture.drawio.svg)

**Steps**:

1. Vision and scope sets the outcomes and the scope: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork, without Copilot Studio.
2. Target architecture, this section, defines the seven components and their building blocks in the middle.
3. Licensing and cost gives Users and personas access to both experiences through licenses, Copilot Credits, and spending policies.
4. Governance and operating model sets the forums, risk tiers, and approvals that the Control plane enforces.
5. Security, compliance, and responsible AI defines the Control plane's identity, data protection, threat, and audit controls.
6. Extensibility builds, releases, and publishes the building blocks of the Extensibility plane.
7. Adoption and change management moves Users and personas from access to sustained use.
8. Integration and workflows connects the Data and action plane to business systems, vendors, and the ITSM tool.
9. Measurement and KPIs turns Observability data into KPIs and reviews.
10. Roadmap and maturity moves the platform through the five maturity stages along the bottom, each ending with a stage gate.
11. Continuous evaluation and improvement keeps every building block current as Microsoft changes the products.

**Legend**: Numbered cards are the eleven North Star sections; their badges 01 to 11 match the Steps list, read down the left and then down the right. Colored bands in the middle are the seven components, alternating light and darker so they stay distinct in grayscale; labels are the catalog names of the main building blocks. Chevrons along the bottom are the five maturity stages, and the markers after each stage are stage gates. Icons: Microsoft Entra ID [S-003], for entitlements and group-based licensing and for identity and access; Microsoft Agent 365 from the Power Platform set [S-073], for publishing and catalog, agent and extension lifecycle and security, and Agent 365 observability; Microsoft Intune, Microsoft Foundry, Azure API Management, and Cost Management from the Azure set [S-005]; Microsoft 365 generic glyphs [S-002]: Lightbulb, Layer Diagonal, Wallet Credit Card, Organization, Lock Shield, Apps, People Audience, Arrow Sync, Data Pie, Map, and Arrow Clockwise as section markers; People Community for personas and scenarios, Ribbon Star for champions and the Frontier subset, Window Dev Edit for makers and developers, Phone Laptop for client surfaces, Bot for agents in Copilot, Wallet Credit Card for spending policies, Toolbox for Cowork plugins and skills, Apps for extension types, Deploy for the build standard and release pipeline, Lock Shield for the extension threat model and vendor review and for stage gates, Clipboard Task List for testing and test packs, Cloud Database for Copilot connectors, Building Cloud for remote MCP servers, Building for workflows and systems of record, Settings for Copilot settings and release preferences, Data Bar Vertical for usage reports and the Copilot Dashboard, and Data Trending for the measurement data foundation. Copilot Chat, Microsoft 365 Copilot, Copilot Cowork, AI model providers, Microsoft Graph, Work IQ, Microsoft Purview, and Microsoft Defender XDR have no official icon and are labeled neutral shapes, with the product in italics. Status: every building block is drawn alike; parts shown here that are preview, Frontier, beta, or rolling out: Champions and Frontier subset (Frontier preview, verified 2026-11-19); Cowork plugins and skills (MCP Requests tab preview, verified 2026-11-19); Extension types (custom skills in declarative agents preview, verified 2026-11-26); Publishing and catalog (MCP Requests tab preview, verified 2026-11-19); Testing and test packs (Evaluations CLI v2 preview, verified 2026-11-24); Copilot connectors (some connectors preview, verified 2026-11-19); Remote MCP servers (tool-level control rolling out, verified 2026-11-23); Custom integration components (some MCP hosting options preview, verified 2026-11-20); Identity and access (agent risk conditions preview, verified 2026-11-20); Managed devices (tenant restrictions v2 data plane preview, verified 2026-11-20); Data protection (DLP for prompts with sensitive information types preview, verified 2026-11-18); Agent and extension lifecycle and security (tool-level MCP control rolling out, verified 2026-11-19); Threat protection and incident response (Defender detection of threats to AI agents preview, verified 2026-11-24); Copilot settings and release preferences (Frontier preview, unified release preferences rolling out, verified 2026-11-24); Usage reports and Copilot Dashboard (Agents usage report preview, verified 2026-11-23); Agent 365 observability (third-party agent observability Frontier preview, verified 2026-11-26); Measurement data foundation (API beta, export preview, verified 2026-11-24). All statuses and dates are in the [catalog](./logical-architecture.md).

**Caption**: Shows the whole North Star on one page, the eleven sections around the platform's seven components and the five maturity stages, to support executive and architecture discussions.

**Description**: Sections 01 to 06 run down the left and sections 07 to 11 down the right, each as a numbered card with its main topics. In the middle, Users and personas reach the Microsoft 365 Copilot experience (Copilot Chat, Microsoft 365 Copilot, client surfaces, agents, and models) and the Copilot Cowork experience (Cowork tasks with approval, spending policies, and Cowork plugins and skills). Both run on the Extensibility plane (extension types, the build standard and release pipeline, publishing and catalog, the threat model and vendor review, testing, and custom-engine agents on Microsoft Foundry) and the Data and action plane (Microsoft Graph, Work IQ, Copilot connectors, remote MCP servers, custom integration components behind Azure API Management, and workflows and systems of record). The Control plane applies identity and access with Microsoft Entra ID, managed devices with Microsoft Intune, data protection with Microsoft Purview, agent and extension lifecycle and security with Microsoft Agent 365, threat protection with Microsoft Defender XDR, and Copilot settings and release preferences. Observability collects telemetry from every component: usage reports and the Copilot Dashboard, cost management, audit and DSPM for AI, Agent 365 observability, and the measurement data foundation. Along the bottom, the platform grows through Foundation, Controlled pilot, Production, Scale, and Agentic enterprise, and each stage ends with a stage gate that decides on evidence.

**Sources**: [S-002], [S-003], [S-005], [S-073]; North Star design ([decision log](../12-appendix/decision-log.md), DR-037, DR-133, DR-137)

## Security, governance, and measurement implications

- Security: trust boundaries, control families, and reference flows are on the [data, identity, and security flows](./data-identity-security-flows.md) page; the controls are owned by [section 05](../05-security-compliance-responsible-ai/index.md).
- Governance: the Control plane enforces what the [operating model and forums](../04-governance-operating-model/index.md) decide; the program functions are on the [operations, governance, and adoption](./operations-governance-adoption.md) page.
- Measurement: Observability feeds the [measurement program](../09-measurement-kpis/index.md) and the stage gates of [roadmap and maturity](../10-roadmap-maturity/index.md).

## Known limitations and status

- Product naming: Learn names the product "Microsoft Copilot" and "Microsoft Copilot Chat", while the SLA says "Microsoft 365 Copilot app"; this North Star keeps the glossary names (inconsistency, verified 2026-11-26) [S-020], [S-534].
- SLA scope: only Microsoft 365 Copilot has a financially backed SLA, and Cowork is excluded by inference only (verified 2026-11-26) [S-534].
- Preview items: 17 building blocks have preview or Frontier parts, for example the Agents usage report (preview, verified 2026-11-23) [S-256] and third-party agent observability in Agent 365 (Frontier preview, verified 2026-11-26) [S-443]; the [catalog](./logical-architecture.md) gives each status and date.
- Sovereign clouds are caveats only: OpenAI-operated models aren't available in government and sovereign clouds (verified 2026-11-26) [S-549], and Frontier and Deferred release aren't available in government clouds (verified 2026-11-24) [S-224]; see [Vision and scope](../01-vision-and-scope/index.md).

## Deferred detail

- Tenant, environment, and multi-geo topology: [Tenant and environments](../08-integration-workflows/tenant-and-environments.md)
- Covered in [Reference designs](../08-integration-workflows/reference-designs.md), [Hosting architecture](../08-integration-workflows/hosting-architecture.md), and [Entitlements and license planning](../03-licensing-and-cost/entitlements-and-license-planning.md).
- Network and endpoint requirements: [Network runbook](../08-integration-workflows/network-runbook.md)
- Deferred: Organization-specific architecture decisions and deviations from the North Star (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Vision and scope](../01-vision-and-scope/index.md)
- [Traceability view](../12-appendix/traceability.md)
- [Glossary](../12-appendix/glossary.md)
- [Decision log](../12-appendix/decision-log.md)
- [Diagram index](../12-appendix/diagram-index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-022] Data, Privacy, and Security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-privacy
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-040] Security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/security-microsoft-copilot
- [S-042] What Is a Microsoft 365 Copilot Plugin?: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugins-overview
- [S-043] Work IQ overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-068] Manage licenses for groups in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-group-licenses
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-142] Microsoft Copilot reports for IT admins: https://learn.microsoft.com/en-us/copilot/manage/copilot-admin-reports
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-256] Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new
- [S-443] Connected platforms in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/connected-platforms
- [S-534] Service Level Agreement for Microsoft Online Services (WW): https://www.microsoft.com/licensing/docs/view/Service-Level-Agreements-SLA-for-Online-Services
- [S-549] OpenAI as a subprocessor in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/implement/openai-subprocessor
