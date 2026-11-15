---
title: Credit budgeting and forecasting
section: 03-licensing-and-cost
status: foundation
audience: [cost owner, finance partner, platform owner, program lead]
last-reviewed: 2026-11-16
diagram-style: reference
---

# Credit budgeting and forecasting

## Summary

Copilot Cowork and other advanced services are billed in Copilot Credits through cost management in the Microsoft 365 admin center. Copilot Chat agents use a separate pay-as-you-go billing policy linked to an Azure subscription. Forecast credits per persona across four scenarios, then turn the result into policy and per-user limits that respect Microsoft's minimum. Credits are consumed from prepaid capacity packs first, then the Copilot Credit Pre-purchase Plan (P3), then pay-as-you-go. Budget for every service a spending policy selects, not only Cowork. This page uses units only; prices come from Microsoft's pricing page and your agreement.

## Purpose and audience

Cost owners, finance partners, platform owners, and program leads use this page to forecast credits, choose funding, and set limits per rollout wave. Cowork is covered in depth; other credit services at overview level.

## Key considerations

### Two billing paths

- **Copilot Credits** (verified 2026-11-16): Cowork, advanced work in SharePoint and OneDrive, Work IQ API, Copilot Managed Runtime, Teams Phone Agent, and Code. Cowork, advanced work, and Code also require a Microsoft 365 Copilot license [S-062], [S-075]. The list is expanding [S-062]; Copilot Managed Runtime is labeled preview [S-006].
- **Copilot pay-as-you-go**: Copilot Chat agents, SharePoint agents, and the Copilot Retrieval API (preview, verified 2026-11-16). It is off by default; a billing policy links an Azure subscription to a set of users, with an optional budget and percentage email notifications [S-066]. Azure budget notifications do not stop consumption, and cost data arrives within 8 to 24 hours [S-076].

### Funding approaches

| Approach | Notes | Trade-off |
|---|---|---|
| Prepaid capacity pack | Existing prepaid credits, consumed first [S-064] | Already funded; draws down first |
| P3 | Layered on pay-as-you-go; bought via Azure subscription, Enterprise Agreement, or Cloud Solution Provider; one-year term, auto-renews, no cancel or exchange [S-064], [S-074] | Predictable; commitment risk |
| Pay-as-you-go | Connected Azure subscription [S-064] | Flexible; variable monthly bill |

Consumption order: prepaid capacity packs, then P3, then pay-as-you-go [S-064]. For prices, see [Microsoft Copilot pricing](https://www.microsoft.com/en-us/copilot/solutions/enterprise) [S-072] and your agreement.

### Forecast worksheet

Illustrative example (invented numbers; take credits per task from the estimator):

| Persona | Users | Tasks per user per month | Credits per task | Monthly credits (expected) | Pilot | High volume | Retry load |
|---|---|---|---|---|---|---|---|
| Analyst | 200 | 20 | 150 | 600,000 | 150,000 | 900,000 | 720,000 |
| Project manager | 300 | 10 | 100 | 300,000 | 75,000 | 450,000 | 360,000 |

Scenario multipliers, Illustrative example: pilot 0.25 (pilot cohort only), high volume 1.5, retry load 1.2 (failed or repeated tasks).

Per-user limit check: Microsoft's minimum is 2,000 credits per user per month [S-063]. Illustrative example: an analyst needs 3,000 expected and 4,500 at high volume, so set 4,500; a project manager needs 1,000, below the minimum, so the limit is 2,000 and the policy limit carries the control.

Model credits per task with Microsoft's [Copilot Credit Estimator](https://aka.ms/CopilotCreditPlanningModel) for Cowork and Work IQ scenarios. Status limited (verified 2026-11-16): the link redirects outside microsoft.com; confirm figures with your account team [S-071].

### From budget to limits

Set the policy limit from the chosen scenario and the per-user limit from the per-user figure plus headroom. Users at their limit lose access for the rest of the month and can request credits [S-063]. Enforcement is asynchronous, so tasks may start after a limit is reached [S-045]; policies do not reserve credits [S-063].

### Multi-service policies

A policy that selects several credit services draws them all from one limit, and **Auto-apply new services** is on by default [S-062]. **Warning**: a Cowork-only forecast then understates spend; budget for every selected service with its own worksheet row.

## Recommendations

1. Build the worksheet per persona and wave with estimator figures, and refresh it monthly from actual consumption.
2. Set policy limits from the expected-plus-retry scenario and per-user limits from the high-volume figure, never below 2,000 credits.
3. Fund the steady baseline with P3 and peaks with pay-as-you-go. *Trade-off: P3 cannot be cancelled or exchanged.*
4. Forecast every service a policy selects, and turn off auto-apply until new services are forecast.
5. Budget Copilot Chat pay-as-you-go as a separate line with its own billing policy and Azure budget.
6. Have the finance partner approve the forecast and funding approach before each stage gate.

## Diagrams

### D-03-09 – Forecast to limits flow

**Tier**: generic

```mermaid
flowchart LR
    A["Personas and users"] --> B["Tasks and credits per task"]
    B --> C["Scenarios: pilot, expected, high volume, retry"]
    C --> D{"Per-user need below minimum?"}
    D -- "Yes" --> E["Use minimum per-user limit"]
    D -- "No" --> F["Per-user limit with headroom"]
    E --> G["Policy limit per scope"]
    F --> G
    G --> H["Funding: prepaid, pre-purchase, pay-as-you-go"]
    H --> I["Alerts and monthly actuals"]
    I --> B
```

**Legend**: Rectangles are steps, the diamond is a decision, arrows show flow; the last arrow is the monthly refresh loop.

**Caption**: Supports setting policy and per-user limits and the funding mix from a persona-based forecast.

**Description**: Personas and user counts are combined with tasks and credits per task, then expanded into four scenarios. If a persona's per-user need is below the platform minimum, the minimum applies; otherwise the per-user limit includes headroom. Both lead to a policy limit per scope, which is funded in order from prepaid credits, a pre-purchase plan, and pay-as-you-go. Alerts and monthly actuals refresh the task and credit assumptions.

**Sources**: Facts only: [S-063], [S-064], [S-071].

### D-03-10 – Copilot Credit funding and Copilot Chat pay-as-you-go

**Tier**: product-specific

![Diagram of Copilot Credit funding: Copilot Credit services consume credits under a spending policy in Microsoft 365 admin center cost management, which draws on a prepaid capacity pack, then the Copilot Credit Pre-purchase Plan, then an Azure subscription; separately, Copilot Chat agents are billed by a pay-as-you-go billing policy to the Azure subscription, with costs in Azure Cost Management.](./diagrams/credit-funding.drawio.svg)

**Steps**:

1. Copilot Credit services such as Cowork consume credits under the user's spending policy.
2. The policy draws first on prepaid capacity packs.
3. Next it draws on the Copilot Credit Pre-purchase Plan (P3).
4. Then it bills pay-as-you-go to the connected Azure subscription.
5. Separately, Copilot Chat agents are billed through a pay-as-you-go billing policy.
6. The billing policy charges its linked Azure subscription.
7. Azure Cost Management shows the costs, budgets, and notifications.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; official icons from the Microsoft Entra, Azure, Microsoft 365 (generic glyphs) and Power Platform (Microsoft Agent 365) sets [S-002], [S-003], [S-005], [S-073]; products without an official icon (Microsoft 365 Copilot, Copilot Cowork, Microsoft 365 admin center, Microsoft Purview) use a generic Microsoft 365 glyph or a dashed neutral shape labeled with the product name. Here the Reservations icon is a visual cue for P3, and Copilot Chat agents are a dashed neutral shape.

**Caption**: Shows the credit consumption order and that Copilot Chat pay-as-you-go is a separate path to budget and track.

**Description**: Inside the Microsoft 365 admin center, cost management holds the Copilot Credit services, the spending policy, the prepaid capacity pack, and P3. The policy draws on the capacity pack, then P3, then pay-as-you-go through the Azure subscription. In the admin center's pay-as-you-go billing area, Copilot Chat agents are billed through a billing policy to the Azure subscription. Azure Cost Management shows the costs with budgets and notifications.

**Sources**: [S-002], [S-005], [S-062], [S-064], [S-066], [S-074], [S-076].

## Security, governance, and measurement implications

The finance partner and cost owner approve funding and limits per the [spending policy patterns](./spending-policy-patterns.md). Forecast accuracy feeds the cost KPIs in [Measurement](../09-measurement-kpis/index.md). The Cost Management API reports credits, not prices, and is beta [S-062].

## Known limitations and status

- Service list and preview labels change; verified 2026-11-16 [S-062], [S-066].
- Copilot Credit Estimator: status limited (verified 2026-11-16) [S-071].
- Treatment of unused P3 credits at term end: not documented by Microsoft (verified 2026-11-16); confirm with your agreement or account team.

## Deferred detail

- Deferred: per-service credits-per-task benchmarks beyond Cowork (deepen in 03-licensing-and-cost/optimization-and-unit-economics.md)
- Deferred: Copilot Chat pay-as-you-go meter-level forecasting (deepen in 03-licensing-and-cost/usage-tracking-and-showback.md)

## Related sections

- [Licensing and cost overview](./index.md)
- [Spending policy patterns](./spending-policy-patterns.md)
- [Usage tracking and showback](./usage-tracking-and-showback.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-062] Usage-Based Billing and Cost Management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-064] Set up usage-based billing for Copilot Credits: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-setup
- [S-066] Microsoft Copilot pay-as-you-go overview: https://learn.microsoft.com/en-us/copilot/plan/pay-as-you-go-overview
- [S-071] Copilot Credit Estimator: https://aka.ms/CopilotCreditPlanningModel
- [S-072] Microsoft Copilot pricing (enterprise): https://www.microsoft.com/en-us/copilot/solutions/enterprise
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-074] Copilot Credit Pre-purchase Plan (P3): https://learn.microsoft.com/en-us/azure/cost-management-billing/reservations/copilot-credit-p3
- [S-075] User subscription licenses and usage-based billing: https://learn.microsoft.com/en-us/copilot/plan/user-subscription-license-usage-based-billing
- [S-076] Create and manage budgets (Azure Cost Management): https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-acm-create-budgets
