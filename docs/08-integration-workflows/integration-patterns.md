---
title: Integration patterns
section: 08-integration-workflows
status: foundation
audience: [enterprise architect, platform owner, maker/developer]
last-reviewed: 2026-11-23
diagram-style: reference
length-justification: The ten-pattern catalog, the decision method with five example workflows, and the four defaults homed here must sit on one page so an architect can choose one pattern and connection option per workflow in a single pass.
---

# Integration patterns

## Summary

Each workflow that reaches a system uses one of ten integration patterns. A seven-criterion decision method yields one pattern, and the "reuse before build" preference order picks the connection option, with a custom integration component last. This page is the home of four North Star defaults: the preference order, the synced connector rule, the reverse-direction rule for apps and non-Microsoft AI tools that use Microsoft 365 data, and the multi-agent hand-off rule. It also explains grounding through Microsoft Graph and Work IQ and its billing.

## Purpose and audience

Enterprise architects choose a pattern per workflow; platform owners approve the connection option and admin consent; makers and developers build under the section 06 rules. Copilot Studio is out of scope; government and sovereign cloud differences are caveats.

## Key considerations

### Integration pattern catalog

Status verified 2026-11-20. Costs: [section 03](../03-licensing-and-cost/entitlements-and-license-planning.md); types: [Extension types](../06-extensibility/extension-types.md).

| Pattern | Use when | Data location | Identity | Hosts (status) | Cost (03) | Extension type (06) | Trade-off |
|---|---|---|---|---|---|---|---|
| In-app | Work stays in Microsoft 365 apps | Microsoft 365 | User | Copilot, Copilot Chat, Cowork [S-020], [S-021] | License | Built-in | Microsoft 365 data only |
| Grounding through Microsoft Graph and Work IQ | Answers need work context | Microsoft 365 | User, permission-trimmed | Copilot (Premium), Cowork [S-020], [S-043] | License | Built-in | Only as safe as permissions |
| Synced connector | Broad, stable content needs search | Microsoft Graph index, tenant region [S-275] | Source permissions mapped | Copilot, agents [S-163] | Indexing free; grounding licensed [S-330] | Connector | Copies data; access mode fixed [S-331] |
| Federated connector | Data must stay in source or be live | Source | User, OAuth 2.0 | Copilot Chat, agents, Cowork, Office apps; Researcher read-only; generally available [S-164], [S-220] | License or E7 [S-330] | Connector | Source availability |
| Remote MCP server (plugin or Cowork connector) | A task needs tools in another system | Server host | Server's scheme | Cowork, plugins; Streamable HTTP, TLS 1.2+, under 30 seconds per Cowork call [S-125], [S-137] | Credits (Cowork); hosting | Plugin | Needs a runtime owner |
| Agent or plugin action | An agent changes a system | Target system | User, with confirmation [S-257] | Copilot, Copilot Chat agents | License or pay-as-you-go [S-269] | Declarative agent | Needs approval design |
| Cowork delegated multi-step work | Multi-step work across apps | Microsoft 365, connected systems | User approves sends, posts, and shared changes [S-006] | Cowork, generally available [S-021] | License plus Credits [S-020] | Built-in; plugin | Credit use |
| Custom-engine agent | Own orchestration or models | Organization's hosting | Per design | Copilot, Teams [S-263]; Azure Bot Service [S-343] or Foundry [S-344] | Own hosting and models | Custom-engine agent | Highest effort |
| Microsoft 365 grounding in other apps | Other apps need Microsoft 365 data | The consumer | Delegated only [S-334], [S-342] | Work IQ API, generally available since 2026-06-16 [S-338]; Retrieval API v1.0 [S-340]; ChatGPT documented [S-347] | Credits; Retrieval API below | None (integration record) | Data leaves the boundary |
| Multi-agent hand-off | One agent delegates part of a task | Text between agents | User; Entra delegated (Work IQ) [S-335] | Connected agents, no preview label [S-346]; Work IQ A2A, generally available [S-338]; Cowork not documented | Per agent | Declarative or custom-engine agent | Trail spans agents |

Licensing [S-330]: synced connector indexing is at no extra cost for Microsoft 365 licensed tenants; Copilot grounding on connectors needs a Microsoft 365 Copilot license or Microsoft 365 E7; pay-as-you-go tenants get connector grounding in agents only, under the section 03 pay-as-you-go policy for Copilot Chat agents, and no federated connectors.

### Integration pattern decision method

Apply the criteria in order; record the pattern, connection option, and [risk tier](../04-governance-operating-model/risk-tiers.md) in the integration record ([one inventory](./integration-operations.md)).

1. **Data location and sensitivity**: data that may not be copied into Microsoft Graph needs live fetch or stays out of scope.
2. **Freshness**: live data rules out a synced connector.
3. **Read or write**: writes need approval; consequential writes follow ["AI prepares, the system approves"](./workflow-design.md).
4. **Identity model**: delegated user by default; app-only needs the section 04 tier review.
5. **Host support**: the persona's host supports the pattern, with status.
6. **Cost**: fits the section 03 budget.
7. **Risk tier**: section 04 criteria.

Preference order, "reuse before build" (North Star default, adjustable):

1. built-in Microsoft 365 capability;
2. Microsoft-built Copilot connector;
3. vendor-hosted MCP server or vendor connector after the section 06 [vendor review](../06-extensibility/extension-threat-model.md);
4. organization-built MCP server or connector (a custom integration component), only when no earlier option meets the decision criteria.

Synced connector rule (North Star default, adjustable): items are indexed with permissions mapped from the source; content whose permissions can't be mapped may be indexed for everyone only if the content owner confirms it's meant for all employees and it holds no High-sensitivity (confidential or regulated) data (section 04); otherwise the design uses live fetch with the user's identity or leaves the source out of scope. Access mode can't be changed after the connection is created [S-331], so the rule applies at design time.

### Integration pattern examples

Typical results of the method, as starting points; confirm each tier with the section 04 [criteria](../04-governance-operating-model/risk-tiers.md).

| Workflow | Pattern | Connection option | Identity | Extension type | Tier |
|---|---|---|---|---|---|
| Read customer account data | Federated connector | Microsoft-built, else vendor connector | User, OAuth 2.0 | Connector | Medium |
| Update an order | Agent action or remote MCP server; order saved as a draft | Vendor-hosted MCP server, else custom | User, with confirmation | Declarative agent or plugin | High |
| Search a policy library | In-app (SharePoint); synced connector outside Microsoft 365 | Built-in, else Microsoft-built connector | User; mapped source permissions | Built-in or connector | Low; Medium with a connector |
| Summarize a meeting | In-app | Built-in | User | Built-in | Low |
| Assemble a bid pack across apps | Cowork delegated multi-step work | Built-in; plugin for an external portal | User approves sends and shared changes | Built-in or plugin | Medium; High with a write-capable vendor MCP server |

### Integration pattern rules for other apps and agents

Reverse direction (North Star default, adjustable): organization-built apps and custom-engine agents use Microsoft 365 data through the Work IQ API or the Copilot Retrieval API with the user's delegated identity; non-Microsoft AI tools only after a vendor review and never below Medium tier; each consumer has an integration record, and admin consent to the Work IQ API or Retrieval API permissions [S-337] is granted only after the record exists; section 04 tiers apply; billing links [section 03](../03-licensing-and-cost/credit-budgeting-and-forecasting.md); preview items labeled.

Multi-agent hand-offs (North Star default, adjustable): allowed in production where Microsoft documents them (connected agents in declarative agents [S-346]; Work IQ agent-to-agent endpoint [S-335], [S-338]), under the normal section 04 risk-tier rules; hand-offs that are undocumented or labeled preview (for example in Cowork) are evaluated by [section 11](../11-continuous-evaluation/evaluation-criteria.md) before production use.

Implications: Copilot Chat brokers connected agents with the user's sign-in, asks the user to confirm their API plugin calls, and needs them in the Microsoft Agent 365 registry [S-346]; Work IQ A2A uses Entra delegated authentication [S-335]; a hand-off audit record is not documented by Microsoft (verified 2026-11-20).

### Integration pattern grounding through Microsoft Graph and Work IQ

- **Coverage**: Microsoft Graph holds Microsoft 365 content and synced connector items [S-163]; Work IQ is a permission-aware intelligence layer with A2A, MCP, and REST endpoints [S-043], [S-334].
- **Permissions**: answers are trimmed to the user's permissions [S-020] and depend on [oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md).
- **Billing** ([section 03](../03-licensing-and-cost/credit-budgeting-and-forecasting.md)), for the reverse direction too: the Work IQ API uses Copilot Credits, independent of Copilot licensing [S-043], [S-338]; the Retrieval API is at no extra cost for Copilot-licensed users [S-340], with pay-as-you-go for unlicensed users in preview, SharePoint and connectors only [S-341].
- **Preview** (verified 2026-11-20): Work IQ MCP `retrieve` tool [S-336]; Copilot Chat and Search APIs [S-339].

### Integration pattern edge cases

- Data must not be copied into Microsoft Graph: live fetch or out of scope.
- No connector or MCP endpoint: a custom integration component ([Hosting architecture](./hosting-architecture.md)), an existing API through a plugin, or out of scope, each with its section 06 tier.
- App-only permissions: higher risk; section 04 tier review.
- A non-Microsoft AI tool wants Microsoft 365 data: reverse-direction rule.

## Recommendations

1. Record one pattern, connection option, and tier per workflow.
2. Justify in writing every custom integration component against the earlier options.
3. Set the synced connector access mode with the content owner before creating the connection.
4. Grant reverse-direction admin consent only after the integration record exists.
5. Send preview or undocumented multi-agent hand-offs to section 11 first.

## Diagrams

### D-08-03 – Choosing an integration pattern

**Tier**: generic

```mermaid
flowchart TD
  N["Workflow need"] --> D{"Who consumes the data?"}
  D -- "Own app or other AI tool" --> R["Reverse direction: delegated identity, record before consent"]
  D -- "Assistant or agent" --> Q1{"Stays in the productivity suite?"}
  Q1 -- "Yes" --> A["In-app or built-in grounding"]
  Q1 -- "No" --> Q2{"Read only?"}
  Q2 -- "Yes" --> Q3{"May the data be indexed?"}
  Q3 -- "Yes, permissions mapped" --> B["Indexed connector"]
  Q3 -- "No" --> Q4{"Runs with the user's identity?"}
  Q2 -- "No: writes" --> Q4
  Q4 -- "Yes" --> C["Live connector, tool server, action, or delegated multi-step work"]
  Q4 -- "No: app-only" --> X["Higher-risk design: tier review"]
  B --> P["Connection option in preference order: 1 built-in, 2 platform-provider connector, 3 vendor-hosted after review, 4 own build"]
  C --> P
  X --> P
```

**Legend**: Diamonds are decisions; rectangles are patterns or outcomes; the bottom rectangle is the preference order for the connection option.

**Caption**: Supports choosing one integration pattern and its connection option for a workflow.

**Description**: Start with the workflow need. If the organization's own app or another AI tool consumes the data, the reverse-direction rule applies. Otherwise, work that stays in the productivity suite uses in-app work or built-in grounding. Read-only work on data that may be indexed with mapped permissions uses an indexed connector. Writes, and data that may not be indexed, need the user's identity: then a live connector, tool server, action, or delegated multi-step work; an app-only design is higher risk and needs the tier review. The connection option then follows the preference order: built-in, platform-provider connector, vendor-hosted service after review, and only then an own build.

**Sources**: [S-163], [S-164], [S-331], [S-334]

### D-08-04 – Integration patterns in Microsoft 365

**Tier**: product-specific

![Diagram of integration patterns: a synced Copilot connector indexes a line-of-business system into the Microsoft Graph index, Microsoft 365 Copilot reads a line-of-business system live as the user through a federated connector, Copilot Cowork calls a vendor-hosted MCP server directly, Copilot calls a custom integration component on Azure Container Apps through Azure API Management, the agent action writes to the system after the user confirms, and an organization app calls the Work IQ API or Copilot Retrieval API with delegated identity from Microsoft Entra ID.](./diagrams/integration-patterns.drawio.svg)

**Steps**:

1. A synced Copilot connector indexes items from a line-of-business system, with their access control lists, into the Microsoft Graph index.
2. A federated connector reads a line-of-business system live as the user.
3. Copilot Cowork calls a vendor-hosted remote MCP server directly, outside the Microsoft 365 service boundary.
4. Microsoft 365 Copilot calls a custom integration component on Azure Container Apps through Azure API Management, the central API gateway (dashed hop).
5. After the user confirms, the agent action writes to the line-of-business system through the custom integration component.
6. An organization app calls the Work IQ API or Copilot Retrieval API with the user's delegated identity from Microsoft Entra ID (dashed); a non-Microsoft AI tool uses the same path only after a vendor review (dashed).

**Legend**: Boundary boxes show trust scopes; numbered markers match the Steps list; dashed connectors are unnumbered supporting flows. Official Microsoft Entra ID icon [S-003]; official Azure API Management and Container Apps icons [S-005], shown as the organization's choice, not a Microsoft requirement. Generic Microsoft 365 glyphs [S-002] show Microsoft 365 Copilot, Copilot Cowork, and the Microsoft Graph index (no official icon), the apps, and the line-of-business systems; Work IQ and the vendor-hosted MCP server have no official icon and are labeled neutral shapes.

**Caption**: Shows where each pattern processes data, which identity it uses, and where calls leave the Microsoft 365 service boundary.

**Description**: The Microsoft 365 service boundary holds Microsoft 365 Copilot, Copilot Cowork, the Microsoft Graph index, Work IQ with the Copilot Retrieval API, and Microsoft Entra ID. A synced connector indexes one line-of-business system; a federated connector reads another live as the user. Cowork calls a vendor-hosted MCP server directly in the vendor services box. Copilot calls a custom integration component in the organization's Azure subscription through the central API gateway, and after the user confirms, the component writes to the system. In the other apps box, an organization app and, after a vendor review, a non-Microsoft AI tool call the Work IQ API or Retrieval API with delegated identity.

**Sources**: [S-002], [S-003], [S-005], [S-125], [S-163], [S-164], [S-257], [S-334], [S-340], [S-350]

## Security, governance, and measurement implications

- Pattern, identity, and connection option are tier approval evidence ([Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)); controls come from the [control baseline](../05-security-compliance-responsible-ai/control-baseline.md).
- Every integration is in the [one inventory](./integration-operations.md); availability and consumption feed [Measurement and KPIs](../09-measurement-kpis/index.md).

## Known limitations and status

- Not documented by Microsoft (verified 2026-11-20): synced connector connection and item quotas [S-332]; federated connector processing location [S-164]; agent-to-agent hand-off in Cowork; MCP host limits outside Cowork [S-137]. Foundry publishing to Copilot has no status label [S-344].
- Learn conflict (verified 2026-11-20): the connectors overview calls federated connectors read-only [S-163]; the federated connectors page documents write tools that need user approval [S-164]. The North Star governs write tools as actions.

## Deferred detail

- Covered in [Evaluation criteria](../11-continuous-evaluation/evaluation-criteria.md).
- Deferred: Organization-specific pattern decisions per integration (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Integration and workflows overview](./index.md)
- [Reference designs](./reference-designs.md)
- [Workflow design](./workflow-design.md)
- [Hosting architecture](./hosting-architecture.md)
- [Integration operations](./integration-operations.md)
- [Connectors and actions](../06-extensibility/connectors-and-actions.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-043] Work IQ overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-137] Configure Remote MCP Servers for Microsoft 365 Copilot Plugins: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/configure-plugin-mcp-servers
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-220] Release Notes for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/release-notes
- [S-257] Confirmation prompts for MCP and API plugins for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-confirmation-prompts
- [S-263] Custom Engine Agents for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-custom-engine-agent
- [S-269] Plan Licensing and Cost for Microsoft 365 Copilot Extensibility: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/cost-considerations
- [S-275] Microsoft 365 Copilot connectors FAQ: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/frequently-asked-questions
- [S-330] Prerequisites for deploying Copilot connectors: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/prerequisites
- [S-331] Manage access permissions for Copilot connectors: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/manage-access-permissions
- [S-332] Copilot connectors API limits: https://learn.microsoft.com/en-us/graph/connecting-external-content-api-limits
- [S-334] Work IQ API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/api-overview
- [S-335] Work IQ A2A overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/a2a/overview
- [S-336] Work IQ MCP overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/mcp/overview
- [S-337] Work IQ API permissions: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/permissions
- [S-338] Work IQ general availability: https://www.microsoft.com/en-us/licensing/news/work-iq-general-availability
- [S-339] Microsoft 365 Copilot APIs overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/copilot-apis-overview
- [S-340] Microsoft 365 Copilot Retrieval API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/ai-services/retrieval/overview
- [S-341] Microsoft 365 Copilot Retrieval API pay-as-you-go consumption (preview): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/ai-services/retrieval/paygo-retrieval
- [S-342] Security and authentication for Microsoft 365 Copilot APIs: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/copilot-apis-security-authentication
- [S-343] Bring custom engine agents to Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/bring-agents-to-copilot
- [S-344] Publish agents to Microsoft Copilot and Teams: https://learn.microsoft.com/en-us/azure/foundry/agents/how-to/publish-copilot
- [S-346] Connect to other agents from a declarative agent: https://learn.microsoft.com/en-us/plugins/declarative-agent-connected-agent
- [S-347] Set up Work IQ in ChatGPT: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/work-iq/chatgpt-plugin
- [S-350] Overview of MCP servers in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/mcp-server-overview
