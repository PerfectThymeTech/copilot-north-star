---
title: Continuous feature evaluation
section: 11-continuous-evaluation
status: foundation
audience: [program lead, platform owner, security and compliance reviewer, AI council, enterprise architect]
last-reviewed: 2026-11-13
length-justification: The evaluation flow and the follow-up topics that sections 06 to 08 route here must stay on the one page that decides how new features are adopted.
---

# Continuous feature evaluation

## Summary

Microsoft 365 Copilot and Copilot Cowork change monthly, so new features need a repeatable process: monitor Microsoft release information, assess against fixed criteria, pilot with a named audience, then adopt, defer, or decline, and record the decision. The program lead runs the cadence, the platform owner and the security and compliance reviewer assess, and the AI council decides high-risk cases. Frontier, Standard release, and Deferred release audiences provide the pilot and rollout rings where they apply.

## Purpose and audience

This section lets a program lead take a new feature from announcement to decision. Platform owners, security and compliance reviewers, and enterprise architects assess features; the AI council decides escalations.

## Key considerations

### Repeatable process

| Step | What happens | Owner | Output |
|---|---|---|---|
| Monitor | Review Message center, Copilot release notes, and Cowork what's new weekly; log relevant items | platform owner | Intake log entry |
| Assess | Score against the criteria; classify risk low, medium, or high | platform owner, security and compliance reviewer, enterprise architect | Evaluation record |
| Pilot | Enable for a named audience (default: the [Frontier subset](../07-adoption-change/champions-and-community.md) of champions and the platform team), fixed period, success criteria, rollback | program lead, adoption champion | Pilot result |
| Decide | Adopt, extend the pilot, defer with a revisit date, or decline | program lead (low and medium risk), AI council (high risk or policy exception) | Decision record |
| Review | Revalidate sources and open decisions with the [revalidation checklist](../12-appendix/revalidation-checklist.md) | program lead | Updated intake log |

A generally available feature that does not change data access, actions, cost, or policy, and has no new provider, can skip the pilot.

### Sources to monitor

Message center (Microsoft 365 admin center > Health) announces changes; major updates that need action are announced at least 30 days ahead [S-222]. The release notes list features reaching general availability, which roll out gradually within a tenant [S-220]. The Cowork what's new page marks Frontier items [S-221].

### Pilot and rollout rings

Frontier is the opt-in preview audience; Standard release is the default; Deferred release follows about 30 days after Standard begins [S-223]. Admins set Frontier access under Copilot > Settings (No access by default, All users, or specific groups). Options apply to listed services such as Teams and SharePoint; Microsoft 365 Apps use update channels [S-224].

### Decision criteria

| Criterion | Question |
|---|---|
| Value | Does it serve a prioritized use case with a [KPI](../09-measurement-kpis/index.md)? |
| Risk and data | Does it change data access, actions, providers, or models? New providers or models need a data-handling review [S-221]. |
| Control coverage | Are audit, labeling, and DLP supported [S-100]? |
| Cost | Does it change Copilot Credit use or spending policy scope? |
| Support | Are owners, support, and training ready? |
| Availability | Is it GA, preview, or limited, in our cloud and region? |
| Reversibility | Can it be switched off, and by whom? |
| Stage fit | Is it allowed at the current [maturity stage](../10-roadmap-maturity/index.md)? |

### Worked example

A new model appears in the Cowork model selector [S-221]. The platform owner logs it, the security and compliance reviewer checks provider data handling, and admins can disable specific models under Copilot > Settings [S-006]. A pilot group tests it for two weeks; the program lead records adopt, or the model is disabled and the decision is decline or defer.

## Recommendations

1. Run the monitor step weekly with a named owner.
2. Use the same criteria and evaluation record for every feature as the audit trail.
3. Pilot every feature that changes data access, actions, providers, or cost, using Frontier or the Standard release audience. *Frontier features are preview and subject to change, so keep them out of production use [S-223].*
4. Review spending policies when new services are announced: with Auto-apply new services on, they are added automatically, so turn it off for controlled populations [S-063].
5. Escalate high-risk features and policy exceptions to the AI council; revalidate open decisions before each design authority.

## Diagrams

### D-11-01 – Feature evaluation flow

**Tier**: generic

```mermaid
flowchart TD
  A["Monitor release information"] --> B["Log relevant feature"]
  B --> C["Assess against criteria"]
  C --> D{"Low risk and no change<br/>to data, actions, or cost?"}
  D -->|yes| F["Adopt and record"]
  D -->|no| E["Pilot with named audience"]
  E --> G{"Criteria met?"}
  G -->|yes| F
  G -->|no| H["Decline or defer and record"]
  F --> I["Update policy and communications"]
  H --> J["Revisit on revalidation cadence"]
  I --> A
  J --> A
```

**Legend**: Rectangles are process steps. Diamonds are decisions. Arrows show flow; the loops return to monitoring.

**Caption**: Supports the decision whether a new feature needs a pilot, and whether to adopt, defer, or decline it.

**Description**: Release information is monitored and relevant features are logged and assessed against criteria. A low-risk feature that does not change data, actions, or cost is adopted and recorded. Any other feature is piloted with a named audience; if the criteria are met it is adopted, otherwise it is declined or deferred and recorded. Adoption updates policy and communications, deferral is revisited on the revalidation cadence, and both return to monitoring.

**Sources**: Facts only; see [S-222].

### D-11-02 – Feature intake from Microsoft release information

**Tier**: product-specific

![Diagram of feature intake: Message center in the Microsoft 365 admin center, the Microsoft 365 Copilot release notes, and the What's new in Copilot Cowork page feed a feature evaluation record. A Frontier pilot audience tests the feature, then either an adopt decision leads to policy, spending policy, and communication updates, or a decline or defer decision is recorded; a Standard or Deferred release audience follows for broader rollout.](./diagrams/feature-intake.drawio.svg)

**Legend**: Each box names a Microsoft source, audience, or decision. Generic Microsoft 365 glyphs are used where no official product icon exists; the label names the product. Arrow labels describe the transition.

**Caption**: Supports the decision on which Microsoft sources feed intake and which release audience pilots a feature.

**Description**: Message center in the Microsoft 365 admin center, the Microsoft 365 Copilot release notes, and the What's new in Copilot Cowork page all feed a feature evaluation record. The record leads to a Frontier pilot audience. From the pilot, broader rollout goes to a Standard or Deferred release audience, and the pilot result leads either to an adopt decision, which updates policy, spending policy, and communications, or to a decline or defer decision.

**Sources**: [S-002], [S-220], [S-221], [S-222], [S-223], [S-224]

## Security, governance, and measurement implications

Security review uses the controls in [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md). Decision rights and exceptions are in [Governance](../04-governance-operating-model/index.md); benefit is measured with [Measurement and KPIs](../09-measurement-kpis/index.md). Policy exceptions need an owner, rationale, and expiry ([exception template](../12-appendix/exception-template.md)).

## Known limitations and status

- Frontier features: preview, subject to change; verified 2026-11-13 [S-223].
- Targeted release retirement (January 2027) and a unified release preferences experience (November 2026) are announced changes; verify the new admin navigation when it appears (2026-11-13) [S-223].
- Standard and Deferred release options apply only to the services listed in [S-224]; Microsoft 365 Apps use update channels.
- Message center release status is available only for limited feature announcements [S-222]. Government and sovereign cloud availability is not assessed.

## Deferred detail

- Deferred: evaluation record template and scoring scale (deepen in 11-continuous-evaluation)
- Deferred: model selection and evaluation criteria for custom-engine agents (deepen in 11-continuous-evaluation)
- Automation of Message center intake with a ticketing tool: [ITSM integration](../08-integration-workflows/itsm-integration.md)
- Communication templates for adopted features: [Communication templates](../07-adoption-change/communication-templates.md)

## Related sections

- [Roadmap and maturity](../10-roadmap-maturity/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Governance](../04-governance-operating-model/index.md)
- [Adoption and change](../07-adoption-change/index.md)
- [Revalidation checklist](../12-appendix/revalidation-checklist.md)

## References

- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-100] Microsoft Purview for Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-220] Release Notes for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/release-notes
- [S-221] What's new in Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/whats-new
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
