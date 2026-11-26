---
title: Operations, governance, and adoption
section: 02-target-architecture
status: foundation
audience: [program lead, platform owner, AI council, cost owner, enterprise architect]
last-reviewed: 2026-11-26
diagram-style: reference
length-justification: The program functions table links all forty pages of the six program sections, so a reader reaches the detail of every function from one table.
---

# Operations, governance, and adoption

## Summary

This page shows the program around the platform: six [program functions](../12-appendix/glossary.md) that fund, govern, adopt, measure, advance, and keep current the seven architecture components. For each function, it names the owning section, the roles, the components the function acts on, and the pages that hold its detail. Thresholds, decision rights, stage criteria, KPI definitions, and procedures stay on those pages. The page also states the currency rule that keeps section 02 aligned with sections 03 to 11 as Microsoft and the program change.

## Purpose and audience

The program lead uses this page to see which function owns which part of the program, and where its detail lives. The platform owner and the AI council see which forums and processes act on the Control plane and on Microsoft changes. The cost owner finds the cost management cycle. The enterprise architect checks that every component has a function that runs it, and applies the currency rule when a section changes.

## Key considerations

### Operations, governance, and adoption: program functions

Roles are the [glossary roles](../12-appendix/glossary.md). Each function's cadence, decision rights, and procedures are on its linked pages.

| Program function | Section | Roles | Acts on | Detail |
|---|---|---|---|---|
| Cost management cycle | [03](../03-licensing-and-cost/index.md) | cost owner, finance partner | Users and personas; Microsoft 365 Copilot experience; Copilot Cowork experience; Observability | [License lifecycle](../03-licensing-and-cost/license-lifecycle.md); [Optimization and unit economics](../03-licensing-and-cost/optimization-and-unit-economics.md); [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md); [Credit budgeting and forecasting](../03-licensing-and-cost/credit-budgeting-and-forecasting.md) |
| Operating model and forums | [04](../04-governance-operating-model/index.md) | AI council, platform owner, business-unit governance lead, security and compliance reviewer | All components | [Governance operating model](../04-governance-operating-model/operating-model.md); [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md); [Policy framework](../04-governance-operating-model/policy-framework.md); [Risk tiers](../04-governance-operating-model/risk-tiers.md); [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md); [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md); [Data governance oversight](../04-governance-operating-model/data-governance-oversight.md); [Monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md) |
| Adoption program | [07](../07-adoption-change/index.md) | program lead, adoption champion, executive sponsor | Users and personas; Microsoft 365 Copilot experience; Copilot Cowork experience | [Adoption strategy and waves](../07-adoption-change/adoption-strategy.md); [Change management](../07-adoption-change/change-management.md); [Communication templates](../07-adoption-change/communication-templates.md); [Training curriculum](../07-adoption-change/training-curriculum.md); [Support and feedback](../07-adoption-change/support-and-feedback.md); [Measuring and sustaining adoption](../07-adoption-change/measuring-adoption.md) |
| Measurement program | [09](../09-measurement-kpis/index.md) | program lead, platform owner | Observability | [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md); [Value measurement](../09-measurement-kpis/value-measurement.md); [Reviews and actions](../09-measurement-kpis/reviews-and-actions.md); [Measurement privacy](../09-measurement-kpis/measurement-privacy.md); [Reporting views](../09-measurement-kpis/reporting-views.md) |
| Roadmap and maturity | [10](../10-roadmap-maturity/index.md) | AI council, program lead | All components | [Stage criteria](../10-roadmap-maturity/stage-criteria.md); [Maturity assessment](../10-roadmap-maturity/maturity-assessment.md); [Gate reviews](../10-roadmap-maturity/gate-reviews.md); [Evidence packs](../10-roadmap-maturity/evidence-packs.md); [Roadmap planning](../10-roadmap-maturity/roadmap-planning.md); [Capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md); [Federation](../10-roadmap-maturity/federation.md); [Sustain, re-check, and revert](../10-roadmap-maturity/sustain-and-revert.md) |
| Continuous evaluation | [11](../11-continuous-evaluation/index.md) | platform owner, security and compliance reviewer | All components | [Process and currency](../11-continuous-evaluation/process-and-currency.md); [Change intake and triage](../11-continuous-evaluation/change-intake.md); [Evaluation criteria](../11-continuous-evaluation/evaluation-criteria.md); [Adoption decisions](../11-continuous-evaluation/adoption-decisions.md); [Pilots and release timing](../11-continuous-evaluation/pilots-and-release-timing.md); [Quality evaluation](../11-continuous-evaluation/quality-evaluation.md); [Model evaluation](../11-continuous-evaluation/model-evaluation.md); [Detection rules](../11-continuous-evaluation/detection-rules.md); [Automation catalog](../11-continuous-evaluation/automation-catalog.md) |

### Operations, governance, and adoption: components and functions

- **Observability** feeds the measurement program and continuous evaluation: usage, cost, audit, and quality data become KPIs, review actions, and evaluation evidence.
- **Control plane** is governed by the operating model and forums, which also decide on extensions and integrations before they reach the **Extensibility plane** and the **Data and action plane**.
- **Microsoft 365 Copilot experience** and **Copilot Cowork experience** are rolled out to **Users and personas** by the adoption program, with waves, training, and support, and by the cost management cycle, with licenses, spending policies, and showback.
- **All components** advance through roadmap and maturity, which opens building blocks stage by stage ([dependencies and maturity](./dependencies-and-maturity.md)).
- **All components** stay current through continuous evaluation: Microsoft changes enter change intake and leave as adoption decisions, applied through Copilot settings and release preferences or Microsoft Agent 365.

### Operations, governance, and adoption: currency rule

Section 02 stays current through two rules:

- The building block statuses in the [catalog](./logical-architecture.md) and the quality attributes on the [solution architecture](./solution-architecture.md) page are re-checked under the [section 11 process and currency](../11-continuous-evaluation/process-and-currency.md), using the target architecture items in the [revalidation checklist](../12-appendix/revalidation-checklist.md).
- Any change that adds, renames, or removes a building block, realizing product, or integration path in sections 03 to 11 updates section 02 in the same change ([contributing guide](../contributing.md)).

## Recommendations

1. Name an owner for each of the six program functions from the roles in the table before the Controlled pilot stage.
2. Route every Microsoft change through continuous evaluation before it reaches Copilot settings and release preferences or Microsoft Agent 365.
3. Feed the measurement program and continuous evaluation from the same Observability data, so cost reviews, stage gates, and evaluation decisions use one set of numbers.
4. Treat a change to a building block, realizing product, or integration path as incomplete until section 02 reflects it.
5. At each stage gate, check that every program function the next stage extends, such as roadmap and maturity at Scale, has its owner and pages ready.

## Diagrams

### D-02-15 – Program around the platform

**Tier**: generic

```mermaid
flowchart LR
  subgraph PF["Program functions"]
    CMC["Cost management cycle (03)"]
    OMF["Operating model and forums (04)"]
    ADP["Adoption program (07)"]
    MEA["Measurement program (09)"]
    RMM["Roadmap and maturity (10)"]
    CEV["Continuous evaluation (11)"]
  end
  subgraph PL["Seven components"]
    UP["Users and personas"]
    M365["Microsoft 365 Copilot experience"]
    COW["Copilot Cowork experience"]
    EXT["Extensibility plane"]
    DAP["Data and action plane"]
    CTL["Control plane"]
    OBS["Observability"]
  end
  CMC -- "entitlements and group-based licensing" --> UP
  CMC -- "spending policies and cost management" --> COW
  ADP -- "waves, training, and support" --> UP
  ADP -- "rollout" --> M365
  OMF -- "policies, risk tiers, and approvals" --> CTL
  OMF -- "agent and extension lifecycle" --> EXT
  OMF -- "data governance oversight" --> DAP
  OBS -- "usage, cost, audit, and quality data" --> MEA
  OBS -- "signals" --> CEV
  CEV -- "Copilot settings and release preferences" --> CTL
  MEA -- "KPIs and evidence" --> RMM
  RMM -- "stage gates open building blocks" --> PL
```

**Legend**: Rectangles in the left group are the six program functions, with their owning section in brackets; rectangles in the right group are the seven components. Labeled arrows show what a function acts on, or what Observability feeds; the arrow to the component group means every component.

**Caption**: Supports assigning program owners by showing which program function acts on which component.

**Description**: The cost management cycle acts on Users and personas through entitlements and group-based licensing, and on the Copilot Cowork experience through spending policies and cost management. The adoption program brings waves, training, and support to Users and personas and rolls out the Microsoft 365 Copilot experience. The operating model and forums set policies, risk tiers, and approvals for the Control plane, run the agent and extension lifecycle for the Extensibility plane, and oversee data governance for the Data and action plane. Observability sends usage, cost, audit, and quality data to the measurement program and signals to continuous evaluation, which changes Copilot settings and release preferences in the Control plane. The measurement program gives KPIs and evidence to roadmap and maturity, whose stage gates open building blocks in every component.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-133); no product facts.

### D-02-16 – Operations and governance in Microsoft products

**Tier**: product-specific

![Diagram of the program functions in Microsoft products: in the program forums, the AI council decides on agent requests in Microsoft Agent 365 and the Copilot center of excellence runs the adoption program, followed in Viva Insights; in the Microsoft 365 tenant, the Microsoft 365 admin center holds Copilot settings, Message center, cost management, and reports, and connects to Azure Cost Management; Microsoft Purview and Viva Insights feed the measurement data store; the evaluation record feeds decisions back to the admin center; the roadmap and stage gates lead back to the center of excellence.](./diagrams/operations-governance-adoption.drawio.svg)

**Steps**:

1. Cost owners manage spending policies and showback in cost management.
2. Forums decide on requests, exceptions, and stage gates.
3. The adoption program rolls out waves, gathers feedback, and follows adoption in the Copilot Dashboard.
4. Reports, Viva Insights, Purview, and Agent 365 feed the measurement data store.
5. Continuous evaluation turns Message center changes into decisions applied in the admin center and Agent 365.
6. The roadmap and stage gates advance the platform, and the center of excellence plans the next waves.

**Legend**: Boundary boxes are the program forums, the Microsoft 365 tenant, Azure, and the program records; numbered markers sit on the arrows and match the Steps list, and the dashed arrow is a further feed into the measurement data store. Icons: Microsoft Agent 365 from the Power Platform set [S-073]; Cost Management from the Azure set [S-005]; Microsoft 365 generic glyphs [S-002]: People Team for the AI council and the Copilot center of excellence, Data Trending for the measurement data store, Clipboard Task List for the evaluation record, and Flag for the roadmap. The Microsoft 365 admin center, Microsoft Purview, and Viva Insights have no official icon and are labeled neutral shapes. Status: every building block is drawn alike; parts shown here that are preview, Frontier, beta, or rolling out: Agent and extension lifecycle and security (tool-level MCP control rolling out, verified 2026-11-19); Agent 365 observability (third-party agent observability Frontier preview, verified 2026-11-26); Copilot settings and release preferences (Frontier preview, unified release preferences rolling out, verified 2026-11-24); Usage reports and Copilot Dashboard (Agents usage report preview, verified 2026-11-23); Measurement data foundation (API beta, export preview, verified 2026-11-24). All statuses and dates are in the [catalog](./logical-architecture.md).

**Caption**: Shows where the program functions act in Microsoft products, to support planning who works in which tool.

**Description**: Cost owners manage spending policies and showback in the cost management of the Microsoft 365 admin center and in Azure Cost Management. The program forums, the AI council and the Copilot center of excellence, decide on requests, exceptions, and stage gates. The adoption program rolls out waves, gathers feedback, and follows adoption in the Copilot Dashboard in Viva Insights. Copilot reports in the admin center, the Copilot Dashboard in Viva Insights, Microsoft Purview audit, and Microsoft Agent 365 feed the measurement data store. Continuous evaluation reads Message center changes, records them in the evaluation record, and applies decisions in Copilot settings and Microsoft Agent 365. The roadmap and stage gates advance the platform, and the center of excellence plans the next waves.

**Sources**: [S-024], [S-062], [S-076], [S-103], [S-141], [S-142], [S-222], [S-486], [S-002], [S-005], [S-073]; North Star design ([decision log](../12-appendix/decision-log.md), DR-133, DR-100, DR-118)

## Security, governance, and measurement implications

- The operating model and forums decide on the requests, exceptions, and stage gates that the Control plane enforces; risk tiers and decision rights stay in [section 04](../04-governance-operating-model/index.md).
- The measurement program and continuous evaluation read Observability data under the [measurement privacy](../09-measurement-kpis/measurement-privacy.md) rules.
- Continuous evaluation records each adoption decision before it's applied, so the AI council can trace a setting change to its evaluation ([adoption decisions](../11-continuous-evaluation/adoption-decisions.md)).

## Known limitations and status

- Microsoft can't give the exact date a change reaches an organization, so continuous evaluation and roadmap planning carry date uncertainty (verified 2026-11-26) [S-496].
- The Agents usage report in the Microsoft 365 admin center is preview (verified 2026-11-23) [S-256].
- Frontier is preview, and Frontier and Deferred release aren't available in government clouds (verified 2026-11-24) [S-223], [S-224].

## Deferred detail

- Deferred: Organization-specific program calendars and RACI (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Target architecture overview](./index.md)
- [Logical architecture](./logical-architecture.md)
- [Dependencies and maturity](./dependencies-and-maturity.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Governance and operating model](../04-governance-operating-model/index.md)
- [Adoption and change management](../07-adoption-change/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)
- [Continuous evaluation and improvement](../11-continuous-evaluation/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-062] Usage-Based Billing and Cost Management for Copilot Credits: https://learn.microsoft.com/en-us/copilot/plan/usage-based-billing-overview-copilot-credits
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-076] Create and manage budgets (Azure Cost Management): https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-acm-create-budgets
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-142] Microsoft Copilot reports for IT admins: https://learn.microsoft.com/en-us/copilot/manage/copilot-admin-reports
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-256] Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new
- [S-486] Configure Microsoft Copilot settings in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/copilot/implement/configure-copilot-admin-center
- [S-496] Message center FAQ: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-faq
