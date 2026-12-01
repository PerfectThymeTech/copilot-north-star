---
title: Responsible AI
section: 05-security-compliance-responsible-ai
status: foundation
audience: [AI council, business owner, security and compliance reviewer, platform owner, maker/developer]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The assessment depth table and the High-tier assessment outline must sit together so a business owner can complete a full impact assessment for a High-tier Cowork scenario from this page alone.
---

# Responsible AI

## Summary

Responsible AI for Microsoft 365 Copilot and Copilot Cowork is a shared responsibility: Microsoft engineers, evaluates, and documents the platform, and your organization decides use cases, assesses impact, designs human oversight, informs users, and monitors outcomes. Microsoft's six responsible AI principles are the North Star default, adjustable. Every use case gets an impact assessment whose depth follows its risk tier, from a 5-question self-check to a full, independently reviewed assessment. Cowork asks for explicit approval before sensitive actions, but no admin setting controls that prompt, so High-tier scenarios rely on enforceable controls. Quality and harm signals feed the governance review.

## Purpose and audience

The AI council, business owners, makers, platform owners, and security and compliance reviewers use this page to prepare and review responsible AI evidence. Tier criteria and approvers are in [risk tiers](../04-governance-operating-model/risk-tiers.md); forums are in [decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md). Copilot Studio is out of scope.

## Key considerations

### Responsible AI principles and shared responsibility

Microsoft adheres to six principles: fairness, reliability and safety, privacy and security, inclusiveness, transparency, and accountability [S-110]. The North Star uses them, North Star default, adjustable, as the structure of the harms analysis.

| Microsoft | Your organization |
|---|---|
| Safety engineering, classifiers, and red team testing [S-110] | Choose use cases and keep Prohibited uses out |
| Risk and safety evaluations, including unauthorized action execution for Cowork [S-119] | Assess impact per use case, scaled by risk tier |
| Application cards with intended uses and limitations [S-110], [S-119] | Design human oversight and enforce it with controls |
| Built-in protections, such as approval before sensitive Cowork actions [S-119] | Inform users and affected people; evaluate custom skills, which Microsoft does not validate [S-119] |
| Feedback channel for users [S-110] | Monitor quality and harms and act on findings |

### Responsible AI assessment by tier

North Star default, adjustable. Use the tier from [risk tiers](../04-governance-operating-model/risk-tiers.md); the High-tier "responsible AI review" evidence there is this full assessment. Prohibited requests get no assessment because they are rejected at intake.

| Tier | Assessment | Covers | Reviewer |
|---|---|---|---|
| Low | Self-check, 5 questions | Purpose, data, affected people, human review, misuse | Maker (self) |
| Medium | Short form | Purpose, affected people, potential harms, mitigations, transparency, monitoring owner | platform owner |
| High | Full assessment | Short form plus data, human oversight design, harms analysis per principle, monitoring plan | security and compliance reviewer (independent review) before the AI council decides |

### Responsible AI High-tier assessment outline

Example: a Cowork scenario that sends customer correspondence on behalf of a team (High because it sends externally).

| Field | What to record |
|---|---|
| Use case, owner, tier | Name, business owner, deciding criterion |
| Purpose | Task, expected benefit, intended users |
| Data | Sources, sensitivity labels, external recipients |
| Affected people | Users, customers, anyone a decision concerns |
| Potential harms per principle | For each of the six principles: harm, likelihood, severity |
| Mitigations | Controls per harm, with owner |
| Human oversight design | Actions needing approval, who reviews output, fallback when a reviewer is absent |
| Transparency | How users and recipients learn content is AI-assisted |
| Monitoring plan | Signals, monitoring owner, review cadence, incident path |
| Review and decision | Reviewer findings, AI council decision, recertification date |

### Responsible AI human oversight for Cowork

Cowork asks for explicit approval before sensitive actions; "Don't ask again" applies only to the current conversation [S-119]. No admin setting controls this behavior, so High-tier scenarios rely on enforceable controls: DLP, access scoped through the spending policy and audience, blocking plugins and MCP tools, and audit review (see [agent and extension security](./agent-and-extension-security.md) and [data protection](./data-protection.md)). Acceptable use guidance asks users not to skip approvals for external sends or shared-system changes. Consequential automated decisions about people without human review are Prohibited ([risk tiers](../04-governance-operating-model/risk-tiers.md)); Microsoft also advises caution with consequential decisions [S-110].

### Responsible AI transparency and monitoring

- **Transparency**: Copilot tells users they are interacting with AI, notes that AI-generated content may contain errors, and cites sources where responses use business documents [S-110]. Tell external recipients when content is AI-assisted where the assessment requires it.
- **Feedback**: users rate responses with thumbs up or down; admins review feedback in the Microsoft 365 admin center [S-110].
- **Communication Compliance**: analyzes prompts and responses in Microsoft 365 Copilot and Copilot Chat interactions [S-226]; Cowork is supported [S-100]. Prompt and response analysis needs E5 plus Copilot (E3: sample interactions through audit and eDiscovery) [S-236].
- **Incidents**: harmful outputs or actions follow [incident response](./incident-response.md).

Signals go to the operations review and the quarterly governance review ([monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md)).

## Recommendations

1. Adopt the six principles as the harms structure, adjusting only through an AI council decision.
2. Attach the tier-appropriate assessment to every request at intake.
3. Have the security and compliance reviewer review every High-tier assessment before the AI council decides.
4. Protect High-tier Cowork scenarios with DLP, spending policy and audience scope, plugin and MCP tool blocking, and audit review.
5. Publish acceptable use guidance on Cowork approvals and AI-generated content disclosure.
6. Review feedback, Communication Compliance findings, and incidents in the governance forums.

## Diagrams

### D-05-19 – Responsible AI assessment flow by tier

**Tier**: generic

```mermaid
flowchart TD
    R["Use case with risk tier"] --> T{"Which tier?"}
    T -- "Prohibited" --> X["Rejected at intake"]
    T -- "Low" --> L["5-question self-check by the maker"]
    T -- "Medium" --> M["Short form reviewed by the platform owner"]
    T -- "High" --> H["Full assessment"]
    H --> S["Independent security and compliance review"]
    S --> C["AI council decision"]
    L --> U["In use with monitoring"]
    M --> U
    C --> U
    U --> G["Findings to governance review"]
```

**Legend**: The diamond is the tier decision; rectangles are assessment and review steps; arrows show the order.

**Caption**: Supports choosing the assessment depth and reviewer for a use case from its risk tier.

**Description**: A use case arrives with its risk tier. Prohibited requests are rejected at intake. Low requests need a 5-question self-check by the maker. Medium requests need a short form reviewed by the platform owner. High requests need a full assessment, an independent security and compliance review, and an AI council decision. Approved use cases run with monitoring, and findings go to the governance review.

**Sources**: Facts only: [S-110].

### D-05-20 – Responsible AI practice with Copilot Cowork

**Tier**: product-specific

![Diagram of the responsible AI practice: a maker or business owner completes the impact assessment for the tier; the security and compliance reviewer reviews High-tier assessments, with the platform owner reviewing Medium; the AI council decides and the scenario runs in Copilot Cowork, which asks the user to approve sensitive actions; Communication Compliance in Microsoft Purview and user feedback monitor use, and findings go to the quarterly governance review.](./diagrams/responsible-ai.drawio.svg)

**Steps**:

1. The maker or business owner completes the impact assessment for the tier.
2. A High-tier assessment goes to the security and compliance reviewer; the dashed line shows a Medium short form going to the platform owner.
3. After the review passes, the AI council decides.
4. The approved scenario runs in Copilot Cowork.
5. Cowork asks the user for explicit approval before sensitive actions.
6. Communication Compliance monitors interactions; the dashed lines show user feedback as a parallel signal.
7. Findings go to the quarterly governance review.

**Legend**: Boundary boxes show makers and business owners, reviewers and forums, Copilot Cowork, and monitoring; numbered markers match the Steps list; dashed lines are unnumbered parallel flows. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Shows how assessment, review, decision, approval prompts, and monitoring connect for a High-tier Cowork scenario.

**Description**: In the makers and business owners box, the maker or business owner completes the impact assessment. In the reviewers and forums box, the security and compliance reviewer reviews High-tier assessments, the platform owner reviews Medium ones, and the AI council decides. In Copilot Cowork, the approved scenario runs and the user approves sensitive actions. In monitoring, Communication Compliance and user feedback produce signals, and findings go to the quarterly governance review.

**Sources**: [S-002], [S-100], [S-110], [S-119], [S-226], [S-558], [S-559].

## Security, governance, and measurement implications

High-tier assessments are part of the High-tier evidence in [risk tiers](../04-governance-operating-model/risk-tiers.md) and of the "Security evidence:" for the agentic enterprise stage in the [roadmap](../10-roadmap-maturity/stage-criteria.md). Exceptions follow [approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md). Assessment currency and incident counts feed [measurement](../09-measurement-kpis/index.md).

## Known limitations and status

All verified 2026-11-18:

- No admin setting controls Cowork approval prompts or "Don't ask again" [S-119].
- The six principles appear on Microsoft Learn in the application card, not in a standalone article [S-110].
- Communication Compliance documentation names Microsoft 365 Copilot and Copilot Chat; Cowork support comes from the Cowork Purview matrix [S-226], [S-100].
- The assessment outline is a North Star design, not a Microsoft template.

## Deferred detail

- Deferred: responsible AI assessment templates and worked examples per scenario (deepen in 12-appendix)
- Threat models and red-team scenarios for skills and plugins are covered in [Extension threat model](../06-extensibility/extension-threat-model.md).

## Related sections

- [Security, compliance, and responsible AI overview](./index.md)
- [Agent and extension security](./agent-and-extension-security.md)
- [Incident response](./incident-response.md)
- [Compliance and privacy](./compliance-and-privacy.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)
- [Monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-110] Application card: Microsoft Copilot (for organizations): https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-application-card
- [S-119] Application card: Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card
- [S-226] Communication compliance for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/purview/communication-compliance-copilot
- [S-236] Microsoft Purview service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
