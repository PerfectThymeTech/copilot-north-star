---
title: Roadmap and maturity
section: 10-roadmap-maturity
status: foundation
audience: [program lead, AI council, enterprise architect, platform owner]
last-reviewed: 2026-11-19
length-justification: The stage table is the single home of gate criteria, and each stage needs its cost, governance, security, extensibility, adoption, and integration evidence clauses side by side for one gate decision.
---

# Roadmap and maturity

## Summary

The North Star is reached in five stages: Foundation, Controlled pilot, Production, Scale, and Agentic enterprise. Each stage has objectives, mandatory controls, KPIs, and exit criteria; entry criteria are the previous stage's exit criteria. Progression is gated on evidence (KPI results, test results, audit samples, cost reports), not elapsed time, and the AI council decides each gate. Revalidate named controls before each review.

## Purpose and audience

Program leads use it to see what is needed to advance, the AI council for gate decisions, and architects and platform owners to sequence controls.

## Key considerations

### Maturity path

KPI ids refer to the [KPI catalog](../09-measurement-kpis/kpi-catalog.md).

| Stage | Objectives | Mandatory controls | KPIs | Entry criteria | Exit criteria |
|---|---|---|---|---|---|
| 1. Foundation | Agree taxonomy, risk tiers, architecture, operating model; make data ready | AI council and platform owner named; security control baseline; audit enabled; oversharing assessment; Cowork access limited by spending policy; asset inventory schema; incident path | SEC-L, COS-L, GOV-L, VAL-L | Executive sponsor and program lead named | Architecture and policies approved; pilot scope risk-assessed; SEC-L and COS-L meet thresholds; audit and cost controls tested; baselines recorded (VAL-L); Cost evidence: persona entitlement plan, cost owners named; Governance evidence: bodies, charter, and risk tiers approved; Security evidence: baseline controls in place, Conditional Access tested in report-only; Extensibility evidence: extension types and maker personas agreed; Adoption evidence: adoption strategy and wave plan approved; Integration evidence: network and identity runbooks verified; integration inventory started |
| 2. Controlled pilot | Validate scenarios with named groups; built-in capabilities and skills-only plugins first | Conditional Access (MFA, compliant device) for pilot group; labeling baseline and DLP; audit review; ring-scoped rollout; human approval of actions; weekly review; support channel; baseline test sets | ADO-L, ADO-O, QUA-O, SEC-O, COS-O, VAL-O | Foundation exit criteria met | Outcome targets met (VAL-O); no unresolved critical findings (SEC-O); cost forecast validated (COS-O); owners accept risk; Cost evidence: pilot spending policy with alerts, forecast; Governance evidence: approvals within target times, pilot oversharing remediated; Security evidence: Conditional Access enforced for the pilot group, pilot wave closed, labeling baseline on; Extensibility evidence: catalog live, pilot extensions recorded with tier; Adoption evidence: pilot wave closed, champions active; Integration evidence: pilot integrations recorded with owner, tier, and reference design |
| 3. Production | Promote repeatable scenarios to supported service | Dev, test, and production separation; release approval; regression, adversarial, and security testing; service levels; Conditional Access for all users; incident runbooks | REL-L, REL-O, QUA-L, QUA-O, SEC-O, COS-O | Controlled pilot exit criteria met | Two stable release cycles (REL-L, REL-O); tested rollback; operational acceptance; audit evidence complete (SEC-O); Cost evidence: monthly showback, license reclamation active; Governance evidence: registry owners complete, exceptions within expiry; Security evidence: Conditional Access enforced for all users, incident containment tested, audit retention verified; Extensibility evidence: pipeline live for Medium and High, threat model applied; Adoption evidence: light track open, pilot and one further wave closed, support targets met; Integration evidence: tier service levels monitored, recovery tested, inventory complete |
| 4. Scale | Federate delivery across business units with reusable components | Risk tiers; catalog; inventory reconciled with deployed assets; quarterly owner, access, and value review; showback | REU-L, REU-O, GOV-L, GOV-O, ADO-L, COS-O | Production exit criteria met | Several business units deliver without weakening controls; GOV-O within threshold; inventory reconciles; cost and value reviewed (VAL-O, COS-O); Cost evidence: unit cost per successful task, optimization review held; Governance evidence: business-unit governance leads active, recertification on schedule; Security evidence: regulated-unit pattern applied; Extensibility evidence: shared templates reused, retirement tested, Agent Builder sharing widened; Adoption evidence: organization-wide launch done, re-enablement running; Integration evidence: shared hosting platform and reference designs reused across units |
| 5. Agentic enterprise | Delegate bounded multi-step work across systems with defined autonomy limits | Continuous evaluation; runtime risk monitoring; tested way to block an agent or remove Cowork access; model-change regression; executive risk review | VAL-O, SEC-O, REL-O, GOV-O, QUA-O | Scale exit criteria met | Agentic processes improve outcomes within approved risk and cost limits and stay reversible and accountable; reviewed annually; Cost evidence: total cost per extension reviewed; Governance evidence: High-tier agents recertified quarterly; Security evidence: High-tier impact assessments current; Extensibility evidence: High tier red-teamed at recertification; Adoption evidence: Cowork module and Frontier subset sustained; Integration evidence: High-tier workflow designs current; containment playbooks tested |

### Evidence-gated progression

A gate needs an evidence pack: KPI extract against thresholds, test and rollback results, an audit sample, a cost report, and risk acceptance from the business owner and the security and compliance reviewer. The program lead assembles it; the AI council advances, holds, or reverts. A material KPI breach or critical finding holds or reverts it. The [gate hold rule](../09-measurement-kpis/reviews-and-actions.md) defines a material KPI breach: a control KPI (security and compliance, reliability, governance) in act or without data holds the gate; any other named KPI in act or without data goes to the AI council.

### Microsoft controls by stage

Entra security groups scope the spending policy that grants Cowork access [S-006, S-063]. Conditional Access and data protection follow Zero Trust guidance [S-107]. Purview adds audit and DSPM risk assessments [S-100]. Entra access reviews support the Scale-stage access review [S-202]. Microsoft Agent 365 provides the agent registry and agent blocking [S-024].

## Recommendations

1. Start at Foundation and do not skip stages.
2. Set numeric exit thresholds at stage entry and record them with the baseline.
3. Require an evidence pack for every gate and record each AI council decision, including holds.
4. Pilot built-in capabilities and skills-only plugins first. *Less breadth, lower risk.*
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

**Sources**: [S-002], [S-003], [S-005], [S-006], [S-100], [S-024], [S-063], [S-202]

## Security, governance, and measurement implications

Control detail is in [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md) and [Governance](../04-governance-operating-model/index.md); KPI definitions are in [Measurement and KPIs](../09-measurement-kpis/index.md). Stage exceptions need an owner, rationale, and expiry ([exception template](../12-appendix/exception-template.md)).

## Known limitations and status

- The five stages and gate model are a North Star design, not a Microsoft maturity model (decision recorded 2026-11-13).
- Control availability for Cowork in Purview is partial (data classification and Compliance Manager unsupported) [S-100].
- Microsoft Agent 365 is generally available for the commercial segment, per user, as of 2026-11-13 [S-024]; see [Licensing and cost](../03-licensing-and-cost/index.md).
- Government and sovereign cloud availability of the named controls is not assessed.

## Deferred detail

- Deferred: sample evidence pack templates per gate (deepen in 10-roadmap-maturity)
- Thresholds per KPI, stage, and risk tier: [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md).
- Calendar-based rollout plans: wave calendar template in [Adoption strategy](../07-adoption-change/adoption-strategy.md); plans for a specific organization stay out of scope

## Related sections

- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Continuous evaluation](../11-continuous-evaluation/index.md)
- [Governance](../04-governance-operating-model/index.md)
- [Target architecture](../02-target-architecture/index.md)

## References

- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-100] Microsoft Purview for Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-107] Apply Zero Trust principles to Microsoft Copilot: https://learn.microsoft.com/en-us/security/zero-trust/copilots/zero-trust-microsoft-365-copilot
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
