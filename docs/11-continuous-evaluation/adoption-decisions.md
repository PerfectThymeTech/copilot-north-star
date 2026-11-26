---
title: Adoption decisions
section: 11-continuous-evaluation
status: foundation
audience: [AI council, platform owner, program lead, security and compliance reviewer, business-unit governance lead, operations and support]
last-reviewed: 2026-11-25
diagram-style: reference
length-justification: The decision options, Microsoft-initiated changes, follow-through, and section 10 hand-offs stay together so one decision is taken and applied from one page.
---

# Adoption decisions

## Summary

This page turns an evaluated change into a decision and applies it. It homes the North Star defaults for decision options, decision makers, decision time, conditions, deferral, business-unit scope, off until evaluated (including Cowork model templates), emergency switch-off, follow-through, communication, and section 10 hand-offs. Changes announced ahead are decided before they reach users, launch-day changes within the section 04 decision time; a recorded pilot pauses the clock. A change that can't be turned off or delayed is accepted and prepared. Every decision is announced.

## Purpose and audience

Decision makers by risk tier use this page with the security and compliance reviewer (consulted for Medium and High), the program lead (communication, section 10 hand-offs), operations and support (incident switch-offs), and business-unit governance leads (unit evaluations); workstream owners read the shared record. Inputs: a scored record ([Evaluation criteria](./evaluation-criteria.md)) and a pilot or early observation result ([Pilots and release timing](./pilots-and-release-timing.md)). Copilot Studio is out of scope.

## Key considerations

### Adoption decisions: options

North Star default, adjustable. Every option records its rationale.

| Option | When | Control that applies it | Communication (07) |
|---|---|---|---|
| adopt | Pilot or observation passed, pilot skipped, or criteria passed for a change announced ahead without a scoping control (early observation during rollout) | Pilot group widened to the waves for a generally available feature, or kept to the Frontier subset until general availability for a Frontier or preview feature; setting or availability opened | Adopted-feature announcement |
| adopt with conditions | Passed as for adopt, with a non-blocking gap closable within 90 days | As adopt, limited by the conditions | Announcement with limits |
| extend the pilot | Mixed pilot result; once only | Pilot scope kept | Pilot group |
| defer | Non-blocking fail, failed pilot, or a gap Microsoft may fix | Kept off or in pilot scope | Broad, with reason and revisit date |
| decline | Blocking fail or failed pilot; can be turned off | Setting off, block, provider off, or model kept out of templates | Broad, with reason |
| retire or replace | Feature retired by Microsoft or withdrawn | Retirement record; replacement adopted | Replacement and date |
| accept and prepare | No admin control turns it off; a control that only delays it, such as Deferred release, gives preparation time | Compensating controls; Deferred release where it covers the service | Announcement with limits and support contacts |

Decided without a pilot: a skipped pilot, a fail leading to decline or defer, or a change announced ahead without a scoping control, whose early observation then runs during rollout and sets its compensating controls ([Pilots and release timing](./pilots-and-release-timing.md)). An extended pilot can't be extended again; a deferred record returns to evaluating at its revisit date; other options lead to follow-through and closure.

### Adoption decisions: decision makers and decision time

Decision makers (North Star default, adjustable) use the [section 04 forums](../04-governance-operating-model/decision-rights-and-forums.md) and [decision times](../04-governance-operating-model/approvals-and-exceptions.md); triage sets the tier and the major Microsoft change result ([Change intake](./change-intake.md)).

| Risk tier | Decision maker | Consulted | Section 04 time |
|---|---|---|---|
| Low | Platform owner, recorded | – | 5 business days |
| Medium | Design authority and publishing board | Security and compliance reviewer | 10 business days |
| High, or a major Microsoft change | AI council | Security and compliance reviewer | 20 business days |

Decision time (North Star default, adjustable), counted from the triage outcome "evaluate":

- **Announced ahead** (a roadmap entry or an advance post): before the change reaches users, within the section 04 time for its tier; on too short a notice, pre-emptive options apply first, then the forum decides at an extra review.
- **Launch-day or first seen at rollout**: within the section 04 time for its tier, using early observation, with pre-emptive options where a control exists.
- **Both**: a recorded pilot pauses the clock from start to end, including the extension; early observation doesn't. A pilot that can't end before the change reaches users needs the pre-emptive options first.

Microsoft can't give the exact date a change reaches an organization [S-496], so the record uses the latest announced date. Business change freezes: [Pilots and release timing](./pilots-and-release-timing.md).

### Adoption decisions: conditions and deferral

Adopt with conditions (North Star default, adjustable): only non-blocking criteria (value, cost, support and training, accessibility, reversibility, stage fit), never a blocking fail; each condition has an owner and is due within 90 days, tracked at the [monthly program review](../09-measurement-kpis/reviews-and-actions.md). Unmet at its due date, the feature is narrowed or turned off where a control exists, otherwise the gap becomes a [section 04 exception](../04-governance-operating-model/approvals-and-exceptions.md).

Defer and revisit (North Star default, adjustable): revisit at general availability for a preview feature, at Microsoft's announcement of the missing control or fix for a control gap, otherwise within 90 days of the decision. A revisit re-scores only the deferring criteria; after a second deferral the deciding forum declines the change or sets a plan with an owner.

### Adoption decisions: business-unit scope

North Star default, adjustable. Where Microsoft offers group scoping, a business unit may request an evaluation for its own users. A unit-specific decision needs a meaningful regulatory reason (sector regulation, data residency, or a works council obligation), documented in the record; preference is never a reason. A unit may be stricter (decline or narrow for its users), never looser. The decision maker stays the tier's, with the business-unit governance lead consulted; a capability reaches a unit only when its own stage allows it ([Federation](../10-roadmap-maturity/federation.md)).

### Adoption decisions: Microsoft-initiated changes

- **Turned on by default**: pre-emptive options are Deferred release where it covers the service [S-224], [S-499], turning the feature off, narrowing it, or a section 04 exception. Examples: Dynamics 365 Customer Service and Sales integrations in Cowork [S-126]; spending policy auto-apply [S-063], kept off by [section 03](../03-licensing-and-cost/spending-policy-patterns.md); Anthropic models in commercial cloud outside the EU, EFTA, and UK [S-231], kept on by [section 05](../05-security-compliance-responsible-ai/compliance-and-privacy.md) and not re-decided here.
- **Retirements**: retire or replace, with a retirement record planning the replacement and communication before the retirement date. The Modern Lifecycle Policy gives at least 30 days' notice when customers must act and 12 months before ending support without a successor (not for free services or previews) [S-502]; a Copilot-specific retirement notice period is not documented by Microsoft (verified 2026-11-24).
- **Changes to admin controls**: triage checks whether the setting's value, scope, default, or location changes; the platform owner records the value before rollout and verifies value and scope after it, updating affected North Star pages. A new setting for a new model, provider, agent, or tool is off until evaluated; one that weakens or removes a mandatory control is a major Microsoft change for the [targeted re-check](../10-roadmap-maturity/sustain-and-revert.md).
- **Mandatory changes** (no control to turn them off or delay them): accept and prepare; no section 04 exception keeps them off.

### Adoption decisions: off until evaluated

North Star default, adjustable. Where an admin control exists, new models and providers in Microsoft 365 Copilot and Cowork, and new Microsoft agents and tools that arrive available, stay off or limited to the [Frontier subset](../07-adoption-change/champions-and-community.md) or the pilot group until evaluated. Ordinary feature updates follow Microsoft's defaults.

- **Providers**: a newly added provider is off at the AI providers setting, scoped to users or groups [S-231]; providers already decided in [section 05](../05-security-compliance-responsible-ai/compliance-and-privacy.md), such as Anthropic, keep that decision; Frontier never enables AI providers [S-223].
- **Cowork models**: spending policies use customized model templates, not automatic selection [S-063]. A new model joins a pilot policy's template first (Frontier subset or pilot group); that policy must apply to Cowork for the pilot users under the [section 03 selection rule](../03-licensing-and-cost/spending-policy-patterns.md) (for example the highest per-user limit), confirmed with a test account before the pilot. The model joins production templates after its evaluation passes.
- **Microsoft agents and tools**: limited through Agent and plugin access and User access [S-087], or blocked on the Tools page [S-255].
- Templates and the model list are checked at the weekly review ([Change intake](./change-intake.md)).

Not documented by Microsoft (verified 2026-11-24): whether new models join customized templates automatically or newly added Cowork models are on by default, and the defaults for newly published Microsoft agents and tools.

### Adoption decisions: emergency switch-off

North Star default, adjustable. Where a control exists, the platform owner, or operations and support during an incident, turns an adopted feature off or narrows it at once when it causes harm. The deciding forum confirms or reverses the action within 5 business days, and the record notes it. A Critical or High incident follows [incident response](../05-security-compliance-responsible-ai/incident-response.md), plus the [targeted re-check](../10-roadmap-maturity/sustain-and-revert.md) where a mandatory control is affected.

### Adoption decisions: follow-through

North Star default, adjustable. "Before rollout" means before the change reaches users, or at once for a change first seen at rollout.

| Action | Microsoft control or page | Owner | Due |
|---|---|---|---|
| Copilot settings | Admin center Copilot settings [S-486] | Platform owner | Before rollout |
| Spending policies, auto-apply, model templates | [Section 03](../03-licensing-and-cost/spending-policy-patterns.md) [S-063] | Platform owner; cost owner approves limits | Before rollout; pilot template first |
| Agent and tool availability | Agent settings, Tools page [S-087], [S-255] | Platform owner | Before rollout |
| Purview policies | DLP, audit [S-101], [S-103] | Security and compliance reviewer | Before rollout |
| Entra groups, pilot to waves | [Release audiences](../10-roadmap-maturity/capabilities-and-controls.md) | Platform owner | By wave |
| Conditional Access target for a new app | [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md) [S-113], [S-312] | Security and compliance reviewer | Before rollout |
| Admin control check | Changed setting | Platform owner | Before and after rollout |
| Capability unlock proposal, roadmap items | Hand-offs below | Program lead | Next monthly program review |
| Announcement and training | [Communication templates](../07-adoption-change/communication-templates.md), [Training curriculum](../07-adoption-change/training-curriculum.md) | Program lead | Before rollout |
| Support knowledge base | [Support and feedback](../07-adoption-change/support-and-feedback.md) | Operations and support | Before rollout |
| North Star pages | [Process and currency](./process-and-currency.md) | Program lead | As set there |

Licenses (prices: [section 03](../03-licensing-and-cost/index.md)): Agent 365 availability, block, and tenant-wide tool control are included with the Microsoft cloud subscription; risk signals, conditions-based rules, and the Graph registry API need Agent 365 (stand-alone or Microsoft 365 E7) [S-081], [S-082]. Cowork needs a Microsoft 365 Copilot license and a spending policy that selects Cowork [S-045], [S-006]. Frontier enrollment needs no Copilot license; its Copilot features do [S-223]. Purview and Conditional Access: [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md).

### Adoption decisions: communication of every decision

North Star default, adjustable; the program lead owns it:

- adopted features and accept-and-prepare changes get the [adopted-feature announcement](../07-adoption-change/communication-templates.md) with known limits and support contacts, before the change reaches users when announced ahead, or as soon as decided for a change first seen at rollout;
- declines and deferrals are announced broadly through the section 07 channels with what isn't available, why, and the revisit date, plus a support knowledge base entry and a champion channel note;
- emergency switch-offs and retirements are announced through the same channels.

### Adoption decisions: hand-offs to section 10

North Star default, adjustable:

- a proposed capability unlock entry (earliest stage, prerequisite controls, release audience) per new capability, approved under section 04 decision rights ([Capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md));
- a major Microsoft change with its affected criteria to the [targeted re-check](../10-roadmap-maturity/sustain-and-revert.md);
- known upcoming changes to the [roadmap horizons](../10-roadmap-maturity/roadmap-planning.md);
- decisions, open conditions, and deferrals reported at the monthly program review and quarterly steering review ([Reviews and actions](../09-measurement-kpis/reviews-and-actions.md)).

### Adoption decisions: edge cases

- Licensing or pricing change: [section 03](../03-licensing-and-cost/credit-budgeting-and-forecasting.md) owns the cost assessment; the record keeps the decision.
- A model update degrades an agent and can't be pinned: mitigation in [Quality evaluation](./quality-evaluation.md); a control to pin a model in Microsoft 365 Copilot or Copilot Chat is not documented by Microsoft (verified 2026-11-24).

## Recommendations

1. When triage sets "evaluate", record the decision maker and clock start, then the pilot dates.
2. Prepare a pre-emptive option at triage for every change announced ahead.
3. Before a Cowork model pilot, confirm with a test account that the pilot policy's template applies.
4. Close a record only when every follow-through action, including the announcement, is done.

## Diagrams

### D-11-09 – Decision and follow-through

**Tier**: generic

```mermaid
flowchart TD
  R["Recommended decision in the evaluation record"] --> T{"Risk tier"}
  T -->|"Low"| PO["Platform owner"]
  T -->|"Medium"| DA["Design authority and publishing board"]
  T -->|"High or major change"| AC["AI council"]
  PO --> O{"Decision option"}
  DA --> O
  AC --> O
  O --> A1["adopt"]
  O --> A2["adopt with conditions"]
  O --> A3["extend the pilot"]
  O --> A4["defer"]
  O --> A5["decline"]
  O --> A6["retire or replace"]
  O --> A7["accept and prepare"]
  A3 -->|"pilot extended once"| O
  A1 --> C["Controls applied"]
  A2 --> C
  A4 --> C
  A5 --> C
  A6 --> C
  A7 --> C
  C --> M["Communication to users"]
  M --> H["Section 10 hand-off"]
  H --> E{"Deferred?"}
  E -->|"yes"| V["Revisit date set"]
  E -->|"no"| X["Record closed"]
```

**Legend**: Rectangles are roles, options, and steps; diamonds are decisions; labeled arrows give the condition. Option names match the decision options table.

**Caption**: Supports choosing the decision maker and option for an evaluated change and applying it until the record closes or gets a revisit date.

**Description**: The recommended decision in the evaluation record goes to the decision maker for its risk tier: the platform owner for Low, the design authority and publishing board for Medium, and the AI council for High or a major Microsoft change. The decision maker chooses one of seven options: adopt, adopt with conditions, extend the pilot, defer, decline, retire or replace, or accept and prepare. Extend the pilot returns to the decision once, after the extended pilot. Every other option applies its controls, is communicated to users, and is handed to section 10 where relevant. A deferred record gets a revisit date; any other record is closed after follow-through.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-122, DR-123); no product facts.

### D-11-10 – Decision follow-through in Microsoft controls

**Tier**: product-specific

![Diagram of decision follow-through: the platform owner for Low, the design authority and publishing board for Medium, and the AI council for High or a major change record one of seven options; the decision is applied in the Microsoft 365 admin center (Copilot settings, spending policies and model templates, release preferences), in Microsoft Agent 365 (agent and tool availability and block), in Microsoft Purview (DLP and audit policies), and in Microsoft Entra ID (pilot and wave groups, Conditional Access targets); the program sends the section 07 announcement with a support knowledge base entry, hands roadmap and capability unlock items to section 10, and updates North Star pages; operations and support report an emergency switch-off back to the decision.](./diagrams/adoption-decisions.drawio.svg)

**Steps**:

1. The decision maker for the risk tier chooses one of the seven options.
2. Admin center settings, spending policies, and model templates are changed.
3. Agent 365 makes agents and tools available or blocks them.
4. Purview policies are updated for the adopted feature.
5. Entra groups widen the audience from the pilot group to the waves for a generally available feature, while a Frontier or preview feature stays with the Frontier subset until general availability; Conditional Access targets include any new app.
6. The section 07 announcement tells users about adoptions, accept-and-prepare changes, declines, and deferrals.
7. Section 10 gets the capability unlock proposal, roadmap items, and targeted re-checks for major changes.
8. An emergency switch-off by the platform owner or operations and support is confirmed or reversed within 5 business days.

**Legend**: Boundary boxes show the deciding forums, the Microsoft 365 tenant, and the program; numbered markers match the Steps list. Marker 1 sits on the connector shared by the three decision makers; the dashed arrow is the emergency switch-off reported to the deciding forum; the unnumbered arrows add the support knowledge base entry to step 6 and the North Star page update to the follow-through. Official Microsoft Agent 365 icon from the Power Platform set [S-073] and Microsoft Entra ID icon [S-003]. Microsoft 365 generic glyphs [S-002]: Person for the platform owner, People Team for the two forums, Clipboard Task List for the decision record, Megaphone Loud for the announcement, Notebook for the knowledge base, Flag for section 10, Document Multiple for North Star pages, and Headset for operations and support. The Microsoft 365 admin center and Microsoft Purview have no official icon and are labeled neutral shapes.

**Caption**: Shows which Microsoft control and which program artifact apply each part of a decision, and how an emergency switch-off returns to the deciding forum.

**Description**: The decision maker for the risk tier (the platform owner for Low, the design authority and publishing board for Medium, the AI council for High or a major Microsoft change) records one of the seven options. The platform owner changes Copilot settings, spending policies and model templates, and release preferences in the Microsoft 365 admin center, and makes agents and tools available or blocks them in Microsoft Agent 365. Microsoft Purview DLP and audit policies are updated for the adopted feature, and Microsoft Entra ID groups widen the audience from the pilot group to the waves for a generally available feature, while a Frontier or preview feature stays with the Frontier subset until general availability; Conditional Access targets include any new app. The program lead sends the section 07 announcement for adoptions, accept-and-prepare changes, declines, and deferrals, with a support knowledge base entry, and hands the capability unlock proposal, roadmap items, and targeted re-checks to section 10; the affected North Star pages are updated. An emergency switch-off by the platform owner or operations and support is confirmed or reversed by the deciding forum within 5 business days.

**Sources**: [S-002], [S-003], [S-073], [S-486], [S-063], [S-224], [S-087], [S-255], [S-101], [S-103], [S-113], [S-312]; North Star design ([decision log](../12-appendix/decision-log.md), DR-122, DR-123)

## Security, governance, and measurement implications

- Decision dates feed the process targets ([Process and currency](./process-and-currency.md)) and the section 09 measure of changes decided before they reach users ([KPI catalog](../09-measurement-kpis/kpi-catalog.md)); security findings stay in the restricted part of the record ([Evaluation criteria](./evaluation-criteria.md)).
- Exceptions for unmet conditions carry an owner and expiry ([exception template](../12-appendix/exception-template.md)).
- Audit (Standard) logs Copilot and Cowork admin activities [S-103], tracing follow-through and switch-offs.

## Known limitations and status

- Not documented by Microsoft (verified 2026-11-24): release preference coverage of Copilot Chat, agents, or Cowork (implied only by the services list) [S-224]; a control for Copilot features without a toggle, which roll out gradually [S-220] and so follow accept and prepare.
- Inconsistency (verified 2026-11-24): the Anthropic setting can be scoped to users or groups [S-006], while Cowork model settings are tenant-wide [S-045]; model templates per spending policy scope Cowork models [S-063].
- Inconsistency (verified 2026-11-24): Claude models are "disabled by default" in the EU, EFTA, and UK [S-231], while the apps-only option is enabled by default for some newer tenants there and changes in December 2026 [S-238]; the Cowork models page lists only GPT models in the EU Data Boundary [S-317].
- Frontier is preview; Frontier and Deferred release aren't available in government clouds [S-223], [S-224].

## Deferred detail

- Deferred: Organization-specific decision record templates and announcement texts (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Continuous evaluation and improvement overview](./index.md)
- [Change intake](./change-intake.md)
- [Evaluation criteria](./evaluation-criteria.md)
- [Pilots and release timing](./pilots-and-release-timing.md)
- [Quality evaluation](./quality-evaluation.md)
- [Model evaluation](./model-evaluation.md)
- [Process and currency](./process-and-currency.md)
- [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)
- [Capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-113] Office 365 App in Conditional Access reference: https://learn.microsoft.com/en-us/entra/identity/conditional-access/reference-office-365-application-contents
- [S-126] Manage plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-manage-plugins
- [S-220] Release Notes for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/release-notes
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-231] Claude models from Anthropic in Microsoft Online Services: https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor
- [S-238] Enable Claude models only for Copilot experiences in Microsoft 365 apps: https://learn.microsoft.com/en-us/copilot/implement/copilot-anthropic-apps
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-312] Cowork network endpoints: https://learn.microsoft.com/en-us/copilot/cowork/cowork-network-endpoints
- [S-317] Choose a model for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-models
- [S-486] Configure Microsoft Copilot settings in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/copilot/implement/configure-copilot-admin-center
- [S-496] Message center FAQ: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-faq
- [S-499] Modern release options FAQ: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/release-options-faq
- [S-502] Modern Lifecycle Policy: https://learn.microsoft.com/en-us/lifecycle/policies/modern
