---
title: Training curriculum
section: 07-adoption-change
status: foundation
audience: [program lead, adoption champion, business owner, maker/developer, platform owner, operations and support]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The page is the single home of the training gate and Copilot Academy defaults and must hold the full track table, the Microsoft resources with status, and the Cowork module content so every audience's training can be planned from one page.
---

# Training curriculum

## Summary

Training follows entitlement and role. Everyone with Copilot Chat takes self-paced basics in Copilot Academy; Microsoft 365 Copilot (Premium) users get onboarding within two weeks; Cowork users complete a short Cowork and responsible-use module before access; people managers (line managers, not a governance role), champions, makers, and administrators have their own tracks. Microsoft's resources carry most content; the organization adds the Cowork module, the manager briefing, and local scenarios. Every end-user track teaches the acceptable use guidance owned by section 05: section 07 owns the training, section 05 the guidance content.

## Purpose and audience

For program leads, who own the curriculum, and for adoption champions, business owners, makers, platform owners, and operations and support (the service desk). The platform team is the platform owner's team. Copilot Studio is out of scope.

## Key considerations

### Training curriculum tracks

| Track | Audience | Modules | Format | Gate | Source (status) |
|---|---|---|---|---|---|
| Copilot Chat basics (light track) | All employees with Copilot Chat | Basics, prompting, responsible use, community | Self-paced; community | None; opens per the [program scope](./adoption-strategy.md) | Copilot Academy (available) [S-279]; Viva Engage community (available) [S-140] |
| Premium onboarding | Premium users | Copilot in apps, grounding and permissions, [persona scenarios](./personas-and-scenarios.md), acceptable use | Live session plus self-paced | Within two weeks; tracked, not gated | MS-4018 (available) [S-281]; Copilot Academy [S-279] |
| Cowork and responsible-use module | Premium users who need Cowork | See the Cowork module below | Self-paced or live, about 30 minutes | Before Cowork access | Organization content; Cowork (generally available) [S-021], [S-283] |
| Manager briefing | People managers in a wave | Per the briefing default | Live | Wave readiness ([Change management](./change-management.md)) | Organization content |
| Champion track | Adoption champions | Scenarios, demos, feedback, re-enablement, Frontier features | Live; champion forum | None ([Champions and community](./champions-and-community.md)) | Organization content; Build a Champion Program guide [S-152] |
| Maker track | Business makers, pro developers | Persona limits, templates, catalog search, risk tiers | Self-paced plus labs | Before Agent Builder sharing ([Maker enablement](../06-extensibility/maker-enablement.md)) | Section 06 templates |
| Administrator track | Platform team; operations and support | Copilot and agent administration, reports, settings | Self-paced | None | Admin path (available) [S-282]; readiness and rollout module [S-144]; IT admin guide [S-145] |

### Training gates and Copilot Academy availability

**North Star default, adjustable (training gates)**: Cowork access, which is membership in the Cowork spending policy group ([Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)), is granted only after the user completes the Cowork and responsible-use module (about 30 minutes). Microsoft 365 Copilot (Premium) users receive onboarding within their first two weeks, tracked but not gated. Why: access comes only from a spending policy that selects Cowork, and a low credit limit doesn't block access [S-006], so training is the practical control. Record completion in the organization's learning system; Viva Learning reporting is not a formal system of record [S-148].

**North Star default, adjustable (Copilot Academy availability)**: Copilot Academy stays available to all users, Microsoft's default, because the light track depends on it. It needs the Viva Learning Seeded or Viva Learning service plan; knowledge administrators can restrict it to Copilot-licensed users [S-279]. Restricting it needs a documented reason and replacement light-track content, for example Microsoft's Copilot help and learning page.

### Training Microsoft learning resources

Verified 2026-11-19.

- **Copilot Academy** (available): in Viva Learning, enabled by default for all Microsoft 365 users; duplicating and customizing it needs a Viva Suite or Viva Learning license [S-279].
- **"Draft, Analyze, and Present with Microsoft Copilot" (MS-4018)** (available): end-user path [S-281].
- **"Explore Microsoft 365 Copilot and agent administration"** (available): administrator path [S-282].
- **In-app Copilot onboarding** (Frontier preview): needs a Frontier-enrolled tenant; about 10–15 minutes; can show the organization's AI usage policy; reports completion only [S-148]. Enrolling users in Frontier needs no Copilot license [S-223]. Try it with the Frontier subset first.
- The earlier user enablement path MS-4007 now redirects to the Microsoft Adoption hub [S-149].
- Manager-specific Learn path: not documented by Microsoft (verified 2026-11-19).

### Training Cowork module content

- **Delegate multi-step work**: state the outcome, inputs, final result, constraints, and approvals (the adoption site's prompting framework) [S-289].
- **Approve actions**: the user approves each action before it happens [S-021]; skipping future prompts ("Don't ask again") applies only to the current conversation [S-119].
- **Watch credits**: Usage (in Settings and more) shows credits used, remaining, and the reset date; `/cost` shows usage and uses no credits; both are approximate [S-285]. At the limit, users can select "Request more" [S-289]. Credit rules: [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md).
- **When not to use Cowork** (North Star guidance): quick questions and single drafts belong in Copilot Chat or the apps; never delegate work you cannot review.
- **Acceptable use**: from [Responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md).
- Prerequisites: a Microsoft 365 Copilot license and usage-based billing for Cowork [S-283]. Teams piloting a workflow can use Microsoft's pilot charter and weekly scorecard [S-284].

### Training acceptable use in every end-user track

The light track, Premium onboarding, and the Cowork module all teach the section 05 acceptable use guidance, including Cowork approvals and AI-generated content disclosure ([Responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md)). Regulated business units with optional data-handling settings turned off get content that matches their settings ([Data protection](../05-security-compliance-responsible-ai/data-protection.md)).

### Training formats, languages, and accessibility

- Formats: self-paced (Copilot Academy, Learn), live (onboarding, briefing), in the flow of work (Prompt Gallery, tips), and community (Viva Engage).
- Languages: Copilot Academy in eight languages [S-279]; in-app onboarding English only, Windows and web only (Frontier preview) [S-148]; localize organization content for the main workforce languages.
- Accessibility: captioned, recorded live sessions; accessible slides and documents with alt text and transcripts.
- Frontline: 5–10 minute mobile-friendly modules scheduled on shift.

## Recommendations

1. Assign tracks from the section 03 license and spending policy groups so training follows entitlement.
2. Add users to the Cowork spending policy group only after they complete the Cowork module.
3. Keep Copilot Academy open to everyone; restrict it only with a documented reason and replacement content.
4. Track Premium onboarding within two weeks and follow up through champions.
5. Update modules when section 05 guidance or recurring support issues change.

## Diagrams

### D-07-07 – Training tracks by entitlement with gates

**Tier**: generic

```mermaid
flowchart LR
  A["All employees"] --> B["Basics track (self-paced)"]
  B --> C{"Full license?"}
  C -- "Yes" --> D["Onboarding within two weeks (tracked)"]
  D --> E{"Agentic access needed?"}
  E -- "Yes" --> F["Agentic and responsible-use module (about 30 minutes)"]
  F --> G["Gate: added to the access group"]
  M["People managers"] --> H["Manager briefing before launch"]
  CH["Champions and makers"] --> I["Champion and maker tracks"]
  AD["Administrators"] --> J["Administrator track"]
```

**Legend**: Rectangles are audiences, tracks, and the access step; diamonds are entitlement questions; arrow labels are answers.

**Caption**: Supports assigning training by entitlement and role and placing the only hard gate before agentic access.

**Description**: All employees take the self-paced basics track. Users with a full license get onboarding within two weeks, tracked but not gated. Users who need agentic access first complete a short agentic and responsible-use module and only then join the access group. People managers get a briefing before launch; champions and makers, and administrators, have their own tracks.

**Sources**: Facts only: [S-006], [S-279].

### D-07-08 – Training curriculum with Microsoft learning resources

**Tier**: product-specific

![Diagram of the training curriculum: all employees take Copilot Chat basics in Copilot Academy in Viva Learning; Premium and Cowork users onboard with Microsoft Learn paths within two weeks and complete the organization's Cowork module, after which they are added to the Microsoft Entra security group that the Cowork spending policy in the Microsoft 365 admin center scopes; managers get the manager briefing and champions and makers take their tracks; in-app onboarding is shown as a Frontier preview resource.](./diagrams/training-curriculum.drawio.svg)

**Steps**:

1. Everyone takes Copilot Chat basics in Copilot Academy.
2. Premium users onboard within two weeks, using Microsoft Learn paths.
3. Users who need Cowork complete the Cowork module.
4. The user is added to the Cowork spending policy group.
5. Managers are briefed before the wave launch.
6. Champions and makers take their tracks.

**Legend**: Boundary boxes show learners, Microsoft learning, organization content, and access; numbered markers match the Steps list; the dashed connector (unnumbered) shows that the spending policy scopes the group. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Shows which training each audience takes and where the Cowork gate sits before access.

**Description**: All employees take Copilot Chat basics in Copilot Academy. Premium and Cowork users onboard with Microsoft Learn paths and, if they need Cowork, complete the Cowork module; only then are they added to the Microsoft Entra security group that the Cowork spending policy in the Microsoft 365 admin center scopes. Managers, champions, and makers take the manager briefing and the champion and maker tracks. In-app onboarding is a Frontier preview resource.

**Sources**: [S-002], [S-003], [S-006], [S-148], [S-279], [S-281], [S-558], [S-559].

## Security, governance, and measurement implications

Cowork module completion is a wave readiness criterion in [Adoption strategy](./adoption-strategy.md) and supports the Agentic enterprise adoption evidence in [Roadmap and maturity](../10-roadmap-maturity/index.md). Light track reach and Copilot Academy completion extend ADO-L in [Measurement and KPIs](../09-measurement-kpis/kpi-catalog.md). Completion records are personal data: report them by group ([Measuring adoption](./measuring-adoption.md)); recurring [support issues](./support-and-feedback.md) change modules.

## Known limitations and status

Verified 2026-11-19.

- In-app onboarding is Frontier (preview) and not available to education or government cloud tenants [S-148].
- Restricting Copilot Academy to specific user groups is listed as an upcoming release [S-279].
- Usage and `/cost` show approximate credit usage, not billing records [S-285].

## Deferred detail

- Industry- and role-specific module catalogs: [Worked examples](../08-integration-workflows/worked-examples.md) (example level; full catalogs stay organization-specific)
- Training completion measures (ADO-L) and targets: [KPI catalog](../09-measurement-kpis/kpi-catalog.md) and [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md).
- Deferred: Organization-specific learning paths and learning system integration (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Adoption and change management overview](./index.md)
- [Personas and scenarios](./personas-and-scenarios.md)
- [Adoption strategy](./adoption-strategy.md)
- [Change management](./change-management.md)
- [Champions and community](./champions-and-community.md)
- [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)
- [Responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md)
- [Maker enablement](../06-extensibility/maker-enablement.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-119] Application card: Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card
- [S-140] The Copilot adoption community in Viva Engage: https://learn.microsoft.com/en-us/viva/engage/engage-365-copilot-adoption-platform
- [S-145] Microsoft Copilot adoption and onboarding guide for IT admins: https://learn.microsoft.com/en-us/copilot/adopt/enablement-resources
- [S-148] Roll out Microsoft Copilot onboarding (Frontier): https://learn.microsoft.com/en-us/copilot/adopt/roll-out-copilot-onboarding
- [S-149] Microsoft Copilot – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/
- [S-152] Build a Champion Program guide: https://adoption.microsoft.com/files/champions/Build_Champions_Program_Guide.pptx
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-279] Microsoft Copilot Academy: https://learn.microsoft.com/en-us/viva/learning/academy-copilot
- [S-281] Draft, Analyze, and Present with Microsoft Copilot MS-4018: https://learn.microsoft.com/en-us/training/paths/draft-analyze-present-microsoft-365-copilot/
- [S-144] Assess readiness and roll out Microsoft Copilot (training module): https://learn.microsoft.com/en-us/training/modules/enable-manage-microsoft-365-copilot/
- [S-282] Explore Microsoft 365 Copilot and Agent Administration: https://learn.microsoft.com/en-us/training/paths/explore-microsoft-365-copilot-agent-administration/
- [S-283] Get started with Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/get-started
- [S-284] Pilot, decide, and operate a Copilot Cowork workflow: https://learn.microsoft.com/en-us/copilot/cowork/guidance/pilot-decide-operate
- [S-285] Understand your Copilot Credit usage across usage-based billing features: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-cost
- [S-289] Microsoft Copilot Cowork – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/cowork/ai-leader/
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
