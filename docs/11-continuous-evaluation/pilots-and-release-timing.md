---
title: Pilots and release timing
section: 11-continuous-evaluation
status: foundation
audience: [program lead, platform owner, adoption champion, security and compliance reviewer]
last-reviewed: 2026-11-25
diagram-style: reference
length-justification: Scoping controls, pilot defaults and result rule, release timing, and freezes stay together so one pilot or early observation is planned and timed from one page.
---

# Pilots and release timing

## Summary

This page homes the North Star defaults for pilots and release timing. A pilot runs only where Microsoft offers a scoping control; otherwise early observation watches the rollout and its first users. Generally available changes are piloted for 2 weeks with the Frontier subset plus affected users, Frontier or preview features for at least 4 weeks with the Frontier subset only. The page also sets the pilot result rule, concurrent pilots, release timing, and business change freezes.

## Purpose and audience

The program lead plans pilots and keeps the pilot calendar; the platform owner applies scoping controls and watches rollouts; adoption champions in the Frontier subset try preview features first; the security and compliance reviewer checks data restrictions and pilot incidents. Copilot Studio is out of scope; commercial cloud is assumed.

## Key considerations

### Pilots and release timing: scoping controls

Triage records which scoping control applies, if any ([Change intake](./change-intake.md)).

| Change | Scoping control | Pilot or early observation | Source |
|---|---|---|---|
| Frontier features and agents | Frontier enrollment for users or groups; up to 3 hours to apply | Pilot, Frontier subset | [S-223] |
| Agents in Copilot Chat | User access for specific users or groups; agent and plugin access by publisher | Pilot | [S-087] |
| Plugins, skills, MCP servers, connectors | Deployment to groups; tool block; connector staged rollout | Pilot | [S-126], [S-084], [S-255], [S-164] |
| Cowork access and models | Spending policies with customized model templates, one policy per service ([section 03 rule](../03-licensing-and-cost/spending-policy-patterns.md)) | Pilot | [S-063], [S-045] |
| Model providers | AI providers setting for users or groups | Pilot | [S-231] |
| Copilot settings | Some scope to users or groups; others are tenant-wide | Pilot where scoped | [S-486] |
| Services under release preferences | Deferred release for groups, tagged features only | Early observation; Deferred groups wait about 30 days | [S-224], [S-499] |
| Copilot generally available features without a toggle | None; gradual rollout that Microsoft may pause | Early observation | [S-220], [S-499] |

### Pilots and release timing: scoping control rule

North Star default, adjustable. A pilot runs only where a scoping control exists. Without one, early observation replaces it: the platform owner watches the Message center rollout status and the first users who receive the change (for example audit records, DLP events, support tickets), which also confirms undocumented evidence ([Evaluation criteria](./evaluation-criteria.md)), with communication and support ready before the rollout widens. A change announced ahead is decided first, and early observation during rollout sets its compensating controls; a launch-day change or one first seen at rollout is observed before the decision. Where the change can be turned off tenant-wide, the options are adopt, adopt with conditions, defer, or decline, otherwise accept and prepare ([Adoption decisions](./adoption-decisions.md)).

### Pilots and release timing: pilot plan

North Star default, adjustable, for the rows homed on this page. The plan is set in the evaluation record before the pilot starts.

| Field | Default | Home |
|---|---|---|
| Audience | Generally available: a Microsoft Entra group of the Frontier subset plus affected users; Frontier or preview: the Frontier subset only | This page; [07](../07-adoption-change/champions-and-community.md) |
| Release audience | Frontier for preview; Standard by default; Deferred where it covers the service | [10](../10-roadmap-maturity/capabilities-and-controls.md) |
| Duration | 2 weeks generally available; at least 4 weeks Frontier or preview | This page |
| Extension | Once, same duration; then a decision is due | This page |
| Start and end dates | Recorded; the pilot period, including the extension, pauses the decision clock | [Adoption decisions](./adoption-decisions.md) |
| Success measures | Section 09 measures with baselines (for example satisfaction), set before the start | [09](../09-measurement-kpis/kpi-catalog.md) |
| Data restrictions | Frontier or preview: no regulated data or production processes | This page |
| Feedback | Section 07 support, group level only | [07](../07-adoption-change/support-and-feedback.md) |
| Rollback | The scoping control narrows the group or turns the setting off | This page |
| Concurrency | At most 3 per audience | This page |

A Frontier or preview feature reaches no [adoption wave](../07-adoption-change/adoption-strategy.md) until it is generally available.

### Pilots and release timing: pilot result

North Star default, adjustable:

- **Pass**: no Critical or High incident caused by the feature ([section 05 severities](../05-security-compliance-responsible-ai/incident-response.md)), no blocking criterion turned to fail, the success measures met, and no unresolved support blocker; leads to adopt or adopt with conditions; a Frontier or preview feature stays with the Frontier subset and reaches no adoption wave until it is generally available.
- **Mixed**: no such incident or blocking fail, but a measure or support blocker is still open; allows the one extension.
- **Fail**: such an incident or a blocking fail; leads to defer or decline, and rollback runs.

Early observation applies the same checks to set compensating controls.

### Pilots and release timing: concurrent pilots

North Star default, adjustable: at most 3 pilots run at once per audience, never two on the same app or success measure; further pilots queue by the backlog priority order ([Process and currency](./process-and-currency.md)). The program lead keeps the pilot calendar (tool: the organization's choice).

### Pilots and release timing: release timing

North Star default, adjustable: Standard release by default, Deferred release where the organization needs time and the service is covered, and Frontier for preview; Message center action dates set the latest decision date. Release audiences per stage: [Capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md). Microsoft facts (verified 2026-11-24):

- Act by dates appear only when admins must act; Microsoft can't give the exact date a change reaches a tenant [S-222], [S-496].
- Deferred release gets a change about 30 days after Standard rollout begins, only for features tagged Major update and Deferred feature, with up to 10,000 exceptions, for New Outlook for Windows, Outlook on the web, OneDrive, SharePoint, Office for the web, Teams, and the admin center, never for Frontier [S-224], [S-499].
- Targeted release accepts no enrollment changes from November 2026 and retires in January 2027 [S-500].
- Frontier agents reach only enrolled users; Frontier doesn't override agent settings and never enables AI providers [S-223].
- Generally available Copilot features roll out gradually within a tenant, and Microsoft may pause a rollout [S-220], [S-499].

### Pilots and release timing: business change freezes

North Star default, adjustable: in a business change freeze (for example year-end closing), only [emergency switch-offs](./adoption-decisions.md) change settings, so no pilot starts or widens; triage and evaluation continue. Changes due in the freeze are decided before it starts: Deferred release where it covers the service, new items kept [off until evaluated](./adoption-decisions.md) where a control exists, and mandatory changes prepared as accept and prepare. The program lead keeps freeze dates on the pilot calendar.

### Pilots and release timing: edge cases

- A business unit urgently wants a preview feature: only the Frontier subset or a scoped pilot under the section 10 release audiences, never regulated data.
- A pilot fails or stops early: rollback runs; the decision is defer or decline, with the reason recorded.
- A pilot can't end before the change reaches users: the pre-emptive options in [Adoption decisions](./adoption-decisions.md) apply first.

## Recommendations

1. Record at triage whether a scoping control exists, and which.
2. Keep standing Microsoft Entra groups for the Frontier subset and each pilot, and check with a test account that the control reaches only them before the start.
3. Set success measures, baselines, and dates in the evaluation record before the start.
4. Keep one pilot calendar with pilots, freeze dates, and Message center action dates.
5. Don't rely on Deferred release for Copilot Chat, agents, or Cowork.

## Diagrams

### D-11-07 – Pilot or early observation

**Tier**: generic

```mermaid
flowchart TD
  T{"Scoping control recorded at triage?"}
  T -->|"yes"| P["Pilot: group, duration, success measures, data restrictions"]
  P --> R{"Pilot result"}
  R -->|"pass"| A["adopt or adopt with conditions; preview: Frontier subset only until general availability"]
  R -->|"mixed"| X["extend the pilot, once"]
  X --> P
  R -->|"fail"| F["defer or decline, with rollback"]
  T -->|"no"| O{"Can the change be turned off tenant-wide?"}
  O -->|"yes"| E["adopt, adopt with conditions, defer, or decline, with early observation"]
  O -->|"no"| M["accept and prepare, with early observation"]
```

**Legend**: Diamonds are decisions; rectangles are the pilot and the decision options, named as in Adoption decisions; labeled arrows give the condition.

**Caption**: Supports deciding whether a change gets a pilot or early observation, and which decision options follow.

**Description**: Triage records whether a scoping control exists. If it does, a pilot runs with a pilot group, a duration, success measures, and data restrictions. A passed pilot leads to adopt or adopt with conditions, and a Frontier or preview feature stays with the Frontier subset until it is generally available; a mixed result allows one extension of the pilot, after which a decision is due; a failed pilot leads to defer or decline, with rollback. If no scoping control exists, the next question is whether the change can be turned off tenant-wide: if so, the options are adopt, adopt with conditions, defer, or decline; if not, the only option is accept and prepare. Both paths without a control use early observation: during rollout after the decision for a change announced ahead, and before the decision for a launch-day change or one first seen at rollout.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-121); no product facts.

### D-11-08 – Scoping controls in the Microsoft 365 admin center and Microsoft Entra

**Tier**: product-specific

![Diagram of scoping controls: the evaluation record in the program records whether a scoping control exists in the Microsoft 365 admin center; Copilot settings with Frontier enrollment and the AI providers setting, agent user access and availability, and spending policies with model templates are scoped to Microsoft Entra pilot groups, which hold the Frontier subset alone or with the affected users; release preferences with Standard and Deferred release delay changes for waves and all other users; feedback from the Frontier subset and the pilot group reaches support, the pilot calendar holds the pilot dates, early observation of waves and all other users also reaches support, and the result returns to the evaluation record.](./diagrams/pilots-and-release-timing.drawio.svg)

**Steps**:

1. Triage confirms whether a scoping control exists.
2. For a generally available change, a Microsoft Entra pilot group holds the Frontier subset and the affected users; a Frontier or preview change uses the Frontier subset group alone.
3. A group-scoped feature setting, spending policy, or agent availability limits a generally available change to the pilot group; Frontier enrollment limits a Frontier or preview change to the Frontier subset.
4. Spending policies and model templates scope Cowork access and models.
5. The pilot runs 2 weeks (generally available) or at least 4 weeks (Frontier or preview), with feedback from the pilot group or the Frontier subset through support.
6. Without a scoping control, early observation watches the rollout status and the first users.
7. Deferred release delays the change for the services it covers.
8. The result returns to the evaluation record; rollback narrows the group or turns the setting off.

**Legend**: Boundary boxes show the program, the Microsoft 365 tenant with the Microsoft 365 admin center and Microsoft Entra ID, and the users; numbered markers match the Steps list, and markers 2, 3, and 5 each appear on two connectors. The dashed arrow is early observation; the unnumbered arrow records the pilot dates on the pilot calendar. Official Microsoft Entra ID icon [S-003]. Microsoft 365 generic glyphs [S-002]: Clipboard Task List for the evaluation record, Calendar Month for the pilot calendar, Headset for support, Settings for Copilot settings and agent settings, Document Multiple for spending policies and model templates, Clock for release preferences, People Audience for the Frontier subset, People for the pilot group, and People Community for waves and all other users. The Microsoft 365 admin center has no official icon and is a labeled boundary box.

**Caption**: Shows which Microsoft control scopes or delays each kind of change, which audience it reaches, and where the pilot or early observation result goes.

**Description**: In the program, the evaluation record holds the triage result, including whether a scoping control exists in the Microsoft 365 admin center. In Microsoft Entra ID, pilot groups hold the Frontier subset alone for a Frontier or preview change, or the Frontier subset plus the affected users for a generally available change. Copilot settings (Frontier enrollment and the AI providers setting) and agent user access and availability are scoped to those groups, and spending policies with customized model templates scope Cowork access and models. Feedback from the Frontier subset or the pilot group reaches support during the pilot, whose dates the pilot calendar holds. Where no scoping control exists, early observation watches waves and all other users as Microsoft rolls the change out, and release preferences delay the change for Deferred release groups in the services they cover. The pilot or early observation result returns to the evaluation record, and rollback narrows the group or turns the setting off.

**Sources**: [S-002], [S-003], [S-223], [S-087], [S-231], [S-486], [S-063], [S-045], [S-224], [S-499], [S-220]; North Star design ([decision log](../12-appendix/decision-log.md), DR-121)

## Security, governance, and measurement implications

- Frontier features have no general availability SLA or HIPAA BAA coverage [S-223], hence the data restrictions.
- Pilot incidents follow [Incident response](../05-security-compliance-responsible-ai/incident-response.md); a harmful feature gets an [emergency switch-off](./adoption-decisions.md).
- Pilot feedback stays at group level; per-user feedback is deleted at pilot close ([Measurement privacy](../09-measurement-kpis/measurement-privacy.md)).
- Pilot dates feed the launch-day process target ([Process and currency](./process-and-currency.md)).

## Known limitations and status

- Frontier is preview (verified 2026-11-24) [S-223]. Enrollment needs no Copilot license, but Copilot features need one [S-223]; the Agent 365 Frontier page instead requires a Copilot or Microsoft 365 E7 license to see Copilot Frontier [S-533] (inconsistency, verified 2026-11-25).
- Cowork needs a Microsoft 365 Copilot license and a spending policy that selects Cowork [S-045], [S-006]; prices: [Licensing and cost](../03-licensing-and-cost/index.md).
- The Anthropic setting can be scoped to users or groups [S-006], yet Cowork model settings are tenant-wide [S-045]; model templates scope Cowork models per spending policy [S-063] (inconsistency, verified 2026-11-24).
- Not documented by Microsoft (verified 2026-11-24): whether release preferences cover Copilot Chat, agents, or Cowork, and a control for Copilot features without a toggle; Microsoft suggests asking the account team for more controls [S-499].
- The unified Release preferences page is rolling out from mid-November 2026 (verified 2026-11-24) [S-224]; Frontier and Deferred release aren't available in government clouds [S-223], [S-224].

## Deferred detail

- Deferred: Pilot calendars and business change freeze dates (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Continuous evaluation and improvement overview](./index.md)
- [Change intake](./change-intake.md)
- [Evaluation criteria](./evaluation-criteria.md)
- [Adoption decisions](./adoption-decisions.md)
- [Process and currency](./process-and-currency.md)
- [Champions and community](../07-adoption-change/champions-and-community.md)
- [Capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-126] Manage plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-manage-plugins
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-220] Release Notes for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/release-notes
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-231] Claude models from Anthropic in Microsoft Online Services: https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-486] Configure Microsoft Copilot settings in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/copilot/implement/configure-copilot-admin-center
- [S-496] Message center FAQ: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-faq
- [S-499] Modern release options FAQ: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/release-options-faq
- [S-500] Plan for retirement of Targeted release: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/targeted-release-retirement
- [S-533] Preview Agent 365 features through the Frontier program: https://learn.microsoft.com/en-us/microsoft-agent-365/frontier
