---
title: Data sources
section: 09-measurement-kpis
status: foundation
audience: [platform owner, cost owner, security and compliance reviewer, program lead]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The source catalog needs status, license, latency, history, role, and export per source in one place for least-privilege setup.
---

# Data sources

## Summary

No single Microsoft report covers the eight KPI dimensions. This page catalogs Microsoft measurement sources in four groups (Microsoft 365 admin center, Microsoft Viva Insights, cost, and Microsoft Agent 365 with Microsoft Purview), explains what Agent 365 and Purview add, states where Microsoft pages conflict, and names fallbacks. It sets no defaults of its own: snapshot cadence, load paths, the Purview audit role, and pull identities live in [Measurement data foundation](./measurement-data-foundation.md); sources of record in the [KPI catalog](./kpi-catalog.md). Facts verified 2026-11-23 on Microsoft Learn, commercial cloud.

## Purpose and audience

Platform owners set up roles and exports; cost owners find cost sources; security and compliance reviewers check roles and Purview signals; program leads name each pilot measure's source, role, latency, and export. Copilot Studio is out of scope.

## Key considerations

### Data sources: reading the catalog

- **Status (date)**: verified 2026-11-23; "not documented" means not documented by Microsoft (verified 2026-11-23).
- **License**: plans and prices: [Licensing and cost](../03-licensing-and-cost/index.md).
- **Minimum group**: the product's threshold. Admin center reports conceal names by default; only a Global Administrator changes this, and it's audited [S-159]. The section 07 [reporting privacy default](../07-adoption-change/measuring-adoption.md) applies on top.
- **Role**: least privilege; Insights Analyst and Audit Reader go to named members of the platform owner's team ([pull identities](./measurement-data-foundation.md)).
- **Snapshot or load**: the [measurement data foundation](./measurement-data-foundation.md) path: direct, restricted load step, never loaded, or a tenant-level reading in the KPI scorecard; "snapshot" marks a short-history source.

### Data sources: Microsoft 365 admin center

| Source | Data | Status (date) | License | Minimum group | Latency | History | Role | Export | Snapshot or load |
|---|---|---|---|---|---|---|---|---|---|
| Copilot usage report [S-182] | Enabled and active users per app; per-user last activity | GA | Copilot | Concealed | 48 hours | 7, 28, 90, 180 days | Usage Summary Reports Reader (no user details); Reports Reader or AI Administrator (user detail) [S-159] | CSV | Tenant-level reading; user table never |
| Graph Copilot usage reports API [S-405], [S-406], [S-407], [S-408] | Summary, trend, user detail | v1.0 CSV; beta JSON | Copilot | Concealed | As the report | D7 to D180, ALL | `Reports.Read.All` [S-406]; a report role [S-409] | API | Summary, trend direct; detail never |
| Copilot Chat usage report [S-158] | Unlicensed users with a prompt | GA | No Copilot license | Concealed | 48 hours | 7, 28, 90, 180 days | As above | CSV | Tenant-level reading |
| Cowork usage report [S-180] | Active users, Cowork tasks, retained users, task types; Value tab | GA [S-221]; Value tab Frontier | Copilot tenant; credits | See check below | Not documented | User table from 2026-04-01 | As above | CSV user table | Monthly CSV, restricted load step |
| Agents usage report [S-256] | Agent use; no Cowork | Preview; old report deprecated [S-464] | Copilot or Copilot Chat | Concealed | 1 hour | 7 or 30 days | As above | None stated | Tenant-level reading; snapshot |
| Adoption Score AI adoption [S-161], [S-402] | Organization score; 100 = active 12 of 28 days | GA | Copilot | Groups off by default; under 10 hidden [S-404] | Daily | 28 days | AI Report Reader [S-402]; Usage Summary Reports Reader: aggregates [S-403] | None documented | Tenant-level reading |
| Copilot Credits report [S-439] | Unlicensed Copilot Chat pay-as-you-go | GA with preview caveats | Pay-as-you-go | Concealed | 1 hour | 30 days | As above | User list CSV | Never |

- No API, including beta, exists for the Copilot Chat, Cowork, or Agents usage reports [S-405]; unlicensed Copilot Chat usage is logged only in the Purview audit log [S-466].
- **Cowork report name concealment** (checked on Learn 2026-11-24): not documented by Microsoft. The Cowork page lists User ID as "the user's email address" [S-180]; the overview says all reports hide user information by default [S-159]. The North Star assumes concealment applies to the report and its CSV, so Cowork tasks by group need section 07 privacy approval of identifiable reports.

### Data sources: Microsoft Viva Insights

| Source | Data | Status (date) | License | Minimum group | Latency | History | Role | Export | Snapshot or load |
|---|---|---|---|---|---|---|---|---|---|
| Microsoft Copilot Dashboard [S-141] | Readiness, adoption, impact, sentiment; Copilot assisted hours (Microsoft-estimated signal); no Cowork | GA; agent insights preview | Tiers below | Default 10, at least 5 [S-154] | Up to 6 days | 28 days; 6-month trends | Delegate [S-412]; Insights Analyst | Export preview, 50+ licenses [S-411] | Readings direct; export never |
| Advanced analysis templates [S-287], [S-414], [S-418] | Adoption, impact, business impact, experience outcomes; headlines, latest usage | GA; headlines, latest usage preview | Copilot or Viva Insights; business impact both [S-416] | Set at load | 2 to 3 days [S-421] | 13 months | Insights Analyst [S-423] | Power BI connector [S-426], Fabric [S-427], CSV | Queries: restricted load step |
| Custom consumption query [S-428], [S-467] | Credits and sessions per person, service, day; no task counts | GA; worldwide only | Viva Insights | De-identified rows | 1 to 2 days | Not documented | Insights Analyst; its author sets auto-refresh [S-467] | CSV, Power BI, Azure Data Lake | Restricted load step |
| Consumption Dashboard [S-184] | Cowork and Work IQ API credits; Cowork users and tasks by group; not billing | GA; export preview | Cowork or Work IQ API credits | Small groups hidden [S-184] | Export 2 to 8 days [S-429] | Export up to five months | Insights Analyst (global) or Global Administrator [S-429] | Export: credits, sessions per person, service, day; no tasks | Readings direct; export: fallback |
| Viva Pulse [S-143] | Four Copilot impact statements | GA; pre-built audiences preview | Qualifying licenses [S-432] | 3 to 25 recipients [S-433] | After close [S-434] | Survey period | Survey author | To the Copilot Dashboard | Group results direct |

- **Copilot Dashboard tiers** [S-141]: viewable with an eligible Microsoft 365 or Office 365 business or enterprise subscription; data processing needs 1 Copilot or 50 Viva Insights licenses; benchmarks, sentiment, trendlines, agent insights, and the manager view need 50 or more. Copilot licenses auto-assign the Viva Insights service plan [S-425].
- **Agent Dashboard** [S-413]: Copilot Agent view in preview, Agent 365 view available; tier, group size, and delegation as the Copilot Dashboard.
- Learn also calls the Consumption Dashboard "AI Cost Dashboard" [S-428].

### Data sources: cost

| Source | Data | Status (date) | License | Minimum group | Latency | History | Role | Export | Snapshot or load |
|---|---|---|---|---|---|---|---|---|---|
| Admin center cost management [S-065] | Credits and cost by policy, user, group, service (sessions), agent | GA | Copilot Credits | Per-user view | 2 to 4 hours | Not documented | AI Reader or Global Reader [S-064] | Point-in-time export | Fallback for the API |
| Copilot Cost Management API [S-380], [S-435], [S-436] | Daily user, group, service records; monthly funding; no agent or policy report | Beta; production use not supported | Copilot Credits | Group records | One UTC day per call | Not documented | `CopilotCostManagement-Reports.Read.All` (service, funding); `CopilotCostManagement-UserData.Read.All` (user, group) | Paging, not a snapshot | Group and service direct; user never |
| Azure Cost Management [S-437], [S-438], [S-440], [S-441] | Pay-as-you-go; Cowork credits under Microsoft's billing label "Microsoft Copilot Studio"; no capacity packs | GA | Azure subscription | Not applicable | About 24 hours [S-438]; 8 to 24 hours [S-441] | 13 months of reruns | Cost reader role: the organization's choice | Scheduled CSV or Parquet [S-440] | Direct |

Reconcile with the monthly bill [S-437]; showback: [Usage tracking and showback](../03-licensing-and-cost/usage-tracking-and-showback.md).

### Data sources: Microsoft Agent 365 and Microsoft Purview

| Source | Data | Status (date) | License | Minimum group | Latency | History | Role | Export | Snapshot or load |
|---|---|---|---|---|---|---|---|---|---|
| Agent 365 registry [S-082], [S-278]; Package Management API [S-445] | Total, ownerless, unmanaged, at-risk agents; tools | GA; API v1.0 | Platform table | Not applicable | Ownerless real time; risk 1 hour | Current state | Global Reader, AI Reader, or Reports Reader [S-089]; API: `CopilotPackages.Read.All` | Excel; API | Direct |
| Agent 365 activity [S-382]; connected platforms [S-443], [S-444] | Users, sessions, exceptions, run time per agent; no Cowork; other platforms synced manually | GA; observability preview; third-party Frontier | Platform table | Not applicable | Not documented | 30 days [S-442] | As above | CSV | Snapshot |
| Purview audit [S-103], [S-454], [S-455], [S-456], [S-457] | `CopilotInteraction` records with Cowork, agent, and plugin | GA | Audit (Standard) | Per-user records | Not documented | 180 days [S-454] | Audit Reader [S-455] | Portal 50,000 or 1,000,000 rows [S-455]; Graph audit query [S-457] | Restricted load step |
| Data security posture management [S-112], [S-106], [S-448] | Posture, objectives, AI observability (no Cowork), weekly risk assessments | GA | Platform table | Not applicable | Pauses after 60 idle days [S-448] | 30-day trend | Purview Data Security AI Viewer [S-449] | Assessment export [S-106] | Direct counts; snapshot |
| Communication compliance [S-226], [S-450] | Copilot policy matches | GA; one report preview | Platform table | Pseudonymized (conflict) | Not documented | Not documented | Communication Compliance Analysts as reviewers [S-226] | CSV up to 3 MB [S-450] | Direct counts |
| Insider Risk Management [S-225], [S-452] | Risky AI usage alerts, risk levels | Indicators preview | Platform table | Pseudonymized [S-225] | Not documented | Not documented | Insider Risk Management Analyst [S-449] | Alerts, cases | Direct counts |
| Conditional Access insights workbook [S-465] | Results, including report-only | GA | Microsoft Entra ID P1; Log Analytics | Not applicable | Not documented | 4 hours to 90 days | Security Reader with workspace access | Workbook | Direct counts |

Measurement uses the monthly Graph audit query; the 7-day Management Activity API [S-456] is only a near-real-time option for section 05 security monitoring.

### Data sources: integration telemetry

Verified 2026-11-24. Telemetry of the custom integration components that section 08 operates; service levels and recovery targets stay in [integration operations](../08-integration-workflows/integration-operations.md).

| Source | Data | Status (date) | License | Minimum group | Latency | History | Role | Export | Snapshot or load |
|---|---|---|---|---|---|---|---|---|---|
| Azure Monitor metrics [S-480], [S-395] | Availability, requests, and errors per component | GA | Azure subscription; platform metrics carry no ingestion or storage charge [S-480] | Not applicable | Collected every minute; availability latency not documented [S-480] | 93 days; one chart spans 30 days [S-480] | Monitoring Reader at resource group or resource scope [S-483] | Metrics REST and batch APIs; diagnostic settings to Log Analytics [S-480] | Direct; snapshot |
| Application Insights and Log Analytics [S-369], [S-481] | Requests, dependencies, and errors of MCP servers and other components; no tool arguments or results unless payload logging is on [S-369] | GA | Azure subscription; billed by ingestion, with 31 days of retention included [S-481] | Not applicable | Under 10 seconds on average [S-482] | Application Insights 90 days [S-480]; workspace default 30 days, up to 2 years, 12 years in total [S-481] | Monitoring Reader [S-483] | Log queries, workbooks | Direct; snapshot |

### Data sources: platform contribution

| Platform | Measurement contribution | KPIs | License (03) | Status |
|---|---|---|---|---|
| Microsoft Agent 365 | Agent and tool inventory, ownership, agent activity | GOV, REU, ADO | Registry, first-party insights: included with Microsoft cloud subscriptions; third-party insights, Graph registry API: Agent 365 or Microsoft 365 E7 [S-081]; Package Management API: Agent 365 [S-445]; Business Analytics: 50+ Copilot licenses [S-446] | GA; third-party observability and Business Analytics (estimates) Frontier |
| Microsoft Purview | Posture, DLP and communication compliance matches, risky AI usage, audit | SEC, plus the agent and plugin aggregate | Audit (Standard): all; Content and Activity explorer analytics: E5; Copilot prompt and response analysis: E5 plus Copilot [S-236]; risky AI usage for non-Microsoft AI apps: pay-as-you-go [S-452] | GA; risky AI usage indicators preview |

Microsoft positions audit for compliance and security auditing, and reports for adoption [S-142]. Purview audit role: [Measurement data foundation](./measurement-data-foundation.md); configuration stays in sections 04 to 06.

### Data sources: owner-supplied records

Release, test, incident, support, learning, champion, approval, integration, and business-system records fill coverage gaps ([KPI catalog](./kpi-catalog.md)). Role: the KPI owner gets read access to the record in its own system, never an administrator role. Latency: the reading is entered before the review that uses it, at least at the measure's cadence. Export: a group-level count or the system's own export into the KPI scorecard; row-level extracts with people data pass through the [restricted load step](./measurement-data-foundation.md).

### Data sources: verification conflicts

Verified 2026-11-23; quote the surface with every number.

- **Windows and "active"**: Copilot usage report 7, 28, 90, 180 days within 48 hours [S-182]; overview 7, 30, 90, 180 days within 24 to 72 hours [S-159]; Copilot Dashboard 28 days, up to 6 days delay [S-141]; Adoption Score 100 = active 12 of 28 days [S-161].
- **Roles**: the overview lists Usage Summary Reports Reader, Reports Reader, and AI Administrator, not Global Reader [S-159]; Adoption Score lists AI Report Reader [S-402]; [S-142] (2025-09-16, partly stale) names only AI Administrator. This page follows the current pages.
- **Adoption Score maximum**: 600 [S-402] versus "700 or 800" [S-161].
- **Cost currency**: "local currency" [S-065] versus credits only [S-437]; the API returns no currency [S-435].
- **Pseudonymization**: communication compliance "by default" [S-226] versus an optional setting [S-451].
- **Delegation**: Consumption Dashboard "can't" be delegated [S-184] versus "Combined access" [S-412].
- **Audit enum**: the Graph audit query API is v1.0, but its v1.0 record-type enum lacks `CopilotInteraction`; beta has it [S-457].

### Data sources: edge cases

- **Below a Copilot Dashboard tier**: use admin center tenant totals, the basic tier's group metrics (1 to 49 Copilot licenses [S-141]), or a survey tool of the organization's choice where Viva Pulse isn't licensed; otherwise the measure is "not yet measurable".
- **Preview or beta source**: label it and name the GA fallback: admin center export for the Cost Management API; custom consumption query for the Consumption Dashboard export; Agent 365 activity and the audit aggregate for the Agents usage report.

## Recommendations

1. Assign each source's role before the pilot; never report as Global Administrator.
2. Record every reading with its surface, window, and status.
3. Name a GA fallback for every preview or beta source.
4. Check the Copilot Dashboard tier before choosing a group measure.
5. Recheck statuses, conflicts, and the concealment check at each quarterly steering review.

## Diagrams

### D-09-11 – Measurement source categories

**Tier**: generic

```mermaid
flowchart LR
  U["Usage and adoption"] --> S["KPI scorecard"]
  V["Value and sentiment"] --> S
  C["Cost"] --> S
  I["Inventory and agents"] --> S
  P["Security and compliance"] --> S
  R["Reliability"] --> S
  O["Owner-supplied records"] --> S
```

**Legend**: Rectangles on the left are source categories; the rectangle on the right is the KPI scorecard; arrows show readings flowing into it.

**Caption**: Supports checking that every KPI dimension in use has at least one source category before a stage starts.

**Description**: Seven source categories feed the KPI scorecard: usage and adoption, value and sentiment, cost, inventory and agents, security and compliance, reliability, and owner-supplied records such as business-system outcomes, release records, and approvals.

**Sources**: North Star design; facts in the tables above.

### D-09-12 – Microsoft measurement sources

**Tier**: product-specific

![Diagram of Microsoft measurement sources: Microsoft Entra ID assigns least-privilege report roles; in the Microsoft 365 tenant, admin center usage reports, the Microsoft Graph reports API, cost management, and Microsoft Agent 365 send exports to the KPI scorecard and, from Production, the store; Viva Insights queries, the Consumption Dashboard export, and Microsoft Purview audit exports go to the restricted load step, which loads group-level results; Purview report counts go to the scorecard directly; in the organization's Azure subscription, Azure Cost Management runs scheduled exports to the scorecard; the Conditional Access insights workbook uses a Log Analytics workspace.](./diagrams/data-sources.drawio.svg)

**Steps**:

1. Report readers get least-privilege roles through Entra Identity Roles and Administrators.
2. Admin center reports export CSV; Graph returns usage summary and trend.
3. Viva Insights templates and queries export through the Power BI connector or Fabric.
4. The Consumption Dashboard export (preview) gives Cowork credits and sessions, without task counts.
5. Cost management exports, and the Cost Management API (beta) returns daily records.
6. Azure Cost Management runs scheduled exports for pay-as-you-go.
7. Agent 365 exports the registry; the Package Management API lists agents and tools.
8. Purview reports give control counts; audit exports go to the restricted load step.

**Legend**: Solid boundary boxes show scopes and dashed boxes show product areas in the tenant; numbered markers match the Steps list; unnumbered connectors continue a step or show the load step and Purview report counts reaching the scorecard. Official Azure icons [S-005] for Azure Cost Management, Cost Export, Log Analytics Workspaces, and Entra Identity Roles and Administrators; the official Microsoft Entra ID icon [S-003]; the official Microsoft Agent 365 icon from the Power Platform set [S-073]; the generic Microsoft 365 glyph Data Bar Vertical [S-002] for the KPI scorecard and the store. The Microsoft 365 admin center, Microsoft Graph, Viva Insights (Copilot Dashboard, templates, Consumption Dashboard, Viva Pulse), Microsoft Purview, and the restricted load step have no official icon in these sets and are labeled neutral shapes.

**Caption**: Shows which Microsoft product supplies each source, which role reads it, and whether its export reaches the scorecard directly or through the restricted load step.

**Description**: Microsoft Entra ID assigns least-privilege report roles. In the Microsoft 365 tenant, admin center usage reports and Adoption Score export CSV, the Microsoft Graph reports API returns usage summary and trend, cost management exports and the Copilot Cost Management API (beta) returns daily records, and Microsoft Agent 365 exports the registry; these reach the KPI scorecard and, from Production, the store. Viva Insights queries, the Consumption Dashboard export, and Purview audit exports go to the restricted load step, which loads group-level results; Purview report counts go to the scorecard directly. In the organization's Azure subscription, Azure Cost Management runs scheduled exports for pay-as-you-go. The Conditional Access insights workbook uses a Log Analytics workspace.

**Sources**: [S-002], [S-003], [S-005], [S-073], [S-065], [S-082], [S-103], [S-141], [S-159], [S-184], [S-405], [S-427], [S-429], [S-435], [S-440], [S-445], [S-465]

## Security, governance, and measurement implications

Only user-detail roles expose per-user data; grant them under the section 07 default and [Measurement privacy](./measurement-privacy.md). Row-level sources reach the store only through the restricted load step; the Copilot usage report user table and the Copilot Dashboard export are never loaded ([Measurement data foundation](./measurement-data-foundation.md)).

## Known limitations and status

- **Government and sovereign clouds** (verified 2026-11-23; commercial cloud assumed): Adoption Score isn't in GCC, GCC High, or DoD [S-402]; the Copilot Dashboard export isn't in GCC [S-411]; the Graph audit query API is global cloud only [S-457]; Adaptive Protection isn't in the US Government cloud [S-453]; the custom consumption query is worldwide only [S-428].
- **Not documented by Microsoft** (verified 2026-11-23): Cowork in the Copilot Dashboard, Adoption Score, Agent 365 activity, or AI observability; a scheduled admin center export.

## Deferred detail

- Deferred: Government and sovereign cloud availability of measurement sources (deepen in 12-appendix)

## Related sections

- [Measurement and KPIs overview](./index.md)
- [KPI catalog](./kpi-catalog.md)
- [Measurement data foundation](./measurement-data-foundation.md)
- [Measurement privacy](./measurement-privacy.md)
- [Reporting views](./reporting-views.md)
- [Integration operations](../08-integration-workflows/integration-operations.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-064] Set up usage-based billing for Copilot Credits: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-setup
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-089] Agent management roles and permissions in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-roles-perms
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-112] Learn about Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-142] Microsoft Copilot reports for IT admins: https://learn.microsoft.com/en-us/copilot/manage/copilot-admin-reports
- [S-143] Measure Copilot impact in your organization (Viva Pulse): https://learn.microsoft.com/en-us/viva/pulse/viva-integrations/measure-copilot-impact-in-your-organization
- [S-154] Manage settings for the Microsoft Copilot Dashboard, Agent Dashboard, and Viva Insights web app: https://learn.microsoft.com/en-us/viva/insights/advanced/admin/manage-settings-copilot-dashboard
- [S-158] Microsoft Copilot Chat Usage Report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-copilot-usage
- [S-159] Microsoft 365 Admin Center Usage Reports Overview: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/activity-reports
- [S-161] AI Adoption Category in Adoption Score: https://learn.microsoft.com/en-us/microsoft-365/admin/adoption/ai-adoption-score
- [S-180] Copilot Cowork usage (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/cowork-usage-report
- [S-182] Microsoft Copilot usage report (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-184] How to use the Consumption Dashboard in Insights: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/ai-cost-dashboard
- [S-221] What's new in Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/whats-new
- [S-225] Insider Risk Management policy templates: https://learn.microsoft.com/en-us/purview/insider-risk-management-policy-templates
- [S-226] Communication compliance for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/purview/communication-compliance-copilot
- [S-236] Microsoft Purview service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description
- [S-256] Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new
- [S-278] Agent overview in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-365-overview
- [S-287] Copilot Analytics introduction: https://learn.microsoft.com/en-us/viva/insights/copilot-analytics-introduction
- [S-369] Monitor MCP server traffic in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-mcp-servers
- [S-380] Copilot Cost Management API overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/overview
- [S-382] Agent details in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-details
- [S-395] Monitor Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-api-management
- [S-402] Microsoft Adoption Score Report Overview: https://learn.microsoft.com/en-us/microsoft-365/admin/adoption/adoption-score
- [S-403] Microsoft Adoption Score - Privacy: https://learn.microsoft.com/en-us/microsoft-365/admin/adoption/privacy
- [S-404] Enable Group Level Aggregates in Adoption Score: https://learn.microsoft.com/en-us/microsoft-365/admin/adoption/group-level-aggregates
- [S-405] copilotReportRoot resource type (Copilot usage reports API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/reports/resources/copilotreportroot
- [S-406] copilotReportRoot: getMicrosoft365CopilotUsageUserDetail: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/reports/copilotreportroot-getmicrosoft365copilotusageuserdetail
- [S-407] copilotReportRoot: getMicrosoft365CopilotUserCountSummary: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/reports/copilotreportroot-getmicrosoft365copilotusercountsummary
- [S-408] copilotReportRoot: getMicrosoft365CopilotUserCountTrend: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/reports/copilotreportroot-getmicrosoft365copilotusercounttrend
- [S-409] Authorization for APIs to read Microsoft 365 usage reports: https://learn.microsoft.com/en-us/graph/reportroot-authorization
- [S-411] Export Copilot metrics from the Microsoft Copilot Dashboard: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/export-copilot-metrics
- [S-412] Delegate access to the Copilot Dashboard, Agent Dashboard, and Copilot insights: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/delegate-access
- [S-413] Connect to the Agent Dashboard: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/agent-dashboard
- [S-414] Microsoft Copilot adoption report (Viva Insights template): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/microsoft-365-copilot-adoption
- [S-416] Microsoft Copilot business impact report (Viva Insights template): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/copilot-business-impact
- [S-418] Microsoft Copilot latest usage snapshot report: https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/copilot-latest-usage
- [S-421] Data freshness and availability for Copilot metrics: https://learn.microsoft.com/en-us/viva/insights/advanced/reference/metric-availability
- [S-423] Roles in Viva Insights: https://learn.microsoft.com/en-us/viva/insights/advanced/setup-maint/user-roles
- [S-425] Assign licenses (Viva Insights): https://learn.microsoft.com/en-us/viva/insights/advanced/setup-maint/assign-licenses
- [S-426] Power BI connector for Viva Insights query data: https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/power-bi-connector
- [S-427] Export query data to Microsoft Fabric (Viva Insights): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/export-query-data-microsoft-fabric
- [S-428] Create a custom consumption query (Viva Insights): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/ai-cost-query
- [S-429] Export AI cost metrics from the Consumption Dashboard: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/export-ai-cost-metrics
- [S-432] Viva Pulse licensing requirements: https://learn.microsoft.com/en-us/viva/pulse/get-started/licensing-requirements
- [S-433] Set up the in-app Viva Pulse experience (admin settings): https://learn.microsoft.com/en-us/viva/pulse/setup-admin-access/set-up-in-app-pulse-experience
- [S-434] Viva Pulse privacy and data protection: https://learn.microsoft.com/en-us/viva/pulse/get-started/privacy-and-data-protection
- [S-435] Copilot usage reports overview (Copilot Cost Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/usage-reports-overview
- [S-436] costManagementUserUsageRecord resource type: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/resources/costmanagementuserusagerecord
- [S-437] View Copilot Credit consumption in the Microsoft 365 admin center and on your Azure bill: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-compare-dashboard-views
- [S-438] View costs for Microsoft Copilot pay-as-you-go: https://learn.microsoft.com/en-us/copilot/manage/view-cost
- [S-439] Microsoft Copilot Credits report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-credits
- [S-440] Tutorial: Create and manage Cost Management exports: https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-improved-exports
- [S-441] Understand Cost Management data: https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/understand-cost-mgt-data
- [S-442] Data handling, data residency, and compliance in Agent 365 observability: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/data-residency-protection-compliance
- [S-443] Connected platforms in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/connected-platforms
- [S-444] Third-party agent observability in Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/third-party-agent-observability
- [S-445] List Copilot packages (Package Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/package/copilotpackages-list
- [S-446] Understand use case classification in Cowork and Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/business-use-case-for-agents
- [S-448] Considerations for deploying Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-considerations
- [S-449] Permissions for Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-permissions
- [S-450] Use communication compliance reports and audits: https://learn.microsoft.com/en-us/purview/communication-compliance-reports-audits
- [S-451] Get started with communication compliance: https://learn.microsoft.com/en-us/purview/communication-compliance-configure
- [S-452] Configure policy indicators in Insider Risk Management: https://learn.microsoft.com/en-us/purview/insider-risk-management-settings-policy-indicators
- [S-453] Help dynamically mitigate risks with Adaptive Protection: https://learn.microsoft.com/en-us/purview/insider-risk-management-adaptive-protection
- [S-454] Manage audit log retention policies: https://learn.microsoft.com/en-us/purview/audit-log-retention-policies
- [S-455] Export, configure, and view audit log records: https://learn.microsoft.com/en-us/purview/audit-log-export-records
- [S-456] Office 365 Management Activity API reference: https://learn.microsoft.com/en-us/office/office-365-management-api/office-365-management-activity-api-reference
- [S-457] Create auditLogQuery (Microsoft Graph): https://learn.microsoft.com/en-us/graph/api/security-auditcoreroot-post-auditlogqueries
- [S-464] Microsoft Copilot Agent Usage Report (deprecated): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents
- [S-465] Conditional Access insights and reporting workbook: https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-conditional-access-insights-reporting
- [S-466] Working with Microsoft 365 usage reports in Microsoft Graph (beta): https://learn.microsoft.com/en-us/graph/api/resources/report?view=graph-rest-beta
- [S-467] Access query results and modify existing queries (Viva Insights): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/query-results
- [S-480] Metrics in Azure Monitor: https://learn.microsoft.com/en-us/azure/azure-monitor/metrics/data-platform-metrics
- [S-481] Manage data retention in a Log Analytics workspace: https://learn.microsoft.com/en-us/azure/azure-monitor/logs/data-retention-configure
- [S-482] Log data ingestion time in Azure Monitor: https://learn.microsoft.com/en-us/azure/azure-monitor/logs/data-ingestion-time
- [S-483] Roles, permissions, and security in Azure Monitor: https://learn.microsoft.com/en-us/azure/azure-monitor/fundamentals/roles-permissions-security
