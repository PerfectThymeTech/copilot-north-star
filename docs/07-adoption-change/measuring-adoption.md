---
title: Measuring and sustaining adoption
section: 07-adoption-change
status: foundation
audience: [program lead, business owner, adoption champion, cost owner, platform owner, security and compliance reviewer]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: Signals, both privacy-bound defaults, and stage evidence must sit together so one wave review leads to compliant action and roadmap evidence.
---

# Measuring and sustaining adoption

## Summary

Sustained use, not launch numbers, shows whether a wave worked. The program lead reviews usage, sentiment, and value signals by group, weekly in wave support and monthly afterwards. This page homes two defaults: group-level reporting (at least 10 people; report names concealed unless a privacy assessment approves identifiable reports) and re-enablement (a custom organizational message with the champion's offer at the 30-day inactivity review). It also covers reinforcement, the Frontier subset, agent and Purview signals, and stage evidence.

## Purpose and audience

Program leads and business owners run reviews; adoption champions act on low-usage groups; only the cost owner and platform owner use per-user data; the security and compliance reviewer checks privacy. People managers (line managers, not a governance role) see group results only. Copilot Studio is out of scope.

## Key considerations

### Adoption signals and sources

KPI definitions: [Measurement and KPIs](../09-measurement-kpis/index.md).

| Signal | Source (status) | Owner | Cadence | Privacy and threshold |
|---|---|---|---|---|
| Adoption, impact, sentiment | Copilot Dashboard: viewing needs no Viva Insights or Copilot license; one Copilot license adds adoption and Copilot Chat insights; agent insights, benchmarks, manager view, delegation need 50 Copilot or Viva Insights licenses [S-141], [S-287] | program lead | Weekly, then monthly | Minimum group size |
| Per-user last activity | Microsoft Copilot usage report [S-182] | cost owner, platform owner | Monthly | Concealed [S-159]; license review only |
| Copilot Chat use | Copilot Chat usage report, unlicensed users only [S-158] | program lead | Monthly | Concealed [S-159] |
| Cowork use | Cowork usage report; Value tab in Frontier preview [S-180] | program lead | Weekly, then monthly | Concealed [S-159] |
| Agent use | Agents usage report (preview) [S-256] | platform owner | Monthly | Concealed [S-159] |
| Sentiment | Viva Pulse Copilot impact template (Viva Suite, Viva Workplace Analytics and Employee Feedback, Viva Glint, or Microsoft 365 Copilot; pre-built audiences public preview) [S-143] | program lead | Per wave | Confidential responses [S-143] |
| AI adoption | Adoption Score: 100 = every licensed user active at least 12 of the past 28 days; Cowork not listed [S-161] | program lead | Monthly | Organization level |

### Privacy controls in Microsoft reports

Examples only; not legal advice.

- **Copilot Dashboard** hides groups below the minimum group size: default 10, at least 5, set by the AI Administrator or Viva Insights Administrator, effective within 24 hours [S-154]. Another Viva Insights page cites five (conflict, verified 2026-11-19) [S-155].
- **Managers** see aggregated team insights only [S-156].
- **Viva Insights** de-identifies data (obscured email addresses, differential privacy, masked distributions); some countries, for example Germany and the Netherlands, may require works council consultation [S-155].
- **Admin center reports**: "Conceal user, group, and site names in all reports" is on by default; Global Administrators change it; showing identifiable data is audited [S-159].

### Reporting privacy default

North Star default, adjustable:

- Report adoption to managers and business owners at group level only, with a minimum group size of Microsoft's report threshold or at least 10, whichever is higher.
- Use per-user last-activity data only for the section 03 license review by the cost owner and platform owner.
- Keep report name concealment on unless the organization's privacy assessment (and works council consultation where required) approves identifiable reports for that review. If approved, only the cost owner and platform owner hold roles with user details (for example Reports Reader); other viewers get Usage Summary Reports Reader (with no user details) [S-159].
- Combine smaller groups with a neighboring group, or use Viva Pulse sentiment or champion feedback.

Measurement privacy rules beyond adoption reporting: [Measurement privacy](../09-measurement-kpis/measurement-privacy.md).

**Fallback without approval**: users still get the 30-day organizational message: Microsoft selects inactive recipients and shows no names [S-291]; whether name concealment affects usage targeting is not documented by Microsoft (verified 2026-11-19). The champion's offer becomes an open session for low-usage groups, no manager notice is sent, and license decisions follow the group-level rule in [License lifecycle](../03-licensing-and-cost/license-lifecycle.md).

### Re-enablement default

North Star default, adjustable:

1. At the [section 03](../03-licensing-and-cost/license-lifecycle.md) 30-day inactivity review, a custom organizational message goes to the "Inactive Copilot users" segment (no Copilot use in the prior 28 days) with the champion's re-enablement offer: a 15-minute session or two role scenarios [S-291]. Text and roles: [Communication templates](./communication-templates.md).
2. Champions run open sessions for users the message cannot reach.
3. Only when identifiable reports are approved, the manager gets an email notice and the champion contacts the user.
4. At 60 days, the reclamation notice follows [License lifecycle](../03-licensing-and-cost/license-lifecycle.md).

Custom messages and usage targeting need an E3 or E5 tenant license (Microsoft 365, Office 365, or Windows Enterprise) and approval by an Organizational Messages Approver who is not the author; Windows delivery needs Windows 11 Enterprise 24H2 or 25H2 on Microsoft Entra joined or hybrid joined devices; email offers eight premade templates only [S-291]. Without custom messages, use Microsoft's premade inactive-user message [S-147].

### Reinforcement and continuous learning

- After wave support, refresh tips ([Communication templates](./communication-templates.md)), add persona scenarios ([Personas and scenarios](./personas-and-scenarios.md)), and recognize teams and champions.
- Frontier and preview features reach the [Frontier subset](./champions-and-community.md) first (Frontier is preview; enrollment needs no Copilot license; verified 2026-11-19) [S-223]. It pilots them under [Pilots and release timing](../11-continuous-evaluation/pilots-and-release-timing.md), records the results in the [evaluation record](../11-continuous-evaluation/evaluation-criteria.md), and prepares scenarios; everyone else stays on Standard release.

### Agent and responsible-use signals

- **Microsoft Agent 365**: compare the Agents usage report [S-256] with agents promoted per persona from the [catalog](../06-extensibility/publishing-and-catalog.md); refresh scenarios for low-use agents.
- **Microsoft Purview**: Data Security Posture Management shows AI activity [S-044]; Communication Compliance flags risky Copilot interactions, pseudonymized by default [S-226]; the Insider Risk Management "Risky AI usage" template flags risky AI prompts and responses [S-225]; Cowork interactions are supported [S-100]. Use aggregate trends only to adjust responsible-use training; licensing and configuration: [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md). Audit data is not meant for usage reporting [S-182].

### Producing the adoption evidence per stage

Gate criteria stay in [Stage criteria](../10-roadmap-maturity/stage-criteria.md); the adoption evidence labels below quote its clauses.

| Stage | Adoption evidence | Producing activity |
|---|---|---|
| Foundation | adoption strategy and wave plan approved | [Adoption strategy](./adoption-strategy.md) outline and wave plan approved under section 04 decision rights |
| Controlled pilot | pilot wave closed, an active champion in every pilot team | Pilot wave-close summary; champion review; champion roster per team |
| Production | light track open, pilot and one further wave closed, support targets met, an active champion in every team of each live wave | Light track open; two wave-close summaries; [support](./support-and-feedback.md) target report; champion roster per team |
| Scale | organization-wide launch done, re-enablement running, champion ratio met across the wave program | Organization-wide launch wave-close summary; monthly re-enablement record; champion roster per team |
| Agentic enterprise | Cowork module, Frontier subset, and Scale champion coverage sustained | [Module](./training-curriculum.md) completion before each Cowork grant; renewed Frontier subset; champion roster per team |

## Recommendations

1. Report at group level; keep name concealment on until a privacy assessment approves identifiable reports.
2. Send the re-enablement offer at every 30-day review, with open sessions for users the message misses.
3. Announce new features as set in [Adoption decisions](../11-continuous-evaluation/adoption-decisions.md): once the change is decided, after its pilot where one runs, and before it reaches users where it was announced ahead.
4. Keep a monthly re-enablement record and wave-close summaries as stage evidence.

## Diagrams

### D-07-17 – Measure, review, and act with a privacy gate

**Tier**: generic

```mermaid
flowchart LR
  M["Measure usage and sentiment"] --> P{"Group at or above the minimum size?"}
  P -->|"yes"| R["Review results by group"]
  P -->|"no"| C["Combine groups or use survey and champion feedback"]
  C --> R
  R --> A["Act: reinforce, re-enable, review licenses"]
  A --> K["Report KPIs and stage evidence"]
  A --> M
```

**Legend**: Rectangles are activities; the diamond is the privacy gate; arrows show the order, and the arrow back to "Measure usage and sentiment" closes the loop.

**Caption**: Supports the decision on when adoption results may be reported and which action follows a review.

**Description**: Usage and sentiment are measured, then checked against the minimum group size. Groups at or above it are reviewed directly; smaller groups are combined or measured through survey and champion feedback first. The review leads to action: reinforcement, re-enablement, or license review. Results feed KPIs and stage evidence, and measurement starts again.

**Sources**: Facts only: [S-154], [S-159].

### D-07-18 – Adoption measurement in Microsoft 365

**Tier**: product-specific

![Diagram of adoption measurement: Viva Pulse survey results feed the Microsoft Copilot Dashboard, which applies the minimum group size; admin center reports and Adoption Score pass through report name concealment. The program lead and business owners review results by group and hand low-usage groups to champions, who make the re-enablement offer. The license review follows section 03 and results feed the adoption KPIs; reinforcement continues for all groups, and a dashed line shows identifiable data reaching the license review only with privacy approval.](./diagrams/measuring-adoption.drawio.svg)

**Steps**:

1. Viva Pulse Copilot impact survey results feed the Microsoft Copilot Dashboard, which collects usage and sentiment.
2. The Copilot Dashboard applies the minimum group size; admin center reports and Adoption Score pass through report name concealment (unnumbered connector).
3. The program lead and business owners review results by group each month, weekly during wave support.
4. Champions make the re-enablement offer to low-usage groups at the 30-day review.
5. The license review follows section 03.
6. Results feed the adoption KPIs in section 09.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; solid unnumbered connectors are supporting flows; the dashed connector means identifiable last-activity data reaches the license review only after privacy approval. Generic Microsoft 365 glyphs [S-002] show the Microsoft Copilot Dashboard (Data Trending; no official icon exists), people, reinforcement, the re-enablement offer, the license review, and KPIs. Viva Pulse, the Microsoft 365 admin center reports and Adoption Score, the minimum group size, and report name concealment have no official icon and are labeled neutral shapes.

**Caption**: Shows where adoption signals come from, where privacy controls apply, and how a review leads to reinforcement, re-enablement, and the license review.

**Description**: In the Microsoft 365 tenant, Viva Pulse results feed the Microsoft Copilot Dashboard, which applies the minimum group size before results reach the program lead and business owners. Admin center reports and Adoption Score pass through report name concealment. The review drives reinforcement for all groups and hands low-usage groups to champions, who make the re-enablement offer. The license review follows section 03, and results feed the adoption KPIs. Identifiable last-activity data reaches the license review only after privacy approval.

**Sources**: [S-002], [S-141], [S-143], [S-154], [S-159], [S-161], [S-291].

## Security, governance, and measurement implications

Per-user activity is personal data: limit user-detail roles and review audited concealment changes [S-159] ([Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md)). Accountability: [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md). Signals feed ADO-L, ADO-O, VAL-L, and VAL-O; progress reports follow [Change management](./change-management.md).

## Known limitations and status

Verified 2026-11-19.

- Agent Dashboard licensing reads "50 Copilot or 50 Viva Insights licenses" [S-141] but "50 Copilot licenses and agent activity" [S-287].
- Teams usage targeting for organizational messages is described inconsistently [S-291].

## Deferred detail

- Value reporting and baselines for adoption outcomes: [Value measurement](../09-measurement-kpis/value-measurement.md).
- Covered in [Automation catalog](../11-continuous-evaluation/automation-catalog.md).
- Deferred: Re-enablement record store configuration (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Adoption and change management overview](./index.md)
- [Champions and community](./champions-and-community.md)
- [Communication templates](./communication-templates.md)
- [License lifecycle](../03-licensing-and-cost/license-lifecycle.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-044] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot & Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/purview/ai-m365-copilot
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-143] Measure Copilot impact in your organization (Viva Pulse): https://learn.microsoft.com/en-us/viva/pulse/viva-integrations/measure-copilot-impact-in-your-organization
- [S-147] Drive adoption with Microsoft Copilot Usage report Organizational Messaging: https://learn.microsoft.com/en-us/copilot/adopt/track-copilot-adoption
- [S-154] Manage settings for the Microsoft Copilot Dashboard, Agent Dashboard, and Viva Insights web app: https://learn.microsoft.com/en-us/viva/insights/advanced/admin/manage-settings-copilot-dashboard
- [S-155] Advanced analysis privacy: https://learn.microsoft.com/en-us/viva/insights/advanced/privacy/privacy
- [S-156] Configure manager settings: https://learn.microsoft.com/en-us/viva/insights/advanced/setup-maint/manager-settings
- [S-158] Microsoft Copilot Chat Usage Report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-copilot-usage
- [S-159] Microsoft 365 Admin Center Usage Reports Overview: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/activity-reports
- [S-161] AI Adoption Category in Adoption Score: https://learn.microsoft.com/en-us/microsoft-365/admin/adoption/ai-adoption-score
- [S-180] Copilot Cowork usage (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/cowork-usage-report
- [S-182] Microsoft Copilot usage report (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-usage
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-225] Insider Risk Management policy templates: https://learn.microsoft.com/en-us/purview/insider-risk-management-policy-templates
- [S-226] Communication compliance for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/purview/communication-compliance-copilot
- [S-256] Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new
- [S-287] Copilot Analytics introduction: https://learn.microsoft.com/en-us/viva/insights/copilot-analytics-introduction
- [S-291] Organizational messages in Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/misc/organizational-messages-microsoft-365
