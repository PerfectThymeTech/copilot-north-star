---
title: License lifecycle
section: 03-licensing-and-cost
status: foundation
audience: [platform owner, cost owner, business owner, operations and support]
last-reviewed: 2026-11-16
diagram-style: reference
length-justification: The lifecycle states, inactivity thresholds, and the group-level rule for unapproved identifiable reports must sit together so the cost owner can run the license review from one page.
---

# License lifecycle

## Summary

Treat Microsoft 365 Copilot (Premium) licenses as a managed pool. Assign them through group-based licensing, so every assignment and removal is a Microsoft Entra group membership change. Use the per-user last activity date in the Microsoft Copilot usage report as the inactivity signal. As a North Star default, adjustable, the cost owner reviews a license after 30 days without activity and reclaims it after 60 days unless a justification is recorded. The platform owner then removes the user from the licensing group and reassigns the license from a waiting list. Purchased but unassigned licenses are an optimization signal. Reclaiming a license also affects Cowork access, so handle both in one change.

## Purpose and audience

This page shows platform owners, cost owners, business owners, and operations and support how to run a Microsoft 365 Copilot license from purchase to reassignment. Who should get a license is decided on [Entitlements and license planning](./entitlements-and-license-planning.md).

## Key considerations

### Assignment by group

- Assign licenses to Microsoft Entra security groups with group-based licensing in the Microsoft 365 admin center; this needs at least the Groups, License, or User Administrator role [S-068]. Direct assignment is possible [S-067] but harder to audit and reclaim.
- Group-based licensing doesn't support nested groups, and removing a user from the old group before adding them to the new one leaves the user briefly unlicensed until processing completes [S-068].
- Learn names the license "Microsoft Copilot" (add-on); this North Star uses Microsoft 365 Copilot (Premium) [S-061].

### Inactivity signal

The Microsoft Copilot usage report in the Microsoft 365 admin center shows each user's "Last activity date (UTC)", which stays fixed whichever period view (7, 28, 90, or 180 days) you choose; data typically arrives within 48 hours of the end of the day [S-182]. Apply the thresholds to that date, not to the period views, and allow two days for latency.

### Lifecycle states

Thresholds: North Star default, adjustable (not Microsoft guidance).

| State | Signal | Action | Approver |
|---|---|---|---|
| Purchased (unassigned) | Available licenses in the admin center [S-067] | Assign from waiting list or reduce at renewal | cost owner |
| Assigned | User added to licensing group | Onboard and enable | platform owner |
| Active | Last activity within 30 days | Monitor | – |
| Inactive 30 days (review) | No activity for 30 days | Contact user and manager | cost owner |
| Inactive 60 days (reclaim unless justified) | No activity for 60 days, no justification | Decide reclaim or record justification with expiry | cost owner |
| Reclaimed | User removed from licensing group | License returns to pool; user keeps Copilot Chat [S-020] | platform owner |
| Reassigned | Waiting user added to group | Record and onboard | cost owner |

### Approval roles

- **cost owner**: accountable for review, reclaim, and retention decisions; records each justification with a reason and expiry date.
- **platform owner**: runs the monthly check, executes group changes, and keeps the waiting list.
- Groups, License, and User Administrators perform changes [S-068]; they don't approve them.

### Effect on Cowork

Reclaiming a Microsoft 365 Copilot license also affects Cowork access, because Cowork requires that license in addition to a spending policy that selects Cowork [S-062][S-075]; see [spending policy patterns](./spending-policy-patterns.md).

## Recommendations

1. Assign Microsoft 365 Copilot (Premium) only through flat (non-nested) licensing groups in Microsoft Entra.
2. Check the per-user last activity date monthly; review at 30 days and reclaim at 60 days unless the cost owner records a justification (North Star default, adjustable). *Trade-off: shorter thresholds free licenses sooner but disrupt seasonal users.*
3. When moving users between licensing groups, add them to the new group before removing them from the old one.
4. Remove reclaimed users from Cowork spending policies in the same change.
5. Reassign from a waiting list, and report unassigned licenses at every monthly cost review and before renewal.
6. When the privacy assessment does not approve identifiable reports, the cost owner decides license changes per licensing group from group-level usage in the Microsoft Copilot Dashboard [S-141], and no per-user reclamation runs (North Star default, adjustable).

## Diagrams

### D-03-07 – License lifecycle states

**Tier**: generic

```mermaid
flowchart LR
    P["Purchased (unassigned)"] -->|"added to group"| A["Assigned"]
    A -->|"first use"| C["Active"]
    C -->|"30 days inactive"| R["Inactive 30 days: review"]
    R -->|"activity resumes"| C
    R -->|"60 days inactive"| X["Inactive 60 days: reclaim unless justified"]
    X -.->|"justification recorded"| R
    X -->|"owner approves"| Y["Reclaimed"]
    Y -->|"waiting user added"| Z["Reassigned"]
    Z --> C
```

**Legend**: Rectangles are license states; solid arrows are transitions with their trigger; the dashed arrow is a retention exception with a recorded justification.

**Caption**: Supports the decision on when an unused license is reviewed, reclaimed, and reassigned, and who approves each step.

**Description**: A purchased, unassigned license is assigned when a user is added to a licensing group and becomes active on first use. After 30 days without activity it goes to review; renewed activity makes it active again. After 60 days without activity it is reclaimed unless a justification is recorded, which returns it to review. A reclaimed license is reassigned to a waiting user and becomes active again.

**Sources**: Facts only: [S-068], [S-182].

### D-03-08 – License lifecycle with Microsoft products

**Tier**: product-specific

![Diagram of the license lifecycle: the Copilot usage report in the Microsoft 365 admin center feeds an inactivity review list; the cost owner reviews at 30 days and decides; the platform owner removes the user from the licensing group in Microsoft Entra ID at 60 days and adds a waiting user, so the license is reassigned.](./diagrams/license-lifecycle.drawio.svg)

**Steps**:

1. The Copilot usage report provides each user's last activity date (UTC) to the inactivity review list.
2. At 30 days without activity (North Star default, adjustable), the review list goes to the cost owner.
3. The cost owner decides to retain with a recorded justification or to reclaim, and hands the decision to the platform owner.
4. At 60 days without activity and with no justification, the platform owner removes the user from the licensing group in Microsoft Entra ID; the license returns to the pool.
5. The platform owner adds a waiting user to the licensing group, and the license is reassigned.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; the dashed connector is group-based license assignment; official icons: Microsoft Entra ID [S-003] and the Azure Entra Identity Licenses icon for Microsoft 365 Copilot licenses (no official Microsoft 365 Copilot icon exists) [S-005]; generic Microsoft 365 glyphs [S-002] for the Copilot usage report (no official Microsoft 365 admin center icon exists), the licensing group, the review list, and roles.

**Caption**: Shows where the inactivity signal comes from, who decides, and that reclamation and reassignment are licensing group changes.

**Description**: Inside the Microsoft 365 tenant, the Microsoft 365 admin center holds the Copilot usage report and the Microsoft 365 Copilot licenses, which are assigned to a licensing group in Microsoft Entra ID. The usage report feeds an inactivity review list owned by the cost and platform owners. The cost owner reviews at 30 days and decides; the platform owner removes the user from the licensing group at 60 days unless a justification is recorded, and adds a waiting user so the license is reassigned.

**Sources**: [S-002], [S-003], [S-005], [S-067], [S-068], [S-182].

## Security, governance, and measurement implications

Per-user activity is personal data; limit usage report access to roles that need it ([Security](../05-security-compliance-responsible-ai/index.md)). Record each decision with its group change. Unassigned licenses and licensed users without activity feed COS-L; reclaimed and reassigned licenses feed COS-O ([Measurement](../09-measurement-kpis/kpi-catalog.md)).

## Known limitations and status

- Whether group-based licensing needs a Microsoft Entra ID P1 license is not documented by Microsoft (verified 2026-11-16); confirm with your agreement or account team.
- The effect on Cowork access when a user loses the license but stays in a spending policy that selects Cowork is not documented by Microsoft (verified 2026-11-16); confirm with your agreement or account team.
- Mid-term reduction of Copilot license quantities is not documented by Microsoft (verified 2026-11-16); confirm with your agreement or account team.
- The Microsoft 365 admin center conceals user, group, and site names in all reports by default; a Global Administrator changes the setting, and showing identifiable information is audited [S-159]. The license review needs identifiable last-activity data, so see the reporting privacy default in [Measuring adoption](../07-adoption-change/measuring-adoption.md).

## Deferred detail

- Covered in [Automation catalog](../11-continuous-evaluation/automation-catalog.md).
- Deferred: License review tool configuration and waiting list records (deepen in an organization-specific annex, outside the North Star)
- User and manager notification templates for review and reclamation: [Communication templates](../07-adoption-change/communication-templates.md)

## Related sections

- [Licensing and cost overview](./index.md)
- [Entitlements and license planning](./entitlements-and-license-planning.md)
- [Usage tracking and showback](./usage-tracking-and-showback.md)
- [Optimization and unit economics](./optimization-and-unit-economics.md)
- [Governance](../04-governance-operating-model/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)

## References

- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-061] License options for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/copilot-license-options
- [S-062] Usage-Based Billing and Cost Management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-067] Assign Microsoft 365 licenses to users: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/assign-licenses-to-users
- [S-068] Manage licenses for groups in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-group-licenses
- [S-075] User subscription licenses and usage-based billing: https://learn.microsoft.com/en-us/copilot/plan/user-subscription-license-usage-based-billing
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-159] Microsoft 365 Admin Center Usage Reports Overview: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/activity-reports
- [S-182] Microsoft Copilot usage report (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
