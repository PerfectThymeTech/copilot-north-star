---
title: Support and feedback
section: 07-adoption-change
status: foundation
audience: [operations and support, adoption champion, platform owner, program lead]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The page is the single home of the support targets and keeps the support model, knowledge base, triage table, and six feedback policies together so the service desk can route any issue from this page alone.
---

# Support and feedback

## Summary

Users drop off when early questions go unanswered, and unrouted feedback hides quality and risk signals. This page sets four support tiers with owners and response targets: self-help, adoption champions, the service desk (operations and support), and the platform team (the platform owner's team). It also sets the service desk knowledge base and one triage path to enablement, the governance backlog, incident response, the extension backlog, or Microsoft. Suspected data exposure or harmful output goes straight to incident response. Six Cloud Policy policies control in-product feedback to Microsoft; the North Star settings live in section 05. Recurring items change training or a backlog at each wave review.

## Purpose and audience

For operations and support, adoption champions, the platform owner, and the program lead, covering Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork users. Copilot Studio is out of scope.

## Key considerations

### Support model tiers

Support targets (North Star default, adjustable; not Microsoft guidance) are in the last column. Suspected data exposure or harmful output goes from any tier immediately to [incident response](../05-security-compliance-responsible-ai/incident-response.md), whose severity targets apply.

| Tier | Handles | Owner | Response (North Star default) |
|---|---|---|---|
| Self-help | Copilot Academy [S-279], knowledge base, Viva Engage community [S-140] | Program lead | Self-service |
| Champion | How-to, scenario coaching | Adoption champion | How-to: 1 business day |
| Service desk | Escalated how-to, access, license, Cowork credits | Operations and support | How-to: 1 business day; access or license: 2 business days |
| Platform team | Wrong or poor answers, defects, escalation to Microsoft | Platform owner | Quality: triaged within 5 business days into the backlog review |

Copilot Academy needs the Viva Learning Seeded or Viva Learning service plan and is on by default for all Microsoft 365 users [S-279] ([availability](./training-curriculum.md)); the Viva Engage Copilot adoption community needs no Viva Suite or Copilot license [S-140]. The receiving tier answers or acknowledges each item within its target.

### Support knowledge base

Operations and support keeps these articles current at each wave review:

- **Access**: who gets Copilot Chat, Microsoft 365 Copilot, and Cowork, and how to ask ([entitlements](../03-licensing-and-cost/entitlements-and-license-planning.md), [license lifecycle](../03-licensing-and-cost/license-lifecycle.md)); Cowork access comes only from a spending policy that selects Cowork [S-006].
- **Entitlement differences**: what each entitlement includes, so answers never promise unavailable features.
- **Cowork credits and access requests**: Settings and more > Usage shows credits used, remaining, and the reset date; `/cost` uses no credits; both are approximate, not billing records [S-285]. Requests follow [spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md).
- **Known limits**: preview and Frontier features with status and date, for example Cowork for personal accounts (preview, verified 2026-11-19) [S-021].
- **Risky output**: report it to a champion or the service desk at once ([acceptable use](../05-security-compliance-responsible-ai/responsible-ai.md)).

### Feedback triage

Channels: champions, the community, tickets, surveys (Viva Pulse Copilot impact template: Viva Suite, Viva Workplace Analytics and Employee Feedback, Viva Glint, or Microsoft 365 Copilot [S-143]), and in-product feedback, which admins read in the Microsoft 365 admin center [S-162].

| Item | Destination | Owner | Next step |
|---|---|---|---|
| How-to question | Enablement | Program lead | Answer; fix content at the wave review |
| Missing license or Cowork access | Service desk ([section 03](../03-licensing-and-cost/license-lifecycle.md)) | Operations and support | Resolve within target |
| Wrong or poor answer | Platform team triage | Platform owner | Fix content or permissions, add a training tip, or route to a backlog or Microsoft |
| Suspected data exposure or harmful output | [Incident response](../05-security-compliance-responsible-ai/incident-response.md) | Operations and support | Record immediately |
| New agent, use case, or policy change | Governance backlog ([forums](../04-governance-operating-model/decision-rights-and-forums.md)) | Business-unit governance lead | Intake; the tier's forum decides |
| Published extension defect or idea | Extension backlog ([operations](../06-extensibility/testing-and-operations.md)) | Business owner | Monthly operations review |
| Product defect or feature request | Microsoft | Platform owner | In-product feedback; escalate blocking defects |

At each wave review, and monthly after the last wave, the program lead reviews themes with champions, the service desk, and the platform owner; recurring items change [training](./training-curriculum.md), [scenarios](./personas-and-scenarios.md), the knowledge base, or a backlog, recorded in the wave-close summary ([change management](./change-management.md)).

### In-product feedback policies

Six policies govern feedback for Microsoft 365 apps and Microsoft Copilot, set in the Cloud Policy service (all but the first also in Group Policy) and targetable to Microsoft Entra groups [S-162]:

1. Allow users to access feedback portal
2. Allow users to submit feedback to Microsoft
3. Allow users to receive and respond to in-product surveys from Microsoft
4. Allow users to include screenshots and attachments when they submit feedback to Microsoft
5. Allow Microsoft to follow up on feedback submitted by users
6. Allow users to include log files and relevant content samples when feedback is submitted to Microsoft ("Examples may include Microsoft Copilot prompt and response interactions.")

Not Configured behaves as Enabled; Microsoft recommends enabling feedback and log files and content samples [S-162]. Applicability to Copilot Chat and Cowork specifically is not documented by Microsoft (verified 2026-11-19). Enabling feedback is the fifth step of Microsoft's IT admin guide [S-145]. The North Star turns off content samples, screenshots, and Microsoft follow-up because prompts, responses, and files can carry organizational data and follow-up opens a contact path to users outside this support model; see the "In-product feedback to Microsoft" row of the [control baseline](../05-security-compliance-responsible-ai/control-baseline.md#control-baseline-default-settings).

## Recommendations

1. Publish tiers, owners, and targets, and the knowledge base, before the pilot wave launches.
2. Teach every user to report suspected data exposure or harmful output at once.
3. Give every feedback item one destination and owner, and track it until closed.
4. Set all six feedback policies explicitly per the section 05 row; don't leave them Not Configured.
5. Turn recurring items into enablement or backlog changes at each wave review.

## Diagrams

### D-07-15 – Support intake, tiers, and routing

**Tier**: generic

```mermaid
flowchart LR
  A["Question, issue, or feedback"] --> R{"Data exposure or harmful output?"}
  R -- "yes" --> I["Incident response"]
  R -- "no" --> S["Self-help"]
  S -- "not solved" --> C["Champion"]
  C -- "access, license, or unresolved" --> D["Service desk"]
  D -- "quality or defect" --> P["Platform team"]
  C --> T{"Triage: one destination"}
  D --> T
  P --> T
  T --> E["Enablement"]
  T --> G["Governance backlog"]
  T --> X["Extension backlog"]
  T --> V["Vendor feedback"]
  E -- "recurring items" --> S
```

**Legend**: Rectangles are support tiers and destinations; diamonds are decisions; arrows show escalation and routing. The arrow from Enablement back to Self-help is the feedback loop.

**Caption**: Supports deciding which tier handles an issue and where each feedback item goes, with data exposure and harmful output bypassing the tiers.

**Description**: A question, issue, or feedback item is first checked for data exposure or harmful output; if so, it goes straight to incident response. Otherwise it starts at self-help, moves to a champion if not solved, then to the service desk for access, license, or unresolved items, and to the platform team for quality issues or defects. The champion, service desk, and platform team triage each item to one destination: enablement, the governance backlog, the extension backlog, or vendor feedback. Recurring items update self-help through enablement.

**Sources**: North Star design; vendor feedback controls [S-162]

### D-07-16 – Support and feedback in Microsoft 365

**Tier**: product-specific

![Diagram of support and feedback: a user raises a question, issue, or feedback, which goes to self-help with Copilot Academy, the knowledge base, and the community, then to an adoption champion, the service desk in operations and support, and the platform team; the service desk routes suspected data exposure to incident response in section 05; the platform team triages quality items to the governance backlog in section 04 or the extension backlog in section 06; the user sends in-product feedback to Microsoft under Cloud Policy settings; the platform team turns recurring items into changes to self-help.](./diagrams/support-and-feedback.drawio.svg)

**Steps**:

1. A user asks a question or reports an issue, starting with self-help.
2. The adoption champion answers how-to questions within 1 business day and passes access, license, and unresolved items to the service desk, which answers within its target.
3. The service desk passes wrong or poor answers to the platform team, which triages them within 5 business days (dashed: to the governance backlog or the extension backlog).
4. The service desk routes suspected data exposure or harmful output immediately to incident response.
5. The user sends in-product feedback to Microsoft without content samples, under the Cloud Policy settings in section 05.
6. Recurring items change training and the knowledge base in self-help.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; dashed connectors are unnumbered triage outcomes. Generic Microsoft 365 glyphs [S-002] show the user, the question, self-help, the champion, the service desk (Headset), and the platform team. Copilot Academy, Viva Engage, and the Cloud Policy service have no official icon: self-help uses a generic glyph and in-product feedback is a labeled neutral shape; the three destinations are labeled neutral shapes for North Star processes.

**Caption**: Shows which tier answers within which target and where quality, risk, and product feedback go next.

**Description**: In the Users box, a user raises a question, issue, or feedback. In Support tiers, it passes from self-help (Copilot Academy, knowledge base, community) to the adoption champion, the service desk (operations and support), and the platform team (the platform owner's team). The service desk sends data exposure to incident response, and the platform team triages quality items to the governance backlog or extension backlog in the Destinations box. In-product feedback goes to Microsoft under Cloud Policy settings. A loop from the platform team back to self-help shows recurring items changing training and the knowledge base.

**Sources**: [S-002], [S-140], [S-162], [S-279]

## Security, governance, and measurement implications

- Incident roles: the "AI incident response" row of [decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md). Feedback settings change only under the [control baseline](../05-security-compliance-responsible-ai/control-baseline.md) rule.
- Ticket volume, targets met, and themes feed [Measuring adoption](./measuring-adoption.md) and [Measurement and KPIs](../09-measurement-kpis/index.md); targets met count toward the stable-kit test ([Adoption strategy](./adoption-strategy.md)) and [stage evidence](../10-roadmap-maturity/index.md).

## Known limitations and status

- Feedback policy applicability to Copilot Chat and Cowork: not documented by Microsoft (verified 2026-11-19) [S-162].
- US government clouds collect no logs, prompts, responses, screenshots, or attachments, and have no feedback portal or surveys (verified 2026-11-19) [S-162].
- Viva Pulse pre-built audience groups: public preview (verified 2026-11-19) [S-143].

## Deferred detail

- Ticket categories and service desk tool integration: [ITSM integration](../08-integration-workflows/itsm-integration.md)
- Support volume and resolution measures (ADO-L, ADO-O): [KPI catalog](../09-measurement-kpis/kpi-catalog.md) and [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md).
- Covered in [Quality evaluation](../11-continuous-evaluation/quality-evaluation.md).
- Deferred: Service desk tool configuration for wrong-answer reports (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Adoption and change management overview](./index.md)
- [Adoption strategy](./adoption-strategy.md)
- [Champions and community](./champions-and-community.md)
- [Training curriculum](./training-curriculum.md)
- [Measuring adoption](./measuring-adoption.md)
- [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md)
- [Incident response](../05-security-compliance-responsible-ai/incident-response.md)
- [Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)
- [Testing and operations](../06-extensibility/testing-and-operations.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-140] The Copilot adoption community in Viva Engage: https://learn.microsoft.com/en-us/viva/engage/engage-365-copilot-adoption-platform
- [S-143] Measure Copilot impact in your organization (Viva Pulse): https://learn.microsoft.com/en-us/viva/pulse/viva-integrations/measure-copilot-impact-in-your-organization
- [S-145] Microsoft Copilot adoption and onboarding guide for IT admins: https://learn.microsoft.com/en-us/copilot/adopt/enablement-resources
- [S-162] Manage Microsoft feedback for your organization: https://learn.microsoft.com/en-us/privacy/microsoft-365/feedback/feedback-manage
- [S-279] Microsoft Copilot Academy: https://learn.microsoft.com/en-us/viva/learning/academy-copilot
- [S-285] Understand your Copilot Credit usage across usage-based billing features: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-cost
