---
title: Licensing and cost
section: 03-licensing-and-cost
status: foundation
audience: [program lead, platform owner, business owner, cost owner, finance partner, AI council, enterprise architect]
last-reviewed: 2026-11-16
diagram-style: reference
length-justification: The overview keeps the section 03 reading path, the licensing principles, and the deferred entries, including the pointer to the section 11 automation catalog, in one place.
---

# Licensing and cost

## Summary

Microsoft 365 Copilot is paid through two cost models: per-user licenses and usage-based billing in Copilot Credits. Copilot Cowork needs both, a Microsoft 365 Copilot license and a spending policy that selects Cowork, and that policy is an access grant as well as a budget. Copilot Chat agents use a separate path: pay-as-you-go billing policies linked to an Azure subscription. Manage all three with group-based assignment, named cost owners, monthly showback, and a quarterly optimization review. This section states no prices. It uses units (licenses, Copilot Credits, credits per task) and links to official pricing, because prices depend on your agreement. Start with the reading path below.

## Purpose and audience

This section helps program leads, platform owners, business owners, cost owners, and finance partners plan licenses, budget credits, control spend, and prove value. This page is the overview and reading path; each topic has one home page.

## Key considerations

### Three billing paths

| Path | What it funds | Control | Where managed |
|---|---|---|---|
| Per-user license | Microsoft 365 Copilot (Premium); Copilot Chat is included with eligible licenses [S-020], [S-061] | Group-based license assignment [S-068] | Microsoft 365 admin center, licenses |
| Copilot Credits | Cowork, advanced work in SharePoint and OneDrive, Work IQ API, Copilot Managed Runtime (preview) [S-077], Teams Phone Agent, Code (Frontier) [S-062] | Spending policy: scope, limits, alerts, billing method [S-063] | Microsoft 365 admin center, Copilot > Cost management |
| Copilot pay-as-you-go | Copilot Chat agents, SharePoint agents, Retrieval API (preview) [S-066] | Billing policy linked to an Azure subscription, with budget notifications [S-066] | Microsoft 365 admin center, Billing > Pay-as-you-go; Azure Cost Management |

Copilot Credits are consumed from prepaid capacity packs first, then from a Copilot Credit Pre-purchase Plan (P3), then pay-as-you-go through an Azure subscription [S-064].

### Cowork access needs a license and a policy

Cowork requires a Microsoft 365 Copilot license [S-020], [S-062], and access is granted only through a spending policy that selects Cowork, even one with a very small limit [S-045]. Limits are enforced asynchronously, so budgets need headroom [S-045]. What happens to Cowork access when the license is removed while the user is still in such a policy is not documented by Microsoft (verified 2026-11-16).

### Reading path

| Question | Page |
|---|---|
| Who gets which license? | [Entitlements and license planning](./entitlements-and-license-planning.md) |
| How do we buy: channels, bundles, Microsoft Agent 365? | [Purchasing and bundles](./purchasing-and-bundles.md) |
| When do we reclaim an unused license? | [License lifecycle](./license-lifecycle.md) |
| How much will Cowork cost us, and how is it funded? | [Credit budgeting and forecasting](./credit-budgeting-and-forecasting.md) |
| Who has access, which limits apply, why did a user lose access? | [Spending policy patterns](./spending-policy-patterns.md) |
| How do we report cost by department? | [Usage tracking and showback](./usage-tracking-and-showback.md) |
| How do we reduce spend and prove value per task? | [Optimization and unit economics](./optimization-and-unit-economics.md) |

### Terminology

Learn's license page names the product "Microsoft Copilot" and calls it an add-on or part of Microsoft 365 E7 [S-061]; the service description distinguishes Microsoft 365 Copilot (Basic) and (Premium) features [S-070]. This North Star uses Microsoft 365 Copilot (Premium) for the full license. Validate commercial terms against the Product Terms.

## Recommendations

1. Assign Microsoft 365 Copilot (Premium) by persona through groups, and keep everyone else on Copilot Chat until a persona shows sustained, work-grounded value.
2. Treat every spending policy that selects Cowork as an access control: scope it to security groups and name a cost owner.
3. Forecast credits in four scenarios before each stage gate and fund them in the documented consumption order.
4. Run monthly showback with cost owners and a quarterly optimization review that reclaims unused licenses and right-sizes limits.
5. Revalidate licensing terms through the cost owner's monthly check in [Change intake](../11-continuous-evaluation/change-intake.md) and the quarterly run of the [revalidation checklist](../12-appendix/revalidation-checklist.md).

## Diagrams

### D-03-01 – Licensing and cost operating model

**Tier**: generic

```mermaid
flowchart LR
    P["Persona need"] --> L["Per-user license"]
    L --> C{"Needs delegated, metered work?"}
    C -- "Yes" --> S["Policy grants access and sets limits"]
    C -- "No" --> R["Usage and consumption reporting"]
    F["Funding: prepaid first, then pay-as-you-go"] --> S
    S --> R
    R --> B["Showback to cost owners"]
    B --> O["Quarterly optimization"]
    O -- "Reclaim, right-size" --> L
    O -- "Adjust limits" --> S
```

**Legend**: Rectangles are steps, the diamond is a decision, arrows show flow; the two arrows from optimization are the feedback loops.

**Caption**: Supports the decision on how licenses, metered access, funding, and reviews fit together before any page-level detail.

**Description**: A persona need is met first by a per-user license. If the persona needs delegated, metered work, a policy grants access and sets limits, funded from prepaid credits first and then pay-as-you-go. Usage and consumption are reported and shown back to cost owners. A quarterly optimization review reclaims or right-sizes licenses and adjusts policy limits.

**Sources**: [S-020], [S-045], [S-062], [S-064].

### D-03-02 – Licensing and cost with Microsoft products

**Tier**: product-specific

![Reference architecture: Microsoft Entra ID groups assign Microsoft 365 Copilot licenses and scope a spending policy in the Microsoft 365 admin center; the policy grants Copilot Cowork access and is funded through an Azure subscription; a separate pay-as-you-go billing policy bills Copilot Chat agents; the usage report and cost management dashboard feed the cost owner and Azure Cost Management feeds the finance partner.](./diagrams/licensing-cost-overview.drawio.svg)

**Steps**:

1. Microsoft Entra ID groups assign Microsoft 365 Copilot licenses through group-based licensing [S-068].
2. The same groups scope a spending policy in Copilot > Cost management [S-063].
3. The spending policy grants access to Copilot Cowork and other Copilot Credit services and sets limits; Cowork also needs the license [S-045], [S-020].
4. Credits are funded by capacity packs, then P3, then pay-as-you-go through the Azure subscription [S-064].
5. A separate pay-as-you-go billing policy bills Copilot Chat agents to the Azure subscription [S-066].
6. The Copilot usage report gives each user's last activity date for license reclamation [S-182].
7. The cost management dashboard shows consumption by policy, user, group, agent, service, and funding source for showback [S-062], [S-065].
8. Azure Cost Management shows pay-as-you-go costs and budgets to the finance partner [S-066], [S-076].

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003], Azure [S-005]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Supports the decision on which Microsoft control governs each cost path and who receives each report.

**Description**: Inside the Microsoft 365 tenant, Microsoft Entra ID groups assign Microsoft 365 Copilot licenses and scope a spending policy for Copilot Credits in the Microsoft 365 admin center. The policy grants access to Copilot Cowork and other credit services. An Azure subscription funds pay-as-you-go consumption after prepaid credits, and a separate pay-as-you-go billing policy bills Copilot Chat agents to the same subscription. The Copilot usage report and the cost management dashboard feed the cost owner; Azure Cost Management feeds the finance partner.

**Sources**: [S-002], [S-003], [S-005], [S-020], [S-045], [S-062], [S-063], [S-064], [S-065], [S-066], [S-068], [S-076], [S-182], [S-558], [S-559].

## Security, governance, and measurement implications

Spending policy scope is an access control. Only Global and Billing administrators create policies and set billing methods [S-064]; decision rights are in [Governance](../04-governance-operating-model/index.md). Cost KPIs (COS-L, COS-O) are defined in [Measurement and KPIs](../09-measurement-kpis/kpi-catalog.md), and the cost evidence for each stage gate is in [Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md).

## Known limitations and status

- Licensing terminology mixes "add-on" and Basic/Premium wording (verified 2026-11-16) [S-061], [S-070].
- Services under usage-based billing are expanding (list as of 2026-11-16) [S-062]; Copilot Managed Runtime and Retrieval API billing are in preview [S-077], [S-066].
- Cowork access after license removal while still in a policy: not documented by Microsoft (verified 2026-11-16).
- Government and sovereign cloud availability of Cowork and Copilot Credit services is not verified; commercial cloud is assumed, and license options differ for US Government plans [S-061].

## Deferred detail

- Price points: not stated; use unit-based models and the official pricing page [S-072].
- Purchase models: [Purchasing and bundles](./purchasing-and-bundles.md). Discount programs are agreement-specific and out of scope; confirm them with your commercial agreement.
- Forecasting and per-persona budgets: [Credit budgeting and forecasting](./credit-budgeting-and-forecasting.md).
- Showback exports: [measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md).
- Covered in [Automation catalog](../11-continuous-evaluation/automation-catalog.md).
- Deferred: Organization-specific showback report layouts (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Target architecture](../02-target-architecture/index.md)
- [Governance and operating model](../04-governance-operating-model/index.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)
- [Revalidation checklist](../12-appendix/revalidation-checklist.md)

## References

- [S-020] What is Microsoft Copilot? (compare licenses): https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-061] License options for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/copilot-license-options
- [S-070] Microsoft Copilot - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/office-365-platform-service-description/microsoft-365-copilot
- [S-062] Usage-based billing and cost management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-064] Set up usage-based billing for Copilot Credits: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-setup
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-077] What is Microsoft Copilot Managed Runtime (preview): https://learn.microsoft.com/en-us/microsoft-365/copilot-managed-runtime/
- [S-066] Microsoft Copilot pay-as-you-go overview: https://learn.microsoft.com/en-us/copilot/plan/pay-as-you-go-overview
- [S-068] Manage licenses for groups in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-group-licenses
- [S-072] Microsoft Copilot pricing (enterprise): https://www.microsoft.com/en-us/copilot/solutions/enterprise
- [S-076] Create and manage budgets (Azure Cost Management): https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-acm-create-budgets
- [S-182] Microsoft Copilot usage report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
