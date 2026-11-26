---
title: Agent and extension security
section: 05-security-compliance-responsible-ai
status: foundation
audience: [platform owner, security and compliance reviewer, maker/developer, enterprise architect]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The tier controls and evidence for agents and extensions stay together with the pointer to the section 11 test packs so a reviewer can approve an extension from one page.
---

# Agent and extension security

## Summary

Agents, plugins, skills, connectors, and MCP servers extend what Microsoft 365 Copilot and Copilot Cowork can reach, so each gets security checks scaled by its risk tier. Data sent outside the Microsoft 365 service boundary falls under the external service's terms and needs a vendor review. Admins control plugins, MCP servers, and MCP tools in Agents > Tools, per package rather than per skill. Custom Cowork skills are not validated by Microsoft. Microsoft Entra Agent ID gives agents identities with human sponsors; extending Entra security features to agents needs Microsoft Agent 365.

## Purpose and audience

Platform owners and security and compliance reviewers run these checks; makers prepare evidence; enterprise architects review data flows. Copilot Studio agents are out of scope.

## Key considerations

### Extension security checks by tier

North Star design; checks are cumulative across [risk tiers](../04-governance-operating-model/risk-tiers.md), and Prohibited requests are rejected at intake.

| Check | Low | Medium | High |
|---|---|---|---|
| Authentication | User's own Microsoft 365 sign-in | Microsoft Entra ID OAuth; no shared accounts | Agent identity with a sponsor where supported |
| Permissions and scopes | Read-only, user's own data | Least-privileged delegated scopes, reviewed | Write scopes justified; high-risk MCP tools off [S-084] |
| Data flows | Inside the Microsoft 365 service boundary | Documented; approved connectors or certified publishers [S-084] | Data-flow diagram; vendor review for every flow leaving the boundary |
| Publisher | Microsoft or your organization | Vendor review for third parties | Vendor review plus contract and data-processing terms |
| Secrets handling | None stored | No secrets in skill or plugin files | Managed vault, named owner, rotation |
| Logging | Copilot audit, automatic [S-103] | Owner reviews usage | Audit review plan; external service logs retained |

### Data leaving the service boundary

A plugin, connector, or remote MCP server that calls an external service sends data outside the Microsoft 365 service boundary. Treat that data as governed by the provider's terms (North Star rule): review the vendor, record the flow, and apply DLP to sensitive data. Approving or blocking a package or agent doesn't grant or revoke connected-service permissions or credentials [S-084], [S-086].

### Plugin, MCP server, and tool controls

- In the Microsoft 365 admin center, Agents > Tools, make each plugin package available to all users, no users, or specific users and groups, or block it; blocking a plugin also blocks its included agents [S-084].
- Settings apply to the package, not to each included skill, so a single skill inside a plugin can't be blocked; block the package [S-084].
- Blocking an MCP server disables all its tools. Individual tools can be turned off on supported MCP servers; tool-level control is rolling out (verified 2026-11-18) [S-084].
- Only the AI Administrator or Global Administrator manage Tools [S-084] ([roles](./identity-and-access.md)).
- Custom skills authored by users or your organization are not validated by Microsoft [S-119]; review each at its tier.

### Agent identities with Microsoft Entra Agent ID

- Agent ID is available to all Microsoft Entra customers [S-116]. An agent identity is a special service principal [S-246] and can have a sponsor, the human accountable for its lifecycle and access [S-093].
- Extending Entra security features to agents requires Microsoft Agent 365 (included in Microsoft 365 E7, add-on to E5) [S-116]. Governance needs E7, or Agent 365 with Entra ID P1 or Microsoft 365 E3 [S-093]; agent risk in Conditional Access also needs Entra ID P2 or E5 [S-244]. Licensing detail: [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md).
- Preview (verified 2026-11-18): lifecycle policies [S-245], agent risk in Conditional Access [S-244], overprivileged-agent detection [S-093].
- Agent-specific access reviews: not documented by Microsoft (verified 2026-11-18).
- Without Agent 365 (compensating control): owner and recertification records from [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md) and blocking in the registry on findings [S-086].

## Recommendations

1. Run the tier checks at intake and file results with the approval evidence.
2. Scope each new plugin and MCP server to a pilot group first.
3. Turn off write, delete, and payment tools on supported MCP servers unless a High-tier approval covers them.
4. Require a vendor review for every flow leaving the boundary, and revoke credentials at the service when you block an extension.
5. Assign a sponsor to every agent identity; with Agent 365, apply Conditional Access to agent identities.

## Diagrams

### D-05-07 – Extension review by risk tier

**Tier**: generic

```mermaid
flowchart TD
    A["Extension request"] --> T{"Risk tier"}
    T -- "Prohibited" --> X["Rejected at intake"]
    T -- "Low" --> L["Sign-in, read-only, inside the boundary"]
    T -- "Medium" --> M["Plus scoped permissions and vendor review"]
    T -- "High" --> H["Plus data-flow diagram, managed secrets, audit plan"]
    L --> R{"Checks passed?"}
    M --> R
    H --> R
    R -- "No" --> B["Blocked or returned to maker"]
    R -- "Yes" --> P["Published to a scoped audience"]
    P --> O["Monitored and recertified"]
    O -- "Finding" --> B
```

**Legend**: Diamonds are decisions; rectangles are checks or outcomes; checks are cumulative from Low to High.

**Caption**: Supports deciding which security checks an extension needs and what happens when one fails.

**Description**: An extension request gets a risk tier. Prohibited requests are rejected. Low requests need sign-in, read-only access, and data inside the boundary; Medium adds scoped permissions and a vendor review; High adds a data-flow diagram, managed secrets, and an audit plan. Failed checks block the extension or return it to the maker. Passed extensions are published to a scoped audience, monitored, and recertified; a later finding blocks them.

**Sources**: Facts only: [S-084], [S-119].

### D-05-08 – Extension security controls in Microsoft 365

**Tier**: product-specific

![Diagram of extension security: a maker submits a plugin, skill, or MCP server to Agents > Tools in the Microsoft 365 admin center, security checks run by risk tier, Microsoft Entra ID holds the agent identity and sponsor, the approved extension is published through the agent registry in Microsoft Agent 365 to a scoped audience, the plugin in use calls a remote MCP server outside the Microsoft 365 service boundary under the vendor's terms, and admins block the extension on a finding.](./diagrams/agent-and-extension-security.drawio.svg)

**Steps**:

1. A maker submits a plugin, skill, or MCP server to Agents > Tools.
2. Security checks run for the extension's risk tier.
3. Microsoft Entra ID holds the agent identity, with its sponsor.
4. The approved extension is published through the agent registry to a scoped audience (dashed: users in scope use it).
5. At run time, MCP calls leave the Microsoft 365 service boundary under the vendor's terms.
6. On a finding, admins block the plugin, MCP server, or tool, and the extension stops working.

**Legend**: Boundary boxes show scopes; the outer middle box is the Microsoft 365 service boundary; numbered markers match the Steps list; dashed connectors are unnumbered; official Microsoft Agent 365 icon from the Power Platform set [S-073] and Microsoft Entra ID icon [S-003]; the Microsoft 365 admin center, Copilot, and Cowork have no official icon and are shown as labeled boundary boxes; generic Microsoft 365 glyphs [S-002] show people, Agents > Tools, checks, and the plugin or agent in use; the remote MCP server is a labeled neutral shape.

**Caption**: Shows where extension checks, identities, publishing, and blocking happen, and where data leaves the boundary.

**Description**: On the left, a maker submits an extension, and users in scope use it. Inside the Microsoft 365 service boundary, the Microsoft 365 admin center holds Agents > Tools, the security checks by tier, and the agent registry; Microsoft Entra ID holds the agent identity and sponsor; and the plugin or agent runs in Copilot or Cowork. Its MCP calls go to a remote MCP server outside the boundary, under the vendor's terms. On a finding, admins block it from the registry.

**Sources**: [S-002], [S-003], [S-073], [S-082], [S-084], [S-116].

## Security, governance, and measurement implications

Check results feed [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md). Extension threats are in [Threat protection](./threat-protection.md) and blocking during incidents in [Incident response](./incident-response.md). Blocked extensions and overdue recertifications feed [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- A single skill inside a plugin package can't be blocked; tool-level MCP control is rolling out for supported servers (verified 2026-11-18) [S-084].
- Microsoft Defender real-time protection covers Agent 365 tool invocations through Work IQ and custom MCP (generally available) and Microsoft Foundry agents (preview) [S-227]; its detection, alerts, and tool-invocation blocking need Agent 365 or Microsoft 365 E7 (verified 2026-11-25) [S-081].
- Agent-specific access reviews: not documented by Microsoft (verified 2026-11-18).

## Deferred detail

- Threat model and vendor review: [Extension threat model](../06-extensibility/extension-threat-model.md).
- Covered in [Quality evaluation](../11-continuous-evaluation/quality-evaluation.md).
- Deferred: Organization-specific test cases for agents and extensions (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Security, compliance, and responsible AI overview](./index.md)
- [Identity and access](./identity-and-access.md)
- [Threat protection](./threat-protection.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)
- [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md)
- [Extensibility](../06-extensibility/index.md)

## References

- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-093] Governing Agent Identities - Microsoft Entra ID Governance: https://learn.microsoft.com/en-us/entra/id-governance/agent-id-governance-overview
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-116] What is Microsoft Entra Agent ID?: https://learn.microsoft.com/en-us/entra/agent-id/what-is-microsoft-entra-agent-id
- [S-119] Application card: Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card
- [S-227] Real-time protection for AI agents: https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-real-time-protection
- [S-244] Secure autonomous agents with Conditional Access: https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-autonomous-agents
- [S-245] Entra Agent ID lifecycle policies: https://learn.microsoft.com/en-us/entra/id-governance/agent-lifecycle-policies
- [S-246] Overview of agent identities in Microsoft Entra: https://learn.microsoft.com/en-us/entra/agent-id/agent-identities
