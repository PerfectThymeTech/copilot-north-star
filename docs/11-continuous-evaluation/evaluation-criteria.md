---
title: Evaluation criteria
section: 11-continuous-evaluation
status: foundation
audience: [platform owner, security and compliance reviewer, cost owner, program lead, business owner]
last-reviewed: 2026-11-25
diagram-style: reference
length-justification: The record template and the ten criteria with their evidence and scoring rules must stay together so one evaluation record can be filled from one page.
---

# Evaluation criteria

## Summary

This page homes the evaluation record template and the scoring scale for every change that triage sends to evaluation. Ten criteria are each scored pass, concern, or fail, with evidence and an assessor, and no overall score; risk and data, control coverage, availability, and legal and works council are blocking, so value can't outweigh a fail on them. Scoring rules turn the scores into a pilot, early observation, or a skipped pilot, and a recommended decision. The page also sets cost, availability, accessibility, and legal and works council scoring, how undocumented evidence is scored, record access, and retention.

## Purpose and audience

Assessors named in the criteria table fill one evaluation record per feature; workstream owners, business-unit governance leads, makers, and the [Frontier subset](../07-adoption-change/champions-and-community.md) read its shared part. Triage comes first ([Change intake](./change-intake.md)); pilots and decisions follow ([Pilots and release timing](./pilots-and-release-timing.md), [Adoption decisions](./adoption-decisions.md)). Copilot Studio is out of scope.

## Key considerations

### Evaluation criteria: record template

North Star default, adjustable. The record store is the organization's choice.

| Field | Content |
|---|---|
| Feature | Microsoft service and capability, or vendor item ([record identity](./change-intake.md)) |
| Change items | Source and id, change type, announced ahead (yes or no), post or logged date, date it reaches users (announced or observed, with source), triage date, triage outcome |
| Evaluate date | Day triage sets the outcome "evaluate" |
| Risk tier | Low, Medium, or High by the [section 04 criteria](../04-governance-operating-model/risk-tiers.md) |
| Major change result | [Major Microsoft change and policy change tests](../10-roadmap-maturity/sustain-and-revert.md), with the control or criterion affected |
| Scoping control | Yes or no, and which |
| Criteria scores | Per criterion: score, evidence with source and verification date, assessor; no overall score |
| Pilot or early observation result | Dates, success measures set before the start, and result ([Pilots and release timing](./pilots-and-release-timing.md)) |
| Recommended decision | From the scoring rules |
| Decision, decision maker | Option and rationale; decision maker by risk tier ([Adoption decisions](./adoption-decisions.md)) |
| Decision date | Day the decision maker decides |
| Follow-through | Actions with owner, due date, and status |
| Revisit date | For defer |
| Status | Triaged, evaluating, piloting or observing, decided, followed through, or closed |
| Access part | Shared or restricted, per entry |
| Retention end | 3 years after the record closes, unless a legal hold applies |

The process targets use these dates ([Process and currency](./process-and-currency.md)). Status changes by outcome:

- triaged → closed for no action or record only; triaged → evaluating for evaluate;
- evaluating → piloting or observing: a required pilot with a scoping control, or early observation of a launch-day change, or one first seen at rollout, without a scoping control;
- evaluating → decided without a pilot: the pilot may be skipped; a fail leads to decline or defer (for example a feature not available in the organization's cloud); or a change announced ahead has no scoping control, and its early observation runs during rollout as follow-through;
- piloting or observing → decided; "extend the pilot" returns to piloting once; "defer" returns to evaluating at the revisit date;
- any other option → followed through → closed;
- any status → triaged when a later post re-opens triage.

### Evaluation criteria: the ten criteria

North Star default, adjustable, including which criteria are blocking. Scale: pass (the evidence answers the question), concern (a partial gap, or evidence not yet confirmed), fail (the evidence shows the criterion isn't met).

| Criterion | Blocking | Question | Evidence (Microsoft source) | Assessor | Score (pass, concern, fail) |
|---|---|---|---|---|---|
| Value | No | Does it serve a prioritized scenario with a section 09 measure? | Scenario and [measure](../09-measurement-kpis/value-measurement.md) | business owner | Scale |
| Risk and data | Yes | Which data does it read, write, or send, to which models, providers, or subprocessors? | AI models page and subprocessor list [S-504]; AI providers setting [S-231]; subprocessor notice [S-503]; major change test | security and compliance reviewer | Scale |
| Control coverage | Yes | Do audit, DLP and labels, the registries, and Conditional Access cover it? | Audit record type and fields, for example `CopilotInteraction`, agent fields, `JailbreakDetected` [S-103]; DLP and label support [S-101]; agent and tools registries [S-082], [S-255]; app or service principal inside the Conditional Access target (the Office 365 app group, which can change, or a separately permitted app such as the Cowork host app) [S-113], [S-312], [section 05](../05-security-compliance-responsible-ai/identity-and-access.md) | security and compliance reviewer | Scale |
| Cost | No | How does it change Copilot Credit use and spending policies? | [Section 03 forecast](../03-licensing-and-cost/credit-budgeting-and-forecasting.md); new credit service or meter; Auto-apply new services [S-063] | cost owner | Cost scoring |
| Support and training | No | Are support and training ready? | [Support model](../07-adoption-change/support-and-feedback.md), [training](../07-adoption-change/training-curriculum.md) | program lead | Scale |
| Availability | Yes | Is it available in our cloud, regions, and languages, and with which status? | Status (generally available, preview, Frontier), cloud, region, languages [S-223], [S-224] | platform owner | Availability scoring |
| Reversibility | No | Which control turns it off or scopes it, and who uses it? | Copilot settings [S-486]; agent settings [S-087]; Tools block [S-255]; spending policies and model templates [S-063] | platform owner | Scale; no control to turn it off or delay it: accept and prepare |
| Stage fit | No | Is it allowed at the current maturity stage? | [Capability unlock table](../10-roadmap-maturity/capabilities-and-controls.md) | program lead | Fail when the table places it in a later stage |
| Accessibility | No | Can people who use assistive technology use it? | Accessibility Conformance Reports [S-520]; an assistive technology user in the pilot | platform owner | Accessibility rule |
| Legal and works council | Yes | Any legal or regulatory issue, or effect on employee monitoring, employee data use, or jobs? | Reviewer's check; [section 07 rule](../07-adoption-change/change-management.md) | security and compliance reviewer; business owner with HR | Legal and works council rule |

### Evaluation criteria: scoring rules

North Star default, adjustable.

| Result | Leads to |
|---|---|
| Blocking fail | Decline or defer, or accept and prepare for a mandatory change ([Adoption decisions](./adoption-decisions.md)) |
| Non-blocking fail | Defer by default; adopt with conditions when the gap can close within 90 days |
| Stage fit fail | Only a scoped pilot under the current stage's controls, or a [section 04 exception](../04-governance-operating-model/approvals-and-exceptions.md); never an adoption |
| Cost fail | The cost owner approves a section 03 forecast before any adoption |
| Any concern | Pilot where a scoping control exists, otherwise early observation ([Pilots and release timing](./pilots-and-release-timing.md)) |
| All pass, no change to data access, actions, providers, models, or cost | The pilot may be skipped |

### Evaluation criteria: cost scoring

North Star default, adjustable. The cost owner scores cost with the section 03 forecast:

- pass: no new Copilot Credit service or meter, and forecast consumption of each affected spending policy rises by 10% or less;
- concern: a new credit service or meter, or a rise above 10%;
- fail: the forecast would exceed the policy's approved budget.

Value-case exception: the cost owner can approve a higher spending policy limit or budget under [section 03](../03-licensing-and-cost/credit-budgeting-and-forecasting.md), based on a section 09 [value-to-cost calculation](../09-measurement-kpis/value-measurement.md). Auto-apply new services is on by default and adds newly supported services to a policy [S-063], so the forecast covers every policy where it is on ([Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)).

### Evaluation criteria: availability scoring

North Star default, adjustable.

- Fail: not available in the organization's cloud, or it would process or store data outside an approved region ([section 05](../05-security-compliance-responsible-ai/compliance-and-privacy.md), [section 08 hosting region](../08-integration-workflows/hosting-architecture.md)).
- Concern: it misses some languages or regions the organization uses; it can then be adopted for the covered ones, with communication.
- Preview or Frontier status is not a fail: it routes the feature to the Frontier subset pilot, and it reaches no wave before general availability.

Frontier and Deferred release aren't available in government clouds [S-223], [S-224].

### Evaluation criteria: legal and works council

North Star default, adjustable. The security and compliance reviewer assesses the legal and regulatory part. Employee representatives or a works council are involved under the section 07 rule (the business owner with HR, where required) only when the change adds or changes employee monitoring, how employee data is used or reported, or effects on jobs; until that consultation is complete, the criterion is a fail. Other changes pass on the reviewer's check alone. Examples only; not legal advice.

### Evaluation criteria: accessibility

North Star default, adjustable. The platform owner assesses accessibility from Microsoft's Accessibility Conformance Reports where published and, where possible, at least one assistive technology user in the pilot. It is a concern when the feature isn't documented as accessible or a blocker is reported; adoption then needs an accessible alternative path, communicated, as a condition. Reports are added on a rolling basis; an ACR for Copilot Cowork is not documented by Microsoft (verified 2026-11-24) [S-520].

### Evaluation criteria: undocumented evidence

North Star default, adjustable.

- A criterion whose evidence Microsoft doesn't document is scored concern, recorded as "not documented by Microsoft (verified <date>)", and gets a revalidation checklist item ([Process and currency](./process-and-currency.md)). Where Microsoft pages disagree, both statements are recorded.
- Blocking criterion: a tenant test with test identities ([test environment](../08-integration-workflows/tenant-and-environments.md)), or the pilot, confirms the evidence before adoption; for a change without a scoping control, early observation confirms it from the first users who receive it (for example audit records or DLP events). Still unconfirmed at decision time, it counts as a fail: decline where the change can be turned off tenant-wide, otherwise accept and prepare with compensating controls.
- Non-blocking criterion: unconfirmed evidence stays a concern; adoption is allowed with a condition to confirm it within 90 days through a tenant test, the pilot, or early observation, or under that criterion's own rule, for example the accessible alternative path.

### Evaluation criteria: record access and retention

North Star default, adjustable.

- Shared part: the decision and its rationale, readable by all workstream owners, business-unit governance leads, makers, and the Frontier subset.
- Restricted part: security findings and test details, labeled Highly Confidential, with access through a Microsoft Entra group of the security and compliance reviewer, the platform owner, and the deciding forum; membership reviewed quarterly.
- Retention: records, decisions, and pilot results 3 years, like the section 10 [evidence packs](../10-roadmap-maturity/evidence-packs.md); test results as a summary (categories, pass rates, date, version) 3 years and as detailed run logs 12 months; pilot feedback at group level only, with per-user feedback deleted when the pilot closes ([measurement privacy](../09-measurement-kpis/measurement-privacy.md)); organization-specific legal holds override these periods.

### Evaluation criteria: preview integration patterns and new APIs

A preview integration pattern or a new Copilot API is scored like any other change: availability routes it to the Frontier subset pilot, and the [section 08 pattern rules](../08-integration-workflows/integration-patterns.md) apply.

## Recommendations

1. Link every score to its evidence, source, and verification date.
2. Ask assessors for concrete evidence: an audit record type, a DLP rule, a registry entry, a Conditional Access target, a forecast row.
3. Run tenant tests for blocking-criterion evidence early, so an unconfirmed criterion doesn't fail at decision time.
4. Add at least one assistive technology user to every pilot group.
5. Keep security findings and test details only in the restricted part.

## Diagrams

### D-11-05 – Scoring rule

**Tier**: generic

```mermaid
flowchart TD
  S["Each criterion scored pass, concern, or fail"] --> B{"Any blocking fail?"}
  B -->|"yes"| BF["Decline or defer, or accept and prepare for a mandatory change"]
  B -->|"no"| N{"Any non-blocking fail?"}
  N -->|"yes"| SF{"Stage fit failed?"}
  SF -->|"yes"| SP["Scoped pilot under the current stage's controls, or a section 04 exception; never an adoption"]
  SF -->|"no"| CF{"Cost failed?"}
  CF -->|"yes"| CA["Cost owner approves a section 03 forecast before any adoption"]
  CF -->|"no"| NF["Defer, or adopt with conditions when the gap closes within 90 days"]
  CA --> NF
  N -->|"no"| C{"Any concern?"}
  C -->|"yes"| SC{"Scoping control exists?"}
  C -->|"no"| M{"Change to data access, actions, providers, models, or cost?"}
  M -->|"yes"| SC
  M -->|"no"| K["Skip the pilot"]
  SC -->|"yes"| P["Pilot"]
  SC -->|"no"| E["Early observation"]
  NF -->|"adopt with conditions"| SC
```

**Legend**: Rectangles are scores and results; diamonds are checks; labeled arrows give the answer.

**Caption**: Supports turning the criteria scores of one evaluation record into a pilot, early observation, or a skipped pilot, and a recommended decision.

**Description**: Each criterion is scored pass, concern, or fail. Any fail on a blocking criterion leads to decline or defer, or to accept and prepare for a mandatory change. Otherwise, a fail on a non-blocking criterion leads to defer, or to adopt with conditions when the gap closes within 90 days; because not every criterion passed, adopting with conditions still needs a pilot where a scoping control exists, otherwise early observation. These checks run in order, so they also hold when several non-blocking criteria fail: a stage fit fail allows only a scoped pilot under the current stage's controls or a section 04 exception, never an adoption, whatever else failed; otherwise, a cost fail needs the cost owner's approval of a section 03 forecast before any adoption, and the record then follows the non-blocking rule. Any concern requires a pilot where a scoping control exists, otherwise early observation, whether or not a non-blocking criterion failed. When every criterion passes, a change to data access, actions, providers, models, or cost still goes to a pilot or early observation; only a change that alters none of them skips the pilot.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-120); no product facts.

### D-11-06 – Evaluation evidence from Microsoft controls

**Tier**: product-specific

![Diagram of evaluation evidence: the Data Protection Addendum, subprocessor list, and AI models page, and the Accessibility Conformance Reports from Microsoft; Microsoft Purview audit and DLP support, Microsoft Agent 365 registries, Microsoft Entra ID Conditional Access targets, and the Microsoft 365 admin center spending policies, cost management, settings, and feature status in the tenant all feed the assessors, who score each criterion into the shared part of the evaluation record and put security findings in a restricted part behind an Entra group; the scoring rule gives pilot, early observation, or skip, and a recommended decision for the deciding forum.](./diagrams/evaluation-criteria.drawio.svg)

**Steps**:

1. Risk and data evidence comes from the Data Protection Addendum, the subprocessor list, and the AI models page.
2. Control coverage evidence comes from Purview audit and DLP support, the Agent 365 registries, and whether the feature's app is inside the Entra Conditional Access target.
3. Cost evidence comes from cost management and spending policies, assessed with the section 03 forecast.
4. Availability and reversibility evidence comes from admin center status and the control that turns the change off or scopes it.
5. Accessibility evidence comes from Accessibility Conformance Reports and a pilot user.
6. Assessors score each criterion pass, concern, or fail with evidence.
7. Security findings go to the restricted part, labeled Highly Confidential, behind an Entra group.
8. The scoring rule gives pilot, early observation, or skip, and a recommended decision for the forum.

**Legend**: Boundary boxes show Microsoft contracts and documentation, the Microsoft 365 tenant with the Microsoft 365 admin center, and the program; numbered markers match the Steps list, marker 2 appears on three connectors, and the unnumbered arrow continues step 8. Official Microsoft Agent 365 icon from the Power Platform set [S-073] and Microsoft Entra ID icon [S-003]. Microsoft 365 generic glyphs [S-002]: Document Key for the Data Protection Addendum, Document Bullet List for the conformance reports, Data Bar Vertical for spending policies and cost management, Settings for settings and feature status, People for the assessors, Clipboard Task List and Lock Shield for the shared and restricted parts of the evaluation record (store: the organization's choice), Task List Square for the scoring rule, and People Team for the deciding forum. Microsoft Purview and the Microsoft 365 admin center have no official icon: Purview is a labeled neutral shape, and the admin center is a labeled boundary box.

**Caption**: Shows where each criterion's evidence comes from in Microsoft contracts, documentation, and admin controls, and how scores reach the shared and restricted parts of the record and the deciding forum.

**Description**: From Microsoft contracts and documentation, the Data Protection Addendum, the subprocessor list, and the AI models page give risk and data evidence, and the Accessibility Conformance Reports give accessibility evidence. In the Microsoft 365 tenant, Microsoft Purview shows audit record types and DLP support, Microsoft Agent 365 its agent and tools registries, and Microsoft Entra ID whether the feature's app is inside the Conditional Access target, together the control coverage evidence. In the Microsoft 365 admin center, spending policies and cost management give cost evidence for the section 03 forecast, and the settings and feature status give availability and reversibility evidence. The assessors score each criterion pass, concern, or fail with evidence in the shared part of the evaluation record; security findings go to a restricted part labeled Highly Confidential behind a Microsoft Entra group. The scoring rule gives pilot, early observation, or skip, and a recommended decision for the deciding forum.

**Sources**: [S-002], [S-003], [S-073], [S-503], [S-504], [S-520], [S-103], [S-101], [S-082], [S-255], [S-113], [S-312], [S-063], [S-486]; North Star design ([decision log](../12-appendix/decision-log.md), DR-120)

## Security, governance, and measurement implications

- No value or cost case outweighs a blocking fail.
- Only the restricted group reads security findings; forums: [decision rights](../04-governance-operating-model/decision-rights-and-forums.md).
- The record dates feed the process targets and a section 09 [KPI](../09-measurement-kpis/kpi-catalog.md) measure; pilot feedback stays at group level.

## Known limitations and status

- Licenses (plans and prices: [Licensing and cost](../03-licensing-and-cost/index.md)): Audit (Standard) logs Copilot and Cowork interactions [S-103]; DLP that restricts Copilot from processing files and emails needs E5 or a Purview suite, while DLP for prompts is included for all Copilot and Copilot Chat users (verified 2026-11-25) [S-236]; the Agent 365 registry and tenant-wide tool control are core capabilities included with the Microsoft cloud subscription, while risk signals and the Graph registry API need Agent 365 (stand-alone or Microsoft 365 E7) [S-081], [S-082].
- Microsoft doesn't communicate every model change, so risk and data evidence can age between evaluations (verified 2026-11-24) [S-504].
- Cowork audit records don't show provider details (verified 2026-11-24) [S-103].
- Frontier features are preview and subject to change (verified 2026-11-24) [S-223].
- Accessibility testing guidance for customer-built agents is not documented by Microsoft (verified 2026-11-24).

## Deferred detail

- Deferred: Organization-specific evaluation record forms and record store configuration (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Continuous evaluation and improvement overview](./index.md)
- [Change intake](./change-intake.md)
- [Pilots and release timing](./pilots-and-release-timing.md)
- [Adoption decisions](./adoption-decisions.md)
- [Process and currency](./process-and-currency.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)
- [Capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-113] Office 365 App in Conditional Access reference: https://learn.microsoft.com/en-us/entra/identity/conditional-access/reference-office-365-application-contents
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-231] Claude models from Anthropic in Microsoft Online Services: https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor
- [S-236] Microsoft Purview service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-312] Cowork network endpoints: https://learn.microsoft.com/en-us/copilot/cowork/cowork-network-endpoints
- [S-486] Configure Microsoft Copilot settings in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/copilot/implement/configure-copilot-admin-center
- [S-503] Microsoft Products and Services Data Protection Addendum: https://www.microsoft.com/licensing/docs/view/Microsoft-Products-and-Services-Data-Protection-Addendum-DPA
- [S-504] Understanding AI functionality and models in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/plan/ai-models-overview
- [S-520] Microsoft Accessibility Conformance Reports: https://www.microsoft.com/en-us/accessibility/conformance-reports
