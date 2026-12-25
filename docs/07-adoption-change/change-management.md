---
title: Change management
section: 07-adoption-change
status: foundation
audience: [program lead, AI council, business owner, adoption champion, business-unit governance lead, operations and support]
last-reviewed: 2026-12-24
diagram-style: reference
length-justification: The stakeholder map, both North Star defaults, the works council examples, and the communication and reporting tables must sit together so a program lead can plan the change for one wave from one page.
---

# Change management

## Summary

People adopt Microsoft 365 Copilot and Copilot Cowork when leaders model use and concerns about jobs, monitoring, and quality get clear answers. This page maps the stakeholders of an adoption wave, sets the roles of the executive sponsor (an AI council member, see the [operating model](../04-governance-operating-model/operating-model.md)) and people managers (line managers, not a governance role), and gives concern responses, works council examples, and a communication calendar for one standard wave. It homes two North Star defaults: the manager briefing and progress reporting. Message texts are on [Communication templates](./communication-templates.md).

## Purpose and audience

The program lead plans the change for each wave. Business owners, the executive sponsor, and business-unit governance leads lead their part. Adoption champions and operations and support (the service desk) use the concern responses. Wave sizes and timing are on [Adoption strategy](./adoption-strategy.md). Copilot Studio is out of scope.

## Key considerations

### Change management stakeholder map

| Stakeholder | Concern | Role in the change | Message owner |
|---|---|---|---|
| Executive sponsor | Outcome, risk, cost | Announces; removes blockers; models use | program lead |
| Business owners | Outcome, team time | Own the outcome; name champions; confirm readiness | program lead |
| People managers | Jobs, monitoring, team time | Get briefed; model use; protect learning time | business owner |
| Employees | Job impact, monitoring, quality | Learn, try scenarios, give feedback | executive sponsor, then program lead |
| Employee representatives or works council | Monitoring, data use, jobs | Consulted, or approve, where required | business owner with HR |
| IT and service desk | Tickets, access requests | Knowledge articles; routing | platform owner |
| security and compliance reviewer | Data exposure, reporting scope | Confirms controls and reporting stance | program lead |

### Change management: sponsor and manager roles

- **Executive sponsor**: says why the wave matters, appears at launch, answers job questions, and recognizes champions quarterly ([Champions and community](./champions-and-community.md)).
- **Business owner**: owns the outcome and baseline, signs the invitation, and joins the wave review.
- **People managers**: model use in team routines, give time to learn, and see adoption only at group level.
- **Manager briefing (North Star default, adjustable)**: about 45 minutes before launch on the wave outcome, modeling use (for example drafting a team update with Copilot), responding to job and monitoring concerns, and the group-level reporting stance. At least 80% of the wave's people managers briefed is a wave readiness criterion ([readiness checklist](./adoption-strategy.md)). The program lead runs it with champions ([Training curriculum](./training-curriculum.md)).

### Change management: concerns and responses

- **Job impact**: describe the outcome as tasks that get faster or better, let teams shape scenarios, and let the sponsor answer job questions; never promise what is not decided.
- **Monitoring**: state the group-level reporting stance: adoption is reported for groups above a minimum size; per-user activity serves only the section 03 license review and section 05 security incident investigations ([Measuring adoption](./measuring-adoption.md); [measurement privacy](../09-measurement-kpis/measurement-privacy.md)).
- **Quality and trust**: Copilot can be wrong, so users check outputs; Cowork asks for approval before actions [S-021]. Wrong answers go to [Support and feedback](./support-and-feedback.md); use rules are in [Responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md).
- **Shadow AI**: steer people to approved tools such as Copilot Chat [S-020]; controls stay in [Data protection](../05-security-compliance-responsible-ai/data-protection.md).

### Change management: employee representatives and works councils

Examples only; not legal advice. Some countries or regions require employers to consult employee representatives or seek works council approval before deploying certain technology; Microsoft's Viva Insights privacy guidance names Germany and the Netherlands as examples [S-155]. Where this applies:

- engage before the pilot wave and plan the lead time into the wave calendar;
- share the purpose, the data each report shows, the minimum group size, and whether report names stay concealed ([Measuring adoption](./measuring-adoption.md));
- share what Copilot does in meetings and calls, including what can be kept without a transcript, in the same words employees get ([Copilot in your meetings and calls](./communication-templates.md#communication-templates-copilot-in-meetings-and-calls));
- record the outcome with the privacy assessment ([Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md)).

### Change management: communication calendar for one standard wave

Phases follow the [wave default](./adoption-strategy.md). Microsoft sends a welcome email when a license is assigned, and admins can schedule organizational messages [S-146]; the community runs in Viva Engage [S-140]. Texts: [Communication templates](./communication-templates.md).

| When | Audience | Message | Channel | Owner |
|---|---|---|---|---|
| Prepare week 1 | Wave users and managers | Leadership announcement | Email, Viva Engage | executive sponsor |
| Prepare week 1 | People managers | Manager briefing invitation | Email, Teams meeting | program lead |
| Prepare week 2 | Wave users | Invitation and readiness | Email, Teams meeting | business owner |
| Launch day | Wave users | Launch-day message | Organizational messages, Teams | program lead |
| Support weeks 1–4 | Wave users | Weekly tip | Viva Engage, Teams | adoption champion |
| Section 03 30-day review | Inactive users | 30-day notice with re-enablement offer | Organizational messages | program lead |
| Review weeks | Wave users and managers | Results and next steps | Viva Engage, email | business owner |

An existing change framework, such as Prosci ADKAR or Kotter's eight steps, can map onto the journey in D-07-11; the North Star requires none.

### Change management: progress reporting

North Star default, adjustable: the program lead reports in a fixed rhythm with group-level data only. KPI definitions: [Measurement and KPIs](../09-measurement-kpis/index.md); forum: [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md).

| Report | Audience | Cadence | Content | Owner | Forum |
|---|---|---|---|---|---|
| Adoption report (one page) | Executive sponsor, business owners | Monthly | Wave status; ADO and VAL KPIs; risks; decisions needed | program lead | Sent directly |
| AI council summary | AI council | Quarterly, at one monthly meeting | Trends across waves; KPIs; risks; decisions needed | program lead, as council secretary | AI council |
| Wave-close summary | Executive sponsor, business owner, champions | After each wave review | Outcome versus baseline; support targets; kit changes | program lead | Wave review |

The wave-close summary records whether the kit is stable, as the organization-wide launch condition requires ([Adoption strategy](./adoption-strategy.md)).

## Recommendations

1. Build the stakeholder map in each wave's prepare phase with a message owner per stakeholder.
2. Launch only when at least 80% of the wave's people managers are briefed.
3. Where employee representatives or a works council must be involved, start before the pilot wave (examples only; not legal advice).
4. Answer job and monitoring concerns with the sponsor's message and the group-level stance, never with individual usage data.
5. Run the communication calendar with the shared templates and send the three progress reports.

## Diagrams

### D-07-11 – Change journey for an adoption wave

**Tier**: generic

```mermaid
flowchart LR
  A["Awareness: sponsor announcement"] --> B["Understanding: manager briefing and invitation"]
  B --> C["Trial: launch and first scenarios"]
  C --> D["Habit: weekly tips and champion help"]
  D --> E["Advocacy: shared examples and new champions"]
  C -. "concerns and feedback" .-> B
  E -. "next wave" .-> A
```

**Legend**: Rectangles are stages of the change journey with the activities that move people to the next stage; solid arrows show progression; dashed arrows are loops.

**Caption**: Supports deciding which message or enablement activity a group needs next, based on its stage in the journey.

**Description**: People move from awareness (sponsor announcement) to understanding (manager briefing and invitation), trial (launch and first scenarios), habit (weekly tips and champion help), and advocacy (shared examples and new champions). Concerns and feedback during trial return the group to understanding; advocates seed awareness in the next wave.

**Sources**: North Star design; no product facts.

### D-07-12 – Change management for a wave in Microsoft 365

**Tier**: product-specific

![Diagram of change management for a wave: the executive sponsor and AI council announce through a leadership announcement and consult the works council where required; the business owner briefs people managers, who answer concerns in Teams; the program lead sends launch messages through organizational messages, with email as a further channel; employees give feedback in the Viva Engage community, which the program lead collects; the program lead reports progress to the executive sponsor and AI council.](./diagrams/change-management.drawio.svg)

**Steps**:

1. The executive sponsor announces the wave (leadership announcement, also by email).
2. The works council or employee representatives are consulted where required (examples only; not legal advice).
3. The business owner and program lead brief people managers.
4. The program lead sends launch messages as organizational messages; email carries invitations (dashed).
5. People managers answer concerns in team meetings and chats in Teams.
6. Feedback from employees in the Viva Engage community is collected by the program lead.
7. The program lead reports progress to the executive sponsor and the AI council.

**Legend**: Boundary boxes show leaders, the program, channels, and employees and representatives; numbered markers match the Steps list; unnumbered solid connectors show delivery to employees; dashed connectors are supporting flows. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows who announces, consults, briefs, sends, answers, collects, and reports in a wave, and through which channels.

**Description**: In the leaders box, the executive sponsor and AI council announce the wave through a leadership announcement and consult the works council where required; the business owner briefs people managers, who answer concerns in Teams. The program lead sends launch messages as organizational messages and invitations by email. All channels reach the employees in the wave. Employees give feedback in the Viva Engage community; the program lead collects it and reports progress to the executive sponsor and AI council.

**Sources**: [S-002], [S-140], [S-146], [S-155], [S-559].

## Security, governance, and measurement implications

- Per-user activity is personal data used only for the section 03 [license review](../03-licensing-and-cost/license-lifecycle.md) and section 05 [incident investigations](../05-security-compliance-responsible-ai/incident-response.md); reporting privacy is homed on [Measuring adoption](./measuring-adoption.md).
- Decisions raised in the AI council summary follow section 04 decision rights; progress reports add no KPI ids.

## Known limitations and status

- Copilot-specific works council guidance is not documented by Microsoft (verified 2026-11-19); the Viva Insights privacy page names the country examples [S-155].
- Custom organizational messages need an E3 or E5 tenant license and an approver; see [Communication templates](./communication-templates.md) (verified 2026-11-19) [S-291].

## Deferred detail

- Deferred: Country-specific works council and employee representative requirements (deepen in 05-security-compliance-responsible-ai)
- Value reporting and baselines behind the progress reports: [Value measurement](../09-measurement-kpis/value-measurement.md).

## Related sections

- [Adoption and change management overview](./index.md)
- [Adoption strategy](./adoption-strategy.md)
- [Communication templates](./communication-templates.md)
- [Training curriculum](./training-curriculum.md)
- [Champions and community](./champions-and-community.md)
- [Support and feedback](./support-and-feedback.md)
- [Measuring adoption](./measuring-adoption.md)
- [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-140] The Copilot adoption community in Viva Engage: https://learn.microsoft.com/en-us/viva/engage/engage-365-copilot-adoption-platform
- [S-146] Welcome users, create organizational messages, and enable feedback for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/adopt/enable-users
- [S-155] Advanced analysis privacy: https://learn.microsoft.com/en-us/viva/insights/advanced/privacy/privacy
- [S-291] Organizational messages in Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/misc/organizational-messages-microsoft-365
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
