---
title: Context and capabilities
section: 02-target-architecture
status: foundation
audience: [enterprise architect, executive sponsor, program lead, AI council]
last-reviewed: 2026-11-26
diagram-style: reference
length-justification: The six principles and the 19 decisions at a glance stay together with the capabilities and scope, so a reader sees what the platform does and why it is shaped this way on one page.
---

# Context and capabilities

## Summary

This page sets the context of the target architecture: what the platform does for the organization, for whom, within which scope, and why it is shaped this way. Six business capabilities map one to one onto the components that deliver them. Six platform principles explain the shape, each linked to the decision records that apply it, and 19 architecture-shaping decisions summarize the choices made across sections 03 to 11. The scope is Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork in the commercial cloud and one production tenant; Copilot Studio is out of scope, and government and sovereign clouds are caveats. Section 01 holds the program's vision and guiding principles, which this page links without restating.

## Purpose and audience

The executive sponsor and the AI council use this page to see what the platform delivers and which choices shape it. The enterprise architect uses the principles and decisions to test new designs against the North Star, and the program lead uses the capabilities to frame the roadmap. Detail lives in the linked decision records and in sections 03 to 11.

## Key considerations

### Context and capabilities: business capabilities

| Capability | What it gives the organization | Delivered by |
|---|---|---|
| Assisted work in familiar apps | Drafting, summarizing, and answering in Teams, Outlook, Word, Excel, PowerPoint, and chat [S-020] | Microsoft 365 Copilot experience |
| Delegated multi-step work with approval | Tasks that plan, act across apps, and ask before sensitive actions [S-021] | Copilot Cowork experience |
| Reusable skills, tools, and agents | Extensions built once and used by both experiences | Extensibility plane |
| Grounding and actions on data | Answers from content the user can access, and approved actions on business systems | Data and action plane |
| Trust, cost, and lifecycle control | Identity, data protection, spending, and agent lifecycle under one set of controls | Control plane |
| Usage, cost, audit, and quality insight | Evidence for adoption, value, risk, and cost decisions | Observability |

Users and personas are the people behind these capabilities: role-based personas and their scenarios ([section 07 personas](../07-adoption-change/personas-and-scenarios.md)), and the license each one needs ([section 03 entitlements](../03-licensing-and-cost/entitlements-and-license-planning.md)). The building blocks behind each capability are in the [catalog](./logical-architecture.md).

### Context and capabilities: scope boundary

- **In scope**: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork, and the Microsoft products that extend, control, and observe them.
- **Out of scope**: Copilot Studio, which appears only as a scope label among the AI outside the platform ([Data, identity, and security flows](./data-identity-security-flows.md)).
- **Cloud**: the commercial cloud; government and sovereign clouds are caveats where they differ.
- **Tenancy**: one production tenant with Microsoft 365 Multi-Geo or the EU Data Boundary ([tenant and environments](../08-integration-workflows/tenant-and-environments.md)).
- **Program scope and vision**: [section 01](../01-vision-and-scope/index.md).

### Context and capabilities: platform principles

These six principles apply the program's [guiding principles](../01-vision-and-scope/index.md) to the platform.

| Principle | Applied by |
|---|---|
| **One platform, two experiences**: extensions, data access, controls, and telemetry are built once on shared planes and serve both experiences. | [DR-008, DR-087](../12-appendix/decision-log.md) |
| **Permissions are the boundary**: Copilot and Cowork return only what a user can reach, so oversharing is fixed before each wave. | [DR-058, DR-062](../12-appendix/decision-log.md) |
| **A Control plane from the first pilot**: Microsoft Entra, Microsoft Purview, and Microsoft Agent 365 govern every component. | [DR-013, DR-057, DR-117, DR-132](../12-appendix/decision-log.md) |
| **Reuse before build, and AI prepares while the system approves**: existing integrations come first, and business systems keep the final approval. | [DR-085, DR-087, DR-090](../12-appendix/decision-log.md) |
| **Off until evaluated, with evidence before scale**: new capabilities, models, and tools wait for evaluation, and stages advance on evidence. | [DR-037, DR-114, DR-123](../12-appendix/decision-log.md) |
| **Observable by default**: usage, cost, audit, and quality are measured from the first pilot. | [DR-100](../12-appendix/decision-log.md) |

### Context and capabilities: decisions at a glance

A decision is architecture-shaping when it fixes a component's realizing product, a trust boundary, an integration path, a dependency, or a platform-wide default. Context and options stay in the [decision log](../12-appendix/decision-log.md).

| Layer | Decision | Record |
|---|---|---|
| Context | Copilot Studio is excluded from the design basis. | DR-003 |
| Context | Five maturity stages with evidence gates set the pace of rollout. | DR-037, amended by DR-113 |
| Logical | Microsoft Agent 365 sits in the Control plane, and its views feed Observability. | DR-008 |
| Logical | Publishing to the organization is the only controlled path for extensions. | DR-069 |
| Logical | The extension catalog is the Agent 365 registries plus a governance record. | DR-068 |
| Logical | Integrations follow a pattern catalog, with reuse before build. | DR-085 |
| Solution | Microsoft Agent 365 is a required control-plane component. | DR-013, amended by DR-117 and DR-132 |
| Solution | Microsoft 365 E5 is the security baseline, with E3 fallbacks. | DR-057 |
| Solution | One production tenant, with Microsoft 365 Multi-Geo or the EU Data Boundary. | DR-086 |
| Solution | Custom integration components run on a shared hosting platform behind a central API gateway. | DR-087 |
| Solution | A spending policy is both the access grant and the budget for Cowork. | DR-012 |
| Solution | Release audiences and Agent 365 licensing follow the maturity stage. | DR-114 |
| Flows | Conditional Access targets the Office 365 app group and must permit the Cowork host app. | DR-061, DR-095 |
| Flows | Optional data-handling settings stay on with documented controls. | DR-060, amended by DR-134 |
| Flows | New models, providers, agents, and tools stay off until evaluated. | DR-123 |
| Flows | AI prepares, the system approves: business systems keep the final approval of writes. | DR-090 |
| Operations | Risk tiers and North Star governance defaults decide approvals and reviews. | DR-050, DR-052 |
| Operations | One measurement data foundation feeds the KPIs and stage gate evidence. | DR-100 |
| Operations | Continuous evaluation is its own section, the single home of change intake and adoption decisions. | DR-118 |

## Recommendations

1. Test every new design against the six platform principles before it reaches the design authority.
2. Record a new decision record when a design changes a realizing product, a trust boundary, an integration path, a dependency, or a platform-wide default, and add it here.
3. Keep Copilot Studio requests out of this architecture and route them as a scope question to the AI council.
4. Frame roadmap items by business capability, so each item maps to one component.

## Diagrams

### D-02-03 – Capability context

**Tier**: generic

```mermaid
flowchart LR
  U["Users and personas"]
  subgraph CAP["Business capabilities"]
    C1["Assisted work in familiar apps<br/>Microsoft 365 Copilot experience"]
    C2["Delegated multi-step work with approval<br/>Copilot Cowork experience"]
    C3["Reusable skills, tools, and agents<br/>Extensibility plane"]
    C4["Grounding and actions on data<br/>Data and action plane"]
  end
  DATA["Enterprise data and approved external systems"]
  C5["Trust, cost, and lifecycle control<br/>Control plane"]
  C6["Usage, cost, audit, and quality insight<br/>Observability"]
  U --> C1
  U --> C2
  C1 --> C3
  C2 --> C3
  C1 --> C4
  C2 --> C4
  C3 --> C4
  C4 --> DATA
  C5 -.->|"governs"| CAP
  CAP -->|"telemetry"| C6
```

**Legend**: Rectangles are business capabilities, each with the component that delivers it, plus the users and the enterprise data; the box groups the four capabilities users work with; the dashed arrow is governance; the telemetry arrow feeds insight.

**Caption**: Supports deciding which business capability a request serves and which component delivers it.

**Description**: Users and personas use assisted work in familiar apps (Microsoft 365 Copilot experience) and delegated multi-step work with approval (Copilot Cowork experience). Both use reusable skills, tools, and agents (Extensibility plane) and grounding and actions on data (Data and action plane), which the extensions also use and which reaches enterprise data and approved external systems. Trust, cost, and lifecycle control (Control plane) governs the four capabilities, and they send telemetry to usage, cost, audit, and quality insight (Observability).

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-009, DR-135); no product facts.

### D-02-04 – Capabilities realized by Microsoft products

**Tier**: product-specific

![Diagram of capabilities realized by Microsoft products: users work with Microsoft 365 Copilot and Copilot Chat and delegate tasks to Copilot Cowork in the Microsoft 365 service; both draw on organizational data and approved external systems; Microsoft Entra ID, Microsoft Purview, and Microsoft Agent 365 in the tenant govern identity, data, and agents; usage, cost, and audit insight feeds the program.](./diagrams/context-and-capabilities.drawio.svg)

**Steps**:

1. Users work with Microsoft 365 Copilot and Copilot Chat in familiar apps.
2. Users delegate multi-step tasks to Copilot Cowork, which asks before sensitive actions.
3. Both draw on organizational data the user may access, and on approved external systems.
4. Microsoft Entra, Microsoft Purview, and Microsoft Agent 365 govern identity, data, and agents.
5. Usage, cost, and audit insight feeds the program.

**Legend**: Boundary boxes show the users, the Microsoft 365 service, the tenant controls, organizational data and systems, and insight; numbered markers match the Steps list; the dashed arrow is governance; the unnumbered arrow is Agent 365 telemetry. Icons: Microsoft Entra ID [S-003]; Microsoft Agent 365 from the Power Platform set [S-073]; Microsoft 365 generic glyphs [S-002]: People Community for users, Database for organizational data and systems, Data Bar Vertical for insight, and People Team for the program. Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, and Microsoft Purview have no official icon and are labeled neutral shapes. Status: every building block is drawn alike; parts shown here that are preview, Frontier, beta, or rolling out: Identity and access (agent risk conditions preview, verified 2026-11-20); Data protection (DLP for prompts with sensitive information types preview, verified 2026-11-18); Agent and extension lifecycle and security (tool-level MCP control rolling out, verified 2026-11-19); Usage reports and Copilot Dashboard (Agents usage report preview, verified 2026-11-23). All statuses and dates are in the [catalog](./logical-architecture.md).

**Caption**: Shows which Microsoft products realize the business capabilities, to support the decision on the platform's main products.

**Description**: In the users box, users work with Microsoft 365 Copilot and Copilot Chat in familiar apps and delegate multi-step tasks to Copilot Cowork, which asks before sensitive actions; both sit in the Microsoft 365 service box. Both draw on organizational data the user may access and on approved external systems. In the tenant controls box, Microsoft Entra ID, Microsoft Purview, and Microsoft Agent 365 govern identity, data, and agents. Usage, cost, and audit insight feeds the program.

**Sources**: [S-002], [S-003], [S-073]; North Star design ([decision log](../12-appendix/decision-log.md), DR-135)

## Security, governance, and measurement implications

- The principle "permissions are the boundary" makes oversharing remediation a precondition of each wave ([Oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md)).
- The AI council owns the principles; a design that breaks one needs an exception under the section 04 [approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md) process.
- "Observable by default" means each capability has its KPIs from the first pilot ([KPI catalog](../09-measurement-kpis/kpi-catalog.md)).

## Known limitations and status

- Learn now names the product "Microsoft Copilot" and "Microsoft Copilot Chat"; this North Star keeps the glossary names (DR-025, DR-028; verified 2026-11-26) [S-020].
- Section 01 will be rewritten after sections 02 to 12; its guiding principles are linked here, not restated, so this page doesn't depend on their current wording.

## Deferred detail

- Deferred: Organization-specific capability priorities and principle exceptions (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Target architecture overview](./index.md)
- [Logical architecture](./logical-architecture.md)
- [Solution architecture](./solution-architecture.md)
- [Vision and scope](../01-vision-and-scope/index.md)
- [Decision log](../12-appendix/decision-log.md)
- [Personas and scenarios](../07-adoption-change/personas-and-scenarios.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
