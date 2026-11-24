---
title: Measurement data foundation
section: 09-measurement-kpis
status: foundation
audience: [platform owner, program lead, cost owner, finance partner, security and compliance reviewer]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The page is the single home of eleven connected measurement data defaults that must be read together to build and audit one data flow.
---

# Measurement data foundation

## Summary

No single Microsoft report covers the eight KPI dimensions, and several sources keep only 7 to 30 days of history or have no API. This page is the single home of the measurement data defaults: the staged foundation, with the KPI scorecard as the evidence of record until Production and the group-level consolidated measurement data store (the store) from then on; snapshots; the restricted load step, which deletes raw extracts within 7 days; the drop zone; reports without an API; identities and automation; the Microsoft Purview audit role; data protection; and the cost pipeline.

## Purpose and audience

For platform owners, program leads, cost owners, finance partners, and security and compliance reviewers who build, feed, or approve the measurement data flow for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork (Cowork). Sources: [Data sources](./data-sources.md); measures: [KPI catalog](./kpi-catalog.md). Copilot Studio is out of scope.

## Key considerations

### Data foundation: stages

North Star default, adjustable (decided 2026-11-23):

| Stage | How sources combine | Evidence of record | Owner |
|---|---|---|---|
| Foundation, Controlled pilot | In-product reports combined manually in the KPI scorecard (tool: the organization's choice) | Scorecard readings | Program lead |
| Production | Store built during Production, running before Scale; scorecard history loaded | Scorecard, then the store | Program lead (contents); platform owner (store) |
| Scale, Agentic enterprise | Store feeds the six [reporting views](./reporting-views.md) and the unit economics workbook | Store | Program lead; platform owner |

Each reading records measure and review date; source, window, and source status (for example Microsoft Copilot Dashboard, 28 days, generally available); value, sample size, and result label ([sample rule](./value-measurement.md)); status ([status rule](./targets-and-thresholds.md)); and owner note with any corrective action.

### Data foundation: store ownership and contents

North Star default, adjustable: the platform owner operates the store and grants access according to each reporting view's access level; the program lead decides what it holds. It holds group-level data only; per-user data stays in the Microsoft tools for the [section 03 license review](../03-licensing-and-cost/license-lifecycle.md) and section 05 investigations. Access is reviewed quarterly in the section 04 access reviews ([Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)) with Microsoft Entra access reviews [S-202]. Store technology and hosting: the organization's choice.

### Data foundation: store inputs

| Input | Method (status) | Load path (direct, restricted load step, never loaded) | Identity | Fallback | Cadence |
|---|---|---|---|---|---|
| Copilot usage summary and trend | Graph, v1.0 [S-407], [S-408] | Direct | Managed identity (`Reports.Read.All`) | Microsoft 365 admin center reading | Monthly |
| Microsoft Viva Insights queries | Fabric Dataflow Gen2, scheduled [S-427] | Restricted load step | Named analyst | CSV upload | Weekly |
| Custom consumption query | Auto-refresh to Azure Data Lake [S-428] | Restricted load step | Named analyst | Dataflow, copy job | Weekly |
| Cowork CSV | Manual upload, Cowork usage report [S-180] | Restricted load step (by group only with privacy approval) | Named report reader | Tenant-level reading | Monthly |
| Derived Cowork users and retention | From billable sessions | Restricted load step | Load-step identity | Dashboard value | Monthly, reconciled |
| Consumption Dashboard export | Export (preview) [S-429] | Restricted load step | Named analyst | – | Fallback only |
| Reports without an API | Owner-supplied reading [S-466] | Direct | Program lead | – | Monthly |
| Cost Management API group and service records | Graph (beta) [S-435] | Direct | Managed identity | Admin center export [S-065] | Daily |
| Azure cost exports | Scheduled exports [S-440] | Direct | Managed identity (Azure role: the organization's choice) | Manual export | Daily |
| Microsoft Agent 365 inventory | Registry export [S-082]; Package Management API (Agent 365 license) [S-445] | Direct | Named reader; managed identity | Registry export | Weekly |
| Purview | Report counts; Graph audit query [S-457] | Counts direct; audit restricted load step | Named viewer [S-449]; managed identity | Portal export [S-455] | Monthly; posture weekly |
| Integration telemetry | Application Insights, Log Analytics [S-369] | Direct | Managed identity | – | Monthly |
| Owner records, scorecard history | Upload | Direct | Program lead | – | Monthly; history once |
| Copilot usage report user table [S-182]; Copilot Dashboard export (preview) [S-411] | – | Never loaded | – | – | – |

### Data foundation: restricted load step

North Star default, adjustable (decided 2026-11-23; threshold and deletion: analysis decision 2026-11-23). The platform owner runs one restricted load step for every row-level extract: Purview audit, Viva Insights queries including the custom consumption query, the monthly Cowork CSV, and the Consumption Dashboard export as a manual fallback where the query isn't available. All arrive through the drop zone.

1. Pull or upload the extract into the restricted landing area through the drop zone.
2. Aggregate to groups at or above the section 07 minimum ([Measuring adoption](../07-adoption-change/measuring-adoption.md)): the source's own threshold or 10 people, whichever is higher (Viva Insights default 10, at least 5 [S-154]).
3. Merge agents with fewer than 10 distinct users in a month into "other agents".
4. Load the aggregate into the store.
5. Delete the raw extract right after a successful aggregation, and at the latest 7 days after extraction; log every deletion.
6. Repeat a failed aggregation with a new pull.

The Copilot usage report user table and the Copilot Dashboard export are never loaded. The Cowork CSV, the one admin center export loaded, gives Cowork tasks by group only where the section 07 privacy assessment has approved identifiable reports, because concealed IDs can't be matched to groups; otherwise only tenant totals. This page is the home of the raw extract deletion rule; [Measurement privacy](./measurement-privacy.md) links it.

### Data foundation: drop zone

North Star default, adjustable (analysis decision 2026-11-23): manual and delegated extracts enter the restricted landing area only through a write-only drop zone, where named role holders add files but can't read or list them.

- Viva Insights queries: the Fabric dataflow (signed in with the analyst's organizational account) writes to the drop zone where the landing area is a supported Dataflow Gen2 destination, for example a Fabric lakehouse; otherwise a Fabric copy job moves the data there [S-427].
- Custom consumption query: Microsoft names Azure Data Lake as an output but documents only a connection link, no setup (verified 2026-11-23) [S-428], [S-467]; test it at build time, with the dataflow and copy job as the alternative.
- Manual CSVs (Cowork CSV, Consumption Dashboard export): downloaded only on a managed device, uploaded right away, deleted locally; every upload is logged.
- Group attributes: the load-step identity looks up department or organization in Microsoft Entra ID at load time through Microsoft Graph, with the application permission `User.Read.All` and recorded admin consent. No mapping table is kept; lookup results are discarded with the raw extract. Viva Insights extracts use their own HR attributes; the organizational data file is never copied into the landing area.

### Data foundation: reports without an API

North Star default, adjustable (analysis decision 2026-11-23). Microsoft offers no API, including beta, for the Copilot Chat, Cowork, and Agents usage reports (verified 2026-11-23) [S-405], [S-466]:

- Cowork users, credits, sessions, and retained users by group: the custom consumption query [S-428]. Users and retention are derived from billable sessions and labeled "users with at least one billable Cowork session" and retention over 7-day periods. The program lead reconciles the tenant total monthly with the Consumption Dashboard or Cowork report; a gap above the 10% [tolerance band](./targets-and-thresholds.md) is noted in the scorecard, and the dashboard value counts for the KPI.
- Agent use and Copilot Chat use: the monthly audit aggregate.
- Cowork tasks: the Cowork CSV. Viva Insights lists its "Cowork task" metric for the Consumption Dashboard only, not advanced analysis [S-420], and the consumption query's metrics are fixed [S-428] (verified 2026-11-23); if the metric becomes exportable, Cowork tasks move to that automated path.
- Unlicensed Copilot Chat share and Agents usage report totals: monthly tenant-level readings [S-256].

Section 11 tracks new APIs.

### Data foundation: identities and automation

North Star default, adjustable (analysis decision 2026-11-23):

- Automation classification: every measurement pull and the restricted load step are High tier ([Risk tiers](../04-governance-operating-model/risk-tiers.md)), because of app-only access to audit and per-user data, with a Medium service level ([Integration operations](../08-integration-workflows/integration-operations.md)): recovery within 1 business day; a missed run is repeated and shows as "no data".
- Pull identities: one managed identity per automated pull (cost, usage reports, audit) [S-357] with least-privilege application permissions and recorded admin consent, run as a section 08 automation workflow with an integration record ([automation identity pattern](../08-integration-workflows/itsm-integration.md)). A separate load-step identity is the only identity with access to the restricted landing area. Named members of the platform owner's team hold the Insights Analyst and Audit Reader roles.
- `AuditLogsQuery.Read.All` covers all services [S-457], so it is a section 04 exception ([Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)), renewed each quarter until a Copilot-scoped permission exists.
- The platform owner owns the integration records and the audit permission exception, which the security and compliance reviewer and the AI council approve under section 04.

### Data foundation: Purview audit role

North Star default, adjustable (decided 2026-11-23; monthly query: analysis decision 2026-11-23): Purview supplies control KPIs as group-level counts from its reports and supports section 05 [investigations](../05-security-compliance-responsible-ai/incident-response.md). The restricted load step also aggregates a monthly agent and plugin usage breakdown from `CopilotInteraction` records (`AgentId`, `AgentName`, `AISystemPlugin`, `AppHost`) [S-103]. Audit is never the source of record for adoption or value. Verified 2026-11-23:

- Audit (Standard) keeps 180 days; custom policies extend retention with E5 or the 10-year add-on [S-454].
- Portal export (up to 50,000 rows in Standard, 1,000,000 in Premium [S-455]) is the manual fallback only.
- The Management Activity API keeps 7 days of content [S-456], so it isn't used for measurement.
- The Graph audit query is v1.0, with `AuditLogsQuery.Read.All` [S-457]. Verification conflict: the v1.0 record-type list lacks `CopilotInteraction`, which beta has [S-457]; until v1.0 lists it, filter by operation name (`operationFilters`) and compare the first run with a portal search.

### Data foundation: snapshot cadence

North Star default, adjustable (decided 2026-11-23): "Monthly if history is under 13 months; weekly if 30 days or less; from Production". Where time permits, start Agent 365 activity and data security posture snapshots at the controlled pilot.

| Short-history source | History | Snapshot |
|---|---|---|
| Agent 365 observability | 30 days [S-442] | Weekly |
| Data security posture trend | 30 days [S-112] | Weekly |
| Agents usage report (preview) | 7 or 30 days [S-256] | Monthly reading of the 30-day window (no API) |
| Purview audit | 180 days [S-454] | Monthly query |

### Data foundation: data protection

North Star default, adjustable (analysis decision 2026-11-23):

| Location | Label (section 05) | Access | Logging and review |
|---|---|---|---|
| Restricted landing area and drop zone | Highest confidential label of the [labeling baseline](../05-security-compliance-responsible-ai/data-protection.md); encrypted | Load-step identity only; drop zone write-only | Access, uploads, deletions logged; quarterly review |
| Store | Confidential | Per view, granted by the platform owner | Access logged; quarterly review |
| Report views | Confidential, inherited from the store | Entra groups per [view](./reporting-views.md) | Access logged; quarterly review |
| Restricted Power BI analyst workspace | The landing area's label | Named Insights Analysts | Access logged; quarterly review |

Labels apply where the technology supports Microsoft Purview sensitivity labels; otherwise the classification is a resource tag [S-370] or a Purview Data Map classification, with the same controls (encryption, named-identity access, access logging, quarterly review). Reports always carry the label. Verified 2026-11-23: Fabric and Power BI items take labels, with downstream inheritance (with limitations); in the service, labels restrict access only through Fabric protection policies, and protection follows supported exports, not .csv [S-478]. On Azure Data Lake files, labels are only Data Map metadata (preview), and Purview data governance is retiring [S-479], so prefer a resource tag there.

The Viva Insights Power BI templates import one de-identified row per person: only the named Insights Analysts use them, in the restricted analyst workspace, never shared or published; refreshed data replaces old data, template files outside the workspace are deleted, and results reach others only as group-level numbers through the restricted load step and the store.

### Data foundation: cost pipeline

North Star default, adjustable (resolves the section 03 deferred entries): from Production, the store loads Copilot Cost Management API group and service records daily, with the admin center cost management export as the manual fallback [S-065], and Azure Cost Management scheduled exports for pay-as-you-go [S-440]. User records are not loaded. The [unit economics workbook](../03-licensing-and-cost/optimization-and-unit-economics.md) reads the store; showback stays in [Usage tracking and showback](../03-licensing-and-cost/usage-tracking-and-showback.md).

- Cost Management API (beta; production use not supported; verified 2026-11-23): one completed UTC day per call; paging isn't a point-in-time snapshot; a 503 error isn't zero consumption; no per-agent or per-policy report [S-435]. Group records need `CopilotCostManagement-UserData.Read.All`, service records `CopilotCostManagement-Reports.Read.All` [S-435], [S-436].
- Azure shows Cowork credits under Microsoft's billing label "Microsoft Copilot Studio" and doesn't show prepaid capacity packs; reconcile with the monthly bill [S-437].

### Data foundation: report templates

- Viva Insights Power BI templates need the Insights Analyst role [S-423]: adoption [S-414], impact [S-415], business impact [S-416], and employee experience outcomes [S-419] are generally available; headlines [S-417] and latest usage snapshot [S-418] are preview (verified 2026-11-23). The data protection default applies.
- The Microsoft 365 usage analytics app documents no Copilot coverage [S-463].
- The six [reporting views](./reporting-views.md) run on the store in the organization's reporting tool (the organization's choice).

### Data foundation: edge cases

- Late cost data: reviews use the documented latency (Azure up to 24 hours [S-438]).
- Failed beta automation: the inputs table's fallback applies; the reading shows "no data" until recovery.
- Data location: residency guidance in [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) and [Tenant and environments](../08-integration-workflows/tenant-and-environments.md).

## Recommendations

1. Record every scorecard reading with all fields from Foundation on, and load that history at Production.
2. Test aggregation, the 7-day deletion, and its log before the first row-level extract.
3. Create the integration records, managed identities, admin consents, and the audit exception before the first automated pull.
4. Start weekly Agent 365 and posture snapshots at the controlled pilot where time permits.
5. Reconcile derived Cowork values and Azure cost every month.
6. Share Power BI template results only as group-level numbers.

## Diagrams

### D-09-13 – Staged measurement data foundation

**Tier**: generic

```mermaid
flowchart LR
  subgraph S1["Foundation and Controlled pilot"]
    A["In-product reports"] --> B["Scorecard combined manually"]
    B --> C["Readings: evidence of record"]
  end
  subgraph S2["Production"]
    D["Row-level extracts"] --> E["Restricted load step: aggregate, delete raw"]
    E --> F["Group-level store with snapshots"]
    G["Group-level sources"] --> F
  end
  subgraph S3["Scale and Agentic enterprise"]
    H["Reporting views on the store"]
  end
  C -- "history loaded" --> F
  F --> H
```

**Legend**: Outer boxes are maturity stages; inner boxes are data and activities; arrows show data flow, and the labeled arrow shows the scorecard history moving into the store.

**Caption**: Supports deciding when manual scorecard readings give way to the consolidated store and what counts as the evidence of record at each stage.

**Description**: In Foundation and Controlled pilot, in-product reports are combined manually in the scorecard, and its readings are the evidence of record. In Production, row-level extracts pass through the restricted load step, which aggregates them and deletes the raw data, while group-level sources load directly; both feed a group-level store with snapshots, and the scorecard history is loaded into it. In Scale and Agentic enterprise, the reporting views run on the store.

**Sources**: North Star design (decided 2026-11-23); short source history [S-442], [S-454]

### D-09-14 – Production data flow with the restricted load step

**Tier**: product-specific

![Diagram of the Production measurement data flow: in the Microsoft 365 tenant, the admin center's cost management and Copilot usage report load directly into the consolidated measurement data store, as do Microsoft Agent 365 snapshots; in the organization's Azure subscription, Azure Cost Management exports and integration telemetry load directly; Viva Insights queries, Microsoft Purview audit, and the Cowork usage report CSV enter the restricted landing area through the drop zone, and the restricted load step aggregates them and deletes the raw extract within 7 days before loading the store; owner-supplied records and the scorecard history are loaded; managed identities run the pulls; the store feeds the reporting tool and the unit economics workbook, with access by Microsoft Entra ID group and quarterly Microsoft Entra ID Governance access reviews.](./diagrams/measurement-data-foundation.drawio.svg)

**Steps**:

1. Managed identities run each pull; the Cost Management API (beta) delivers daily group and service records, with the admin center export as the fallback.
2. Azure Cost Management delivers scheduled exports.
3. Graph delivers Copilot usage summary and trend.
4. Row-level extracts (audit, Viva Insights queries, the consumption query, the Cowork CSV) enter the restricted landing area through the drop zone.
5. The restricted load step aggregates at the section 07 minimum and deletes the raw extract within 7 days.
6. Short-history sources are snapshotted weekly or monthly.
7. Owner-supplied records and the scorecard history are loaded.
8. The store feeds the reports and the unit economics workbook; store and views are labeled Confidential, and access is by Entra group, logged, and reviewed quarterly.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; unnumbered solid connectors continue the preceding step or show the other direct loads, and dashed connectors show identity and access relations. Official Azure icons [S-005] for Azure Cost Management, Cost Export, Application Insights, Log Analytics Workspaces, Managed Identities, and Storage Accounts (the restricted landing area, Azure shown as an example); official Microsoft Entra icons [S-003] for Microsoft Entra ID and Microsoft Entra ID Governance; the official Microsoft Agent 365 icon from the Power Platform set [S-073]; generic Microsoft 365 glyphs [S-002] for the restricted load step (Lock Shield), the consolidated measurement data store (Database), the reporting tool (Chart Multiple), the unit economics workbook (Data Trending), and owner-supplied records (Clipboard Task List). Icon gaps: the Microsoft 365 admin center is a labeled boundary box; its Cowork usage report, Copilot usage report, and cost management, as well as Viva Insights and Microsoft Purview, are labeled neutral shapes; the restricted load step and the store use generic glyphs, and the drop zone is named in the landing area label.

**Caption**: Shows which data loads directly and which passes the restricted load step, so the platform owner can build the Production data flow with no per-user data in the store.

**Description**: In the Microsoft 365 tenant, the admin center's cost management (Cost Management API, beta) and Copilot usage report (Graph summary and trend) load directly into the consolidated measurement data store, and Microsoft Agent 365 activity is snapshotted into it. In the organization's Azure subscription, shown as an example, Azure Cost Management feeds scheduled cost exports, and Application Insights with Log Analytics supply integration telemetry; both load directly. Viva Insights queries, Microsoft Purview audit, and the monthly Cowork usage report CSV enter the restricted landing area through its drop zone; the restricted load step aggregates them at the section 07 minimum, deletes the raw extract within 7 days, and loads the aggregate. Owner-supplied records and the scorecard history are loaded as well. Managed identities run the pulls, and a separate load-step identity reads the landing area. The store feeds the reporting tool and the unit economics workbook; Microsoft Entra ID groups control access to the views, and Microsoft Entra ID Governance reviews that access every quarter.

**Sources**: [S-002], [S-003], [S-005], [S-073], [S-103], [S-180], [S-202], [S-407], [S-427], [S-428], [S-435], [S-440], [S-442], [S-457]

## Security, governance, and measurement implications

- No per-user data reaches the store or a view; rules on individual evaluation and per-user use: [Measurement privacy](./measurement-privacy.md).
- Measurement automations follow [Integration operations](../08-integration-workflows/integration-operations.md); the audit exception uses the [exception template](../12-appendix/exception-template.md). Store readings evidence the [KPI catalog](./kpi-catalog.md) measures and the [stage gates](../10-roadmap-maturity/index.md).

## Known limitations and status

All verified 2026-11-23.

- Beta: Copilot Cost Management API [S-435]. Preview: Consumption Dashboard export [S-429], Copilot Dashboard export [S-411], Agents usage report [S-256].
- Not documented by Microsoft: a scheduled admin center export; the custom consumption query's table names for the Fabric connector [S-427]. The query is worldwide only [S-428].
- Graph audit query: global cloud only [S-457]; government and sovereign clouds are caveats.
- Write-only drop zone access depends on the chosen technology.

## Deferred detail

- Deferred: Automation of source snapshots and the restricted load step (deepen in 11-continuous-evaluation)
- Deferred: Store implementation on the organization's chosen technology (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Measurement and KPIs overview](./index.md)
- [Data sources](./data-sources.md)
- [Measurement privacy](./measurement-privacy.md)
- [Reporting views](./reporting-views.md)
- [Usage tracking and showback](../03-licensing-and-cost/usage-tracking-and-showback.md)
- [ITSM integration](../08-integration-workflows/itsm-integration.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-112] Learn about Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about
- [S-154] Manage settings for the Microsoft Copilot Dashboard, Agent Dashboard, and Viva Insights web app: https://learn.microsoft.com/en-us/viva/insights/advanced/admin/manage-settings-copilot-dashboard
- [S-180] Copilot Cowork usage (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/cowork-usage-report
- [S-182] Microsoft Copilot usage report (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-256] Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new
- [S-357] Managed identities for Azure resources: https://learn.microsoft.com/en-us/entra/identity/managed-identities-azure-resources/overview
- [S-369] Monitor MCP server traffic in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-mcp-servers
- [S-370] Use tags to organize your Azure resources: https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/tag-resources
- [S-405] copilotReportRoot resource type (Copilot usage reports API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/reports/resources/copilotreportroot
- [S-407] copilotReportRoot: getMicrosoft365CopilotUserCountSummary: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/reports/copilotreportroot-getmicrosoft365copilotusercountsummary
- [S-408] copilotReportRoot: getMicrosoft365CopilotUserCountTrend: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/reports/copilotreportroot-getmicrosoft365copilotusercounttrend
- [S-411] Export Copilot metrics from the Microsoft Copilot Dashboard: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/export-copilot-metrics
- [S-414] Microsoft Copilot adoption report (Viva Insights template): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/microsoft-365-copilot-adoption
- [S-415] Microsoft Copilot impact report (Viva Insights template): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/microsoft-365-copilot-impact
- [S-416] Microsoft Copilot business impact report (Viva Insights template): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/copilot-business-impact
- [S-417] Copilot headlines report (Viva Insights template): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/copilot-headlines
- [S-418] Microsoft Copilot latest usage snapshot report: https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/copilot-latest-usage
- [S-419] Copilot employee experience outcomes report: https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/copilot-employee-experience-outcome-report
- [S-420] Advanced analysis metric descriptions: https://learn.microsoft.com/en-us/viva/insights/advanced/reference/metrics
- [S-423] Roles in Viva Insights: https://learn.microsoft.com/en-us/viva/insights/advanced/setup-maint/user-roles
- [S-427] Export query data to Microsoft Fabric (Viva Insights): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/export-query-data-microsoft-fabric
- [S-428] Create a custom consumption query (Viva Insights): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/ai-cost-query
- [S-429] Export AI cost metrics from the Consumption Dashboard: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/export-ai-cost-metrics
- [S-435] Copilot usage reports overview (Copilot Cost Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/usage-reports-overview
- [S-436] costManagementUserUsageRecord resource type: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/resources/costmanagementuserusagerecord
- [S-437] View Copilot Credit consumption in the Microsoft 365 admin center and on your Azure bill: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-compare-dashboard-views
- [S-438] View costs for Microsoft Copilot pay-as-you-go: https://learn.microsoft.com/en-us/copilot/manage/view-cost
- [S-440] Tutorial: Create and manage Cost Management exports: https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-improved-exports
- [S-442] Data handling, data residency, and compliance in Agent 365 observability: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/data-residency-protection-compliance
- [S-445] List Copilot packages (Package Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/package/copilotpackages-list
- [S-449] Permissions for Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-permissions
- [S-454] Manage audit log retention policies: https://learn.microsoft.com/en-us/purview/audit-log-retention-policies
- [S-455] Export, configure, and view audit log records: https://learn.microsoft.com/en-us/purview/audit-log-export-records
- [S-456] Office 365 Management Activity API reference: https://learn.microsoft.com/en-us/office/office-365-management-api/office-365-management-activity-api-reference
- [S-457] Create auditLogQuery (Microsoft Graph): https://learn.microsoft.com/en-us/graph/api/security-auditcoreroot-post-auditlogqueries
- [S-463] Microsoft 365 usage analytics overview: https://learn.microsoft.com/en-us/microsoft-365/admin/usage-analytics/usage-analytics
- [S-466] Working with Microsoft 365 usage reports in Microsoft Graph (beta): https://learn.microsoft.com/en-us/graph/api/resources/report?view=graph-rest-beta
- [S-467] Access query results and modify existing queries (Viva Insights): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/query-results
- [S-478] Information protection in Fabric: https://learn.microsoft.com/en-us/fabric/governance/information-protection
- [S-479] Learn about sensitivity labels in Microsoft Purview Data Map (preview): https://learn.microsoft.com/en-us/purview/data-map-sensitivity-labels
