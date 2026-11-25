---
title: Change intake and triage
section: 11-continuous-evaluation
status: foundation
audience: [platform owner, program lead, security and compliance reviewer, operations and support]
last-reviewed: 2026-11-25
diagram-style: reference
length-justification: The page homes six intake defaults with the sources and triage tables, so a change item goes from source to triage outcome on one page.
---

# Change intake and triage

## Summary

Every Microsoft and vendor change enters section 11 here. The platform owner reviews the sources weekly, with the Microsoft Copilot Roadmap as the early signal because Message center often posts on launch day; the cost owner checks service descriptions and licensing terms monthly. Each change item is triaged within 5 business days to no action, record only, or evaluate, and joins its feature's one evaluation record. Vendors commit to 30 days' notice of material changes, or the gap needs a section 04 exception.

## Purpose and audience

The platform owner watches the sources and triages change items; the program lead plans pilots and the backlog; the security and compliance reviewer reads Data privacy posts and subprocessor notices; operations and support handle service health incidents. Copilot Studio is out of scope.

## Key considerations

### Change intake: sources to monitor

| Source | What it gives | Status (date) | Check | Owner |
|---|---|---|---|---|
| Microsoft Copilot Roadmap: RSS feed or release communications MCP server [S-487], [S-498] | Early signal, estimated dates | GA; MCP server unauthenticated (verified 2026-11-24) | Weekly | Platform owner |
| Message center and its Graph API [S-222], [S-496], [S-497], [S-371], [S-501] | Posts with tags, Act by date, relevance | GA; Graph v1.0 (verified 2026-11-24) | Daily through [section 08](../08-integration-workflows/itsm-integration.md) | Platform owner |
| Release Notes for Microsoft 365 Copilot [S-220] | Features reaching GA, with roadmap ids | GA (verified 2026-11-24) | Weekly | Platform owner |
| What's new in Copilot Cowork [S-221] | Cowork changes, including models | GA (verified 2026-11-24) | Weekly | Platform owner |
| Microsoft Purview [S-491], Microsoft Entra [S-505], Microsoft Agent 365 [S-506] release information | Control changes | See Known limitations (verified 2026-11-24) | Weekly | Platform owner |
| Service health [S-507] | Incidents, advisories | GA (verified 2026-11-24) | Daily | Operations and support |
| AI subprocessor notices [S-503], [S-504] | New AI subprocessors 30 days ahead; not every model change announced | Contract (verified 2026-11-24) | On notice | Platform owner |
| Microsoft Copilot [S-070] and Agent 365 [S-081] service descriptions, License options for Microsoft Copilot [S-061], Product Terms | License requirements, terms | GA (verified 2026-11-24) | Monthly | Cost owner |
| Vendor notices | Material vendor changes | North Star design | On notice | Platform owner |

### Change intake: monitoring cadence and owners

North Star default, adjustable. The platform owner reviews all sources weekly, except service descriptions and licensing terms: the cost owner checks those monthly and logs licensing or pricing change items, assessed under [section 03](../03-licensing-and-cost/entitlements-and-license-planning.md). Message center posts arrive daily through the [section 08 Message center intake](../08-integration-workflows/itsm-integration.md) (API and Planner sync). Two additions: the Microsoft 365 message center connector (preview) only schedules the Planner sync and doesn't list posts [S-525]; and some admin roles have no Message center access, while Data privacy posts are limited to the Global administrator and Message Center Privacy Reader roles [S-222], so the platform owner shares them only with roles allowed to read them.

### Change intake: early signal

North Star default, adjustable. The platform owner watches the Microsoft Copilot Roadmap weekly and opens a change item when an entry shows "In development" or "Rolling out" [S-487], [S-498]. Inconsistency (verified 2026-11-24): Message center promises at least 30 days' notice only when admins must act [S-222], yet now often posts launch-day announcements instead of early notifications [S-497]. Microsoft can't give the exact date a change reaches a tenant [S-496].

### Change intake: triage

| Change type | Example | Scoping control usually available | Default outcome |
|---|---|---|---|
| New feature | `<new Copilot Chat capability>` | Sometimes (Frontier [S-223], group setting) | Evaluate |
| Change to an existing feature | `<changed Cowork behavior>` | Rarely | Record only; evaluate if data, actions, providers, models, or cost change |
| Feature turned on by default | `<Cowork capability on by default>` | Sometimes (off setting) | Evaluate |
| Retirement or deprecation | `<adopted feature retired>` | No | Evaluate if adopted |
| Model or provider change | `<new Cowork model>` | Cowork model templates [S-063] | Evaluate |
| Licensing or pricing change | `<new Copilot Credit meter>` | Spending policy [S-063] | Evaluate |
| Preview-to-general-availability transition | `<Frontier feature reaches GA>` | Sometimes (group setting) | Evaluate |
| Change to an admin control | `<setting moved or given a new default>` | Not applicable | Evaluate if a configured value, scope, default, or location changes |

Scoping controls: [Pilots and release timing](./pilots-and-release-timing.md). The platform owner triages every change item, including those the cost owner logs:

1. Relevance: does it affect Microsoft 365 Copilot, Copilot Chat, Cowork, Agent 365, or a North Star control in the organization's cloud, regions, and licenses?
2. Change type, from the table.
3. Risk tier by the [section 04 criteria](../04-governance-operating-model/risk-tiers.md).
4. The major Microsoft change and policy change tests in [Sustain and revert](../10-roadmap-maturity/sustain-and-revert.md).
5. Scoping control: yes or no, and which.
6. Outcome: no action, record only, or evaluate. A change that touches dependencies of the organization's agents and extensions also starts re-tests ([Quality evaluation](./quality-evaluation.md)).

Triage time (North Star default, adjustable): within 5 business days of the post, or of being logged when there is no post. The cost owner assesses licensing and pricing items under section 03.

### Change intake: record identity

North Star default, adjustable. Each feature (one Microsoft service and capability, or one vendor item) has one evaluation record ([template](./evaluation-criteria.md)); every related post, roadmap id, or notice is a change item linked to it. A change item is announced ahead when a roadmap entry or advance post precedes rollout; a launch-day post or a change without a post, such as one found by the monthly licensing check, is not. A later post re-opens triage only when it changes scope, data handling, controls, licensing, or status; date-only updates just change the dates. [Process targets](./process-and-currency.md) count features, not posts.

### Change intake: vendor notices

North Star default, adjustable. The [section 06 vendor review](../06-extensibility/extension-threat-model.md) carries a notice clause: vendors of agents, connectors, and MCP servers announce material changes (data handling, permissions, model or subprocessor, actions) at least 30 days ahead. The platform owner logs each notice as a change item, triaged like a Microsoft change, and checks weekly the vendor's release notes and the Agent 365 registry, whose agent details show publisher and version [S-082], [S-382]; the registry is included with the Microsoft cloud subscription [S-081], [S-082]. A vendor that won't commit is accepted only through a [section 04 exception](../04-governance-operating-model/approvals-and-exceptions.md), with the weekly check and production signals ([Quality evaluation](./quality-evaluation.md)) as compensating controls; the vendor review notes the gap.

### Change intake: other change items and edge cases

- New Microsoft reports and metric definition changes are change items, and a KPI change follows the [section 09 change control](../09-measurement-kpis/kpi-catalog.md); new integration capabilities (Copilot APIs, connectors, MCP features) are scored in [Evaluation criteria](./evaluation-criteria.md).
- A change reaches users without a post, or earlier or later than announced: the triage date follows the observed change, and the record notes the gap.
- Status words differ: the Roadmap uses In development, Rolling out, Launched [S-487]; Message center uses Scheduled, Rolling out, Launched [S-222].
- Mapping roadmap ids to posts is not documented by Microsoft (verified 2026-11-24) [S-501]; the platform owner links them by hand, using release note roadmap ids [S-220].

## Recommendations

1. Bring the Roadmap RSS feed or the release communications MCP server into the weekly review.
2. Run one weekly intake review: new change items, triage due dates, the registry, vendor release notes, and the cost owner's monthly findings.
3. Link every post, roadmap id, and notice to its feature's evaluation record, marking "announced ahead".
4. Add the notice clause to every vendor review before a vendor item reaches users.
5. Assign the security and compliance reviewer a role that can read Data privacy posts [S-222].

## Diagrams

### D-11-03 – Intake and triage flow

**Tier**: generic

```mermaid
flowchart TD
  S["Sources: roadmap, admin posts, release notes, service health, licensing terms, vendor notices"] --> C["Change item logged"]
  C --> R{"Relevant?"}
  R -->|"yes"| T["Change type and risk tier"]
  T --> M["Major change and policy change tests"]
  M --> K["Scoping control: yes or no, which"]
  K --> O{"Outcome"}
  R -->|"no: no action"| E["Evaluation record of the feature, closed"]
  O -->|"no action or record only"| E
  O -->|"evaluate"| V["Evaluation record of the feature, scored against the evaluation criteria"]
```

**Legend**: Rectangles are intake steps and record states; diamonds are triage decisions; labeled arrows give the outcome.

**Caption**: Supports triaging each change item to one of three outcomes, no action, record only, or evaluate, and attaching it to the evaluation record of its feature.

**Description**: Release information and vendor notices become a logged change item. If it isn't relevant, the outcome is no action and the evaluation record of the feature closes. A relevant change gets its change type and risk tier, then the major change and policy change tests, then a check of whether a scoping control exists and which. The outcome is no action or record only, which closes the record, or evaluate, which scores the feature's evaluation record against the evaluation criteria.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-119); no product facts.

### D-11-04 – Microsoft release information intake

**Tier**: product-specific

![Diagram of Microsoft release information intake: the Microsoft Copilot Roadmap, Message center with its Graph API, release notes and what's-new pages, service health, and service descriptions and licensing terms sit in Microsoft release information; the Microsoft Agent 365 registry sits in the Microsoft 365 tenant and vendor notices with vendors. Roadmap entries, release notes, registry changes, and vendor notices reach the platform owner, Message center posts reach the ITSM tool, service descriptions and licensing terms reach the cost owner, and service health reaches operations and support. The platform owner triages within 5 business days, the change item joins the evaluation record of the feature, and the outcome is no action, record only, or evaluate.](./diagrams/change-intake.drawio.svg)

**Steps**:

1. The Roadmap shows "In development" and "Rolling out" entries; the platform owner opens a change item at the weekly review.
2. Message center posts arrive daily through the Graph API as ITSM records (section 08).
3. Release notes and what's-new pages are checked weekly; the cost owner checks service descriptions and licensing terms monthly.
4. Vendor notices and registry publisher or version changes become change items.
5. Service health incidents go to operations and support.
6. The platform owner triages within 5 business days: change type, relevance, risk tier, major change test, scoping control.
7. The change item joins the one evaluation record of its feature.
8. The outcome is no action, record only, or evaluate.

**Legend**: Boundary boxes show Microsoft release information, the Microsoft 365 tenant, vendors, and the organization; numbered markers match the Steps list, and markers 3 and 4 each appear on two connectors; unnumbered arrows show ITSM records reaching the platform owner and the cost owner's logged items reaching triage. Official Microsoft Agent 365 icon from the Power Platform set [S-073]. Microsoft 365 generic glyphs [S-002]: Heart Pulse for service health, Document Key for service descriptions and licensing terms, Document Bullet List for release notes and what's-new pages, Mail for vendor notices, Headset for operations and support, Person for the cost owner and the platform owner, Task List Square for triage, Clipboard Task List for the evaluation record, and Flag for the outcome. The Microsoft Copilot Roadmap, Message center, and the ITSM tool have no official icon and are labeled neutral shapes; the ITSM tool is the organization's choice.

**Caption**: Shows which Microsoft source each change item comes from, who checks it and how often, and where triage attaches it to the evaluation record.

**Description**: Microsoft release information holds the Microsoft Copilot Roadmap with its RSS feed and release communications MCP server, Message center with its Graph service announcements API, release notes and what's-new pages, service health, and service descriptions and licensing terms. The Microsoft 365 tenant holds the Microsoft Agent 365 registry, and vendors send notices. The platform owner opens change items from Roadmap entries at the weekly review; Message center posts arrive daily as ITSM records and reach the platform owner; release notes and what's-new pages are checked weekly; the cost owner checks service descriptions and licensing terms monthly and logs licensing or pricing change items for triage; vendor notices and registry publisher or version changes become change items; service health incidents go to operations and support. The platform owner triages within 5 business days, the change item joins the one evaluation record of its feature, and the outcome is no action, record only, or evaluate.

**Sources**: [S-002], [S-073], [S-487], [S-498], [S-222], [S-371], [S-220], [S-221], [S-507], [S-070], [S-081], [S-061], [S-082], [S-382]; North Star design ([decision log](../12-appendix/decision-log.md), DR-119)

## Security, governance, and measurement implications

- Triage time and backlog age are process targets ([Process and currency](./process-and-currency.md)); "announced ahead" sets which decision target applies.
- Security findings from Data privacy posts and subprocessor notices go to the record's restricted part ([Evaluation criteria](./evaluation-criteria.md)).
- The release communications MCP server is unauthenticated and needs no tenant credentials [S-498]. The ITSM tool and the evaluation record store are the organization's choice.

## Known limitations and status

- The Roadmap RSS feed is linked from the Roadmap page but not documented on Microsoft Learn, and a Roadmap REST API is not documented by Microsoft (verified 2026-11-24) [S-487]; the message center connector is preview (verified 2026-11-24) [S-525].
- What's new in Microsoft Purview is generally available and updated monthly (verified 2026-11-24) [S-491].
- The Microsoft Entra releases page says it is updated monthly, but its newest section is June 2026 (inconsistency, verified 2026-11-24) [S-505].
- Agent 365 release information is on the Microsoft Community Hub, not Microsoft Learn (verified 2026-11-24) [S-506].
- Not documented by Microsoft (verified 2026-11-24): a Copilot-specific service health page [S-507]; a Copilot-specific retirement notice period, where the Modern Lifecycle Policy gives at least 30 days when customers must act [S-502].
- Commercial cloud is assumed; Frontier and Deferred release aren't available in government clouds [S-223], [S-224].

## Deferred detail

- Deferred: Roadmap feed and ITSM feed configuration (deepen in an organization-specific annex, outside the North Star)
- Deferred: Government and sovereign cloud release information and availability (deepen in 12-appendix)

## Related sections

- [Continuous evaluation and improvement overview](./index.md)
- [Evaluation criteria](./evaluation-criteria.md)
- [Pilots and release timing](./pilots-and-release-timing.md)
- [Adoption decisions](./adoption-decisions.md)
- [Process and currency](./process-and-currency.md)
- [ITSM integration](../08-integration-workflows/itsm-integration.md)
- [Sustain, re-check, and revert](../10-roadmap-maturity/sustain-and-revert.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-061] License options for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/copilot-license-options
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-070] Microsoft Copilot - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/office-365-platform-service-description/microsoft-365-copilot
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-220] Release Notes for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/release-notes
- [S-221] What's new in Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/whats-new
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-371] List serviceAnnouncement messages: https://learn.microsoft.com/en-us/graph/api/serviceannouncement-list-messages?view=graph-rest-1.0
- [S-382] Agent details in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-details
- [S-487] Microsoft Copilot Roadmap: https://www.microsoft.com/en-us/microsoft-365/roadmap
- [S-491] What's new in Microsoft Purview: https://learn.microsoft.com/en-us/purview/whats-new
- [S-496] Message center FAQ: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-faq
- [S-497] What's new in Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-updates
- [S-498] Release Communications MCP Server: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/mrc-mcp
- [S-501] serviceUpdateMessage resource type: https://learn.microsoft.com/en-us/graph/api/resources/serviceupdatemessage?view=graph-rest-1.0
- [S-502] Modern Lifecycle Policy: https://learn.microsoft.com/en-us/lifecycle/policies/modern
- [S-503] Microsoft Products and Services Data Protection Addendum: https://www.microsoft.com/licensing/docs/view/Microsoft-Products-and-Services-Data-Protection-Addendum-DPA
- [S-504] Understanding AI functionality and models in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/plan/ai-models-overview
- [S-505] Microsoft Entra releases and announcements: https://learn.microsoft.com/en-us/entra/fundamentals/whats-new
- [S-506] What's new in Microsoft Agent 365 (Microsoft Community Hub): https://techcommunity.microsoft.com/blog/agent-365-blog/whats-new-in-microsoft-agent-365-ignite-2026/4571753
- [S-507] How to check Microsoft 365 service health: https://learn.microsoft.com/en-us/microsoft-365/enterprise/view-service-health
- [S-525] Microsoft 365 message center connector (preview): https://learn.microsoft.com/en-us/connectors/m365messagecenter/
