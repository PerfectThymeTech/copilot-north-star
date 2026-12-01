---
title: Data governance oversight
section: 04-governance-operating-model
status: foundation
audience: [security and compliance reviewer, platform owner, business-unit governance lead, operations and support, AI council]
last-reviewed: 2026-11-18
diagram-style: reference
---

# Data governance oversight

## Summary

Microsoft 365 Copilot and Copilot Cowork surface content users can already reach, so oversharing decides the risk of every rollout wave. The security and compliance reviewer is accountable for remediation decisions, site owners remediate, and the decision is recorded before the wave enters the controlled pilot. Forums review Microsoft Purview, SharePoint Advanced Management, and Entra access review evidence on a fixed cadence. Cowork Purview gaps each have a compensating control.

## Purpose and audience

The security and compliance reviewer and business-unit governance leads decide on data risk; operations and support produce evidence.

## Key considerations

### Oversharing remediation decisions per wave

Microsoft's deployment guidance is organized around remediating oversharing, setting up guardrails, and meeting regulations [S-096].

- **Accountable**: security and compliance reviewer.
- **Responsible**: SharePoint site owners for their sites, through site access review [S-092]; the platform owner for tenant-level controls.
- **Timing**: before the wave enters the controlled pilot; open high-risk findings block the wave or need an [exception](./approvals-and-exceptions.md); see the closure criterion in [Oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md).
- **Record**: wave decision record with the sites reviewed, the findings, remediation owners, and deadlines.
- Restricted content discovery is a temporary control [S-092]; record each use as an exception of at most 90 days (North Star default, adjustable).

### Data governance evidence and forums

| Evidence | Producing capability | Forum | Cadence |
|---|---|---|---|
| Oversharing assessment of the top 100 SharePoint sites; custom assessments (verified 2026-11-18) | Purview DSPM [S-106] | business-unit governance review | Runs weekly; reviewed monthly and before each wave |
| Copilot and Cowork interactions and audit events | Activity explorer and Audit [S-100], [S-103] | operations review; trends to quarterly governance review | Weekly in pilots, monthly in production |
| Risky AI usage; prompt and response policy matches | Insider Risk Management, Communication Compliance [S-044], [S-100] | quarterly governance review (trends only) | Quarterly; cases stay with investigators |
| Data access governance reports; site access review results | SharePoint Advanced Management [S-092] | business-unit governance review | Monthly and before each wave |
| Restricted content discovery list | SharePoint Advanced Management [S-092] | quarterly governance review | Quarterly; each entry has an expiry |
| Inactive site and site ownership policy results | SharePoint Advanced Management [S-092] | business-unit governance review | Monthly |
| Access review results for licensing and policy groups | Microsoft Entra access reviews [S-202] | quarterly governance review | Quarterly |

Forum cadences are North Star defaults, adjustable; forum membership is on [Decision rights and forums](./decision-rights-and-forums.md).

### Data governance licensing notes

- SharePoint Advanced Management features that support Copilot are included once at least one Microsoft Copilot license is assigned; restricted site creation by apps still needs the Plan 1 add-on [S-092], [S-096].
- Microsoft Entra access reviews need Microsoft Entra ID Governance or Microsoft Entra Suite [S-202]. Reviewing Copilot licensing and spending-policy groups is a North Star practice; Microsoft does not document that link (verified 2026-11-16).
- Purview extensions for agents, such as AI observability and Insider Risk Management for agents, need Microsoft Agent 365 or Microsoft 365 E7 [S-081]. Plan choices: [Licensing and cost](../03-licensing-and-cost/index.md).

### Cowork data governance gaps

Status verified 2026-11-16 [S-100]:

| Gap | Status | Compensating control |
|---|---|---|
| Data classification | Not supported | Rely on sensitivity labels and DLP, which are supported; check label coverage of wave sites |
| Compliance Manager | Not supported | Manual control mapping for Cowork at the quarterly governance review |
| Apps and agents dashboard, AI observability | Not shown; visible in activity explorer (AI activities) | Operations review samples Cowork activity in activity explorer and Audit |
| Labels with user-defined permissions; files over 50 MB | Not supported yet | Keep such content out of Cowork wave scope unless the security and compliance reviewer grants an exception |

## Recommendations

1. Make the security and compliance reviewer accountable for oversharing remediation, and record a decision before each wave enters the controlled pilot.
2. Delegate site access reviews to site owners and track completion in the business-unit governance review.
3. Treat restricted content discovery as a time-boxed exception, not a permanent control.
4. Give each forum a fixed evidence list from the table above.
5. Apply the Cowork compensating controls until Microsoft closes each gap, and revalidate the gaps quarterly.

## Diagrams

### D-04-13 – Evidence to decision loop

**Tier**: generic

```mermaid
flowchart LR
    E["Evidence produced"] --> F["Forum review"]
    F --> D{"Remediation needed?"}
    D -- "No" --> W["Wave proceeds"]
    D -- "Yes" --> R["Decision recorded: owner, deadline"]
    R --> S["Site owners remediate"]
    S --> E
    R -- "temporary control" --> T["Exception with expiry"]
    T --> E
```

**Legend**: Rectangles are steps, the diamond is the forum decision, arrows show flow; the loops back to evidence show verification in the next report.

**Caption**: Supports deciding whether a wave proceeds or oversharing is remediated first.

**Description**: Evidence is produced and reviewed by a forum. If no remediation is needed, the wave proceeds. Otherwise a decision with owner and deadline is recorded; site owners remediate, or a temporary control is approved as an exception with an expiry. Both paths return to evidence, so the next report verifies the result.

**Sources**: Facts only: [S-092], [S-106].

### D-04-14 – Data governance evidence in Microsoft products

**Tier**: product-specific

![Diagram of data governance evidence: Microsoft Purview DSPM and SharePoint Advanced Management data access governance reports feed the business-unit governance review; Audit and Insider Risk Management trends and Microsoft Entra ID Governance access reviews feed the quarterly governance review; decisions are recorded with the security and compliance reviewer accountable, and site owners remediate through site access review.](./diagrams/data-governance.drawio.svg)

**Steps**:

1. Microsoft Purview DSPM produces the oversharing assessment for the business-unit governance review.
2. SharePoint Advanced Management data access governance reports go to the same review.
3. Audit and activity explorer evidence goes to the quarterly governance review; the dashed line adds Insider Risk Management trends.
4. Microsoft Entra ID Governance access review results go to the quarterly governance review.
5. The forum's decision is recorded, with the security and compliance reviewer accountable; the dashed line shows quarterly decisions recorded the same way.
6. Remediation is assigned to site owners through site access review.
7. Site owners remediate, and the result appears in the next data access governance report.

**Legend**: Boundary boxes show products and the forum scope; numbered markers match the Steps list; dashed lines are unnumbered parallel flows. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows which evidence each forum reviews and who acts on the decision.

**Description**: Purview DSPM and SharePoint Advanced Management reports feed the business-unit governance review. Audit, Insider Risk Management, and Entra ID Governance access reviews feed the quarterly governance review. Decisions are recorded with the security and compliance reviewer accountable, site owners remediate through site access review, and the next report verifies the result.

**Sources**: [S-002], [S-005], [S-092], [S-100], [S-103], [S-106], [S-202].

## Security, governance, and measurement implications

Configuration of DSPM, labels, DLP, insider risk, and SharePoint controls belongs in [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md). Decision times and remediation completion feed [Monitoring and improvement](./monitoring-and-improvement.md).

## Known limitations and status

- Custom DSPM data risk assessments are not labeled preview on Microsoft Learn (verified 2026-11-18); results expire after 30 days [S-106].
- Cowork lists fewer one-click DSPM policies than Microsoft 365 Copilot (verified 2026-11-16) [S-044], [S-100].
- Access reviews for Copilot licensing or spending-policy groups: not documented by Microsoft (verified 2026-11-16).

## Deferred detail

- Control configuration: [Data protection](../05-security-compliance-responsible-ai/data-protection.md)
- Deferred: tenant-specific label taxonomy and DLP policy catalog (deepen in 12-appendix)
- Wave remediation process for site owners: [Oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md)

## Related sections

- [Governance operating model overview](./index.md)
- [Decision rights and forums](./decision-rights-and-forums.md)
- [Approvals and exceptions](./approvals-and-exceptions.md)
- [Agent and extension lifecycle](./agent-and-extension-lifecycle.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-044] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot & Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/purview/ai-m365-copilot
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-092] SharePoint Advanced Management features in Microsoft Copilot licenses: https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license
- [S-096] Secure & Governed Data Foundation for Microsoft Copilot - Foundational Deployment Guidance: https://learn.microsoft.com/en-us/copilot/plan/secure-govern-copilot-foundational-deployment-guidance
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
