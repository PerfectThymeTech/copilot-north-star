---
title: Purchasing and bundles
section: 03-licensing-and-cost
status: foundation
audience: [program lead, finance partner, cost owner, platform owner, enterprise architect]
last-reviewed: 2026-11-16
diagram-style: reference
length-justification: The Multi-Geo add-on subsection keeps the residency add-on's license facts next to the other purchase routes so the cost owner can price a multinational rollout from one page.
---

# Purchasing and bundles

## Summary

Microsoft 365 Copilot (Premium) is bought as an add-on to an eligible plan, inside the Microsoft 365 E7 bundle, or as Microsoft Copilot Business for up to 300 users. Copilot Credits are bought separately: prepaid capacity packs, the Copilot Credit Pre-purchase Plan (P3), or pay-as-you-go on an Azure subscription. Microsoft Agent 365 is stand-alone or part of E7. Learn documents P3 channels but not channel terms for Copilot licenses, so confirm commitment, true-up, and mid-term changes with your agreement. Count bundles in unit cost with an allocation key agreed with the finance partner.

## Purpose and audience

For program leads, finance partners, cost owners, platform owners, and enterprise architects choosing a purchase route and channel. Prices: see [S-072]. Persona choices: [Entitlements and license planning](./entitlements-and-license-planning.md).

## Key considerations

### Routes to the license (verified 2026-11-16)

| Route | Includes | Fit |
|---|---|---|
| Add-on to an eligible plan | Microsoft 365 Copilot (Premium) per user; Learn names it "Microsoft Copilot" [S-061] | Plans such as E3 and E5, where Copilot is an add-on [S-069] |
| Microsoft 365 E7 | E5 capabilities plus Microsoft Copilot, Microsoft Entra Suite, and Microsoft Agent 365 in one license [S-069] | Populations that need all four |
| Microsoft Copilot Business | Add-on for eligible Microsoft 365 Business plans, up to 300 licensed users per tenant [S-061] | Organizations with up to 300 users |

### Channel considerations

Enterprise Agreement (EA), Microsoft Customer Agreement (MCA), and Cloud Solution Provider (CSP) are examples only.

| Consideration | Copilot licenses | Copilot Credit Pre-purchase Plan (P3) |
|---|---|---|
| Channels | Confirm with your agreement; education: EES or CSP [S-061] | Azure subscription, EA with the Reserved Instances policy enabled, or CSP; MCA not named [S-074] |
| Commitment and renewal | Confirm with your agreement | One-year term, auto-renews by default [S-074] |
| Mid-term changes and true-up | Confirm with your agreement | No cancel or exchange; purchases are final [S-074] |
| Who can buy | Confirm with your agreement | Subscription Owner or reservation purchaser [S-074]; Global or Billing administrators set billing methods [S-064] |
| Invoice | Confirm with your agreement | Separate charge, not deducted from Azure Prepayment [S-074] |

P3 is bought in the Microsoft 365 admin center or the Azure portal; credits are consumed from prepaid capacity packs, then P3, then pay-as-you-go [S-064]. Copilot Chat agents use a separate pay-as-you-go billing policy on an Azure subscription, off by default [S-066].

### Microsoft Agent 365 licensing

Microsoft Agent 365 is a stand-alone subscription for eligible Microsoft 365 subscriptions and is included with Microsoft 365 E7 [S-081]. Registry inventory and basic governance come with Enterprise, Business, Education, and Frontline plans; policy templates, observability, and Microsoft Entra, Purview, Defender, and Intune integrations need E7 (G7 for government) or Agent 365 [S-081]. Status: available; some features not in GCC; FedRAMP High authorization pending (verified 2026-11-16) [S-081].

### Microsoft 365 Multi-Geo add-on

Multi-Geo is an add-on license for each user hosted in a satellite geography. Enterprise Agreement customers buy licenses for at least 5% of their eligible users; eligible base plans include Microsoft 365 E3, E5, and E7 and Office 365 E3 and E5; small business and education plans don't qualify. Customers who buy or use Multi-Geo are not in scope for the EU Data Boundary [S-318]. When to use it is decided in [Tenant and environments](../08-integration-workflows/tenant-and-environments.md) (verified 2026-11-20).

### Bundles in unit cost

- Count license units per route; compute cost per active licensed user for the Copilot share only.
- Split a bundle with an allocation key agreed with the finance partner, for example the increment over the plan you would otherwise hold.
- Do not count Agent 365 twice where E7 includes it [S-069].
- Copilot Credits use usage-based billing [S-062]; credits included in bundles are not documented by Microsoft (verified 2026-11-16); confirm with your agreement or account team, and budget credits separately.
- Illustrative example: 1,000 E7 users, 600 active in a month; cost per active licensed user is the allocated Copilot share of 1,000 licenses divided by 600.

## Recommendations

1. Choose the route per population: add-on where only Copilot is needed, E7 where E5, Copilot, Entra Suite, and Agent 365 are all needed, Copilot Business for up to 300 users.
2. Confirm commitment, true-up, and mid-term change terms with your agreement before sizing waves.
3. Buy P3 only from an approved forecast and review it before auto-renewal. *Trade-off: P3 cannot be cancelled or exchanged.*
4. Decide the Agent 365 route with the control-plane requirements.
5. Agree a bundle allocation key with the finance partner and record it in the decision log.

## Diagrams

### D-03-05 – Purchase decision by channel and bundle

**Tier**: generic

```mermaid
flowchart TD
    A["Population and needs"] --> B{"Up to 300 users?"}
    B -- "Yes" --> C["Small-business add-on"]
    B -- "No" --> D{"Needs suite, identity, and agent control plane?"}
    D -- "Yes" --> E["Premium suite bundle"]
    D -- "No" --> F["Per-user add-on on eligible plan"]
    C --> G["Confirm channel terms with agreement"]
    E --> G
    F --> G
    G --> H{"Metered credits needed?"}
    H -- "Yes" --> I["Prepaid plan or pay-as-you-go"]
    H -- "No" --> J["Licenses available"]
    I --> J
```

**Legend**: Rectangles are routes or actions, diamonds are decisions, arrow labels are answers.

**Caption**: Supports the choice of purchase route and credit funding before a channel order.

**Description**: Small organizations take the small-business add-on. Larger ones take the premium suite bundle if they need the suite, identity, and agent control plane together, otherwise a per-user add-on on an eligible plan. Every route confirms channel terms with the agreement. If metered credits are needed, a prepaid plan or pay-as-you-go is set up before licenses and credits are available.

**Sources**: Facts only: [S-061], [S-069], [S-074], [S-081].

### D-03-06 – Purchasing routes and bundles with Microsoft products

**Tier**: product-specific

![Reference diagram: a channel under the commercial agreement buys Microsoft 365 E7, the Microsoft 365 Copilot (Premium) add-on, or Microsoft Agent 365 into the Microsoft 365 admin center; an Azure subscription funds the Copilot Credit Pre-purchase Plan; licenses reach licensed users and credits fund spending policies in the tenant.](./diagrams/purchasing-and-bundles.drawio.svg)

**Steps**:

1. Buy Microsoft 365 E7 through the channel; it includes Microsoft Copilot and Microsoft Agent 365.
2. Or buy the Microsoft 365 Copilot (Premium) add-on for an eligible plan.
3. Buy Microsoft Agent 365 stand-alone where E7 is not used.
4. Buy the Copilot Credit Pre-purchase Plan (P3) with an Azure subscription, an EA, or a CSP.
5. E7 licenses become available to licensed users.
6. Add-on licenses become available to licensed users.
7. P3 credits fund spending policies.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; official icons: Azure Subscriptions and the Azure Entra Identity Licenses icon for Microsoft 365 Copilot (Premium) licenses [S-005], and Microsoft Agent 365 from the Power Platform set [S-073]; generic Microsoft 365 glyphs [S-002] for the channel, the Microsoft 365 E7 bundle, the Copilot Credit Pre-purchase Plan, licensed users, and spending policies (no official icons exist for Microsoft 365 Copilot or Microsoft 365 E7).

**Caption**: Shows which purchase routes produce licenses and which produce credits, so bundle and credit decisions are made together.

**Description**: In the commercial agreement, the channel buys Microsoft 365 E7, the Microsoft 365 Copilot (Premium) add-on, or Microsoft Agent 365 into Billing and licenses in the Microsoft 365 admin center, and an Azure subscription funds the Copilot Credit Pre-purchase Plan. In the Microsoft 365 tenant, E7 and add-on licenses reach licensed users, and P3 credits fund spending policies.

**Sources**: [S-002], [S-003], [S-005], [S-073], [S-061], [S-064], [S-069], [S-074], [S-081].

## Security, governance, and measurement implications

E7 or Agent 365 unlocks advanced agent governance [S-081] ([Governance](../04-governance-operating-model/index.md)). Only Global and Billing administrators set billing methods [S-064]; keep that separation of duties. Report cost per active licensed user per route in [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- Channel terms for Copilot licenses (EA, MCA, CSP, true-up, mid-term changes) are not documented by Microsoft (verified 2026-11-16); confirm with your agreement or account team.
- MCA is not named as a P3 channel [S-074]; confirm with your agreement or account team.
- Agent 365 government availability differs [S-081]; commercial cloud assumed.

## Deferred detail

- Deferred: channel-specific commercial terms for Copilot licenses once Microsoft documents them; discount programs stay out of scope (deepen in purchasing-and-bundles.md)
- Deferred: government and sovereign cloud purchasing (deepen in 03-licensing-and-cost)

## Related sections

- [Licensing and cost overview](./index.md)
- [Entitlements and license planning](./entitlements-and-license-planning.md)
- [Credit budgeting and forecasting](./credit-budgeting-and-forecasting.md)
- [Optimization and unit economics](./optimization-and-unit-economics.md)
- [Governance](../04-governance-operating-model/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)

## References

- [S-061] License options for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/copilot-license-options
- [S-062] Usage-Based Billing and Cost Management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-064] Set up usage-based billing for Copilot Credits: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-setup
- [S-066] Microsoft Copilot pay-as-you-go overview: https://learn.microsoft.com/en-us/copilot/plan/pay-as-you-go-overview
- [S-069] Compare Copilot in E3, E5, and E7: https://learn.microsoft.com/en-us/copilot/plan/compare-copilot-e3-e5-e7
- [S-072] Microsoft Copilot pricing (enterprise): https://www.microsoft.com/en-us/copilot/solutions/enterprise
- [S-074] Copilot Credit Pre-purchase Plan (P3): https://learn.microsoft.com/en-us/azure/cost-management-billing/reservations/copilot-credit-p3
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-318] Microsoft 365 Multi-Geo: Overview and requirements: https://learn.microsoft.com/en-us/microsoft-365/enterprise/microsoft-365-multi-geo
