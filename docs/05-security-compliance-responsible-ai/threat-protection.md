---
title: Threat protection
section: 05-security-compliance-responsible-ai
status: foundation
audience: [security and compliance reviewer, operations and support, platform owner]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The protection, detection, and eight-scenario tables must sit together so a responder can map any AI threat to its control, detection, containment, and evidence.
---

# Threat protection

## Summary

Microsoft 365 Copilot has built-in defenses against prompt injection and jailbreak at each stage of a request and reports jailbreak detections to Microsoft Defender and audit [S-117]. This page maps eight AI threat scenarios for Copilot, Copilot Cowork, agents, and plugins to a preventive control, a detection capability with license and status, a containment action, and evidence. Most detections need Microsoft 365 E5; Defender real-time protection for agents needs Microsoft Agent 365 or Microsoft 365 E7 [S-081]. Response targets and containment steps are in [incident response](./incident-response.md).

## Purpose and audience

Security and compliance reviewers choose detections and evidence here, operations and support recognize threats and start containment, and platform owners configure preventive controls. Copilot Studio is out of scope.

## Key considerations

### Threat protection built into Copilot

| Stage | Built-in protection |
|---|---|
| Prompt ingress | Block lists and classifiers for prompt injection and jailbreak, hidden Unicode sanitization, DLP for prompts [S-117] |
| Grounding | DLP on labeled content, no grounding in spam, Restricted Content Discovery [S-117] |
| Web search | Domain exclusions for up to 1,000 sites; web search is on by default in commercial tenants [S-117], [S-230] |
| Response | Responsible AI classifiers, Safe Links (Defender for Office 365), citations [S-117] |
| Inbound email | Defender for Office 365 Plan 2 (E5; E3: built-in protections only) flags prompt injection as High confidence phishing [S-237] |

Jailbreak detections appear in the Microsoft Defender portal and as `JailbreakDetected` in `CopilotInteraction` audit records [S-117], [S-103]. Some protections depend on licensing, and Microsoft's prompt defense guidance does not name Cowork [S-117]. Cowork asks for explicit approval before sensitive actions, and "Don't ask again" applies only to the current conversation [S-119]; High-tier scenarios (see [risk tiers](../04-governance-operating-model/risk-tiers.md)) therefore rely on enforceable controls: DLP, access scoped through the spending policy and audience, plugin and MCP tool blocking, and audit review.

### Threat detection capabilities

Status verified 2026-11-18. Licensing detail: [purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md).

| Capability | Detects | License (fallback) | Status |
|---|---|---|---|
| Insider Risk Management "Risky AI usage" with Adaptive Protection | Sensitive prompts and responses; generative AI site visits | E5 (E3: weekly audit search) | GA [S-225], [S-236] |
| Communication Compliance | Risky Copilot and Copilot Chat interactions | E5 plus Copilot (E3: sampled audit review) | GA [S-226], [S-236] |
| Defender for Cloud Apps "Generative AI" category | Unsanctioned AI app use | E5 (E3: proxy logs, Edge DLP) | GA [S-120] |
| Defender real-time protection | Unsafe Agent 365 tool invocations (Default rule audits; custom rules block) | Agent 365 or E7, verified 2026-11-25 [S-081] (fallback: plugin and MCP tool blocking) | GA for Agent 365 tools [S-227] |
| Microsoft Security Dashboard for AI | Combined Defender, Entra, and Purview AI signals | Not documented by Microsoft (verified 2026-11-18) | Not stated [S-118] |
| Microsoft Sentinel (optional) | Correlation with non-Microsoft sources | Billed separately (fallback: Defender portal incidents) | GA [S-248], [S-249] |

Insider Risk Management and Communication Compliance are supported for Cowork [S-100]; Cowork-specific Defender coverage is not documented by Microsoft (verified 2026-11-18).

### Threat scenarios

| Scenario | Preventive control | Detection (license, status) | Containment | Evidence |
|---|---|---|---|---|
| 1. Prompt injection hidden in a shared document or web page | Built-in classifiers; web domain exclusions; DLP | Built-in classifiers (included, GA); Risky AI usage (E5, GA) | Block the agent or plugin; turn off Cowork browsing or web search | `CopilotInteraction` audit, activity explorer |
| 2. Jailbreak attempt by a user | Built-in jailbreak block lists | `JailbreakDetected` in Defender and audit (included); Communication Compliance (E5, GA) | Revoke sessions; remove Cowork access | `JailbreakDetected` audit records |
| 3. Cowork sends sensitive data to an external recipient | DLP for prompts and labeled files; spending policy and audience scope | Risky AI usage (E5, GA); DLP alerts (E5) | Remove Cowork access; revoke sessions | Audit, activity explorer, eDiscovery |
| 4. Overshared site exposes confidential files in answers | [Oversharing remediation](./oversharing-remediation.md); Restricted Content Discovery | DSPM data risk assessment (E5, GA); data access governance reports (Copilot license) | Restrict site access; fix permissions | DSPM assessment, audit |
| 5. Departing employee collects sensitive data with Copilot | Labels with encryption; least privilege | "Data theft by departing users" and Risky AI usage (E5, GA) | Revoke sessions; remove Cowork access | Audit, eDiscovery hold |
| 6. Ownerless or compromised agent keeps acting | Owner and sponsor required; tool scoping | Real-time protection (Agent 365, GA) | Block the agent or instance; revoke its credentials separately | Audit `AgentId`, Defender behaviors |
| 7. Plugin connects to a malicious MCP server | Publisher limits; MCP tool scoping | Real-time protection for onboarded MCP tools (Agent 365, GA) | Block the plugin, MCP server, or tool | Audit `AISystemPlugin`, Cowork plugin events |
| 8. User pastes confidential data into a consumer AI app | Edge for Business inline DLP; acceptable use | Defender for Cloud Apps discovery (E5, GA) | Mark the app Unsanctioned | Cloud discovery, activity explorer |

Sources: [S-117], [S-225], [S-226], [S-101], [S-106], [S-092], [S-227], [S-086], [S-084], [S-103], [S-100], [S-120], [S-233].

## Recommendations

1. Keep built-in protections, use Defender for Office 365 Plan 2 for email, and exclude untrusted domains from web search.
2. Turn on Risky AI usage with Adaptive Protection and Communication Compliance before the controlled pilot (E5); with E3, review audit records weekly in the operations review.
3. Unsanction generative AI apps with Defender for Cloud Apps, paired with Edge inline DLP.
4. Protect High-tier Cowork scenarios with the enforceable controls above, not user approvals.
5. Start Defender real-time protection with the Default audit rule, then add blocking rules for High-tier agents (Agent 365).
6. Rehearse each scenario's containment with [incident response](./incident-response.md) quarterly.

## Diagrams

### D-05-13 – Attack path with control points

**Tier**: generic

```mermaid
flowchart LR
    S["Untrusted content (mail, file, web page)"] --> I{"Ingress filters"}
    I -- "Detected" --> B1["Blocked and logged"]
    I -- "Passed" --> G{"Grounding and data policy"}
    G -- "Restricted" --> B2["Content withheld"]
    G -- "Allowed" --> P["Assistant proposes action"]
    P --> A{"User approval"}
    A -- "Declined" --> B3["Action stopped"]
    A -- "Approved" --> T{"Tool and egress policy"}
    T -- "Blocked" --> B4["Action blocked"]
    T -- "Allowed" --> X["Action runs"]
    X --> D["Monitoring detects risky use"]
    D --> C["Containment"]
```

**Legend**: Diamonds are control points; rectangles are outcomes or steps. A control that fails open passes the content to the next control point.

**Caption**: Supports deciding which control point stops each threat and where detection must catch what passes all of them.

**Description**: Untrusted content from mail, a file, or a web page passes ingress filters, which block and log detected injections. Grounding and data policy withhold restricted content. The assistant proposes an action, which the user approves or declines. Tool and egress policy blocks unsafe actions. If the action runs, monitoring detects risky use and triggers containment.

**Sources**: Facts only: [S-117], [S-119], [S-227].

### D-05-14 – Threat detection across Copilot, Purview, and Defender

**Tier**: product-specific

![Diagram of threat protection: injected content from mail, a shared document, or a web page reaches Microsoft 365 Copilot and Copilot Cowork, built-in classifiers and DLP check it, detections go to Purview audit, Insider Risk Management detects risky use, Defender XDR correlates alerts with Defender for Office 365 and Defender for Cloud Apps and optionally Microsoft Sentinel, and an analyst in operations and support investigates.](./diagrams/threat-protection.drawio.svg)

**Steps**:

1. Injected content in a shared document reaches Microsoft 365 Copilot or Cowork; dashed lines show mail and web pages doing the same.
2. Built-in classifiers and DLP check the prompt and grounding content and block known prompt injection and jailbreak.
3. Interactions and detections, including `JailbreakDetected`, are written to `CopilotInteraction` audit records.
4. Insider Risk Management detects risky AI use; Communication Compliance reviews interactions (dashed).
5. Alerts are correlated into incidents in Defender XDR, together with Defender for Office 365 and Defender for Cloud Apps alerts (dashed); Microsoft Sentinel is optional (dashed).
6. An analyst in operations and support investigates the incident.

**Legend**: Boundary boxes show the products; numbered markers match the Steps list; dashed lines are unnumbered parallel or optional flows. Icons ([icon register](../12-appendix/icon-register.md)): Azure [S-005]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Shows which product detects each stage of an AI attack and where alerts converge for investigation.

**Description**: Content sources are mail, shared documents, and web pages. Microsoft 365 Copilot and Cowork apply built-in classifiers and DLP. Microsoft Purview records interactions in audit, Insider Risk Management detects risky AI use, and Communication Compliance reviews interactions. Microsoft Defender correlates Purview, Defender for Office 365, and Defender for Cloud Apps alerts into Defender XDR incidents, optionally forwarded to Microsoft Sentinel, billed separately. An analyst in operations and support investigates.

**Sources**: [S-002], [S-005], [S-044], [S-103], [S-117], [S-225], [S-226], [S-237], [S-248], [S-249], [S-558], [S-559].

## Security, governance, and measurement implications

Detections feed [incident response](./incident-response.md); decision rights are in [decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md). Incidents by severity are measured in SEC-O in [Measurement](../09-measurement-kpis/kpi-catalog.md).

## Known limitations and status

- Defender real-time protection does not cover agents without Work IQ MCP integration [S-227].
- Defender for Office 365 targets exfiltration through URLs, system prompt discovery, and tool discovery, not every injected instruction [S-237].
- DLP blocking of external email is preview for Copilot and not supported for Cowork (verified 2026-11-18) [S-101].

## Deferred detail

- Threat models and red-team scenarios for skills and plugins are covered in [Extension threat model](../06-extensibility/extension-threat-model.md).
- Covered in [Detection rules](../11-continuous-evaluation/detection-rules.md).
- Deferred: Tenant-specific Defender and Purview alert policy configuration (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Security, compliance, and responsible AI overview](./index.md)
- [Incident response](./incident-response.md)
- [Agent and extension security](./agent-and-extension-security.md)
- [Data protection](./data-protection.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)

## References

- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-044] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot & Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/purview/ai-m365-copilot
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-092] SharePoint Advanced Management features in Microsoft Copilot licenses: https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-117] Microsoft Copilot prompt defense in depth: https://learn.microsoft.com/en-us/copilot/plan/copilot-prompt-defense-in-depth
- [S-118] Security for Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/security-microsoft-copilot
- [S-119] Application card: Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card
- [S-120] Manage generative AI apps: https://learn.microsoft.com/en-us/copilot/manage/manage-generative-ai-apps
- [S-225] Insider Risk Management policy templates: https://learn.microsoft.com/en-us/purview/insider-risk-management-policy-templates
- [S-226] Communication compliance for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/purview/communication-compliance-copilot
- [S-227] Real-time protection for AI agents: https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-real-time-protection
- [S-230] Data, privacy, and security for web search in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/manage-public-web-access
- [S-233] Block sharing with unmanaged AI apps in Microsoft Edge for Business: https://learn.microsoft.com/en-us/purview/dlp-create-policy-block-to-ai-via-edge
- [S-236] Microsoft Purview service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description
- [S-237] Prompt injection protection in Microsoft Defender for Office 365: https://learn.microsoft.com/en-us/defender-office-365/step-by-step-guides/prompt-injection-protection-defender-for-office-365
- [S-248] Plan costs and understand Microsoft Sentinel pricing and billing: https://learn.microsoft.com/en-us/azure/sentinel/billing
- [S-249] Incidents and alerts in the Microsoft Defender portal: https://learn.microsoft.com/en-us/defender-xdr/incidents-overview
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
