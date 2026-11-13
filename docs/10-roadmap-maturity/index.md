---
title: Roadmap and maturity
section: 10-roadmap-maturity
status: foundation
audience: [program lead, AI council, enterprise architect, platform owner]
last-reviewed: 2026-11-13
---

# Roadmap and maturity

## Summary

The North Star is reached in five stages: Foundation, Controlled pilot, Production, Scale, and Agentic enterprise. Each stage has objectives, mandatory controls, KPIs, and explicit exit criteria, and each stage's entry criteria are the previous stage's exit criteria. Progression is gated on evidence, such as KPI results, test results, audit samples, and cost reports, not on elapsed time or enthusiasm. The AI council decides each gate. The stages are a North Star recommendation for organizing the program, not Microsoft-defined levels, and the Microsoft controls named for each stage should be revalidated before each review.

## Purpose and audience

This section lets a program lead place the organization on the maturity path, state the next stage's entry criteria, and know which controls and evidence are required to advance. The AI council uses it to make gate decisions, enterprise architects to sequence the architecture, and platform owners to schedule control rollout.

## Key considerations

### Maturity path

KPI ids refer to the [KPI catalog](../09-measurement-kpis/index.md). Numeric thresholds are set by the program lead and AI council at stage entry and recorded with the baseline.

| Stage | Objectives | Mandatory controls | KPIs | Entry criteria | Exit criteria |
|---|---|---|---|---|---|
| 1. Foundation | Agree taxonomy, risk tiers, target architecture, and operating model; make data ready; name owners | AI council and platform owner named; audit enabled; oversharing assessment; Cowork access limited to approved groups through a spending policy; asset inventory schema; incident path | SEC-L, COS-L, GOV-L, VAL-L | Executive sponsor and program lead named | Architecture and policies approved; pilot users, data, and use cases risk-assessed; SEC-L and COS-L meet thresholds for the pilot scope; audit and cost controls tested; baselines recorded (VAL-L) |
| 2. Controlled pilot | Validate scenarios with named groups; prefer built-in capabilities and skills-only plugins before write-capable connectors | Identity policies applied to the pilot group; audit review; ring-scoped rollout; human approval of actions; weekly review; support channel; baseline test sets | ADO-L, ADO-O, QUA-O, SEC-O, COS-O, VAL-O | Foundation exit criteria met | Outcome targets met (VAL-O); no unresolved critical findings (SEC-O); cost forecast validated (COS-O); owners accept support and risk |
| 3. Production | Promote repeatable scenarios to supported service | Dev, test, and production separation; controlled connections; release approval; regression, adversarial, and security testing; owner, support, and service levels; data loss prevention and sensitivity labels enforced; incident runbooks | REL-L, REL-O, QUA-L, QUA-O, SEC-O, COS-O | Controlled pilot exit criteria met | Two stable release cycles (REL-L, REL-O); tested rollback; operational acceptance; audit evidence complete (SEC-O) |
| 4. Scale | Federate delivery across business units with reusable components | Certification tiers; catalog; inventory reconciled with deployed assets; quarterly owner, access, and value review; showback | REU-L, REU-O, GOV-L, GOV-O, ADO-L, COS-O | Production exit criteria met | Several business units deliver without weakening controls; GOV-O within threshold and inventory reconciles; cost and value reviewed routinely (VAL-O, COS-O) |
| 5. Agentic enterprise | Delegate bounded multi-step work across systems with defined autonomy limits | Continuous evaluation; runtime risk monitoring; a tested way to block an agent or remove Cowork access; model-change regression; executive risk and value review | VAL-O, SEC-O, REL-O, GOV-O, QUA-O | Scale exit criteria met | Agentic processes improve outcomes within approved risk and cost limits and remain reversible, observable, and accountable; reviewed at least annually |

### Evidence-gated progression

A gate review needs an evidence pack: KPI extract against thresholds, test and rollback results, an audit sample, a cost report, and risk acceptance from the business owner and the security and compliance reviewer. The program lead assembles it and the AI council decides to advance, hold, or revert. A material KPI breach or an unresolved critical finding holds or reverts the stage.

### Microsoft controls by stage

Entra security groups scope the spending policy that grants Cowork access, and a spending policy is an access control, not only a budget [S-006, S-200]. Conditional Access and data protection follow the identity and data layers of Microsoft's Zero Trust guidance [S-201]. Purview supports Cowork with audit and DSPM risk assessments, with gaps listed in [S-185]. Entra access reviews support the quarterly access review at Scale [S-202]. Microsoft Agent 365 provides the agent registry and the ability to block a risky agent [S-134].

## Recommendations

1. Start at Foundation and declare the current stage openly; do not skip stages, because each stage's controls are the next stage's entry criteria.
2. Set numeric thresholds for each exit criterion at stage entry and record them with the baseline.
3. Require an evidence pack for every gate and have the AI council record the decision, including holds and reversions.
4. Pilot built-in capabilities and skills-only plugins first. *This trades earlier breadth for lower risk, because write-capable connectors raise the approval burden.*
5. Re-run the gate review when a major capability, policy, or model changes; see [Continuous evaluation](../11-continuous-evaluation/index.md).

## Diagrams

### D-10-01 – Maturity stage gates

**Tier**: generic

```mermaid
flowchart LR
  S1["Foundation"] --> G1{"Gate 1<br/>evidence reviewed"}
  G1 -->|pass| S2["Controlled pilot"]
  S2 --> G2{"Gate 2<br/>evidence reviewed"}
  G2 -->|pass| S3["Production"]
  S3 --> G3{"Gate 3<br/>evidence reviewed"}
  G3 -->|pass| S4["Scale"]
  S4 --> G4{"Gate 4<br/>evidence reviewed"}
  G4 -->|pass| S5["Agentic enterprise"]
  G1 -->|fail| H["Hold and remediate"]
  G2 -->|fail| H
  G3 -->|fail| H
  G4 -->|fail| H
```

**Legend**: Rectangles are maturity stages. Diamonds are evidence gates. Labeled arrows show pass or fail outcomes.

**Caption**: Supports the decision to advance, hold, or revert a stage based on evidence.

**Description**: Five stages run in sequence: Foundation, Controlled pilot, Production, Scale, and Agentic enterprise. A gate sits between each pair of stages. If the gate evidence is reviewed and passes, the program moves to the next stage; if it fails, the program holds and remediates.

**Sources**: Facts only; see [S-006].

### D-10-02 – Microsoft controls introduced at each maturity stage

**Tier**: product-specific

![Diagram of Microsoft controls by maturity stage across three lanes. Microsoft Entra: security groups at Foundation, Conditional Access at Controlled pilot, access reviews at Scale. Microsoft Purview: DSPM risk assessment at Foundation, audit at Controlled pilot, DLP and sensitivity labels at Production. Microsoft 365 admin center: spending policy at Foundation, Cost Management alerts at Production, Microsoft Agent 365 agent registry at Scale, and agent risk block at Agentic enterprise.](./diagrams/maturity-controls.drawio.svg)

**Legend**: Lanes are Microsoft products; each box names a control and the stage where it becomes mandatory. Arrows show progression within a product. Generic Microsoft 365 glyphs are used where no official product icon exists; the label names the product. The Cost Management node uses the Azure Cost Management icon as a visual cue only.

**Caption**: Supports the decision on which Microsoft control to enable at which stage.

**Description**: Three lanes show controls in stage order. Microsoft Entra: security groups (Foundation), Conditional Access (Controlled pilot), access reviews (Scale). Microsoft Purview: DSPM risk assessment (Foundation), audit (Controlled pilot), DLP and sensitivity labels (Production). Microsoft 365 admin center: spending policy (Foundation), Cost Management alerts (Production), Agent 365 agent registry (Scale), Agent 365 risk block (Agentic enterprise).

**Sources**: [S-002], [S-003], [S-005], [S-006], [S-185], [S-134], [S-200], [S-202]

## Security, governance, and measurement implications

Control detail is in [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md) and [Governance](../04-governance-operating-model/index.md). KPI definitions and data sources are in [Measurement and KPIs](../09-measurement-kpis/index.md). Every stage exception is recorded with an owner, rationale, and expiry using the [exception template](../12-appendix/exception-template.md).

## Known limitations and status

- The five stages and gate model are a North Star design, not a Microsoft maturity model (decision recorded 2026-11-13).
- Control availability for Cowork in Purview is partial (data classification and Compliance Manager unsupported) [S-185].
- Microsoft Agent 365 is generally available for the commercial segment on a per-user basis as of 2026-11-13 [S-134]; licensing detail is in [Licensing and cost](../03-licensing-and-cost/index.md).
- Government and sovereign cloud availability of the named controls is not assessed.

## Deferred detail

- Deferred: sample evidence pack templates per gate (deepen in 10-roadmap-maturity)
- Deferred: numeric thresholds per KPI and use-case tier (deepen in 09-measurement-kpis)
- Deferred: a calendar-based rollout plan for a specific organization (deepen in 07-adoption-change)

## Related sections

- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Continuous evaluation](../11-continuous-evaluation/index.md)
- [Governance](../04-governance-operating-model/index.md)
- [Target architecture](../02-target-architecture/index.md)

## References

- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-185] Microsoft Purview for Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-134] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-200] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-201] Apply Zero Trust principles to Microsoft Copilot: https://learn.microsoft.com/en-us/security/zero-trust/copilots/zero-trust-microsoft-365-copilot
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
