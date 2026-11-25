---
title: Champions and community
section: 07-adoption-change
status: foundation
audience: [program lead, business-unit governance lead, adoption champion, platform owner]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The champion program table, the Frontier subset, and the community channels table must sit together so a business unit can size, run, and renew its champion network and channels from one page.
---

# Champions and community

## Summary

Champions carry enablement into each team and bring feedback back, which makes adoption waves repeatable. The North Star sizes the network at about one champion per 50 users, at least one per team or site, with protected time, non-monetary recognition, yearly renewal, and replacement of inactive champions. A Frontier subset of about 10% of champions plus the platform team (the platform owner's team) tries new features first and is the default audience of section 11 [pilots](../11-continuous-evaluation/pilots-and-release-timing.md). Three internal channels scale peer learning: the Viva Engage Copilot adoption community, a monthly champion forum, and the section 06 maker community. Microsoft documents no champion ratio or time commitment, so these values are North Star defaults.

## Purpose and audience

Program leads and business-unit governance leads build and run the champion network and channels; adoption champions learn what the role involves; the platform owner enrolls the Frontier subset. The adoption champion role and business-unit governance are defined in [Operating model](../04-governance-operating-model/operating-model.md). Copilot Studio is out of scope.

## Key considerations

### Champion program defaults

North Star default, adjustable. Champions cover the full wave program ([program scope](./adoption-strategy.md)). Line managers (people managers) are not a governance role; the sponsor is the executive sponsor, an AI council member ([Operating model](../04-governance-operating-model/operating-model.md)).

| Element | North Star default | Why |
|---|---|---|
| Selection | Volunteers or line manager nominations, confirmed by the business-unit governance lead; uses Copilot daily, trusted by peers | Champions are business representatives, not IT support [S-152] |
| Ratio | About one per 50 users; at least one per team or site | A peer within reach of every team |
| Protected time | 2 hours a week during a wave's first 3 months, then 2 hours a month | Duties sit alongside the core job [S-152] |
| Responsibilities | Demonstrate scenarios, run team sessions, collect feedback, make re-enablement offers at the 30-day review; open sessions for low-usage groups when identifiable reports are not approved ([rule](./measuring-adoption.md)) | Peer learning and early feedback [S-152] |
| Cadence | Monthly champion forum (program lead) | Shares scenarios and feedback |
| Recognition | Non-monetary: role in performance goals, certificate or badge, early access through the Frontier subset, quarterly sponsor recognition | Microsoft suggests badges and praise [S-152] |
| Renewal | Yearly, with the champion and line manager | Keeps the role voluntary and current |
| Inactive champions | Monthly activity review (forum, sessions, offers) by the program lead; inactive after two months without activity; the business-unit governance lead names a replacement within one month | Coverage gaps otherwise go unnoticed |

### Champion network sizing example

Illustrative: 2,000 wave-program users in 25 teams on 4 sites need about 40 champions (2,000 ÷ 50), more than one per team and site, distributed by team size. That is about 80 protected hours a week during the first 3 months, and a Frontier subset of about 4 champions plus the platform team.

### Microsoft guidance on champions

- Champion ratio and time commitment: not documented by Microsoft (verified 2026-11-19); champion duties sit alongside the core job [S-152], [S-290]. Do not use third-party ratio figures.
- The Microsoft Champions Community is a free program with peer networking and access to Microsoft experts; communications are in English only [S-152], [S-153].
- The User Enablement Guide identifies champions in Get ready and launches the champion program in Onboard & engage [S-151]. Phase names differ across Microsoft pages (verified 2026-11-19); the wave mapping is in [Adoption strategy](./adoption-strategy.md).

### Frontier subset of champions

North Star default, adjustable: a named subset of about 10% of champions plus the platform team is enrolled in Frontier; everyone else stays on Standard release. The subset tests features against the [evaluation record](../11-continuous-evaluation/evaluation-criteria.md), prepares scenarios and messages for adopted features, and is the default named audience of section 11 [pilots](../11-continuous-evaluation/pilots-and-release-timing.md). Membership is reviewed at renewal.

Microsoft facts (preview, verified 2026-11-19) [S-223]: Frontier features are subject to change; admins enroll all users or specific users and groups with the AI Administrator, Security Administrator, or Office Apps Administrator role; enrolling needs no Copilot license, but Copilot Frontier features need one; Frontier agents published from 2026-03-29 reach only enrolled users.

### Community channels and moderation

| Channel | Purpose | Owner | Capability (source) |
|---|---|---|---|
| Viva Engage Copilot adoption community | Questions, tips, news for all employees, including the [light track](./adoption-strategy.md) | program lead administers; champions moderate | Prebuilt, with setup checklist and curated content; no Viva Suite or Copilot license [S-140] |
| Champion forum | Scenarios, feedback, Frontier findings, activity review | program lead | Private group and monthly meeting (North Star practice) |
| Maker community | Patterns, template requests ([maker enablement](../06-extensibility/maker-enablement.md)) | platform team; champions refer makers | For example Viva Engage [S-140] |
| Microsoft Champions Community | Champion skills, Microsoft experts | each champion, optional | Free external program [S-152], [S-153] |

Moderators apply the [acceptable use guidance](../05-security-compliance-responsible-ai/responsible-ai.md) and route problems through [Support and feedback](./support-and-feedback.md).

## Recommendations

1. Size and name the champion network per business unit before each wave.
2. Record protected time with each champion's line manager and add the role to performance goals.
3. Open the Viva Engage Copilot adoption community before the pilot wave and hold the champion forum monthly.
4. Enroll the Frontier subset through a Microsoft Entra group with the "Specific users and groups" option.
5. Review champion activity monthly, replace inactive champions within a month, and renew yearly.

## Diagrams

### D-07-09 – Champion lifecycle

**Tier**: generic

```mermaid
flowchart LR
  S["Select per team or site"] --> O["Onboard with champion track"]
  O --> A["Active: sessions, community, feedback"]
  A --> R["Review: monthly activity, yearly renewal"]
  R -->|"active"| N["Renew for a year"]
  R -->|"inactive or leaving"| X["Replace"]
  N --> A
  X --> S
```

**Legend**: Boxes are lifecycle stages; arrows show the order; labeled arrows are review outcomes.

**Caption**: Supports the decision on when a champion is renewed or replaced so that every team keeps a champion.

**Description**: Champions are selected per team or site, onboarded with the champion track, and become active through sessions, community work, and feedback. A review checks activity monthly and renewal yearly. An active champion is renewed for a year and stays active; an inactive or leaving champion is replaced, which starts a new selection.

**Sources**: North Star design; champion guidance in [S-152].

### D-07-10 – Champion network and community in Microsoft 365

**Tier**: product-specific

![Diagram of the champion network: in the business unit, the business-unit governance lead selects champions per team; the program's champion track onboards them; champions are active in the Viva Engage Copilot adoption community next to the champion forum and maker community; Frontier enrollment in the Microsoft 365 admin center gives the Frontier subset early features; the program's sponsor recognition reaches champions quarterly; and the program lead flags inactive champions to the business-unit governance lead for replacement.](./diagrams/champions-and-community.drawio.svg)

**Steps**:

1. The business-unit governance lead selects champions per team or site with line managers.
2. Champions are onboarded with the [champion track](./training-curriculum.md).
3. Champions are active in the community: they answer questions in the Viva Engage Copilot adoption community, join the monthly champion forum, and refer makers to the maker community.
4. An administrator in the platform team enrolls the Frontier subset and the platform team through "Specific users and groups"; the subset tests new features.
5. The executive sponsor recognizes champions each quarter.
6. In the monthly activity review, the program lead flags inactive champions to the business-unit governance lead, who replaces them.

**Legend**: Boundary boxes show the program, the business unit, the community, and the Microsoft 365 admin center; numbered markers match the Steps list; Microsoft 365 generic glyphs [S-002] show people, teams, the champion track, and recognition; the Viva Engage Copilot adoption community, the champion forum, the maker community, and Frontier enrollment in the Microsoft 365 admin center have no official icon and are labeled neutral shapes.

**Caption**: Shows who selects, trains, recognizes, and replaces champions, and where champions and the Frontier subset work.

**Description**: In the business unit, the business-unit governance lead selects champions, who serve teams and sites. The program's champion track onboards them. Champions are active in the Viva Engage Copilot adoption community, with the champion forum and the maker community in the same community. Frontier enrollment in the Microsoft 365 admin center gives the Frontier subset early features. Sponsor recognition reaches champions each quarter, and the program lead flags inactive champions to the business-unit governance lead for replacement.

**Sources**: [S-002], [S-140], [S-223].

## Security, governance, and measurement implications

- Champions hold no approval rights or admin roles; they are responsible for local adoption, and intake goes to the business-unit governance lead ([Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)).
- Frontier features may lack standard support commitments and service level agreements and are not covered by a HIPAA Business Associate Agreement; keep them away from regulated data and production processes until section 11 adopts them (verified 2026-11-19) [S-223].
- Champions see group-level adoption data only ([reporting privacy](./measuring-adoption.md)). Records of champion activity are personal data: keep program activity only and tell champions what is kept (Examples only; not legal advice).
- Champion coverage per team is part of ADO-L in [Measurement and KPIs](../09-measurement-kpis/kpi-catalog.md); active champions and a sustained Frontier subset are adoption evidence in [Roadmap and maturity](../10-roadmap-maturity/index.md).

## Known limitations and status

Verified 2026-11-19.

- Frontier is a preview; the unified release preferences experience is rolling out gradually from mid-November 2026; Frontier stays off until an admin turns it on for all users or for specific users and groups (verified 2026-11-19) [S-223].
- The Viva Engage community needs a tenant that runs Viva Engage; it carries no preview label and is treated as generally available [S-140].
- The Learn champion page links an MS-4007 path that now redirects to the Microsoft Adoption hub [S-290], [S-149].

## Deferred detail

- Industry-specific champion network examples: [Worked examples](../08-integration-workflows/worked-examples.md) (example level; full catalogs stay organization-specific)
- Champion coverage per stage: adoption clauses in [Stage criteria](../10-roadmap-maturity/stage-criteria.md); thresholds in [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md).
- Deferred: Country-specific champion recognition and incentive rules (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Adoption and change management overview](./index.md)
- [Adoption strategy](./adoption-strategy.md)
- [Training curriculum](./training-curriculum.md)
- [Support and feedback](./support-and-feedback.md)
- [Measuring adoption](./measuring-adoption.md)
- [Communication templates](./communication-templates.md)
- [Operating model](../04-governance-operating-model/operating-model.md)
- [Maker enablement](../06-extensibility/maker-enablement.md)
- [Continuous evaluation and improvement](../11-continuous-evaluation/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-140] The Copilot adoption community in Viva Engage: https://learn.microsoft.com/en-us/viva/engage/engage-365-copilot-adoption-platform
- [S-149] Microsoft Copilot – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/
- [S-151] User Enablement Guide for Microsoft 365 Copilot (Copilot Success Kit): https://adoption.microsoft.com/files/copilot/3_UserEnablementGuide_Microsoft365Copilot.pptx
- [S-152] Build a Champion Program guide: https://adoption.microsoft.com/files/champions/Build_Champions_Program_Guide.pptx
- [S-153] Microsoft Champions Community – Microsoft Adoption: https://adoption.microsoft.com/en-us/champions-community/
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-290] Champion Program Best Practices - Service Adoption Specialist: https://learn.microsoft.com/en-us/office365/customlearning/champ_education
