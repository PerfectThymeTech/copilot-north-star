---
title: Entitlements and license planning
section: 03-licensing-and-cost
status: foundation
audience: [program lead, platform owner, business owner, cost owner, enterprise architect]
last-reviewed: 2026-11-16
diagram-style: reference
length-justification: The persona-to-entitlement matrix and its planning rules stay together with the pointers to adoption scenarios, worked examples, and the license lifecycle so the program lead can plan entitlements per persona in one pass.
---

# Entitlements and license planning

## Summary

Every user gets one of three entitlements: Copilot Chat, Microsoft 365 Copilot (Premium), or Microsoft 365 Copilot (Premium) plus Cowork access. Choose by persona: frequency of use, need for work-data grounding, need for delegated multi-step work, and measurable value. The Premium license is the largest predictable cost line, so buy it in waves that follow the maturity stage gates, assign it through Microsoft Entra groups, and reuse reclaimed licenses first. Cowork adds metered Copilot Credits on top of the license.

## Purpose and audience

For program leads, platform owners, business owners, cost owners, and enterprise architects deciding who gets which entitlement and how many licenses to buy. Prices: see the official pricing page [S-072].

## Key considerations

### Entitlement options (verified 2026-11-16)

| Entitlement | What it adds | Prerequisite |
|---|---|---|
| Copilot Chat | Corresponds to the Microsoft 365 Copilot (Basic) tier: web-grounded chat, work content only when provided, no add-on [S-020], [S-070] | Eligible Microsoft 365 or Office 365 license |
| Microsoft 365 Copilot (Premium) | Work-data grounding through Microsoft Graph and Work IQ, priority access [S-020], [S-070] | Eligible plan [S-061] |
| Microsoft 365 Copilot (Premium) plus Cowork access | A spending policy that selects Cowork; tasks consume Copilot Credits [S-045], [S-062] | Premium license [S-020], [S-075] |

Learn's license page calls the Premium license "Microsoft Copilot", an add-on [S-061]; this North Star keeps canonical names. Microsoft 365 E7 and Microsoft Copilot Business are further routes to the license; see [Purchasing and bundles](./purchasing-and-bundles.md).

Eligible families include Microsoft 365 E3, E5, F1, F3, Business, and Office 365 E1, E3, E5, F3; see the [official list](https://learn.microsoft.com/en-us/copilot/plan/copilot-license-options) [S-061] and the Product Terms [S-070].

### Persona-to-entitlement decision

No grounding, or less than weekly use: Copilot Chat. Grounding only: Premium. Grounding and delegated multi-step work with measurable value: Premium plus Cowork access; otherwise start one tier lower.

| Persona | Frequency of use | Needs work-data grounding | Needs delegated multi-step work | Recommended entitlement | Rationale | Review signal |
|---|---|---|---|---|---|---|
| Facilities technician, general maintenance questions | Weekly | No | No | Copilot Chat | Web knowledge suffices | Asks for internal files |
| Legal counsel checking contracts against clause libraries | Daily | Yes | No | Microsoft 365 Copilot (Premium) | Needs grounding | 30 days inactive |
| Sales account manager briefing from mail and meetings | Daily | Yes | No | Microsoft 365 Copilot (Premium) | Daily grounded drafting | 30 days inactive |
| Bid manager delegating tender assembly from past bids | Daily | Yes | Yes | Microsoft 365 Copilot (Premium) plus Cowork access | Measurable cycle time | Credits per task above budget |
| Compliance officer delegating quarterly evidence collection | Weekly | Yes | Yes | Microsoft 365 Copilot (Premium) plus Cowork access | Repeatable, measurable | Success rate falls |

Inactivity uses the per-user last activity date in the Copilot usage report [S-182]; review at 30 and reclaim at 60 days is a North Star default, adjustable ([License lifecycle](./license-lifecycle.md)).

### Subscription planning by wave

- Size each wave as users per entitlement, minus reclaimed licenses, plus a joiner buffer. Illustrative example: 500 users with 140 on Premium and 20 on Premium plus Cowork need 160 licenses; with 25 reclaimed, buy 135.
- Buy for the next approved stage; gate evidence lives in [Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md). Size Cowork credits in [Credit budgeting and forecasting](./credit-budgeting-and-forecasting.md).
- Before committing, validate the Product Terms, licensing guide, and agreement type; confirm with your agreement where Learn is silent.
- Assign through Microsoft Entra security groups in the Microsoft 365 admin center (no nested groups) as a License, Groups, or User Administrator [S-067], [S-068].

## Recommendations

1. Classify every persona with the matrix; the cost owner records rationale and review signal.
2. Keep Copilot Chat as the default; assign Premium where work-data grounding is needed weekly or more.
3. Grant Cowork access only for delegated multi-step tasks with a measurable outcome. *Cost note: tasks consume Copilot Credits on top of the license.*
4. Buy licenses per wave against the next stage gate, reusing reclaimed licenses first.
5. Assign through flat Microsoft Entra security groups so reclamation is a group change.

## Diagrams

### D-03-03 – Persona-to-entitlement decision

**Tier**: generic

```mermaid
flowchart TD
    A["Persona and its tasks"] --> B{"Needs work-data grounding?"}
    B -- "No" --> C["Baseline chat entitlement"]
    B -- "Yes" --> Q{"Uses it weekly or more?"}
    Q -- "No" --> C
    Q -- "Yes" --> D{"Needs delegated multi-step work?"}
    D -- "No" --> E["Full per-user license"]
    D -- "Yes" --> F{"Value measurable per task?"}
    F -- "No" --> E
    F -- "Yes" --> G["Full license plus metered agent access"]
    C --> H["Review signal and cost owner"]
    E --> H
    G --> H
```

**Legend**: Rectangles are outcomes, diamonds are decisions, arrow labels are answers.

**Caption**: Supports the decision on which of the three entitlements a persona receives.

**Description**: A persona without a need for work-data grounding, or using it less than weekly, stays on the baseline chat entitlement. A persona that needs grounding weekly or more gets the full per-user license. If it also needs delegated multi-step work with value measurable per task, it gets the full license plus metered agent access; otherwise it stays on the full license. Every outcome gets a review signal and a cost owner.

**Sources**: Facts only: [S-020], [S-045], [S-061].

### D-03-04 – License planning with Microsoft products

**Tier**: product-specific

![Reference diagram: commercial terms are validated, prerequisite Microsoft 365 licenses, Microsoft 365 Copilot licenses, and Microsoft Agent 365 are purchased into the Microsoft 365 admin center, and Copilot licenses are assigned to Microsoft Entra security groups whose members are the licensed personas.](./diagrams/license-planning.drawio.svg)

**Steps**:

1. Validate the Product Terms and the licensing guide before the license purchase.
2. Purchase or confirm the prerequisite Microsoft 365 licenses.
3. Microsoft 365 Copilot licenses require an eligible prerequisite license (dashed line).
4. Purchase Microsoft 365 Copilot licenses for the wave into the license pool.
5. Purchase Microsoft Agent 365 licenses where advanced agent governance is needed.
6. Assign Microsoft 365 Copilot licenses to Microsoft Entra security groups (no nested groups).
7. Group members, the licensed personas, receive the license.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; the dashed line is the prerequisite dependency; official icons: Microsoft Entra ID [S-003], the Azure Entra Identity Licenses icon for Microsoft 365 Copilot licenses (no official Microsoft 365 Copilot icon exists) [S-005], and Microsoft Agent 365 from the Power Platform set [S-073]; generic Microsoft 365 glyphs [S-002] for the Product Terms, license purchase, prerequisite licenses, and licensed personas.

**Caption**: Shows the path from commercial validation to group-based assignment, so license quantities and owners are set per wave.

**Description**: Inside the commercial agreement, the Product Terms and licensing guide are validated before the license purchase. The purchase lands in the Microsoft 365 admin center as prerequisite Microsoft 365 licenses, Microsoft 365 Copilot licenses (which require a prerequisite), and optionally Microsoft Agent 365. In the Microsoft 365 tenant, Copilot licenses are assigned to Microsoft Entra security groups, whose members are the licensed personas.

**Sources**: [S-002], [S-003], [S-005], [S-073], [S-061], [S-068], [S-070], [S-081].

## Security, governance, and measurement implications

Premium grounding is scoped by user permissions [S-020], so fix oversharing first ([Security](../05-security-compliance-responsible-ai/index.md)). Cowork access comes from spending policy scope [S-045] ([Governance](../04-governance-operating-model/index.md)). Active licensed users feed the cost KPIs in [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- Naming differs across Learn pages (verified 2026-11-16) [S-020], [S-061], [S-070]; prerequisite lists change; commercial cloud assumed.
- Removing the license from a user still in a Cowork policy: effect not documented by Microsoft (verified 2026-11-16); confirm with your agreement or account team [S-045], [S-075].
- Microsoft Entra ID P1 for group-based licensing: not documented by Microsoft (verified 2026-11-16); confirm with your agreement or account team.

## Deferred detail

- Cross-industry persona scenarios: [Personas and scenarios](../07-adoption-change/personas-and-scenarios.md)
- Cross-industry worked examples: [Worked examples](../08-integration-workflows/worked-examples.md)
- Deferred: Full industry persona catalogs (deepen in an organization-specific annex, outside the North Star)
- Inactivity thresholds, reclamation, and reassignment: [License lifecycle](./license-lifecycle.md)

## Related sections

- [Licensing and cost overview](./index.md)
- [License lifecycle](./license-lifecycle.md)
- [Credit budgeting and forecasting](./credit-budgeting-and-forecasting.md)
- [Governance](../04-governance-operating-model/index.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)

## References

- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-061] License options for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/copilot-license-options
- [S-062] Usage-Based Billing and Cost Management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-067] Assign Microsoft 365 licenses to users: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/assign-licenses-to-users
- [S-068] Manage licenses for groups in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-group-licenses
- [S-070] Microsoft Copilot - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/office-365-platform-service-description/microsoft-365-copilot
- [S-072] Microsoft Copilot pricing (enterprise): https://www.microsoft.com/en-us/copilot/solutions/enterprise
- [S-075] User subscription licenses and usage-based billing: https://learn.microsoft.com/en-us/copilot/plan/user-subscription-license-usage-based-billing
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-182] Microsoft Copilot usage report (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
