---
title: Spending policy patterns
section: 03-licensing-and-cost
status: foundation
audience: [platform owner, cost owner, finance partner, AI council]
last-reviewed: 2026-11-16
diagram-style: reference
---

# Spending policy patterns

## Summary

A spending policy is both an access grant and a budget. A policy that selects Copilot Cowork gives access even with a one-credit limit, and limits are enforced asynchronously. Use two patterns, a pilot group and a broad audience, each scoped to a Microsoft Entra security group with limits, alerts, a cost owner, and a credit-request approver. When policies overlap, one policy applies per service in Microsoft's documented order; check overlaps before publishing. Separate who creates, edits, and reads policies, and allocate every cost decision explicitly.

## Purpose and audience

Platform owners design policies; cost owners and finance partners approve limits; the AI council decides overrides.

## Key considerations

### Access and headroom

- A policy that selects Cowork is an access grant; a one-credit limit still grants access [S-045]. Cowork also requires a Microsoft 365 Copilot license [S-020], [S-075].
- Enforcement is asynchronous, so tasks can start after the limit [S-045]; keep headroom in the funded budget.
- At the per-user limit (minimum 2,000 credits per user per month), users lose access for the rest of the month and can request credits [S-063].

### Patterns

| Field | Pilot group | Broad audience |
|---|---|---|
| Purpose | Learn task volume and value | Steady access for approved personas |
| Scope | Pilot security group | Wave security groups |
| Selected services | Cowork only | Cowork plus forecast services |
| Policy limit | Pilot scenario | Expected plus retry scenario |
| Per-user limit | High-volume figure | Expected figure (minimum applies) |
| Alerts | 50%, 75%, 90% of monthly policy limit (North Star default, adjustable) | Same |
| Auto-apply | Off | Off until new services are forecast |
| Billing method | Prepaid, then pay-as-you-go [S-064] | Same |
| Cost owner | Pilot business owner | Business unit cost owner |
| Credit-request approver | Cost owner | Cost owner; above limit, exception |
| Overlap notes | Higher per-user limit wins | Pilot members keep pilot |

**Auto-apply new services** is on by default [S-062]. Credit requests can be handled in the admin center or routed to your own workflow [S-065].

### Overlapping policies

For each service selected by more than one of a user's policies, one policy applies: highest per-user limit, then largest policy limit, then most recently created. A policy without a per-user limit is compared by its policy limit. Settings are not combined [S-063]. Illustrative example cases:

1. Pilot (per-user 4,000, Cowork) and Broad (per-user 2,000, Cowork): Pilot applies; at 4,000 the user requests credits, with no fallback to Broad.
2. Broad (per-user 2,000, policy 1,000,000, Cowork) and Department (per-user 2,000, policy 50,000, Cowork and Work IQ API): Cowork runs under Broad (larger policy limit); Work IQ API runs under Department, the only policy that selects it.
3. Open (no per-user limit, policy 100,000, Cowork) and Pilot (per-user 4,000, Cowork): Open applies (compared at 100,000), so the pilot cap does not hold.

### License loss

Cowork access after a user's Microsoft 365 Copilot license is removed while the user stays in a Cowork policy is not documented by Microsoft (verified 2026-11-16); confirm with your account team. Documented: Cowork requires the license [S-020], [S-075], and the policy is the access grant [S-045]. See [License lifecycle](./license-lifecycle.md).

### Roles and responsibility

Global and Billing administrators create policies and set billing methods; AI and License administrators edit but cannot create; reader roles view consumption [S-064]. Keep billing roles with finance-aligned administrators.

**R** does, **A** accountable, **C** consulted, **I** informed.

| Activity | cost owner | finance partner | platform owner | business owner | AI council |
|---|---|---|---|---|---|
| Set funding approach | C | A | C | I | I |
| Approve budget | A | C | I | R | I |
| Create and edit spending policies | A | I | R | C | I |
| Approve credit requests | A | I | R | C | C |
| Review showback | A | R | C | C | I |
| Decide reclamation | A | I | R | C | I |

## Recommendations

1. Scope every policy to a Microsoft Entra security group, never All users.
2. Treat each Cowork policy as an access grant and review overlaps before publishing.
3. Turn off auto-apply, and add services only after forecasting them.
4. Name a cost owner and credit-request approver per policy; record limit overrides with the [exception template](../12-appendix/exception-template.md).
5. Remove reclaimed users from Cowork policies in the same change.

## Diagrams

### D-03-11 – Policy decision flow

**Tier**: generic

```mermaid
flowchart TD
    A["Request for metered access"] --> B["Scope: security group"]
    B --> C["Select services"]
    C --> D{"User in another policy?"}
    D -- "Yes" --> E["Apply selection order per service"]
    D -- "No" --> F["Set policy and per-user limits"]
    E --> F
    F --> G["Alerts to cost owner"]
    G --> H{"User at limit?"}
    H -- "Yes" --> I["Credit request to approver"]
    I --> J{"Within budget?"}
    J -- "Yes" --> F
    J -- "No" --> K["Exception decision"]
```

**Legend**: Rectangles are steps, diamonds are decisions, arrows show flow; the loop back to limits shows approved requests.

**Caption**: Supports scoping a policy, resolving overlaps, and routing limit increases to the right approver.

**Description**: A request for metered access is scoped to a security group and services are selected. If the user is already in another policy for the same service, the selection order decides which policy applies for that service. Policy and per-user limits are set and alerts go to the cost owner. A user at the limit raises a credit request; if it fits the budget, limits are adjusted, otherwise an exception decision is needed.

**Sources**: Facts only: [S-045], [S-063], [S-065].

### D-03-12 – Spending policy patterns in Microsoft 365 admin center

**Tier**: product-specific

![Diagram of spending policy patterns: Microsoft Entra security groups scope a pilot and a broad spending policy in Microsoft 365 admin center cost management; the policies select Copilot Cowork, the pilot policy raises spending alerts to the cost owner, a user at the limit raises a credit request, and the cost owner's decision adjusts the policy.](./diagrams/spending-policy-patterns.drawio.svg)

**Steps**:

1. The pilot security group scopes the pilot spending policy.
2. The broad security group scopes the broad spending policy.
3. The pilot policy selects Copilot Cowork, which grants access; the dashed line shows the broad policy doing the same.
4. Policy limits trigger spending alerts at 50%, 75%, and 90% (North Star default).
5. Alerts go to the cost owner.
6. A user at the limit raises a credit request.
7. The request is routed to the cost owner for approval.
8. An administrator applies the decision by adjusting limits or policy membership.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; official icons from the Microsoft Entra, Azure, Microsoft 365 (generic glyphs) and Power Platform (Microsoft Agent 365) sets [S-002], [S-003], [S-005], [S-073]; products without an official icon (Microsoft 365 Copilot, Copilot Cowork, Microsoft 365 admin center, Microsoft Purview) use a generic Microsoft 365 glyph or a dashed neutral shape labeled with the product name. The Microsoft Entra ID icon marks security groups; the dashed line is an unnumbered parallel flow.

**Caption**: Shows how scope, service selection, limits, alerts, and credit requests connect, and who approves.

**Description**: In Microsoft Entra ID, a pilot and a broad security group scope matching spending policies in Microsoft 365 admin center cost management. Both policies select Copilot Cowork, which grants access. The pilot policy's limits raise alerts to the cost owner. A user at the limit raises a credit request, the cost owner decides, and an administrator adjusts the broad or pilot policy.

**Sources**: [S-002], [S-003], [S-045], [S-063], [S-064], [S-065].

## Security, governance, and measurement implications

Policy changes follow the separation of duties in [Governance](../04-governance-operating-model/index.md); alerts and requests feed the cost review in [Usage tracking and showback](./usage-tracking-and-showback.md).

## Known limitations and status

- License loss while in a Cowork policy: not documented by Microsoft (verified 2026-11-16).
- Usage beyond a limit during a running task may complete and is not billed at Microsoft's discretion [S-065].
- Roles and features change; verified 2026-11-16 [S-064].

## Deferred detail

- Deferred: policy templates for regulated business units (deepen in 05-security-compliance-responsible-ai)

## Related sections

- [Licensing and cost overview](./index.md)
- [Credit budgeting and forecasting](./credit-budgeting-and-forecasting.md)
- [License lifecycle](./license-lifecycle.md)
- [Governance](../04-governance-operating-model/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-062] Usage-Based Billing and Cost Management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-064] Set up usage-based billing for Copilot Credits: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-setup
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-075] User subscription licenses and usage-based billing: https://learn.microsoft.com/en-us/copilot/plan/user-subscription-license-usage-based-billing
