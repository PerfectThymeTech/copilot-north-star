---
title: Licensing and cost
section: 03-licensing-and-cost
status: foundation
audience: [platform owner, business owner, program lead, enterprise architect]
last-reviewed: 2026-11-13
---

# Licensing and cost

## Summary

Microsoft 365 Copilot is funded by a per-user license, while advanced agentic work such as Copilot Cowork is funded by usage-based billing in Copilot Credits. Cowork needs both: a Microsoft 365 Copilot license and membership in a spending policy that selects Cowork. That policy is an access grant as well as a budget, so scope it deliberately and give every policy a cost owner. Show consumption back to those owners and judge value by cost per completed task, not cost per prompt. Microsoft's licensing wording has changed and still mixes older and newer terms, so validate every commercial decision against the Product Terms before you commit funds.

## Purpose and audience

This section explains how entitlement and spend are controlled so that platform owners, business owners, program leads, and enterprise architects can budget, allocate, and review cost for Microsoft 365 Copilot and Cowork. Prices are not stated; they change and belong in your commercial agreement.

## Key considerations

### Entitlement models

| Experience | Entitlement (verified 2026-11-13) | Implication |
|---|---|---|
| Copilot Chat (Basic) | Included with eligible Microsoft 365 licenses; web-grounded, work content only when you provide it [S-060] | Broad baseline; not full Graph and Work IQ grounding |
| Microsoft 365 Copilot (Basic) | No add-on license; standard access in Word, Excel, PowerPoint, and OneNote [S-060] | Limited in-app use under fair-use limits |
| Microsoft 365 Copilot (Premium) | Per-user license with priority access and work-data grounding [S-060] | Assign to sustained, work-grounded roles |
| Cowork | Microsoft 365 Copilot license plus an assigned usage-based billing policy [S-060][S-006] | Metered; every use consumes Copilot Credits |

Plugins, skills, and connectors add Cowork activity that consumes credits; account separately for external-service costs [S-007][S-062]. The licensing and availability of Microsoft Agent 365 are covered in [Governance](../04-governance-operating-model/index.md).

### Terminology: add-on versus Basic and Premium

Current Microsoft Learn pages use both sets of terms. The overview compares Basic and Premium licenses yet describes Premium as having "the Microsoft 365 Copilot add-on license" [S-060], and the license-options page calls Microsoft Copilot "an add-on" or part of Microsoft 365 E7 [S-061]. Neither wording is retired. Use the Basic/Premium names in this North Star and validate commercial terms against the [Product Terms](https://www.microsoft.com/licensing/terms/product/PrivacyandSecurityTerms/all) and the licensing guide, as [S-061] itself directs.

### Cost controls and budgeting

- A spending policy selecting Cowork grants access; a tiny credit limit does not block it. To remove access, remove the user from every policy that selects Cowork [S-066][S-006].
- Limits are enforced asynchronously, so tasks may start after a limit is reached; control access by scope, not by limit [S-066].
- **Auto-apply new services** is on by default; review it per policy [S-062][S-063].
- Policies set monthly policy and per-user limits, alerts, and billing method; Microsoft states a minimum of 2,000 credits per user per month [S-063]. Prepaid credits are consumed before pay-as-you-go [S-063].
- Users can request access or higher limits; requests can be routed to your own workflow [S-065].
- Separate roles create, edit, and read: Global and Billing administrators set billing methods, reader roles review consumption only [S-064].

### Showback and unit cost

Consumption is reportable by policy, user, group, agent, service, and funding source [S-062][S-065]. Use it for showback to business owners by capability and process. Unit-cost thinking means credits per successful task and per business outcome, with forecast scenarios (pilot, expected, high volume, retry load) built with Microsoft's Copilot Credit Estimator [S-006].

## Recommendations

1. Assign Microsoft 365 Copilot licenses to personas with sustained, work-grounded use and measurable value; keep the rest on Copilot Chat.
2. Create Cowork spending policies on Microsoft Entra security groups and review overlapping policies, because one permissive policy grants access.
3. Set a policy limit, a per-user limit, and alerts; turn off auto-apply where new services need review first. *Trade-off: tight limits protect budget but interrupt users mid-month.*
4. Name a cost owner per policy and publish monthly showback by capability, process, and owner.
5. Track credits per completed task, forecast scenarios before each stage gate, and retire low-value or duplicate skills quarterly.
6. Before each design authority, revalidate terminology and entitlement against the Product Terms and service descriptions.

## Diagrams

### D-03-01 – Entitlement and cost control flow

**Tier**: generic

```mermaid
flowchart LR
    A["Persona need"] --> B["Base per-user entitlement"]
    B --> C{"Needs metered advanced use?"}
    C -- "No" --> G["Stay on base entitlement"]
    C -- "Yes" --> D["Policy scope grants access"]
    D --> E["Limits, alerts, funding source"]
    E --> F["Consumption reporting"]
    F --> H["Showback to cost owner"]
    H --> I["Unit-cost review"]
    I --> D
```

**Legend**: Rectangles are steps, the diamond is a decision, arrows show flow; the last arrow is the feedback loop.

**Caption**: Supports the decision on who receives metered access, under what limits, and who reviews the resulting cost.

**Description**: A persona need is met first by a base per-user entitlement. If the persona needs metered advanced use, a policy scope grants access, limits, alerts, and a funding source are set, consumption is reported, shown back to the cost owner, and reviewed as unit cost, which feeds back into the policy scope.

**Sources**: Facts only: [S-060], [S-062], [S-063], [S-066].

### D-03-02 – Entitlement and cost control with Microsoft products

**Tier**: product-specific

![Diagram of Microsoft 365 Copilot and Copilot Cowork entitlement: a Copilot license and a Microsoft Entra security group scoped spending policy, funded by a billing method, grant Cowork access; consumption reports feed showback and unit-cost review that adjust the policy.](./diagrams/entitlement-and-cost.drawio.svg)

**Legend**: Three lanes: control plane in the Microsoft 365 admin center, entitlement, and observability. Arrows are labeled. Entra and Cost Management icons are official; the Cost Management icon is a visual cue only, because Copilot spending policies are set in the Microsoft 365 admin center. Generic Microsoft 365 glyphs are used where no official product icon exists; the label names the product.

**Caption**: Shows that Cowork access needs both a license and an in-scope spending policy, and that cost review closes the loop.

**Description**: A Microsoft Entra security group scopes a spending policy in Cost Management, and a billing method funds it. The policy grants the Copilot Cowork experience access and limits. Cowork also requires a Microsoft 365 Copilot license assigned to the users and personas who use it. Credit use appears in consumption reports, then showback to cost owners, then unit-cost review, which informs adjustments to policy limits.

**Sources**: [S-002], [S-003], [S-005], [S-006], [S-060], [S-063], [S-066].

## Security, governance, and measurement implications

Spending policy scope is an access control, so policy creation belongs to the governance model in [Governance](../04-governance-operating-model/index.md). Identity and data controls are in [Security](../05-security-compliance-responsible-ai/index.md); cost KPIs and review cadence are in [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- Terminology: add-on and Basic/Premium wording coexist (verified 2026-11-13) [S-060][S-061].
- Copilot Managed Runtime, a usage-based service, is labeled preview in Cowork documentation (status preview, 2026-11-13) [S-006].
- Services under usage-based billing are expanding; the list changes [S-062].
- Government and sovereign cloud availability of Cowork and Copilot Credit services was not verified; commercial cloud is assumed. License options differ for US Government plans [S-061].

## Deferred detail

- Deferred: price points, discount programs, and purchase models for credits (deepen in a future commercial annex to this section)
- Deferred: cost forecasting model and per-persona budgets (deepen in 09-measurement-kpis)

## Related sections

- [Governance](../04-governance-operating-model/index.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)

## References

- [S-060] What is Microsoft Copilot? (compare licenses): https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-061] License options for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/copilot-license-options
- [S-062] Usage-based billing and cost management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-064] Set up usage-based billing for Copilot Credits: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-setup
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-066] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-007] Use plugins with Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugins
