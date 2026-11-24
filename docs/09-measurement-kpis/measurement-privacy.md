---
title: Measurement privacy
section: 09-measurement-kpis
status: foundation
audience: [security and compliance reviewer, program lead, platform owner, business owner]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The rules table, Microsoft's privacy controls with their conflicts and gaps, the team-of-12 case, and the edge cases must sit together so a reviewer can decide a study's reporting level, notice, access, retention, and consultation from one page.
---

# Measurement privacy

## Summary

Measurement that feels like surveillance damages trust and adoption. The section 07 reporting privacy default applies to every KPI report; this page adds the rules section 07 doesn't cover, for value studies, surveys, time studies, cost, security, and the consolidated measurement data store. It is the home of two North Star rules with no exceptions (no individual evaluation or ranking; per-user use only for the section 03 license review and section 05 investigations) and three North Star defaults: retention, transparency with voluntary participation, and the identification policy. It also lists Microsoft's privacy controls, a worked case for a team of 12, and edge cases.

## Purpose and audience

Security and compliance reviewers approve measurement data sets against these rules; program leads apply them to the KPI scorecard, value studies, and the quarterly summary; platform owners enforce them in the restricted load step and the store; business owners apply them to their value studies. Examples only; not legal advice. Copilot Studio is out of scope.

## Key considerations

### Measurement privacy: section 07 baseline

Every KPI report shared beyond its owner follows the [reporting privacy default](../07-adoption-change/measuring-adoption.md) in section 07 (DR-080). The rules below are stricter additions for all KPIs; [Reporting views](./reporting-views.md) applies both to each view's access level.

### Measurement privacy: rules

| Rule | Applies to | North Star default or link | Owner |
|---|---|---|---|
| No individual evaluation or ranking | All Copilot and Cowork data | **North Star rule (no exceptions)**: never used to evaluate or rank individual employees | security and compliance reviewer |
| Per-user use | Usage, cost, and audit data | **North Star rule (no exceptions)**: only the section 03 [license review](../03-licensing-and-cost/license-lifecycle.md) and section 05 [investigations](../05-security-compliance-responsible-ai/incident-response.md), under their own controls; aggregation in the restricted load step produces no per-user output | security and compliance reviewer |
| Survey and time-study data | Surveys, time and quality studies | Voluntary, announced in the measurement notice, reported at group level at or above the [section 07 minimum](../07-adoption-change/measuring-adoption.md); the section 05 [privacy assessment](../05-security-compliance-responsible-ai/compliance-and-privacy.md) decides the legal basis, including any consent requirement | program lead |
| Purpose and access | Every measurement data set | A named purpose per data set; least privilege; the store holds group-level data only; row-level extracts pass only through the [restricted load step](./measurement-data-foundation.md); quarterly [access review](../04-governance-operating-model/monitoring-and-improvement.md) for the store | platform owner |
| Retention | Aggregated history, raw responses | **North Star default, adjustable**: aggregated KPI history 3 years; raw survey and time-study responses deleted 90 days after the measurement window closes. Raw row-level extracts follow the [restricted load step deletion rule](./measurement-data-foundation.md) | program lead |
| Data protection | Landing area, store, views | [Measurement data protection](./measurement-data-foundation.md) table | platform owner |
| Transparency | All employees in scope | **North Star default, adjustable**: a measurement notice before collection starts (what is measured, why, who sees what, how long it is kept); voluntary participation in surveys and time studies; an organization-level results summary for all employees every quarter, through the section 07 channels ([Communication templates](../07-adoption-change/communication-templates.md), [Change management](../07-adoption-change/change-management.md)) | program lead |
| Works council and employee representatives | New data sets and value studies | Consultation where required ([Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md)); Microsoft names local works council approval for advanced analysis [S-155] | security and compliance reviewer |
| Identification policy | Viva Insights named outputs | **North Star default, adjustable**: not created unless the section 07 privacy assessment approves it, and never for evaluation [S-430] | security and compliance reviewer |

### Measurement privacy: Microsoft controls and statements

Verified 2026-11-23.

- **Admin center reports**: names are concealed by default; only a Global Administrator changes the setting, and showing identifiable data is audited [S-159].
- **Viva Insights**: the minimum group size of the Microsoft Copilot Dashboard defaults to 10 and must be at least 5 [S-154]; advanced analysis adds differential privacy and masking [S-155]. End-user opt-out doesn't apply to Copilot usage data, which stays available at row level [S-424], so the notice never promises that opt-out.
- **Identification**: only a Global Administrator or AI Administrator can create the policy; Copilot Dashboard and Agent Dashboard export identification is private preview (verified 2026-11-23) [S-430].
- **Viva Pulse** (qualifying licenses [S-432]; plans in [section 03](../03-licensing-and-cost/index.md)): results show only after the Pulse closes, and authors see no identifiers [S-434]; minimum recipients range from 3 to 25, with no default stated [S-433].
- **Evaluation**: cost management in the Microsoft 365 admin center evaluates the cost of agents, not the performance of individual users [S-065]; "not designed to enable employee evaluation" covers personal insights only [S-459]; Copilot itself is restricted from inferences or evaluations about an employee's performance, which limits AI output, not an admin's use of data [S-232]. A general Microsoft statement against evaluating employees with usage data is not documented by Microsoft (verified 2026-11-23); the North Star rule fills that gap.
- **Verification conflict**: communication compliance usernames are "pseudonymized by default" [S-226], but another page describes anonymization as an optional setting [S-451]; the security and compliance reviewer checks the setting before security results leave Microsoft Purview.

### Measurement privacy: worked case for a team of 12

Illustrative example: a business owner runs a [value study](./value-measurement.md) that collects time-savings data from a team of 12 people.

- **Reporting level**: one group result, never per person; 12 is above the default minimum group size of 10 ([section 07](../07-adoption-change/measuring-adoption.md)) and directional under the [sample rule](./value-measurement.md).
- **Notice and participation**: the measurement notice goes out before collection; participation is voluntary, and the section 05 privacy assessment records the legal basis.
- **Access**: only the named analysts running the study see raw responses; the business owner and the steering review see the group result.
- **Retention**: raw responses are deleted 90 days after the outcome window closes; the group result stays in the KPI history for 3 years.
- **Works council**: the security and compliance reviewer checks whether consultation is required and, if so, completes it before collection.
- **If three people decline**: nine remain, below the minimum, so the result is merged with a neighboring group or suppressed.

### Measurement privacy: edge cases

- A group below the minimum size is merged with a neighboring group or suppressed.
- A request to rank or evaluate individuals is rejected without exception; the requester gets the two permitted per-user uses.
- A works council or privacy assessment blocks a source: the measure uses an aggregate or alternative source, or stays unmeasured with the reason recorded in the KPI scorecard.
- A view that needs per-user data is restricted to the roles these rules allow (the license review roles set in section 07 and section 05 investigators); the store and the reporting views never hold it.

## Recommendations

1. Send the measurement notice before any collection starts, and publish the organization-level summary every quarter.
2. Reject every request to evaluate or rank individuals; route per-user needs to the section 03 license review or section 05 investigations.
3. Name a purpose for each data set, and check the privacy assessment and works council requirements before collection.
4. Delete raw survey and time-study responses 90 days after the measurement window.
5. Leave the Viva Insights identification policy uncreated unless the section 07 privacy assessment approves it.

## Diagrams

### D-09-15 – Measurement privacy flow

**Tier**: generic

```mermaid
flowchart LR
  D["Data set"] --> P["Purpose named"]
  P --> N["Measurement notice"]
  N --> C["Collect"]
  C --> R{"Row-level extract?"}
  R -->|"no"| I["In-product aggregation"]
  R -->|"yes"| L["Restricted load step"]
  I --> G["Group-level report at or above the minimum size"]
  L --> G
  G --> X["Deletion at retention end"]
  C -.->|"license review or investigation only"| U["Per-user use under its own controls"]
```

**Legend**: Rectangles are steps; the diamond routes row-level extracts; solid arrows are the default path; the dotted arrow is the separate per-user branch.

**Caption**: Supports deciding how a measurement data set is collected, reported, and deleted, and when per-user use is allowed.

**Description**: Every data set starts with a named purpose and a measurement notice before collection. Collected data is aggregated in the product or, for row-level extracts, in the restricted load step, and is reported only at group level at or above the minimum group size. Data is deleted when its retention ends. A separate per-user branch exists only for the license review and investigations, under their own controls.

**Sources**: North Star design (DR-101); facts: [S-154], [S-159]

### D-09-16 – Measurement privacy controls in Microsoft 365

**Tier**: product-specific

![Diagram of measurement privacy controls: employees get the measurement notice; Microsoft 365 admin center reports conceal names and Microsoft Purview audits concealment changes; Viva Insights applies the minimum group size and Viva Pulse keeps responses confidential; the restricted load step aggregates row-level extracts and deletes them within 7 days before the group-level, Confidential consolidated measurement data store, whose access by Microsoft Entra ID group is reviewed with Microsoft Entra ID Governance; per-user data goes only to the section 03 license review and section 05 investigations; employees get a quarterly summary.](./diagrams/measurement-privacy.drawio.svg)

**Steps**:

1. Employees get the measurement notice before collection.
2. Admin center reports conceal names.
3. Viva Insights applies the minimum group size.
4. Viva Pulse keeps responses confidential.
5. Row-level extracts are aggregated at the section 07 minimum and deleted within 7 days in the restricted load step.
6. The store holds group-level data labeled Confidential, with access by Entra group, logged, and reviewed quarterly.
7. Per-user data is used only for the license review and investigations.
8. Employees get a quarterly organization-level summary.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; unnumbered connectors are supporting flows (concealment changes audited in Purview, Viva Pulse results feeding Viva Insights, the load step writing to the store, Purview audit for investigations, Entra ID Governance reviewing Entra groups). Official Microsoft Entra icons [S-003] for Microsoft Entra ID and Microsoft Entra ID Governance. Generic Microsoft 365 glyphs [S-002] for the measurement notice (Document Bullet List), employees (People Audience), the restricted load step (Lock Shield), the consolidated measurement data store (Database), and the per-user uses (Document Lock); the load step and the store have no official icon. The Microsoft 365 admin center, Viva Insights, Viva Pulse, and Microsoft Purview have no official icon and are labeled neutral shapes. The measurement environment is the organization's choice.

**Caption**: Shows which control protects employees at each step, from the notice to the quarterly summary, and the only places per-user data may go.

**Description**: Employees get the measurement notice before collection. In the Microsoft 365 tenant, admin center reports conceal names, and Microsoft Purview audits changes to concealment; Viva Insights applies the minimum group size without an identification policy, and Viva Pulse keeps responses confidential and feeds Viva Insights. Row-level extracts (Viva Insights queries shown; audit and Cowork extracts take the same path) are aggregated and deleted in the restricted load step ([rule](./measurement-data-foundation.md)), which writes group-level data to the store. Access to the Confidential store is granted by Microsoft Entra ID group, logged, and reviewed quarterly with Microsoft Entra ID Governance. Per-user data from the admin center and Purview goes only to the section 03 license review and section 05 investigations. Employees get a quarterly organization-level summary.

**Sources**: [S-002], [S-003], [S-154], [S-159], [S-202], [S-430], [S-433], [S-434]

## Security, governance, and measurement implications

- The two North Star rules allow no [section 04 exception](../04-governance-operating-model/approvals-and-exceptions.md); decision record DR-101 extends DR-080.
- Access reviews need Microsoft Entra ID Governance or the Microsoft Entra Suite [S-202]; plans are in [section 03](../03-licensing-and-cost/index.md).
- Per-user data found in a view or in the store is handled under [Incident response](../05-security-compliance-responsible-ai/incident-response.md). These rules apply to every measure in the [KPI catalog](./kpi-catalog.md).

## Known limitations and status

Verified 2026-11-23: identification for dashboard exports is private preview [S-430]; Viva Pulse states no default minimum recipients [S-433]; the pseudonymization conflict and the missing general statement on evaluation are stated above. Commercial cloud is assumed; government and sovereign cloud differences are caveats.

## Deferred detail

- Deferred: Country-specific works council and employee representative requirements (deepen in 05-security-compliance-responsible-ai)

## Related sections

- [Measurement and KPIs overview](./index.md)
- [Measurement data foundation](./measurement-data-foundation.md)
- [Value measurement](./value-measurement.md)
- [Reporting views](./reporting-views.md)
- [Measuring and sustaining adoption](../07-adoption-change/measuring-adoption.md)
- [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md)
- [License lifecycle](../03-licensing-and-cost/license-lifecycle.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-154] Manage settings for the Microsoft Copilot Dashboard, Agent Dashboard, and Viva Insights web app: https://learn.microsoft.com/en-us/viva/insights/advanced/admin/manage-settings-copilot-dashboard
- [S-155] Advanced analysis privacy: https://learn.microsoft.com/en-us/viva/insights/advanced/privacy/privacy
- [S-159] Microsoft 365 Admin Center Usage Reports Overview: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/activity-reports
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-226] Communication compliance for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/purview/communication-compliance-copilot
- [S-232] Data, privacy, and security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-privacy
- [S-424] Customize Viva Insights privacy settings: https://learn.microsoft.com/en-us/viva/insights/advanced/setup-maint/privacy-settings
- [S-430] Identification in Copilot Analytics: https://learn.microsoft.com/en-us/viva/insights/identification-copilot-analytics
- [S-432] Viva Pulse licensing requirements: https://learn.microsoft.com/en-us/viva/pulse/get-started/licensing-requirements
- [S-433] Set up the in-app Viva Pulse experience (admin settings): https://learn.microsoft.com/en-us/viva/pulse/setup-admin-access/set-up-in-app-pulse-experience
- [S-434] Viva Pulse privacy and data protection: https://learn.microsoft.com/en-us/viva/pulse/get-started/privacy-and-data-protection
- [S-451] Get started with communication compliance: https://learn.microsoft.com/en-us/purview/communication-compliance-configure
- [S-459] Personal insights in Viva Insights: privacy guide for admins: https://learn.microsoft.com/en-us/viva/insights/personal/overview/privacy-guide-admins
