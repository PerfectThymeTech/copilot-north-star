---
title: Sustain, re-check, and revert
section: 10-roadmap-maturity
status: foundation
audience: [AI council, program lead, security and compliance reviewer, platform owner, operations and support]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The page is the single home of the sustain, re-check, and revert defaults and keeps triggers, revert controls with licenses, and the critical incident case together.
---

# Sustain, re-check, and revert

## Summary

This page homes the North Star defaults for after a stage is reached: target reached, re-check triggers, the major Microsoft change and policy change tests, the revert rule, the path back, and business-unit stages in an organization revert. Risk triggers get an extra AI council review within 10 business days; planned triggers go to the quarterly steering review. A targeted re-check covers only the affected criteria and controls. A problem holds the next gate, a scoped revert comes first, and an organization revert follows only an organization-wide control failure beyond its section 05 containment target.

## Purpose and audience

The AI council decides holds, reverts, and returns; the program lead runs targeted re-checks; operations and support and the platform owner apply the controls; the security and compliance reviewer leads the investigation. Forums: [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md). Copilot Studio is out of scope.

## Key considerations

### Sustain and revert: target reached

North Star default, adjustable. The target stage ([Roadmap planning](./roadmap-planning.md)) is reached when the AI council confirms all its exit criteria are met (met or confirmed not applicable): a target confirmed decision ([Gate reviews](./gate-reviews.md)) that doesn't advance the stage, for Scale as an end state and for Agentic enterprise. Then the yearly [assessment](./maturity-assessment.md) checks the target stage's exit criteria plus all mandatory controls; a failed mandatory control is a risk trigger, and another unmet criterion becomes a roadmap item due by the next yearly review. A target raised later reopens that stage's gate as the next gate.

Agentic enterprise is sustained through an annual stage review, quarterly High-tier [recertification](../04-governance-operating-model/agent-and-extension-lifecycle.md), [continuous evaluation](../11-continuous-evaluation/quality-evaluation.md), and the autonomy limits in [Capabilities and controls](./capabilities-and-controls.md).

### Sustain and revert: re-check triggers

North Star default, adjustable.

| Trigger | Type | Forum | Deadline | Criteria re-checked |
|---|---|---|---|---|
| [Critical incident](../05-security-compliance-responsible-ai/incident-response.md) | Risk | Extra AI council review | 10 business days | Criteria and controls it touched |
| Failed mandatory control | Risk | As above | As above | That control and dependent criteria |
| Control KPI in act or without data ([status](../09-measurement-kpis/targets-and-thresholds.md)) | Risk | As above | As above | The KPI's clause and controls |
| Gate condition unmet at its due date | Risk | As above | As above | Its criterion |
| New mandatory control unmet after one quarter | Risk | As above | As above | That control |
| Major Microsoft change | Planned | Monthly program review prepares; quarterly steering review decides | Next steering review, before rollout | Controls and criteria it alters |
| Policy change | Planned | As above | Next steering review | Controls and criteria it alters |
| Expired exception | Planned | As above | Next steering review | What it covered |

A passed stage never repeats its full gate.

### Sustain and revert: change tests

North Star default, adjustable.

- **Major Microsoft change**: the section 11 feature evaluation finds it changes a mandatory control of the current stage, where data is processed or stored, the model provider behind Copilot or Cowork, or the autonomy an agent can reach (for example a new unattended capability); other changes follow section 11 only. Major changes are planned in ahead through section 11 monitoring and the release audiences ([Capabilities and controls](./capabilities-and-controls.md)).
- **Policy change**: a change to the [policy catalog](../04-governance-operating-model/policy-framework.md), or a new legal or regulatory obligation ([Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md)), that alters a mandatory control or gate criterion of the current or a passed stage; other policy changes follow the section 04 policy lifecycle only.

### Sustain and revert: revert rule

North Star default, adjustable. A problem after a stage is reached holds the next gate by default, and the affected capability or business unit is withdrawn or narrowed first (a scoped revert). The organization's stage is reverted only when a mandatory control of the current stage fails organization-wide and isn't restored within its containment target ([Incident response](../05-security-compliance-responsible-ai/incident-response.md), for example 4 hours for a Critical incident). The AI council decides every revert. A hold caused by a license or budget freeze is not a revert.

Business-unit stages in an organization revert (North Star default, adjustable): units above the new organization stage drop to it; others keep their stage. When the organization returns, each unit regains its earlier stage once the program lead confirms its unit criteria, recorded by the AI council in the same decision ([Federation](./federation.md)).

### Sustain and revert: path back

North Star default, adjustable. The failed criteria and the controls affected by the incident are evidenced again, with the corrective action closed; the program lead confirms that the other exit criteria are still met; the AI council decides the return at an extra review or the next quarterly steering review, without repeating the full gate. Evidence age: [Evidence packs](./evidence-packs.md).

### Sustain and revert: revert actions

| Scope | When | Microsoft control | Communication | Path back |
|---|---|---|---|---|
| One agent | Incident or failed control | Agent 365 block (admin center: Agents > All agents) [S-086]; disable its Microsoft Entra agent identity, where it has one, and revoke or rotate credentials [S-374] | Owner and users | New section 04 approval, then unblock |
| Agents for a group | Risk beyond one agent | User access narrowed to "Specific users or groups" [S-087], or the agent's "Available to" narrowed [S-382] | Affected groups | Widened after the re-check |
| Cowork | Cowork incident or failed control | Users removed from every spending policy that includes Cowork [S-045] | Affected users | Users added back |
| Pay-as-you-go agents | Incident or failed control | Billing policy disconnected or its group narrowed; users lose metered agents [S-492] | Affected users | Policy reconnected |
| Business unit | Unit control failure or failed [fast track](./federation.md) check | Waves paused ([Adoption strategy](../07-adoption-change/adoption-strategy.md)); unit groups narrowed as above | Business-unit governance lead | Path back; AI council sets unit stage |
| Organization | Mandatory control failed organization-wide beyond containment | Current-stage capabilities narrowed to the previous stage's audiences as above; waves paused | All employees | Path back; unit stages restored |

A blocked agent can't be installed or used and is removed where installed [S-382]. Blocking a SharePoint or Microsoft Foundry agent affects only Copilot Chat, and blocking doesn't necessarily revoke connected-service permissions or credentials [S-086], hence the identity step. Messages use the section 07 [channels](../07-adoption-change/communication-templates.md).

Licenses (prices: [Licensing and cost](../03-licensing-and-cost/index.md)): the Agent 365 block is a core capability included with the Microsoft cloud subscription; Agent 365 risk signals need Microsoft 365 E7 or Agent 365 [S-081], [S-082]. Microsoft Entra Agent ID is available to all Microsoft Entra customers; Entra security features for agents need Agent 365 [S-116]. Cowork needs a Microsoft 365 Copilot license and usage-based billing [S-045], [S-006]; pay-as-you-go agents need an Azure subscription billing policy [S-066], [S-492]. Purview Audit (Standard) keeps records 180 days; Audit (Premium) keeps Copilot records 180 days by default, up to one year with a retention policy [S-103], [S-454].

### Sustain and revert: critical agent incident at Scale

Illustrative example: at Scale, `<agent name>`, a High-tier agent with write actions, sends sensitive data outside the organization.

1. Operations and support contain it within the section 05 Critical target: Agent 365 block, agent identity disabled, credentials revoked, including in the connected service.
2. Within 10 business days the AI council holds the Scale gate (the gate from Scale to Agentic enterprise), or the stage if Scale is the confirmed target, and decides a scoped revert: the agent stays blocked.
3. No organization revert: only one agent failed. That would need a mandatory control, such as audit or Conditional Access for all users, failing organization-wide beyond its containment target.
4. The targeted re-check covers the failed criteria and affected controls, for example incident containment, the agent's tier approval and recertification, and SEC-O.
5. Path back: corrective action closed, those items evidenced again, other Scale exit criteria confirmed by the program lead; the AI council decides the return without a full gate, and the agent needs a new section 04 approval.

## Recommendations

1. Put the revert actions in the section 05 containment runbook, with the identity and credential step after every agent block.
2. Test agent block and Cowork access removal yearly, recording how long each takes to take effect.
3. Plan major Microsoft changes into the roadmap so their re-checks finish before rollout.
4. Record every trigger, re-check, revert, and return in the AI council decision record (tool: the organization's choice).

## Diagrams

### D-10-17 – Re-check and revert flow

**Tier**: generic

```mermaid
flowchart TD
  T["Trigger"] --> K{"Risk or planned?"}
  K -->|"risk"| R["Extra AI council review within 10 business days"]
  K -->|"planned"| P["Prepared at the monthly program review, decided at the quarterly steering review"]
  R --> C["Targeted re-check of the affected criteria and controls"]
  P --> C
  C --> M{"Criteria met?"}
  M -->|"met"| H["Stage holds"]
  M -->|"not met"| D{"AI council decision"}
  D -->|"default"| G["Hold the next gate"]
  D -->|"capability or business unit affected"| S["Scoped revert"]
  D -->|"mandatory control failed organization-wide beyond containment"| O["Organization revert"]
  G --> B["Path back: failed criteria evidenced again, corrective action closed"]
  S --> B
  O --> B
  B -->|"AI council decides the return, no full gate"| H
```

**Legend**: Rectangles are reviews, checks, and outcomes; diamonds are decisions; labeled arrows give the condition.

**Caption**: Supports deciding, after a trigger, which forum reviews it, what is re-checked, and whether the stage holds, a scope is reverted, or the organization reverts.

**Description**: A trigger is either a risk trigger, which gets an extra AI council review within 10 business days, or a planned trigger, prepared at the monthly program review and decided at the quarterly steering review. Both lead to a targeted re-check of only the affected criteria and controls. If they are met, the stage holds. If not, the AI council decides: by default the next gate holds; a scoped revert withdraws an affected capability or business unit; an organization revert happens only when a mandatory control failed organization-wide beyond its containment target. Each result leads to the path back, where the failed criteria are evidenced again with the corrective action closed, and the AI council decides the return without a full gate.

**Sources**: North Star design; no product facts.

### D-10-18 – Revert controls in Microsoft products

**Tier**: product-specific

![Diagram of revert controls: a risk signal from the Microsoft Agent 365 registry or an incident report reaches operations and support, who block the agent in the Microsoft 365 admin center, disable its agent identity and revoke credentials in Microsoft Entra ID, and narrow Cowork spending policies and the pay-as-you-go billing policy; Microsoft Purview audit supports the investigation; the AI council decides hold, scoped revert, or organization revert and applies it through User access and per-agent availability and paused wave groups; employees are informed through section 07 channels, and a targeted re-check leads to the path back.](./diagrams/sustain-and-revert.drawio.svg)

**Steps**:

1. A risk signal or incident report reaches operations and support.
2. The agent is blocked in the admin center.
3. Its agent identity is disabled and its credentials are revoked in Microsoft Entra.
4. Cowork access or metered agents are narrowed through spending and billing policies where affected.
5. Purview audit supports the section 05 investigation.
6. The AI council decides hold, scoped revert, or organization revert within 10 business days.
7. Employees are informed through the section 07 channels.
8. The targeted re-check evidences the failed criteria, and the AI council decides the return.

**Legend**: Boundary boxes show Microsoft Agent 365, operations and support, the Microsoft 365 admin center, Microsoft Entra ID, Microsoft Purview, and the program; numbered markers match the Steps list, and markers 4 and 6 each appear on two connectors; the unnumbered arrow continues step 8. Official Microsoft Agent 365 icon from the Power Platform set [S-073] and Microsoft Entra ID icon [S-003]. Microsoft 365 generic glyphs [S-002]: Person for the responder, Dismiss Circle for the agent block, Settings for User access and per-agent availability, Wallet Credit Card for spending policies, Payment for the pay-as-you-go billing policy, People for wave groups, People Team for the AI council, Mail for communication, Arrow Sync for the targeted re-check, and Checkmark Circle for the path back. The Microsoft 365 admin center and Microsoft Purview have no official icon: the admin center is a labeled boundary box, and Purview audit is a labeled neutral shape.

**Caption**: Shows which Microsoft control withdraws or narrows each capability in a revert, and where the investigation, decision, communication, and return happen.

**Description**: A risk signal from the Microsoft Agent 365 registry, or an incident report, reaches operations and support. In the Microsoft 365 admin center they block the agent, and in Microsoft Entra ID they disable its agent identity and revoke its credentials, because blocking doesn't revoke connected-service permissions or credentials. Where Cowork or metered agents are affected, they narrow the spending policies that include Cowork and the pay-as-you-go billing policy. Microsoft Purview audit supports the section 05 investigation and informs the AI council, which decides hold, scoped revert, or organization revert within 10 business days and applies it by narrowing User access or per-agent availability and pausing wave groups. Employees are informed through the section 07 channels. A targeted re-check evidences the failed criteria, and the AI council decides the return on the path back.

**Sources**: [S-002], [S-003], [S-073], [S-086], [S-374], [S-087], [S-382], [S-045], [S-492], [S-082], [S-103]

## Security, governance, and measurement implications

- Containment within target is measured in SEC-O ([KPI catalog](../09-measurement-kpis/kpi-catalog.md)); the gate hold rule is in [Reviews and actions](../09-measurement-kpis/reviews-and-actions.md).
- A held gate is released before recovery only through a time-limited [exception](../04-governance-operating-model/approvals-and-exceptions.md); its expiry is a planned trigger.
- Re-check evidence is group-level only; audit records stay in Microsoft Purview.

## Known limitations and status

- The time for an agent block to take effect is not documented by Microsoft (verified 2026-11-24); Microsoft says a risky agent can be blocked "right away" [S-024]. Containment tests measure it.
- Researcher and Analyst sit outside agent settings [S-083], yet the lifecycle actions page says to block them [S-086] (inconsistency, verified 2026-11-24).
- The Cowork entry in agent settings has no effect on Cowork access [S-006].

## Deferred detail

- Covered in [Change intake](../11-continuous-evaluation/change-intake.md) and [Adoption decisions](../11-continuous-evaluation/adoption-decisions.md).
- Deferred: Organization-specific revert runbooks (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Roadmap and maturity overview](./index.md)
- [Stage criteria](./stage-criteria.md)
- [Gate reviews](./gate-reviews.md)
- [Evidence packs](./evidence-packs.md)
- [Incident response](../05-security-compliance-responsible-ai/incident-response.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-066] Microsoft Copilot pay-as-you-go overview: https://learn.microsoft.com/en-us/copilot/plan/pay-as-you-go-overview
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-083] Manage agents in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-copilot-agents-integrated-apps
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-116] What is Microsoft Entra Agent ID?: https://learn.microsoft.com/en-us/entra/agent-id/what-is-microsoft-entra-agent-id
- [S-374] Manage agent identities in your organization: https://learn.microsoft.com/en-us/entra/agent-id/manage-agent-identities-admin
- [S-382] Agent details in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-details
- [S-454] Manage audit log retention policies: https://learn.microsoft.com/en-us/purview/audit-log-retention-policies
- [S-492] Configure pay-as-you-go billing for Copilot in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-365/commerce/services/pay-as-you-go-setup-copilot
