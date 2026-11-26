---
title: Dependencies and maturity
section: 02-target-architecture
status: foundation
audience: [enterprise architect, program lead, platform owner, AI council]
last-reviewed: 2026-11-26
diagram-style: reference
length-justification: The internal, Microsoft, and organizational dependencies and the building blocks by stage stay on one page, so a planner sees what must exist first and when each building block arrives.
---

# Dependencies and maturity

## Summary

This page shows what must exist before a building block can be used, and how the architecture grows through the five maturity stages. Dependencies come in three types: internal prerequisites between building blocks, dependencies on Microsoft (licenses, availability, preview status, the release cadence, and the SLA scope), and dependencies on the organization's systems. Each row names the page that holds the procedure, which isn't restated here. The building blocks by stage table shows which building blocks Foundation, Controlled pilot, and Production introduce, and which ones Scale and Agentic enterprise extend; the stage criteria and gates stay in section 10.

## Purpose and audience

The program lead and the AI council use this page to sequence the roadmap and to check readiness before a stage. The enterprise architect checks the prerequisites of a new capability, and the platform owner sees which controls must be on first. Stage criteria and evidence are in [section 10](../10-roadmap-maturity/index.md).

## Key considerations

![Illustration of a rising path through the five stages, Foundation, Controlled pilot, Production, Scale, and Agentic enterprise, with Microsoft Agent 365 at the Agentic enterprise stage.](./images/maturity-journey.svg)

*Illustrative; the diagrams on this page are authoritative.*

### Dependencies and maturity: dependencies

| Building block | Depends on | Type | Detail |
|---|---|---|---|
| Copilot Chat, Microsoft 365 Copilot (Premium) | Identity and access; entitlements and group-based licensing | Internal | [Entitlements and license planning](../03-licensing-and-cost/entitlements-and-license-planning.md) |
| Copilot Chat at Foundation | Audit on; Copilot settings and release preferences reviewed | Internal | [Capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md) |
| Cowork tasks with approval | A Microsoft 365 Copilot license and a spending policy that selects Cowork | Internal | [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md) |
| Each rollout wave | Data protection with sensitivity labels; oversharing remediation | Internal | [Oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md) |
| Publishing and catalog, for organization-wide extensions | A registry entry, a risk tier, and publishing approval | Internal | [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md) |
| Copilot connectors, remote MCP servers, custom integration components | An integration record before admin consent | Internal | [Integration operations](../08-integration-workflows/integration-operations.md) |
| Medium- and High-tier extensions in waves | The build standard and release pipeline | Internal | [Release pipeline](../06-extensibility/release-pipeline.md) |
| Audit and DSPM for AI; measurement data foundation | Auditing on | Internal | [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| Stage gate evidence from Production | The measurement data foundation | Internal | [Evidence packs](../10-roadmap-maturity/evidence-packs.md) |
| Unattended work at Agentic enterprise | Agent identity with a sponsor; Agent 365 risk signals | Internal | [Capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md) |
| Every building block | License plans: Microsoft 365 E5, Microsoft 365 Copilot, Microsoft Agent 365 or Microsoft 365 E7, Copilot Credits, an Azure subscription for pay-as-you-go; available, with Agent 365 stand-alone or included in Microsoft 365 E7 (verified 2026-11-26) [S-081], [S-069] | Microsoft | [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md); without a tier: [eligible base plans](../03-licensing-and-cost/entitlements-and-license-planning.md) and the [E3 fallbacks](../05-security-compliance-responsible-ai/control-baseline.md) |
| Models and AI providers; tenant, environments, and residency | Availability by cloud and region; EU Data Boundary status, for example Anthropic models joining starting December 2026, announced and not yet in effect (verified 2026-11-26) [S-238] | Microsoft | [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| Preview and Frontier building blocks | Microsoft's preview status and Frontier enrollment; Frontier is preview (verified 2026-11-24) [S-223] | Microsoft | [Adoption decisions](../11-continuous-evaluation/adoption-decisions.md) |
| Every building block | Microsoft's release cadence: Message center and roadmap changes [S-222]; Microsoft gives no exact date a change reaches an organization (verified 2026-11-26) [S-496] | Microsoft | [Change intake](../11-continuous-evaluation/change-intake.md) |
| Business-critical use of any experience | SLA scope: only Microsoft 365 Copilot has a financially backed SLA (verified 2026-11-26) [S-534] | Microsoft | [Solution architecture](./solution-architecture.md) |
| ITSM integration | The organization's ITSM tool | Organizational | [ITSM integration](../08-integration-workflows/itsm-integration.md) |
| Custom integration components; custom-engine agents | The organization's Azure subscription and hosting platform | Organizational | [Hosting architecture](../08-integration-workflows/hosting-architecture.md) |
| Measurement data foundation | HR attributes, such as department, maintained in Microsoft Entra ID | Organizational | [Measurement data foundation](../09-measurement-kpis/measurement-data-foundation.md) |
| KPIs and reporting views, for value | Business systems that hold the outcome data | Organizational | [Value measurement](../09-measurement-kpis/value-measurement.md) |

### Dependencies and maturity: building blocks by stage

Foundation, Controlled pilot, and Production introduce building blocks; Scale and Agentic enterprise extend existing ones. The stage that introduces each building block is also in the [catalog](./logical-architecture.md).

| Stage | Building blocks introduced or extended | Detail |
|---|---|---|
| Foundation | Copilot Chat; client surfaces; models and AI providers; personas and scenarios; entitlements and group-based licensing; identity and access; managed devices; compliance and privacy; Copilot settings and release preferences; Microsoft Graph and Microsoft 365 content; tenant, environments, and residency; usage reports and Copilot Dashboard; audit and DSPM for AI | [Capability unlock table](../10-roadmap-maturity/capabilities-and-controls.md) |
| Controlled pilot | For pilot groups: Microsoft 365 Copilot (Premium); agents in Copilot; pay-as-you-go billing; Cowork tasks with approval; spending policies; Cowork model templates; Cowork plugins and skills; Cowork browsing and files; champions and Frontier subset; makers and developers; extension types; publishing and catalog; extension threat model and vendor review; testing and test packs; Work IQ; Copilot connectors; remote MCP servers; custom integration components; ITSM integration; data protection; oversharing remediation; agent and extension lifecycle and security; threat protection and incident response; responsible AI; cost management and showback; Agent 365 observability; KPIs and reporting views | [Capability unlock table](../10-roadmap-maturity/capabilities-and-controls.md) |
| Production | The Controlled pilot building blocks by wave or for all users, plus: build standard and release pipeline; custom-engine agents and approved models; workflows and systems of record; measurement data foundation | [Capability unlock table](../10-roadmap-maturity/capabilities-and-controls.md) |
| Scale | Extends the roadmap and maturity program function to business-unit stages, and continuous evaluation to automated program tasks; no new building block | [Capability unlock table](../10-roadmap-maturity/capabilities-and-controls.md); [Federation](../10-roadmap-maturity/federation.md); [Automation catalog](../11-continuous-evaluation/automation-catalog.md) |
| Agentic enterprise | Extends identity and access (agent identity), agent and extension lifecycle and security (a sponsor), and Agent 365 observability (risk signals) for unattended work, which needs Microsoft Agent 365 or Microsoft 365 E7 | [Capability unlock table](../10-roadmap-maturity/capabilities-and-controls.md) |

## Recommendations

1. Before planning a capability, list its dependencies from this page and confirm each one on its owning page.
2. Treat oversharing remediation and data protection as prerequisites of every rollout wave, not as follow-ups.
3. Plan licenses for the next stage before its gate, including Microsoft Agent 365 or Microsoft 365 E7 before Agentic enterprise.
4. Put the measurement data foundation in place before Production, so stage gates have their evidence.
5. Track each Microsoft dependency's status through section 11, and revisit the plan when a status changes.

## Diagrams

### D-02-11 – Dependency graph

**Tier**: generic

```mermaid
flowchart LR
  ID["Identities and license groups"] --> ACC["Access to Copilot Chat and Microsoft 365 Copilot"]
  SP["License plus spending policy"] --> CW["Cowork"]
  LBL["Labels and oversharing remediation"] --> WAV["Broad rollout waves"]
  REG["Registry entry and publishing approval"] --> ORG["Organization-wide extensions"]
  IR["Integration record"] --> CON["Admin consent for integrations"]
  RP["Release pipeline"] --> MH["Medium and High extensions in waves"]
  AUD["Auditing on"] --> DSPM["DSPM for AI and measurement"]
  MDF["Measurement data foundation"] --> EVD["Stage gate evidence"]
  AGI["Agent identity, sponsor, and risk signals"] --> UNA["Unattended work"]
  ACC --> WAV
  CW --> WAV
  AUD --> MDF
```

**Legend**: Each arrow points from a prerequisite to what it enables; rectangles are building blocks, controls, or outcomes.

**Caption**: Supports deciding what must be in place before a capability is opened, and in which order.

**Description**: Identities and license groups enable access to Copilot Chat and Microsoft 365 Copilot. A license plus a spending policy enables Cowork. Labels and oversharing remediation enable broad rollout waves, which also need access and Cowork. A registry entry and publishing approval enable organization-wide extensions; an integration record enables admin consent for integrations; the release pipeline enables Medium- and High-tier extensions in waves. Auditing on enables DSPM for AI and measurement, and the measurement data foundation built on it enables stage gate evidence. Agent identity, a sponsor, and risk signals enable unattended work.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-037, DR-114, DR-133); no product facts.

### D-02-12 – Building blocks by maturity stage

**Tier**: product-specific

![Diagram of building blocks by maturity stage, from left to right: Foundation with Microsoft Entra ID, Copilot Chat, Microsoft Intune, Copilot settings, and Microsoft Purview Audit; Controlled pilot with Microsoft 365 Copilot, Copilot Cowork, spending policies, connectors and MCP servers, Azure API Management for custom integration components, and Cost Management; Production with the release pipeline, Microsoft Foundry for custom-engine agents, workflows and systems of record, the measurement data foundation, and waves for all users; Scale with business-unit stages and automated program tasks; Agentic enterprise with Microsoft Agent 365 risk signals, agent identity, and unattended work.](./diagrams/dependencies-and-maturity.drawio.svg)

**Steps**:

1. Foundation opens Copilot Chat with audit on, identity, managed devices, and Copilot settings.
2. Controlled pilot opens Microsoft 365 Copilot, agents, Cowork, connectors, and custom integrations for pilot groups, with data protection, oversharing remediation, and lifecycle controls.
3. Production opens them by wave, with the release pipeline and the measurement data store.
4. Scale extends roadmap and maturity to business-unit stages, and continuous evaluation to automated program tasks.
5. Agentic enterprise extends Identity and access, Agent and extension lifecycle and security, and Agent 365 observability for unattended work with agent identity, a sponsor, and risk signals.

**Legend**: Boundary boxes are the five maturity stages, from left to right; numbered markers sit on the arrows that lead into each stage and match the Steps list. Icons: Microsoft Entra ID [S-003], for identity and access and for agent identity; Microsoft Agent 365 from the Power Platform set [S-073]; Microsoft Intune, Azure API Management, Microsoft Foundry, and Cost Management from the Azure set [S-005]; Microsoft 365 generic glyphs [S-002]: Settings for Copilot settings, Wallet Credit Card for spending policies, Cloud Database for connectors and MCP servers, Deploy for the release pipeline, Building for workflows and systems of record, Data Trending for the measurement data foundation, People Community for waves and all users, Organization for business-unit stages, Clipboard Task List for automated program tasks, and Bot for unattended work. Copilot Chat, Microsoft 365 Copilot, Copilot Cowork, and Microsoft Purview Audit have no official icon and are labeled neutral shapes. Status: every building block is drawn alike; parts shown here that are preview, Frontier, beta, or rolling out: Identity and access (agent risk conditions preview, verified 2026-11-20); Managed devices (tenant restrictions v2 data plane preview, verified 2026-11-20); Copilot settings and release preferences (Frontier preview, unified release preferences rolling out, verified 2026-11-24); Copilot connectors (some connectors preview, verified 2026-11-19); Remote MCP servers (tool-level control rolling out, verified 2026-11-23); Custom integration components (some MCP hosting options preview, verified 2026-11-20); Agent 365 observability (third-party agent observability Frontier preview, verified 2026-11-26); Measurement data foundation (API beta, export preview, verified 2026-11-24). All statuses and dates are in the [catalog](./logical-architecture.md).

**Caption**: Shows which building blocks each maturity stage introduces or extends, to support roadmap sequencing.

**Description**: In Foundation, Microsoft Entra ID gives identity for Copilot Chat, with Microsoft Intune for managed devices, Copilot settings, and Microsoft Purview Audit on. Controlled pilot opens Microsoft 365 Copilot, Copilot Cowork with spending policies, connectors and MCP servers, custom integration components behind Azure API Management, and Cost Management for pilot groups. Production opens them by wave and for all users, and adds the release pipeline, custom-engine agents on Microsoft Foundry, workflows and systems of record, and the measurement data foundation. Scale extends roadmap and maturity to business-unit stages and continuous evaluation to automated program tasks. Agentic enterprise adds unattended work with agent identity, a sponsor, and Microsoft Agent 365 risk signals.

**Sources**: [S-002], [S-003], [S-005], [S-073]; North Star design ([decision log](../12-appendix/decision-log.md), DR-114, DR-133)

## Security, governance, and measurement implications

- Security prerequisites, such as data protection and oversharing remediation, gate each wave; the section 05 controls and the section 10 mandatory controls decide when they're met.
- The AI council decides stage gates on the section 10 evidence, which needs the measurement data foundation from Production.
- A Microsoft dependency that changes, such as a status or licensing change, enters section 11 change intake and can move a building block to a later stage.

## Known limitations and status

- Anthropic models join the EU Data Boundary starting December 2026, announced but not yet in effect (verified 2026-11-26) [S-238].
- Frontier is preview, and Frontier and Deferred release aren't available in government clouds (verified 2026-11-24) [S-223], [S-224].
- Microsoft can't give the exact date a change reaches an organization, so dependencies on announced features carry date uncertainty (verified 2026-11-26) [S-496].

## Deferred detail

- Deferred: Organization-specific dependency tracking and roadmap items (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Target architecture overview](./index.md)
- [Logical architecture](./logical-architecture.md)
- [Integrations](./integrations.md)
- [Capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md)
- [Roadmap planning](../10-roadmap-maturity/roadmap-planning.md)
- [Federation](../10-roadmap-maturity/federation.md)
- [Change intake](../11-continuous-evaluation/change-intake.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-069] Compare Copilot in E3, E5, and E7: https://learn.microsoft.com/en-us/copilot/plan/compare-copilot-e3-e5-e7
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-238] Enable Claude models only for Copilot experiences in Microsoft 365 apps: https://learn.microsoft.com/en-us/copilot/implement/copilot-anthropic-apps
- [S-496] Message center FAQ: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-faq
- [S-534] Service Level Agreement for Microsoft Online Services (WW): https://www.microsoft.com/licensing/docs/view/Service-Level-Agreements-SLA-for-Online-Services
