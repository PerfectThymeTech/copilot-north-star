---
title: Roadmap and maturity
section: 10-roadmap-maturity
status: foundation
audience: [program lead, AI council, executive sponsor, enterprise architect, platform owner]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The overview carries the stage summary, the six principles, the indicative mapping to Microsoft's maturity model, the reading path for eight pages, and the role table, which readers need together before opening a subpage.
---

# Roadmap and maturity

## Summary

The organization reaches its North Star for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork in five maturity stages: Foundation, Controlled pilot, Production, Scale, and Agentic enterprise. Each stage ends with a stage gate, named by the stage it closes, where the AI council decides on an evidence pack, not on elapsed time. This section is the single home of the stage criteria, the assessment, gates and evidence packs, the roadmap, capabilities and controls by stage, federation, and re-checks and reverts; this overview routes readers to its eight pages. Copilot Studio is out of scope, and the commercial cloud is assumed. Microsoft Agent 365, Microsoft Purview, and Microsoft Entra are covered where they enable or evidence a stage.

## Purpose and audience

For program leads who run the assessment, roadmap, and evidence packs; the AI council and executive sponsor, who decide gates and accept residual risk; and enterprise architects and platform owners, who sequence integrations, capabilities, and controls. Terms are defined in the [glossary](../12-appendix/glossary.md).

## Key considerations

### Roadmap overview: the stages at a glance

The five stages and their gates are a North Star design; durations are planning estimates.

| Stage | Objective | Gate it ends with | Typical duration | Main capability unlocked |
|---|---|---|---|---|
| Foundation | [Agree taxonomy, risk tiers, architecture, and operating model; make data ready](./stage-criteria.md) | Foundation gate (Foundation to Controlled pilot) | [1–2 months](./roadmap-planning.md) | Copilot Chat for all employees; [agent access limited to the platform test group](./capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement); pay-as-you-go billing off |
| Controlled pilot | [Validate scenarios with named pilot groups](./stage-criteria.md) | Controlled pilot gate (Controlled pilot to Production) | [3–4 months](./roadmap-planning.md) | Microsoft 365 Copilot, agents, Cowork, connectors, and custom integrations for named pilot groups |
| Production | [Promote repeatable scenarios to a supported service](./stage-criteria.md) | Production gate (Production to Scale) | [3–6 months](./roadmap-planning.md) | The same capabilities, including [pay-as-you-go agents](./capabilities-and-controls.md#capabilities-and-controls-pay-as-you-go-billing-scope), for approved wave groups only |
| Scale | [Federate delivery across business units with reusable components](./stage-criteria.md) | Scale gate (Scale to Agentic enterprise), or target confirmed | [6–12 months](./roadmap-planning.md) | Organization-wide launch; business units deliver their own scenarios. [S04 User access](../04-governance-operating-model/agent-365-settings.md#agent-365-settings) widens to all users unless an external-publisher exception requires group access. |
| Agentic enterprise | [Delegate bounded multi-step work across systems with defined autonomy limits](./stage-criteria.md) | Agentic enterprise gate (target confirmed), then yearly assessment | [Ongoing, reviewed yearly](./roadmap-planning.md) | Unattended agent work (High tier) |

### Roadmap overview: principles

Each principle is defined, with its adjustable defaults, on the linked home page:

1. **Evidence, not elapsed time** ([gate reviews](./gate-reviews.md)).
2. **Controls before capability** ([capabilities and controls](./capabilities-and-controls.md)).
3. **One home for gate criteria** ([stage criteria](./stage-criteria.md)).
4. **Count from Foundation, never skip a gap** ([maturity assessment](./maturity-assessment.md)).
5. **The organization's stage caps every business unit** ([federation](./federation.md)).
6. **Re-check what changed, never repeat a full gate** ([sustain, re-check, and revert](./sustain-and-revert.md)).

### Roadmap overview: Microsoft's maturity model and adoption phases

Microsoft's Agentic AI adoption maturity model covers Microsoft Copilot experiences and agents: five levels (100 Initial, 200 Repeatable, 300 Defined, 400 Capable, 500 Efficient), assessed per pillar across five pillars (AI strategy and experience, business strategy, AI governance and security, technology and data, organization and culture). Microsoft advises against using it as a one-time assessment or scorecard [S-495]. No Microsoft 365 Copilot-specific maturity model exists (verified 2026-11-24).

North Star interpretation, indicative:

| Stage | Typical Microsoft level |
|---|---|
| Foundation | 100 to 200 |
| Controlled pilot | 200 |
| Production | 300 |
| Scale | 400 |
| Agentic enterprise | 400 to 500 |

Levels differ by pillar, and the Foundation gate already asks for some Level 300 traits, such as an executive sponsor and a formal strategy and governance model. The model may inform the target stage and the yearly assessment, never a gate criterion.

Microsoft's adoption phases are not stages: the North Star runs them inside each wave ([adoption strategy](../07-adoption-change/adoption-strategy.md)), and the five stages are the program-level gates.

### Roadmap overview: reading path

| Question | Page |
|---|---|
| What must be true to leave each stage? | [Stage criteria](./stage-criteria.md) |
| Which stage are we in, and what is missing? | [Maturity assessment](./maturity-assessment.md) |
| How is a gate decided and recorded? | [Gate reviews](./gate-reviews.md) |
| What goes into the evidence pack for the next gate? | [Evidence packs](./evidence-packs.md) |
| How do we build and keep the roadmap? | [Roadmap planning](./roadmap-planning.md) |
| When can we turn on write-capable connectors, and which controls must be on? | [Capabilities and controls](./capabilities-and-controls.md) |
| How does a new business unit join, and in which order do integrations roll out? | [Federation](./federation.md) |
| What happens after a critical agent incident or a major Microsoft change? | [Sustain, re-check, and revert](./sustain-and-revert.md) |

### Roadmap overview: roles

| Role | Does in section 10 |
|---|---|
| Executive sponsor | Sponsors the program; accepts each gate's overall residual risk |
| AI council | Approves target stages; decides placements, gates, conditions, and reverts |
| Program lead | Runs the assessment; assembles the organization's evidence packs; owns the roadmap |
| Workstream owners | Deliver their roadmap items and evidence clauses ([roadmap planning](./roadmap-planning.md)) |
| Business-unit governance leads | Assemble their unit's evidence from Scale ([federation](./federation.md)) |
| Security and compliance reviewer | Rates each gate's overall residual risk; owns the security and compliance workstream |

## Recommendations

1. Assess the current stage first, as a placement where Copilot already runs, then agree a target stage with the AI council ([maturity assessment](./maturity-assessment.md), [roadmap planning](./roadmap-planning.md)).
2. Record the Foundation agent access tenant test, and turn on later capabilities only at the stage the [capability unlock table](./capabilities-and-controls.md) names.
3. Build each gate's [evidence pack](./evidence-packs.md) from the producing pages in sections 03 to 09, and record every AI council decision, including holds.
4. Tie every roadmap item to a gate criterion and an owner, and plan known Microsoft changes in before they reach users.
5. After an incident or a major change, run a targeted re-check, not a full gate ([sustain, re-check, and revert](./sustain-and-revert.md)).

## Diagrams

### D-10-01 – Maturity path at a glance

**Tier**: generic

```mermaid
flowchart LR
  subgraph MP["Maturity path"]
    F["Foundation"] --> GF{"Foundation gate"}
    GF -->|advance| CP["Controlled pilot"]
    CP --> GC{"Controlled pilot gate"}
    GC -->|advance| P["Production"]
    P --> GP{"Production gate"}
    GP -->|advance| S["Scale"]
    S --> GS{"Scale gate"}
    GS -->|advance| A["Agentic enterprise"]
    A --> GA{"Agentic enterprise gate"}
  end
  GS -->|"Scale is the target"| TC(["Target confirmed"])
  GA -->|"exit criteria met"| TC
  TC -->|"yearly assessment"| TC
  MP -.->|"risk or planned trigger"| RC(["Targeted re-check"])
  RC -.->|"affected criteria evidenced again"| MP
```

**Legend**: Rectangles are maturity stages and diamonds are stage gates, each named by the stage it closes, inside the maturity path box. Rounded shapes are the target confirmed decision and the targeted re-check. Solid arrows lead from each stage to its gate and show gate results and the yearly assessment; dashed arrows are the re-check loop.

**Caption**: Supports explaining which gate closes which stage and how a stage is kept after its target is confirmed or after a trigger.

**Description**: The five stages run in order: Foundation, Controlled pilot, Production, Scale, and Agentic enterprise. Each stage ends with the gate that closes it: at the Foundation, Controlled pilot, Production, and Scale gates an advance moves to the next stage. When Scale is the target stage, the Scale gate ends in target confirmed instead; the Agentic enterprise gate ends in target confirmed when its exit criteria are met. After target confirmed, a yearly assessment checks the stage again. A risk or planned trigger at any stage starts a targeted re-check of only the affected criteria, which returns to the maturity path once they are evidenced again. Holds, conditions, and reverts are on the gate reviews and sustain, re-check, and revert pages.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md)); Microsoft's separate maturity model [S-484].

### D-10-02 – Roadmap landscape: Microsoft control planes and evidence sources

**Tier**: product-specific

![Diagram of the roadmap landscape in three boxes. Roadmap program: the roadmap, the AI council with the executive sponsor, and the evidence pack. Microsoft 365 tenant: Microsoft Entra ID, Microsoft Entra ID Governance, the Microsoft 365 admin center with agent access, spending policies, and release preferences, Microsoft Purview, and Microsoft Agent 365. Users: all employees, pilot groups, and waves, with Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork. Eight numbered steps run from the AI council through the roadmap and the tenant controls to the users, and back through group-level evidence to the evidence pack and the AI council.](./diagrams/roadmap-landscape.drawio.svg)

**Steps**:

1. The AI council sets the target stage and decides each gate.
2. The roadmap sequences the workstreams toward the next gate.
3. Microsoft Entra groups scope pilot groups and waves.
4. Admin center settings unlock capabilities by stage: agent access, Cowork through spending policies, release audiences.
5. Microsoft Purview and Microsoft Entra controls become mandatory by stage.
6. Microsoft Agent 365 registers agents and blocks them when needed.
7. The platforms produce group-level evidence for the pack.
8. The pack returns to the AI council for the gate decision.

**Legend**: Boxes are boundaries. Numbered markers follow the steps; step 5 has a marker on each source. Solid lines carry the steps; unnumbered lines branch from a numbered step: admin center settings reach all three experiences (step 4), and evidence from Microsoft Entra ID Governance and Microsoft Purview joins the step 7 line. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558]. The roadmap tool and the evidence pack store are the organization's choice.

**Caption**: Supports deciding which Microsoft control planes the roadmap changes before each gate and where the gate evidence comes from.

**Description**: The roadmap program holds the roadmap, the AI council with the executive sponsor, and the evidence pack. The AI council sets the target stage and decides each gate (step 1), and the roadmap sequences the workstreams toward the next gate (step 2). In the Microsoft 365 tenant, Microsoft Entra ID groups scope the pilot groups and waves (step 3). Microsoft 365 admin center settings unlock capabilities by stage: agent access, Cowork through spending policies that select it, and release preferences, including Frontier, for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork (step 4). Microsoft Purview controls, such as audit and data loss prevention, and Microsoft Entra controls, such as Conditional Access in Microsoft Entra ID and access reviews in Microsoft Entra ID Governance, become mandatory by stage (step 5). Microsoft Agent 365 registers agents and blocks them when needed (step 6). Microsoft Entra ID Governance, Microsoft Purview, and Microsoft Agent 365 produce group-level evidence, such as access review results, audit search results, and the registry export (step 7). The evidence pack returns to the AI council for the gate decision (step 8).

**Sources**: [S-087], [S-063], [S-045], [S-224], [S-223], [S-103], [S-101], [S-490], [S-202], [S-489], [S-488], [S-082], [S-086], [S-002], [S-003], [S-073], [S-558], [S-559]

## Security, governance, and measurement implications

- Gate decisions, target stages, and reverts follow the AI council's [decision rights](../04-governance-operating-model/decision-rights-and-forums.md); stage exceptions need an owner, rationale, and expiry ([exception template](../12-appendix/exception-template.md)).
- Each stage's mandatory controls include its section 05 [control baseline](../05-security-compliance-responsible-ai/control-baseline.md) controls, listed in [stage criteria](./stage-criteria.md).
- KPI definitions, thresholds, and the gate hold rule stay in section 09 ([targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md), [reviews and actions](../09-measurement-kpis/reviews-and-actions.md)); evidence packs follow the [measurement privacy](../09-measurement-kpis/measurement-privacy.md) rules.

## Known limitations and status

- Frontier is preview (verified 2026-11-24), without standard service level agreement or HIPAA Business Associate Agreement coverage; since 2026-03-29, newly published Frontier agents reach only Frontier-enrolled users [S-223].
- Release preferences (verified 2026-11-24): Deferred release covers listed services only; whether it or Standard release governs Copilot Chat, agents, or Cowork is not documented by Microsoft; Targeted release retires in January 2027 [S-224].
- Agent access (verified 2026-11-24): Microsoft doesn't document whether User access covers unlicensed Copilot Chat users and pay-as-you-go agents, or stops Agent Builder creation [S-087], [S-265]. Run the separate [Foundation access](./capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement) and [Production billing](./capabilities-and-controls.md#capabilities-and-controls-pay-as-you-go-billing-scope) tests before widening their respective scopes.
- Licensing (verified 2026-11-24): Microsoft Agent 365 is generally available for the commercial segment, per user [S-024]; its registry and block come with the Microsoft cloud subscription, while risk signals need Agent 365 or Microsoft 365 E7 [S-081], [S-082]. Conditional Access needs Microsoft Entra ID P1 [S-465], access reviews Microsoft Entra ID Governance or Microsoft Entra Suite [S-202], and Cowork a Microsoft 365 Copilot license with usage-based billing [S-045], [S-006]. Prices are in [licensing and cost](../03-licensing-and-cost/index.md).
- Microsoft's adoption phase names differ between its adoption site and the Success Kit decks [S-151] (verified 2026-11-24; details on [roadmap planning](./roadmap-planning.md)); section 07 keeps its mapping.
- Government and sovereign clouds: the readiness report, Deferred release, and Frontier aren't available in government clouds [S-157], [S-224].

## Deferred detail

- Sample evidence pack templates per gate: covered in [Evidence packs](./evidence-packs.md).
- Thresholds per KPI, stage, and risk tier: [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md).
- Calendar-based rollout plans: wave calendar template in [Adoption strategy](../07-adoption-change/adoption-strategy.md); plans for a specific organization stay out of scope
- Deferred: Organization-specific roadmaps, target stages, and gate dates (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Governance and operating model](../04-governance-operating-model/index.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Adoption and change management](../07-adoption-change/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Continuous evaluation and improvement](../11-continuous-evaluation/index.md)
- [Target architecture](../02-target-architecture/index.md)

## References

- [S-484] Introduction to the Agentic AI adoption maturity model: https://learn.microsoft.com/en-us/agents/adoption-maturity-model/
- [S-495] How to use the agentic AI adoption maturity model: https://learn.microsoft.com/en-us/agents/adoption-maturity-model/maturity-model-how-to-use
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-265] Share and manage agents built in Agent Builder: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/agent-builder-share-manage-agents
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-465] Conditional Access insights and reporting workbook: https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-conditional-access-insights-reporting
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-151] User Enablement Guide for Microsoft 365 Copilot (Copilot Success Kit): https://adoption.microsoft.com/files/copilot/3_UserEnablementGuide_Microsoft365Copilot.pptx
- [S-157] Microsoft Copilot Readiness Report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-readiness
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-490] Conditional Access report-only mode and policy insights: https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-report-only
- [S-489] Create and manage downloadable access review history report: https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-downloadable-review-history
- [S-488] Search the audit log: https://learn.microsoft.com/en-us/purview/audit-search
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
