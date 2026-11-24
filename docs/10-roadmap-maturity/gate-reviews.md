---
title: Gate reviews
section: 10-roadmap-maturity
status: foundation
audience: [AI council, executive sponsor, program lead, security and compliance reviewer, business-unit governance lead]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The page is the single home of gate names, gate scope, decision options, conditional advance, and gate risk acceptance, and keeps the decision options and decision record tables together so one reading leads from an evidence pack to a recorded gate result.
---

# Gate reviews

## Summary

A stage gate is the review at which the AI council decides a maturity stage on an evidence pack. This page is the home of five North Star defaults: gate names, gate scope (what a gate checks), the seven decision options, conditional advance, and gate risk acceptance. It also gives the gate process and the decision record. The section 09 gate hold rule and its release path apply at every gate and are linked, not restated. Criteria: [Stage criteria](./stage-criteria.md); pack templates: [Evidence packs](./evidence-packs.md).

## Purpose and audience

The AI council decides gates, and the executive sponsor accepts each gate's residual risk; Microsoft's agents center of excellence guidance also lists an executive sponsor role [S-094]. The program lead, or the business-unit governance lead for a business unit, prepares the gate, and the security and compliance reviewer rates its risk. Copilot Studio is out of scope.

## Key considerations

### Gate reviews: gate names

North Star default, adjustable: a gate takes the name of the stage it closes and checks that stage's exit criteria. Pages write a gate in full at its first mention.

| Gate | From | To |
|---|---|---|
| The Foundation gate | Foundation | Controlled pilot |
| The Controlled pilot gate | Controlled pilot | Production |
| The Production gate | Production | Scale |
| The Scale gate | Scale | Agentic enterprise |
| The Agentic enterprise gate | Agentic enterprise | No next stage (target confirmed) |

A business-unit gate keeps the name and adds the unit, for example "the Controlled pilot gate for `<business unit>`".

### Gate reviews: gate scope

North Star default, adjustable: a gate checks the exit criteria and mandatory controls of the stage it closes, plus the mandatory controls of all earlier stages. Other exit criteria of passed stages are not checked again. Criteria, levels, and classes: [Stage criteria](./stage-criteria.md). Placement uses the scope in [Maturity assessment](./maturity-assessment.md); target confirmed uses the scope in [Sustain and revert](./sustain-and-revert.md).

### Gate reviews: process

1. **Assemble**: after the [maturity assessment](./maturity-assessment.md), the program lead (the business-unit governance lead for a unit) assembles the evidence pack.
2. **Prepare**: the monthly program review checks the pack and the named KPI statuses ([Reviews and actions](../09-measurement-kpis/reviews-and-actions.md)).
3. **Rate**: the security and compliance reviewer rates the gate's overall residual risk.
4. **Decide**: the AI council decides at the quarterly steering review, or at an extra review when the evidence is ready; it decides every gate, including business-unit gates and fast tracks, without delegation ([Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md), [Federation](./federation.md)).
5. **Record**: the result goes into the decision record (below).
6. **Apply**: after an advance, the platform team widens groups and settings per the [capability unlock table](./capabilities-and-controls.md); after a hold, roadmap dates move ([Roadmap planning](./roadmap-planning.md)).

- Edge case: when the executive sponsor or the AI council changes, decision rights are confirmed again under section 04 before the next gate ([Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)).

### Gate reviews: decision options

North Star default, adjustable.

| Result | When | What changes | Record |
|---|---|---|---|
| Placement | Organization started without the North Star | Stage set by the [placement rule](./maturity-assessment.md) | Placed stage; later criteria already met |
| Advance | All criteria in gate scope met or confirmed not applicable; section 09 rule allows it | Next stage; its mandatory controls apply | KPI status; risk acceptance |
| Advance with conditions | Only criteria of class "other" unmet | Next stage; conditions tracked quarterly | Each gate condition |
| Hold | Mandatory control or control criterion unmet, conditions not accepted, or section 09 hold rule | Stage unchanged; roadmap dates move | Gaps, owners, release path |
| Target confirmed | All exit criteria of the target stage met | No stage change; [sustain checks](./sustain-and-revert.md) start | Target stage confirmed |
| Scoped revert | Problem after the stage is reached, in one capability or business unit | Capability withdrawn or narrowed, or unit moved back ([Sustain and revert](./sustain-and-revert.md)) | Scope, trigger, path back |
| Organization revert | The [revert rule](./sustain-and-revert.md) is met | Organization back one stage; unit stages capped | Unit stages, path back |

### Gate reviews: conditional advance

North Star default, adjustable: an unmet exit criterion that is neither a mandatory control nor a control criterion (security and compliance, reliability, governance) allows the AI council to advance with a gate condition: the criterion, an owner, and a due date of at most one quarter. Conditions are tracked at each quarterly steering review. A condition unmet at its due date is a risk trigger for a targeted re-check ([Sustain and revert](./sustain-and-revert.md)). Mandatory controls and control criteria are never conditional.

### Gate reviews: gate risk acceptance

North Star default, adjustable, for organization and business-unit gates alike:

- each business owner's existing section 04 risk acceptance for their scenarios ([Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)) is linked in the pack and stays valid until changed;
- the security and compliance reviewer rates the overall residual risk of the gate;
- the executive sponsor accepts it in the gate decision.

### Gate reviews: gate hold

The [section 09 gate hold rule](../09-measurement-kpis/reviews-and-actions.md) applies at every gate, with its release path through a time-limited section 04 exception ([Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)). Illustrative example: at the Controlled pilot gate, from Controlled pilot to Production, one control KPI has no data, so the gate holds under that rule even when every other item is met; it is released before recovery only through a time-limited section 04 exception.

### Gate reviews: decision record

The AI council decision record (tool: the organization's choice) keeps for each gate:

| Field | Content |
|---|---|
| Gate and scope | Gate name; organization or business unit |
| Result | One of the seven decision options, with the recorded rationale |
| Named KPI status | From the KPI extract, under the section 09 gate hold rule |
| Conditions | Criterion (class "other" only), owner, due date of at most one quarter |
| Not-applicable confirmations | Criterion, inventory proof, reason |
| Residual risk | Rating by the security and compliance reviewer; acceptance by the executive sponsor |
| Business-unit stages set | At the organization's Production gate, an organization revert, or the return |
| Release path | For a hold: the section 09 release path through a time-limited section 04 exception |
| Record | Link to the evidence pack; changes to the model also go to the [decision log](../12-appendix/decision-log.md) |

### Gate reviews: Microsoft context

Microsoft's Cowork implementation guidance pilots each workflow against a charter (scope, window, baseline, thresholds, decision), ends it with a go, hold, or pivot decision, and records accepted risks with the people authorized to accept them [S-284] (verified 2026-11-24). These decisions run inside a wave for each Cowork workflow and feed the integration and adoption evidence; they are not stage gates.

## Recommendations

1. Hold gate reviews at the quarterly steering review, and call an extra review only when the pack is complete.
2. Check the gate scope before the review: the closing stage's exit criteria and mandatory controls, plus earlier stages' mandatory controls.
3. Advance with conditions only for "other" criteria, and review every open condition at each steering review.
4. Have the security and compliance reviewer rate residual risk before the meeting, so the executive sponsor accepts it in the decision.
5. Record every result, including holds and target confirmed, and log model changes in the decision log.

## Diagrams

### D-10-07 – Gate decision flow

**Tier**: generic

```mermaid
flowchart TD
  F["Organization started without the North Star"] -->|"first assessment, all stages"| PL["Placement"]
  P["Evidence pack for the gate"] --> H{"Section 09 gate hold rule triggered?"}
  H -->|"yes"| HO["Hold"]
  H -->|"no"| C{"Exit criteria and mandatory controls in gate scope met?"}
  C -->|"all met, next stage"| A["Advance"]
  C -->|"all met, target stage"| TC["Target confirmed"]
  C -->|"only 'other' criteria unmet, conditions accepted"| AC["Advance with conditions"]
  C -->|"only 'other' criteria unmet, conditions not accepted"| HO
  C -->|"mandatory control or control criterion unmet"| HO
  HO -.->|"release path (section 09)"| A
  S["Stage reached"] --> PR{"Problem after the stage?"}
  PR -->|"one capability or business unit"| SR["Scoped revert"]
  PR -->|"revert rule met"| OR["Organization revert"]
```

**Legend**: Rectangles are inputs and the seven decision results; diamonds are checks; labeled arrows give the condition; the dashed arrow is the release path of the section 09 gate hold rule.

**Caption**: Supports the AI council in choosing one of the seven gate results from the evidence pack.

**Description**: An organization that started without the North Star gets a placement after a first assessment of all stages. For any other gate, the evidence pack is first checked against the section 09 gate hold rule; if it is triggered, the gate holds. Otherwise the council checks the exit criteria and mandatory controls in the gate scope. If all are met, the stage advances, or, at the target stage, the target is confirmed. If only "other" criteria are unmet, the council advances with conditions or holds. If a mandatory control or control criterion is unmet, the gate holds. A held gate can advance only through the section 09 release path. After a stage is reached, a problem leads to a scoped revert of one capability or business unit, or an organization revert when the revert rule is met.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-108); no product facts.

### D-10-08 – Gate forums and records

**Tier**: product-specific

![Diagram of gate forums and records: in the program box, the program lead assembles the evidence pack in the evidence pack store, and the monthly program review prepares the gate; in the AI council box, the security and compliance reviewer rates residual risk, the AI council decides with the executive sponsor accepting the residual risk, and the decision record links the section 04 exception for a held gate and the section 12 decision log for model changes; in the Microsoft 365 tenant box, Microsoft Entra ID pilot and wave groups widen after an advance and scope the Microsoft 365 admin center settings for agent access, spending policies, and release preferences.](./diagrams/gate-reviews.drawio.svg)

**Steps**:

1. The program lead assembles the evidence pack.
2. The monthly program review prepares the gate.
3. The security and compliance reviewer rates the residual risk.
4. The AI council decides at the quarterly steering review or an extra review; the executive sponsor accepts the residual risk.
5. The decision record keeps the result, conditions, and not-applicable confirmations.
6. A held gate is released before recovery only through a time-limited section 04 exception.
7. After an advance, Microsoft Entra groups and admin center settings widen per the capability unlock table.
8. Changes to the model go to the section 12 decision log.

**Legend**: Boundary boxes show the program, the AI council with its records, and the Microsoft 365 tenant; numbered markers match the Steps list; the unnumbered arrows show the executive sponsor's acceptance within the decision and Microsoft Entra groups scoping the admin center settings. Official Microsoft Entra icon for Microsoft Entra ID [S-003]. Microsoft 365 generic glyphs [S-002]: People for the program lead, the security and compliance reviewer, and the executive sponsor; Calendar Month for the monthly program review; Clipboard Task List for the evidence pack; People Team for the AI council; Document Bullet List for the decision record; Lock Shield for the section 04 exception. Icon gaps: the Microsoft 365 admin center has no official icon and is a labeled neutral shape; the evidence pack store (the organization's choice) is a labeled dashed box; the section 12 decision log is a labeled neutral shape.

**Caption**: Shows who prepares, rates, decides, and records a stage gate, and which Microsoft 365 settings change after an advance.

**Description**: In the program box, the program lead, or the business-unit governance lead for a unit, assembles the evidence pack in the evidence pack store, which is the organization's choice, and the monthly program review prepares the gate. In the AI council box, the security and compliance reviewer rates the residual risk, and the AI council decides at the quarterly steering review or an extra review, with the executive sponsor accepting the residual risk. The decision record keeps the result, conditions, and not-applicable confirmations; it links a time-limited section 04 exception when a held gate is released before recovery, and model changes go to the section 12 decision log. In the Microsoft 365 tenant box, after an advance, Microsoft Entra ID pilot and wave groups widen per the capability unlock table; these groups scope the Microsoft 365 admin center settings for agent access [S-087], spending policies that grant Cowork access [S-063], [S-045], and release preferences [S-224].

**Sources**: [S-002], [S-003], [S-045], [S-063], [S-087], [S-224]

## Security, governance, and measurement implications

- Gate decisions follow section 04 decision rights and separation of duties; the AI council never delegates a gate ([Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)).
- Packs and decision records hold group-level data only and follow the pack retention rule ([Evidence packs](./evidence-packs.md)).
- Gate-release exceptions sit in the exception register, so an overdue one shows in GOV-O ([KPI catalog](../09-measurement-kpis/kpi-catalog.md)).
- Licenses for the capabilities and settings widened after an advance: [Capabilities and controls](./capabilities-and-controls.md) and [Licensing and cost](../03-licensing-and-cost/index.md).

## Known limitations and status

All verified 2026-11-24.

- Microsoft-defined stage gates for Microsoft 365 Copilot or Copilot Chat rollouts: not documented by Microsoft; the five gates are a North Star design.
- The unified Release preferences page in the Microsoft 365 admin center is rolling out from mid-November 2026; Deferred release isn't available in government clouds [S-224].

## Deferred detail

- Deferred: Organization-specific AI council templates and meeting records (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Roadmap and maturity overview](./index.md)
- [Stage criteria](./stage-criteria.md)
- [Maturity assessment](./maturity-assessment.md)
- [Evidence packs](./evidence-packs.md)
- [Capabilities and controls](./capabilities-and-controls.md)
- [Sustain and revert](./sustain-and-revert.md)
- [Reviews and actions](../09-measurement-kpis/reviews-and-actions.md)
- [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)
- [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-094] Define roles, responsibilities, and decision rights: https://learn.microsoft.com/en-us/agents/center-of-excellence/roles-responsibilities
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-284] Pilot, decide, and operate a Copilot Cowork workflow: https://learn.microsoft.com/en-us/copilot/cowork/guidance/pilot-decide-operate
