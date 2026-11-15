---
title: Usage tracking and showback
section: 03-licensing-and-cost
status: foundation
audience: [cost owner, finance partner, platform owner, business owner, program lead]
last-reviewed: 2026-11-16
diagram-style: reference
---

# Usage tracking and showback

## Summary

No single report shows the full cost of Microsoft 365 Copilot and Cowork. Combine three sources each month: the Microsoft Copilot usage report for license utilization, the cost management dashboard in the Microsoft 365 admin center for Copilot Credits, and Azure Cost Management for Copilot Chat pay-as-you-go billing. Attribute consumption by spending policy, group, agent, service, and funding source, and map those to business units, capabilities, and processes. Showback is the North Star default; chargeback is an option when the finance model supports it. A monthly cost review led by the cost owner with the finance partner turns the data into recorded decisions; a quarterly review optimizes.

## Purpose and audience

This page names the reports to use, how to attribute cost, and how to run the monthly cost review.

## Key considerations

### Data sources and coverage gaps

| Source | Shows | Gap |
|---|---|---|
| Microsoft Copilot usage report | Licensed and active users, per-user last activity date [S-182] | No credits; data within about 48 hours |
| Cost management dashboard, Overview tab | Total credits, prepaid and pay-as-you-go (including P3), credit requests [S-065] | Refreshes every 4 hours [S-065] |
| Cost management dashboard, Consumption tab | Credits by spending policy, user, group, agent, service [S-065] | Refreshes every 2 hours; exports are snapshots [S-065] |
| Copilot Cost Management API | Credit consumption [S-062] | Beta (verified 2026-11-16); no prices or currency |
| Pay-as-you-go billing policy | Copilot Chat agents, SharePoint agents, Retrieval API (preview) on a linked Azure subscription [S-066] | Outside spending policies; costs in Azure Cost Management [S-066] |
| Consumption Dashboard (Viva Insights) | Credits by service, group, user [S-184] | Cowork and Work IQ API only; not billing data [S-184] |

Further gaps:

- Excess usage of a running task after a limit is not billed (at Microsoft's sole discretion) and not shown as consumed [S-065].
- After a group move, earlier credits stay at policy level, not user level [S-065].
- External hosting, API, and support costs of extensions appear in none of these sources; add them from their own bills.

Reader roles such as AI Reader and Global Reader can view consumption dashboards and reports [S-064]; Global reader is read-only for pay-as-you-go [S-066].

### Attribution

Microsoft's consumption dimensions [S-062][S-065] map as follows:

| Dimension | Map to |
|---|---|
| Spending policy | Budget scope and cost owner |
| Group | Business unit or persona |
| Agent | Capability or process |
| Service | Capability (for example Cowork) |
| Funding source | Finance treatment (prepaid or pay-as-you-go) |
| User | Business unit, only in aggregate |

### Showback and chargeback

- **Showback** (North Star default): report licenses, Copilot Credits, and unit cost per business unit, capability, and process, without internal billing.
- **Chargeback** (option): bill business units internally using your agreement's prices; it needs agreed allocation rules, a dispute path, and a finance partner owner.

### Monthly cost review

North Star default, adjustable:

| Element | Content |
|---|---|
| Inputs | Usage report extract, consumption by dimension, funding source split, alerts, credit requests, pay-as-you-go costs, forecast |
| Attendees | cost owner (chair), finance partner, platform owner, business owner |
| Agenda | Variance against forecast; alerts and limit hits; open credit requests; licenses in review or reclaim; unassigned licenses; anomalies |
| Decisions | Limit changes, credit-request approvals, reclaim or retain, forecast update, chargeback adjustments |
| Records | Period showback report, decisions with owner and due date, updated forecast |

Every third review feeds the quarterly optimization review in [Optimization and unit economics](./optimization-and-unit-economics.md).

## Recommendations

1. Build one monthly showback report from the usage report, cost management dashboard, and Azure Cost Management.
2. Use one Microsoft Entra security group per business unit or persona in licensing and spending policies, so the group is the attribution key.
3. Give finance partners reader roles, not administrator roles.
4. Start with showback; add chargeback only when finance agrees the allocation rules. *Trade-off: chargeback raises accountability but adds reconciliation effort.*
5. Hold the monthly cost review two days after month end, and record every decision.
6. Track Copilot Chat pay-as-you-go separately in Azure Cost Management.

## Diagrams

### D-03-13 – Consumption to showback flow

**Tier**: generic

```mermaid
flowchart LR
    A["License usage data"] --> D["Monthly data set"]
    B["Credit consumption by dimension"] --> D
    C["Separate pay-as-you-go billing"] --> D
    D --> E["Attribute to business unit, capability, process"]
    E --> F["Showback report"]
    F --> G{"Chargeback agreed?"}
    G -- "Yes" --> H["Internal charge"]
    G -- "No" --> I["Monthly cost review"]
    H --> I
    I --> J["Decisions: limits, reclamation, forecast"]
    J -.->|"quarterly"| K["Optimization review"]
```

**Legend**: Rectangles are data sets or steps, the diamond is a decision, solid arrows show the monthly flow, and the dashed arrow is the quarterly hand-off.

**Caption**: Supports the decision on which data feeds showback, how cost is attributed, and when chargeback applies.

**Description**: License usage data, credit consumption by dimension, and separate pay-as-you-go billing form one monthly data set. It is attributed to business units, capabilities, and processes and published as a showback report. If chargeback is agreed, an internal charge is raised. The monthly cost review then decides on limits, reclamation, and the forecast, and hands results to the quarterly optimization review.

**Sources**: Facts only: [S-062], [S-065], [S-066], [S-182].

### D-03-14 – Usage tracking with Microsoft products

**Tier**: product-specific

![Diagram of usage tracking: the Copilot usage report and the cost management dashboard in the Microsoft 365 admin center feed a showback report; pay-as-you-go billing flows to Azure Cost Management and Cost analysis in an Azure subscription, which also feeds the showback report; the showback report goes to the monthly cost review with the cost owner and finance partner.](./diagrams/usage-tracking.drawio.svg)

**Steps**:

1. The Copilot usage report provides licensed users, active users, and each user's last activity date to the showback report.
2. The cost management dashboard provides Copilot Credits by spending policy, user, group, agent, service, and funding source, plus credit requests.
3. The pay-as-you-go billing policy bills Copilot Chat path usage to the linked Azure subscription.
4. Azure Cost Management records these costs and Cost analysis filters them.
5. Cost analysis provides the pay-as-you-go costs to the showback report.
6. The showback report goes to the monthly cost review, attended by the cost owner and finance partner.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; official icons from the Microsoft Entra, Azure, Microsoft 365 (generic glyphs) and Power Platform (Microsoft Agent 365) sets [S-002], [S-003], [S-005], [S-073]; products without an official icon (Microsoft 365 Copilot, Copilot Cowork, Microsoft 365 admin center, Microsoft Purview) use a generic Microsoft 365 glyph or a dashed neutral shape labeled with the product name.

**Caption**: Shows which Microsoft reports feed showback, and that Copilot Chat pay-as-you-go is tracked in the Azure subscription, separate from Copilot Credits.

**Description**: In the Microsoft 365 admin center, the Copilot usage report and the cost management dashboard feed a showback report owned by finance and cost owners. The pay-as-you-go billing policy bills to an Azure subscription, where Azure Cost Management and Cost analysis provide those costs to the same showback report. The showback report goes to the monthly cost review attended by the cost owner and finance partner.

**Sources**: [S-002], [S-005], [S-062], [S-065], [S-066], [S-182].

## Security, governance, and measurement implications

User-level consumption and activity are personal data; share them in aggregate by group and limit dashboard access to reader roles ([Security](../05-security-compliance-responsible-ai/index.md)). Decision rights for cost owners sit in [Governance](../04-governance-operating-model/index.md). Showback feeds COS-L and COS-O in [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- The Copilot Cost Management API is beta and not supported for production (verified 2026-11-16) [S-062].
- The Copilot Retrieval API is in preview (verified 2026-11-16) [S-066].
- Services billed in Copilot Credits are expanding, so dimensions and services change [S-062].

## Deferred detail

- Deferred: automated pipeline from the Copilot Cost Management API to a finance data store (deepen in 09-measurement-kpis)
- Deferred: chargeback rate cards and internal invoicing rules (deepen in a future commercial annex to 03-licensing-and-cost)

## Related sections

- [Licensing and cost overview](./index.md)
- [License lifecycle](./license-lifecycle.md)
- [Credit budgeting and forecasting](./credit-budgeting-and-forecasting.md)
- [Spending policy patterns](./spending-policy-patterns.md)
- [Optimization and unit economics](./optimization-and-unit-economics.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)

## References

- [S-062] Usage-Based Billing and Cost Management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-064] Set up usage-based billing for Copilot Credits: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-setup
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-066] Microsoft Copilot pay-as-you-go overview: https://learn.microsoft.com/en-us/copilot/plan/pay-as-you-go-overview
- [S-182] Microsoft Copilot usage report (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-184] How to use the Consumption Dashboard in Insights: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/ai-cost-dashboard
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
