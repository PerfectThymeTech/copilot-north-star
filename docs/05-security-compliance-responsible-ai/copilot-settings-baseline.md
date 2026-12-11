---
title: Copilot settings baseline
section: 05-security-compliance-responsible-ai
status: foundation
audience: [platform owner, security and compliance reviewer, AI council, cost owner]
last-reviewed: 2026-12-11
diagram-style: reference
length-justification: The register's two tables must stay on one page so a tenant can be configured and checked from it.
---

# Copilot settings baseline

## Summary

This register covers every entry under Copilot > Settings in the Microsoft 365 admin center, plus the Microsoft Copilot app controls that are managed elsewhere [S-486]. For each setting, the values table gives:

- the path or policy and the scope
- the Microsoft default and one North Star value per maturity stage
- the least-privileged role, the license, the status, and the sources

The rationale table then gives, one line each: why the value fits an enterprise, the trade-off, when to deviate, who approves, how to verify, and how to roll back. New data flows stay off until evaluated. A value that another page owns is linked, not restated.

## Purpose and audience

The AI Administrator and the platform owner configure a new tenant from this page. The security and compliance reviewer compares a tenant with it at each [gate review](../10-roadmap-maturity/gate-reviews.md). The AI council and the cost owner use it to see which defaults they may change. Group names are `<placeholders>`, and the page holds no tenant identifiers.

## Key considerations

### Copilot settings register: rules

- **Stages**: Foundation, Controlled pilot, Production, and Scale follow the [stage criteria](../10-roadmap-maturity/stage-criteria.md). Agentic enterprise inherits Scale. "Same" repeats the previous stage.
- **Off until evaluated**: the setting turns on from Controlled pilot once a [section 11 evaluation](../11-continuous-evaluation/adoption-decisions.md) passes, unless section 10 names a later stage. If a row's named review isn't a section 11 evaluation, the setting stays Off at every stage until that review approves a deviation.
- **Value classes** (the Class column describes the Foundation value):
  - On: on for everyone in scope from Foundation.
  - Scoped to groups: on only for named `<placeholder>` groups.
  - Off until evaluated: off at Foundation, as described above.
  - Off (decided): a deliberate Off at every stage. Changing it is a deviation.
  - Fixed by Microsoft: Microsoft enforces the behavior or only informs; there's nothing to decide.
  - Linked elsewhere: another North Star page, a companion baseline, or another service owns the value. Out-of-scope entries are listed this way, with a link.
- **Fixed and linked rows**: Trade-off is "Not applicable" and the approver is "none". *Deviate when* is "Not applicable: Microsoft enforces it" for Fixed by Microsoft rows and "Decided at the linked home" for Linked elsewhere rows. A companion baseline that has no page yet is named by its issue, and its value is deferred there.
- **Microsoft default**: as current Microsoft Learn states it, or "Not stated on Learn (2026-12-11)". In that case the row's Verify step records the tenant's observed state at Foundation. Superseded pages aren't cited.
- **Role and status**: the role is the least-privileged one Learn names. Global Administrator appears only where Learn requires it and documents no narrower role, with the reason in the cell. Status is GA unless Learn marks the entry as preview, or as limited ("where available").
- **Coverage test**: before a row gated by Microsoft Purview coverage turns on, the security and compliance reviewer runs three checks in the tenant:
  - a sensitivity-labeled test item
  - an audit search for the app (`Loop` for Pages and Notebooks [S-577])
  - a DLP test match

  The test runs in Foundation for Pages, Notebooks, and code previews. For Screen and camera sharing, it runs inside the section 11 evaluation. If it fails, the row stays Off and the gap goes to *Known limitations and status*.

### Copilot settings register: values

| Setting | Category | Path or policy | Scope | Microsoft default | Foundation | Controlled pilot | Production | Scale | Class | Role | License | Status | Sources |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Copilot Frontier | User access | Copilot > Settings > View all > Copilot Frontier: *Turn on Frontier*, then *Specific users and groups* | Users and groups | Not stated on Learn (2026-12-11) | Specific users and groups: `<frontier-subset>` | Same | Same | Same | Scoped to groups | AI Administrator (Security Administrator and Office Apps Administrator also can) | None to enroll; Microsoft 365 Copilot for Frontier features in Copilot | GA setting that grants preview features; applies within 3 hours; verified 2026-12-11 | [S-223], [S-486] |
| Microsoft Copilot self-service purchases | User access | Copilot > Settings > User access > Microsoft Copilot self-service purchases | Tenant, per product | Allow (new products allow self-service purchases and trials) | Do not allow | Same | Same | Same | Off (decided) | Billing Administrator, through the MSCommerce PowerShell module; Global Administrator only for Settings > Org settings > Self-service trials and purchases | None | GA; applies within 72 hours; verified 2026-12-11 | [S-486], [S-580], [S-587] |
| Pin Microsoft Copilot Chat | User access | Copilot > Settings > User access > Pin Copilot Chat | Tenant | Pinned, and can't be unpinned | Fixed | Fixed | Fixed | Fixed | Fixed by Microsoft | None: nothing to set (AI Administrator views it) | Copilot Chat, no extra license | GA; verified 2026-12-11 | [S-493] |
| Pin the Microsoft Copilot app to the Windows taskbar | User access | Copilot > Settings > View all > Pin the Microsoft Copilot app to the Windows taskbar | All devices, paid Copilot users, or selected groups (Intune-managed Windows 11 only) | Do not pin | Pin for all devices at the [section 07 Copilot Chat launch](../07-adoption-change/adoption-strategy.md) | Same | Same | Same | On | Intune Administrator | None extra; the Microsoft Copilot app must be installed | GA; applies within 8 hours; verified 2026-12-11 | [S-486], [S-579] |
| Microsoft Copilot in admin centers | User access | Copilot > Settings > User access > Microsoft Copilot in admin centers | Tenant (Learn documents no group scope) | On: the Microsoft 365 Admin agent is pre-installed for all admins | Off | On for all admins | Same | Same | Off until evaluated | AI Administrator | None extra | GA; verified 2026-12-11 | [S-486], [S-573] |
| Copilot in Bing, Edge, and Windows | User access | Copilot > Settings > User access > Copilot in Bing, Edge, and Windows (information only) | Tenant | Information only; configured outside this page | Fixed | Fixed | Fixed | Fixed | Fixed by Microsoft | None: nothing to set | None | GA; verified 2026-12-11 | [S-486] |
| Copilot in Edge | User access | Settings > Microsoft Edge > Configuration policies; Edge and Copilot key baseline (#34; value deferred there) | Users and groups, per #34 | See #34 | Linked | Linked | Linked | Linked | Linked elsewhere | Per #34 | Per #34 | GA; verified 2026-12-11 | [S-486] |
| Copilot pay-as-you-go billing | User access | Billing & usage > Pay-as-you-go services; pay-as-you-go baseline (#36; value deferred there) | Users and groups, per billing policy | Off | Linked | Linked | Linked | Linked | Linked elsewhere | AI Administrator or Billing Administrator | Azure subscription for billing | GA; verified 2026-12-11 | [S-066], [S-486] |
| Access to usage-based billing experiences | User access | Usage-based billing baseline (#27; value deferred there) | Users, groups, or tenant, per spending policy | See #27 | Linked | Linked | Linked | Linked | Linked elsewhere | Per #27 | Copilot Credits | Not shown on the Learn page, 2026-12-11 | [S-063] |

### Copilot settings register: rationale

| Setting | Why | Trade-off | Deviate when | Approver | Verify | Roll back |
|---|---|---|---|---|---|---|
| Copilot Frontier | Preview features get a [section 11 evaluation](../11-continuous-evaluation/adoption-decisions.md) in the [section 07 Frontier subset](../07-adoption-change/champions-and-community.md) before broad exposure | Slower access for enthusiasts outside the subset | Widen only through a section 11 adoption decision, never tenant-wide; regulated business units stay out while Frontier lacks ISO 27001, 27002, 27018, and HIPAA BAA coverage | AI council | The entry shows *Specific users and groups* with only `<frontier-subset>`; after 3 hours, a member sees a Frontier feature and a non-member doesn't | Remove the group or turn Frontier off; the change applies within 3 hours |
| Microsoft Copilot self-service purchases | Licenses follow the [section 03 entitlement and wave plan](../03-licensing-and-cost/entitlements-and-license-planning.md), and self-bought licenses bypass the cost owner and showback | Blocks individual initiative | *Allow trials only* during a funded discovery phase, after consulting the cost owner | platform owner | The entry shows *Do not allow*; Foundation records which role the tenant accepts on it | Set *Do not allow* again; licenses bought meanwhile go through the [license lifecycle](../03-licensing-and-cost/license-lifecycle.md) |
| Pin Microsoft Copilot Chat | Microsoft pins Copilot Chat in the Microsoft 365 apps for every tenant | Not applicable | Not applicable: Microsoft enforces it | none | Copilot Chat is pinned in the Microsoft 365 apps | Not applicable: it can't be unpinned |
| Pin the Microsoft Copilot app to the Windows taskbar | Copilot Chat is everyone's default entitlement, and being easy to find drives adoption | Users see the pin before training | Hold until the [section 07 launch communication](../07-adoption-change/communication-templates.md) goes out | platform owner | A test Intune-managed Windows 11 device with the app installed shows the pin within 8 hours | Set *Do not pin*, then check a test device |
| Microsoft Copilot in admin centers | An agent acting in admin centers needs evaluation like any new tool, so the North Star deliberately changes Microsoft's default (on for all admins) | Admins wait for the productivity gain | None before the section 11 evaluation; scoping the agent in Agents > Registry belongs to the Agent 365 settings baseline (#24) | AI council | The entry shows Off, and a test admin can't open Copilot in the admin center | Turn it back on; the agent still asks for confirmation before every write |
| Copilot in Bing, Edge, and Windows | The entry only points to where those experiences are configured | Not applicable | Not applicable: Microsoft enforces it | none | The entry is still information only | Not applicable: nothing to change |
| Copilot in Edge | One home per topic: the Edge and Copilot key baseline (#34) owns the value | Not applicable | Decided at the linked home | none | As #34 states | As #34 states |
| Copilot pay-as-you-go billing | One home per topic: the pay-as-you-go baseline (#36) owns the value | Not applicable | Decided at the linked home | none | As #36 states | As #36 states |
| Access to usage-based billing experiences | One home per topic: the usage-based billing baseline (#27) owns the value | Not applicable | Decided at the linked home | none | As #27 states; re-check whether the entry appears on Learn | As #27 states |

## Recommendations

## Diagrams

## Security, governance, and measurement implications

## Known limitations and status

## Deferred detail

## Related sections

## References
