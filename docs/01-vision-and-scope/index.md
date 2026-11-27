---
title: Vision and scope
section: 01-vision-and-scope
status: foundation
audience: [executive sponsor, AI council, business owner, program lead, enterprise architect, platform owner, security and compliance reviewer]
last-reviewed: 2026-11-26
diagram-style: reference
length-justification: One page carries the vision, objectives, principles, stakeholders, scope, and journey, so every reader is oriented in one place.
---

# Vision and scope

![A guiding star above a connected organization where people work together, linked by threads of light.](./images/vision-hero.svg)

*Illustrative; the diagrams on this page are authoritative.*

## Summary

From assisted work to delegated work: one trusted Copilot and Cowork platform that every employee uses, every leader can measure, and the organization keeps current. This is one enterprise platform to adopt, govern, and evolve, not a license rollout. Five [strategic objectives](../12-appendix/glossary.md) define success: better everyday work for every employee, more work delegated safely to Cowork and agents, trusted and compliant AI on the organization's data, value proven and cost controlled, and capabilities built once, reused, and kept current. Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork are in scope; Copilot Studio is out; the commercial cloud and one production tenant are assumed.

## Purpose and audience

This page, the North Star's front door, serves five stakeholder groups: leadership and sponsors; business and finance; program and adoption; architecture, platform, and makers; and security, compliance, and operations. Find your starting pages in the [table below](#who-benefits-and-where-to-start) and terms in the [glossary](../12-appendix/glossary.md).

## Key considerations

### Case for change

Copilot helps people every day, and Copilot Cowork now carries out multi-step work across Microsoft 365, with approval before each action [S-021]. Agents and extensions are built at scale ([section 06](../06-extensibility/index.md)), and Microsoft changes Copilot every month [S-497] ([section 11](../11-continuous-evaluation/index.md)). Microsoft-reported (Work Trend Index, May 2026) [S-554]:

- 66% of AI users say AI lets them spend more time on high-value work.
- Organizational factors account for twice the reported AI impact of individual effort.
- Only 19% of AI users are in the "Frontier", where capability and organizational readiness reinforce each other.

The program, not the tools alone, creates value.

![Vision on a page: the vision, five objectives with realizing products, six principles, the scope band, and five maturity stages with gates.](./diagrams/vision-on-a-page.drawio.svg)

*Legend and steps: D-01-02 under Diagrams; architecture: [D-02-17](../02-target-architecture/index.md).*

### Strategic objectives

Each [strategic objective](../12-appendix/glossary.md) names its outcome, realizing products, [KPI dimensions](../09-measurement-kpis/kpi-catalog.md), delivering sections, and one owner (contributors in parentheses).

| Objective | Desired outcome | Realized by | Evidence (section 09) | Delivered by | Owner |
|---|---|---|---|---|---|
| 1 Better everyday work for every employee | People use Copilot daily for higher-value work | Microsoft 365 Copilot, Copilot Chat | Adoption, Business value | [07](../07-adoption-change/index.md), [08](../08-integration-workflows/index.md), [09](../09-measurement-kpis/index.md) | program lead (adoption champion, business owner) |
| 2 More work delegated safely to Cowork and agents | Multi-step work delegated within approval and autonomy limits | Copilot Cowork, agents, Microsoft Agent 365 | Quality, Reliability | [06](../06-extensibility/index.md), [08](../08-integration-workflows/index.md), [10](../10-roadmap-maturity/index.md) | platform owner (maker/developer, security and compliance reviewer) |
| 3 Trusted and compliant AI on the organization's data | AI uses only what people may access, under audited controls | Microsoft Entra, Microsoft Purview | Security and compliance, Governance | [04](../04-governance-operating-model/index.md), [05](../05-security-compliance-responsible-ai/index.md) | security and compliance reviewer (platform owner, AI council) |
| 4 Value proven and cost controlled | Each scenario proves value against cost, within budget | spending policies, Copilot Dashboard | Business value, Cost | [03](../03-licensing-and-cost/index.md), [09](../09-measurement-kpis/index.md) | business owner (cost owner, program lead) |
| 5 Capabilities built once, reused, and kept current | Extensions reused across teams; new capabilities adopted deliberately | Microsoft Agent 365 registry, release preferences | Reuse, Quality | [02](../02-target-architecture/index.md), [06](../06-extensibility/index.md), [11](../11-continuous-evaluation/index.md) | platform owner (enterprise architect, program lead) |

Relate each organizational objective, and the digital transformation strategy, to strategic objectives so every [wave outcome](../07-adoption-change/adoption-strategy.md) serves one:

| Organizational objective | Strategic objective | KPI dimension | Wave outcome |
|---|---|---|---|
| `<organizational objective>` | 1 Better everyday work | Adoption, Business value | `<wave outcome with baseline>` |

### Guiding principles

These [guiding principles](../12-appendix/glossary.md) steer program decisions; the section 02 [platform principles](../02-target-architecture/context-and-capabilities.md) apply them; the [constitution](../../.specify/memory/constitution.md) governs this documentation.

| Principle | Meaning | Applied by ([decision log](../12-appendix/decision-log.md)) |
|---|---|---|
| Outcomes before licenses | Every rollout serves a business outcome | Observable by default |
| Trust first | Zero Trust and least privilege by default; permissions are the boundary | Permissions are the boundary; A Control plane from the first pilot |
| People, not deployment | Adoption is a change program for every role | DR-076, DR-077 |
| Build once, reuse everywhere | One platform for both experiences; reuse before build | One platform, two experiences; Reuse before build |
| Evidence before scale | Stages advance on measured evidence | Off until evaluated; Observable by default |
| Current by design | New capabilities stay off until evaluated | Off until evaluated; DR-118 |

### Who benefits and where to start

![Five groups of people benefiting at work: leadership, business and finance, program and adoption, architecture and makers, and security and operations.](./images/outcomes-for-people.svg)

*Illustrative; the diagrams on this page are authoritative.*

| Group | Roles | Desired outcome | Start here |
|---|---|---|---|
| Leadership and sponsors | executive sponsor, AI council | Proven value within the risk appetite (3, 4) | [02](../02-target-architecture/index.md): how it fits; [04](../04-governance-operating-model/operating-model.md): who decides; [10](../10-roadmap-maturity/index.md): when to advance |
| Business and finance | business owner, cost owner, finance partner | Proven value, controlled spending (4) | [09](../09-measurement-kpis/value-measurement.md): proving value; [03](../03-licensing-and-cost/index.md): cost; [07](../07-adoption-change/adoption-strategy.md): wave outcomes |
| Program and adoption | program lead, adoption champion, business-unit governance lead | Every employee uses Copilot and Cowork well (1) | [07](../07-adoption-change/index.md): driving adoption; [10](../10-roadmap-maturity/roadmap-planning.md): timing; [10](../10-roadmap-maturity/federation.md): business units |
| Architecture, platform, and makers | enterprise architect, platform owner, maker/developer | Built once, reused, delegated safely (2, 5) | [02](../02-target-architecture/index.md): architecture; [06](../06-extensibility/index.md): building extensions; [08](../08-integration-workflows/index.md): integration |
| Security, compliance, and operations | security and compliance reviewer, operations and support | A trusted, compliant, reliable service (2, 3) | [05](../05-security-compliance-responsible-ai/control-baseline.md): pilot controls; [05](../05-security-compliance-responsible-ai/incident-response.md): incidents; [11](../11-continuous-evaluation/index.md): evaluating changes |

Topic routing: [section 02 overview](../02-target-architecture/index.md), [documentation home](../README.md).

### Scope and boundaries

| Boundary | What it covers |
|---|---|
| In scope | Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork for work or school accounts on any supported client, and the products that extend, ground, control, and observe them ([catalog](../02-target-architecture/logical-architecture.md)) [S-020], [S-021] |
| Out of scope | Copilot Studio as a design basis ([DR-003](../12-appendix/decision-log.md)); personal Microsoft accounts, including Cowork and the consumer Copilot app [S-021], and other Copilot-branded products: GitHub Copilot [S-556], Microsoft Security Copilot [S-555], and Copilot in Dynamics 365 and Power Platform [S-557] ([DR-139](../12-appendix/decision-log.md)); other AI platforms, except as [AI outside the platform](../02-target-architecture/data-identity-security-flows.md); organization-specific decisions and data |
| Assumptions | The commercial cloud; one production tenant ([tenant and environments](../08-integration-workflows/tenant-and-environments.md)); Microsoft 365 E5 plus Microsoft 365 Copilot, with Microsoft Agent 365 [S-024] or Microsoft 365 E7 [S-069] for the Agentic enterprise stage ([license baseline](../02-target-architecture/solution-architecture.md)) |
| Caveats | Government clouds: features and availability differ for Copilot and Cowork; see Known limitations [S-023], [S-553], [S-549], [S-224]. Without the assumed licenses: [E3 fallbacks](../05-security-compliance-responsible-ai/control-baseline.md), [plans](../03-licensing-and-cost/purchasing-and-bundles.md) |
| Status of facts | Product facts are verified on Microsoft Learn on the dates in the [source register](../12-appendix/source-register.md); preview and limited items are labeled |

**How to use this North Star**: the boundaries above are fixed; defaults labeled adjustable in sections 03 to 11 may change. Record each deviation as a decision in the organization-specific annex or, where a control is involved, as an exception with owner, rationale, and expiry ([exception template](../12-appendix/exception-template.md), [approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)). Requests outside the scope take the same path.

### Journey and steering

![A ship passes four lighthouses toward a star: the five maturity stages from Foundation to Agentic enterprise.](./images/journey-to-the-north-star.svg)

*Illustrative; the diagrams on this page are authoritative.*

- **Foundation**: taxonomy, risk tiers, architecture, operating model, and data ready
- **Controlled pilot**: scenarios validated with named pilot groups
- **Production**: repeatable scenarios run as a supported service
- **Scale**: business units deliver with reusable components
- **Agentic enterprise**: bounded multi-step work delegated across systems within autonomy limits

The AI council advances each stage at its stage gate on evidence ([section 10](../10-roadmap-maturity/index.md)). The executive sponsor sponsors the program, the AI council steers it, and the Copilot center of excellence runs the platform, with six program functions: the cost management cycle, operating model and forums, adoption program, measurement program, roadmap and maturity, and continuous evaluation ([section 04](../04-governance-operating-model/index.md); [program functions](../02-target-architecture/operations-governance-adoption.md)).

## Recommendations

1. Name the executive sponsor and the AI council ([operating model](../04-governance-operating-model/operating-model.md)).
2. Map the organizational objectives to the five strategic objectives (this page and [adoption strategy](../07-adoption-change/adoption-strategy.md)).
3. Set the Foundation stage scope and its stage gate ([stage criteria](../10-roadmap-maturity/stage-criteria.md)).
4. Fix oversharing before the first wave ([oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md)).
5. Turn on measurement from day one ([KPI catalog](../09-measurement-kpis/kpi-catalog.md)).

## Diagrams

### D-01-01 – From vision to outcomes

**Tier**: generic

```mermaid
flowchart TB
  V["Vision: from assisted work to delegated work"]
  subgraph OBJ["Strategic objectives"]
    direction LR
    O1["1 Better everyday work"]
    O2["2 Work delegated safely"]
    O3["3 Trusted and compliant AI"]
    O4["4 Value proven, cost controlled"]
    O5["5 Built once, reused, kept current"]
  end
  S["Sections 02 to 11 deliver"]
  G["Stakeholder outcomes: five groups"]
  V --> O1 & O2 & O3 & O4 & O5
  O1 & O2 & O3 & O4 & O5 --> S
  S --> G
  G -.->|"stage gates measure outcomes and steer the next stage"| OBJ
```

**Legend**: Boxes are the vision, the five strategic objectives, the sections that deliver them, and the stakeholder outcomes. Solid arrows show how the vision becomes outcomes; the dashed arrow is the evidence loop back to the objectives.

**Caption**: Supports the decision on how the strategic objectives connect the vision to stakeholder outcomes, and how evidence from stage gates steers what comes next.

**Description**: The vision leads to five strategic objectives: better everyday work, work delegated safely, trusted and compliant AI, value proven with cost controlled, and capabilities built once, reused, and kept current. Sections 02 to 11 deliver the objectives, and their delivery produces outcomes for the five stakeholder groups. At each stage gate, evidence measures those outcomes and steers the next stage, so the loop returns to the objectives while the vision stays fixed.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-138)

### D-01-02 – Vision on a page

**Tier**: product-specific

![Vision on a page: the vision band; five strategic objective cards with desired outcomes and realizing products; six guiding principle chips with realizing products; the scope band with in scope, out of scope citing DR-003 and DR-139, and assumptions; and five maturity stage chevrons with the capability each unlocks and stage gates.](./diagrams/vision-on-a-page.drawio.svg)

**Steps**:

1. The vision states where the program is going.
2. Five strategic objectives name their desired outcomes and the Microsoft products that realize them.
3. Six guiding principles steer decisions; each chip names the products that realize it.
4. The scope band shows what is in scope, out of scope (DR-003, DR-139), and assumed.
5. Five maturity stages, each ending with a stage gate, name the capability each stage unlocks (section 10).

**Legend**: Numbered markers match the steps. Colored cards are the five objectives, gray chips the principles, and chevrons the stages; lock badges mark the stage gates. Official icons: Microsoft Entra ID [S-003] and Microsoft Agent 365 from the Power Platform set [S-073]. Generic Microsoft 365 glyphs [S-002]: People, Bot, Lock Shield, Data Trending, and Arrow Sync for the objectives, Cloud and Building for the assumptions, and Lock Shield for the gates. Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork have no official icon and are labeled neutral shapes; products and capabilities named on the principle chips and stage chevrons without an official icon in these sets are text labels; out-of-scope items carry no icon.

**Caption**: Supports the decision on what the program aims for and where its boundaries are; for how the platform is built, see [D-02-17 North Star enterprise architecture](../02-target-architecture/index.md).

**Description**: Along the top, the vision states the destination. Five colored cards give each strategic objective with its desired outcome and the products that realize it, from Microsoft 365 Copilot and Copilot Chat for better everyday work to the Microsoft Agent 365 registry and release preferences for capabilities kept current. Six gray chips give the guiding principles and their realizing products, with the Microsoft Entra ID and Microsoft Agent 365 icons on Trust first and the Microsoft Agent 365 icon on Build once, reuse everywhere. The scope band shows Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork in scope for work or school accounts; Copilot Studio (DR-003), other Copilot-branded products, and personal accounts (DR-139) out of scope; and the commercial cloud, one production tenant, and the license baseline as assumptions. Along the bottom, the five maturity stages each name the capability they unlock, from Copilot Chat for all employees to unattended agent work with Microsoft Agent 365, and each ends with a stage gate.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-138, DR-139); [S-002], [S-003], [S-073]

## Security, governance, and measurement implications

- Security: objective 3 and "Trust first" rest on [Microsoft Entra identity and access](../05-security-compliance-responsible-ai/identity-and-access.md), [Microsoft Purview data protection](../05-security-compliance-responsible-ai/data-protection.md), [oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md), [responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md), and audit and residency in [compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md).
- Governance: the AI council owns the guiding principles; deviations follow "How to use this North Star" ([section 04](../04-governance-operating-model/index.md)).
- Measurement: each objective names its KPI dimensions ([section 09](../09-measurement-kpis/index.md)).

## Known limitations and status

- Cowork for personal accounts is in preview (verified 2026-11-26) [S-021].
- Government clouds (verified 2026-11-26): Copilot runs in GCC, GCC High, and DoD with differing features and later releases [S-023]. Cowork in GCC is labeled Frontier [S-553], although Frontier isn't available in government clouds [S-224]; Cowork isn't documented for GCC High or DoD. OpenAI-operated models and Deferred release aren't available [S-549], [S-224].
- Microsoft Agent 365 is generally available for the Commercial segment (verified 2026-11-26) [S-024].
- Learn names the app "Microsoft Copilot" and the chat "Microsoft Copilot Chat"; glossary names are kept (verified 2026-11-26) [S-020].
- The case for change figures are Microsoft-reported survey results (May 2026), not targets [S-554].

## Deferred detail

- Scope decision rules and risk appetite: [Policy framework](../04-governance-operating-model/policy-framework.md)
- Deferred: Non-commercial cloud guidance (deepen in 12-appendix)
- Deferred: Organization-specific objectives, goal mapping, and deviations (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Target architecture](../02-target-architecture/index.md)
- [Governance and operating model](../04-governance-operating-model/index.md)
- [Glossary](../12-appendix/glossary.md)
- [Decision log](../12-appendix/decision-log.md)

## References

- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-497] What's new in Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-updates
- [S-554] 2026 Work Trend Index Annual Report: Agents, human agency, and the opportunity for every organization: https://www.microsoft.com/en-us/worklab/work-trend-index/agents-human-agency-and-the-opportunity-for-every-organization
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-556] About GitHub Copilot: https://docs.github.com/en/copilot/get-started/about-github-copilot
- [S-555] What is Microsoft Security Copilot?: https://learn.microsoft.com/en-us/copilot/security/microsoft-security-copilot
- [S-557] FAQs about AI capabilities in Dynamics 365: https://learn.microsoft.com/en-us/dynamics365/copilot/faqs-about-ai-dynamics365
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-069] Compare Copilot in E3, E5, and E7: https://learn.microsoft.com/en-us/copilot/plan/compare-copilot-e3-e5-e7
- [S-023] Understand Microsoft U.S. government cloud environments for Microsoft 365 and Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/gov-overview
- [S-553] Copilot Cowork (Frontier) in GCC: https://learn.microsoft.com/en-us/copilot/cowork/cowork-government
- [S-549] OpenAI as a subprocessor in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/implement/openai-subprocessor
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
