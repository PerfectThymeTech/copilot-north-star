---
title: Optimization and unit economics
section: 03-licensing-and-cost
status: foundation
audience: [cost owner, finance partner, platform owner, business owner, program lead]
last-reviewed: 2026-11-16
diagram-style: reference
---

# Optimization and unit economics

## Summary

Optimization keeps Microsoft 365 Copilot and Copilot Cowork spend tied to value. Six levers, from license reclamation to unit-cost improvement, each have a signal, owner, cadence, and cost KPI. Unit economics expresses licenses and Copilot Credits per active licensed user, successful task, and business outcome, and adds external costs per extension. A quarterly optimization review decides on levers and produces cost evidence for maturity gates. Models are unit-based; apply your agreement's prices separately.

## Purpose and audience

A repeatable playbook for cost owners and finance partners, and measures for platform and business owners to judge extensions. No prices; see official pricing [S-072].

## Key considerations

### Optimization levers

KPIs are defined in [Measurement and KPIs](../09-measurement-kpis/index.md).

| Lever | Signal | Owner | Cadence | Action | KPI |
|---|---|---|---|---|---|
| License reclamation | 60 days since last activity date (North Star default, adjustable) [S-182] | cost owner | monthly | Remove from license group; reassign [S-068] | COS-O |
| Purchased but unassigned licenses | Purchased exceed assigned | platform owner | monthly | Assign or reduce at renewal (confirm with your agreement) | COS-L |
| Limit right-sizing | Consumption against limits; credit requests [S-065] | cost owner | monthly | Adjust limits (minimum 2,000 credits per user per month) [S-063] | COS-O |
| Auto-apply review | Services added by Auto-apply, on by default [S-062] | platform owner | quarterly | Confirm services or turn off | COS-O |
| Extension retirement | Low use, duplicate, or ownerless agents [S-082] | business owner | quarterly | Retire, merge, or block | COS-O |
| Unit-cost improvement | Rising credits per successful task | maker/developer | quarterly | Refine skills; cut retries | COS-O |

### Unit economics

Successful task: completed and accepted.

| Metric | Formula (in words) | Inputs | Data sources | Includes external costs |
|---|---|---|---|---|
| Cost per active licensed user | License cost plus allocated credits, divided by active licensed users | Licenses, active users, credits | Usage report [S-182]; consumption [S-065] | No |
| Credits per successful task | Use-case credits divided by successful tasks | Credits by agent; task outcomes | Consumption [S-065]; sampled review | No |
| Cost per business outcome | Total use-case cost divided by outcomes | Use-case cost; outcomes (VAL-O) | Above; business records | Yes |
| Total cost per extension | Credits plus external hosting, API, connector, and support costs | Credits by agent; tagged Azure costs; support effort | Consumption [S-065]; Azure cost analysis [S-079] | Yes |

Convert credits with your agreement's rates; the Copilot Cost Management API reports credits, not prices [S-062].

### Bundled licenses

Microsoft 365 E7 includes E5 capabilities plus Microsoft Copilot, Microsoft Entra Suite, and Microsoft Agent 365 [S-069]. Count only the Copilot share, for example the difference from the suite you would otherwise license; treat Agent 365 as shared platform cost. Record the method in the decision log and keep it fixed. Bundle apportionment is not documented by Microsoft (verified 2026-11-16); confirm with your agreement or account team.

### Quarterly optimization review

- **Inputs**: monthly review records ([showback](./usage-tracking-and-showback.md)), lever signals, unit-cost trends, Agent 365 inventory.
- **Attendees**: cost owners, finance partner, platform owner, business owners; program lead chairs.
- **Decisions**: reclamation, limits, auto-apply, retirements, renewal quantities.
- **Records**: decision log and gate evidence pack.

### Producing cost gate evidence

Gate criteria live in [Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md). Produce the evidence:

- Foundation: export the [entitlement plan](./entitlements-and-license-planning.md); list policy cost owners.
- Controlled pilot: export pilot policy alerts; compare the [forecast](./credit-budgeting-and-forecasting.md) with actuals.
- Production: archive showback exports and [reclamation](./license-lifecycle.md) counts.
- Scale: compute credits per successful task; attach the review record.
- Agentic enterprise: compute total cost per extension; attach retirement decisions.

## Recommendations

1. Give each lever an owner and run it at its cadence.
2. Assign licenses through Microsoft Entra groups so reclamation is a group change [S-068]. *Trade-off: reclamation can disrupt infrequent high-value users; allow justification.*
3. Report unit costs, including external costs, for every production extension.
4. Document one bundle allocation method and keep it fixed.
5. File each quarterly review record as gate evidence.

## Diagrams

### D-03-15 – Optimization cycle

**Tier**: generic

```mermaid
flowchart LR
  A["Collect signals<br/>usage, licenses, credits, external costs"] --> B["Compare with levers<br/>and unit cost"]
  B --> C{"Lever triggered?"}
  C -- "No" --> F["Record and keep"]
  C -- "Yes" --> D["Act: reclaim, right-size,<br/>retire, improve"]
  D --> E["Measure KPI change"]
  E --> A
  F --> A
```

**Legend**: Rectangles are steps, the diamond is a decision, arrows show flow; the arrows back to the first step close the monthly and quarterly loop.

**Caption**: Supports the decision whether to pull an optimization lever in a monthly or quarterly review.

**Description**: Signals on usage, licenses, credits, and external costs are collected and compared with the lever thresholds and unit cost. If no lever is triggered, the result is recorded and the setting kept. If a lever is triggered, the owner acts (reclaim, right-size, retire, or improve) and the KPI change is measured. Both paths return to signal collection in the next cycle.

**Sources**: Facts only: [S-182], [S-065], [S-062].

### D-03-16 – Optimization levers with Microsoft products

**Tier**: product-specific

![Diagram of optimization levers: in the Microsoft 365 admin center, the Copilot usage report and the Microsoft 365 Copilot licenses page drive license reclamation and assignment through a Microsoft Entra ID license group; Copilot Credits cost management drives spending policy right-sizing and feeds a unit cost review, which also receives external extension costs from Azure Cost Management and retires agents in the Microsoft Agent 365 inventory.](./diagrams/optimization-levers.drawio.svg)

**Steps**:

1. The Copilot usage report shows licensed users without activity; the cost owner removes them from the Microsoft Entra ID license group (license reclamation).
2. The licenses page shows purchased but unassigned Microsoft 365 Copilot licenses; they are assigned to waiting users through the license group.
3. Copilot Credits cost management shows consumption against limits, credit requests, and services; the cost owner right-sizes the spending policy and reviews auto-apply.
4. Credits by agent and service feed the unit cost review.
5. Azure Cost Management adds the extension's external hosting, API, and connector costs.
6. The unit cost review retires low-value or duplicate agents in the Microsoft Agent 365 inventory.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; official icons: Microsoft Entra ID [S-003], Azure Cost Analysis [S-005], and Microsoft Agent 365 from the Power Platform set [S-073]; generic Microsoft 365 glyphs [S-002] for Microsoft 365 Copilot licenses, the Copilot usage report, Copilot Credits cost management, and the spending policy (no official icons exist for Microsoft 365 Copilot or the Microsoft 365 admin center). The unit cost review is a North Star process outside product boundaries.

**Caption**: Shows which Microsoft signal triggers each lever and where the cost owner acts.

**Description**: Three boundaries: Microsoft 365 admin center (licenses, Copilot usage report, Copilot Credits cost management, spending policy, Microsoft Agent 365 inventory), Microsoft Entra ID (license group), and Azure (Cost Management for external extension costs). The usage report and the licenses page lead to reclamation and assignment through the license group. Cost management leads to spending policy right-sizing and feeds the unit cost review, which also receives Azure costs and retires agents in the Agent 365 inventory.

**Sources**: [S-002], [S-003], [S-005], [S-073], [S-182], [S-068], [S-065], [S-063], [S-062], [S-082], [S-079].

## Security, governance, and measurement implications

Removing users from a license group or spending policy changes access; only removal from every policy that selects Cowork revokes Cowork access [S-045]. Follow [Governance](../04-governance-operating-model/index.md) approvals and use reader roles for consumption data [S-064]. User-level data identifies employees; confirm privacy expectations first.

## Known limitations and status

- Copilot Cost Management API: beta, credits only (status preview, verified 2026-11-16) [S-062].
- Usage report data lags about 48 hours [S-182].
- Microsoft reports Cowork task counts, not task success; sample success [S-180].
- Per-extension Azure costs depend on tagging; not available for classic Cloud Solution Provider subscriptions [S-079].

## Deferred detail

- Unit economics workbook on the measurement store: [Measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md).
- Deferred: support cost allocation for extensions (deepen in 04-governance-operating-model)

## Related sections

- [Licensing and cost overview](./index.md)
- [License lifecycle](./license-lifecycle.md)
- [Spending policy patterns](./spending-policy-patterns.md)
- [Usage tracking and showback](./usage-tracking-and-showback.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)

## References

- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-062] Usage-Based Billing and Cost Management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-064] Set up usage-based billing for Copilot Credits: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-setup
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-068] Manage licenses for groups in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-group-licenses
- [S-069] Compare Copilot in E3, E5, and E7: https://learn.microsoft.com/en-us/copilot/plan/compare-copilot-e3-e5-e7
- [S-072] Microsoft Copilot pricing (enterprise): https://www.microsoft.com/en-us/copilot/solutions/enterprise
- [S-079] Quickstart: Start using Cost Analysis (Microsoft Cost Management): https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/quick-acm-cost-analysis
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-180] Copilot Cowork usage (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/cowork-usage-report
- [S-182] Microsoft Copilot usage report (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
