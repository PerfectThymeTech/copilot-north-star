---
title: Adoption and change management
section: 07-adoption-change
status: foundation
audience: [program lead, adoption champion, business owner, platform owner]
last-reviewed: 2026-11-13
---

# Adoption and change management

## Summary

Technical activation of Microsoft 365 Copilot and Copilot Cowork does not create value by itself; people change how they work only when enablement matches their role and tasks. This section sets a repeatable adoption model for many teams and departments: define personas, enable a few high-value use cases per persona, build a champion network and community, provide training and a clear support path, plan communications, and close the loop with usage and sentiment data. Each department is a wave that follows the same pattern and feeds lessons back to the program. Microsoft provides a community template in Viva Engage and measurement in the Microsoft Copilot Dashboard and admin center reports. Adoption goals must trace to organizational goals, not to license counts alone.

## Purpose and audience

For program leads, adoption champions, business owners, and platform owners who need to turn a platform rollout into sustained, role-relevant use. Governance decisions are in [Governance](../04-governance-operating-model/index.md); metric definitions are in [Measurement and KPIs](../09-measurement-kpis/index.md).

## Key considerations

- **Align to organizational goals.** Start each wave from a business outcome (for example, faster case handling), name a business owner, and record the baseline before enablement starts.
- **Personas and use cases.** Group users by role and daily tasks, not by department alone. Per persona, pick two or three use cases in Microsoft 365 apps (Copilot Chat, Outlook, Teams, Word, Excel) and, for suitable roles, Cowork. Cowork carries out multi-step work and asks the user to approve each action [S-145]; teach that approval habit explicitly.
- **Champions and community.** Champions are local peers who demonstrate use cases and collect feedback. Microsoft provides a prebuilt Copilot adoption community in Viva Engage with pinned resources, editable suggested content, designated experts, and suggested members as Copilot licenses are assigned; it needs no Viva Suite or Copilot license [S-140].
- **Training and support.** Combine role-based learning, short in-the-flow tips, and a defined support path (champion, then service desk, then platform team). Microsoft Learn offers an administrator module on readiness and phased rollout [S-144].
- **Communication planning.** Plan by wave: announce, invite, launch, reinforce. Reuse the same channels for what is new, what works, and known limits.
- **Feedback loops.** Collect quantitative data (readiness, adoption, impact) and sentiment. The Copilot Dashboard in Viva Insights covers readiness, adoption, impact, and sentiment [S-141]; Viva Pulse surveys can feed sentiment into it [S-143]; the Microsoft 365 admin center provides readiness and usage reports [S-142].
- **Culture of continuous learning.** Treat new capabilities as a standing agenda item: monthly champion sessions, shared prompt and skill examples, and retired or updated guidance.
- **Multiple teams and departments.** Standardize the wave pattern and kit; let each department tune personas, use cases, and cadence.

### One-department rollout example

An illustrative 300-person customer-service department (values are examples, not recommendations from Microsoft):

- **Audience**: agents, team leads, and quality analysts as three personas; a business owner in the department; one champion per team of about 15.
- **Enablement**: a 45-minute role-based session, two use cases per persona (for example, summarizing case threads in Outlook and Teams meeting recaps), and a short manager guide. Cowork is limited to team leads and analysts as a pilot.
- **Communication cadence**: announcement four weeks before launch, invitation and readiness check two weeks before, launch-day message, then a weekly tip for six weeks and a monthly "what's new" post in the Viva Engage community.
- **Support path**: team champion first; then service desk with a Copilot knowledge article; escalation to the platform team for access, data, or defect issues.
- **Feedback mechanism**: Viva Pulse survey at weeks 2 and 6, a monthly admin-center and dashboard review by the adoption team, and a champion retrospective that feeds the next department's wave.

## Recommendations

1. Define 3–5 personas per department with two or three use cases each, linked to a stated organizational goal and a baseline.
2. Appoint a business owner and a champion network (roughly one per team) before launch, and open the Viva Engage Copilot adoption community. *Champions need protected time; budget it.*
3. Deliver role-based training and publish one support path with named owners and response expectations.
4. Run rollout in waves by department using one communication plan template and cadence.
5. Review readiness, adoption, impact, and sentiment monthly, and update enablement from the findings.
6. Hold a standing champion forum and share validated examples to sustain learning.

## Diagrams

### D-07-01 – Adoption journey and feedback loop

**Tier**: generic

```mermaid
flowchart LR
    A["Define goals and personas"] --> B["Enable use cases"]
    B --> C["Train and support"]
    C --> D["Communicate and launch wave"]
    D --> E["Use in daily work"]
    E --> F["Measure usage and sentiment"]
    F --> G["Gather champion and user feedback"]
    G --> B
    G --> A
```

**Legend**: Boxes are adoption activities; arrows show the order. The two arrows leaving "Gather champion and user feedback" are the feedback loop.

**Caption**: Supports the decision to run adoption as a repeating cycle per department, with measured feedback changing enablement and goals.

**Description**: A left-to-right sequence: define goals and personas, enable use cases, train and support, communicate and launch a wave, use in daily work, measure usage and sentiment, gather champion and user feedback. Feedback returns to two earlier steps: enable use cases and define goals and personas.

**Sources**: facts only (see [S-140], [S-141], [S-143] for the Microsoft capabilities that realize the steps)

### D-07-02 – Adoption enablers in Microsoft 365

**Tier**: product-specific

![Diagram showing Microsoft Learn training and the Viva Engage Copilot adoption community supporting users and personas, who use the Microsoft 365 Copilot experience and the Copilot Cowork experience; Copilot usage flows to Microsoft 365 admin center Copilot reports and the Copilot Dashboard in Viva Insights, which can send a Viva Pulse survey and give insights to the adoption team and champions, who post to the community.](./diagrams/adoption-enablers.drawio.svg)

**Legend**: Boxes are products or components with their names as labels; arrows are labeled flows. Lanes group enablement, observability, and experience and users. Generic Microsoft 365 glyphs are used where no official product icon exists; the label names the product.

**Caption**: Supports the decision on which Microsoft channels carry enablement out and usage and sentiment data back to the adoption team.

**Description**: Microsoft Learn training supplies skills and the Viva Engage Copilot adoption community supplies tips and Q&A to users and personas. Users work in the Microsoft 365 Copilot experience and the Copilot Cowork experience. Copilot usage appears in Microsoft 365 admin center Copilot reports and in the Copilot Dashboard in Viva Insights (shown as one box); the dashboard can send a Viva Pulse survey. These reports give insights to the adoption team and champions, who post updates to the Viva Engage community.

**Sources**: [S-140], [S-141], [S-142], [S-143], [S-144], [S-002]

## Security, governance, and measurement implications

- Security and responsible use training content belongs in enablement; the controls are in [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md).
- Governance of champions, waves, and exceptions is in [Governance](../04-governance-operating-model/index.md).
- Dashboard roles (for example AI Administrator) and metric definitions are covered in [Measurement and KPIs](../09-measurement-kpis/index.md) [S-142]. Report on groups, not individuals, and follow your privacy and works-council requirements.

## Known limitations and status

- Some Copilot Dashboard capabilities depend on license counts (for example agent insights and benchmarks need at least 50 Copilot or Viva Insights licenses); many dashboard features are available in Government Community Cloud (GCC) environments, but government and sovereign clouds can differ, so verify per environment (verified 2026-11-13) [S-141].
- Pre-built Viva Pulse audience groups are in public preview (verified 2026-11-13) [S-143].
- Cowork for personal accounts is in preview; work or school accounts are generally available (verified 2026-11-13) [S-145].

## Deferred detail

- Deferred: KPI definitions, baselines, and value reporting for adoption (deepen in [Measurement and KPIs](../09-measurement-kpis/index.md))
- Deferred: Role-specific training curricula and use-case libraries per persona (deepen in 07-adoption-change playbook pages)
- Deferred: Champion program operating details and incentives (deepen in [Governance](../04-governance-operating-model/index.md))

## Related sections

- [Governance operating model](../04-governance-operating-model/index.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Integration and workflows](../08-integration-workflows/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)

## References

- [S-140] The Copilot adoption community in Viva Engage: https://learn.microsoft.com/en-us/viva/engage/engage-365-copilot-adoption-platform
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-142] Microsoft Copilot reports for IT admins: https://learn.microsoft.com/en-us/copilot/manage/copilot-admin-reports
- [S-143] Measure Copilot impact in your organization (Viva Pulse): https://learn.microsoft.com/en-us/viva/pulse/viva-integrations/measure-copilot-impact-in-your-organization
- [S-144] Assess readiness and roll out Microsoft Copilot (training module): https://learn.microsoft.com/en-us/training/modules/enable-manage-microsoft-365-copilot/
- [S-145] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
