---
title: Extensibility
section: 06-extensibility
status: foundation
audience: [platform owner, maker/developer, security and compliance reviewer, enterprise architect, AI council]
last-reviewed: 2026-11-13
---

# Extensibility

## Summary

Organizations extend Microsoft 365 Copilot and Copilot Cowork with skills, plugins, connectors, and agents. This section gives a decision path for choosing the smallest extension type that meets a need, from built-in capability through skill, plugin, no-code, declarative, and custom-engine agent. It defines one lifecycle from intake to retirement with evidence per stage, three certification tiers, catalog and reuse practices, and recertification triggers. Host support and packaging differ by Microsoft experience, so nothing is assumed to be portable. Preview and evolving items are labeled in the limitations block.

## Purpose and audience

This section helps platform owners, makers and developers, reviewers, and architects classify an extension request and take it through a repeatable path (FR-010). Copilot Studio is out of scope for this North Star and is not used as a design basis. Approval roles and the council are described in [Governance](../04-governance-operating-model/index.md); risk, data, and responsible AI controls in [Security](../05-security-compliance-responsible-ai/index.md); licensing and credit cost in [Licensing and cost](../03-licensing-and-cost/index.md).

## Key considerations

### Extension types and how to choose

| Type | Choose it when | Host and portability notes |
|---|---|---|
| Built-in capability | Copilot or Cowork already meets the need, including Cowork built-in skills [S-125] | Nothing to build |
| Skill (`SKILL.md` directory) | Repeatable instructions for one job [S-121] | Support and limits vary by host; agent-attached skills are not reusable across agents [S-132]; Cowork skills ship in plugins [S-125] |
| Plugin and connector | A job needs external data or tools, or one distributable bundle. A Cowork plugin holds skills, connectors, or both [S-007]; other Microsoft 365 Copilot plugins can also include declarative agents and MCP integration [S-120] | A Cowork connector is a remote MCP server; Copilot connectors are synced or federated [S-124]. The MCP server runs outside the package [S-123] |
| No-code agent | A maker needs a personal or team assistant from instructions and knowledge; it is a declarative agent built in Agent Builder [S-131] | No external-service actions; not usable in Teams group or 1:1 chats [S-131] |
| Declarative agent | A dedicated conversational experience on Copilot's orchestrator and models [S-130] | Inherits Microsoft 365 compliance; user-initiated only [S-129] |
| Custom-engine agent | Own orchestration or models, proactive messaging, or use outside Microsoft 365 [S-129] | Extra hosting cost; you own compliance evidence [S-129] |

Decision rule: prefer the first row that fits (D-06-01). Do not add a component only because a tool supports it [S-122]. Cowork is an agentic system, distinct from an agent [S-006].

### Lifecycle and required evidence

| Stage | Required evidence |
|---|---|
| Intake | Problem, users, outcome, owner, constraints [S-136] |
| Triage | Type decision and reuse search result |
| Design | Data flows, permissions, confirmed actions, dependencies, hosts [S-122] |
| Build | Approved template, version, no embedded secrets [S-125] |
| Evaluate | Functional, authorization, adversarial, and cost tests ([Continuous evaluation](../11-continuous-evaluation/index.md)) |
| Certify | Tier and reviewer sign-off |
| Deploy | Audience, version, consent steps, support owner [S-127] |
| Operate | Usage, quality, incident, and credit reviews |
| Recertify or retire | Trigger record, or retirement plan that removes access and keeps shared resources [S-128] |

### Certification tiers

These tiers are a North Star design, not a Microsoft-defined classification.

| Tier | Typical scope | Minimum evidence |
|---|---|---|
| Personal | One user or direct sharing with named people | Owner, no secrets, no sensitive actions without confirmation |
| Departmental | One team or group | Plus test results, named support contact, reviewer sign-off |
| Enterprise or high-impact | Organization-wide, regulated data, or consequential actions | Plus security and responsible AI review, cost estimate, recertification date, council approval |

In Cowork, organization-wide publication of a user-uploaded plugin needs administrator approval, but sharing with specific people does not [S-126].

### Reuse and catalog practices

Search for an approved asset before building, then choose reuse as-is, reuse with configuration, extend, or build new [S-122]. Catalog entries record owner, version, supported hosts, dependencies, tier, and support contact [S-121]. Microsoft Agent 365 provides separate inventories: a Tools registry for plugin packages, skills, MCP servers, and connectors, and an Agent registry for agents [S-127, S-134]. Administrators set plugin availability by publisher category, user, or group [S-135]. A control on a plugin does not govern every dependency; check agent, connector, and MCP server controls separately [S-127].

### Recertification triggers

Recertify when any of these change: owner, model, data sources, permissions, connector or MCP server, policy, or business process.

### Worked classification examples

1. **Standard weekly status format for one team.** Repeatable instructions, no external data: a skill (personal or departmental tier). Lifecycle: abbreviated intake, triage, build, evaluate, certify; no separate hosting [S-133].
2. **Cowork tasks that must read and update a line-of-business system.** A plugin with skills plus a remote MCP connector (enterprise tier). Full lifecycle; tools declare MCP annotations; the MCP server owner remains responsible for its runtime [S-123, S-125].
3. **Loan approval with fixed decision rules, own models, and proactive triggers.** A custom-engine agent (enterprise or high-impact tier). Full lifecycle with hosting, compliance, and cost evidence [S-129].

Deferred: Worked examples per persona and industry (deepen in [Integration and workflows](../08-integration-workflows/index.md)).

## Recommendations

1. Run triage in order: built-in, skill, plugin with connectors, no-code agent, declarative agent, custom-engine agent, and record the choice at intake.
2. Treat the plugin as the unit of distribution and govern the package, and also check separately for agent, connector, and MCP server controls.
3. Adopt the three certification tiers and require enterprise-tier evidence for organization-wide or consequential use.
4. Keep a catalog with owner, version, host, and dependencies, and search it before building; use Agent 365 registries where adopted. Agent 365 requires its own licensing (see [Licensing and cost](../03-licensing-and-cost/index.md)).
5. Define recertification triggers and review dates per extension, and retire unused extensions.
6. Test in every target host and pin preview tooling versions; do not assume portability across hosts.

## Diagrams

### D-06-01 – Extension type decision tree

**Tier**: generic

```mermaid
flowchart TD
  A["Business need"] --> B{"Built-in capability meets it?"}
  B -- Yes --> B1["Use built-in capability"]
  B -- No --> C{"Repeatable instructions only?"}
  C -- Yes --> C1["Skill"]
  C -- No --> D{"Needs external data or tools?"}
  D -- Yes --> D1["Plugin with connector"]
  D -- No --> E{"Needs a dedicated conversational experience?"}
  E -- No --> C1
  E -- Yes --> F{"Own orchestration, models, or proactive actions?"}
  F -- Yes --> F1["Custom-engine agent"]
  F -- No --> G{"Built by a maker without code?"}
  G -- Yes --> G1["No-code agent"]
  G -- No --> G2["Declarative agent"]
```

**Legend**: Diamonds are questions, rectangles are outcomes. Read top to bottom and stop at the first outcome that fits.

**Caption**: Supports choosing the smallest extension type that meets a need.

**Description**: Start with the business need. If a built-in capability meets it, use that. Otherwise, if only repeatable instructions are needed, use a skill. If external data or tools are needed, use a plugin with a connector. If a dedicated conversational experience is not needed, use a skill. If it is needed and requires own orchestration, models, or proactive actions, use a custom-engine agent; otherwise a maker without code builds a no-code agent, and a developer builds a declarative agent.

**Sources**: [S-121], [S-129], [S-130], [S-131]

### D-06-02 – Extension lifecycle

**Tier**: generic

```mermaid
flowchart LR
  I["Intake"] --> T["Triage"] --> D["Design"] --> B["Build"] --> E["Evaluate"] --> C["Certify"] --> P["Deploy"] --> O["Operate"] --> R{"Trigger or end of life?"}
  R -- "Trigger" --> C
  R -- "End of life" --> X["Retire"]
```

**Legend**: Rectangles are stages, the diamond is a decision, and arrows show order.

**Caption**: Supports requiring evidence at each stage and a defined path back to certification or retirement.

**Description**: Work flows from intake, triage, design, build, evaluate, certify, deploy, and operate. During operation, a recertification trigger returns the extension to certify; end of life leads to retirement.

**Sources**: [S-128], [S-136]

### D-06-03 – Extension landscape

**Tier**: product-specific

![Extension landscape: Copilot Cowork and Microsoft 365 Copilot experiences use plugins, skills, connectors, and no-code, declarative, and custom-engine agents, which Microsoft Agent 365 inventories and connectors link to the data and action plane](./diagrams/extension-landscape.drawio.svg)

**Legend**: Boxes with icons are components; arrows show the relationship in their label. Generic Microsoft 365 glyphs are used where no official product icon exists; the label names the product. The connector node uses an Azure API Connections icon as a neutral symbol only.

**Caption**: Supports mapping each extension type to its host and to the inventory that governs it.

**Description**: The Copilot Cowork experience uses plugins. A plugin contains skills and connectors, and a connector reaches the data and action plane. The Microsoft 365 Copilot experience hosts declarative and custom-engine agents; a no-code agent is a declarative agent built in Agent Builder. Microsoft Agent 365 inventories plugins through its Tools registry and agents through its Agent registry.

**Sources**: [S-002], [S-005], [S-125], [S-127], [S-131]

## Security, governance, and measurement implications

Approval authority, tier ownership, and the council are in [Governance](../04-governance-operating-model/index.md). Data protection, tool confirmation, and responsible AI evidence are in [Security](../05-security-compliance-responsible-ai/index.md). Adoption and reuse measures are in [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

Verified 2026-11-13.

| Item | Status | Source |
|---|---|---|
| wiqd plugin CLI and Work IQ Dev Tools | Preview; commands and output can change | [S-125, S-129] |
| Microsoft Purview Information Barriers for plugin and skill management and sharing | Not supported; in IB tenants embedded knowledge uploads are blocked and end users cannot add skills to declarative agents they create | [S-125, S-126, S-132] |
| API key authentication in Cowork connectors | Not yet available; use OAuth, Dynamic Client Registration, or `None` | [S-125] |
| MCP confirmation for non-Microsoft servers | Annotation-driven confirmation rolling out progressively; unannotated tools are treated as destructive | [S-125] |
| Custom plugins in Cowork on mobile | Not supported | [S-125] |
| Tenant-wide switch to disable plugin sharing | None; org-wide publication needs approval | [S-126] |
| Declarative agents in US government clouds | Varies by cloud; DoD limited to pro-code (caveat only) | [S-130] |
| Microsoft Agent 365 | Generally available for the Commercial segment | [S-134] |

## Deferred detail

- Deferred: Certification evidence templates per tier (deepen in [Governance](../04-governance-operating-model/index.md))
- Deferred: Worked examples per persona and industry (deepen in [Integration and workflows](../08-integration-workflows/index.md))
- Deferred: Plugin and agent test packs and evaluation metrics (deepen in [Continuous evaluation](../11-continuous-evaluation/index.md))
- Deferred: Plugin CI/CD, packaging, and manifest version guidance (deepen in 06-extensibility)

## Related sections

- [Target architecture](../02-target-architecture/index.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Governance](../04-governance-operating-model/index.md)
- [Security](../05-security-compliance-responsible-ai/index.md)
- [Integration and workflows](../08-integration-workflows/index.md)
- [Continuous evaluation](../11-continuous-evaluation/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-007] Use plugins with Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugins
- [S-120] What is a Microsoft 365 Copilot plugin?: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugins-overview
- [S-121] Skills as plugin capabilities: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-type-skills
- [S-122] Choose capabilities for your Microsoft 365 Copilot plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/choose-plugin-components
- [S-123] MCP servers as plugin capabilities: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-type-mcp-servers
- [S-124] Copilot connectors as plugin capabilities: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-type-connectors
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-126] Manage plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-manage-plugins
- [S-127] Make your Microsoft 365 Copilot plugin available and govern access: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/govern-plugins
- [S-128] Retire your Microsoft 365 Copilot plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/retire-plugin
- [S-129] Compare declarative and custom engine agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/agents-overview
- [S-130] Declarative agents for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-declarative-agent
- [S-131] Agent Builder overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/agent-builder
- [S-132] Skills in declarative agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/declarative-agent-skills
- [S-133] Build skills for Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/build-copilot-chat-skills
- [S-134] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-135] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-136] Plan your plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/planning-guide
