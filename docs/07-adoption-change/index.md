---
title: Adoption and change management
section: 07-adoption-change
status: foundation
audience: [program lead, adoption champion, business owner, platform owner, AI council, operations and support]
last-reviewed: 2026-11-19
length-justification: The overview keeps the section 07 reading path, wave model, and deferred entries, including the pointer to the section 10 gate evidence templates, in one place.
diagram-style: reference
---

# Adoption and change management

## Summary

Licenses and settings do not change how people work; enablement that fits each role does. This section is the single home for moving people from access to sustained use of Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork. It builds on Microsoft's adoption guidance; each page holds the adjustable defaults for its topic. Licensing, governance, security, and KPI definitions stay in sections 03, 04, 05, and 09. Copilot Studio is out of scope.

## Purpose and audience

Routes adoption questions to the right page. Roles follow the glossary: the executive sponsor is an AI council member ([operating model](../04-governance-operating-model/operating-model.md)), the service desk is operations and support, the platform team is the platform owner's team, and people managers are line managers, not a governance role.

## Key considerations

### Adoption model at a glance

- **Program scope**: the Copilot Chat light track for all employees, from the Controlled pilot stage once the section 05 identity and access controls cover everyone who can reach Copilot Chat, otherwise from Production; the full wave program for Microsoft 365 Copilot (Premium) and Cowork users ([adoption strategy](./adoption-strategy.md)).
- **Waves**: a pilot wave, standard waves, and a final organization-wide launch, each running Microsoft's four User Enablement Guide phases: Get ready, Onboard & engage, Deliver impact, Extend & optimize [S-151].
- **Personas and training**: scenarios per host and a training path per entitlement ([personas](./personas-and-scenarios.md), [training](./training-curriculum.md)).
- **Champions**: a network per team, the Viva Engage Copilot adoption community, and a Frontier subset for new features ([champions](./champions-and-community.md)).
- **Communication and progress reporting**: sponsors and people managers lead, with a wave calendar, message templates, and progress reports ([change management](./change-management.md), [templates](./communication-templates.md)).
- **Support**: tiers, response targets, and feedback triage ([support](./support-and-feedback.md)).
- **Measurement**: group-level signals with a privacy threshold; re-enablement before reclamation ([measuring adoption](./measuring-adoption.md)).

### Adoption resources from Microsoft

- The Microsoft Adoption hub has Copilot role pages for users, leaders, champions, and IT admins [S-149].
- The Copilot Success Kit holds implementation, user enablement, and technical readiness guides, the Scenario Library, a checklist, and engagement templates [S-150].
- The Learn IT admin guide gives five steps and recommends completing the readiness assessment first [S-145].
- Naming: Learn now calls the app "Microsoft Copilot"; the North Star keeps "Microsoft 365 Copilot" (DR-025) [S-147].

### Adoption reading path

| Question | Page |
|---|---|
| How do we plan rollout waves and the organization-wide launch? | [Adoption strategy and waves](./adoption-strategy.md) |
| Which scenarios and agents fit each persona? | [Personas and scenarios](./personas-and-scenarios.md) |
| What training does each role, including a Cowork user, need? | [Training curriculum](./training-curriculum.md) |
| How many champions do we need? | [Champions and community](./champions-and-community.md) |
| How do leaders drive the change and report progress? | [Change management](./change-management.md) |
| How do we tell users their license is being reviewed? | [Communication templates](./communication-templates.md) |
| Who answers questions, and where does feedback go? | [Support and feedback](./support-and-feedback.md) |
| How do we measure adoption? | [Measuring adoption](./measuring-adoption.md) |

## Recommendations

1. Open the light track once its identity condition holds, and start with a pilot wave tied to a business outcome and baseline.
2. Run every wave on the Copilot Success Kit and the four User Enablement Guide phases [S-150], [S-151].
3. Name champions, brief people managers, and ready communication and support before each launch.
4. Gate Cowork access on the Cowork module; teach section 05 acceptable use in every track.
5. Report adoption at group level only, and re-enable before reclaiming any license.
6. Close every wave with a review that updates the kit for the next wave.

## Diagrams

### D-07-01 – Adoption at a glance

**Tier**: generic

```mermaid
flowchart LR
  O["Outcomes and baseline"] --> P["Plan waves"]
  P --> GR["Prepare"]
  GR --> LA["Launch"]
  LA --> SU["Support"]
  SU --> RV["Review"]
  RV -->|"Next wave"| GR
  RV -->|"Kit stable"| OW["Organization-wide launch"]
  EN["Champions, training, communication"] -.-> LA
  SU --> ME["Measure at group level"]
  ME --> RE["Re-enable, then license review"]
  ME --> RV
  LT["Light track for all employees"] -.-> ME
```

**Legend**: Boxes are adoption activities; solid arrows show the order; labeled arrows are decisions at the wave review; dashed arrows are inputs that run alongside the waves.

**Caption**: Supports agreeing one repeatable wave pattern, with a light track for everyone and group-level measurement that drives re-enablement and the next wave.

**Description**: Business outcomes and baselines lead to a wave plan. Each wave runs prepare, launch, support, and review. The review either starts the next wave or, once the kit is stable, the organization-wide launch. Champions, training, and communication feed each launch. During support, adoption is measured at group level; the results feed the review and trigger re-enablement before any license review. A light track for all employees runs independently of the waves and is measured the same way.

**Sources**: [S-151]

### D-07-02 – Adoption with Microsoft products

**Tier**: product-specific

![Adoption at a glance: the executive sponsor and business owners set outcomes for the program lead, who enables each wave with adoption champions, the Viva Engage Copilot adoption community, and Copilot Academy; champions launch and support Premium and Cowork wave users while all employees follow the Copilot Chat light track; usage in Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork is measured in the Microsoft Copilot Dashboard and Microsoft 365 admin center reports, and the group-level adoption review triggers re-enablement and feeds the next wave](./diagrams/adoption-overview.drawio.svg)

**Steps**:

1. The executive sponsor and business owners set outcomes and baselines; the program lead plans the waves.
2. The program lead enables each wave with adoption champions and training.
3. Champions launch and support the Microsoft 365 Copilot (Premium) and Cowork users of the wave.
4. Usage in Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork is measured at group level in the Microsoft Copilot Dashboard.
5. The group-level review leads to re-enablement offers for low-usage groups, or to license review and reclamation under section 03.
6. Review results feed the plan for the next wave.

**Legend**: Microsoft 365 generic glyphs for the program lead, sponsor and business owners, champions, user groups, Copilot Academy (Hat Graduation), the Copilot hosts, and the adoption review (Data Trending); Copilot Academy, Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork have no official icon. Dashed neutral shapes: Viva Engage Copilot adoption community, Microsoft Copilot Dashboard, and Microsoft 365 admin center reports (no official icon). Dashed arrows are supporting relationships.

**Caption**: Supports locating the Microsoft capabilities that carry enablement out to users and usage signals back to the program.

**Description**: The executive sponsor and business owners set outcomes, and the program lead plans the waves. Champions run the Viva Engage Copilot adoption community, which needs no Viva Suite or Copilot license [S-140]. Copilot Academy in Viva Learning is enabled by default for all Microsoft 365 users and carries the Copilot Chat light track [S-279]. Champions launch and support Premium and Cowork wave users. Usage in Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork reaches the Microsoft Copilot Dashboard, which needs no Viva Insights or Copilot license to view and shows adoption insights once the tenant has at least one Copilot license [S-141], and the Microsoft 365 admin center reports [S-159]. The group-level adoption review triggers re-enablement or license review and feeds the next wave.

**Sources**: [S-002], [S-140], [S-141], [S-159], [S-279]

## Security, governance, and measurement implications

- **Security**: all tracks teach the [acceptable use guidance](../05-security-compliance-responsible-ai/responsible-ai.md); the light track depends on the [control baseline](../05-security-compliance-responsible-ai/control-baseline.md), which also holds the in-product feedback settings; suspected data exposure goes to [incident response](../05-security-compliance-responsible-ai/incident-response.md).
- **Governance**: roles and forums in [decision rights](../04-governance-operating-model/decision-rights-and-forums.md); license review, reclamation, and the group-level license-decision rule in [license lifecycle](../03-licensing-and-cost/license-lifecycle.md).
- **Measurement**: ADO and VAL KPIs in [section 09](../09-measurement-kpis/index.md), "Adoption evidence:" per stage in [section 10](../10-roadmap-maturity/index.md), feature evaluation in [section 11](../11-continuous-evaluation/index.md).

## Known limitations and status

Verified 2026-11-19; commercial cloud is assumed.

- **Phase models conflict**: four User Enablement Guide phases [S-151]; Set the strategy, Get ready, Launch Copilot, Track impact on the leaders page [S-288]; five steps in the IT admin guide [S-145].
- **Minimum group size conflicts**: Copilot Dashboard default 10, at least 5 [S-154]; another Viva Insights page cites five [S-155].
- **Champion ratio**: not documented by Microsoft (verified 2026-11-19) [S-152].
- **Preview**: Frontier features [S-223]; in-app Copilot onboarding (Frontier, English only) [S-148]; Viva Pulse pre-built audiences (public preview) [S-143].
- **Government and sovereign clouds**: Copilot Dashboard features differ by environment [S-141]; the Viva Pulse integration and the readiness page are worldwide only (not GCC Moderate or GCC High) [S-307]; in-app onboarding excludes government cloud tenants [S-148].

## Deferred detail

- Adoption KPIs: [KPI catalog](../09-measurement-kpis/kpi-catalog.md), [Value measurement](../09-measurement-kpis/value-measurement.md).
- Gate evidence templates: [Evidence packs](../10-roadmap-maturity/evidence-packs.md).
- Deferred: Organization-specific wave calendars and gate dates (deepen in an organization-specific annex, outside the North Star)
- Industry-specific scenario libraries: [Worked examples](../08-integration-workflows/worked-examples.md) (example level; full catalogs stay organization-specific)

## Related sections

- [Target architecture](../02-target-architecture/index.md)
- [Vision and scope](../01-vision-and-scope/index.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Governance operating model](../04-governance-operating-model/index.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Extensibility](../06-extensibility/index.md)
- [Integration and workflows](../08-integration-workflows/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)
- [Continuous evaluation and improvement](../11-continuous-evaluation/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-140] The Copilot adoption community in Viva Engage: https://learn.microsoft.com/en-us/viva/engage/engage-365-copilot-adoption-platform
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-143] Measure Copilot impact in your organization (Viva Pulse): https://learn.microsoft.com/en-us/viva/pulse/viva-integrations/measure-copilot-impact-in-your-organization
- [S-145] Microsoft Copilot adoption and onboarding guide for IT admins: https://learn.microsoft.com/en-us/copilot/adopt/enablement-resources
- [S-147] Drive adoption with Microsoft Copilot Usage report Organizational Messaging: https://learn.microsoft.com/en-us/copilot/adopt/track-copilot-adoption
- [S-148] Roll out Microsoft Copilot onboarding (Frontier): https://learn.microsoft.com/en-us/copilot/adopt/roll-out-copilot-onboarding
- [S-149] Microsoft Copilot – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/
- [S-150] Copilot Success Kit – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/success-kit/
- [S-151] User Enablement Guide for Microsoft 365 Copilot (Copilot Success Kit): https://adoption.microsoft.com/files/copilot/3_UserEnablementGuide_Microsoft365Copilot.pptx
- [S-152] Build a Champion Program guide: https://adoption.microsoft.com/files/champions/Build_Champions_Program_Guide.pptx
- [S-154] Manage settings for the Microsoft Copilot Dashboard, Agent Dashboard, and Viva Insights web app: https://learn.microsoft.com/en-us/viva/insights/advanced/admin/manage-settings-copilot-dashboard
- [S-155] Advanced analysis privacy: https://learn.microsoft.com/en-us/viva/insights/advanced/privacy/privacy
- [S-159] Microsoft 365 Admin Center Usage Reports Overview: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/activity-reports
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-279] Microsoft Copilot Academy: https://learn.microsoft.com/en-us/viva/learning/academy-copilot
- [S-288] Microsoft Copilot for AI Leaders – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/leaders/
- [S-307] Supported Microsoft 365 environments for Viva Insights features: https://learn.microsoft.com/en-us/viva/insights/advanced/setup-maint/supported-environments
