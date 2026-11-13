---
title: Measurement and KPIs
section: 09-measurement-kpis
status: foundation
audience: [program lead, platform owner, business owner, security and compliance reviewer]
last-reviewed: 2026-11-13
---

# Measurement and KPIs

## Summary

Microsoft 365 Copilot and Copilot Cowork are measured across eight KPI dimensions: adoption, business value, quality, security and compliance, reliability, cost, reuse, and governance. Each KPI is either a leading indicator, which predicts the outcome, or an outcome measure, which shows the result. No single Microsoft report covers all eight dimensions. The program combines Microsoft 365 admin center reports, the Copilot Dashboard in Viva Insights, Microsoft Purview, Cost Management, and the Microsoft Agent 365 agent registry, and fills the remaining gaps with owner-supplied evidence. Operational, program, and steering reviews run on a fixed cadence. Maturity stage exit criteria in the roadmap name KPIs from this section, so progression rests on evidence rather than opinion.

## Purpose and audience

This section lets a program lead select a KPI set for a pilot, see where each KPI is measured, and set the review cadence, without reading other sections. Platform owners use it to enable the reports, business owners to define value baselines, and security and compliance reviewers to understand what evidence the Microsoft tools can and cannot provide.

## Key considerations

### No single report covers everything

Four Microsoft reporting sources exist for Copilot: admin center reports, Viva Insights Copilot Analytics, Purview audit logs, and Power Platform analytics [S-181]. Cowork adds its own admin center dashboard, with Overview, Usage, Value, and Settings tabs [S-180], and consumption views in Cost Management [S-187] and the Consumption Dashboard in Insights [S-184]. The North Star therefore treats these sources as a combined set, not as alternatives.

### KPI catalog

Cadences: **W** weekly during pilot, **M** monthly operational review, **Q** quarterly steering review. KPI ids are referenced by the [roadmap](../10-roadmap-maturity/index.md).

| KPI | Dimension | Type | Definition | Data source | Cadence | Known coverage gap |
|---|---|---|---|---|---|---|
| ADO-L | Adoption | leading | Active-user rate: active users divided by enabled users | Microsoft 365 admin center Copilot usage report [S-182] | W, M | Admin center reports show tenant totals; role or department views need the Copilot Dashboard [S-183] |
| ADO-O | Adoption | outcome | Retained Cowork users over consecutive seven-day periods | Cowork usage report [S-180] | M | Cowork data starts 2026-04-01 and has no department view; use Consumption Dashboard filters [S-184] |
| VAL-L | Business value | leading | Share of use cases with a captured baseline and a named outcome | Program register (owner-supplied) | M | No Microsoft report |
| VAL-O | Business value | outcome | Change versus baseline in cycle time, throughput, or quality | Business owner evidence; Copilot Dashboard impact metrics [S-183] | Q | Cowork assisted hours are a directional estimate, not realized value, and the Value tab is Frontier preview [S-180] |
| QUA-L | Quality | leading | Baseline test-set coverage and pass rate | Extension evidence (see [Extensibility](../06-extensibility/index.md)) | M | No Microsoft report |
| QUA-O | Quality | outcome | Successful-task rate and user satisfaction | Sampled review; Copilot Dashboard sentiment [S-183] | M, Q | Sentiment needs 50 or more licenses; no verified Cowork task-success report |
| SEC-L | Security and compliance | leading | Share of in-scope sites assessed and remediated for oversharing | Purview DSPM data risk assessments [S-185] | W | Data classification is not supported for Cowork [S-185] |
| SEC-O | Security and compliance | outcome | Policy matches, incidents, and audit findings | Purview audit and activity explorer [S-185, S-186] | M | Cowork appears in activity explorer, not in the Apps and agents dashboard or AI observability page [S-185] |
| REL-L | Reliability | leading | Share of releases with regression evidence and a tested rollback | Release records (owner-supplied) | M | No Microsoft report |
| REL-O | Reliability | outcome | Failure rate, recovery time, and incident count | Support and incident records | M | No Copilot- or Cowork-specific reliability report verified |
| COS-L | Cost | leading | Share of users covered by a spending policy with alerts | Cost Management [S-187] | M | Prepaid capacity detail is also in the Power Platform admin center [S-187] |
| COS-O | Cost | outcome | Copilot Credits per completed task and budget variance | Cost Management [S-187]; Consumption Dashboard [S-184]; Cowork usage report [S-180] | M | The Consumption Dashboard covers Cowork and the Work IQ API only and is for reference, not billing [S-184] |
| REU-L | Reuse | leading | Share of production extensions with a catalog entry | Catalog and agent registry [S-134] | M | Registry coverage of Cowork skills and plugins is not verified |
| REU-O | Reuse | outcome | Reused components and duplicate reduction | Catalog; agents usage report [S-220] | Q | The agents usage report is announced, not verified as available (2026-11-13) |
| GOV-L | Governance | leading | Share of assets with a named owner and a current review | Agent registry [S-134] | M | Applies to agents; other asset types need the catalog |
| GOV-O | Governance | outcome | Orphaned assets, overdue exceptions, completed retirements | Agent registry [S-134]; exception register | Q | Exception data is owner-supplied |

## Recommendations

1. Select a pilot KPI set of at least one leading and one outcome KPI per dimension, and record the baseline at stage entry.
2. Enable the sources before the pilot: admin center reports, the Copilot Dashboard (Viva Insights), Purview audit, and Cost Management. *Delegated access needs the least-privileged report roles, not Global Administrator [S-181].*
3. Assign one owner per KPI and run weekly, monthly, and quarterly reviews against the cadence column.
4. Build one combined scorecard outside the individual reports, reconcile usage, cost, audit, and support data quarterly, and treat directional metrics such as assisted hours as estimates.
5. Name KPI ids and numeric thresholds in each maturity stage's exit criteria before the stage starts.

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

**Sources**: Facts only; see [S-181].

### D-09-02 – Measurement sources for Copilot and Cowork

**Tier**: product-specific

![Diagram of measurement sources: Microsoft 365 Copilot and Copilot Cowork experiences feed Microsoft 365 admin center usage reports, the Copilot Dashboard in Viva Insights, Microsoft Purview audit and DSPM, and Cost Management; the Microsoft Agent 365 agent registry adds inventory; all feed a combined KPI scorecard, a program review cadence, and a maturity stage gate decision.](./diagrams/measurement-sources.drawio.svg)

**Legend**: Each box is labeled with the product or report name. Generic Microsoft 365 glyphs are used where no official product icon exists; the label names the product. The Cost Management node uses the Azure Cost Management icon as a visual cue only; the dashboard itself is in the Microsoft 365 admin center under Copilot. Arrows show data flow, labels name the data.

**Caption**: Supports the decision on which Microsoft sources to enable and combine before a pilot starts.

**Description**: The Microsoft 365 Copilot experience and the Copilot Cowork experience send usage data to Microsoft 365 admin center usage reports. The Copilot experience also feeds adoption data to the Copilot Dashboard in Viva Insights. Cowork sends audit events to Microsoft Purview audit and DSPM and credits to Cost Management. The Microsoft Agent 365 agent registry adds inventory. All five sources feed a combined KPI scorecard, which feeds the program review cadence and then the maturity stage gate decision.

**Sources**: [S-002], [S-005], [S-180], [S-181], [S-183], [S-185], [S-187], [S-134]

## Security, governance, and measurement implications

Security evidence comes from Microsoft Purview; see [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md). Decision rights for KPI owners and exceptions are in [Governance](../04-governance-operating-model/index.md). Spending policies behind the cost KPIs are explained in [Licensing and cost](../03-licensing-and-cost/index.md). Report access should follow least privilege, and user-level views can identify named employees, so confirm privacy expectations before enabling identified outputs [S-184].

## Known limitations and status

- Cowork Value tab (assisted hours): Frontier preview, subject to change; directional estimate only. Verified 2026-11-13 [S-180].
- Cowork in Microsoft Purview: data classification and Compliance Manager are not supported; Cowork does not appear in the Apps and agents dashboard or AI observability page. Verified 2026-11-13 [S-185].
- Agents usage report: announced in the Copilot release notes with a roadmap id; availability not verified. 2026-11-13 [S-220].
- Copilot Dashboard features vary by license count [S-183]. Report availability in government and sovereign clouds can differ and is not assessed here.

## Deferred detail

- Deferred: numeric KPI thresholds and baselines per use case (deepen in a later measurement specification under 09-measurement-kpis)
- Deferred: Power BI and Insights Analyst report templates (deepen in 09-measurement-kpis)
- Deferred: unit economics model for Copilot Credits (deepen in 03-licensing-and-cost)

## Related sections

- [Roadmap and maturity](../10-roadmap-maturity/index.md)
- [Continuous evaluation](../11-continuous-evaluation/index.md)
- [Governance](../04-governance-operating-model/index.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Adoption and change](../07-adoption-change/index.md)

## References

- [S-180] Copilot Cowork usage (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/cowork-usage-report
- [S-181] Microsoft Copilot reports for IT admins: https://learn.microsoft.com/en-us/copilot/manage/copilot-admin-reports
- [S-182] Microsoft Copilot usage report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-183] Microsoft Copilot Dashboard in Viva Insights: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-184] Consumption Dashboard in Insights: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/ai-cost-dashboard
- [S-185] Microsoft Purview for Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-186] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-187] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-134] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-220] Release Notes for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/release-notes
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
