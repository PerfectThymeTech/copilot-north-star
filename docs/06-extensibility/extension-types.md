---
title: Extension types
section: 06-extensibility
status: foundation
audience: [platform owner, enterprise architect, maker/developer, business owner]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The comparison and sample request tables must sit together so a reader can pick the type and host for any request from this page alone.
---

# Extension types

## Summary

Choose the smallest extension type that meets a request: built-in capability, skill, plugin, connector, no-code agent, declarative agent, or custom-engine agent. All but the last run on Copilot's orchestrator and models in Microsoft 365 Copilot, Copilot Chat, or Copilot Cowork; the organization hosts a custom-engine agent and owns its compliance evidence. This page holds the decision path, type comparison, custom-engine agent rules, and sample requests. Copilot Studio is out of scope.

## Purpose and audience

Platform owners, enterprise architects, and makers classify requests at intake; business owners see what a choice means for effort, hosting, and cost.

## Key considerations

### Extension type decision path

Stop at the first "yes" [S-122].

1. Depends on Copilot Studio? Out of scope, routed without a design.
2. A built-in capability, such as a Cowork built-in skill, meets it [S-021]? **Built-in capability**.
3. Repeatable instructions for one job, with data the host already reaches? **Skill** [S-121].
4. Several skills, or skills plus a remote MCP connector, shipped as one package? **Plugin** [S-042], [S-125].
5. Only external content for Copilot's answers, no dedicated experience? **Copilot connector**, synced or federated [S-163], [S-164].
6. A dedicated agent with instructions and knowledge, no external-service actions? **No-code agent** in Agent Builder [S-131].
7. Copilot's orchestrator and models suffice, user-initiated, up to 10 API or MCP actions? **Declarative agent** [S-139], [S-267].
8. Otherwise (own orchestration or models, proactive messages, channels outside Microsoft 365): **custom-engine agent** [S-025].

A packaged skill is also a plugin, agents are a type of plugin [S-042], [S-254], and API and MCP plugins are agent actions [S-267]. Cowork is an agentic system, not an agent [S-006].

### Extension type comparison

Copilot means Microsoft 365 Copilot and Chat means Copilot Chat. Built by follows the [maker personas](./maker-enablement.md). Plan cost per component, not per package [S-269] ([Licensing and cost](../03-licensing-and-cost/index.md)). The [risk tier criteria](../04-governance-operating-model/risk-tiers.md) set the actual tier.

| Type | Hosts | Built by | Hosting and compliance owner | Distribution unit | Reach | Cost | Typical min tier |
|---|---|---|---|---|---|---|---|
| Built-in | All three hosts | Microsoft | Microsoft | – | User's data | License or credits | – |
| Skill | Cowork (up to 50 custom) [S-021]; Chat (generally available) [S-133]; declarative agents (up to 8, not reusable, scripts without network) [S-132] | Business maker | Microsoft | Plugin or upload [S-258] | Read | Cowork credits [S-006] | Low |
| Plugin | Cowork (up to 20 skills, 10 connectors; not mobile) [S-125], [S-250]; Chat [S-254] | Business maker (skills only), pro developer | Microsoft; MCP server owner [S-123] | Package | Read, write | Per component | Low |
| Connector | All three, agents [S-164] | Pro developer, platform team | Microsoft; source owner (federated) | Connector | Read; writes need approval [S-164] | License (federated) [S-164] | Medium |
| No-code agent | Copilot, Chat; not Teams chats [S-131] | Business maker | Microsoft | Agent | Read | License or usage-based billing [S-270] | Low |
| Declarative agent | Copilot, Chat; schema 1.9 [S-139] | Pro developer | Microsoft; action owners | Agent | Up to 10 actions [S-139] | Plus action hosting | Low |
| Custom-engine agent | Copilot, Teams, others [S-263] | Platform team | Organization [S-025] | App package, manifest 1.21+ [S-263] | Own models | Own hosting [S-025] | Medium |

Typical min tier is a floor; the [risk tier](../04-governance-operating-model/risk-tiers.md) criteria raise it, for example to High for a plugin that writes to a business system.

### Custom-engine agent choice and ownership

- **When**: only at question 8 [S-025].
- **Owned by the organization**: hosting outside Microsoft 365 "at an additional cost", orchestration, models, data handling, and compliance evidence [S-025].
- **Published and governed**: admins approve it in the Microsoft 365 admin center; it then appears under Built by your org on the Plugins page [S-254] and in the Agent registry, assigned to users or groups [S-082]. Agent Registry inventory, basic governance actions, and tenant-wide control of which tools (plugins, skills, connectors, and Microsoft MCP servers) Copilot and Microsoft platform agents can access are included with Microsoft 365 plans; policy templates, agent DLP, and Defender tool-invocation blocking need Agent 365 or Microsoft 365 E7 [S-081].
- **Risk tier**: never below Medium (North Star default, adjustable).
- **Tooling**: Microsoft 365 Agents SDK in C#, JavaScript, or Python [S-262], and Microsoft 365 Agents Toolkit templates [S-261]; Work IQ Dev Tools doesn't target custom-engine agents [S-263].

### Extension type sample requests

| Request | Type | Host | Why |
|---|---|---|---|
| Weekly status format for one team | Skill | Cowork, Chat | Low; Medium once team-shared [S-133] |
| Daily briefing of my meetings | Built-in | Cowork | Built-in skill [S-021] |
| Reusable proposal format for all sellers | Skills-only plugin | Cowork, Chat | One package [S-042] |
| Summarize tickets from our ServiceNow | Copilot connector | Copilot, Chat | Content only [S-164] |
| HR policy Q&A agent | No-code agent | Copilot, Chat | No actions [S-131] |
| Cowork tasks updating a line-of-business system | Plugin with skills plus a remote MCP connector | Cowork | High: writes to a business system; the MCP server owner owns its runtime [S-123] |
| Sales agent creating orders through an API | Declarative agent with an API action | Copilot, Chat | Actions [S-267] |
| Own model with custom orchestration | Custom-engine agent | Copilot, Teams | Own orchestration [S-025] |
| Loan approval with fixed rules, own models, and proactive triggers | Custom-engine agent | Copilot, Teams | High with human review of each decision; Prohibited without it [S-025] |
| Agent built in Copilot Studio | Out of scope | – | No design |

## Recommendations

1. Run the decision path at intake and record the type and host in the [catalog](./publishing-and-catalog.md).
2. Prefer a skill or plugin; build an agent only for a dedicated experience.
3. Check the host limits in the comparison before committing to a type.
4. Choose a custom-engine agent only at question 8; the platform team owns its hosting and evidence.

## Diagrams

### D-06-03 – Extension type decision path

**Tier**: generic

```mermaid
flowchart TD
  R["Request"] --> Q1{"Depends on an out-of-scope platform?"}
  Q1 -- Yes --> X["Out of scope, no design"]
  Q1 -- No --> Q2{"Built-in capability meets it?"}
  Q2 -- Yes --> T1["Built-in capability"]
  Q2 -- No --> Q3{"Repeatable instructions only?"}
  Q3 -- Yes --> T2["Skill"]
  Q3 -- No --> Q4{"Several skills or a tool connection in one package?"}
  Q4 -- Yes --> T3["Plugin"]
  Q4 -- No --> Q5{"Only external content to answer?"}
  Q5 -- Yes --> T4["Connector"]
  Q5 -- No --> Q6{"Dedicated agent without external actions?"}
  Q6 -- Yes --> T5["No-code agent"]
  Q6 -- No --> Q7{"Platform orchestrator and models suffice?"}
  Q7 -- Yes --> T6["Declarative agent"]
  Q7 -- No --> T7["Custom-engine agent"]
```

**Legend**: Diamonds are yes/no questions; rectangles are outcomes. Read top to bottom and stop at the first "yes".

**Caption**: Supports choosing exactly one extension type, smallest first.

**Description**: A request that depends on an out-of-scope platform stops without a design. Otherwise, use a built-in capability if it meets the need; else a skill for repeatable instructions; else a plugin when several skills or a tool connection ship in one package; else a connector when only external content is needed; else a no-code agent for a dedicated agent without external actions; else a declarative agent when the platform's orchestrator and models suffice; otherwise a custom-engine agent.

**Sources**: [S-025], [S-042], [S-121], [S-122], [S-131], [S-164]

### D-06-04 – Extension types, hosts, and owners

**Tier**: product-specific

![Diagram of extension types: a requester's request goes through the decision path; skills, plugins, and no-code and declarative agents run on Copilot's orchestrator in Copilot Chat, Copilot Cowork, and Microsoft 365 Copilot; agent actions call an organization-run remote MCP server; a custom-engine agent on organization hosting, for example Azure App Service, appears in Microsoft 365 Copilot; and extensions are registered in the agent and tools registries of Microsoft Agent 365.](./diagrams/extension-types.drawio.svg)

**Steps**:

1. A requester brings a request to intake.
2. The decision path picks the smallest suitable type, starting with built-in capabilities and Microsoft-run types.
3. No-code and declarative agents run in Microsoft 365 Copilot on Copilot's orchestrator and models (dashed: skills run in Copilot Chat and plugins in Cowork the same way).
4. Agent actions and plugin connectors call a remote MCP server that the organization runs outside the package.
5. Only when Microsoft-run types can't meet the need, a custom-engine agent on organization hosting appears in Microsoft 365 Copilot.
6. Extensions published to the organization are registered in the Microsoft Agent 365 registries (dashed: the custom-engine agent too).

**Legend**: Boundary boxes show who runs each part; numbered markers match the Steps list; dashed connectors are unnumbered. Official icons: Microsoft Agent 365 from the Power Platform set [S-073] and Azure App Service from the Azure set [S-005], shown only as the organization's choice of hosting. Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, the requester, and the decision path have no official icon and use generic Microsoft 365 glyphs [S-002]. Skills, plugins, no-code and declarative agents, the custom-engine agent, and the remote MCP server have no official icon and are labeled neutral shapes.

**Caption**: Shows which extension types Microsoft runs, which parts the organization runs, and where all of them are registered.

**Description**: In request intake, a requester's request goes through the decision path. The smallest suitable type is a skill, plugin, or no-code or declarative agent, which Microsoft runs on Copilot's orchestrator and models in Copilot Chat, Copilot Cowork, or Microsoft 365 Copilot. Agent actions and plugin connectors call a remote MCP server in the organization-run box, which also holds the custom-engine agent and optional Azure App Service hosting; the custom-engine agent appears in Microsoft 365 Copilot. Extensions published to the organization, including custom-engine agents, are registered in the agent and tools registries of Microsoft Agent 365.

**Sources**: [S-002], [S-005], [S-073], [S-025], [S-123], [S-125], [S-254], [S-255], [S-263]

## Security, governance, and measurement implications

The type sets the inputs to the [risk tiers](../04-governance-operating-model/risk-tiers.md), the checks in [Agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md), and the gates in [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md). For connectors and MCP servers, see [Connectors and actions](./connectors-and-actions.md); recorded types feed reuse measures in [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

Verified 2026-11-19.

- Work IQ Dev Tools status conflicts: "generally available" [S-270], [S-267] versus "preview" [S-125] and "experimental, prerelease" [S-164].
- One Cowork page says "Plugin Builder (formerly Agent Builder)" [S-125]; the North Star keeps Agent Builder.
- Federated connector write tools need approval by default [S-164]; the connectors overview still says read-only [S-163].
- Entra agent identities for declarative and Agents SDK custom-engine agents: not documented by Microsoft (verified 2026-11-19); see [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md).

## Deferred detail

- Hosting and runtime operations for custom-engine agents and MCP servers: [Hosting architecture](../08-integration-workflows/hosting-architecture.md) and [Integration operations](../08-integration-workflows/integration-operations.md)
- Covered in [Model evaluation](../11-continuous-evaluation/model-evaluation.md).
- Deferred: Organization-specific extension type decisions per scenario (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Extensibility overview](./index.md)
- [Build standard](./build-standard.md)
- [Connectors and actions](./connectors-and-actions.md)
- [Publishing and catalog](./publishing-and-catalog.md)
- [Maker enablement](./maker-enablement.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-025] Compare declarative and custom engine agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/agents-overview
- [S-042] What Is a Microsoft 365 Copilot Plugin?: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugins-overview
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-121] Skills as plugin capabilities: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-type-skills
- [S-122] Choose capabilities for your Microsoft 365 Copilot plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/choose-plugin-components
- [S-123] MCP servers as plugin capabilities: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-type-mcp-servers
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-131] Agent Builder overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/agent-builder
- [S-132] Skills in declarative agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/declarative-agent-skills
- [S-133] Build skills for Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/build-copilot-chat-skills
- [S-139] Declarative agent schema 1.9 for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/declarative-agent-manifest-1.9
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-250] Microsoft 365 app manifest schema reference: https://learn.microsoft.com/en-us/microsoft-365/extensibility/schema/
- [S-254] Understand Agents in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-agent-store
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-258] Customize Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-customize
- [S-261] Microsoft 365 Agents Toolkit - Teams: https://learn.microsoft.com/en-us/microsoftteams/platform/toolkit/overview-agents-toolkit
- [S-262] What is the Microsoft 365 Agents SDK: https://learn.microsoft.com/en-us/microsoft-365/agents-sdk/agents-sdk-overview
- [S-263] Custom Engine Agents for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-custom-engine-agent
- [S-267] MCP and API plugins for declarative agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-plugins
- [S-269] Plan Licensing and Cost for Microsoft 365 Copilot Extensibility: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/cost-considerations
- [S-270] Set Up Your Development Environment for a Microsoft 365 Copilot Plugin: https://learn.microsoft.com/en-us/plugins/prerequisites
