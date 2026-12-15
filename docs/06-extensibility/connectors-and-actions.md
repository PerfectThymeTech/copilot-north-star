---
title: Connectors and actions
section: 06-extensibility
status: foundation
audience: [maker/developer, enterprise architect, security and compliance reviewer, platform owner]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: The pattern, hosting, and identity tables must sit together so a developer and a reviewer can choose a connection, its authentication, and its runtime owner in one pass.
---

# Connectors and actions

## Summary

Extensions reach data and systems through four patterns: synced Copilot connectors (indexed), federated Copilot connectors (live), Cowork connectors (remote MCP servers), and API actions in declarative agents. The pattern decides permissions, freshness, where data is processed, and who runs the runtime. This page compares the patterns, sets the North Star MCP server hosting default, prefers user-delegated sign-in with vault-stored credentials, and states identity and data protection per extension type. Calls to remote MCP servers and APIs leave the Microsoft 365 service boundary; vendor-hosted runtimes need the vendor review in [Extension threat model](./extension-threat-model.md).

## Purpose and audience

Makers and developers choose a pattern and authentication; enterprise architects review data flows; security and compliance reviewers check identity and data protection; platform owners approve MCP server hosting. Copilot Studio is out of scope.

## Key considerations

### Connection patterns compared

| Pattern | Permissions | Freshness | Data processed | Runtime owner | Status |
|---|---|---|---|---|---|
| Synced Copilot connector | Item access lists [S-163]; incremental crawls skip permission updates [S-274] | Scheduled crawls; within-day repeat interval of 15 minutes to 12 hours [S-274] | Microsoft Graph index, tenant region [S-275] | AI Administrator deploys [S-274] | No preview label |
| Federated Copilot connector | User's own credentials [S-164] | Live [S-164] | Source system; location not documented by Microsoft | Source owner; Global or AI Administrator adds custom ones [S-260] | Write tools "Needs approval" [S-164] |
| Cowork connector (remote MCP server) | Server's scheme [S-137] | Live; under 30 seconds per call [S-125] | Server's host [S-137] | Service owner [S-137] | Confirmation rolling out for non-Microsoft servers [S-125] |
| API action in a declarative agent | Per scheme [S-138] | Live | API's host | API owner | Agent action only [S-267] |

Status verified 2026-11-19. Learn conflict: the federated connectors overview says write tools default to "Needs approval" [S-164], while the Copilot connectors overview still calls federated connectors read-only [S-163]; the North Star governs write tools as actions. Connector availability changes take up to 10 minutes [S-260].

### North Star MCP server hosting

North Star default, adjustable. Tier criteria and approvers: [risk tiers](../04-governance-operating-model/risk-tiers.md). Where and how organization-hosted servers run: [Hosting architecture](../08-integration-workflows/hosting-architecture.md).

| Host | Allowed tiers | Condition |
|---|---|---|
| Organization-hosted (platform team or a named application owner) | Low, Medium, High | Owner and support contact in the governance record; credentials in a vault |
| Vendor-hosted | Medium and High only | Vendor review passed ([Extension threat model](./extension-threat-model.md)); never below Medium |
| Individual maker or ad hoc | None | Not allowed; development tunnels only for local testing [S-135] |

A plugin that depends on a personal maker MCP server is not approved until the server moves to an organization-hosted or reviewed vendor-hosted runtime. Servers need public HTTPS with TLS 1.2 or later [S-137]; Cowork needs Streamable HTTP [S-125]. The server owner versions the server and notifies plugin owners before changing tools; a changed tool list triggers recertification ([lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md)).

Before deploying an MCP server, use [Consent and evidence](../05-security-compliance-responsible-ai/identity-baseline.md#consent-and-evidence) to verify tenant-wide consent separately from registration [S-084].

### Authentication and authorization patterns

- Plugin packages (`agentConnectors`): `None`, `OAuthPluginVault`, `ApiKeyPluginVault` (Learn conflict, verified 2026-11-19: not yet in Cowork per [S-125], listed as supported in Cowork per [S-126]), dynamic client registration (Cowork only), `AzureKeyVault` (app manifest 1.29 or later), `ConnectionVault` (developer preview, verified 2026-11-19) [S-137], [S-125]. Credentials sit in a vault referenced by `referenceId`, never in the manifest; Entra-protected servers use static OAuth registration [S-137].
- Declarative agent actions: MCP plugins support Entra SSO, OAuth 2.0, dynamic client registration, or none; API plugins support Entra SSO, OAuth 2.0, API keys, or none [S-138].
- North Star preference: user-delegated Entra SSO or OAuth 2.0 with vault-stored credentials; application identity or API keys only with least privilege, a named owner, and rotation; `None` only for public read-only data. Configure identities with [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md).

### Confirmation for actions

Copilot asks the user before first sending data to a plugin, and tools that modify data require confirmation. MCP tools set `readOnlyHint`; API operations can force confirmation with `x-openai-isConsequential` [S-257]. Cowork confirms when `readOnlyHint` is false or `destructiveHint` is true and treats unannotated tools as destructive [S-125]. Annotate every tool; never mark a data-modifying tool read-only.

### Identity and data protection by extension type

Microsoft Entra Agent ID status verified 2026-11-19.

| Extension type | Run-time identity | Data protection |
|---|---|---|
| Skill | User, inside the host | Copilot Chat skill files keep labels [S-133] |
| Synced or federated connector | Crawl credential [S-274], user at query; federated: user [S-164] | Index in tenant region [S-275] |
| Cowork connector, API or MCP action | User-delegated or application, per scheme [S-138] | Sent data leaves the boundary [S-252] |
| Declarative or no-code agent | User; Agent ID not documented by Microsoft | `sensitivity_label` property [S-139]; no agent-specific DLP documented [S-101] |
| Custom-engine agent (Agents SDK) | Organization-managed; Agent ID not documented by Microsoft | Organization's controls ([Extension types](./extension-types.md)) |
| Agent extended with the Agent 365 SDK | Entra-backed agent identity [S-254], [S-116] | Agent DLP [S-081] |

The Purview DLP location "Microsoft Copilot, Copilot Chat, and Copilot Cowork" blocks prompts with sensitive information and labeled content from processing [S-101]. Configure labels and DLP with [Data protection](../05-security-compliance-responsible-ai/data-protection.md) and extension controls with [Agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md). Licensing: registry inventory, basic governance actions, and tenant-wide control of which tools (plugins, skills, connectors, and Microsoft MCP servers) Copilot and Microsoft platform agents can access are included with Microsoft 365 plans, and agent DLP needs Agent 365 or Microsoft 365 E7; the service description doesn't list tenant-wide control of non-Microsoft MCP servers (verified 2026-11-25) [S-081] ([Licensing and cost](../03-licensing-and-cost/index.md)).

### Connector data leaving the service boundary

Externally hosted services remain responsible for their own identity, permission, privacy, and compliance, and a plugin grants no access a user doesn't already have [S-252]. Every call to a remote MCP server or API sends prompt-derived data to that service under its owner's terms. Record each flow, owner, and authentication in the governance record.

## Recommendations

1. Pick the pattern by job: synced connector for searchable content, federated connector for live lookups, Cowork connector or API action to act. Check the connector's permissions against [Consent and evidence](../05-security-compliance-responsible-ai/identity-baseline.md#consent-and-evidence) and route any admin consent request before deployment.
2. Host MCP servers with the platform team or a named application owner; vendor-hosted servers only at Medium or High after the vendor review.
3. Authenticate with Entra SSO or OAuth 2.0 and vault-stored credentials; justify every application identity.
4. Annotate every MCP tool and test confirmation in each target host.
5. Schedule daily full crawls to refresh permissions. The [initial Copilot connector configuration guide](./connector-configuration-guide.md) covers the weekly exception for large or rate-limited sources that cannot sustain daily crawls.

## Diagrams

### D-06-09 – Choosing a connection pattern

**Tier**: generic

```mermaid
flowchart TD
    A["Need for data or an action"] --> Q1{"Must the extension act on a system?"}
    Q1 -- "No: ground answers" --> Q2{"Can content be copied into the index?"}
    Q2 -- "Yes" --> S["Indexed connector"]
    Q2 -- "No: live only" --> F["Live connector with user identity"]
    Q1 -- "Yes" --> Q3{"Where does it run?"}
    Q3 -- "Task assistant package" --> M["Remote tool server"]
    Q3 -- "Agent" --> P["API or tool action"]
    M --> H{"Who hosts the runtime?"}
    P --> H
    H -- "Organization" --> O["Allowed at any tier"]
    H -- "Vendor" --> V["Vendor review; Medium or High"]
    H -- "Individual maker" --> X["Not allowed"]
```

**Legend**: Diamonds are decisions; rectangles are patterns or outcomes.

**Caption**: Supports choosing between grounding and acting, indexed and live access, and an allowed runtime host.

**Description**: Start with the need. If the extension only grounds answers and the content can be indexed, use an indexed connector; if data must stay in the source, use a live connector with the user's identity. If it must act, a task assistant package uses a remote tool server and an agent uses an API or tool action. Then check the host: organization-hosted runtimes are allowed at any tier, vendor-hosted runtimes need a vendor review and Medium or High tier, and runtimes run by individual makers are not allowed.

**Sources**: [S-163], [S-164], [S-137], [S-267].

### D-06-10 – Connectors, MCP servers, and the Microsoft 365 service boundary

**Tier**: product-specific

![Diagram of connection patterns: a synced Copilot connector indexes a line-of-business system into the Microsoft Graph index, Microsoft 365 Copilot reads the system live through a federated connector with the user's identity, Copilot Cowork calls an organization-hosted remote MCP server through Azure API Management with a Microsoft Entra sign-in, Cowork asks the user to confirm write tools, and a call to a vendor-hosted MCP server leaves the Microsoft 365 service boundary](./diagrams/connectors-and-actions.drawio.svg)

**Steps**:

1. A synced Copilot connector crawls the line-of-business system and indexes items with their access control lists into the Microsoft Graph index, which Microsoft 365 Copilot grounds on (dashed).
2. A federated Copilot connector fetches live data from the system with the user's own identity.
3. Copilot Cowork calls the organization-hosted remote MCP server through Azure API Management, authenticated with the user's Microsoft Entra ID sign-in (dashed); the server reads secrets from Azure Key Vault and acts on the system (dashed).
4. Before a data-modifying tool runs, Cowork asks the user to confirm.
5. A call to a vendor-hosted MCP server sends data outside the Microsoft 365 service boundary, under the vendor's terms.

**Legend**: Boundary boxes show scopes; the Microsoft 365 service boundary holds Copilot, the index, and Microsoft Entra; numbered markers match the Steps list; dashed connectors are unnumbered supporting flows. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003], Azure [S-005]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Shows where each connection pattern processes data, which identity it uses, and where data leaves the boundary.

**Description**: Inside the Microsoft 365 service boundary sit Microsoft 365 Copilot, Copilot Cowork, the Microsoft Graph index, and Microsoft Entra ID. A synced connector indexes the line-of-business system; a federated connector reads it live as the user. Cowork calls an organization-hosted MCP server through API Management with the user's Entra sign-in, asks the user before write tools run, and any call to a vendor-hosted MCP server leaves the boundary.

**Sources**: [S-002], [S-003], [S-005], [S-125], [S-137], [S-163], [S-164], [S-257], [S-274], [S-558], [S-559].

## Security, governance, and measurement implications

Pattern, hosting, and authentication choices are approval evidence ([Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)). Threats are in [Extension threat model](./extension-threat-model.md); blocking is in [Publishing and catalog](./publishing-and-catalog.md). MCP server counts by host feed [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- MCP tool-level control is rolling out; the Requests tab is preview (verified 2026-11-19) [S-084].
- Federated connector processing location and Entra Agent ID for declarative and custom-engine agents: not documented by Microsoft (verified 2026-11-19).
- Learn conflicts (verified 2026-11-19): federated write tools [S-163], [S-164]; Cowork API-key authentication [S-125], [S-126].

## Deferred detail

- Azure hosting architecture for custom-engine agents and MCP servers: [Hosting architecture](../08-integration-workflows/hosting-architecture.md)
- Worked connector examples: [Reference designs](../08-integration-workflows/reference-designs.md) and [Worked examples](../08-integration-workflows/worked-examples.md)
- Initial setup and access checks: [Connector configuration guide](./connector-configuration-guide.md)
- Deferred: Only vendor-specific connector steps (deepen in the organization's connector annex)

## Related sections

- [Extensibility overview](./index.md)
- [Extension threat model](./extension-threat-model.md)
- [Build standard](./build-standard.md)
- [Publishing and catalog](./publishing-and-catalog.md)
- [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md)
- [Data protection](../05-security-compliance-responsible-ai/data-protection.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-116] What is Microsoft Entra Agent ID?: https://learn.microsoft.com/en-us/entra/agent-id/what-is-microsoft-entra-agent-id
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-126] Manage plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-manage-plugins
- [S-133] Build skills for Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/build-copilot-chat-skills
- [S-135] Test and validate your plugin for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/validate-plugin
- [S-137] Configure Remote MCP Servers for Microsoft 365 Copilot Plugins: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/configure-plugin-mcp-servers
- [S-138] Configure authentication for MCP and API plugins in agents in Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-authentication
- [S-139] Declarative agent schema 1.9 for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/declarative-agent-manifest-1.9
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-252] Plan Data, Privacy, and Security for Microsoft 365 Copilot Extensibility: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/data-privacy-security
- [S-254] Understand Agents in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-agent-store
- [S-257] Confirmation prompts for MCP and API plugins for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-confirmation-prompts
- [S-260] Set up custom federated connectors - Microsoft 365 Copilot connectors: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/set-up-custom-federated-connectors
- [S-267] MCP and API plugins for declarative agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-plugins
- [S-274] Deploy connectors in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/deployment-overview
- [S-275] Microsoft 365 Copilot connectors FAQ: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/frequently-asked-questions
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
