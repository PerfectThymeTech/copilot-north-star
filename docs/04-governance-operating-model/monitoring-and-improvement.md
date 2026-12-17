---
title: Monitoring and improvement
section: 04-governance-operating-model
status: foundation
audience: [program lead, AI council, platform owner, security and compliance reviewer, operations and support, business-unit governance lead]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: The review calendar, KPI production steps, and stage gate evidence steps must sit together so the program lead can assemble one complete governance evidence pack from a single page.
---

# Monitoring and improvement

## Summary

Governance for Microsoft 365 Copilot and Copilot Cowork stays effective only if it is checked on a schedule and corrected from evidence. Run seven recurring reviews, from the monthly registry review to revalidation of fast-changing features through Message center. Each review produces the evidence behind the governance KPIs GOV-L and GOV-O and the "Governance evidence" clause at each maturity stage gate; definitions and gate criteria stay in the measurement and roadmap sections. Findings go to the owner of the affected policy layer, and the AI council decides changes to enterprise AI policy and risk tiers. Without advanced Microsoft Agent 365 licensing, reconcile monthly registry snapshots with dated ownership records manually.

## Purpose and audience

Which governance reviews to run, who owns them, and how to produce KPI and stage gate evidence.

## Key considerations

### Governance reviews

Cadences are North Star defaults, adjustable.

| Review | Cadence | Owner | Evidence | Capability |
|---|---|---|---|---|
| Registry and ownerless agents | Monthly | Platform owner | Ownerless and unmanaged counts; actions taken | Agent registry [S-082]; agent rules [S-087] |
| Recertification by tier | Quarterly review of assets due (12, 6, 3 months) | Platform owner | Owner attestation, usage, tier recheck | Agent registry [S-082]; agent actions [S-086] |
| Access reviews | Quarterly | Security and compliance reviewer | Decisions on groups that grant Copilot or Cowork access | Microsoft Entra access reviews [S-202] |
| Operations review | Weekly in pilots and wave support periods, monthly otherwise | Operations and support | Incidents, blocked agents, audit events | Microsoft Purview Audit [S-103] |
| Exception review | At each review date and expiry | Security and compliance reviewer | Register status: active, lapsed, closed | Exception register |
| Incident and audit findings | Quarterly, ad hoc for High | AI council | Findings and proposed policy changes | Purview Audit [S-103]; DSPM [S-106] |
| Feature revalidation | Before each design authority (every 2 weeks); full checklist quarterly | Platform owner; program lead for the quarterly run | Relevant changes from the weekly section 11 review; "Before each review" checklist items; quarterly checklist results | Message center [S-222]; [Process and currency](../11-continuous-evaluation/process-and-currency.md) |

### Producing governance KPI measures

Definitions and thresholds: [KPI catalog](../09-measurement-kpis/kpi-catalog.md), [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md), and [Reviews and actions](../09-measurement-kpis/reviews-and-actions.md).

| Measure | KPI | How to produce |
|---|---|---|
| Assets with owner and current review | GOV-L | Registry owners [S-082] joined with recertification records |
| Ownerless agents resolved within 30 days | GOV-L | Match the registry entry [S-082] to the actual ownership loss date and the permanent owner's dated acceptance in the catalog. Count only acceptance within 30 calendar days of loss. Record temporary cover, blocking and deletion separately [S-086]; none resolves ownership. |
| Recertifications on time | GOV-L | Recertification date against due date |
| Orphaned assets | GOV-O | Ownerless plus unmanaged counts at quarter end [S-082] |
| Overdue exceptions | GOV-O | Exception register entries past review date or expiry |
| Approval decisions within target time | GOV-O | Approval records: complete intake to decision, against 5, 10, and 20 business days |

The registry covers agents; plugins and skills come from approval records. Basic blocking is included with Microsoft 365. Conditions-based rules, such as blocking unused ownerless agents, require Microsoft Agent 365 or Microsoft 365 E7 [S-081], [S-087].

### Producing stage gate evidence

Gate criteria, including each "Governance evidence" clause: [Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md).

| Stage | How to produce the governance evidence | Producer |
|---|---|---|
| Foundation | AI council minutes approving the charter, bodies, policy catalog, and risk tiers | Program lead |
| Controlled pilot | Approval records against decision times; DSPM oversharing assessment [S-106] and site access reviews [S-092] for pilot sites, with remediation closed | Platform owner |
| Production | Registry snapshot with an owner for every production agent [S-082]; exception register without overdue entries | Platform owner |
| Scale | Business-unit governance review minutes per unit; recertification records against due dates | Program lead |
| Agentic enterprise | Quarterly recertification records for every High-tier agent | AI council |

### Incident and audit feedback into policy

1. Operations and support triage the incident or audit finding in the operations review.
2. The security and compliance reviewer decides whether a policy or control failed.
3. The owner of the affected policy layer proposes a change ([Policy framework](./policy-framework.md)).
4. The AI council decides enterprise AI policy and risk tier changes; the platform owner decides platform policy changes.
5. The platform owner updates the policy catalog and controls, and the next review checks the effect.

### Revalidating governance features

Message center tracks upcoming changes, feature updates, and required actions [S-222]. The platform owner screens posts for Microsoft 365 Copilot, Copilot Cowork, Microsoft Agent 365, Microsoft Purview, and SharePoint Advanced Management, runs the matching [revalidation checklist](../12-appendix/revalidation-checklist.md) item, updates affected pages, status labels, and dates, and records divergences in the decision log. Preview features are never the only control for a High-tier asset.

## Recommendations

1. Schedule the seven reviews, each with a named owner, and keep their records for stage gates.
2. At ownership loss, schedule the [day-30 follow-up](./agent-365-settings.md#agent-365-ownerless-agents). Monthly discovery never restarts the clock. Investigate late discoveries and act immediately if overdue. On day 30, manually block unresolved agents not already blocked, even if in use. If still unresolved 30 days after the actual block, delete with platform owner approval.
3. Capture intake, decision, and expiry dates for every approval and exception.
4. Assemble the governance evidence pack before each stage gate.
5. Route every incident or audit finding to the owner of the affected policy layer.
6. Screen Message center weekly through section 11 [change intake](../11-continuous-evaluation/change-intake.md) and bring the relevant changes to each design authority.

## Diagrams

### D-04-17 – Governance improvement cycle

**Tier**: generic

```mermaid
flowchart LR
    S["Signals: inventory, access, audit, incidents, product changes"] --> R["Periodic reviews"]
    R --> D{"Change needed?"}
    D -- "No" --> K["Record evidence"]
    K --> G["KPI and stage gate evidence"]
    D -- "Yes" --> F["Forum decision"]
    F --> P["Policy and control update"]
    P --> C["Controls applied"]
    C --> S
```

**Legend**: Rectangles are steps, the diamond is a decision, and the loop back to signals is continuous improvement.

**Caption**: Supports deciding whether a review finding needs a policy change or only recorded evidence.

**Description**: Signals from inventory, access, audit, incidents, and product changes feed periodic reviews. If no change is needed, the review records evidence that feeds KPIs and stage gates. If a change is needed, the owning forum decides, the policy and controls are updated, and the applied controls produce new signals.

**Sources**: Facts only: [S-082], [S-222].

### D-04-18 – Governance monitoring with Microsoft products

**Tier**: product-specific

![Diagram of governance monitoring: Message center and the agent registry in the Microsoft 365 admin center, access reviews in Microsoft Entra ID Governance, and Audit in Microsoft Purview send signals to the quarterly governance review, which escalates decisions to the AI council, which updates the policy catalog.](./diagrams/governance-monitoring.drawio.svg)

**Steps**:

1. Message center reports upcoming changes to governance features.
2. The agent registry reports ownerless and unmanaged agents and recertification status.
3. Access reviews report decisions on groups that grant Copilot or Cowork access.
4. Purview Audit provides activity evidence for incidents and audit findings.
5. The quarterly governance review escalates policy decisions to the AI council.
6. The AI council decision updates the policy catalog.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows which Microsoft capability produces each governance signal and where decisions on it are made.

**Description**: In the Microsoft 365 admin center, Message center and the agent registry send change notices and ownership signals to the quarterly governance review. Access reviews in Microsoft Entra ID Governance and Audit in Microsoft Purview add access decisions and activity evidence. The review escalates policy decisions to the AI council, which updates the policy catalog.

**Sources**: [S-002], [S-003], [S-073], [S-082], [S-103], [S-202], [S-222], [S-559].

## Security, governance, and measurement implications

KPI definitions live in the [KPI catalog](../09-measurement-kpis/kpi-catalog.md) and gate criteria in [Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md). Audit and DSPM configuration: [Security](../05-security-compliance-responsible-ai/index.md).

## Known limitations and status

- Registry risk signals and the registry Graph API need Agent 365 or Microsoft 365 E7 [S-082], [S-081] (verified 2026-11-16); without them, snapshot the registry cards monthly.
- Access reviews need Microsoft Entra ID Governance or the Entra Suite [S-202]. Reviewing Copilot or spending policy groups with them is a North Star practice, not documented by Microsoft (verified 2026-11-16).
- Cowork interactions do not appear in the Purview **Apps and agents** dashboard or the **AI observability** page [S-100] (limited, verified 2026-11-16); use Audit and activity explorer.

## Deferred detail

- Deferred: governance review agendas and evidence pack templates (deepen in 04-governance-operating-model)
- Deferred: governance operations runbooks (deepen in 04-governance-operating-model)

## Related sections

- [Governance operating model overview](./index.md)
- [Approvals and exceptions](./approvals-and-exceptions.md)
- [Decision rights and forums](./decision-rights-and-forums.md)
- [Agent and extension lifecycle](./agent-and-extension-lifecycle.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 – Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-092] SharePoint Advanced Management features in Microsoft Copilot licenses: https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
