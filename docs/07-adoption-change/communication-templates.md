---
title: Communication templates
section: 07-adoption-change
status: foundation
audience: [program lead, platform owner, cost owner, adoption champion, business owner]
last-reviewed: 2026-12-24
diagram-style: reference
length-justification: The nine templates must sit with the organizational message roles, requirements, and targeting limits so a program lead can produce every wave and license notice correctly from one page.
---

# Communication templates

## Summary

Reusable messages carry an adoption wave from announcement to habit and link it to the license review and new features. This page holds nine templates with placeholders. One explains to employees and works councils what Copilot does in meetings and calls. The 30-day notice is a custom organizational message to Microsoft's "Inactive Copilot users" segment, so admins see no names. The page homes the North Star default for organizational message roles; timing is on [Change management](./change-management.md), and license rules stay in section 03.

## Purpose and audience

Program leads, platform owners, cost owners, adoption champions, and business owners use these templates. The executive sponsor (an AI council member, see the [operating model](../04-governance-operating-model/operating-model.md)) signs the announcement; people managers (line managers, not a governance role) get the manager templates. Copilot Studio is out of scope.

## Key considerations

### Communication templates: organizational message roles and requirements

North Star default, adjustable: the program lead holds the Organizational Messages Writer role, the platform owner holds the Organizational Messages Approver role, and the cost owner stays accountable for the 30-day and 60-day notice content under section 03 and signs off those templates.

Microsoft requirements (verified 2026-11-19) [S-291]:

- Fully custom messages and advanced targeting, including usage segments, need a Microsoft 365, Office 365, or Windows Enterprise E3 or E5 tenant license.
- Authors need the Writer role; custom messages need approval by an Approver who is not the author, or are rejected at their end date; premade messages need none.
- Windows delivery needs Windows 11 Enterprise 24H2 or 25H2 on Microsoft Entra joined or hybrid joined devices; email is limited to eight premade, non-customizable templates.

Replace every `<placeholder>`, add no personal data or tenant details, use `<Copilot app link>`, promise only what the recipient's [entitlement](../03-licensing-and-cost/entitlements-and-license-planning.md) includes, and label preview features with status. Microsoft sends a welcome email at license assignment [S-146]; the Copilot Success Kit's user engagement templates, including a leadership intro email, are an alternative source [S-150].

### Communication templates: wave messages

**Leadership announcement**:

```text
Subject: Microsoft 365 Copilot comes to <business unit> on <launch date>
Audience: Users and people managers in <wave name>
Body: From <launch date>, <number> colleagues get Microsoft 365 Copilot (<roles> also get Copilot Cowork). Our goal: <wave outcome and baseline>. You stay responsible for what you share. We report adoption for groups, not to assess individuals.
Call to action: Join the Copilot community: <community link>
Owner: executive sponsor (sender); program lead (drafts)
```

**Invitation and readiness**:

```text
Subject: Get ready for Copilot on <launch date>
Audience: Users in <wave name>
Body: Your license arrives on <launch date> with Microsoft's welcome email. Before then: complete <onboarding module> (Cowork users: <Cowork module> first), join the launch session on <date>, and bring one task to speed up. Champion: <champion channel>.
Call to action: Accept the launch session invitation: <meeting link>
Owner: business owner (sender); program lead (sends)
```

**Launch-day message**:

```text
Subject (title): Copilot is ready for you
Audience: Users in <wave name> (organizational message or Teams post)
Body (message): Start with <scenario 1> and <scenario 2> for <role group>. Check what Copilot produces before you share it.
Link: <Copilot app link>
Call to action: Try one scenario today
Owner: program lead
```

**Weekly tip**:

```text
Subject: Copilot tip <number>: <task>
Audience: Wave users during the support period
Body: This week: <scenario>. Try: "<prompt>". Why it helps: <benefit>. Watch out: <known limit>.
Call to action: Share your result in <community link>
Owner: adoption champion
```

**Manager briefing invitation**, following the [manager briefing default](./change-management.md):

```text
Subject: Manager briefing before Copilot launches in <business unit>
Audience: People managers in <wave name>
Body: Join a <duration> briefing on <date options>: the wave outcome, modeling Copilot use, answering job and monitoring questions, and group-level reporting.
Call to action: Register by <date>: <registration link>
Owner: program lead (sender); business owner (co-host)
```

### Communication templates: license review and feature messages

Timing and decisions follow [License lifecycle](../03-licensing-and-cost/license-lifecycle.md); the offer follows the [re-enablement default](./measuring-adoption.md). The 30-day notice targets the "Inactive Copilot users" segment: licensed users with no Copilot use in the prior 28 days, on Windows surfaces. Microsoft selects the recipients, so the 28-day window delivers it about two days before the section 03 review (verified 2026-11-19) [S-291]. Learn lists usage targeting for Teams notifications yet says they support only Microsoft Entra group targeting (conflicting, verified 2026-11-19) [S-291]. Open champion sessions cover users the message cannot reach. Without custom messages, use Microsoft's premade usage-report message (three message types linking to Microsoft help; Windows 11 users inactive for a rolling 30 days; restrictable to Microsoft 365 groups) [S-147].

**30-day inactivity notice**:

```text
Subject (title): Get more from Copilot in <offer length>
Audience: "Inactive Copilot users" usage segment (custom organizational message; no names shown)
Body (message): Haven't used Copilot lately? <Champion team> offers <re-enablement offer>.
Link: <booking or scenario page link>
Call to action: Book a session or open the scenarios
Owner: program lead (Writer); platform owner (Approver); cost owner signs off
```

**30-day manager variant**, by email, only when identifiable reports are approved:

```text
Subject: Copilot license review in your team
Audience: Manager of <user name>
Body: <User name> has not used Microsoft 365 Copilot for <review period>. <Champion name> will offer <re-enablement offer>. If the license is needed, tell <cost owner contact> by <date>.
Call to action: Encourage the session or justify the license
Owner: cost owner (signs off); program lead (sends)
```

The **60-day reclamation notice** is used only when identifiable reports are approved; otherwise the group-level fallback on [Measuring adoption](./measuring-adoption.md) applies. Users keep Copilot Chat; Cowork needs the Microsoft 365 Copilot license [S-020].

```text
Subject: Your Microsoft 365 Copilot license will be reassigned on <date>
Audience: User and manager
Body: Your license shows no use since <last activity date>. Under <license policy link>, it returns to the pool on <date> unless a justification is recorded. You keep Copilot Chat. <Cowork users only:> Copilot Cowork access ends with the license. To ask again later: <request process>.
Call to action: Manager: send a justification to <cost owner contact> by <date>
Owner: cost owner (sender); platform owner (runs the change)
```

The **adopted-feature announcement** follows the [section 11 evaluation](../11-continuous-evaluation/adoption-decisions.md); the [Frontier subset](./champions-and-community.md) prepares scenarios.

```text
Subject: New in Copilot: <feature> (<status>)
Audience: <users who get the feature, by entitlement>
Body: What changed: <summary>. Who gets it: <entitlement or group> from <date>. How to use it: <scenario link>. Known limits: <limits>. Status: <status> (verified <date>).
Call to action: Try it and give feedback in <community link>
Owner: program lead
```

### Communication templates: Copilot in meetings and calls

Send this message before the first wave to everyone in the organization, because people without a license also join meetings where Copilot runs. Share the same text with employee representatives and works councils. It describes the values in the [Teams meeting and calling policy baseline](../05-security-compliance-responsible-ai/teams-meeting-policy-baseline.md), so change the text if the AI council approves a deviation. Leave out the regional lines if you have no works council or regulated regions.

**Copilot in your meetings and calls**:

```text
Subject: Copilot in your meetings and calls
Audience: All employees, with or without a Copilot license; employee representatives and works councils

Body:
The organizer's setting applies to the whole meeting, wherever you work. To record or transcribe, you also need permission in your own settings.

When Copilot runs
- Copilot runs when someone with a license uses it. In most meetings, it works during and after the meeting once someone starts transcription.
- In meetings organized by colleagues in <works council or regulated regions> or <sensitive roles>, it works only during the meeting by default.

Recording and transcripts
- Most meetings: a transcript is saved once someone starts transcription. The organizer can choose "Only during the meeting" instead.
- Organized by <works council or regulated regions>: no transcript is saved unless someone starts transcription. Recording in Teams is off.
- Organized by <sensitive roles>: recording and transcription in Teams are off.
- These settings cover our own recordings. If someone from another company joins, that company may have to record the meeting or call for compliance, and our settings can't stop it. Organizers and presenters are notified and can remove that person.
- When someone starts recording or transcription in our meetings, everyone else is muted, with cameras and sharing off. You are asked to agree when you want to speak, turn on your camera or share content. If you answer No, you can only watch and listen.
- Teams automatically records agreement and only sends a notification for Teams Rooms and supported third-party video devices. If you join through a room's device, you aren't asked individually.
- Meetings organized by another company follow that company's settings.

What can be kept without a transcript
- What people ask Copilot in a meeting, and its answers, if our retention rules cover them.
- An AI summary of the meeting, and notes from Facilitator, the shared AI note-taker, where it is available.

Who sees what you ask
- Other participants can't see what you ask Copilot or its answers. Ask <privacy or support contact> how retained prompts and answers are handled for compliance.
- What you ask Facilitator, and its answers, are in the meeting chat for everyone in the meeting from our organization.

Calls
- One-to-one calls: Copilot can be used, but you can't record or transcribe the call, and what you ask Copilot isn't saved after it. Someone at another company can still record the call if their company allows it. If participant agreement applies to a one-to-one call you join by phone, Teams automatically records your agreement and only sends a notification.
- Group calls: Copilot can be used. Recording and transcription follow the meeting settings, so a group call can be recorded or transcribed. If you dial into a meeting or group call by phone, Teams asks you to agree when participant agreement applies.

If you organize a meeting
- If the Copilot setting isn't locked, open the meeting options and set it to Off. This also turns off recording and transcription in Teams, but not another company's compliance recording. With the locked sensitive meeting template, you can't select Off: the setting stays at "Only during the meeting." If your meeting policy allows transcription and someone starts it, Copilot can also be used after the meeting.
- If you're in <sensitive roles> and don't have the locked template, choosing "During and after the meeting" makes Copilot unavailable because the meeting can't be transcribed.

Call to action: Check the Copilot setting in your next meeting. Ask questions in <privacy or support contact>.
Owner: program lead (sender); platform owner (confirms the settings); legal and privacy teams (review)
```

## Recommendations

1. Assign the Writer and Approver roles and the cost owner sign-off before the first wave, and submit custom messages early enough for approval.
2. Pair the 30-day organizational message with open champion sessions for users it cannot reach.
3. Send manager notices and the 60-day notice only when identifiable reports are approved.
4. Review templates at every wave close and record changes in the wave-close summary.

## Diagrams

### D-07-13 – Template use along the wave timeline

**Tier**: generic

```mermaid
flowchart LR
  P["Prepare: leadership announcement, manager briefing invitation, invitation"] --> L["Launch: launch-day message"]
  L --> S["Support: weekly tips"]
  S --> R["Review: results and next steps"]
  L --> N1["Inactive at 30 days: notice and re-enablement offer"]
  N1 --> N2["Inactive at 60 days: reclamation notice"]
  R --> F["After the wave: adopted-feature announcements"]
```

**Legend**: Rectangles are wave phases or license review points with the templates used there; arrows show time order.

**Caption**: Supports choosing which template to send at each point of a wave and of the license review.

**Description**: In the prepare phase, the leadership announcement, the manager briefing invitation, and the invitation go out; the launch-day message follows at launch, weekly tips during support, and results at review. In parallel, users without activity get the 30-day notice with the re-enablement offer and, if still inactive, the 60-day reclamation notice. After the wave, adopted-feature announcements continue.

**Sources**: North Star design; no product facts.

### D-07-14 – Communication templates in Microsoft 365

**Tier**: product-specific

![Diagram of communication templates: the program lead, adoption champions, and cost owner author three template groups; wave messages go out through Viva Engage, Microsoft Teams, and organizational messages in the Microsoft 365 admin center; the 30-day notice goes as a custom organizational message and the 60-day notice by email; adopted-feature announcements go by email; all channels reach users, and email also reaches people managers.](./diagrams/communication-templates.drawio.svg)

**Steps**:

1. The leadership announcement is posted in Viva Engage and emailed by the executive sponsor.
2. The invitation and readiness message goes with a Teams meeting invitation to the launch session.
3. The launch-day message goes out as an organizational message; champions' weekly tips follow in Viva Engage and Teams.
4. The 30-day notice with the re-enablement offer goes as a custom organizational message to inactive Copilot users (the premade usage-report message is the alternative).
5. The 60-day reclamation notice goes by email to the user and manager, only when identifiable reports are approved.
6. The adopted-feature announcement goes by email to the users who get the feature and is posted in Viva Engage.

**Legend**: Boundary boxes show authors, templates, delivery, and recipients, with the Microsoft 365 admin center nested in delivery; numbered markers match the Steps list; dashed connectors show authorship; unnumbered solid connectors show delivery to recipients. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows which channel carries each template, who authors and signs it off, and who receives it.

**Description**: The program lead authors wave messages, the cost owner signs off the 30-day and 60-day notices, and adoption champions prepare adopted-feature scenarios. Wave messages go through Viva Engage, Microsoft Teams, and organizational messages in the Microsoft 365 admin center. The 30-day notice goes as a custom organizational message; the 60-day notice and adopted-feature announcements go by email. All channels reach users; email also reaches people managers.

**Sources**: [S-002], [S-140], [S-146], [S-147], [S-291], [S-559].

## Security, governance, and measurement implications

- Writer and Approver separation plus cost owner sign-off keep notices aligned with section 03; manager notices follow the reporting privacy default on [Measuring adoption](./measuring-adoption.md).
- Organizational message seen and click counts can feed adoption signals [S-291] ([Measurement and KPIs](../09-measurement-kpis/index.md)).

## Known limitations and status

Verified 2026-11-19.

- Whether report name concealment affects usage targeting of organizational messages is not documented by Microsoft [S-291].
- Usage targeting for Teams notifications is described inconsistently [S-291]; the premade usage-report message uses 30 days, the custom segment 28 days [S-147], [S-291].

## Deferred detail

- Industry-specific template variants and worked examples: [Worked examples](../08-integration-workflows/worked-examples.md) (example level; full catalogs stay organization-specific)
- Covered in [Automation catalog](../11-continuous-evaluation/automation-catalog.md).
- Deferred: Localized notice texts and sending tool configuration (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Adoption and change management overview](./index.md)
- [Change management](./change-management.md)
- [Adoption strategy](./adoption-strategy.md)
- [Champions and community](./champions-and-community.md)
- [Measuring adoption](./measuring-adoption.md)
- [License lifecycle](../03-licensing-and-cost/license-lifecycle.md)
- [Continuous evaluation and improvement](../11-continuous-evaluation/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-140] The Copilot adoption community in Viva Engage: https://learn.microsoft.com/en-us/viva/engage/engage-365-copilot-adoption-platform
- [S-146] Welcome users, create organizational messages, and enable feedback for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/adopt/enable-users
- [S-147] Drive adoption with Microsoft Copilot Usage report Organizational Messaging: https://learn.microsoft.com/en-us/copilot/adopt/track-copilot-adoption
- [S-150] Copilot Success Kit – Microsoft Adoption: https://adoption.microsoft.com/en-us/copilot/success-kit/
- [S-291] Organizational messages in Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/misc/organizational-messages-microsoft-365
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
