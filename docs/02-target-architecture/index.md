---
title: Target architecture
section: 02-target-architecture
status: foundation
audience: [enterprise architect, platform owner, security and compliance reviewer, program lead]
last-reviewed: 2026-11-13
---

# Target architecture

## Summary

The target architecture is one platform with two experiences. Users work in the Microsoft 365 Copilot experience and the Copilot Cowork experience, both grounded in organizational data that each user is permitted to access. Beneath them sit shared planes for extensibility and for data and action, a Control plane that governs identity, data protection, cost, and agent lifecycle, and Observability that reports usage, cost, and audit. The architecture is presented in five layers, from business context to operations, using the same seven component names in every layer. Microsoft Entra, Microsoft Purview, and Microsoft Agent 365 realize most of the Control plane. Commercial cloud is assumed.

## Purpose and audience

This section is the home of the architecture overview. Enterprise architects, platform owners, security and compliance reviewers, and program leads use it to see how components fit and to keep names consistent. Governance, security, licensing, extensibility, adoption, and KPIs are explained in their own sections and only linked here.

## Key considerations

The seven components are: Users and personas, Microsoft 365 Copilot experience, Copilot Cowork experience, Extensibility plane, Data and action plane, Control plane, and Observability. Their definitions are in the [glossary](../12-appendix/glossary.md), and the mapping from each component to the capability it realizes, the realizing Microsoft product, sections, and requirements is in the [traceability view](../12-appendix/traceability.md).

### Layer 1: Context and capabilities (D-02-01)

Users request assisted work in familiar apps or delegate multi-step tasks. The Microsoft 365 Copilot experience covers Copilot in Microsoft 365 apps and chat. Copilot responses combine large language models, web and organizational grounding, and access scoped by user permissions [S-020]. The Copilot Cowork experience carries out tasks such as sending messages, scheduling meetings, and creating documents, and asks for approval before important actions [S-021].

### Layer 2: Logical architecture (D-02-02)

Both experiences use the Extensibility plane (skills, plugins, connectors, and agents) and the Data and action plane. A Microsoft 365 Copilot plugin is a package that can include agents, skills, connectors, and MCP integration [S-042]. The Data and action plane is Microsoft Graph content plus the Work IQ intelligence layer, which gives agents permission-aware access to Microsoft 365 and external data [S-022, S-043]. The Control plane applies to every other component, and Observability receives telemetry from all of them.

### Layer 3: Product-specific solution (D-02-03)

The solution view places products on the same components. Microsoft Entra is the identity base [S-040]; Microsoft Purview applies data protection and audit [S-044]; Microsoft Agent 365 provides the agent registry, governance, security, and business-value views in the Microsoft 365 admin center [S-024]. Cowork access is granted through spending policies [S-006, S-045], and plugins are managed by admins [S-007].

### Layer 4: Data, identity, and security flows

The principal flows follow existing Microsoft 365 boundaries; the controls are explained in [Security and compliance](../05-security-compliance-responsible-ai/index.md).

- **Grounding**: Copilot surfaces only data the user has at least view permission on [S-022].
- **Protection**: Copilot honors sensitivity labels and encryption; encrypted content needs both VIEW and EXTRACT rights to be summarized [S-041].
- **Identity**: Copilot is built on Microsoft 365 identity and access controls and aligns with Zero Trust principles [S-040].
- **Actions**: Cowork shows each step and pauses for approval before sensitive actions [S-021].
- **Audit**: Auditing, DLP, retention, and eDiscovery apply to Copilot interactions [S-044].

### Layer 5: Operations, governance, and adoption

Operating the platform means inventorying agents, owning and approving them, and watching usage and spend. Agent 365 lists agents with owner, usage, and risk, and cost management shows Copilot Credit use by user, group, agent, and service [S-024]. Operating-model roles are in [Governance](../04-governance-operating-model/index.md); rollout is in [Adoption](../07-adoption-change/index.md); KPIs are in [Measurement](../09-measurement-kpis/index.md).

## Recommendations

1. Use the seven component names unchanged in every design artifact, and add any new component to the glossary and traceability view first.
2. Design Copilot and Cowork on the shared planes: extensions, data access, controls, and telemetry are built once and used by both experiences.
3. Treat the Control plane as a required part of the architecture from the first pilot, with Microsoft Entra, Microsoft Purview, and Microsoft Agent 365 as its realizing products. Agent 365 is licensed separately per user (see [Licensing and cost](../03-licensing-and-cost/index.md)).
4. Resolve oversharing before widening access, because grounding follows existing permissions rather than adding its own boundary [S-022].
5. Stand up Observability for usage, cost, and audit at the pilot stage so that later maturity gates have evidence.

## Diagrams

### D-02-01 – Capability context

**Tier**: generic

```mermaid
flowchart LR
  U["Users and personas"]
  subgraph CAP["Business capabilities"]
    A["Assisted work in familiar apps<br/>Microsoft 365 Copilot experience"]
    B["Delegated multi-step work<br/>Copilot Cowork experience"]
    C["Reusable skills, tools, and agents<br/>Extensibility plane"]
    D["Grounding and actions on data<br/>Data and action plane"]
    E["Trust, cost, and lifecycle control<br/>Control plane"]
    F["Usage, cost, and audit insight<br/>Observability"]
  end
  X["Enterprise data and approved external systems"]
  U --> A
  U --> B
  A --> C
  B --> C
  C --> D
  A --> D
  B --> D
  D --> X
  E -.-> CAP
  CAP --> F
```

**Legend**: Boxes are business capabilities labeled with the component that realizes them. Solid arrows show use or data flow; the dashed arrow shows governance applied to all capabilities.

**Caption**: Supports the decision on which business capabilities the architecture must provide before any product is chosen.

**Description**: Users and personas use assisted work (Microsoft 365 Copilot experience) and delegated multi-step work (Copilot Cowork experience). Both draw on reusable skills, tools, and agents (Extensibility plane) and on grounding and actions (Data and action plane), which reach enterprise data and approved external systems. The Control plane governs all capabilities, and Observability reports usage, cost, and audit insight from them.

**Sources**: [S-020], [S-021], [S-024]

### D-02-02 – Logical architecture

**Tier**: generic

```mermaid
flowchart TB
  U["Users and personas"]
  subgraph EXP["Experience"]
    M["Microsoft 365 Copilot experience"]
    W["Copilot Cowork experience"]
  end
  X["Extensibility plane"]
  D["Data and action plane"]
  S["Approved external systems"]
  C["Control plane"]
  O["Observability"]
  U --> M
  U --> W
  M --> X
  W --> X
  M --> D
  W --> D
  X --> D
  D --> S
  C -.->|"identity, protection, policy, lifecycle"| EXP
  C -.-> X
  C -.-> D
  EXP --> O
  X --> O
  D --> O
```

**Legend**: Solid arrows show requests and data flow, dashed arrows show control applied by the Control plane, and the grouped box holds the two experiences.

**Caption**: Supports the decision to build extensions and data access once on shared planes under a single Control plane.

**Description**: Users and personas use the Microsoft 365 Copilot experience and the Copilot Cowork experience. Both call the Extensibility plane and the Data and action plane, and the Extensibility plane also calls the Data and action plane, which reaches approved external systems. The Control plane applies identity, protection, policy, and lifecycle controls to the experiences, the Extensibility plane, and the Data and action plane. The experiences, the Extensibility plane, and the Data and action plane send telemetry to Observability.

**Sources**: [S-020], [S-021], [S-042], [S-043]

### D-02-03 – Solution overview

**Tier**: product-specific

![Solution overview: users and personas use the Microsoft 365 Copilot experience and the Copilot Cowork experience; the Data and action plane (Microsoft Graph, Work IQ) and Extensibility plane (skills, plugins, agents) sit beneath; the Control plane shows Microsoft Entra, Microsoft Agent 365, and Microsoft Purview; Observability reports usage, cost, and audit; the Microsoft 365 admin center hosts administration](./diagrams/solution-overview.drawio.svg)

**Legend**: Rows group the experiences, shared planes, Control plane products, and administration. Arrows labeled with the interaction show the main flows. Entra uses its official icon. Generic Microsoft 365 glyphs are used where no official product icon exists; the label names the product.

**Caption**: Supports the decision on which Microsoft product realizes each architecture component.

**Description**: Users and personas use the Microsoft 365 Copilot experience, which is grounded by the Data and action plane (Microsoft Graph and Work IQ), and the Copilot Cowork experience, which uses skills from the Extensibility plane (skills, plugins, agents). The Extensibility plane uses tools in the Data and action plane and reports telemetry to Observability (usage, cost, audit). In the Control plane, Microsoft Entra supplies identity to the Data and action plane, Microsoft Agent 365 keeps the inventory of the Extensibility plane, and Microsoft Purview supplies audit to Observability. The Microsoft 365 admin center hosts the Microsoft Agent 365 management views.

**Sources**: [S-003], [S-002], [S-006], [S-024], [S-040], [S-043], [S-044]

## Security, governance, and measurement implications

- Security: flows, labels, and audit are summarized in layer 4 and owned by [Security and compliance](../05-security-compliance-responsible-ai/index.md).
- Governance: the Control plane's decision rights and Agent 365 use are in [Governance](../04-governance-operating-model/index.md).
- Measurement: telemetry from Observability feeds the KPIs in [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- Learn now calls the app "Microsoft Copilot" and the chat "Microsoft Copilot Chat" [S-020]; component names here follow the glossary (2026-11-13).
- Microsoft Agent 365 is generally available for the Commercial segment, per user, and works best with Microsoft E5 (verified 2026-11-13) [S-024].
- Work IQ can be turned on or off, and the Work IQ API is a separate usage-based offering (verified 2026-11-13) [S-020, S-043].
- Some protected content limits what Copilot can access: Double Key Encryption content is not available to Copilot, and Teams meeting and chat labels are not currently recognized (verified 2026-11-13) [S-041].
- Government and other sovereign clouds are caveats only; see [Vision and scope](../01-vision-and-scope/index.md).

## Deferred detail

- Deferred: tenant, environment, and multi-geo topology (deepen in 08-integration-workflows)
- Deferred: component-level reference designs and sizing (deepen in 02-target-architecture)
- Deferred: network and endpoint requirements (deepen in 08-integration-workflows)

## Related sections

- [Vision and scope](../01-vision-and-scope/index.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Governance](../04-governance-operating-model/index.md)
- [Security and compliance](../05-security-compliance-responsible-ai/index.md)
- [Extensibility](../06-extensibility/index.md)
- [Traceability view](../12-appendix/traceability.md)

## References

- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-022] Data, Privacy, and Security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-privacy
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-040] Security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/security-microsoft-copilot
- [S-041] Data protection and auditing for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/architecture-data-protection-auditing
- [S-042] What Is a Microsoft 365 Copilot Plugin?: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugins-overview
- [S-043] Work IQ overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/
- [S-044] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot & Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/purview/ai-m365-copilot
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-007] Use plugins with Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugins
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
