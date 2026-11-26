---
title: ITSM integration
section: 08-integration-workflows
status: foundation
audience: [operations and support, platform owner, program lead, cost owner]
last-reviewed: 2026-11-23
diagram-style: reference
length-justification: The page is the single home of four ITSM defaults whose required tables must stay together for the service desk.
---

# ITSM integration

## Summary

Copilot and Cowork operations run through the organization's IT service management (ITSM) tool, which is the organization's choice. It routes seven operational events to an owner, destination section, and automation level, and is the home of four North Star defaults: daily Message center intake; self-service access, license, and credit requests; containment that blocks automatically only at Critical severity; and least-privilege automation identities. Two containment paths use beta Microsoft Graph APIs and are labeled beta.

## Purpose and audience

For operations and support (the service desk), the platform owner, the program lead, and the cost owner, covering Microsoft 365 Copilot, Copilot Chat, Copilot Cowork (Cowork), and Microsoft Agent 365. Copilot Studio and its agent flows are out of scope.

## Key considerations

### ITSM flows by event

| Event | Category | Routing | Owner | Destination section | Automation level |
|---|---|---|---|---|---|
| User issue | Support | Support tier | Operations and support | [07](../07-adoption-change/support-and-feedback.md) | Manual |
| Approval or exception | Governance | Risk tier | Tier approver | [04](../04-governance-operating-model/approvals-and-exceptions.md) | Routed; people decide |
| Message center post | Change | Service, action date | Platform owner | [11](../11-continuous-evaluation/change-intake.md) | Automated intake |
| Cowork access | Access | Manager; module check | Operations and support | [03](../03-licensing-and-cost/spending-policy-patterns.md) | After approval |
| Premium license | License | Manager; cost owner | Cost owner | [03](../03-licensing-and-cost/license-lifecycle.md) | After approval |
| Credit request | Cost | Admin center redirect | Cost owner | [03](../03-licensing-and-cost/spending-policy-patterns.md) | Approval; manual assignment |
| Incident | Security | Severity | Incident owner | [05](../05-security-compliance-responsible-ai/incident-response.md) | Automatic for Critical only |

Approvers and the incident owner follow [decision rights](../04-governance-operating-model/decision-rights-and-forums.md).

### ITSM Message center intake

**North Star default, adjustable**: an automated daily pull of posts for in-scope services (Microsoft 365 Copilot, Copilot Chat, Cowork, Agent 365, and related Purview features) through the Message center API [S-371] into the ITSM tool; one record per relevant post, tagged by service and action-required date; the platform owner triages; section 11 owns evaluation criteria and targets.

Microsoft Graph `serviceAnnouncement/messages` (v1.0) returns all posts with `ServiceMessage.Read.All`, delegated or application [S-371]; posts carry `services`, `category`, `severity`, `tags`, and `actionRequiredByDateTime`, within throttling limits [S-372]. Planner sync is the built-in alternative [S-373]. A connector that reads Message center content: not documented by Microsoft (verified 2026-11-20) [S-222].

### ITSM access, license, and credit requests

**North Star default, adjustable**: a self-service request in the ITSM tool; the manager approves; the flow checks Cowork module completion ([section 07](../07-adoption-change/training-curriculum.md)) and adds the user to the spending policy group automatically through Microsoft Graph group membership [S-379]; for Microsoft 365 Copilot (Premium) license requests, the cost owner approves per the section 03 [entitlement rules](../03-licensing-and-cost/entitlements-and-license-planning.md) and the flow adds the user to the group-based licensing group ([license lifecycle](../03-licensing-and-cost/license-lifecycle.md)), with Premium onboarding (section 07) tracked, not gated; credit requests are redirected from the admin center to the ITSM tool through a custom request policy for the cost owner's approval [S-065], and the admin then assigns the credits in the admin center (the result isn't returned automatically); every decision is recorded.

Cowork access comes only from a spending policy that selects Cowork, scoped by security groups [S-006], [S-045], [S-063]. Redirected credit requests show as "Handled externally" [S-065]. The Copilot Cost Management API is beta; whether it supports delegated or application permissions is not yet confirmed (verified 2026-11-24) [S-380]. An admin notification for new credit requests: not documented by Microsoft (verified 2026-11-20).

### ITSM containment playbook

**North Star default, adjustable**: blocking runs automatically only for Critical-severity detections ([section 05](../05-security-compliance-responsible-ai/incident-response.md)), with immediate notification and review; for lower severities the playbook prepares the blocking actions and the incident owner approves them. Automation paths: generally available (session revocation [S-376], removal from the Cowork spending policy group [S-379], Microsoft Sentinel or Azure Logic Apps orchestration [S-377]) and beta (agent identity disable [S-375]; package block [S-378], which is delegated only, so it runs under the incident owner's sign-in), with beta APIs labeled beta and Microsoft's note that beta APIs aren't supported in production use [S-375].

| Step | Action | Product (status) | Automation (Critical or other) | Owner |
|---|---|---|---|---|
| 1 | Start playbook | Microsoft Sentinel on Azure Logic Apps (GA) [S-377] | Automatic / prepared | Platform owner |
| 2 | Revoke sessions; remove from Cowork group | Microsoft Graph (GA) [S-376], [S-379] | Automatic / approved | Containment identity |
| 3 | Disable agent identity | Entra admin center (GA) [S-374]; Graph (beta) [S-375] | Automatic / approved | Containment identity |
| 4 | Block agent, plugin, or MCP server | Admin center (GA) [S-086], [S-084]; Package Management API (beta, delegated, Agent 365 license) [S-378] | Owner's sign-in / approved | Incident owner |
| 5 | Stop Copilot and Cowork processing of the affected labeled content | Purview DLP rule for the Copilot and Cowork location (no preview label) [S-101] | Manual / approved | Security and compliance reviewer |
| 6 | Uninstall or delete | Admin center (GA) [S-086] | Decision / decision | Platform owner |

An MCP server block disables all its tools [S-084]; a Cowork plugin block applies to new conversations [S-126]. Microsoft Defender real-time protection doesn't list Cowork [S-227], so Cowork containment relies on steps 2 and 4. Step 5 changes a DLP policy in the Purview portal, per [Data protection](../05-security-compliance-responsible-ai/data-protection.md); excluded items can still appear in citations [S-101]. If a beta call fails, the incident owner completes the step in the admin center (generally available), so containment never depends on a beta API alone.

### ITSM automation identities

**North Star default, adjustable**: each ITSM automation is a custom integration component (an automation workflow) with an integration record and a managed identity, High tier because it writes with app-only permissions ([section 04](../04-governance-operating-model/risk-tiers.md)). The containment playbook keeps the High service level with a second region; request and intake automations record a Medium service level in their integration record, because a short delay doesn't stop business. Group changes use a role scoped to an administrative unit that holds only the spending policy and licensing groups [S-384], instead of tenant-wide `GroupMember.ReadWrite.All`; new groups are added to the unit when they are created. The containment identity is separate, used only by the playbook, and alerted on use. Message center intake stays read-only (`ServiceMessage.Read.All`).

| Automation | Identity | Permissions and scope | Tier | Service level | Owner |
|---|---|---|---|---|---|
| Message center intake | Managed identity | `ServiceMessage.Read.All`, read-only [S-371] | High | Medium | Platform owner |
| Access and license requests | Managed identity | Groups Administrator scoped to the unit [S-384], [S-379]; Directory Readers [S-397] | High | Medium | Platform owner |
| Credit routing | Managed identity | No Graph write; credits assigned in the admin center [S-065] | High | Medium | Cost owner |
| Containment | Separate managed identity, alerted on use | `User.RevokeSessions.All` [S-376]; unit-scoped group removal; `AgentIdentity.EnableDisable.All` (beta) [S-375]; package block delegated [S-378] | High | High, second region | Platform owner |

Administrative-unit scope (verified 2026-11-23): supported. Service principals, which include managed identities [S-357], can hold roles scoped to an administrative unit but use them only with Directory Readers at tenant scope [S-397]. Each automation has an integration record ([integration operations](./integration-operations.md)).

### ITSM automation tools

Power Automate approvals [S-383] and Azure Logic Apps [S-377] are optional examples (the organization's choice). Logic Apps supports managed identities [S-398]; for Power Automate cloud flows calling Graph this is not documented by Microsoft (verified 2026-11-23), so Power Automate handles only approvals.

## Recommendations

1. Set up the flows table's categories, owners, and destinations before the controlled pilot.
2. Create the administrative unit before granting any automation identity a group role.
3. Point the custom request policy at the ITSM tool and record each credit assignment.
4. Test the containment playbook, including beta paths, before production and after beta changes.
5. Alert on every use of the containment identity.

## Diagrams

### D-08-19 – ITSM event routing

**Tier**: generic

```mermaid
flowchart LR
  E1["User issue"] --> T["ITSM tool"]
  E2["Approval or exception request"] --> T
  E3["Change announcement (daily pull)"] --> T
  E4["Access or license request"] --> T
  E5["Credit request"] --> T
  E6["Security detection"] --> T
  T --> R{"Route by category"}
  R -- "support" --> S07["Support tiers (07)"]
  R -- "governance" --> S04["Decision rights (04)"]
  R -- "change" --> S11["Feature evaluation (11)"]
  R -- "access, license, credits" --> S03["Licensing and cost (03)"]
  R -- "incident" --> S05["Incident response (05)"]
  S05 -- "Critical severity" --> A["Automatic blocking, then review"]
  S05 -- "other severities" --> P["Prepared actions, owner approves"]
```

**Legend**: Rectangles on the left are events; the diamond is the routing decision; rectangles on the right are destination sections; the last two boxes are the containment automation levels.

**Caption**: Supports routing each operational event through the ITSM tool to one destination section and automation level.

**Description**: Six kinds of events enter the ITSM tool: user issues, approval or exception requests, change announcements pulled daily, access or license requests, credit requests, and security detections. The tool routes each by category: support issues to the support tiers in section 07, governance requests to the decision rights in section 04, change announcements to feature evaluation in section 11, access, license, and credit requests to licensing and cost in section 03, and incidents to incident response in section 05. Critical incidents trigger automatic blocking followed by review; other severities get prepared actions that the owner approves.

**Sources**: North Star design; facts [S-065], [S-371], [S-377]

### D-08-20 – ITSM integration with Microsoft products

**Tier**: product-specific

![Diagram of ITSM integration: an Azure Logic Apps intake workflow pulls Message center posts through Microsoft Graph into ITSM records, which the platform owner triages to the section 11 feature evaluation record; a request workflow's managed identity adds approved users to groups in Microsoft Entra ID; Cost Management in the admin center redirects credit requests to the ITSM tool; a Microsoft Purview alert reaches a Microsoft Sentinel playbook whose separate containment identity revokes sessions, removes Cowork group membership, and disables the agent identity; the service desk's incident owner blocks the agent or MCP server in Microsoft Agent 365.](./diagrams/itsm-integration.drawio.svg)

**Steps**:

1. The Azure Logic Apps intake workflow pulls Message center posts daily through Microsoft Graph and writes ITSM records (dashed).
2. The platform owner triages each relevant record to the section 11 feature evaluation record.
3. After approval in the ITSM tool (optionally through Power Automate approvals), the request workflow's managed identity adds the user to the spending policy group or the group-based licensing group in Microsoft Entra ID.
4. Cost Management in the admin center redirects a credit request from Copilot or Cowork to the ITSM tool, where the cost owner approves it.
5. A Critical detection, for example a Microsoft Purview alert, triggers the Microsoft Sentinel playbook.
6. The containment identity revokes sessions and removes the user from the Cowork group; it disables the agent identity through the beta API.
7. The incident owner blocks the agent or MCP server in the admin center or through the beta Package Management API.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; dashed connectors are unnumbered supporting flows. Official icons: Azure Logic Apps, Managed Identities, and Microsoft Sentinel [S-005]; Microsoft Entra ID [S-003]; Microsoft Agent 365 and Power Automate [S-073]. The ITSM tool uses the generic Microsoft 365 Headset and Clipboard Task List glyphs [S-002]. Message center, Cost Management, Copilot and Cowork, Microsoft Purview, Microsoft Graph, and the feature evaluation record have no official icon and are labeled neutral shapes. The ITSM tool, Azure Logic Apps, and Power Automate are the organization's choice.

**Caption**: Shows which automation path and identity each ITSM flow uses, and which containment steps are generally available or beta.

**Description**: In Microsoft 365, Message center, Cost Management in the admin center, Copilot and Cowork, and Microsoft Agent 365 sit beside Microsoft Entra ID. An Azure Logic Apps intake workflow reads Message center posts through Microsoft Graph and writes ITSM records, which the platform owner triages to section 11. Approved access and license requests, optionally approved through Power Automate, run a workflow whose managed identity changes group membership in Microsoft Entra ID through Microsoft Graph. Cost Management redirects credit requests to the ITSM tool for the cost owner. In detection and response, a Microsoft Purview alert reaches a Microsoft Sentinel playbook; its separate containment identity revokes sessions, removes Cowork group membership, and disables the agent identity (beta) through Microsoft Graph. The incident owner in the service desk blocks the agent or MCP server in Microsoft Agent 365.

**Sources**: [S-002], [S-003], [S-005], [S-073], [S-065], [S-371], [S-375], [S-376], [S-377], [S-378], [S-379], [S-383]

## Security, governance, and measurement implications

- Automation workflows follow [risk tiers](../04-governance-operating-model/risk-tiers.md), [integration operations](./integration-operations.md), [hosting](./hosting-architecture.md), and [identity controls](../05-security-compliance-responsible-ai/identity-and-access.md).
- The ITSM tool records decisions; section 04 decision rights make them. Containment within target feeds [KPIs](../09-measurement-kpis/index.md) and [stage evidence](../10-roadmap-maturity/stage-criteria.md).

## Known limitations and status

- Beta (verified 2026-11-20): agent identity update [S-375], package block [S-378], Copilot Cost Management API [S-380].
- Not documented by Microsoft (verified 2026-11-20): admin notification for new credit requests; a connector reading Message center content.
- Administrative units need Microsoft Entra ID P1 per unit administrator [S-384]; for managed identities: not documented by Microsoft (verified 2026-11-23).
- Session revocation can take a few minutes [S-376].

## Deferred detail

- Covered in [Evaluation criteria](../11-continuous-evaluation/evaluation-criteria.md) and [Process and currency](../11-continuous-evaluation/process-and-currency.md).
- Deferred: Vendor-specific ITSM configurations (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Integration and workflows overview](./index.md)
- [Integration operations](./integration-operations.md)
- [Hosting architecture](./hosting-architecture.md)
- [Identity runbook](./identity-runbook.md)
- [Support and feedback](../07-adoption-change/support-and-feedback.md)
- [Incident response](../05-security-compliance-responsible-ai/incident-response.md)
- [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-126] Manage plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-manage-plugins
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
- [S-227] Real-time protection for AI agents: https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-real-time-protection
- [S-357] Managed identities for Azure resources: https://learn.microsoft.com/en-us/entra/identity/managed-identities-azure-resources/overview
- [S-371] List serviceAnnouncement messages: https://learn.microsoft.com/en-us/graph/api/serviceannouncement-list-messages?view=graph-rest-1.0
- [S-372] Working with service communications APIs in Microsoft Graph: https://learn.microsoft.com/en-us/graph/api/resources/service-communications-api-overview?view=graph-rest-1.0
- [S-373] Track message center tasks in Planner: https://learn.microsoft.com/en-us/planner/track-message-center-tasks-planner
- [S-374] Manage agent identities in your organization: https://learn.microsoft.com/en-us/entra/agent-id/manage-agent-identities-admin
- [S-375] Update agentIdentity (beta): https://learn.microsoft.com/en-us/graph/api/agentidentity-update?view=graph-rest-beta
- [S-376] user: revokeSignInSessions: https://learn.microsoft.com/en-us/graph/api/user-revokesigninsessions?view=graph-rest-1.0
- [S-377] Automate threat response with playbooks in Microsoft Sentinel: https://learn.microsoft.com/en-us/azure/sentinel/automate-responses-with-playbooks
- [S-378] Package Management API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/package/overview
- [S-379] Add members to a group: https://learn.microsoft.com/en-us/graph/api/group-post-members?view=graph-rest-1.0
- [S-380] Copilot Cost Management API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/overview
- [S-383] Get started with Power Automate approvals: https://learn.microsoft.com/en-us/power-automate/get-started-approvals
- [S-384] Administrative units in Microsoft Entra ID: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/administrative-units
- [S-397] Assign Microsoft Entra roles: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/manage-roles-portal
- [S-398] Authenticate workflow connections to protected Azure resources by using managed identities in Azure Logic Apps: https://learn.microsoft.com/en-us/azure/logic-apps/authenticate-with-managed-identity
