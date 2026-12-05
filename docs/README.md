# Microsoft 365 Copilot and Cowork North Star

A general North Star architecture and adoption plan for Microsoft 365 Copilot and Copilot Cowork in an enterprise. It connects the overarching architecture to concrete implementation guidance for governance, security, extensibility, adoption, measurement, and continuous evolution.

## Vision

From assisted work to delegated work: one trusted Copilot and Cowork platform that every employee uses, every leader can measure, and the organization keeps current. See [Vision and scope](./01-vision-and-scope/index.md).

## Scope

Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork are in scope; Copilot Studio is out; the commercial cloud and one production tenant are assumed. See [Vision and scope](./01-vision-and-scope/index.md).

## Audiences

Enterprise architects, program leads, governance and security leads, platform and extensibility owners, adoption and change leads, and business owners. Role names are defined in the [glossary](./12-appendix/glossary.md).

## Sections

Read in order for the full picture, or jump to the topic you need. Each section opens with a stand-alone summary and ends with Microsoft Learn references.

| Section | Purpose | Status |
|---|---|---|
| [01 Vision and scope](./01-vision-and-scope/index.md) | Vision, strategic objectives, guiding principles, scope, and where each reader starts | foundation |
| [02 Target architecture](./02-target-architecture/index.md) | Architecture overview: components and building blocks, solution, integrations, dependencies and maturity, security flows, and operations | foundation |
| [03 Licensing and cost](./03-licensing-and-cost/index.md) | Entitlements, purchasing, license lifecycle, credit budgeting, spending policies, showback, and optimization | foundation |
| [04 Governance and operating model](./04-governance-operating-model/index.md) | Operating model, decision rights and forums, policy framework, risk tiers, agent lifecycle, approvals and exceptions, and governance monitoring, with Microsoft Agent 365 as a required control-plane component | foundation |
| [05 Security, compliance, and responsible AI](./05-security-compliance-responsible-ai/index.md) | Control baseline, identity and access, agent and extension security, data protection and oversharing, threat protection and incident response, compliance and privacy, and responsible AI for Copilot and Cowork | foundation |
| [06 Extensibility](./06-extensibility/index.md) | Choosing, building, connecting, publishing, operating, and scaling skills, plugins, connectors, and agents | foundation |
| [07 Adoption and change management](./07-adoption-change/index.md) | Adoption strategy and waves, personas and training, champions, change and communication, support and feedback, and measuring adoption | foundation |
| [08 Integration and workflows](./08-integration-workflows/index.md) | Integration patterns and reference designs, tenant and environments, network and identity runbooks, workflow design, Azure hosting, integration operations, ITSM integration, and worked examples | foundation |
| [09 Measurement and KPIs](./09-measurement-kpis/index.md) | KPI catalog, thresholds, value measurement, reviews, data sources and foundation, privacy, and reporting views | foundation |
| [10 Roadmap and maturity](./10-roadmap-maturity/index.md) | Stage criteria, maturity assessment, gate reviews and evidence packs, roadmap, capabilities and controls by stage, federation, and re-checks and reverts | foundation |
| [11 Continuous evaluation and improvement](./11-continuous-evaluation/index.md) | Change intake, evaluation criteria, pilots and release timing, adoption decisions, quality evaluation of agents and extensions, model evaluation, automation catalog, detection rules, and process and currency | foundation |
| [12 Appendix](./12-appendix/glossary.md) | Glossary, decision log, source register, diagram index, traceability, exception template, revalidation checklist, icon register, engineering projects | foundation |

Appendix pages: [glossary](./12-appendix/glossary.md), [decision log](./12-appendix/decision-log.md), [source register](./12-appendix/source-register.md), [diagram index](./12-appendix/diagram-index.md), [traceability view](./12-appendix/traceability.md), [exception template](./12-appendix/exception-template.md), [revalidation checklist](./12-appendix/revalidation-checklist.md), [icon register](./12-appendix/icon-register.md), [engineering projects](./12-appendix/engineering-projects.md).

Contributing: see [contributing.md](./contributing.md).

## Where each requested topic lives

| Topic | Section |
|---|---|
| Extensibility through custom agents and Cowork skills at scale | [06](./06-extensibility/index.md) |
| Driving adoption across teams and departments | [07](./07-adoption-change/index.md) |
| Security, compliance, and governance | [04](./04-governance-operating-model/index.md), [05](./05-security-compliance-responsible-ai/index.md) |
| Monitoring impact and KPIs | [09](./09-measurement-kpis/index.md) |
| Roadmap for continuous evolution | [10](./10-roadmap-maturity/index.md) |
| Evaluating and adopting new features | [11](./11-continuous-evaluation/index.md) |
| Engineering projects to run Copilot and Cowork at scale | [12 Appendix](./12-appendix/engineering-projects.md) |

## Diagrams

### D-00-01 – North Star at a glance

**Tier**: generic

```mermaid
flowchart TB
    U["Users and personas"] --> E["Experience: everyday assistance and delegated tasks"]
    E --> X["Extensibility plane"]
    E --> D["Data and action plane"]
    X --> D
    C["Control plane: identity, data protection, governance, cost, lifecycle"] -.governs.-> E
    C -.governs.-> X
    C -.governs.-> D
    O["Observability: usage, cost, audit, quality"] -.measures.-> E
    O -.measures.-> X
    G["Evidence gates between maturity stages"] -.uses.-> O
    G -.advances.-> E
```

**Legend**: Solid arrows show use or dependency. Dotted arrows show governance, measurement, or gating influence.

**Caption**: Shows the planes of the North Star and how the control plane and evidence gates govern them, so a reader can place any topic before opening a section.

**Description**: Users and personas use the experience layer, which relies on the extensibility plane and the data and action plane. The control plane governs the experience, extensibility, and data and action layers. Observability measures the experience and extensibility layers. Evidence gates use observability results to decide whether the experience can advance to the next maturity stage.

**Sources**: [S-001]

The product-specific overview diagram is [D-02-02 Architecture on a page](./02-target-architecture/index.md), which uses official Microsoft icons where they exist. [D-02-17 North Star enterprise architecture](./02-target-architecture/index.md) places the eleven sections around the platform and its five maturity stages.
