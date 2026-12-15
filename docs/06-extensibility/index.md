---
title: Extensibility
section: 06-extensibility
status: foundation
audience: [platform owner, maker/developer, security and compliance reviewer, enterprise architect, AI council]
last-reviewed: 2026-11-19
diagram-style: reference
---

# Extensibility

## Summary

Organizations extend Microsoft 365 Copilot and Copilot Cowork with skills, plugins, connectors, and agents. On Microsoft Learn a plugin is an installable package that adds capabilities, and agents are a type of plugin; users find them on the Plugins page [S-042], [S-254]. This section is the single home for how the organization chooses, builds, connects, releases, publishes, operates, and scales extensions; tiers, security controls, and licenses stay in sections 04, 05, and 03. Publishing to the organization is the only controlled path; personal and user-shared extensions are controlled after sharing.

## Purpose and audience

Routes extensibility questions to the right page. Copilot Studio is out of scope; Azure hosting of custom-engine agents and MCP servers is deferred.

## Key considerations

### Extension landscape

- **Skills** teach Copilot, Cowork, or an agent one repeatable job [S-121].
- **Plugins** package skills, connectors, or agents for distribution; a single packaged skill is also a plugin [S-042], [S-125].
- **Connectors and actions**: Copilot connectors (synced or federated), Cowork connectors (remote MCP servers), and agent actions (API or MCP plugins) [S-267], [S-164].
- **Agents**: no-code (Agent Builder), declarative, and custom-engine agents [S-130].

Cowork is an agentic system, not an agent [S-006].

### Extension lifecycle

| Step | What happens | Page |
|---|---|---|
| Intake and triage | Owner, smallest type, catalog search [S-136], [S-122] | [Extension types](./extension-types.md) |
| Design | Connection, authentication, threats, vendor review | [Connectors and actions](./connectors-and-actions.md), [Extension threat model](./extension-threat-model.md) |
| Build | Authoring rules, manifests, versions, no secrets | [Build standard](./build-standard.md) |
| Validate and approve | Pipeline and evidence by tier | [Release pipeline](./release-pipeline.md) |
| Publish | Audience and catalog record | [Publishing and catalog](./publishing-and-catalog.md) |
| Operate and recertify | Tests, signals, triggers | [Testing and operations](./testing-and-operations.md) |
| Retire | 30-day notice and access removal | [Publishing and catalog](./publishing-and-catalog.md) |
| Scale | Personas, templates, community, reuse | [Maker enablement](./maker-enablement.md) |

### Extensibility reading path

| Question | Page |
|---|---|
| Skill, plugin, connector, or agent? Which host? | [Extension types](./extension-types.md) |
| How do we author a skill, plugin, or declarative agent? | [Build standard](./build-standard.md) |
| How do we release a plugin, and how do we roll back? | [Release pipeline](./release-pipeline.md) |
| How do we connect a business system or MCP server? | [Connectors and actions](./connectors-and-actions.md), [Initial connector setup](./connector-configuration-guide.md) |
| Which threats apply, and how is a vendor reviewed? | [Extension threat model](./extension-threat-model.md) |
| Where do users find approved extensions, and how is one retired? | [Publishing and catalog](./publishing-and-catalog.md) |
| What do we test, monitor, and when must an extension be recertified? | [Testing and operations](./testing-and-operations.md) |
| Who may build what, and how do we scale? | [Maker enablement](./maker-enablement.md) |

### Control points

The Microsoft 365 admin center (Agents > Tools and Agents > Settings) controls availability by publisher, user, and group, and the Microsoft Agent 365 Agent and Tools registries record what is deployed [S-084], [S-024]. Registry inventory, basic governance actions, and tenant-wide tool control (plugins, skills, connectors, Microsoft MCP servers) are included with Microsoft 365 plans; policy templates need Agent 365 or Microsoft 365 E7 [S-081]. Sharing a Cowork plugin with specific people needs no admin approval, and no single tenant setting turns it off [S-126].

## Recommendations

1. Triage every request to the smallest suitable type and search the catalog before building.
2. Publish to the organization only through the pipeline and the admin center; review user-managed extensions monthly.
3. Host MCP servers in the organization or with a reviewed vendor, never with a maker.
4. Apply the extension threat model at the depth set by the risk tier before every release.
5. Record every published extension in the registries with a governance record, and retire with 30 days' notice.
6. Pin tool and schema versions; recheck preview status at every review.

## Diagrams

### D-06-01 – Extensibility at a glance

**Tier**: generic

```mermaid
flowchart LR
  R["Request"] --> T["Choose smallest type"]
  T --> B["Build to standard"]
  B --> P["Pipeline: validate, package, test"]
  P --> A["Approve by risk tier"]
  A --> PUB["Publish to audience and record in catalog"]
  PUB --> O["Operate and monitor"]
  O --> RC{"Recertification trigger?"}
  RC -->|"Yes"| B
  RC -->|"Retire"| RET["Retire with notice"]
  U["Personal or user-shared extension"] -.-> REV["Review after sharing: block, DLP, audit"]
```

**Legend**: Boxes are lifecycle steps; the diamond is a decision; the dashed path is a user-managed extension outside the pipeline.

**Caption**: Supports agreeing one lifecycle for published extensions and a separate after-the-fact path for user-managed ones.

**Description**: A request is triaged to the smallest suitable type, built to the standard, validated, packaged, and tested in the pipeline, approved by risk tier, published to an audience with a catalog record, and operated. A recertification trigger sends it back to build or to retirement with notice. Personal and user-shared extensions skip the pipeline and are reviewed after sharing with blocking, DLP, and audit.

**Sources**: [S-122], [S-126], [S-136]

### D-06-02 – Extensibility with Microsoft products

**Tier**: product-specific

![Extensibility at a glance: a maker or pro developer builds an extension in source control, a pipeline with Work IQ Dev Tools validates and packages it, the Microsoft 365 admin center publishes it, Microsoft Agent 365 registries record it, and Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork call Copilot connectors and remote MCP servers hosted on Azure Container Apps](./diagrams/extensibility-overview.drawio.svg)

**Steps**:

1. A request is triaged to the smallest extension type and the maker persona allowed to build it.
2. The maker or pro developer builds the extension in source control.
3. The pipeline validates, packages, and tests it with Work IQ Dev Tools.
4. After approval by risk tier, the package is published in the Microsoft 365 admin center.
5. The Microsoft Agent 365 registries record the extension, linked to a governance record.
6. Users run it in Microsoft 365 Copilot, Copilot Chat, or Copilot Cowork, which call Copilot connectors and remote MCP servers.
7. Usage and audit signals feed operations and recertification.

**Legend**: Icons ([icon register](../12-appendix/icon-register.md)): Azure [S-005], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558]. Dashed arrows are supporting relationships.

**Caption**: Supports locating each Microsoft control point in the extension lifecycle.

**Description**: A maker or pro developer turns a request into an extension in source control. The platform team provides templates and a shared pipeline. The pipeline validates, packages, and tests the extension; after approval it is published in the Microsoft 365 admin center, and the Microsoft Agent 365 registries record it. Users run it in Microsoft 365 Copilot, Copilot Chat, or Copilot Cowork, which call Copilot connectors and remote MCP servers that the organization hosts, for example on Azure Container Apps. Usage and audit signals flow back to operations and recertification.

**Sources**: [S-002], [S-005], [S-073], [S-558], [S-559], [S-024], [S-084], [S-129]

## Security, governance, and measurement implications

Risk tiers, approvers, and recertification cadence: [Risk tiers](../04-governance-operating-model/risk-tiers.md) and [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md). Security checks, Microsoft Entra Agent ID, and incident response: [Agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md). Reuse measures REU-L and REU-O: [Measurement](../09-measurement-kpis/kpi-catalog.md). Stage evidence: "Extensibility evidence:" in the [roadmap](../10-roadmap-maturity/stage-criteria.md).

## Known limitations and status

Verified 2026-11-19.

- Work IQ Dev Tools status differs across Learn pages: generally available on some, preview or experimental on others [S-129], [S-267], [S-125], [S-164].
- No single tenant setting turns off plugin sharing with specific people [S-126].
- Federated connectors can expose write tools that default to "Needs approval"; the Copilot connectors overview still says they are read-only [S-164], [S-163].
- Microsoft Purview Information Barriers: plugin and skill management and sharing are **not supported** [S-125], [S-126].
- Custom plugins are **not supported** on Cowork mobile [S-125].
- Declarative agents in US government clouds: **varies by cloud**; DoD is limited to pro-code [S-130].

## Deferred detail

- Deferred: Certification evidence templates per tier (deepen in 04-governance-operating-model)
- Worked examples per persona and industry: [Worked examples](../08-integration-workflows/worked-examples.md)
- Covered in [Quality evaluation](../11-continuous-evaluation/quality-evaluation.md).
- Azure hosting architecture for custom-engine agents and MCP servers: [Hosting architecture](../08-integration-workflows/hosting-architecture.md)

## Related sections

- [Target architecture](../02-target-architecture/index.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Governance](../04-governance-operating-model/index.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Integration and workflows](../08-integration-workflows/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)
- [Continuous evaluation and improvement](../11-continuous-evaluation/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-042] What Is a Microsoft 365 Copilot Plugin?: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugins-overview
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-121] Skills as plugin capabilities: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-type-skills
- [S-122] Choose capabilities for your Microsoft 365 Copilot plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/choose-plugin-components
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-126] Manage plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-manage-plugins
- [S-129] Choose Development Tools for Your Microsoft 365 Copilot Plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/choose-plugin-development-tools
- [S-130] Declarative agents for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-declarative-agent
- [S-136] Plan your plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/planning-guide
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-254] Understand Agents in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-agent-store
- [S-267] MCP and API plugins for declarative agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-plugins
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
