---
title: Measurement and KPIs
section: 09-measurement-kpis
status: foundation
audience: [program lead, platform owner, business owner, security and compliance reviewer, cost owner, AI council]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The overview carries the measurement model, the six principles, the reading path for eight pages, and the dimension owner table, which readers need together before opening a subpage.
---

# Measurement and KPIs

## Summary

Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork are measured with 16 KPIs in eight dimensions: adoption, business value, quality, security and compliance, reliability, cost, reuse, and governance. This section is the single home for KPI definitions, thresholds and status, value measurement, reviews and gate holds, measurement data sources and the data foundation, measurement privacy, and reporting views. It routes questions to eight pages, states six measurement principles, and names the owner of each dimension. No single Microsoft report covers all dimensions, so the program combines Microsoft 365 admin center reports, Microsoft Viva Insights, cost management, Microsoft Agent 365, Microsoft Purview, and business systems. Copilot Studio is out of scope; the commercial cloud is assumed. Agent 365 and Purview are covered where they supply measurement data.

## Purpose and audience

For program leads who run the KPI scorecard and reviews, platform owners who operate the sources and the store, business owners who set targets and supply outcome data, security and compliance reviewers who own the control KPIs, cost owners, and the AI council, which decides stage gates. Pages that produce KPI evidence link to the [KPI catalog](./kpi-catalog.md); terms are defined in the [glossary](../12-appendix/glossary.md).

## Key considerations

### Measurement overview: the model at a glance

1. **Define** each KPI and its measures ([KPI catalog](./kpi-catalog.md)).
2. **Baseline** each scenario before go-live ([value measurement](./value-measurement.md)).
3. **Measure** from the sources ([data sources](./data-sources.md)) into the KPI scorecard, and from Production into the consolidated measurement data store ([measurement data foundation](./measurement-data-foundation.md)).
4. **Set status** against each threshold ([targets and thresholds](./targets-and-thresholds.md)).
5. **Review and act** at fixed cadences ([reviews and actions](./reviews-and-actions.md)).
6. **Gate**: the AI council decides on the KPIs that section 10 names ([roadmap and maturity](../10-roadmap-maturity/index.md)).
7. **Report** through the [reporting views](./reporting-views.md).

Privacy rules apply to every step ([measurement privacy](./measurement-privacy.md)).

### Measurement overview: principles

Each principle is defined, with its adjustable default, on the linked home page:

1. **Outcomes over usage** ([targets and thresholds](./targets-and-thresholds.md)).
2. **One definition and one source of record per measure** ([KPI catalog](./kpi-catalog.md)).
3. **Compare before claiming value, and label estimates as estimates** ([value measurement](./value-measurement.md)).
4. **Control KPIs hold gates** ([reviews and actions](./reviews-and-actions.md)).
5. **A staged, group-level data foundation** ([measurement data foundation](./measurement-data-foundation.md)).
6. **Never evaluate individuals** ([measurement privacy](./measurement-privacy.md)).

### Measurement overview: reading path

| Question | Page |
|---|---|
| How is ADO-O calculated, and which source counts for it? | [KPI catalog](./kpi-catalog.md) |
| Which KPIs must a stage report, and what threshold holds the pilot gate? | [Targets and thresholds](./targets-and-thresholds.md), then [reviews and actions](./reviews-and-actions.md) |
| How do we prove that Cowork saves time? | [Value measurement](./value-measurement.md) |
| Who reviews what, when, and what happens when a KPI is in act status? | [Reviews and actions](./reviews-and-actions.md) |
| Which report gives which data, and which role can see per-user Copilot data? | [Data sources](./data-sources.md), then [measurement privacy](./measurement-privacy.md) |
| How do we store measurement data and automate the pulls safely? | [Measurement data foundation](./measurement-data-foundation.md) |
| What may we measure about people, and how long do we keep it? | [Measurement privacy](./measurement-privacy.md) |
| Where do integration service levels and cost show up? | [Reporting views](./reporting-views.md) |

### Measurement overview: dimension owners

Ownership is defined in the [KPI catalog](./kpi-catalog.md). Business owners supply value data for their scenarios, operations and support supply support and incident records, and the program lead owns the combined KPI scorecard.

| Dimension | KPI ids | Owner | Home section |
|---|---|---|---|
| Adoption | ADO-L, ADO-O | Program lead | [07 Adoption and change management](../07-adoption-change/index.md) |
| Business value | VAL-L, VAL-O | Program lead | [09 Value measurement](./value-measurement.md) |
| Quality | QUA-L, QUA-O | Platform owner | [06 Extensibility](../06-extensibility/index.md) |
| Security and compliance | SEC-L, SEC-O | Security and compliance reviewer | [05 Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md) |
| Reliability | REL-L, REL-O | Platform owner | [06 Extensibility](../06-extensibility/index.md), [08 Integration and workflows](../08-integration-workflows/index.md) |
| Cost | COS-L, COS-O | Cost owner | [03 Licensing and cost](../03-licensing-and-cost/index.md) |
| Reuse | REU-L, REU-O | Platform owner | [06 Extensibility](../06-extensibility/index.md) |
| Governance | GOV-L, GOV-O | Platform owner | [04 Governance and operating model](../04-governance-operating-model/index.md) |

## Recommendations

1. At each stage entry, pick the minimum KPI set from [targets and thresholds](./targets-and-thresholds.md) and record a baseline for every scenario before go-live.
2. Name one source of record per measure, as the [KPI catalog](./kpi-catalog.md) does, and record every reading with its source, window, sample size, and status.
3. Before the pilot, enable the admin center reports, the Microsoft Copilot Dashboard, Purview audit, cost management, and Agent 365, and give report roles to named people with least privilege ([data sources](./data-sources.md)).
4. Keep a manual KPI scorecard until Production, then build the consolidated measurement data store with its restricted load step before Scale.
5. Report assisted hours and other Microsoft-estimated signals as estimates; claim value only from value studies.
6. Publish a measurement notice before collection starts, and report people data only at group level.

## Diagrams

### D-09-01 – Measurement model at a glance

**Tier**: generic

```mermaid
flowchart LR
  subgraph PR["Privacy rules apply to every step"]
    D["Define KPIs and measures"] --> B["Record baselines"]
    B --> M["Measure from sources"]
    M --> S["Set status against thresholds"]
    S --> R["Review and act"]
    R -->|"corrective action"| M
    R --> G["Stage gate decision"]
    G --> V["Report through views"]
  end
```

**Legend**: Boxes are the steps of the measurement model; arrows show their order. The loop from review back to measurement shows that corrective actions are measured again. The outer box shows that the privacy rules cover every step.

**Caption**: Supports agreeing the order of measurement work before a stage starts: define, baseline, measure, set status, review, decide the gate, and report.

**Description**: KPIs and their measures are defined first, then baselines are recorded. Readings are measured from the sources and compared with thresholds to set a status. Reviews act on the status; corrective actions loop back into measurement. Reviews feed the stage gate decision, and results are reported through views. All steps sit inside a box labeled "Privacy rules apply to every step".

**Sources**: Facts only; see [S-460], [S-461].

### D-09-02 – Measurement landscape

**Tier**: product-specific

![Diagram of the measurement landscape: users of Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork; the Microsoft 365 tenant with the admin center reports and cost management, Viva Insights with the Microsoft Copilot Dashboard, Consumption Dashboard, and Viva Pulse, Microsoft Agent 365, Microsoft Purview, and Microsoft Entra ID; business systems; and the organization's Azure subscription with Application Insights and Azure Cost Management. Eight numbered steps show the sources feeding the KPI scorecard, which feeds the reviews and the AI council stage gate.](./diagrams/measurement-landscape.drawio.svg)

**Steps**:

1. Usage and adoption come from admin center reports and the Copilot Dashboard.
2. Cowork totals and groups come from the Cowork usage report and the Consumption Dashboard.
3. Cost comes from cost management and Azure Cost Management.
4. Inventory and agent activity come from Agent 365.
5. Control signals come from Purview and Entra.
6. Business outcomes and survey results come from business systems and Viva Pulse.
7. The scorecard, and from Production the store, feeds the reviews.
8. The AI council decides the stage gate.

**Legend**: Boxes are boundaries; the Microsoft 365 admin center and Viva Insights are dashed boxes inside the tenant. Numbered markers follow the steps; a step with two sources has a marker on each. Solid lines carry readings to the KPI scorecard; dashed lines show activity recorded in the reports and integration telemetry from Application Insights (unnumbered). Icons: Application Insights and Azure Cost Management from the Azure set [S-005], Microsoft Entra ID from the Entra set [S-003], and Microsoft Agent 365 from the Power Platform set [S-073]; People Audience, Database, Data Bar Vertical, Calendar Month, and Checkmark Circle are generic Microsoft 365 glyphs [S-002]. Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, the admin center reports and cost management, the Copilot Dashboard, the Consumption Dashboard, Viva Pulse, and Microsoft Purview have no official icon in these sets and are labeled neutral shapes.

**Caption**: Supports deciding which sources to enable and combine before the pilot, and shows how their readings reach the reviews and the stage gate.

**Description**: People use Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork, and their activity is recorded in the admin center reports. Usage and adoption come from the Copilot usage report, the Copilot Chat and Agents usage reports, and the Microsoft Copilot Dashboard in Viva Insights (step 1). Cowork totals come from the Cowork usage report and Cowork groups from the Consumption Dashboard (step 2). Cost comes from admin center cost management and from Azure Cost Management in the organization's Azure subscription (step 3). Inventory and agent activity come from Microsoft Agent 365 (step 4). Control signals come from Microsoft Purview and Microsoft Entra ID (step 5). Business outcomes come from business systems and survey results from Viva Pulse (step 6). Application Insights adds integration telemetry. All readings flow into the KPI scorecard, which from Production is the group-level store; the scorecard feeds the operational, program, and steering reviews (step 7), and the AI council decides the stage gate (step 8).

**Sources**: [S-182], [S-158], [S-256], [S-180], [S-065], [S-141], [S-184], [S-143], [S-382], [S-112], [S-465], [S-440], [S-369], [S-002], [S-003], [S-005], [S-073]

## Security, governance, and measurement implications

- Copilot and Cowork data is never used to evaluate or rank individual employees; the rules, retention, and transparency duties are in [measurement privacy](./measurement-privacy.md), and privacy controls stay in [compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md).
- Pull identities, the audit permission exception, labels, and raw extract deletion are on the [measurement data foundation](./measurement-data-foundation.md) page; exceptions follow [approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md).
- Changes to a calculation, a gate threshold, or the gate hold rule need AI council approval ([KPI catalog](./kpi-catalog.md); [decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)).
- Gate criteria and evidence packs stay in [roadmap and maturity](../10-roadmap-maturity/index.md); prices, budgets, and showback stay in [licensing and cost](../03-licensing-and-cost/index.md); the adoption reporting privacy default stays in [measuring adoption](../07-adoption-change/measuring-adoption.md).

## Known limitations and status

- Beta (verified 2026-11-23): the Copilot Cost Management API, which has no per-agent or per-policy report [S-435].
- Preview (verified 2026-11-23): the Agents usage report [S-256], the Copilot Dashboard export [S-411], and the Consumption Dashboard export [S-429].
- Frontier (verified 2026-11-23): the Cowork Value tab [S-180] and Agent 365 Business Analytics, which needs 50 or more Copilot licenses [S-446], [S-447]. Both are Microsoft-estimated signals, not value.
- Cowork coverage (verified 2026-11-23): the Copilot Dashboard has no Cowork metrics [S-141], and the Agents usage report excludes Cowork [S-256]. Cowork coverage in Adoption Score, Agent 365 activity, and DSPM AI observability is not documented by Microsoft. A Cowork task is a conversation thread, not completed work [S-180].
- APIs: Microsoft documents no API, including beta, for the Copilot Chat, Cowork, or Agents usage reports (verified 2026-11-23); unlicensed Copilot Chat use appears only in the audit log [S-466].
- Government and sovereign clouds: Adoption Score isn't available in GCC, GCC High, or DoD [S-402], and the Microsoft Graph audit query API is global cloud only [S-457]; other sources aren't assessed here.

## Deferred detail

- Numeric KPI thresholds and baselines per use case: [Targets and thresholds](./targets-and-thresholds.md) and [Value measurement](./value-measurement.md).
- Power BI and Insights Analyst report templates: [Measurement data foundation](./measurement-data-foundation.md).
- Unit economics: [Optimization and unit economics](../03-licensing-and-cost/optimization-and-unit-economics.md).
- Deferred: Organization-specific targets, baselines, and scorecard values (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Target architecture](../02-target-architecture/index.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Governance and operating model](../04-governance-operating-model/index.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Extensibility](../06-extensibility/index.md)
- [Adoption and change management](../07-adoption-change/index.md)
- [Integration and workflows](../08-integration-workflows/index.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)
- [Continuous evaluation and improvement](../11-continuous-evaluation/index.md)

## References

- [S-460] How to measure the business impact of AI, not just usage (Microsoft Adoption): https://adoption.microsoft.com/en-us/copilot/measure-business-impact/
- [S-461] Build your AI strategy in four decisions (Microsoft Adoption): https://adoption.microsoft.com/en-us/copilot/build-your-ai-strategy/
- [S-182] Microsoft Copilot usage report (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-158] Microsoft Copilot Chat Usage Report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-copilot-usage
- [S-256] Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new
- [S-180] Copilot Cowork usage (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/cowork-usage-report
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-184] How to use the Consumption Dashboard in Insights: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/ai-cost-dashboard
- [S-143] Measure Copilot impact in your organization (Viva Pulse): https://learn.microsoft.com/en-us/viva/pulse/viva-integrations/measure-copilot-impact-in-your-organization
- [S-382] Agent details in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-details
- [S-112] Learn about Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about
- [S-465] Conditional Access insights and reporting workbook: https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-conditional-access-insights-reporting
- [S-440] Tutorial: Create and manage Cost Management exports: https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-improved-exports
- [S-369] Monitor MCP server traffic in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-mcp-servers
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-435] Copilot usage reports overview (Copilot Cost Management API): https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/api/admin-settings/cost-management/usage-reports-overview
- [S-411] Export Copilot metrics from the Microsoft Copilot Dashboard: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/export-copilot-metrics
- [S-429] Export AI cost metrics from the Consumption Dashboard: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/export-ai-cost-metrics
- [S-446] Understand use case classification in Cowork and Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/business-use-case-for-agents
- [S-447] Agent 365 Business Analytics: AI value: https://learn.microsoft.com/en-us/a365-business-analytics/reference/ai-value
- [S-466] Working with Microsoft 365 usage reports in Microsoft Graph (beta): https://learn.microsoft.com/en-us/graph/api/resources/report?view=graph-rest-beta
- [S-402] Microsoft Adoption Score Report Overview: https://learn.microsoft.com/en-us/microsoft-365/admin/adoption/adoption-score
- [S-457] Create auditLogQuery (Microsoft Graph): https://learn.microsoft.com/en-us/graph/api/security-auditcoreroot-post-auditlogqueries
