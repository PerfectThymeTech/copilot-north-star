---
title: Federation
section: 10-roadmap-maturity
status: foundation
audience: [program lead, business-unit governance lead, AI council, enterprise architect, security and compliance reviewer]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The page homes five federation defaults so one reading shows how a business unit joins, at which stage, and in which order its integrations roll out.
---

# Federation

## Summary

The organization holds one maturity stage; from Scale, each business unit also holds its own stage, assessed with the same stage criteria and never above the organization's. Regions hold no stage. This page is the home of five North Star defaults: the stage unit, first business-unit stages, the starting stage with the fast track, the failed fast-track check, and the integration rollout sequence, with a financial services example.

## Purpose and audience

The program lead plans when units and regions join; business-unit governance leads assemble unit evidence; the AI council decides unit gates; enterprise architects sequence integrations; security and compliance reviewers check regulated-unit and region requirements. Copilot Studio is out of scope.

## Key considerations

### Federation: stage unit

North Star default, adjustable:

- The organization holds one stage, decided by the AI council at each stage gate; business units join through the section 07 [waves](../07-adoption-change/adoption-strategy.md).
- From Scale, each unit also holds its own stage, assessed with the same [stage criteria](./stage-criteria.md) and evidence clauses, never above the organization's; organization criteria count as met while the organization meets them (criterion level).
- The business-unit governance lead assembles the unit's evidence pack; the AI council decides each business-unit gate, including fast tracks, without delegation, alone or several together at the quarterly steering review or an extra review ([Gate reviews](./gate-reviews.md)).
- Capabilities and regions hold no stage. Unit stages in an organization revert: [Sustain and revert](./sustain-and-revert.md).

### Federation: first business-unit stages

North Star default, adjustable: units live in the waves when the organization passes its Production gate (the gate from Production to Scale) take Scale, recorded in the same AI council gate decision, because their evidence is part of that gate.

### Federation: business-unit entry

North Star default, adjustable, for the starting stage, the fast track, and the failed fast-track check. A unit joining after the organization reached Scale keeps the organization-wide Foundation controls; its unit-specific Foundation items are entry requirements, checked in its joining [assessment](./maturity-assessment.md): a named business-unit governance lead ([Operating model](../04-governance-operating-model/operating-model.md)), wave readiness ([Adoption strategy](../07-adoption-change/adoption-strategy.md)), the section 08 [network](../08-integration-workflows/network-runbook.md), [identity](../08-integration-workflows/identity-runbook.md), and [tenant](../08-integration-workflows/tenant-and-environments.md) checklists, and, where they apply, region requirements and the regulated-unit pattern.

| Path | When | Entry requirements | Starting stage | Evidence checked | If the check fails |
|---|---|---|---|---|---|
| Scale entry with the organization | Live in the waves at the organization's Production gate | Met in its waves | Scale | Its wave evidence in that gate's pack | Gate rules apply |
| Controlled pilot start | Joins after the organization reached Scale (default) | All | Controlled pilot | Unit criteria at its own Controlled pilot gate (the gate from Controlled pilot to Production) and Production gate | No wave until met; at its gates, [gate rules](./gate-reviews.md) |
| Fast track | Joins after Scale; reuses only scenarios, extensions, and integrations approved at the organization's stage; no regulated-unit or residency requirements | All | The organization's stage, approved by the AI council | Unit criteria at the next quarterly steering review | Unit gaps: [gate conditions](./gate-reviews.md) with an owner, due within one quarter, never on mandatory controls or control criteria; false condition or failed mandatory control: scoped revert to Controlled pilot |

A fast-track condition is false when the unit has regulated-unit or residency requirements or uses unapproved items; a reverted unit then follows the Controlled pilot start. Mandatory controls and control criteria are never conditional.

### Federation: regions

A region, such as a new country, holds no stage; its business units carry the stage. Its residency, legal, and works council requirements are entry requirements before any wave starts there: residency ([Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md), [tenant checklist](../08-integration-workflows/tenant-and-environments.md)), the regulatory mapping with legal and privacy teams (section 05), and works council consultation where required ([Measurement privacy](../09-measurement-kpis/measurement-privacy.md)).

### Federation: regulated units

- Apply the section 05 [regulated business unit pattern](../05-security-compliance-responsible-ai/control-baseline.md#control-baseline-for-regulated-business-units) before the first wave; at Scale it is the unit's security evidence clause.
- No fast track: a regulated unit starts at Controlled pilot, and its integrations on regulated data are High tier ([Risk tiers](../04-governance-operating-model/risk-tiers.md)).
- Frontier program features are preview, without standard service level agreements or HIPAA Business Associate Agreement coverage (verified 2026-11-24) [S-223]; the section 07 [rule](../07-adoption-change/champions-and-community.md) keeps them off regulated data.

### Federation: integration rollout sequence

North Star default, adjustable: each unit rolls out integrations in this order, by [integration pattern](../08-integration-workflows/integration-patterns.md) and [risk tier](../04-governance-operating-model/risk-tiers.md); a row starts when its prerequisites hold. Earliest stages follow the [capability unlock table](./capabilities-and-controls.md): named pilot groups first, waves from Production. Designs and records: [Reference designs](../08-integration-workflows/reference-designs.md), [Integration operations](../08-integration-workflows/integration-operations.md).

| Order | Integration pattern (08) | Risk tier | Earliest stage | Prerequisite |
|---|---|---|---|---|
| 1 | Built-in grounding (in-app; Microsoft Graph and Work IQ) | Low | Foundation (Copilot Chat); Controlled pilot (Microsoft 365 Copilot) | [Baseline controls](../05-security-compliance-responsible-ai/control-baseline.md); oversharing assessment |
| 2 | Read-only Copilot connectors, synced or federated [S-163] | Medium; High for regulated data | Controlled pilot | Source permissions [reviewed](../05-security-compliance-responsible-ai/oversharing-remediation.md); tier approval |
| 3 | Cowork connectors and API actions (prebuilt) | Medium; High for writes or regulated data | Controlled pilot | Microsoft 365 Copilot license; Cowork only through a [spending policy](../03-licensing-and-cost/spending-policy-patterns.md) [S-045]; user approves sensitive actions [S-006], [S-257] |
| 4 | Write-capable connectors and MCP servers (vendor-hosted or custom) | High | Controlled pilot | AI council approval; ["AI prepares, the system approves"](../08-integration-workflows/workflow-design.md); vendor review or [shared hosting](../08-integration-workflows/hosting-architecture.md); for waves, [release pipeline](../06-extensibility/release-pipeline.md) live for High |
| 5 | Custom-engine agents | Medium or High | Controlled pilot; unattended only at Agentic enterprise | Shared hosting; High tier: agent identities with sponsors (section 05) |
| 6 | Multi-agent hand-offs | Tier of each agent | Controlled pilot | Agents approved; documented hand-offs only ([rule](../08-integration-workflows/integration-patterns.md)) |

### Federation: financial services example

Illustrative example, building on the compliance evidence example in [Worked examples](../08-integration-workflows/worked-examples.md): a regulated banking unit `<business unit>` joins while the organization is at Scale.

1. **Entry**: regulated, so no fast track; it starts at Controlled pilot once its entry requirements, including the regulated-unit pattern, are met.
2. **Controlled pilot**: pilot groups use built-in grounding, then read-only research connectors, such as the federated connector to the evidence repository [S-164], each High tier and after a source permission review.
3. **Production**: after its Controlled pilot gate, write-capable case actions run through MCP servers on the shared hosting platform with High-tier approval, as drafts approved in the case management system; High-tier agents get identities with sponsors. Not piloting writes is the unit's stricter choice.
4. **Scale**: after its Production gate, it reuses the shared hosting platform and reference designs, and contributes its own.
5. **Agentic enterprise**: unattended ledger reconciliation runs only once the organization and the unit reach Agentic enterprise as their approved [target stage](./roadmap-planning.md), with Microsoft Agent 365 risk signals and a tested block.
6. **Throughout**: regulated-unit controls, Microsoft Purview audit of Copilot and Cowork interactions [S-103], no Frontier program features.

### Federation: edge cases

- A unit wants to move faster than the organization, or agentic work is ready in one unit only: the unit never holds a higher stage; the capability runs as a scoped pilot under current controls or through a section 04 [exception](../04-governance-operating-model/approvals-and-exceptions.md).
- One business unit only: no stage is skipped; "several business units" counts all in-scope units, and criteria without a subject (no regulated unit, no region with residency requirements) are not applicable with inventory proof, confirmed by the AI council.
- A merger, divestiture, or reorganization: affected units are assessed again.

## Recommendations

1. Keep one record per unit (stage, target stage and target confirmed date, entry path and entry date, governance lead, regions, exceptions) in a tool of the organization's choice.
2. Check fast-track conditions against the integration and region inventories.
3. Clear a region's residency, legal, and works council requirements before its first wave.
4. Apply the regulated business unit pattern before a regulated unit's first wave.
5. Roll out integrations in sequence order, reusing approved designs first.

## Diagrams

### D-10-15 – Business-unit entry paths

**Tier**: generic

```mermaid
flowchart LR
  L["Unit live in the waves at the organization's Production gate"] --> SC["Scale, set in the same gate decision"]
  J["Unit joins after the organization reached Scale"] --> E["Entry requirements: governance lead, wave readiness, readiness checklists, region and regulated-unit needs"]
  E --> F{"Fast track conditions met and approved by the AI council?"}
  F -- "No" --> CP["Controlled pilot start"]
  F -- "Yes" --> OS["Organization's stage"]
  OS --> Q{"Evidence check at the next quarterly steering review"}
  Q -- "Gaps in unit criteria" --> C["Gate conditions, due within one quarter"]
  Q -- "Condition false or mandatory control failed" --> R["Scoped revert to Controlled pilot"]
  R --> CP
  CP --> G["Own Controlled pilot and Production gates"]
  G --> U["Unit stage, never above the organization's stage"]
  SC --> U
  Q -- "Met" --> U
  C --> U
```

**Legend**: Rectangles are entry steps, conditions, and resulting stages; diamonds are AI council decisions or checks; labeled arrows name the outcome.

**Caption**: Supports deciding a business unit's entry path and starting stage, and what happens when a fast-track check fails.

**Description**: A business unit live in the waves when the organization passes its Production gate takes Scale in the same gate decision. A unit that joins after the organization reached Scale first meets the entry requirements. If the fast-track conditions aren't met, it starts at Controlled pilot and passes its own Controlled pilot and Production gates. If the AI council approves a fast track, it takes the organization's stage, and its evidence is checked at the next quarterly steering review: gaps in unit criteria become gate conditions due within one quarter, while a false condition or a failed mandatory control leads to a scoped revert to Controlled pilot. Every path ends in a unit stage that is never above the organization's stage.

**Sources**: North Star design; no product facts.

### D-10-16 – Integration rollout with the financial services example

**Tier**: product-specific

![Diagram of the integration rollout for a regulated business unit: in the Controlled pilot, named pilot groups use Microsoft 365 Copilot with read-only Copilot connectors to the case management system after the governance lead has the source permissions reviewed; from Production, Copilot Cowork makes case actions through Cowork connectors, Azure API Management, and MCP servers on Azure Container Apps, and Microsoft Entra ID gives High-tier agents identities with sponsors that appear in Microsoft Agent 365; at Scale, more business units reuse the shared hosting; at Agentic enterprise, Agent 365 risk signals watch an unattended reconciliation agent on the core banking ledger; Microsoft Purview audit evidence returns to the governance lead.](./diagrams/federation.drawio.svg)

**Steps**:

1. Controlled pilot: named pilot groups use Microsoft 365 Copilot with built-in grounding and read-only research connectors (Copilot connectors reading the case management system, dashed).
2. Controlled pilot: before each connector, the governance lead has the source's permissions reviewed and records the result in the unit's evidence.
3. Production: Copilot Cowork makes write-capable case actions through Cowork connectors and the central API gateway to MCP servers on Azure Container Apps, with High-tier approval; the case management system approves the drafts (dashed).
4. Production: High-tier agents get Microsoft Entra Agent ID identities with sponsors, which appear with the agent in Microsoft Agent 365.
5. Scale: more business units reuse the shared hosting platform and its reference designs.
6. Agentic enterprise: Agent 365 risk signals watch the unattended reconciliation agent, which reconciles the core banking ledger (dashed).
7. Microsoft Purview audit records every Copilot and Cowork interaction of the regulated unit.
8. The governance lead adds the audit sample to the unit's evidence pack; each step unlocks only at the unit's own stage, never above the organization's.

**Legend**: Boundary boxes show the regulated business unit, the Microsoft 365 tenant, other business units, the organization's Azure subscription, and business systems; numbered markers match the Steps list; dashed connectors are unnumbered supporting flows, and unnumbered solid connectors belong to steps 1 and 3. Official Microsoft Agent 365 icon from the Power Platform set [S-073] and official Microsoft Entra ID icon [S-003]. Official Azure API Management and Container Apps icons [S-005], shown as the organization's choice, not a Microsoft requirement. Generic Microsoft 365 glyphs [S-002] show the business units (Building, Building Multiple), the governance lead (People), the reconciliation agent (Bot), and the business systems (Database). Microsoft 365 Copilot, Copilot Cowork, Copilot connectors, Cowork connectors, and Microsoft Purview have no official icon and are labeled neutral shapes.

**Caption**: Shows which integration a regulated business unit may add at each of its own stages, and which Microsoft control or evidence goes with it.

**Description**: The regulated business unit sits on the left with its governance lead. In the Microsoft 365 tenant, its named pilot groups use Microsoft 365 Copilot with read-only Copilot connectors that read the case management system, after the governance lead has the source permissions reviewed. From Production, Copilot Cowork uses Cowork connectors to call Azure API Management and MCP servers on Azure Container Apps in the organization's Azure subscription, which write drafts to the case management system; Microsoft Entra ID gives High-tier agents identities with sponsors, shown in Microsoft Agent 365. At Scale, more business units reuse the shared hosting platform. At Agentic enterprise, Agent 365 risk signals watch an unattended reconciliation agent on the core banking ledger. Microsoft Purview audits the interactions, and the audit evidence returns to the governance lead for the unit's own gates.

**Sources**: [S-002], [S-003], [S-005], [S-073], [S-082], [S-103], [S-116], [S-164], [S-350], [S-353]

## Security, governance, and measurement implications

- Unit stages never exceed the organization's, so its mandatory controls cover every unit; a failed mandatory control is a risk trigger for a targeted re-check ([Sustain and revert](./sustain-and-revert.md)).
- Unit evidence packs hold group-level data only ([Evidence packs](./evidence-packs.md)).
- Unit KPIs use the section 09 [thresholds](../09-measurement-kpis/targets-and-thresholds.md); a unit with a control KPI in act doesn't count toward "several business units" at the Scale gate (the gate from Scale to Agentic enterprise).

## Known limitations and status

- Microsoft defines no business-unit stages or stage gates for Microsoft 365 Copilot; these rules are a North Star design (not documented by Microsoft, verified 2026-11-24).
- Microsoft Entra Agent ID is generally available; extending Microsoft Entra security features to agents needs Microsoft Agent 365 (verified 2026-11-24) [S-116]; agent identities record a sponsor [S-246].
- Agent 365 risk signals need Microsoft 365 E7 or Agent 365 ([plans](../03-licensing-and-cost/purchasing-and-bundles.md)); the risk view is rolling out, with counts up to an hour behind the security portals (verified 2026-11-24) [S-081], [S-082].
- Commercial cloud is assumed; some Agent 365 capabilities aren't available in GCC [S-081].

## Deferred detail

- Deferred: Country-specific residency and works council requirements per region (deepen in 05-security-compliance-responsible-ai)
- Deferred: Integration rollout sequences for other industries (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Roadmap and maturity overview](./index.md)
- [Stage criteria](./stage-criteria.md)
- [Maturity assessment](./maturity-assessment.md)
- [Gate reviews](./gate-reviews.md)
- [Capabilities and controls](./capabilities-and-controls.md)
- [Sustain and revert](./sustain-and-revert.md)
- [Operating model](../04-governance-operating-model/operating-model.md)
- [Worked examples](../08-integration-workflows/worked-examples.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-116] What is Microsoft Entra Agent ID?: https://learn.microsoft.com/en-us/entra/agent-id/what-is-microsoft-entra-agent-id
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-246] Overview of agent identities in Microsoft Entra: https://learn.microsoft.com/en-us/entra/agent-id/agent-identities
- [S-257] Confirmation prompts for MCP and API plugins for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-confirmation-prompts
- [S-350] Overview of MCP servers in Azure API Management: https://learn.microsoft.com/en-us/azure/api-management/mcp-server-overview
- [S-353] Host MCP servers on Azure Container Apps: https://learn.microsoft.com/en-us/azure/container-apps/mcp-overview
