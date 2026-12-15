---
title: Maker enablement
section: 06-extensibility
status: foundation
audience: [program lead, platform owner, enterprise architect, maker/developer, adoption champion]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The persona table, the skills-only plugin tiering rule, and the stage evidence table must sit together so a program lead can set up enablement and produce every roadmap extensibility item from one page.
---

# Maker enablement

## Summary

Extensibility scales when each maker knows what they may build, starts from a shared template, and has a community to ask. Three personas set the boundary: business makers build skills, skills-only plugins, and no-code agents at Low and Medium tier; pro developers build other plugins, declarative agents, and connectors at any tier; the platform team builds custom-engine agents, shared components, and templates. Agent Builder sharing with the organization starts with trained business makers and widens at the Scale stage. Reuse and cost per extension are measured in sections 09 and 03; this page also explains how to produce the extensibility evidence for each roadmap stage.

## Purpose and audience

Program leads and platform owners set up enablement; enterprise architects own the shared components; makers and adoption champions use the persona rules, templates, and community. Copilot Studio is out of scope.

## Key considerations

### Maker personas and permitted extensions

North Star default, adjustable. Learn does not prescribe maker personas (verified 2026-11-19).

| Persona | Permitted types | Tiers | Training and templates | Support |
|---|---|---|---|---|
| Business maker | Skills, skills-only plugins, no-code agents | Low, Medium | Maker training; skill templates; shared pipeline for Medium skills-only plugins | Maker community; platform team |
| Pro developer | Plugins with a connector, MCP server, or agent; declarative agents; connectors; MCP integrations | Any | [Build standard](./build-standard.md); plugin scaffolds; threat model training | Platform team; security and compliance reviewer |
| Platform team | Custom-engine agents; shared connectors and MCP servers; templates | Any | Agents SDK and Agents Toolkit; [hosting rules](./connectors-and-actions.md) | Microsoft support; section 05 |

- High-tier extensions are always built or reviewed by pro developers or the platform team.
- **Boundary rule**: a plugin package that contains only skills counts as a skill, so business makers may build it at Low and Medium. Any package with a connector, MCP server, or agent is a pro developer plugin. Learn treats a single packaged skill as a plugin [S-042].

### Maker enablement: why a skills-only plugin can be Medium or High

A skill adds no connector, but the host carries out its instructions with the user's permissions. In Cowork, a custom skill works alongside built-in skills such as Email, Scheduling, and Communications [S-021], with approval before sending email, posting a message, or changing a shared system [S-006]. The tier therefore follows the section 04 criteria, not the package contents: audience, data sensitivity, actions, and autonomy ([Risk tiers](../04-governance-operating-model/risk-tiers.md)). A skill used by a department, or one that drives external mail or shared-system changes or handles confidential data, can reach Medium or High; at High it moves to a pro developer or the platform team.

### Documented enablers

- **Agent Builder sharing**: Agents > Settings > Sharing offers All users (default), Specific users or groups, or No users. It controls who can share agents with the whole organization; direct sharing with specific people stays possible, and changes apply only to new sharing actions [S-265]. License: not listed in [S-081] (verified 2026-11-19). Direct shares are user-managed ([Publishing and catalog](./publishing-and-catalog.md)).
- **North Star default, adjustable (Agent Builder sharing)**: follow [Foundation enforcement](../10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement) first. From Controlled pilot, set Specific users or groups to the business makers who completed maker training; expand to All users at the Scale stage. Check the effective audience against [Agent 365 settings S04–S05](../04-governance-operating-model/agent-365-settings.md#agent-365-settings).
- **Upload custom apps**: the Teams setup policy that allows sideloading for testing [S-270]; turn it on only for pro developers and the platform team (North Star practice).
- **Work IQ Dev Tools** is the recommended pro-code tool [S-129]; its status conflicts on Learn: "generally available" [S-267] versus preview [S-125], [S-164] (verified 2026-11-19). One Cowork page says "Plugin Builder (formerly Agent Builder)"; the North Star keeps Agent Builder [S-125].

### Templates, components, and community

- The platform team owns skill templates, plugin scaffolds with the [release pipeline](./release-pipeline.md), shared MCP servers, and the shared pipeline for business makers' skills-only plugins.
- Makers search the catalog before building ([search-before-build rule](./publishing-and-catalog.md)).
- A maker community, for example in Viva Engage [S-140], shares patterns and template requests; champions follow [Adoption and change](../07-adoption-change/index.md).

### Reuse and cost measures

Reuse is measured by REU-L (catalog coverage) and REU-O (reuse count, retired duplicates) in [Measurement](../09-measurement-kpis/kpi-catalog.md), using the reuse count in the governance record. Total cost per extension is in [Optimization and unit economics](../03-licensing-and-cost/optimization-and-unit-economics.md), with credits by agent from Cost Management [S-065]. Report both per business unit.

### Producing the extensibility evidence per stage

The clauses are gate evidence in [Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md); gate criteria stay there.

| Stage | Extensibility evidence | How to produce it |
|---|---|---|
| Foundation | extension types and maker personas agreed | AI council approves the [decision path](./extension-types.md) and this persona table |
| Controlled pilot | catalog live, pilot extensions recorded with tier | Governance record per pilot extension with tier and registry link |
| Production | pipeline live for Medium and High, threat model applied | Pipeline run and [threat model](./extension-threat-model.md) review attached to each Medium and High release |
| Scale | shared templates reused, retirement tested, Agent Builder sharing widened | REU-O reuse counts; one [retirement](./publishing-and-catalog.md) completed with notice; Sharing set to All users |
| Agentic enterprise | High tier red-teamed at recertification | Red-team report in every High-tier recertification record |

## Recommendations

1. Publish the persona table and boundary rule with the maker training, and record exceptions in [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md).
2. Set Agent Builder sharing to Specific users or groups for trained makers before the pilot.
3. Fund platform team templates and the shared pipeline before inviting business makers to build Medium-tier extensions.
4. Move any skills-only plugin that reaches High tier to a pro developer or the platform team.
5. Report reuse and cost per extension quarterly per business unit.

## Diagrams

### D-06-17 – Maker personas to extension types and tiers

**Tier**: generic

```mermaid
flowchart LR
  BM["Business maker"] --> S["Skills and skills-only plugins"]
  BM --> N["No-code agents"]
  PD["Pro developer"] --> P["Plugins with connector, MCP server, or agent"]
  PD --> D["Declarative agents and connectors"]
  PT["Platform team"] --> C["Custom-engine agents"]
  PT --> SH["Shared MCP servers, connectors, templates"]
  S --> LM["Low or Medium"]
  N --> LM
  P --> ANY["Any tier"]
  D --> ANY
  C --> MH["Medium or High"]
  SH --> ANY
  LM -- "Reaches High" --> PD
```

**Legend**: Left rectangles are personas, middle rectangles are extension types, right rectangles are permitted tiers; the labeled arrow hands work to another persona.

**Caption**: Supports deciding who may build a requested extension and at which tier.

**Description**: Business makers build skills, skills-only plugins, and no-code agents at Low or Medium tier. Pro developers build plugins with a connector, MCP server, or agent, plus declarative agents and connectors, at any tier. The platform team builds custom-engine agents at Medium or High and shared MCP servers, connectors, and templates at any tier. Work by business makers that reaches High tier moves to a pro developer.

**Sources**: Facts only: [S-042].

### D-06-18 – Maker enablement in Microsoft 365

**Tier**: product-specific

![Diagram of maker enablement: a business maker searches the Microsoft Agent 365 registries, picks a platform team template, builds within persona limits in Agent Builder or with skill files, the extension is reviewed by tier under section 04, published to the registries, and its reuse is counted in the governance record; pro developers build with Work IQ Dev Tools or Agents Toolkit and shared MCP servers, and a maker community supports both.](./diagrams/maker-enablement.drawio.svg)

**Steps**:

1. The business maker searches the catalog in the Agent and Tools registries.
2. The maker picks a template from the platform team.
3. The maker builds within persona limits in Agent Builder or with skill files.
4. The extension is reviewed by tier (approver in section 04); dashed: pro developers' work enters the same review.
5. The approved extension is published to the registries.
6. Reuse is counted in the governance record.

**Legend**: Boundary boxes show personas and scopes; numbered markers match the Steps list; dashed connectors are unnumbered. Icons ([icon register](../12-appendix/icon-register.md)): Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows how makers move from catalog search to template, build, review, publication, and counted reuse.

**Description**: A business maker searches the Microsoft Agent 365 registries, picks a platform team template, and builds in Agent Builder or with skill files. Pro developers build with Work IQ Dev Tools or Agents Toolkit and connect to shared MCP servers. Both submit to the review by tier. The approved extension is published to the registries, and the governance record counts its reuse. A maker community supports all makers.

**Sources**: [S-002], [S-073], [S-129], [S-140], [S-265], [S-559].

## Security, governance, and measurement implications

Approvers and recertification follow [Risk tiers](../04-governance-operating-model/risk-tiers.md) and [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md); security checks follow [Agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md). Persona exceptions are decided in [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md).

## Known limitations and status

Verified 2026-11-19.

- Agent Builder sharing settings limit sharing with the organization only; no setting prevents sharing with specific people [S-265].
- Admins can't disable agent creation in Agent Builder while keeping agents enabled [S-265].
- Work IQ Dev Tools status and the "Plugin Builder" name conflict across Learn pages [S-267], [S-125], [S-164].

## Deferred detail

- Worked examples per persona and industry: [Worked examples](../08-integration-workflows/worked-examples.md)
- Deferred: Industry-specific maker scenario catalogs (deepen in an organization-specific annex, outside the North Star)
- Maker training curriculum and community operating model: maker track in [Training curriculum](../07-adoption-change/training-curriculum.md); community in [Champions and community](../07-adoption-change/champions-and-community.md)

## Related sections

- [Extensibility overview](./index.md)
- [Extension types](./extension-types.md)
- [Build standard](./build-standard.md)
- [Publishing and catalog](./publishing-and-catalog.md)
- [Testing and operations](./testing-and-operations.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-042] What Is a Microsoft 365 Copilot Plugin?: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugins-overview
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-129] Choose Development Tools for Your Microsoft 365 Copilot Plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/choose-plugin-development-tools
- [S-140] The Copilot adoption community in Viva Engage: https://learn.microsoft.com/en-us/viva/engage/engage-365-copilot-adoption-platform
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-265] Share and manage agents built in Agent Builder: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/agent-builder-share-manage-agents
- [S-267] MCP and API plugins for declarative agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-plugins
- [S-270] Set Up Your Development Environment for a Microsoft 365 Copilot Plugin: https://learn.microsoft.com/en-us/plugins/prerequisites
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
