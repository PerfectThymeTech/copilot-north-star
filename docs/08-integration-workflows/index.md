---
title: Integration and workflows
section: 08-integration-workflows
status: foundation
audience: [enterprise architect, platform owner, maker/developer, security and compliance reviewer]
last-reviewed: 2026-11-19
---

# Integration and workflows

## Summary

Microsoft 365 Copilot and Copilot Cowork fit into existing work by running inside the Microsoft 365 apps people already use, grounding answers in organizational data through Microsoft Graph and Work IQ, and reaching other systems through connectors, plugins, and agents. Integration choices are mostly about where data should live (indexed or fetched live), who may act on it (always the signed-in user's permissions), and what has to be ready first: clean permissions, identity, licensing, and network access. This section gives integration patterns and a readiness checklist so teams can pick the lightest pattern that meets a workflow need. Extension mechanics and security controls are in their home sections.

## Purpose and audience

For enterprise architects, platform owners, makers, and security reviewers who decide how Copilot and Cowork connect to existing tools and workflows. Build and publish mechanics are in [Extensibility](../06-extensibility/index.md); controls are in [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md).

## Key considerations

### How Copilot and Cowork fit existing tools

- **Microsoft 365 apps first.** Copilot works in Microsoft 365 apps and Copilot Chat; Cowork acts across Outlook, Teams, OneDrive, SharePoint, and Office files, and the user approves each action [S-021]. Cowork and Code need a Microsoft 365 Copilot license plus an assigned usage-based billing policy [S-020].
- **Grounding.** Responses are grounded in the web and/or organizational data through Microsoft Graph and Work IQ, and access is scoped by user permissions [S-020]. Work IQ is a permission-aware intelligence layer over Microsoft 365 and external data, exposed to agents through A2A, MCP, and REST; its API usage is billed by consumption, independent of Microsoft 365 Copilot licensing [S-043].
- **Connectors.** Synced connectors index external data into Microsoft Graph, respect source permissions, and support cloud and on-premises sources; federated connectors use MCP to fetch data live without indexing and use the user's identity [S-163] [S-164]. Federated connectors are supported in Copilot Chat, agents, Cowork, and Copilot in Word, Excel, PowerPoint, and Outlook; Researcher is read-only.
- **Plugins and agents.** A plugin packages agents, skills, connector references, and remote MCP integrations for a task [S-042]; Cowork plugins can contain skills, connectors, or both [S-007].

### Integration patterns

| Pattern | Use when | Trade-off |
|---|---|---|
| In-app | The workflow already lives in Microsoft 365 | Lowest effort; limited to Microsoft 365 data |
| Index (synced connector) | Content is broad and stable, and search across it is needed | Data is copied into Microsoft Graph |
| Live fetch (federated connector or MCP) | Data is sensitive, dynamic, or must stay in place | Depends on source availability and tools |
| Packaged capability (plugin) | A task needs skills, agents, and connectors together | Needs lifecycle ownership |
| Action (agent or Cowork task) | The workflow must change data in another system | Needs approval design and audit |

### Readiness considerations

- **Data.** Copilot uses data users can already access, so remediate oversharing and set guardrails (Microsoft Purview, SharePoint Advanced Management) before broad access [S-166].
- **Identity and licensing.** Users need a Microsoft Entra ID account and the right licenses; a mailbox is required for mailbox-grounded experiences, and group mailboxes are not supported [S-160].
- **Apps and devices.** Deploy supported Microsoft 365 apps, operating systems, and browsers; enable transcription or recording so Copilot can use meeting content [S-160].
- **Network.** Allow Microsoft 365 endpoints, the `*.cloud.microsoft` domain, and WebSocket connectivity; follow network connectivity guidance [S-160].

## Recommendations

1. Start with in-app workflows and add integrations only for a named workflow with an owner.
2. Choose the lightest data pattern: federated connector or live MCP for sensitive or dynamic data, synced connector where indexed search is needed. *Indexing copies data into Microsoft Graph; confirm that is acceptable.*
3. Complete the data, identity, licensing, and network readiness checks before each integration wave.
4. Prefer packaged plugins for multi-capability tasks and record an owner for each connector, plugin, and agent.
5. Test each integration with representative users and permission levels, including a user without access to the source.

## Diagrams

### D-08-01 – Integration patterns

**Tier**: generic

```mermaid
flowchart LR
    U["User"] --> E["AI assistant experience"]
    E --> G["Enterprise data graph and intelligence layer"]
    E --> X["Extension layer"]
    X -->|"index"| G
    X -->|"live fetch"| S["External systems"]
    X -->|"action"| S
    G --> C["Workplace content"]
```

**Legend**: Boxes are logical parts; labeled arrows are integration patterns (index, live fetch, action). Unlabeled arrows show grounding or access.

**Caption**: Supports the choice between indexing data, fetching it live, or taking action in an external system.

**Description**: A user works in an AI assistant experience. The experience grounds answers in an enterprise data graph and intelligence layer, which reads workplace content. The experience also uses an extension layer, which can index external data into the graph, fetch data live from external systems, or take actions in them.

**Sources**: facts only (see [S-020], [S-163], [S-164])

### D-08-02 – Integration landscape in Microsoft 365

**Tier**: product-specific

![Diagram showing the Microsoft 365 Copilot experience grounded in Microsoft Graph with Microsoft 365 content and in Work IQ; Copilot connectors index external data into Microsoft Graph (synced) or fetch it live from external systems (federated); the Copilot Cowork experience extends through plugins that use remote MCP servers to call external systems.](./diagrams/integration-landscape.drawio.svg)

**Legend**: Lanes are architecture components; boxes are products or capabilities with names as labels. Arrow labels give the relationship. Generic Microsoft 365 glyphs are used where no official product icon exists; the label names the product.

**Caption**: Supports decisions on which products carry grounding, extension, and external system access.

**Description**: The Microsoft 365 Copilot experience and the Copilot Cowork experience work in Microsoft 365 apps. Copilot is grounded in Microsoft Graph (which includes Microsoft 365 content) and Work IQ. In the extensibility plane, Copilot connectors either index external data into Microsoft Graph (synced) or fetch it live from external systems (federated). Cowork extends through plugins, which use remote MCP servers that call external systems (SaaS and on-premises).

**Sources**: [S-020], [S-043], [S-163], [S-164], [S-042], [S-002]

## Security, governance, and measurement implications

- Connectors, plugins, and agents run under user permissions but widen data reach; review and approve them per [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md) and [Governance](../04-governance-operating-model/index.md).
- Federated connector activity can be audited in Microsoft Purview [S-164]; Work IQ logs tool invocations [S-043].
- Track integration usage and value in [Measurement and KPIs](../09-measurement-kpis/index.md).

## Known limitations and status

- Work IQ Dev Tools (`wiqd`): status differs across Learn pages (verified 2026-11-19) [S-164], [S-267]; see [Build standard](../06-extensibility/build-standard.md).
- Cowork for personal accounts is in preview (verified 2026-11-13) [S-021].
- Microsoft Learn now names the product Microsoft Copilot (formerly Microsoft 365 Copilot); this documentation keeps the glossary name until it is updated (verified 2026-11-13) [S-020].
- Availability in government and sovereign clouds, and in all markets, is not assessed here; check regional availability [S-020].

## Deferred detail

- Deferred: Per-system integration reference designs and connector selection catalog (deepen in 08-integration-workflows pattern pages)
- Plugin, skill, and connector build and publish mechanics are covered in [Build standard](../06-extensibility/build-standard.md) and [Release pipeline](../06-extensibility/release-pipeline.md).
- Deferred: Network, proxy, and identity configuration runbooks (deepen in 08-integration-workflows)

## Related sections

- [Target architecture](../02-target-architecture/index.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Extensibility](../06-extensibility/index.md)
- [Adoption and change management](../07-adoption-change/index.md)

## References

- [S-160] Microsoft Copilot requirements: https://learn.microsoft.com/en-us/copilot/plan/microsoft-copilot-requirements
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-043] Work IQ overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-267] MCP and API plugins for declarative agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-plugins
- [S-042] What is a Microsoft 365 Copilot plugin?: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugins-overview
- [S-166] Secure & Governed Data Foundation for Microsoft Copilot - Foundational Deployment Guidance: https://learn.microsoft.com/en-us/copilot/plan/secure-govern-copilot-foundational-deployment-guidance
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-007] Use plugins with Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugins
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
