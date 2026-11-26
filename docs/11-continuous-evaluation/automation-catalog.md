---
title: Automation catalog
section: 11-continuous-evaluation
status: foundation
audience: [platform owner, program lead, cost owner, enterprise architect, security and compliance reviewer]
last-reviewed: 2026-11-25
diagram-style: reference
length-justification: The page is the single catalog of the program tasks other sections deferred here and keeps each task's Microsoft API status, permission, data protection, and fallback with the three automation defaults, so one reading is enough to build or check any automation.
---

# Automation catalog

## Summary

The automation catalog lists the recurring program tasks that sections 03, 07, 09, and 10 deferred here. Each row gives the trigger, the owner, the Microsoft API or connector with its status and permission, the data protection, the manual procedure, and the stage from which the task is automated; the page that introduces a task stays its home, and the Message center intake stays in section 08. This page homes three North Star defaults: automation timing (a manual procedure first; store feeds and showback automated from Production; license and adoption tasks and evidence pack assembly from Scale), the use of beta or preview APIs with a fallback, and the data protection rule. Several of the APIs are beta or preview, so every task keeps its manual procedure. The automation tool is the organization's choice.

## Purpose and audience

The platform owner builds and runs the automations; the program lead owns the adoption and evidence tasks; the cost owner owns license review decisions and showback; the enterprise architect checks API choices against the [hosting architecture](../08-integration-workflows/hosting-architecture.md); the security and compliance reviewer checks permissions and privacy. Copilot Studio is out of scope. Commercial cloud is assumed; the Graph audit log query is available in the global cloud only [S-457].

## Key considerations

### Automation catalog: tasks

| Task (home) | Trigger | Owner | Microsoft API or connector (status, permission) | Data protection | Manual procedure | Automated from |
|---|---|---|---|---|---|---|
| Message center intake ([section 08](../08-integration-workflows/itsm-integration.md)) | See section 08 | See section 08 | See section 08 | See section 08 | See section 08 | See section 08 |
| Monthly inactivity check and licensing group changes ([section 03](../03-licensing-and-cost/license-lifecycle.md)) | Monthly | Platform owner; cost owner decides | Copilot usage user detail report (status conflict below; `Reports.Read.All`; licensed users only) [S-406]; licensing group membership changes (remove the user, add a waiting user) with group-based licensing [S-068] and the [section 08](../08-integration-workflows/itsm-integration.md) role scoped to an administrative unit; lifecycle workflows remove leavers from groups (generally available; Microsoft Entra ID Governance or Microsoft Entra Suite) [S-521] | Least privilege; section 09 privacy; concealed names are hashed unless the report setting shows them [S-406], [S-159] | Section 03 monthly review | Scale |
| License review notices ([section 07](../07-adoption-change/communication-templates.md)) | Monthly review results | Program lead; cost owner signs off | Graph `sendMail` (v1.0, `Mail.Send`) scoped to the sending mailbox with RBAC for Applications [S-524], [S-523]; the 30-day organizational message stays in the admin center (custom messages need an E3 or E5 tenant license) [S-291] | Named notices only with approved identifiable reports | Section 07 templates sent by hand | Scale |
| Monthly re-enablement record ([section 07](../07-adoption-change/measuring-adoption.md)) | Monthly | Program lead | Organizational message details (segment, send date) and the manual activity CSV export in the admin center (no preview label) [S-291]; champion session and contact logs (owner-supplied, group level) | Group level only | Record compiled by hand | Scale (compiling only) |
| Source snapshots and the restricted load step ([section 09](../09-measurement-kpis/measurement-data-foundation.md)) | Per input, as in section 09 | Platform owner | Copilot usage summary and trend reports (v1.0, `Reports.Read.All`) [S-407], [S-408]; audit log query (v1.0, `AuditLogsQuery.Read.All`; Audit (Standard) records Copilot interactions) [S-457], [S-103]; Cost Management scheduled exports (no preview label; Owner or Contributor on the subscription creates them, verified 2026-11-25) [S-440]; Package Management API (preview, `CopilotPackages.Read.All`, Agent 365 or Microsoft 365 E7) [S-445], [S-081] | Section 09 restricted load step | Section 09 fallback per input | Production |
| KPI extract ([section 09](../09-measurement-kpis/reviews-and-actions.md)) | Each steering review and gate | Program lead | Query of the consolidated measurement data store; no Microsoft API | Group level only | From the scorecard or store by hand | Production |
| Evidence pack assembly ([section 10](../10-roadmap-maturity/evidence-packs.md)) | Each gate review | Program lead (business-unit governance lead for a unit) | The same store, into the section 10 template | Group level only | Assembled by hand | Scale |
| Showback ([section 03](../03-licensing-and-cost/usage-tracking-and-showback.md)) | Daily load; monthly report | Cost owner; platform owner loads | Copilot Cost Management API (beta, production use not supported; group records `CopilotCostManagement-UserData.Read.All`, service records `CopilotCostManagement-Reports.Read.All`) [S-380], [S-435]; Copilot Credits report for Copilot Chat pay-as-you-go (preview, 30 days) [S-439]; Azure Cost Management for pay-as-you-go [S-066] | No user records loaded | Consumption tab export (generally available, point-in-time) [S-065] | Production; generally available APIs when released |

The automation tool and the store technology are the organization's choice; [section 08](../08-integration-workflows/itsm-integration.md) gives optional examples. Licenses change only through licensing group membership, never through direct license assignment calls.

### Automation catalog: timing

North Star default, adjustable:

- Every task has a documented manual procedure from the stage its home page introduces it, and the procedure stays as the fallback after automation.
- Store feeds (source snapshots, the restricted load step, and the KPI extract) and showback are automated from Production, in line with the section 09 [measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md).
- The inactivity check and licensing group changes, license review notices, the monthly re-enablement record, and evidence pack assembly are automated from Scale.
- A generally available API is the trigger to migrate a task, not to start automating it.
- The page that owns each task stays its home; this catalog adds only how the task is automated.

### Automation catalog: beta and preview APIs

North Star default, adjustable: where only a beta or preview API exists, the automation uses it so the enterprise isn't blocked. Each output carries the API status, including "production use not supported" where Microsoft says so [S-435]; the manual procedure or a documented export is the fallback, and a failed call switches to it. The automation moves to the generally available API when Microsoft releases it, and the status change enters [change intake](./change-intake.md) as a change item.

For Copilot Credits by user, group, policy, or service, a generally available programmatic API or scheduled export is not documented by Microsoft (verified 2026-11-24). The admin center Consumption tab export is generally available but point-in-time, and it's the documented manual fallback [S-065]; the Cost Management API has no per-policy report [S-435].

### Automation catalog: data protection

North Star default, adjustable:

- Each automation runs as its own managed identity [S-357] with the least-privilege permission in the catalog, recorded admin consent, and an integration record, following the section 08 [automation identity pattern](../08-integration-workflows/itsm-integration.md) and [integration operations](../08-integration-workflows/integration-operations.md).
- Group changes use only the section 08 role scoped to the administrative unit; `Mail.Send` is granted only through RBAC for Applications, with no unscoped Microsoft Entra grant, because the two grants add up [S-523].
- Row-level extracts follow the section 09 [measurement privacy](../09-measurement-kpis/measurement-privacy.md) rules and restricted load step; the per-user usage report [S-406] serves only the section 03 license review and is never loaded into the store.
- No report holds per-user data beyond the section 03 license review. Concealed names can't be matched to users, so per-user steps of the inactivity check and notices run only where identifiable reports are approved; otherwise the group-level rule in [license lifecycle](../03-licensing-and-cost/license-lifecycle.md) applies.

## Recommendations

1. Write each task's manual procedure on its home page before automating the task, and keep it current as the fallback.
2. Automate the store feeds and showback at Production and the license, notice, re-enablement, and evidence pack tasks at Scale, following the timing default.
3. Give each automation its own managed identity with the catalog permission, scope group changes and `Mail.Send` as above, and remove unscoped grants.
4. Label beta and preview results in every output, switch to the fallback when a call fails, and log each API status change through change intake.
5. Run per-user steps only where identifiable reports are approved.

## Diagrams

### D-11-15 – Automation task lifecycle

**Tier**: generic

```mermaid
flowchart LR
  A["Home page introduces the task"] --> B["Documented manual procedure"]
  B --> C{"Automation stage reached? Production or Scale"}
  C -->|"not yet"| B
  C -->|"reached"| D["Automated with a least-privilege identity and the documented API"]
  D --> E["Manual procedure kept as fallback"]
  E --> F["API status change enters change intake"]
  F -.->|"generally available API released"| D
```

**Legend**: Rectangles are steps, the diamond is a decision, labeled arrows give the condition, and the dashed arrow is the move to a generally available API.

**Caption**: Supports deciding when a deferred program task moves from its manual procedure to automation, and what keeps it running when a Microsoft API changes.

**Description**: The home page introduces a task, which starts as a documented manual procedure. When the automation stage is reached (Production for store feeds and showback, Scale for license and adoption tasks and evidence pack assembly), the task is automated with a least-privilege identity and the documented API; before then it stays manual. The manual procedure is kept as the fallback. A change in an API's status enters change intake, and when a generally available API is released, the automation moves to it.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-126); no product facts.

### D-11-16 – Microsoft APIs behind the automation catalog

**Tier**: product-specific

![Diagram of the Microsoft APIs behind the automation catalog: in the Microsoft 365 tenant, Microsoft Graph sends Message center posts to the ITSM tool in the program box; the automation tool in the organization's Azure subscription, running as managed identities, calls Graph to read the usage report and change licensing group membership, and Microsoft Entra ID Governance lifecycle workflows also remove leavers from the licensing groups; Graph sendMail delivers license review notices; the Microsoft 365 admin center feeds the re-enablement record and cost data to the consolidated measurement data store; the automation tool reads Microsoft Agent 365 package data and loads snapshots into the store, Azure Cost Management exports land in the store, and the store feeds the KPI extract and evidence pack, with the manual procedure as the dashed fallback.](./diagrams/automation-catalog.drawio.svg)

**Steps**:

1. Message center posts reach the ITSM tool through Microsoft Graph (section 08).
2. The monthly inactivity check reads the usage report and changes licensing group membership through Graph.
3. Lifecycle workflows remove leavers from the licensing groups.
4. License review notices go out through `sendMail`, scoped with RBAC for Applications.
5. Organizational message details and champion session and contact logs are compiled into the monthly re-enablement record.
6. Snapshots of usage, audit, cost, and package data enter the measurement store through the restricted load step (Production).
7. The store produces the KPI extract (Production) and assembles evidence packs (Scale).
8. Showback loads cost data from the beta Copilot Cost Management API, with the admin center export as the fallback, until generally available APIs exist; every task keeps its manual procedure.

**Legend**: Boundary boxes show the Microsoft 365 tenant, the organization's Azure subscription, and the program; numbered markers match the Steps list; unnumbered solid connectors continue a step (Graph to the licensing groups, Agent 365 package data, Azure Cost Management exports); dashed connectors show the managed identities the automation tool runs as and the manual fallback. Official icons: Microsoft Entra ID Governance [S-003]; Microsoft Agent 365 from the Power Platform set [S-073]; Managed Identities and Cost Management from the Azure set [S-005]. Microsoft 365 generic glyphs [S-002]: Mail for license review notices, People for licensing groups, Database for the consolidated measurement data store, Clipboard Task List for the re-enablement record, KPI extract, and evidence pack, and Document Bullet List for the manual procedure. Microsoft Graph, the Microsoft 365 admin center, the automation tool, and the ITSM tool have no official icon and are labeled neutral shapes.

**Caption**: Shows which Microsoft API or export each automated task uses, where beta and preview APIs sit, and that every task keeps a manual fallback.

**Description**: In the Microsoft 365 tenant, Microsoft Graph carries service announcements, usage reports, group membership, `sendMail`, and the audit log query, and sends Message center posts to the ITSM tool, as section 08 sets. The automation tool in the organization's Azure subscription, the organization's choice and running as least-privilege managed identities, calls Graph for the monthly inactivity check, which reads the usage report and changes licensing group membership; Microsoft Entra ID Governance lifecycle workflows remove leavers from the same groups. License review notices reach users and managers through `sendMail`. Organizational message details from the Microsoft 365 admin center and champion logs are compiled into the monthly re-enablement record. The automation tool reads Microsoft Agent 365 package data and loads usage, audit, cost, and package snapshots into the consolidated measurement data store through the restricted load step, and Azure Cost Management exports land in the store. The store produces the KPI extract and evidence packs. Showback cost data comes from the beta Copilot Cost Management API behind the admin center cost management, with the admin center export as the fallback; the manual procedure is the fallback for every task.

**Sources**: [S-002], [S-003], [S-005], [S-073], [S-371], [S-406], [S-068], [S-521], [S-524], [S-523], [S-291], [S-407], [S-408], [S-457], [S-445], [S-440], [S-435], [S-065]; North Star design ([decision log](../12-appendix/decision-log.md), DR-126)

## Security, governance, and measurement implications

- The automations hold app-only access to usage, audit, cost, and group data, so each one has an integration record and a risk tier under [section 04](../04-governance-operating-model/risk-tiers.md), as sections 08 and 09 set for automation workflows.
- A failed or missed run follows the section 09 rule for missing data ([measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md)) until the fallback delivers.
- The store load log is a section 10 [evidence pack](../10-roadmap-maturity/evidence-packs.md) item; outputs that feed KPIs or gates stay group level.
- New Microsoft APIs and status changes enter [change intake](./change-intake.md), and the [process and currency](./process-and-currency.md) revalidation keeps this catalog current.

## Known limitations and status

- The Copilot usage user detail page carries a beta banner while listing v1.0 URLs [S-406]; the Package Management API page does the same, and the registry page labels the API preview while its example uses v1.0 [S-445], [S-082] (conflicting, verified 2026-11-24). Both are treated as beta.
- The audit log query is v1.0, but `CopilotInteraction` is only in the beta record-type list; the page's least-privileged permission is the service-scoped `AuditLogsQuery-Entra.Read.All`, none is scoped to Copilot, and section 09 keeps `AuditLogsQuery.Read.All` (verified 2026-11-24) [S-457].
- For the Copilot Cost Management API, Microsoft says availability of the broad permission for delegated or application access isn't yet confirmed (verified 2026-11-24) [S-380]; if app-only calls fail, the Consumption tab export applies. Its license requirement is not documented by Microsoft (verified 2026-11-24).
- A Copilot-inactivity trigger for lifecycle workflows is not documented by Microsoft (verified 2026-11-24) [S-521], so the inactivity check stays a scheduled automation.
- An API to create organizational messages or read their results is not documented by Microsoft (verified 2026-11-25); the activity CSV export is manual [S-291].
- App-only Teams chat messages are not supported, because application permissions are for migration only (verified 2026-11-25) [S-532], so notices use email.

## Deferred detail

- Deferred: Automation tool configurations, scripts, and connection settings (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Continuous evaluation and improvement overview](./index.md)
- [Change intake](./change-intake.md)
- [Process and currency](./process-and-currency.md)
- [Detection rules](./detection-rules.md)
- [License lifecycle](../03-licensing-and-cost/license-lifecycle.md)
- [ITSM integration](../08-integration-workflows/itsm-integration.md)
- [Measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md)
- [Evidence packs](../10-roadmap-maturity/evidence-packs.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-066] Microsoft Copilot pay-as-you-go overview: https://learn.microsoft.com/en-us/copilot/plan/pay-as-you-go-overview
- [S-068] Manage licenses for groups in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-group-licenses
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-159] Microsoft 365 Admin Center Usage Reports Overview: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/activity-reports
- [S-291] Organizational messages in Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/misc/organizational-messages-microsoft-365
- [S-357] Managed identities for Azure resources: https://learn.microsoft.com/en-us/entra/identity/managed-identities-azure-resources/overview
- [S-371] List serviceAnnouncement messages: https://learn.microsoft.com/en-us/graph/api/serviceannouncement-list-messages?view=graph-rest-1.0
- [S-380] Copilot Cost Management API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/overview
- [S-406] copilotReportRoot: getMicrosoft365CopilotUsageUserDetail: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/reports/copilotreportroot-getmicrosoft365copilotusageuserdetail
- [S-407] copilotReportRoot: getMicrosoft365CopilotUserCountSummary: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/reports/copilotreportroot-getmicrosoft365copilotusercountsummary
- [S-408] copilotReportRoot: getMicrosoft365CopilotUserCountTrend: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/reports/copilotreportroot-getmicrosoft365copilotusercounttrend
- [S-435] Copilot usage reports overview (Copilot Cost Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/usage-reports-overview
- [S-439] Microsoft Copilot Credits report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-credits
- [S-440] Tutorial: Create and manage Cost Management exports: https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-improved-exports
- [S-445] List Copilot packages (Package Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/package/copilotpackages-list
- [S-457] Create auditLogQuery (Microsoft Graph): https://learn.microsoft.com/en-us/graph/api/security-auditcoreroot-post-auditlogqueries
- [S-521] Lifecycle workflow built-in tasks: https://learn.microsoft.com/en-us/entra/id-governance/lifecycle-workflow-tasks
- [S-523] RBAC for Applications in Exchange Online: https://learn.microsoft.com/en-us/exchange/permissions-exo/application-rbac
- [S-524] user: sendMail: https://learn.microsoft.com/en-us/graph/api/user-sendmail?view=graph-rest-1.0
- [S-532] Send chatMessage in a channel or a chat: https://learn.microsoft.com/en-us/graph/api/chatmessage-post?view=graph-rest-1.0
