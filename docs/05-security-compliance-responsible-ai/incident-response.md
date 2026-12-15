---
title: Incident response
section: 05-security-compliance-responsible-ai
status: foundation
audience: [operations and support, security and compliance reviewer, platform owner, AI council]
last-reviewed: 2026-11-18
diagram-style: reference
length-justification: The severity, containment, and worked example tables must sit together so a responder can contain a Critical incident within 4 hours from this page alone.
---

# Incident response

## Summary

An AI incident is a security or responsible AI event involving Microsoft 365 Copilot, Copilot Cowork, an agent, or an extension. Its severity sets triage, containment, and root cause review targets (North Star default, adjustable). A Critical incident, where sensitive data left the organization or an agent acted harmfully, is triaged within 1 hour and contained within 4 hours. Containment uses only documented admin actions: block the agent, plugin, MCP server, or tool; remove the user from every spending policy that selects Cowork; revoke sign-in sessions. Investigation relies on audit, activity explorer, and eDiscovery. Lessons learned go to the quarterly governance review.

## Purpose and audience

This page serves operations and support, security and compliance reviewers, platform owners, and the AI council. Who is responsible, accountable, consulted, and informed is set in the "AI incident response" row of [decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md). Copilot Studio is out of scope.

## Key considerations

### Incident severity and targets

North Star default, adjustable:

| Severity | Definition | Triage | Containment | Root cause review |
|---|---|---|---|---|
| Critical | Sensitive data left the organization, or an agent acted harmfully | 1 hour | 4 hours | Within 10 business days |
| High | Confirmed attack or policy breach with exposure inside the organization | 4 hours | 24 hours | Within 10 business days |
| Medium | Blocked attempt or risky use without exposure | 1 business day | Next operations review (weekly in pilots, monthly in production) | – |
| Low | Single policy event or user report without impact | 1 business day | Next operations review (weekly in pilots, monthly in production) | – |

Detection sources: [threat protection](./threat-protection.md).

### Incident process states

Six states: **detected** (alert or report recorded), **triaged** (severity and targets set), **contained** (access and actions stopped), **investigated** (evidence and root cause), **recovered** (controls fixed, access restored by decision), and **reviewed** (root cause review and lessons recorded). Containment never waits for an agent owner; section 04 names who acts for ownerless agents.

### Incident containment actions

| Action | Where | Who | Effect |
|---|---|---|---|
| Block an agent | Admin center > Agents > All agents > Block | platform owner (AI Administrator) | No user can use it; connected-service permissions and credentials stay [S-086], [S-089] |
| Block an agent instance | Agents > All agents > agent > Instances > Block | platform owner | Stops the instance and its running actions [S-247] |
| Block a plugin, MCP server, or MCP tool | Agents > Tools | platform owner | Unavailable to all or selected users [S-084] |
| Remove Cowork access | Copilot > Cost Management: remove the user from every spending policy that selects Cowork | platform owner | Access ends; a low credit limit does not block access [S-045], [S-006] |
| Revoke sign-in sessions | Microsoft Entra ID (`Revoke-MgUserSignInSession`) | operations and support | Refresh tokens and session cookies invalid within a few minutes [S-228] |
| Turn off Cowork browsing, models, or web search | Copilot > Settings; "Allow web search in Copilot" policy | platform owner | Removes a browsing or search path; does not end Cowork access [S-006], [S-230] |

Agent blocking is included with Microsoft 365 plans [S-081]. A temporary turn-off of a data-handling setting during an incident is a verified risk; keeping it off needs AI council approval (North Star default, adjustable). The North Star keeps Cowork browsing on with controls. Microsoft documents a default-off policy for GCC but does not state a worldwide tenant default [S-115], [S-657].

### Incident investigation evidence

- Audit `CopilotInteraction` records for Copilot and Cowork, with `AgentId`, `AISystemPlugin`, and `JailbreakDetected` [S-103]. Audit (Standard) keeps 180 days; Audit (Premium) up to 1 year (E5) [S-229].
- Activity explorer (AI activities) for Cowork interactions [S-100].
- eDiscovery for Cowork transcripts, created files, scheduled prompts, and uploads [S-100]. Content search, hold, and export are included with E3 plus Copilot; Premium search needs E5 [S-236].

### Incident worked example: Critical

A Cowork user invokes an organization-wide agent. After reading a document with injected instructions, the agent's mail-sending MCP tool sends a file with customer data to an external address.

| Time | State | Documented action |
|---|---|---|
| 0:00 | Detected | A Risky AI usage alert appears in Defender XDR [S-044]; the incident is recorded |
| 0:30 | Triaged | Data left the organization: Critical, target 4 hours |
| 1:00 | Contained | Block the agent; block the MCP tool in Agents > Tools; remove the triggering user from every Cowork spending policy; revoke the user's sessions |
| 1:30 | Contained | Connected-service credentials removed in that service, because blocking does not revoke them |
| 2:00 | Contained | No new `CopilotInteraction` records for the agent or user; containment met at 2 hours |
| Day 1–5 | Investigated | Audit, activity explorer, eDiscovery search and hold |
| Day 10 | Recovered, reviewed | Root cause review; the agent stays blocked until a new approval under [approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md) |

### Incident lessons learned

Each Critical and High root cause review records the failed control, the fix, and any change to policies or [risk tiers](../04-governance-operating-model/risk-tiers.md). Results go to the quarterly governance review in [monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md).

## Recommendations

1. Adopt the severity table and targets, then adjust them after the first quarter of incident data.
2. Write the containment actions into a runbook with named admins and test it before the controlled pilot.
3. Contain first; never wait for an owner or a root cause.
4. Remove connected-service credentials separately after blocking an agent.
5. Confirm audit retention and eDiscovery access before production.
6. Feed every Critical and High root cause review into the quarterly governance review.

## Diagrams

### D-05-15 – AI incident lifecycle with targets

**Tier**: generic

```mermaid
flowchart LR
    D["Detected"] --> T["Triaged: severity set (Critical within 1 hour)"]
    T --> C["Contained (Critical within 4 hours)"]
    C --> I["Investigated: evidence and root cause"]
    I --> R["Recovered by decision"]
    R --> V["Reviewed (within 10 business days)"]
    V --> G["Lessons to quarterly governance review"]
    T -- "Medium or Low" --> W["Next operations review"]
```

**Legend**: Rectangles are incident states; the targets shown are North Star defaults, adjustable, for Critical incidents.

**Caption**: Supports holding each incident to the targets of its severity and closing it with a review.

**Description**: An incident is detected and triaged, which sets its severity. Critical incidents are triaged within 1 hour and contained within 4 hours. Medium and Low incidents go to the next operations review (weekly in pilots, monthly in production). Contained incidents are investigated for evidence and root cause, recovered by decision, and reviewed within 10 business days, and lessons go to the quarterly governance review.

**Sources**: Facts only: [S-086], [S-103].

### D-05-16 – Incident containment with Microsoft products

**Tier**: product-specific

![Diagram of AI incident response: Microsoft Defender and Microsoft Purview alerts reach the responder in operations and support, triage creates an incident record with severity and targets, the responder blocks the agent in the agent registry or a plugin in Agents > Tools, removes Cowork access in Cost management spending policies, and revokes sign-in sessions in Microsoft Entra ID, then investigates with Purview audit, activity explorer, and eDiscovery, and lessons go to the quarterly governance review.](./diagrams/incident-response.drawio.svg)

**Steps**:

1. A Microsoft Defender alert reaches the responder in operations and support; a dashed line shows Microsoft Purview alerts doing the same.
2. Triage records the severity and its targets in the incident record.
3. The agent is blocked in the agent registry; a dashed line shows blocking a plugin, MCP server, or tool in Agents > Tools instead.
4. Cowork access is removed by taking the user out of every spending policy that selects Cowork in Cost management.
5. Sign-in sessions are revoked in Microsoft Entra ID.
6. The incident is investigated with Purview audit, activity explorer, and eDiscovery.
7. Lessons learned go to the quarterly governance review.

**Legend**: Boundary boxes show detection, triage, containment, investigation, and governance; numbered markers match the Steps list; dashed lines are unnumbered alternative flows. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]. The Microsoft 365 admin center is a labeled boundary box.

**Caption**: Shows where each documented containment action is applied and how evidence and lessons flow afterward.

**Description**: In detection, Microsoft Defender and Microsoft Purview raise alerts. In triage, the responder records severity and targets. In the Microsoft 365 admin center, the responder blocks the agent in the agent registry or the plugin, MCP server, or tool in Agents > Tools, and removes the user from Cowork spending policies in Cost management. In Microsoft Entra ID, sign-in sessions are revoked. Investigation uses Purview audit, activity explorer, and eDiscovery, and governance receives lessons learned in the quarterly review.

**Sources**: [S-002], [S-003], [S-073], [S-559], [S-084], [S-086], [S-006], [S-228], [S-103], [S-100].

## Security, governance, and measurement implications

Responsibilities are in the "AI incident response" row of [decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md). AI incidents by severity and containment within target are measured in SEC-O in [Measurement](../09-measurement-kpis/kpi-catalog.md). Tested containment is stage gate evidence in [Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md).

## Known limitations and status

- Severity definitions and targets are North Star defaults, not Microsoft guidance.
- No single Cowork switch other than spending policy removal is documented (verified 2026-11-18) [S-006].
- Session revocation takes a few minutes; the page does not mention Copilot or Cowork [S-228].
- A single skill inside a plugin package cannot be blocked [S-084].

## Deferred detail

- Deferred: tenant-specific incident runbooks and admin contact lists (deepen in 12-appendix)
- Automated containment playbooks: [ITSM integration](../08-integration-workflows/itsm-integration.md)

## Related sections

- [Security, compliance, and responsible AI overview](./index.md)
- [Threat protection](./threat-protection.md)
- [Agent and extension security](./agent-and-extension-security.md)
- [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)
- [Monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-044] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot & Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/purview/ai-m365-copilot
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-089] Agent management roles and permissions in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-roles-perms
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-228] Revoke user access in Microsoft Entra ID: https://learn.microsoft.com/en-us/entra/identity/users/users-revoke-access
- [S-229] Learn about auditing solutions in Microsoft Purview: https://learn.microsoft.com/en-us/purview/audit-solutions-overview
- [S-230] Data, privacy, and security for web search in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/manage-public-web-access
- [S-236] Microsoft Purview service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description
- [S-247] Manage agent instances in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-agent-instances
- [S-115] Copilot Cowork local browser tasks: https://learn.microsoft.com/en-us/copilot/cowork/cowork-local-browser
- [S-657] Manage local browser use for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-manage-local-browser
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
