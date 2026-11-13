---
title: Vision and scope
section: 01-vision-and-scope
status: foundation
audience: [enterprise architect, program lead, platform owner, business owner, AI council]
last-reviewed: 2026-11-13
---

# Vision and scope

## Summary

The North Star treats Microsoft 365 Copilot and Copilot Cowork as an enterprise platform to be adopted, governed, and evolved, not as a license rollout. It combines everyday AI assistance, delegated multi-step work, reusable extensibility, a shared control plane, and a program that measures value before it scales. Both experiences operate on organizational data and, in Cowork's case, take actions, so trust, cost, and ownership are designed in from the start. Copilot Studio is out of scope. The documentation assumes the Microsoft commercial cloud and flags other clouds as caveats. This page defines the vision, scope, guiding principles, audiences, and where each requested topic is explained.

## Purpose and audience

This page is the entry point to the design intent. It tells enterprise architects, program leads, platform owners, business owners, and the AI council what the North Star covers, what it excludes, and which section owns each topic. It does not repeat detail that lives in other sections.

## Key considerations

### Vision

Adopt Copilot and Cowork as one platform with shared foundations. Users gain assisted work in Microsoft 365 apps and chat [S-020] and delegated task execution through Cowork, which carries out multi-step work across Microsoft 365 apps and asks for approval before important actions [S-021]. Cowork is an agentic system, distinct from an agent [S-006]. Five pillars guide the design: experiences, extensibility, trust (security and governance), measured value, and evidence-gated evolution (diagram D-01-01).

### Scope

- **In scope**: Microsoft 365 Copilot (including Copilot Chat) and Copilot Cowork, plus the capabilities they depend on: extensions (skills, plugins, connectors, no-code, declarative, and custom-engine agents), Microsoft Graph and Work IQ grounding, Microsoft Entra, Microsoft Purview, and Microsoft Agent 365 [S-020, S-022, S-024, S-025].
- **Out of scope**: Copilot Studio. It is not used as a design basis anywhere in this documentation.
- Copilot and Cowork work from organizational data that the signed-in user is permitted to access [S-022]. Copilot Chat (Basic) mainly uses web data and uses organizational content only when the user provides it [S-020].

### Guiding principles

The repository constitution sets five principles that every section follows:

1. **Enterprise architecture first, implementation-grounded**: each concept names the Microsoft capability that realizes it.
2. **Visual first**: each topic has a generic and a product-specific diagram.
3. **Layered, consistent views**: component names stay identical from context to operations (see [Target architecture](../02-target-architecture/index.md)).
4. **Secure, governed, and compliant by design**: Zero Trust, least privilege, and recorded exceptions.
5. **Scalable, phased, measurable adoption**: entry and exit criteria, owners, and metrics for every stage.

### Audiences and roles

Roles are the canonical names in the [glossary](../12-appendix/glossary.md).

| Role | Starts with |
|---|---|
| enterprise architect | This page and [Target architecture](../02-target-architecture/index.md) |
| platform owner | [Governance](../04-governance-operating-model/index.md), [Extensibility](../06-extensibility/index.md) |
| security and compliance reviewer | [Security and compliance](../05-security-compliance-responsible-ai/index.md) |
| business owner | [Licensing and cost](../03-licensing-and-cost/index.md), [Measurement](../09-measurement-kpis/index.md) |
| maker/developer | [Extensibility](../06-extensibility/index.md), [Integration](../08-integration-workflows/index.md) |
| operations and support | [Measurement](../09-measurement-kpis/index.md), [Adoption](../07-adoption-change/index.md) |
| adoption champion | [Adoption](../07-adoption-change/index.md) |
| AI council | [Governance](../04-governance-operating-model/index.md), [Roadmap](../10-roadmap-maturity/index.md) |
| program lead | [Roadmap](../10-roadmap-maturity/index.md), [Continuous evaluation](../11-continuous-evaluation/index.md) |

### Cloud assumption

The documentation assumes the Microsoft commercial cloud. Microsoft states that Copilot is available in the U.S. government clouds (GCC, GCC High, and DoD), but feature availability can differ and release timing typically lags commercial [S-023]. Cowork availability in those clouds and in other sovereign clouds is not verified here; treat it as a caveat and check the Microsoft service descriptions before planning.

### Map of requested topics

| Topic | Home section |
|---|---|
| Extensibility (agents, skills, plugins) | [06 Extensibility](../06-extensibility/index.md) |
| Adoption across teams | [07 Adoption and change](../07-adoption-change/index.md) |
| Security and governance | [04 Governance](../04-governance-operating-model/index.md) and [05 Security and compliance](../05-security-compliance-responsible-ai/index.md) |
| Measurement and KPIs | [09 Measurement](../09-measurement-kpis/index.md) |
| Roadmap | [10 Roadmap and maturity](../10-roadmap-maturity/index.md) |
| Continuous evaluation of new features | [11 Continuous evaluation](../11-continuous-evaluation/index.md) |

## Recommendations

1. Adopt this scope statement and the five pillars as the shared frame for every Copilot and Cowork decision, and cite this page when scope is disputed.
2. Plan Copilot and Cowork as one platform with shared extensibility, data, control, and observability foundations, rather than two separate rollouts. Cowork is billed and enabled through different controls than Microsoft 365 Copilot, so see [Licensing and cost](../03-licensing-and-cost/index.md).
3. Keep Copilot Studio out of the design basis, and route any request that depends on it to the AI council as an exception.
4. Give each topic exactly one home section and link to it, so detail stays consistent as later specs deepen the content.
5. Advance only on evidence: let [Roadmap](../10-roadmap-maturity/index.md) gate progression on measured security, value, reliability, cost, and ownership criteria.

## Diagrams

### D-01-01 – North Star pillars and scope boundary

**Tier**: generic

```mermaid
flowchart TB
  subgraph IN["In scope: Microsoft 365 Copilot and Copilot Cowork"]
    direction LR
    P1["Everyday and agentic AI experiences"]
    P2["Reusable extensibility"]
    P3["Secure and governed by design"]
    P4["Measured adoption and value"]
    P5["Evidence-gated evolution"]
  end
  F["Shared foundations: identity, data protection, cost, lifecycle, observability"]
  OUT["Out of scope: separate low-code agent platform"]
  IN --> F
  IN -.- OUT
```

**Legend**: Boxes inside the "In scope" group are the five pillars. The bottom box is the shared foundation beneath all pillars. The dashed link to the out-of-scope box marks the scope boundary.

**Caption**: Supports the decision on what the North Star covers and what it deliberately excludes.

**Description**: Five pillars sit inside the in-scope group: everyday and agentic AI experiences, reusable extensibility, secure and governed by design, measured adoption and value, and evidence-gated evolution. All rest on shared foundations: identity, data protection, cost, lifecycle, and observability. A separate low-code agent platform (Copilot Studio) is outside the boundary and is connected only by a dashed line.

**Sources**: [S-020], [S-021], [S-025]

### D-01-02 – North Star scope: in scope and out of scope

**Tier**: product-specific

![Scope diagram: users and personas use the Microsoft 365 Copilot experience and the Copilot Cowork experience, which rely on the Extensibility plane, Data and action plane, and Observability, governed by a Control plane realized by Microsoft Agent 365, Microsoft Entra, and Microsoft Purview; Copilot Studio is marked out of scope](./diagrams/north-star-scope.drawio.svg)

**Legend**: Rows group components: experiences, shared planes, the Control plane products, and the out-of-scope item. Arrows show the main relationships (labels name them). Entra uses its official icon; generic Microsoft 365 glyphs are used where no official product icon exists, and the label names the product. The dashed shape without an icon marks the out-of-scope item.

**Caption**: Supports the decision on which Microsoft products and components belong to the North Star and which do not.

**Description**: Users and personas use the Microsoft 365 Copilot experience and the Copilot Cowork experience. The Microsoft 365 Copilot experience uses agents from the Extensibility plane; Cowork acts on the Data and action plane. The Extensibility plane calls tools in the Data and action plane, which feeds Observability. The Control plane is realized by Microsoft Agent 365 (inventory of agents, feeding the Extensibility plane), Microsoft Entra (access to the Data and action plane), and Microsoft Purview (audit into Observability). Copilot Studio is shown separately as out of scope.

**Sources**: [S-003], [S-002], [S-020], [S-021], [S-024]

## Security, governance, and measurement implications

- Security: Copilot honors existing permissions and Microsoft 365 protections [S-022]; see [Security and compliance](../05-security-compliance-responsible-ai/index.md).
- Governance: ownership, policy layers, and the Microsoft Agent 365 control plane are in [Governance](../04-governance-operating-model/index.md).
- Measurement: KPIs and review cadence are in [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- Cowork for work or school accounts is generally available; Cowork for personal accounts is in preview (verified 2026-11-13) [S-021]. The Cowork App skill is a Frontier preview feature (verified 2026-11-13) [S-021]. This North Star addresses work or school accounts.
- Microsoft Agent 365 is generally available for the Commercial segment on a per-user basis; Microsoft recommends Microsoft E5 as a prerequisite (verified 2026-11-13) [S-024].
- Microsoft Learn now names the app "Microsoft Copilot" and the chat experience "Microsoft Copilot Chat" [S-020]. This documentation keeps the glossary names until the glossary is revised.
- Government and other sovereign clouds: availability of Cowork is not verified (2026-11-13); see the caveat above [S-023].

## Deferred detail

- Deferred: scope decision rules for borderline products and requests (deepen in 04-governance-operating-model)
- Deferred: non-commercial cloud guidance (deepen in 12-appendix)
- Deferred: organization-specific principles and risk appetite statement (deepen in 04-governance-operating-model)

## Related sections

- [Target architecture](../02-target-architecture/index.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Governance](../04-governance-operating-model/index.md)
- [Security and compliance](../05-security-compliance-responsible-ai/index.md)
- [Extensibility](../06-extensibility/index.md)
- [Adoption and change](../07-adoption-change/index.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)
- [Glossary](../12-appendix/glossary.md)

## References

- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-022] Data, Privacy, and Security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-privacy
- [S-023] Understand Microsoft U.S. government cloud environments for Microsoft 365 and Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/gov-overview
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-025] Compare declarative and custom engine agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/agents-overview
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
