---
title: Roadmap planning
section: 10-roadmap-maturity
status: foundation
audience: [program lead, enterprise architect, platform owner, cost owner, security and compliance reviewer, AI council]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The workstream, roadmap item, and critical-path tables must stay with the horizon, duration, review, and communication rules so that a program lead can draft a gate-tied roadmap from one page.
---

# Roadmap planning

## Summary

This page is the home of six North Star defaults: workstream ownership, target stage, horizons, stage durations, roadmap review and change, and roadmap communication. The program lead keeps one rolling roadmap in which every item serves a stage criterion, so prerequisites in other workstreams start in time. Durations are planning estimates; a gate advances on evidence, never on elapsed time. Known Microsoft changes are planned in before they reach users. The roadmap tool is the organization's choice.

## Purpose and audience

The program lead builds and keeps the roadmap, the other workstream owners plan their items, and the AI council approves the roadmap and the target stages. Gate criteria live in [Stage criteria](./stage-criteria.md), the capability order in [Capabilities and controls](./capabilities-and-controls.md). Copilot Studio is out of scope.

## Key considerations

### Roadmap planning: workstreams and owners

North Star default, adjustable. Each workstream owner is accountable for its roadmap items and for the evidence clauses it owns in [Stage criteria](./stage-criteria.md); the program lead also owns the overall roadmap.

| Workstream | Owner | Sections | Evidence clauses owned |
|---|---|---|---|
| Licensing and cost | cost owner | 03 | Cost |
| Governance and extensibility | platform owner | 04, 06 | Governance, extensibility |
| Security and compliance | security and compliance reviewer | 05 | Security |
| Integration | enterprise architect | 08 | Integration |
| Adoption, measurement, and continuous evaluation | program lead | 07, 09, 11 | Adoption, measurement |

### Roadmap planning: roadmap items

Each gap from the [maturity assessment](./maturity-assessment.md) becomes a roadmap item: a capability or control, the stage criterion it serves, an owner (glossary role), a horizon, its dependencies, and a status (planned, in progress, done, held). Illustrative example for an organization entering the Controlled pilot, whose next gate is the Controlled pilot gate (from Controlled pilot to Production):

| Item | Workstream | Gate criterion served | Owner | Horizon | Depends on | Status |
|---|---|---|---|---|---|---|
| Pilot spending policy with alerts for `<pilot group>` | Licensing and cost | Controlled pilot cost clause | cost owner | Committed | `<pilot group>` created | in progress |
| `<pilot wave>` with an active champion per team | Adoption, measurement, and continuous evaluation | Controlled pilot adoption clause | program lead | Committed | Pilot spending policy; `<scenario>` baselines recorded | planned |

### Roadmap planning: horizons and target stage

North Star default, adjustable.

- **Horizons**: a rolling roadmap with the next quarter committed, the two quarters after it planned, and up to 18 months indicative. Items are tied to the next gates, and their dates move when a gate holds.
- **Target stage**: the organization and each business unit set a target stage, approved by the AI council and reviewed yearly. Scale is a valid end state; Agentic enterprise is pursued only where a value case ([Value measurement](../09-measurement-kpis/value-measurement.md)) and the risk appetite ([Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)) support it. The roadmap plans toward the target; reaching it is a target confirmed decision ([Sustain and revert](./sustain-and-revert.md)).

### Roadmap planning: typical stage durations

North Star default, adjustable. Planning estimates: Foundation 1 to 2 months; Controlled pilot 3 to 4 months; Production 3 to 6 months; Scale 6 to 12 months; Agentic enterprise ongoing, with a yearly review. A gate never advances because time has passed, and a stage that runs beyond its range is reviewed at the next quarterly steering review. The ranges fit the evidence windows of other sections: the 6 to 8 week pilot wave ([Adoption strategy](../07-adoption-change/adoption-strategy.md)) plus the outcome window in weeks 9 to 12 ([Value measurement](../09-measurement-kpis/value-measurement.md)) fit the Controlled pilot, and two monthly release cycles ([Release pipeline](../06-extensibility/release-pipeline.md)) fit Production. Microsoft publishes no program stage durations (verified 2026-11-24).

### Roadmap planning: critical-path dependencies

A dependent item doesn't start before its prerequisite is done; when a prerequisite slips, the dependent item and its gate date move.

| Before | After | Required by |
|---|---|---|
| Licensing groups and spending policies | A wave starts | [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md) |
| Spending policy group that selects Cowork | Cowork access, granted only through that policy [S-045] | [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md), [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md) |
| Oversharing remediation of the connected sources | Broad connector rollout | [Oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md), [Integration patterns](../08-integration-workflows/integration-patterns.md) |
| Network and identity runbooks verified | A wave starts | [Network runbook](../08-integration-workflows/network-runbook.md), [Identity runbook](../08-integration-workflows/identity-runbook.md) |
| Governance catalog live | Extensions published | [Publishing and catalog](../06-extensibility/publishing-and-catalog.md) |
| Baselines recorded | Go-live of a wave or scenario | [Value measurement](../09-measurement-kpis/value-measurement.md) |
| Foundation agent access test recorded | Agents reach pilot groups | [Capabilities and controls](./capabilities-and-controls.md) |

### Roadmap planning: review, change, and communication

North Star default, adjustable.

- **Review**: the roadmap is reviewed at the monthly program review and approved at the quarterly steering review ([Reviews and actions](../09-measurement-kpis/reviews-and-actions.md)).
- **Change**: changes from gate results ([Gate reviews](./gate-reviews.md)), Microsoft changes (section 11), and budget changes ([Credit budgeting and forecasting](../03-licensing-and-cost/credit-budgeting-and-forecasting.md)) are approved under the [section 04 decision rights](../04-governance-operating-model/decision-rights-and-forums.md) and recorded in the roadmap. Known upcoming Microsoft changes are planned in ahead of their release.
- **Communication**: the full roadmap goes to the AI council, workstream owners, and business-unit governance leads. All employees get a quarterly summary (current stage, capabilities coming next, the committed horizon only, no dates beyond the next quarter) through the section 07 channels ([Communication templates](../07-adoption-change/communication-templates.md)), alongside the section 09 quarterly results summary ([Measurement privacy](../09-measurement-kpis/measurement-privacy.md)).
- **Tool**: the roadmap tool is the organization's choice.

### Roadmap planning: planning ahead for Microsoft changes

- Message center gives at least 30 days' notice of changes that need admin action and tags major updates and deferred features [S-222]; other changes are now often posted on launch day [S-497], so section 11 [change intake](../11-continuous-evaluation/change-intake.md) also watches the Microsoft Copilot Roadmap.
- The Microsoft Copilot Roadmap lists features as in development, rolling out, or launched; its dates are estimates subject to change, and the rollout start reflects Standard release [S-487].
- The Microsoft 365 Copilot release notes describe a gradual rollout to a subset of users within a tenant before the whole organization [S-220].
- Section 11 [triages each change](../11-continuous-evaluation/change-intake.md) and flags major ones, which also lead to a targeted re-check ([Sustain and revert](./sustain-and-revert.md)); the program lead adds the planned items to the horizons, and the release audiences in [Capabilities and controls](./capabilities-and-controls.md) time the rollout.

### Roadmap planning: Microsoft adoption phases

How Microsoft's adoption phases relate to the stages is stated on the [overview](./index.md); neither phase model is mapped onto the stages. Microsoft's phase names differ (verified 2026-11-24): the adoption site and the Microsoft Learn Copilot contents use Plan, Implement, Adopt, Manage, and Improve (Improve/Extend on the adoption site) [S-494], while the Success Kit keeps Get ready, Onboard & engage, Deliver impact, and Extend & optimize [S-151].

## Recommendations

1. Turn every assessment gap into a roadmap item with a stage criterion, an owner, and a horizon.
2. Put critical-path prerequisites in the committed horizon, ahead of the items that depend on them.
3. Have the AI council approve a target stage for the organization and each business unit; Scale is a valid end state.
4. When a gate holds, move the dates; don't weaken the criteria.
5. Plan known Microsoft changes into the horizons before release, through section 11.
6. Share only the committed horizon with all employees.

## Diagrams

### D-10-11 – Workstreams, horizons, and critical path

**Tier**: generic

```mermaid
flowchart LR
  subgraph CO["Committed: next quarter"]
    C1["Licensing and cost: licensing groups and spending policies"]
    C2["Integration: network and identity runbooks verified"]
    C3["Measurement: baselines recorded"]
    C4["Security and compliance: oversharing remediation"]
    C5["Governance and extensibility: catalog live"]
  end
  subgraph PL["Planned: two quarters after"]
    P1["Adoption: wave go-live"]
    P2["Integration: broad connector rollout"]
    P3["Governance and extensibility: extensions published"]
  end
  subgraph IN["Indicative: up to 18 months"]
    I1["All workstreams: items for later gates"]
  end
  C1 ==> P1
  C2 ==> P1
  C3 ==> P1
  C4 ==> P2
  C5 ==> P3
  P1 ==> G{"Next gate"}
  P2 ==> G
  P3 ==> G
  G -->|"advance"| I1
  G -.->|"hold"| H["Item dates move; criteria stay"]
```

**Legend**: Outer boxes are the three horizons; rectangles are roadmap items, each named with its workstream; thick arrows are critical-path dependencies; the diamond is the next gate; the plain arrow is an advance and the dashed arrow a hold.

**Caption**: Supports deciding which items must sit in the committed horizon so that the next gate isn't held by a late prerequisite.

**Description**: In the committed horizon (next quarter), licensing groups and spending policies, verified network and identity runbooks, and recorded baselines come before the wave go-live in the planned horizon; oversharing remediation comes before the broad connector rollout; and the live catalog comes before extensions are published. The three planned items lead to the next gate. If the gate advances, items for later gates move up from the indicative horizon (up to 18 months); if it holds, item dates move and the criteria stay.

**Sources**: North Star design; no product facts.

### D-10-12 – Microsoft change intake into the roadmap

**Tier**: product-specific

![Diagram of Microsoft change intake into the roadmap: Message center and the Microsoft Copilot Roadmap feed the section 11 feature evaluation, together with the Microsoft 365 Copilot release notes; the evaluation flags major changes for the program lead, who adds items to the roadmap horizons; release preferences in the Microsoft 365 admin center, scoped by Microsoft Entra ID groups for the Frontier subset and pilot groups, time the rollout; the monthly program review prepares roadmap changes, the AI council approves them at the quarterly steering review, and employees get a quarterly summary.](./diagrams/roadmap-planning.drawio.svg)

**Steps**:

1. Message center announces changes at least 30 days ahead when admins must act.
2. The Microsoft Copilot Roadmap shows features in development, rolling out, or launched.
3. Section 11 evaluates each change and flags major changes.
4. The program lead adds planned items to the roadmap horizons.
5. Release preferences time the rollout: Frontier for the Frontier subset, Standard by default, Deferred where time is needed.
6. The monthly program review prepares roadmap changes.
7. The AI council approves the roadmap at the quarterly steering review.
8. Employees get the quarterly summary of the committed horizon.

**Legend**: Boundary boxes show Microsoft sources, the section 11 evaluation, the Microsoft 365 admin center, Microsoft Entra ID, and the program; numbered markers match the Steps list; the unnumbered arrow is the release notes input, and the dashed arrow shows the groups that scope the release audiences. Microsoft Entra icon [S-003]: Microsoft Entra ID. Microsoft 365 generic glyphs [S-002]: Globe for the Microsoft Copilot Roadmap and Document Bullet List for the release notes (no official icon), Flag for the roadmap (tool: the organization's choice), People for the program lead, Calendar Month for the monthly program review, People Team for the AI council, and Mail for the employees' quarterly summary. Labeled neutral shapes (no official icon): Message center, the release preferences of the Microsoft 365 admin center, and the section 11 feature evaluation.

**Caption**: Shows how a known Microsoft change reaches the roadmap before release, who approves the change, and how its rollout is timed and communicated.

**Description**: In the Microsoft box, Message center announces changes at least 30 days ahead when admins must act, and the Microsoft Copilot Roadmap shows features in development, rolling out, or launched; both feed the section 11 feature evaluation, as do the Microsoft 365 Copilot release notes. The evaluation flags major changes, and the program lead adds the planned items to the roadmap horizons. Release preferences in the Microsoft 365 admin center time the rollout: Frontier (preview, verified 2026-11-24) for the Frontier subset, Standard release by default, and Deferred release where the organization needs time; Microsoft Entra ID groups scope the Frontier subset and the pilot groups. The monthly program review prepares the roadmap changes, the AI council approves the roadmap at the quarterly steering review, and employees get a quarterly summary of the committed horizon.

**Sources**: [S-222], [S-487], [S-220], [S-223], [S-224], [S-002], [S-003]

## Security, governance, and measurement implications

- Every roadmap item serves a stage criterion, so no capability is planned ahead of its controls; enabling a capability before its stage goes through a section 04 exception or a scoped pilot ([Capabilities and controls](./capabilities-and-controls.md)).
- Roadmap changes follow the section 04 decision rights; gate results come from [Gate reviews](./gate-reviews.md), and KPI status from [Reviews and actions](../09-measurement-kpis/reviews-and-actions.md).
- The all-employee summary carries group-level information only ([Measurement privacy](../09-measurement-kpis/measurement-privacy.md)).

## Known limitations and status

- Microsoft-defined stage gates for Microsoft 365 Copilot rollouts: not documented by Microsoft (verified 2026-11-24); the stages and durations here are a North Star design.
- Microsoft Copilot Roadmap dates are estimates; items are removed once generally available, cancelled, or postponed (verified 2026-11-24) [S-487].
- Frontier is preview (verified 2026-11-24) [S-223]. Deferred release applies only to the services Microsoft lists; whether Standard or Deferred release governs Copilot Chat, agents, or Cowork is not documented by Microsoft (verified 2026-11-24). Deferred release and Frontier aren't available in government clouds [S-224].

## Deferred detail

- Deferred: Organization-specific roadmaps, target stages, and gate dates (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Roadmap and maturity overview](./index.md)
- [Stage criteria](./stage-criteria.md)
- [Maturity assessment](./maturity-assessment.md)
- [Gate reviews](./gate-reviews.md)
- [Capabilities and controls](./capabilities-and-controls.md)
- [Sustain and revert](./sustain-and-revert.md)
- [Adoption strategy](../07-adoption-change/adoption-strategy.md)
- [Reviews and actions](../09-measurement-kpis/reviews-and-actions.md)
- [Continuous evaluation and improvement](../11-continuous-evaluation/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-151] User Enablement Guide for Microsoft 365 Copilot (Copilot Success Kit): https://adoption.microsoft.com/files/copilot/3_UserEnablementGuide_Microsoft365Copilot.pptx
- [S-220] Release Notes for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/release-notes
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-487] Microsoft Copilot Roadmap: https://www.microsoft.com/en-us/microsoft-365/roadmap
- [S-494] Microsoft Copilot for IT admins – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/it-admins/
- [S-497] What's new in Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-updates
