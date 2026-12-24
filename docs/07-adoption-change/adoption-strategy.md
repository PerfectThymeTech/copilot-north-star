---
title: Adoption strategy and waves
section: 07-adoption-change
status: foundation
audience: [program lead, AI council, business owner, business-unit governance lead, platform owner]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The outline, wave plan, readiness checklist, and calendar must sit together so a program lead can build a gated wave plan.
---

# Adoption strategy and waves

## Summary

This page turns business outcomes into a sequenced rollout: strategy outline, program scope, wave defaults up to the organization-wide launch, a readiness checklist, a standard-wave calendar, and a 300-user example. Every wave runs the four phases of Microsoft's User Enablement Guide; organization-specific plans are out of scope.

## Purpose and audience

The program lead plans and runs waves; the executive sponsor, an AI council member ([operating model](../04-governance-operating-model/operating-model.md)), sponsors them; business owners own outcomes; business-unit governance leads propose units. Owners follow [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md). People managers are line managers, not a governance role; the service desk is operations and support. Copilot Studio is out of scope.

## Key considerations

### Adoption strategy outline

| Element | Content | Owner |
|---|---|---|
| Outcomes | One to three per business unit, each with a baseline | business owner |
| Executive sponsor | Sponsors the program; the business owner sponsors each standard wave | executive sponsor |
| Scope | Light track and wave program (below) | program lead |
| Success measures | ADO-L, ADO-O, VAL-L, VAL-O ([Measurement and KPIs](../09-measurement-kpis/kpi-catalog.md)) | program lead |
| Risks | Low use, concerns, answer quality, cost; owner and mitigation each | program lead |

Each wave outcome serves an organizational objective and the digital transformation strategy in [Vision and scope](../01-vision-and-scope/index.md); license counts are not outcomes.

### Adoption strategy: program scope

North Star default, adjustable: all employees with Copilot Chat (Basic) get a light track (self-paced basics, responsible use, community), open to all employees from the Controlled pilot stage once the Identity and access controls of the section 05 [security control baseline](../05-security-compliance-responsible-ai/control-baseline.md) (MFA plus compliant device through Conditional Access) cover all employees who can reach Copilot Chat, otherwise from the Production stage, when section 10 requires Conditional Access for all users; independent of waves. The full wave program (champions, scenarios, wave support) covers Microsoft 365 Copilot (Premium) and Cowork users and ends with the organization-wide launch, the final wave for the remaining Premium and Cowork users.

### Adoption strategy: Microsoft guidance and wave phases

- The Copilot Success Kit holds implementation, user enablement, and technical readiness guides, the Scenario Library, a checklist, and templates [S-150]; the Microsoft Adoption hub adds role pages [S-149].
- Each wave uses the User Enablement Guide phases: prepare = Get ready; launch = Onboard & engage; support = Deliver impact; review = Extend & optimize [S-151].
- Microsoft's phase models differ (verified 2026-11-19): the leaders page uses Set the strategy, Get ready, Launch Copilot, Track impact [S-288]; the IT admin guide uses five steps and recommends completing the readiness assessment first [S-145]. The North Star uses those five steps, assessment first, as the technical readiness checklist.

### Adoption strategy: wave plan

Order waves by outcome, sponsor engagement, closed oversharing findings, and persona mix.

North Star default, adjustable (waves), linked to the [section 10 stage gates](../10-roadmap-maturity/index.md):

| Wave | Scope and size | Outcome and baseline | Sponsor and business owner | Readiness | Dates |
|---|---|---|---|---|---|
| Pilot wave | 50–300 users | Baseline before launch | executive sponsor; business owners | Checklist | 6–8 weeks |
| Standard wave | About 500–2,000 users | Per business unit; baseline first | business owner (wave sponsor) | Checklist | 8 weeks each (2 weeks prepare, launch, 4 weeks support, 2 weeks review); the next wave may start after the previous launch |

When a later wave is the value comparison group, it goes live only after the earlier wave's outcome window ([Value measurement](../09-measurement-kpis/value-measurement.md)).
| Organization-wide launch (final wave) | All remaining Microsoft 365 Copilot (Premium) and Cowork users | Per business unit | executive sponsor; business owners | Checklist, once at least two waves have closed (the pilot wave plus at least one standard wave) and the kit is stable (the last closed wave met the [support targets](./support-and-feedback.md) and its review required no new template, training module, or support process) | Same communication kit and support period |

### Adoption strategy: wave readiness checklist

A wave launches when every row has evidence.

| Criterion | Evidence | Single home |
|---|---|---|
| Licenses and Cowork access | Licenses by group; Cowork only through the spending policy that selects it [S-006] | [Entitlements](../03-licensing-and-cost/entitlements-and-license-planning.md) |
| License eligibility | Copilot readiness report shows users as eligible [S-157] | [Entitlements](../03-licensing-and-cost/entitlements-and-license-planning.md) |
| Oversharing | Wave closure criterion met | [Oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md) |
| Teams policies | **First wave**: both stricter groups confirmed (Activity log, user lookups) and no conflicting direct or older group assignment left, then Global changed and all required tests passed, all at least two working days before launch. **Later waves**: both groups and the Facilitator group rechecked, and every member added since the last check looked up | [Teams policy baseline](../05-security-compliance-responsible-ai/teams-meeting-policy-baseline.md#assign-the-teams-policies) |
| Stage gate | Current stage permits the wave | [Roadmap](../10-roadmap-maturity/index.md) |
| Communications | Messages drafted and approved | [Templates](./communication-templates.md) |
| Support | Knowledge base, champions, and service desk ready | [Support](./support-and-feedback.md) |
| Manager briefing | At least 80% of the wave's people managers briefed | [Change management](./change-management.md) |
| Cowork module | Completed by every user who gets Cowork access | [Training](./training-curriculum.md) |
| Light track start (program level, checked once, not per wave) | Section 05 Identity and access controls (MFA plus compliant device through Conditional Access) cover all employees who can reach Copilot Chat; otherwise the light track opens at Production | [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md); [Roadmap](../10-roadmap-maturity/index.md) |

### Adoption strategy: wave calendar template (example)

Example for an 8-week standard wave; messages come from [Communication templates](./communication-templates.md).

| Week | Activity | Owner | Template |
|---|---|---|---|
| 1–2 | Prepare: outcome, baseline, champions; announce; invite; brief managers; Cowork module; licenses | program lead; executive sponsor; platform owner | Announcement; invitation; briefing invitation |
| 3 | Launch and first team sessions; the next wave may start | program lead; adoption champions | Launch-day message |
| 3–6 | Support: weekly tips, champion sessions, usage review | adoption champions; operations and support | Weekly tip |
| 7–8 | Review against baseline and support targets | program lead; business owner | Wave-close summary ([change management](./change-management.md)) |

**Organization-wide launch conditions**: as in the final wave row; the program lead applies the stable-kit test at the last closed wave's review and informs the AI council.

### Adoption strategy: worked example for 300 users

Example only, not Microsoft guidance: 300 employees in five teams, all Premium, 30 with Cowork.

- **Light track** for everyone, from Controlled pilot if the section 05 Identity and access controls cover all 300 employees, otherwise from Production.
- **One pilot wave**: 60 users (10 with Cowork), 8 weeks; about 6 champions, at least one per team ([ratio](./champions-and-community.md)).
- **Organization-wide launch** for the other 240: the organization is smaller than one standard wave, so the launch condition is adjusted: the organization-wide launch follows the closed pilot once the kit is stable.
- **Stage evidence**: the closed pilot and organization-wide launch meet the section 10 Production evidence "pilot and one further wave closed".

## Recommendations

1. Approve the outline and wave plan with the executive sponsor before the pilot (Foundation adoption evidence).
2. No baseline, no launch: record each wave's outcome and baseline first.
3. Launch only when every readiness row has evidence; prepare the next wave only after the previous launch.
4. Decide the organization-wide launch by the stable-kit test, not by date.
5. Open the light track as soon as the identity condition is met.

## Diagrams

### D-07-03 – Wave lifecycle and organization-wide launch

**Tier**: generic

```mermaid
flowchart LR
  P["Prepare (2 weeks)"] --> L["Launch"]
  L --> S["Support (4 weeks)"]
  S --> R["Review (2 weeks)"]
  L -.->|may start| N["Next wave"]
  R --> C{"Launch condition met?"}
  C -->|No| N
  N --> P
  C -->|Yes| O["Organization-wide launch (final wave)"]
```

**Legend**: Rectangles are wave phases or waves; the diamond is the launch decision; solid arrows show order; the dotted arrow shows that the next wave may start preparing after the previous launch.

**Caption**: Supports deciding when the next wave may start and when the organization-wide launch replaces further standard waves.

**Description**: A wave runs prepare (2 weeks), launch, support (4 weeks), and review (2 weeks), which map to Microsoft's Get ready, Onboard & engage, Deliver impact, and Extend & optimize phases. After launch, the next wave may start preparing. At review, if the pilot wave plus at least one standard wave have closed and the kit is stable, the organization-wide launch follows as the final wave; otherwise another wave runs through the same phases.

**Sources**: Facts only: [S-151].

### D-07-04 – Adoption strategy and waves in Microsoft 365

**Tier**: product-specific

![Reference diagram: the executive sponsor and business owners set outcomes for the program lead, who uses the Copilot Success Kit from the Microsoft Adoption hub, checks the Copilot readiness report in the Microsoft 365 admin center, assigns licenses by group with the Cowork group in the spending policy, and runs the pilot wave, standard waves, and the organization-wide launch.](./diagrams/adoption-strategy.drawio.svg)

**Steps**:

1. The executive sponsor and business owners set wave outcomes with baselines and a sponsor per wave; the program lead records them in the strategy outline.
2. The program lead checks readiness, including license eligibility in the Copilot readiness report.
3. Eligible users get licenses through group-based licensing; the Cowork users' group is added to the spending policy for Cowork.
4. The pilot wave runs through the four phases.
5. Standard waves follow; each may start after the previous launch.
6. Once the pilot and at least one standard wave have closed and the kit is stable, the organization-wide launch enables all remaining Premium and Cowork users.

**Legend**: Boundary boxes show adoption resources, the program, the Microsoft 365 admin center, and adoption waves; numbered markers match the Steps list; dashed connectors are unnumbered (sponsorship, guidance from the Microsoft Adoption site, and the Cowork group added to the spending policy). Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows how the program moves from outcomes and readiness to licenses by group, a pilot wave, standard waves, and the organization-wide launch.

**Description**: In the program, the executive sponsor and business owners set wave outcomes, and the program lead records them using the Copilot Success Kit from the Microsoft Adoption hub. In the Microsoft 365 admin center, the program lead checks the Copilot readiness report; eligible users get licenses through group-based licensing, and the Cowork users' group is added to the spending policy for Cowork. The pilot wave (6–8 weeks) runs first, standard waves (8 weeks each) follow, and the organization-wide launch is the final wave.

**Sources**: [S-002], [S-003], [S-006], [S-068], [S-149], [S-150], [S-157], [S-559].

## Security, governance, and measurement implications

- **Security**: waves and the light track wait for section 05 controls (Identity and access, oversharing wave closure).
- **Governance**: the program lead is accountable for waves; the cost owner keeps license decisions (section 03).
- **Measurement**: baselines feed VAL-L, results feed VAL-O and ADO-O; stage evidence: [Measuring adoption](./measuring-adoption.md).

## Known limitations and status

Verified 2026-11-19.

- Microsoft's phase models differ [S-151], [S-288], [S-145].
- Wave sizes, durations, and the launch condition are North Star defaults, not Microsoft guidance.
- The Copilot readiness report is not yet released in GCC [S-157].
- Cowork is generally available for work or school accounts; personal accounts are in preview [S-021].

## Deferred detail

- Value reporting per wave against the baseline: [Value measurement](../09-measurement-kpis/value-measurement.md).
- Deferred: Organization-specific wave calendars and business unit sequencing (deepen in an organization-specific annex, outside the North Star)
- Industry-specific wave sequencing examples: [Worked examples](../08-integration-workflows/worked-examples.md) (example level; full catalogs stay organization-specific)

## Related sections

- [Adoption and change management overview](./index.md)
- [Training curriculum](./training-curriculum.md)
- [Champions and community](./champions-and-community.md)
- [Change management](./change-management.md)
- [Communication templates](./communication-templates.md)
- [Support and feedback](./support-and-feedback.md)
- [Measuring adoption](./measuring-adoption.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-068] Manage licenses for groups in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-group-licenses
- [S-145] Microsoft Copilot adoption and onboarding guide for IT admins: https://learn.microsoft.com/en-us/copilot/adopt/enablement-resources
- [S-149] Microsoft Copilot – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/
- [S-150] Copilot Success Kit – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/success-kit/
- [S-151] User Enablement Guide for Microsoft 365 Copilot (Copilot Success Kit): https://adoption.microsoft.com/files/copilot/3_UserEnablementGuide_Microsoft365Copilot.pptx
- [S-157] Microsoft Copilot Readiness Report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-readiness
- [S-288] Microsoft Copilot for AI Leaders – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/leaders/
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
