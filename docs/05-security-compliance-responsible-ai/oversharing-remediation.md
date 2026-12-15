---
title: Oversharing remediation
section: 05-security-compliance-responsible-ai
status: foundation
audience: [security and compliance reviewer, business-unit governance lead, platform owner, operations and support]
last-reviewed: 2026-12-14
diagram-style: reference
---

# Oversharing remediation

## Summary

Microsoft 365 Copilot and Copilot Cowork can surface files users already have permission to read. Before each wave, combine Microsoft Purview Data Security Posture Management (DSPM) assessments with SharePoint reports, correct unintended access and record a closure decision.

## Purpose and audience

The security and compliance reviewer decides whether a wave can start. Business-unit governance leads coordinate site owners. The platform owner applies approved controls.

## Key considerations

### Oversharing wave process

Use the [SharePoint control register](./sharepoint-oversharing-controls.md#control-register) for settings and licenses. Follow the [site remediation runbook](./sharepoint-oversharing-controls.md#site-remediation-runbook) for each finding, including the separate OneDrive link procedure.

| Step | Activity | Capability | Owner | Output |
|---|---|---|---|---|
| 1. Scope | List wave sites, users and [connector sources](../06-extensibility/connector-configuration-guide.md#pre-rollout-checks) | Wave plan | business-unit governance lead | Scope list |
| 2. Assess | Weekly top 100 sites by usage, first results after about 4 days. For other sites allow at least 48 hours and export custom results before 30-day expiry. | Purview DSPM [S-106], [S-112] | security and compliance reviewer | Candidate findings |
| 3. Report | Compare permissions, sharing links and "Everyone except external users" grants with file labels | SharePoint Advanced Management [S-092] | operations and support | Evidence for rating |
| 4. Review | Start [owner reviews](./sharepoint-oversharing-controls.md#sharepoint-owner-review) at least 20 business days before the decision | SharePoint Advanced Management [S-092] | site owners | Review done |
| 5. Fix | Permissions, labels, inactive sites, site ownership | Site settings, labels, SharePoint Advanced Management policies | site owners | Findings fixed |
| 6. Temporary control | Verify Restricted Content Discovery (RCD) or stopgap Restricted Access Control (RAC) under an [exception](../04-governance-operating-model/approvals-and-exceptions.md) | SharePoint Advanced Management [S-092] | platform owner | Expiry and test results |
| 7. Record | Apply the closure criterion | Wave decision record | security and compliance reviewer | Closed or blocked |

The reviewer [rates each grant](./sharepoint-oversharing-controls.md#rate-the-grant). Only unintended access to a file labeled Confidential or higher puts a site in remediation scope on report evidence. A missing label report doesn't prove a file is unlabeled.

### Oversharing licensing and status

- SharePoint Advanced Management features for Copilot are included once at least one Microsoft Copilot license is assigned; restricted site creation by apps needs the Plan 1 add-on [S-092].
- DSPM data risk assessments are E5 [S-102]. E3 fallback: data access governance reports and site access review [S-092]. Plan choices: [Licensing and cost](../03-licensing-and-cost/index.md).
- Custom data risk assessments are not labeled preview (verified 2026-12-14) [S-106].

### Oversharing ownership

The security and compliance reviewer is accountable and site owners are responsible, as set in [Data governance oversight](../04-governance-operating-model/data-governance-oversight.md).

### Wave closure criterion

A wave is closed when all of the following hold:

- [Evidence is current](./sharepoint-oversharing-controls.md#evidence-window), and no unresolved lapse remains.
- Every high finding has a verified fix or an effective temporary control under an active AI council exception of at most 90 days.
- Medium and low findings, including medium evidence gaps, have owners and due dates.
- Site owners have completed their access reviews.

If any condition fails, the wave is blocked.

### Worked wave example (sample data only)

29 April 2026: 10 sites, 4 findings, 9 completed reviews.

| Finding | Risk | State | Finding covered? |
|---|---|---|---|
| Finance: Confidential file exposed to Everyone except external users | High | Grant removed and fix verified | Yes |
| HR archive: Highly Confidential file exposed by an organization-wide link | High | [Stopgap RAC verified](./sharepoint-oversharing-controls.md#escalation-example-hr-archive); governance lead owns EX-003, expiring 22 June | Yes |
| Project: Confidential file shared with an unintended named group | Medium | Owner and due date set | Yes |
| Team: Anyone link to a confirmed unlabeled file | Low | Due date set, no owner | No |

Decision: **blocked**. HR's review is pending despite effective protection. Complete it, assign the low finding and recheck the closure criterion.

### Oversharing reference blueprint

Use Microsoft's "Secure & Governed Data Foundation for Microsoft Copilot" (remediate oversharing, set up guardrails, meet regulations) for detailed steps [S-096].

## Recommendations

1. Collect assessments before owner reviews start. Refresh evidence for the decision.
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

**Description**: After scoping and assessment, owners remediate findings. A verified temporary control under active approval can cover a high finding, but it cannot complete an owner review. If any closure check fails, the wave returns to remediation.

**Sources**: Facts only: [S-092], [S-106].

### D-05-12 – Oversharing remediation with Microsoft Purview and SharePoint Advanced Management

**Tier**: product-specific

![Diagram of oversharing remediation: Microsoft Purview DSPM data risk assessment and SharePoint Advanced Management data access governance reports go to the security and compliance reviewer; site access review goes to site owners, who fix sites or trigger restricted content discovery; the temporary control is recorded in the exception register, and the reviewer records the wave decision.](./diagrams/oversharing-remediation.drawio.svg)

**Steps**:

1. Assess: the DSPM data risk assessment gives findings to the security and compliance reviewer.
2. Report: data access governance reports show overshared sites.
3. Site owner review: site access review is delegated to the site owners.
4. Fix or temporary control: owners fix grants. This discovery-only example shows the platform owner applying approved RCD, as in [W1-B](./sharepoint-oversharing-controls.md#worked-wave-synthetic).
5. Record exception: each temporary control is recorded in the exception register with an expiry; the dashed line shows the reviewer reading it.
6. Close wave: the reviewer applies the closure criterion and records the wave decision.

**Legend**: Boundary boxes show products, site owners, and governance records; numbered markers match the Steps list; the dashed line is an unnumbered supporting flow. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows who acts on each oversharing finding and where the wave decision is recorded.

**Description**: The DSPM data risk assessment and the data access governance reports go to the security and compliance reviewer. Site access review is delegated to site owners, who fix their sites or, where needed, have restricted content discovery applied. Each temporary control is recorded in the exception register, and the reviewer records the wave decision after applying the closure criterion.

**Sources**: [S-002], [S-092], [S-106], [S-559].

## Security, governance, and measurement implications

Sites remediated per the closure criterion feed SEC-L in [Measurement](../09-measurement-kpis/kpi-catalog.md). The pilot wave decision is part of the controlled pilot exit in [Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md).

## Known limitations and status

- The weekly default isn't a tenant-wide inventory [S-106].
- RCD doesn't fix permissions. The feature article includes recently accessed files [S-658], unlike the license summary [S-092]. [Verify discovery](./sharepoint-oversharing-controls.md#choose-and-test-a-restriction) in organization-wide search and Copilot before counting coverage.

## Deferred detail

The [site remediation runbook](./sharepoint-oversharing-controls.md#site-remediation-runbook) is now published.

- Deferred: actual site identifiers, approved groups and wave evidence (deepen in the organization-specific annex)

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
- [S-658] Restrict discovery of SharePoint sites and content: https://learn.microsoft.com/en-us/sharepoint/restricted-content-discovery
