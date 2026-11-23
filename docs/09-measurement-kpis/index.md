---
title: Measurement and KPIs
section: 09-measurement-kpis
status: foundation
audience: [program lead, platform owner, business owner, security and compliance reviewer]
last-reviewed: 2026-11-19
length-justification: The KPI catalog is the single home for the cost, governance, and security measures that sections 03, 04, and 05 define, the reuse measures from section 06, the adoption measures from section 07, and the integration measures from section 08, so the extended definitions must stay together in one table.
---

# Measurement and KPIs

## Summary

Microsoft 365 Copilot and Copilot Cowork are measured across eight KPI dimensions: adoption, business value, quality, security and compliance, reliability, cost, reuse, and governance. Each KPI is a leading indicator or an outcome measure. No single Microsoft report covers all eight, so the program combines admin center reports, the Copilot Dashboard in Viva Insights, Purview, Cost Management, and the Microsoft Agent 365 agent registry, and fills gaps with owner-supplied evidence. Maturity exit criteria name these KPIs.

## Purpose and audience

Lets program leads select pilot KPIs, data sources, and cadence, and shows what Microsoft tools can evidence.

## Key considerations

### No single report covers everything

Copilot reporting spans admin center reports, Viva Insights Copilot Analytics, Purview audit logs, and Power Platform analytics [S-142]. Cowork adds an admin center dashboard [S-180], Cost Management views [S-065], and the Consumption Dashboard in Insights [S-184].

### KPI catalog

Cadence: **W** weekly (pilot), **M** monthly, **Q** quarterly. "Owner" = owner-supplied. The [roadmap](../10-roadmap-maturity/index.md) uses these ids.

| KPI (dimension, type) | Definition | Data source | Cadence | Coverage gap |
|---|---|---|---|---|
| ADO-L (Adoption, leading) | Active / enabled users; Copilot Chat light track reach, Copilot Academy completion, champion coverage per team | Admin center usage report [S-182]; Copilot Dashboard [S-141]; Adoption Score AI adoption [S-161] | W, M | Tenant totals only; see Dashboard for roles [S-141] |
| ADO-O (Adoption, outcome) | Retained Cowork users over 7-day periods; retained Premium and Cowork users per wave | Cowork usage report [S-180] | M | Starts 2026-04-01; no department view [S-184] |
| VAL-L (Business value, leading) | Use cases with baseline and outcome; scenarios per persona with baseline | Program register (owner) | M | No Microsoft report |
| VAL-O (Business value, outcome) | Change vs baseline (cycle time, throughput, quality); wave outcomes versus baseline | Business owner; Dashboard impact [S-141] | Q | Assisted hours directional only [S-180] |
| QUA-L (Quality, leading) | Test-set coverage and pass rate | [Extensibility](../06-extensibility/index.md) evidence | M | No Microsoft report |
| QUA-O (Quality, outcome) | Task success rate; satisfaction | Sampled review; Dashboard sentiment [S-141] | M, Q | 50+ licenses needed; no Cowork task report |
| SEC-L (Security and compliance, leading) | Wave sites remediated per closure criterion; label coverage; users under the Conditional Access default | Purview DSPM [S-106]; Conditional Access report-only results | W | No Cowork data classification [S-100] |
| SEC-O (Security and compliance, outcome) | Policy matches, findings; AI incidents by severity contained within target | Purview audit, activity explorer [S-100, S-103]; incident records | M | Cowork only in activity explorer [S-100] |
| REL-L (Reliability, leading) | Releases with regression evidence and rollback test; custom integration components with monitoring, a runbook, and a recovery test | Release records (owner); integration records | M | No Microsoft report |
| REL-O (Reliability, outcome) | Failure rate, recovery time, incidents; custom integration component availability against the recorded service level; integration error rate | Incident records; gateway metrics and Application Insights [S-369] | M | No Copilot-specific report verified |
| COS-L (Cost, leading) | Users under a spending policy; licensed users active (utilization); unassigned licenses; policies with alerts and a cost owner | Cost Management [S-065]; usage report [S-182] | M | Prepaid detail also in Power Platform admin center [S-065] |
| COS-O (Cost, outcome) | Credits per completed task; budget variance; licenses reclaimed and reassigned; metered integration consumption per completed task | Cost Management [S-065]; Consumption Dashboard [S-184]; license records | M | Dashboard: Cowork only; not billing [S-184] |
| REU-L (Reuse, leading) | Production extensions in the catalog; catalog coverage of published extensions; search-before-build checks recorded | Agent and Tools registries [S-024], [S-255]; governance record | M | User-managed extensions are outside the catalog |
| REU-O (Reuse, outcome) | Reused components; reuse count per shared component; duplicates retired | Governance record; Agents usage report [S-256] | Q | Report in preview (verified 2026-11-19) |
| GOV-L (Governance, leading) | Assets with owner and current review; ownerless agents resolved within 30 days; recertifications on time | Agent registry [S-082]; approval records | M | Agents only |
| GOV-O (Governance, outcome) | Orphaned assets, overdue exceptions, approval decisions within target time | Agent registry [S-082]; exception register; approval records | Q | Exceptions, approvals owner-supplied |

## Recommendations

1. Select at least one leading and one outcome KPI per dimension for the pilot, and record baselines at stage entry.
2. Enable admin center reports, the Copilot Dashboard, Purview audit, and Cost Management before the pilot. *Use least-privileged report roles, not Global Administrator [S-142].*
3. Assign one owner per KPI and review at the listed cadence.
4. Build one combined scorecard, reconcile it quarterly, and treat assisted hours as estimates.
5. Name KPI ids and thresholds in each stage's exit criteria before it starts.

## Diagrams

### D-09-01 – Measurement framework and review cadence

**Tier**: generic

```mermaid
flowchart LR
  A["Usage and adoption data"] --> E["KPI scorecard<br/>eight dimensions"]
  B["Impact and sentiment data"] --> E
  C["Security and audit data"] --> E
  D["Cost data"] --> E
  F["Inventory and ownership data"] --> E
  E --> G["Weekly operational review"]
  E --> H["Monthly program review"]
  E --> I["Quarterly steering review"]
  G --> J["Corrective action"]
  H --> J
  I --> K["Maturity stage gate decision"]
  J --> E
```

**Legend**: Boxes are data sources, the combined scorecard, review meetings, and decisions. Arrows show data and decision flow. The loop from corrective action to the scorecard shows that actions are re-measured.

**Caption**: Supports the decision to combine several data sources into one scorecard and to review it at three cadences.

**Description**: Five data sources (usage and adoption, impact and sentiment, security and audit, cost, inventory and ownership) feed a KPI scorecard covering eight dimensions. The scorecard is reviewed weekly (operational), monthly (program), and quarterly (steering). Weekly and monthly reviews produce corrective actions that flow back into the scorecard; the quarterly review informs the maturity stage gate decision.

**Sources**: Facts only; see [S-142].

### D-09-02 – Measurement sources for Copilot and Cowork

**Tier**: product-specific

![Diagram of measurement sources: Microsoft 365 Copilot and Copilot Cowork experiences feed Microsoft 365 admin center usage reports, the Copilot Dashboard in Viva Insights, Microsoft Purview audit and DSPM, and Cost Management; the Microsoft Agent 365 agent registry adds inventory; all feed a combined KPI scorecard, a program review cadence, and a maturity stage gate decision.](./diagrams/measurement-sources.drawio.svg)

**Legend**: Each box is labeled with the product or report name. Generic Microsoft 365 glyphs are used where no official product icon exists; the label names the product. The Cost Management node uses the Azure Cost Management icon as a visual cue only; the dashboard itself is in the Microsoft 365 admin center under Copilot. Arrows show data flow, labels name the data.

**Caption**: Supports the decision on which Microsoft sources to enable and combine before a pilot starts.

**Description**: The Microsoft 365 Copilot experience and the Copilot Cowork experience send usage data to Microsoft 365 admin center usage reports. The Copilot experience also feeds adoption data to the Copilot Dashboard in Viva Insights. Cowork sends audit events to Microsoft Purview audit and DSPM and credits to Cost Management. The Microsoft Agent 365 agent registry adds inventory. All five sources feed a combined KPI scorecard, which feeds the program review cadence and then the maturity stage gate decision.

**Sources**: [S-002], [S-005], [S-180], [S-142], [S-141], [S-100], [S-065], [S-024]

## Security, governance, and measurement implications

Security evidence comes from Purview ([Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)); governance targets and decision rights are in [Governance](../04-governance-operating-model/index.md); spending policies are in [Licensing and cost](../03-licensing-and-cost/index.md). Use least-privilege report access; user-level views can identify employees, so confirm privacy expectations first [S-184].

## Known limitations and status

- Cowork Value tab (assisted hours): Frontier preview, directional only. Verified 2026-11-13 [S-180].
- Cowork in Purview: no data classification or Compliance Manager; absent from the Apps and agents dashboard and AI observability page. Verified 2026-11-13 [S-100].
- Agents usage report: preview (verified 2026-11-19) [S-256].
- Dashboard features vary by license count [S-141]; government and sovereign cloud availability is not assessed.

## Deferred detail

- Deferred: numeric KPI thresholds and baselines per use case (deepen in a later measurement specification under 09-measurement-kpis)
- Deferred: Power BI and Insights Analyst report templates (deepen in 09-measurement-kpis)
- Unit economics: [Optimization and unit economics](../03-licensing-and-cost/optimization-and-unit-economics.md)

## Related sections

- [Roadmap and maturity](../10-roadmap-maturity/index.md)
- [Continuous evaluation](../11-continuous-evaluation/index.md)
- [Governance](../04-governance-operating-model/index.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Adoption and change](../07-adoption-change/index.md)

## References

- [S-180] Copilot Cowork usage (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/cowork-usage-report
- [S-142] Microsoft Copilot reports for IT admins: https://learn.microsoft.com/en-us/copilot/manage/copilot-admin-reports
- [S-182] Microsoft Copilot usage report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-141] Microsoft Copilot Dashboard in Viva Insights: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-184] Consumption Dashboard in Insights: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/ai-cost-dashboard
- [S-100] Microsoft Purview for Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview DSPM: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-369] Monitor MCP server traffic in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/monitor-mcp-servers
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-256] Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new
- [S-161] AI Adoption Category in Adoption Score: https://learn.microsoft.com/en-us/microsoft-365/admin/adoption/ai-adoption-score
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
