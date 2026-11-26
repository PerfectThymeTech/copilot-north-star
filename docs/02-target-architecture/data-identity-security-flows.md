---
title: Data, identity, and security flows
section: 02-target-architecture
status: foundation
audience: [security and compliance reviewer, enterprise architect, platform owner, operations and support]
last-reviewed: 2026-11-26
diagram-style: reference
length-justification: The seven boundaries, the connected services, the five flows, and AI outside the platform belong on one page so a reviewer sees every place data leaves the core boundary.
---

# Data, identity, and security flows

## Summary

This page shows how data, identity, and actions flow across the platform's seven trust boundaries, and which control families apply at each. It names the Microsoft-connected services that process prompts outside the core Microsoft 365 service boundary, each with its processor role and EU Data Boundary status, and traces five reference flows from the user to the systems they touch. It also shows where users reach Copilot and Cowork, and the AI outside the platform that the Control plane discovers, governs, or blocks. Zero Trust and least privilege are the default posture. Control configuration stays in section 05, and connection mechanics in section 08.

## Purpose and audience

The security and compliance reviewer uses this page to see every boundary a flow crosses, and the control families applied there, before approving a stage or a design. The enterprise architect places new flows against the boundaries, the platform owner sees which settings decide where data goes, and operations and support sees which signals feed detection.

## Key considerations

![Illustration of nested trust boundaries around a user on a device, with data flowing outward through each boundary to external systems, and Microsoft Intune, Microsoft Entra ID, Microsoft Entra Internet Access, Microsoft Purview, and Microsoft Defender XDR along the way.](./images/trust-boundaries.svg)

*Illustrative; the diagrams on this page are authoritative.*

### Data, identity, and security flows: default posture

Zero Trust and least privilege are the default: every request is verified by identity, device, and app; access is scoped to what the user or agent needs; and Copilot and Cowork return only what the user can reach. Configuration: [identity and access](../05-security-compliance-responsible-ai/identity-and-access.md) and the [security control baseline](../05-security-compliance-responsible-ai/control-baseline.md).

### Data, identity, and security flows: trust boundaries

| Boundary | Contains | Control families (05) |
|---|---|---|
| User devices and client surfaces | Managed devices; the Microsoft Copilot app, Microsoft 365 apps, Edge, Windows, and mobile | [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md); [data protection](../05-security-compliance-responsible-ai/data-protection.md) |
| Microsoft 365 service boundary, with the EU Data Boundary where it applies | The experiences, Microsoft Graph, Work IQ, and Microsoft 365 content | [Data protection](../05-security-compliance-responsible-ai/data-protection.md); [oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md); [responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md); [compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| Tenant | Identities, Copilot settings, spending policies, registries, and Purview and Defender policies | [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md); [agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md); audit in [compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| Microsoft-connected services | Optional AI model providers, web search grounding, and Cowork browsing | Data residency and processor roles in [compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| The organization's Azure subscription | Custom integration components, custom-engine agents, the central API gateway, and secrets | [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md); [agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md); [threat protection](../05-security-compliance-responsible-ai/threat-protection.md) |
| External and vendor-hosted systems | SaaS, vendor-hosted MCP servers, and on-premises systems of record | [Agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md); [data protection](../05-security-compliance-responsible-ai/data-protection.md); [incident response](../05-security-compliance-responsible-ai/incident-response.md) |
| AI outside the platform | Unsanctioned AI apps, local agents, other AI platforms, and third-party agents | [Threat protection](../05-security-compliance-responsible-ai/threat-protection.md); [data protection](../05-security-compliance-responsible-ai/data-protection.md) |

### Data, identity, and security flows: Microsoft-connected services

Each service has its processor role as Microsoft documents it. Defaults and settings are named, not configured; the North Star defaults and turn-off rules are in [compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md).

| Service | Processor role | EU Data Boundary | Default and control | Detail |
|---|---|---|---|---|
| Anthropic models | Microsoft subprocessor; "with Data Retention" variants are a separate opt-in under Anthropic's terms [S-231] | Excluded until they join, starting December 2026 [S-238] | Microsoft: on in the commercial cloud, off in the EU, EFTA, and UK; North Star: on; AI providers setting | [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| OpenAI-operated models | Microsoft subprocessor; Azure OpenAI models operated by Microsoft are unaffected [S-549] | Included; excluded from in-country processing commitments [S-549] | Microsoft: on since 2026-07-24 unless set to "No users"; North Star: on; AI providers setting | [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| SpaceXAI models, for Cowork | Independent processor; Product Terms, DPA, residency, SLA, and Customer Copyright Commitment don't apply [S-550] | Not covered | Microsoft: off, opt-in; North Star: off until evaluated | [Model evaluation](../11-continuous-evaluation/model-evaluation.md) |
| Web search grounding | Microsoft as controller: Bing gets a generated query and the client IP, not the user's identity [S-230] | The DPA and the EU Data Boundary don't apply to generated queries [S-230] | Microsoft: on; North Star: on, with DLP for sensitive prompts | [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| Cowork browsing | Not documented by Microsoft (verified 2026-11-26); runs in the user's local Edge [S-115] | Not documented by Microsoft (verified 2026-11-26) | Microsoft: off; North Star: on, under device and browsing policies | [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |

### Data, identity, and security flows: client surfaces and managed devices

Users reach Copilot and Cowork through the client surfaces in the [catalog](./logical-architecture.md). Conditional Access targets the Office 365 app group, which contains the Copilot platform apps, and must permit the Cowork host app [S-113]. Microsoft Copilot on iOS and Android is an Intune app protection app [S-542], and the Edge management service controls Copilot features in the browser [S-543]. Configuration and network requirements: [identity and access](../05-security-compliance-responsible-ai/identity-and-access.md), the section 08 [identity runbook](../08-integration-workflows/identity-runbook.md), and the [network runbook](../08-integration-workflows/network-runbook.md).

### Data, identity, and security flows: reference flows

| Flow | Boundaries crossed | Controls applied |
|---|---|---|
| Grounding a Copilot answer [S-022] | User devices to the Microsoft 365 service boundary; tenant policies apply | Identity and access; data protection (labels, DLP); oversharing remediation; audit |
| A Cowork action with approval [S-021] | User devices to the service boundary, then to a business system through a connector; the user approves sensitive actions | Identity and access; agent and extension security (approval); data protection; audit |
| A plugin calling a remote MCP server | The service boundary to an external vendor | Agent and extension security (vendor review, tool control, confirmation); data protection; threat protection |
| A custom-engine agent hosted on Azure | User devices and the service boundary to the organization's Azure subscription, then to systems of record | Identity and access (on-behalf-of, managed identities, agent identity); agent and extension security; threat protection; audit |
| Telemetry flowing to measurement | The service boundary and the tenant to the organization's measurement data store | Audit; data protection; [measurement privacy](../09-measurement-kpis/measurement-privacy.md) |

Each control family links its section 05 page in the trust boundaries table.

### Data, identity, and security flows: AI outside the platform

These entries sit at the edge of the architecture; the Control plane discovers, governs, or blocks them, through the building blocks named first in each row ([catalog](./logical-architecture.md#logical-architecture-control-plane)). Copilot Studio is out of scope and appears here only as a scope label.

| Entry | Discovered, governed, or blocked by | Status | Detail |
|---|---|---|---|
| Unsanctioned AI apps and sites | Threat protection and incident response, managed devices, and data protection: Defender for Cloud Apps discovery, with blocking on Defender for Endpoint devices [S-546]; Global Secure Access Shadow AI discovery [S-325]; Edge for Business inline DLP [S-547]; Endpoint DLP paste restrictions [S-552]; DSPM for AI for other AI apps [S-548] | GA; Edge clipboard and screen capture protection preview (2026-11-26) | [Threat protection](../05-security-compliance-responsible-ai/threat-protection.md); [Data protection](../05-security-compliance-responsible-ai/data-protection.md) |
| Local agents and other AI platforms | Agent and extension lifecycle and security, and threat protection and incident response: Agent 365 Shadow AI, which needs Microsoft 365 E5 and Defender for Endpoint [S-544]; Defender for Endpoint local agent discovery [S-545] | Shadow AI preview (Frontier); local agent discovery GA (2026-11-26) | [Threat protection](../05-security-compliance-responsible-ai/threat-protection.md) |
| Third-party agents | Agent and extension lifecycle and security: Microsoft Agent 365 connected platforms: read-only registry sync [S-443], [S-081] | Sync GA; observability preview (2026-11-26) | [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md) |

## Recommendations

1. Review every new flow against the seven boundaries, and name the control family that applies at each crossing.
2. Keep the Microsoft-connected services at their North Star defaults, and record any turn-off with its documented reason.
3. Require Conditional Access with compliant devices for every client surface, and permit the Cowork host app explicitly.
4. Discover and block unsanctioned AI apps before broad rollout, and point users to Copilot instead.
5. Register third-party agents in Microsoft Agent 365, so they're inventoried with the platform's own agents.

## Diagrams

### D-02-13 – Trust boundaries and flows

**Tier**: generic

```mermaid
flowchart LR
  subgraph DEV["User devices and client surfaces"]
    U["User on a managed device"]
  end
  subgraph SVC["Microsoft 365 service boundary"]
    EXP["Copilot and Cowork"]
    GR["Microsoft Graph and Work IQ"]
    subgraph TEN["Tenant"]
      POL["Identity, policies, registries, audit"]
    end
  end
  MCS["Microsoft-connected services"]
  subgraph AZ["Organization's Azure subscription"]
    CEA["Custom-engine agents and integration components"]
  end
  EXT["External and vendor-hosted systems"]
  AIO["AI outside the platform"]
  MDS["Measurement data store"]
  U -->|"1 grounding: identity, data protection"| EXP
  EXP --> GR
  EXP -->|"2 Cowork action with approval"| EXT
  EXP -->|"3 plugin to remote MCP: vendor review, tool control"| EXT
  EXP -->|"4 custom-engine agent: on-behalf-of"| CEA
  CEA --> EXT
  EXP -.->|"where enabled: processor role"| MCS
  POL -.->|"controls"| EXP
  POL -->|"5 telemetry: audit, measurement privacy"| MDS
  POL -.->|"discover, govern, block"| AIO
```

**Legend**: Boxes are trust boundaries, with the tenant nested in the Microsoft 365 service boundary; rectangles are parts of the platform or systems around it; numbered arrows are the five reference flows with the control families that apply; dashed arrows are controls and optional processing.

**Caption**: Supports deciding which trust boundaries a flow crosses and which control families must apply on the way.

**Description**: A user on a managed device grounds a Copilot answer under identity and data protection controls (flow 1); Copilot and Cowork ground through Microsoft Graph and Work IQ. A Cowork action with approval (flow 2) and a plugin calling a remote MCP server under vendor review and tool control (flow 3) reach external and vendor-hosted systems. A custom-engine agent in the organization's Azure subscription acts on behalf of the user (flow 4) and reaches external systems. Where enabled, Microsoft-connected services process prompts under their processor role. The tenant's identity, policies, registries, and audit control the experiences, send telemetry to the measurement data store under measurement privacy (flow 5), and discover, govern, or block AI outside the platform.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-060, DR-061, DR-134); no product facts.

### D-02-14 – Security flows in Microsoft products

**Tier**: product-specific

![Diagram of security flows in Microsoft products: a user on a managed device with Microsoft Intune and Microsoft Edge signs in through Microsoft Entra ID with Conditional Access; Microsoft 365 Copilot and Copilot Cowork ground through Microsoft Graph and Work IQ under Microsoft Purview labels and DLP; Cowork asks before sensitive actions; a plugin calls a remote MCP server in external systems; a custom-engine agent in the organization's Azure subscription, with Azure API Management, Microsoft Foundry, and Azure Key Vault, uses its own identity and secrets; optional AI model providers, web search, and Cowork browsing process prompts in Microsoft-connected services; Defender for Cloud Apps and Edge controls discover or block AI outside the platform; Purview audit and Defender signals feed detection and measurement.](./diagrams/data-identity-security-flows.drawio.svg)

**Steps**:

1. A user on a managed device signs in; Conditional Access checks the device and app.
2. Copilot grounds only on content the user can access, honoring labels and DLP.
3. Cowork asks the user before sensitive actions.
4. A plugin calls a remote MCP server outside the boundary, under the vendor review and tool controls.
5. A custom-engine agent in the organization's Azure subscription uses its own identity and secrets.
6. Optional AI model providers, web search, and Cowork browsing process prompts outside the core boundary where enabled, each under its processor role as Microsoft documents it.
7. Defender for Cloud Apps and Edge controls discover or block AI outside the platform.
8. Purview audit and Defender signals feed detection and measurement.

**Legend**: Boundary boxes show the seven trust boundaries; numbered markers match the Steps list; unnumbered arrows are further connections. Icons: Microsoft Entra ID [S-003]; Microsoft Agent 365 from the Power Platform set [S-073]; Microsoft Intune, Azure API Management, Microsoft Foundry, and Azure Key Vault from the Azure set [S-005]; Microsoft 365 generic glyphs [S-002]: Phone Laptop for the user's managed device, Building Cloud for external systems, Globe for unsanctioned AI apps, Bot for local agents and other platforms, and Data Trending for detection and measurement. Microsoft Edge, Microsoft 365 Copilot, Copilot Cowork, Microsoft Graph, Work IQ, Microsoft Purview, Microsoft Defender XDR, AI model providers, web search, and Cowork browsing have no official icon and are labeled neutral shapes. Status: every building block is drawn alike; parts shown here that are preview, Frontier, beta, or rolling out: Managed devices (tenant restrictions v2 data plane preview, verified 2026-11-20); Identity and access (agent risk conditions preview, verified 2026-11-20); Data protection (DLP for prompts with sensitive information types preview, verified 2026-11-18); Threat protection and incident response (Defender detection of threats to AI agents preview, verified 2026-11-24); Agent and extension lifecycle and security (tool-level MCP control rolling out, verified 2026-11-19); Custom integration components (some MCP hosting options preview, verified 2026-11-20); Remote MCP servers (tool-level control rolling out, verified 2026-11-23); Measurement data foundation (API beta, export preview, verified 2026-11-24); unsanctioned AI apps (Edge clipboard and screen capture protection preview, verified 2026-11-26); local agents and other AI platforms (Agent 365 Shadow AI Frontier preview, verified 2026-11-26). All statuses and dates are in the [catalog](./logical-architecture.md) and the AI outside the platform table.

**Caption**: Shows where Microsoft products enforce controls along the reference flows, to support security and compliance approval of a stage or design.

**Description**: A user on a managed device with Microsoft Intune and Microsoft Edge signs in, and Microsoft Entra ID Conditional Access checks the device and app. In the Microsoft 365 service boundary, Microsoft 365 Copilot grounds through Microsoft Graph and Work IQ only on content the user can access, honoring Microsoft Purview labels and DLP; Copilot Cowork asks the user before sensitive actions. A plugin calls a remote MCP server in external systems under the vendor review and tool controls. A custom-engine agent in the organization's Azure subscription, behind Azure API Management with Microsoft Foundry and Azure Key Vault, uses its own identity and secrets. Where enabled, optional AI model providers, web search, and Cowork browsing process prompts in the Microsoft-connected services box, each under its processor role as Microsoft documents it. Defender for Cloud Apps and Edge controls discover or block unsanctioned AI apps, local agents, and other platforms. Purview audit and Defender signals feed detection and measurement, and Microsoft Agent 365 holds the agent registry in the tenant.

**Sources**: [S-002], [S-003], [S-005], [S-073]; North Star design ([decision log](../12-appendix/decision-log.md), DR-061, DR-095, DR-133, DR-134)

## Security, governance, and measurement implications

- Each boundary crossing needs its control family in place before a stage opens; the section 10 mandatory controls name which ones gate each stage ([capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md)).
- Turning a Microsoft-connected service off needs a documented reason approved by the AI council ([compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md)).
- Audit and detection signals from every boundary feed section 11 [detection rules](../11-continuous-evaluation/detection-rules.md) and the section 09 measures, aggregated under measurement privacy.

## Known limitations and status

- Claude and the EU Data Boundary: Microsoft pages say both "starting December 2026" and "by the end of 2026", and disagree on the default for new EU tenants (inconsistency, verified 2026-11-26) [S-231], [S-238].
- Cowork browsing: Microsoft documents neither whether page content goes to the model nor where inference runs, and What's new lists both Frontier and generally available entries (verified 2026-11-26) [S-115], [S-221].
- Where Bing processes web search queries: not documented by Microsoft (verified 2026-11-26) [S-230].
- The Purview page for other AI apps calls the new DSPM a preview version, while other pages treat it as current (inconsistency, verified 2026-11-26) [S-548].

## Deferred detail

- Deferred: Organization-specific data flow inventories and data protection impact assessments (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Target architecture overview](./index.md)
- [Logical architecture](./logical-architecture.md)
- [Solution architecture](./solution-architecture.md)
- [Integrations](./integrations.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md)
- [Identity runbook](../08-integration-workflows/identity-runbook.md)
- [Network runbook](../08-integration-workflows/network-runbook.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-022] Data, Privacy, and Security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-privacy
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-113] Office 365 App in Conditional Access reference: https://learn.microsoft.com/en-us/entra/identity/conditional-access/reference-office-365-application-contents
- [S-115] Copilot Cowork local browser tasks: https://learn.microsoft.com/en-us/copilot/cowork/cowork-local-browser
- [S-221] What's new in Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/whats-new
- [S-230] Data, privacy, and security for web search in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/manage-public-web-access
- [S-231] Claude models from Anthropic in Microsoft Online Services: https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor
- [S-238] Enable Claude models only for Copilot experiences in Microsoft 365 apps: https://learn.microsoft.com/en-us/copilot/implement/copilot-anthropic-apps
- [S-325] Shadow AI discovery: https://learn.microsoft.com/en-us/entra/global-secure-access/concept-shadow-ai-discovery
- [S-443] Connected platforms in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/connected-platforms
- [S-542] Supported Microsoft Intune apps: https://learn.microsoft.com/en-us/intune/app-management/ref-protected-apps
- [S-543] Configuring Copilot features (Microsoft Edge management service): https://learn.microsoft.com/en-us/deployedge/microsoft-edge-management-service-copilot-features
- [S-544] Understand Shadow AI in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-shadow-ai
- [S-545] Local AI agent discovery with Microsoft Defender for Endpoint: https://learn.microsoft.com/en-us/defender-endpoint/local-agent-discovery-overview
- [S-546] Cloud app discovery overview: https://learn.microsoft.com/en-us/defender-cloud-apps/set-up-cloud-discovery
- [S-547] Learn about Data Loss Prevention for Cloud Apps in Edge for Business: https://learn.microsoft.com/en-us/purview/dlp-browser-dlp-learn
- [S-548] Use Microsoft Purview to manage data security & compliance for other AI apps: https://learn.microsoft.com/en-us/purview/ai-other-apps
- [S-549] OpenAI as a subprocessor in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/implement/openai-subprocessor
- [S-550] Connect to SpaceXAI models (as an independent processor): https://learn.microsoft.com/en-us/copilot/implement/connect-to-ai-models
- [S-552] Help prevent leakage of sensitive content by restricting paste actions into browsers: https://learn.microsoft.com/en-us/purview/endpoint-dlp-create-policy-restrict-paste-in-browsers
