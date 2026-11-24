---
title: Reporting views
section: 09-measurement-kpis
status: foundation
audience: [program lead, AI council, business owner, cost owner, security and compliance reviewer, operations and support]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The page is the single home of the six reporting views and keeps each view's KPIs, sources, cadence, owner, and access level together with the agent breakdown, the per-user data boundary, and delivery by stage, so every audience is served from one page.
---

# Reporting views

## Summary

Six reporting views give each audience only the KPIs it acts on: executive and steering, program, business owner value, cost, security and compliance, and operations. Each names its KPIs, sources, cadence, owner, and access level, with breakdowns by wave, business unit, role, and agent where the source supports them. Before Production, views are in-product reports plus the KPI scorecard; from Production, they run in the organization's reporting tool on the consolidated measurement data store, each shared with one Microsoft Entra ID group. No view holds per-user data, and peer benchmarks are context only. The operations view resolves the deferred integration, service-level, and usage dashboards, network readiness KPIs, and support KPIs. This page sets no North Star default; it applies those of the other section 09 pages.

## Purpose and audience

For the program lead, who owns most views, and the five other audiences below. Definitions: [KPI catalog](./kpi-catalog.md); status: [Targets and thresholds](./targets-and-thresholds.md); sources and roles: [Data sources](./data-sources.md). Copilot Studio is out of scope.

## Key considerations

### Reporting views: six views

| View | Audience | KPIs | Sources | Cadence | Owner | Access level |
|---|---|---|---|---|---|---|
| Executive and steering | AI council | One status per dimension; value per wave; unit cost; gate readiness; benchmarks as context | Scorecard or store; Microsoft Copilot Dashboard [S-141] | Quarterly steering review | Program lead | Steering group |
| Program | Program lead, dimension owners | All 16 KPIs by wave, business unit, role, and agent; benchmarks as context | Scorecard or store; Copilot Dashboard [S-141]; Consumption Dashboard [S-184] | Monthly program review; weekly in the pilot | Program lead | Dimension owners group |
| Business owner value | Business owners | VAL-L, VAL-O, ADO-L, ADO-O, unit cost | Store; business systems and value studies (owner-supplied) | Monthly program review | Program lead | Business owners group; own scope only |
| Cost | Cost owners, finance partner | COS-L, COS-O, showback; credits per agent, Cowork task, and Cowork session | Cost management [S-065]; Copilot Cost Management API (beta) [S-435]; Azure Cost Management [S-437]; Copilot usage report [S-182]; custom consumption query [S-428] | Monthly | Cost owner | Cost group |
| Security and compliance | Security and compliance reviewers | SEC-L, SEC-O, GOV-L, GOV-O | Purview reports [S-112]; Agent 365 registry [S-082]; incident and exception records (owner-supplied) | Monthly; weekly in the pilot | Security and compliance reviewer | Security group |
| Operations | Operations and support, platform owner | REL-L, REL-O, QUA-L, QUA-O; support; network readiness; integration service levels and usage; credits per Cowork session | Azure Monitor and Application Insights [S-395], [S-369]; Agents usage report [S-256]; custom consumption query [S-428]; service desk, network, and release records (owner-supplied) | Weekly in the pilot and wave support; otherwise monthly | Platform owner | Operations group |

"Scorecard or store": the KPI scorecard before Production, the store from Production. "Pilot" is the controlled pilot; cadences follow the [review cadence](./reviews-and-actions.md). Each access group is one Microsoft Entra ID security group whose members the platform owner adds by the view's access level. Every view is labeled Confidential, with access logged ([data protection](./measurement-data-foundation.md#data-foundation-data-protection)). The reporting tool is the organization's choice. The Viva Insights Power BI templates are not views and stay in the restricted analyst workspace. Staged foundation and store ownership: [Measurement data foundation](./measurement-data-foundation.md).

### Reporting views: what each view shows

- **Executive and steering**: one [status](./targets-and-thresholds.md) per dimension, value per wave against baseline, unit cost ([section 03](../03-licensing-and-cost/optimization-and-unit-economics.md)), and [stage gate](../10-roadmap-maturity/index.md) readiness. Copilot Dashboard benchmarks need 50 or more Copilot or Viva Insights licenses; external ones represent at least 20 companies and are modeled approximations [S-141]. They are shown with that requirement, never as targets.
- **Program**: all 16 KPIs with the breakdowns, benchmarks as context with the same license requirement, and the KPI extract for the [evidence pack](./reviews-and-actions.md). Cowork adoption by group comes from the Consumption Dashboard; the Copilot Dashboard doesn't cover Cowork ([source of record](./kpi-catalog.md)).
- **Business owner value**: the owner's scenarios and workflows only, labeled measured or directional ([Value measurement](./value-measurement.md)); Copilot assisted hours appear only as a labeled Microsoft-estimated signal.
- **Cost**: COS-L license utilization and spending policy hygiene; COS-O budget variance, credits per agent, and credits per Cowork task, labeled conversation threads, not completed work; [showback](../03-licensing-and-cost/usage-tracking-and-showback.md). From Production, credits per Cowork session by group from the custom consumption query, labeled sessions (the billable unit). Azure shows Cowork credits under the billing label "Microsoft Copilot Studio" [S-437].
- **Security and compliance**: SEC and GOV as group-level counts only; investigations stay in Purview.
- **Operations**: REL and QUA; support volume and resolution against the [section 07 targets](../07-adoption-change/support-and-feedback.md); [network runbook](../08-integration-workflows/network-runbook.md) readiness; integration service levels ([integration operations](../08-integration-workflows/integration-operations.md)) and usage ([reference designs](../08-integration-workflows/reference-designs.md)); credits per Cowork session by group, labeled sessions. It resolves the deferred integration, service-level, and usage dashboards, network readiness KPIs, and support KPIs of sections 07 and 08.

### Reporting views: agent breakdown

Views break measures down by agent only where the source supports it:

- Agents usage report (preview, verified 2026-11-23): declarative, SharePoint, and custom-engine agents, licensed and unlicensed users; no Cowork [S-256].
- Agent 365 activity: active users, sessions, exceptions, and run time for Agent Builder, SharePoint, and Agents Toolkit agents; no Cowork [S-382]. Third-party agent insights need Agent 365 or Microsoft 365 E7 [S-081] ([plans](../03-licensing-and-cost/purchasing-and-bundles.md)).
- Cost management Agent view: credit usage per agent [S-065].
- Audit aggregate: agents and plugins monthly, small agents merged under the [restricted load step](./measurement-data-foundation.md) rule.

### Reporting views: no per-user data

No view holds per-user data, and no view is built that would need it. The section 03 [license review](../03-licensing-and-cost/license-lifecycle.md) stays in the Microsoft 365 admin center with the report roles in [Data sources](./data-sources.md); investigations stay in Microsoft Purview under [section 05](../05-security-compliance-responsible-ai/incident-response.md). Rules: [Measurement privacy](./measurement-privacy.md).

### Reporting views: delivery by stage

- **Foundation and Controlled pilot**: in-product reports plus the KPI scorecard (the scorecard tool is the organization's choice).
- **From Production**: views in the organization's reporting tool on the store, one Entra group per view, reviewed quarterly with access reviews in Microsoft Entra ID Governance [S-202] ([section 04](../04-governance-operating-model/monitoring-and-improvement.md)).
- **Any stage**: leaders with Copilot Dashboard access can delegate it to up to 75 people in the tenant, who see the same aggregated insights [S-412]; delegation needs 50 or more Copilot or Viva Insights licenses [S-141].

## Recommendations

1. Create one Microsoft Entra ID security group per view before sharing it.
2. Test the business owner scope filter with two owners before go-live.
3. Label every view Confidential and turn on access logging before the first share.
4. Show benchmarks only with their license requirement, beside the baseline-relative target.
5. Label Cowork task measures as conversation threads and Cowork session measures as sessions in every view.
6. Answer per-user data requests with the license review or a Purview investigation, never a new view.

## Diagrams

### D-09-17 – Audiences and access

**Tier**: generic

```mermaid
flowchart LR
  ST["Group-level store (from Production)"] --> D["Group-level KPI data"]
  IR["In-product reports and KPI scorecard (before Production)"] --> D
  D --> V1["Executive and steering view"]
  D --> V2["Program view"]
  D --> F{"Owner scope filter"}
  F --> V3["Business owner value view"]
  D --> V4["Cost view"]
  D --> V5["Security and compliance view"]
  D --> V6["Operations view"]
  V1 --> G1["Steering access group"] --> A1["AI council"]
  V2 --> G2["Program access group"] --> A2["Program lead and dimension owners"]
  V3 --> G3["Business owner access group"] --> A3["Business owners, own scope only"]
  V4 --> G4["Cost access group"] --> A4["Cost owners and finance partner"]
  V5 --> G5["Security access group"] --> A5["Security and compliance reviewers"]
  V6 --> G6["Operations access group"] --> A6["Operations and support, platform owner"]
```

**Legend**: Rectangles are data, views, access groups, and audiences; the diamond is the scope filter; arrows show which data reaches which audience through which group.

**Caption**: Supports deciding who may see each reporting view and through which access group.

**Description**: Group-level KPI data comes from in-product reports and the KPI scorecard before Production and from the store from Production. It feeds six views: executive and steering, program, business owner value, cost, security and compliance, and operations. The business owner value view passes through a scope filter, so each owner sees only their own scenarios and workflows. Each view has one access group, and each group gives one audience access: the AI council; the program lead and dimension owners; business owners; cost owners and the finance partner; security and compliance reviewers; and operations and support with the platform owner.

**Sources**: North Star design

### D-09-18 – Views on the store with Microsoft Entra groups

**Tier**: product-specific

![Diagram of reporting views: in the organization's measurement environment, the consolidated measurement data store feeds the reporting tool, which serves six views labeled Confidential; each view is shared with one Microsoft Entra ID security group that gives the audiences of the six views access; the business owner value view is filtered to the owner's scope; the executive and steering view adds Microsoft Copilot Dashboard benchmarks as context; the operations view adds integration telemetry and support records; the per-user license review stays in the Microsoft 365 admin center with the license review roles; Microsoft Entra ID Governance reviews access to every view quarterly.](./diagrams/reporting-views.drawio.svg)

**Steps**:

1. The store feeds the reporting tool.
2. Each view is shared with one Entra group.
3. The business owner view is filtered to the owner's scope.
4. The executive view adds Copilot Dashboard benchmarks as context.
5. The operations view adds integration telemetry and support records.
6. The per-user license review stays in the admin center.
7. Access to every view is reviewed quarterly.

**Legend**: Boundary boxes show scopes; the dashed inner box groups the six views; numbered markers match the Steps list; unnumbered connectors continue the preceding step. Official Microsoft Entra icons [S-003] for Microsoft Entra ID and Microsoft Entra ID Governance. Generic Microsoft 365 glyphs [S-002]: Database for the consolidated measurement data store and Chart Multiple for the reporting tool (neither has an official icon), Data Bar Vertical for the six views, and People Team and People Audience for the audiences. The Microsoft Copilot Dashboard, the Microsoft 365 admin center, and the integration telemetry and support records have no official icon in these sets and are labeled neutral shapes.

**Caption**: Shows how views reach their audiences only through Microsoft Entra groups, and which data stays outside the views.

**Description**: In the organization's measurement environment, the consolidated measurement data store feeds the reporting tool, the organization's choice, which serves six views labeled Confidential. Each view is shared with one Microsoft Entra ID security group, which gives the audiences of the six views access. The business owner value view is filtered to the owner's scope. In the Microsoft 365 tenant, the Microsoft Copilot Dashboard adds benchmarks as context to the executive and steering view where 50 or more Copilot or Viva Insights licenses are assigned, and leaders can delegate dashboard access. The operations view adds integration telemetry and support records. The per-user license review stays in the Microsoft 365 admin center with the license review roles. Microsoft Entra ID Governance reviews access to every view quarterly.

**Sources**: [S-002], [S-003], [S-141], [S-202], [S-412]

## Security, governance, and measurement implications

- Views read group-level data only; access is by Entra group, logged, and reviewed quarterly ([access reviews](../04-governance-operating-model/monitoring-and-improvement.md)), which need Microsoft Entra ID Governance or Microsoft Entra Suite [S-202].
- An act or "no data" status in a view follows the corrective actions and gate rule in [Reviews and actions](./reviews-and-actions.md).
- Adding a KPI to a view follows the [catalog change control](./kpi-catalog.md).

## Known limitations and status

All verified 2026-11-23.

- The Agents usage report is preview [S-256]; Agent 365 activity doesn't cover Cowork [S-382]. A per-agent breakdown of Cowork use: not documented by Microsoft (verified 2026-11-23).
- The Copilot Cost Management API is beta and not supported for production use [S-435]; the cost view then uses the admin center export ([fallback](./measurement-data-foundation.md)).
- Below 50 Copilot or Viva Insights licenses, no benchmarks appear [S-141]; views show the baseline-relative target only.
- The custom consumption query is worldwide only [S-428]; government and sovereign clouds are caveats.

## Deferred detail

- Deferred: Report layouts in the organization's reporting tool (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Measurement and KPIs overview](./index.md)
- [KPI catalog](./kpi-catalog.md)
- [Targets and thresholds](./targets-and-thresholds.md)
- [Reviews and actions](./reviews-and-actions.md)
- [Measurement data foundation](./measurement-data-foundation.md)
- [Measurement privacy](./measurement-privacy.md)
- [Integration operations](../08-integration-workflows/integration-operations.md)
- [Support and feedback](../07-adoption-change/support-and-feedback.md)
- [Usage tracking and showback](../03-licensing-and-cost/usage-tracking-and-showback.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-112] Learn about Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-182] Microsoft Copilot usage report (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-184] How to use the Consumption Dashboard in Insights: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/ai-cost-dashboard
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-256] Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new
- [S-369] Monitor MCP server traffic in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-mcp-servers
- [S-382] Agent details in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-details
- [S-395] Monitor Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-api-management
- [S-412] Delegate access to the Copilot Dashboard, Agent Dashboard, and Copilot insights: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/delegate-access
- [S-428] Create a custom consumption query (Viva Insights): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/ai-cost-query
- [S-435] Copilot usage reports overview (Copilot Cost Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/usage-reports-overview
- [S-437] View Copilot Credit consumption in the Microsoft 365 admin center and on your Azure bill: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-compare-dashboard-views
