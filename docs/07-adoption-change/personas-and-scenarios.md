---
title: Personas and scenarios
section: 07-adoption-change
status: foundation
audience: [program lead, business owner, adoption champion, cost owner, maker/developer]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The persona scenarios table must show seven personas with two or three scenarios per host, their entitlement, and their training path together so a reader can plan enablement for any persona from one page.
---

# Personas and scenarios

## Summary

Adoption reuses existing personas: section 03 license personas set each person's entitlement, and section 06 maker personas set what makers may build. This page adds two or three scenarios per relevant host (Microsoft 365 Copilot, Copilot Chat, Cowork, approved agents), their sources, and the training path for each persona. Scenarios start from Microsoft's Scenario Library, Prompt Gallery, and Cowork Task Packs. Only catalog-published agents are promoted, and Copilot Chat demand signals feed the section 03 license review.

## Purpose and audience

For program leads, business owners, adoption champions, cost owners, and makers who plan enablement per role. People managers (line managers, not a governance role) appear as a persona because they model use for their teams. Copilot Studio is out of scope.

## Key considerations

### Persona adoption view

- No competing persona set: license personas and the persona-to-entitlement decision live in [Entitlements and license planning](../03-licensing-and-cost/entitlements-and-license-planning.md); maker personas (business maker, pro developer, and platform team, meaning the platform owner's team) live in [Maker enablement](../06-extensibility/maker-enablement.md).
- Promise only what the entitlement delivers. Copilot Chat uses web data and work content only when the user provides it; Premium adds work-data grounding [S-020]. Cowork needs a spending policy that selects Cowork [S-006].
- Each scenario names host, outcome, sample prompt or task, prerequisites (entitlement, data readiness, approved agent), and status; preview scenarios stay with the [Frontier subset](./champions-and-community.md).

### Persona scenarios by host

Cross-industry examples; adapt per business unit. The first five rows are the section 03 example personas. "Premium" is Microsoft 365 Copilot (Premium).

| Persona | Entitlement | Scenarios (host) | Training path |
|---|---|---|---|
| Facilities technician (manufacturing, hospitals, retail) | Copilot Chat | Copilot Chat: explain a maintenance procedure; turn pasted inspection notes into a checklist; draft a shift handover | [Light track](./training-curriculum.md) |
| Legal counsel (any regulated sector) | Premium | Microsoft 365 Copilot: compare a draft with the clause library in Word; summarize a negotiation thread in Outlook. Agents: Researcher regulatory briefing; catalog contract-review agent | [Premium onboarding](./training-curriculum.md) |
| Sales account manager (manufacturing, services, banking) | Premium | Microsoft 365 Copilot: customer briefing from mail and meetings; Teams recap with follow-ups. Agents: Analyst pipeline trends; catalog CRM agent | [Premium onboarding](./training-curriculum.md) |
| Bid manager (construction, engineering, public sector) | Premium plus Cowork | Microsoft 365 Copilot: requirements matrix from a tender; draft clarification questions. Cowork: assemble a bid pack from past bids; build the compliance checklist | [Premium onboarding and Cowork module](./training-curriculum.md) |
| Compliance officer (banking, pharma, energy) | Premium plus Cowork | Microsoft 365 Copilot: map a new rule to policies; draft a gap note. Cowork: collect quarterly evidence; prepare the review pack. Agents: Researcher regulator updates | [Premium onboarding and Cowork module](./training-curriculum.md) |
| Business maker (section 06) | Premium; Cowork for Cowork skills | Agents: search the catalog first; build a team agent in Agent Builder. Cowork: write and test a team skill | [Premium onboarding and maker track](./training-curriculum.md) |
| People manager | Premium (section 03 matrix) | Microsoft 365 Copilot: team meeting recap with decisions; team update from project files. Agents: Analyst workload trends | [Premium onboarding and manager briefing](./training-curriculum.md) |

### Persona scenario sources

- **Scenario Library**: scenarios by function in the Copilot Success Kit [S-150].
- **Prompt Gallery**: inside Microsoft 365 Copilot and Copilot Chat; users save and share prompts, so champions publish team prompts there [S-280].
- **Cowork**: the Microsoft Adoption site's prompting framework (outcome, inputs, final result, constraints, approvals) and Task Packs by function [S-289].

### Persona approved agents

- Researcher and Analyst are the only agents Microsoft pre-installs or pre-pins; admins install other agents to Copilot or make them available to users [S-286].
- Pinning and assigning agents to users or groups are basic governance actions included with Microsoft 365 Enterprise, Business, Education, and Frontline plans; advanced controls need Microsoft Agent 365 [S-081].
- Users find approved agents on the Plugins page under Built by your org [S-254].
- Only agents published through the [section 06 catalog](../06-extensibility/publishing-and-catalog.md) are promoted, pinned, or installed, by group.
- A user who shares a personal skill or plugin widely creates a user-managed extension; champions and the service desk point the maker to publishing through the [section 06 catalog](../06-extensibility/publishing-and-catalog.md) instead.
- Admin control of the Plugins page "Featured" section: not documented by Microsoft (verified 2026-11-19).

### Persona demand signals for licensing

Repeated requests for work content (the section 03 review signal "Asks for internal files"), Copilot Chat usage by unlicensed users [S-158], and champion feedback go to the cost owner for the section 03 persona review; section 07 never changes entitlements.

## Recommendations

1. Use the section 03 and 06 personas; add a role only through the section 03 matrix.
2. Give each persona two or three scenarios per host it can use, each with a sample prompt and a baseline.
3. Start from the Scenario Library, Prompt Gallery, and Cowork Task Packs, and localize with champions.
4. Pin or install only catalog-published agents, by group.
5. Send Copilot Chat demand signals to the cost owner each quarter.

## Diagrams

### D-07-05 – Persona to entitlement, scenarios, and training path

**Tier**: generic

```mermaid
flowchart LR
  P["Persona (license or maker)"] --> E{"Entitlement"}
  E -- "Basic chat" --> S1["2-3 chat scenarios"]
  E -- "Full license" --> S2["2-3 scenarios in apps and approved agents"]
  E -- "Full license plus agentic access" --> S3["2-3 delegated multi-step scenarios"]
  S1 --> T1["Light track"]
  S2 --> T2["Onboarding track"]
  S3 --> T3["Onboarding plus agentic module"]
  T1 --> R["Demand and usage review"]
  T2 --> R
  T3 --> R
  R -- "Needs a different entitlement" --> E
```

**Legend**: Rectangles are personas, scenario sets, training paths, and the review; the diamond is the entitlement decision made elsewhere; arrow labels are entitlement levels.

**Caption**: Supports choosing scenarios and a training path that match each persona's entitlement.

**Description**: A persona from the license or maker set receives one entitlement. Basic chat leads to two or three chat scenarios and the light track; a full license leads to scenarios in apps and approved agents and the onboarding track; a full license plus agentic access adds delegated multi-step scenarios and an agentic module. All paths feed a demand and usage review that can send the persona back to the entitlement decision.

**Sources**: Facts only: [S-020], [S-006].

### D-07-06 – Personas, hosts, scenarios, and agents in Microsoft 365

**Tier**: product-specific

![Diagram of persona enablement: licensed personas from section 03 and business makers from section 06 are mapped to the Copilot Chat, Premium, or Premium plus Cowork entitlement, each of which unlocks Copilot Chat, Microsoft 365 Copilot, or Copilot Cowork; scenarios come from the Scenario Library and Prompt Gallery, approved agents from the Microsoft Agent 365 registry are pinned by audience alongside the pre-pinned Researcher and Analyst, and each persona gets a training path by entitlement.](./diagrams/personas-and-scenarios.drawio.svg)

**Steps**:

1. Each persona is mapped to one of the three section 03 entitlements.
2. Scenarios are chosen per host from the Scenario Library and Prompt Gallery.
3. Approved agents from the Microsoft Agent 365 registry are pinned or installed by audience.
4. Each persona gets the training path that matches its entitlement.

**Legend**: Boundary boxes show personas, training, entitlements, hosts, scenario sources, and approved agents; numbered markers match the Steps list, and the business maker's unnumbered connector joins step 1; dashed connectors (unnumbered) show which host each entitlement unlocks. Icons ([icon register](../12-appendix/icon-register.md)): Azure [S-005], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Shows how a persona's entitlement decides its hosts, scenarios, promoted agents, and training path.

**Description**: Licensed personas (section 03) and business makers (section 06) are mapped to the Copilot Chat, Premium, or Premium plus Cowork entitlement, which unlock Copilot Chat, Microsoft 365 Copilot, and Copilot Cowork. Scenarios per host come from the Scenario Library and Prompt Gallery. Approved agents in the Microsoft Agent 365 registry are pinned or installed by audience next to the pre-pinned Researcher and Analyst. A training path by entitlement completes the enablement.

**Sources**: [S-002], [S-005], [S-073], [S-558], [S-559], [S-006], [S-081], [S-150], [S-280], [S-286].

## Security, governance, and measurement implications

Scenarios follow [Responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md) acceptable use and start after [oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md) closes for the wave. Agent promotion follows [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md). Scenarios per persona with a baseline feed VAL-L in [Measurement and KPIs](../09-measurement-kpis/kpi-catalog.md); agent use is measured in [Measuring adoption](./measuring-adoption.md).

## Known limitations and status

Verified 2026-11-19.

- The Scenario Library, Task Packs, and prompting framework are Microsoft Adoption site content without page dates [S-150], [S-289].
- Frontier features are preview and reach only Frontier-enrolled users; Frontier agents published from 2026-03-29 are available only to them [S-223].

## Deferred detail

- Industry-specific persona catalogs and scenario libraries: [Worked examples](../08-integration-workflows/worked-examples.md) (example level; full catalogs stay organization-specific)
- Value baselines and targets per scenario: [Value measurement](../09-measurement-kpis/value-measurement.md) and [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md).
- Deferred: Industry-specific persona and scenario catalogs (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Adoption and change management overview](./index.md)
- [Training curriculum](./training-curriculum.md)
- [Champions and community](./champions-and-community.md)
- [Adoption strategy](./adoption-strategy.md)
- [Entitlements and license planning](../03-licensing-and-cost/entitlements-and-license-planning.md)
- [Maker enablement](../06-extensibility/maker-enablement.md)
- [Publishing and catalog](../06-extensibility/publishing-and-catalog.md)
- [Responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-150] Copilot Success Kit – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/success-kit/
- [S-158] Microsoft Copilot Chat Usage Report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-copilot-usage
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-254] Understand Agents in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-agent-store
- [S-280] Understand Prompt Gallery in Copilot: https://learn.microsoft.com/en-us/copilot/manage/copilot-prompt-gallery
- [S-286] Agent installation in Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/manage/copilot-agent-install
- [S-289] Microsoft Copilot Cowork – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/cowork/ai-leader/
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
