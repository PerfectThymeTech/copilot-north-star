---
title: Oversharing remediation
section: 05-security-compliance-responsible-ai
status: foundation
audience: [security and compliance reviewer, business-unit governance lead, platform owner, operations and support]
last-reviewed: 2026-11-18
diagram-style: reference
---

# Oversharing remediation

## Summary

Microsoft 365 Copilot and Copilot Cowork return content a user can already reach, so every rollout wave starts with an oversharing check of the sites in scope. This page gives the wave process: scope, assess with Microsoft Purview Data Security Posture Management (DSPM) and SharePoint Advanced Management reports, site owner review, permanent fixes, temporary controls recorded as exceptions, and a recorded decision. A wave closes only when the closure criterion is met; a worked example shows how to apply it. The security and compliance reviewer is accountable and site owners remediate, as in section 04.

## Purpose and audience

The security and compliance reviewer decides whether a wave can start; business-unit governance leads coordinate site owners; the platform owner applies tenant-level controls.

## Key considerations

### Oversharing wave process

| Step | Activity | Capability | Owner | Output |
|---|---|---|---|---|
| 1. Scope | List wave sites, users and [connector sources](../06-extensibility/connector-configuration-guide.md#pre-rollout-checks) | Wave plan | business-unit governance lead | Scope list |
| 2. Assess | Default assessment: weekly, top 100 sites by usage, first results after about 4 days; custom assessment of wave sites: about 48 hours, expires after 30 days | Purview DSPM [S-106], [S-112] | security and compliance reviewer | Findings rated high, medium, low |
| 3. Report | Data access governance reports, "Everyone except external users" insights | SharePoint Advanced Management [S-092] | operations and support | Overshared sites |
| 4. Review | Site access review by owners of overshared sites | SharePoint Advanced Management [S-092] | site owners | Review done |
| 5. Fix | Permissions, labels, inactive sites, site ownership | Site settings, labels, SharePoint Advanced Management policies | site owners | Findings fixed |
| 6. Temporary control | Restricted content discovery or restricted access control, as an [exception](../04-governance-operating-model/approvals-and-exceptions.md) of at most 90 days | SharePoint Advanced Management [S-092] | platform owner | Exception with expiry |
| 7. Record | Apply the closure criterion | Wave decision record | security and compliance reviewer | Closed or blocked |

The reviewer rates findings; labeled confidential content reachable by everyone except external users is high (North Star default, adjustable).

### Oversharing licensing and status

- SharePoint Advanced Management features for Copilot are included once at least one Microsoft Copilot license is assigned; restricted site creation by apps needs the Plan 1 add-on [S-092].
- DSPM data risk assessments are E5 [S-102]. E3 fallback: data access governance reports and site access review [S-092]. Plan choices: [Licensing and cost](../03-licensing-and-cost/index.md).
- Custom data risk assessments are not labeled preview (verified 2026-11-18) [S-106].

### Oversharing ownership

The security and compliance reviewer is accountable and site owners are responsible, as set in [Data governance oversight](../04-governance-operating-model/data-governance-oversight.md).

### Wave closure criterion

A wave is closed (North Star default, adjustable) when:

- all high-risk oversharing findings for in-scope sites are fixed or covered by a temporary control recorded as an exception of at most 90 days;
- medium and low findings have an owner and a due date;
- site owners have completed their access review.

If any condition fails, the wave is blocked.

### Worked wave example (sample data only)

Sample wave: 10 sites, 4 findings, 9 of 10 site access reviews done.

| Finding | Risk | State | Met? |
|---|---|---|---|
| Finance site: confidential files open to everyone except external users | High | Permissions removed | Yes |
| HR archive: no owner, broad access | High | Restricted content discovery; exception for 60 days | Yes |
| Project site: link shared with a large group | Medium | Owner and due date set | Yes |
| Inactive team site | Low | No owner | No |

Decision: **blocked**. The low finding has no owner and one site access review is open; the wave closes once both are done.

### Oversharing reference blueprint

Use Microsoft's "Secure & Governed Data Foundation for Microsoft Copilot" (remediate oversharing, set up guardrails, meet regulations) for detailed steps [S-096].

## Recommendations

1. Run a custom assessment on wave sites at least 48 hours before the decision; never reuse expired results.
2. Delegate site access reviews to owners of every overshared site in scope.
3. Prefer permanent fixes; use temporary controls only with an exception of at most 90 days.
4. Apply the closure criterion literally and record the decision before the wave starts.
5. Reassess after each wave to confirm fixes and expiring exceptions.

## Diagrams

### D-05-11 – Oversharing wave states

**Tier**: generic

```mermaid
flowchart LR
    S["Scoped"] --> A["Assessed"]
    A --> R["Remediating"]
    R --> C{"Closure criterion met?"}
    R -- "temporary control" --> E["Exception, at most 90 days"]
    E --> C
    C -- "Yes" --> CL["Closed: wave starts"]
    C -- "No" --> BL["Blocked"]
    BL --> R
```

**Legend**: Rectangles are wave states, the diamond is the closure decision; the loop from Blocked returns to remediation.

**Caption**: Supports deciding whether a wave can start or stays blocked.

**Description**: A wave is scoped, assessed, and then remediated. Findings that cannot be fixed in time get a temporary control recorded as an exception of at most 90 days. The closure criterion is applied: if met, the wave closes and starts; if not, it is blocked and returns to remediation.

**Sources**: Facts only: [S-092], [S-106].

### D-05-12 – Oversharing remediation with Microsoft Purview and SharePoint Advanced Management

**Tier**: product-specific

![Diagram of oversharing remediation: Microsoft Purview DSPM data risk assessment and SharePoint Advanced Management data access governance reports go to the security and compliance reviewer; site access review goes to site owners, who fix sites or trigger restricted content discovery; the temporary control is recorded in the exception register, and the reviewer records the wave decision.](./diagrams/oversharing-remediation.drawio.svg)

**Steps**:

1. Assess: the DSPM data risk assessment gives findings to the security and compliance reviewer.
2. Report: data access governance reports show overshared sites.
3. Site owner review: site access review is delegated to the site owners.
4. Fix or temporary control: site owners fix their sites; findings that cannot be fixed in time get restricted content discovery.
5. Record exception: each temporary control is recorded in the exception register with an expiry; the dashed line shows the reviewer reading it.
6. Close wave: the reviewer applies the closure criterion and records the wave decision.

**Legend**: Boundary boxes show products, site owners, and governance records; numbered markers match the Steps list; the dashed line is an unnumbered supporting flow. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows who acts on each oversharing finding and where the wave decision is recorded.

**Description**: The DSPM data risk assessment and the data access governance reports go to the security and compliance reviewer. Site access review is delegated to site owners, who fix their sites or, where needed, have restricted content discovery applied. Each temporary control is recorded in the exception register, and the reviewer records the wave decision after applying the closure criterion.

**Sources**: [S-002], [S-092], [S-106], [S-559].

## Security, governance, and measurement implications

Sites remediated per the closure criterion feed SEC-L in [Measurement](../09-measurement-kpis/kpi-catalog.md). The pilot wave decision is part of the controlled pilot exit in [Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md).

## Known limitations and status

- The default assessment covers only the top 100 sites by usage; assess other wave sites with a custom assessment (verified 2026-11-18) [S-106].
- Restricted content discovery keeps sites out of Copilot results unless a user recently interacted with them; it is not a permission fix [S-092].

## Deferred detail

- Deferred: tenant-specific site remediation runbook for SharePoint administrators (deepen in 12-appendix)

## Related sections

- [Security, compliance, and responsible AI overview](./index.md)
- [Data protection](./data-protection.md)
- [Data governance oversight](../04-governance-operating-model/data-governance-oversight.md)
- [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)
- [Exception template](../12-appendix/exception-template.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-092] SharePoint Advanced Management features in Microsoft Copilot licenses: https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license
- [S-096] Secure & Governed Data Foundation for Microsoft Copilot - Foundational Deployment Guidance: https://learn.microsoft.com/en-us/copilot/plan/secure-govern-copilot-foundational-deployment-guidance
- [S-102] Copilot controls security and governance: https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-controls/copilot-controls-security-governance
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-112] Learn about Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
