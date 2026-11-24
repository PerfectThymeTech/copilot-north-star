---
title: Maturity assessment
section: 10-roadmap-maturity
status: foundation
audience: [program lead, AI council, business-unit governance lead, enterprise architect]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The worked placement example with every unmet Foundation criterion, owner, and producing page sits beside the method and trigger tables, so one page places an organization and lists its gaps.
---

# Maturity assessment

## Summary

This page answers "Which stage are we in, and what is missing?" and is the home of the assessment method, the placement rule, the not applicable status, and the assessment cadence and scope. The assessment checks only the exit criteria in [Stage criteria](./stage-criteria.md): each is met, not met, or not applicable, with evidence, and no overall score is calculated. Placement counts from Foundation, so no earlier gap is skipped, and every gap gets an owner, a producing page, and a roadmap item, as the worked example shows.

## Purpose and audience

The program lead runs the assessment, business-unit governance leads assemble unit evidence, the AI council receives the result, and enterprise architects sequence the gaps. The assessment tool is the organization's choice. Copilot Studio is out of scope.

## Key considerations

### Maturity assessment: method

North Star default, adjustable:

1. Set the scope (the organization, or one business unit from Scale) and record the date, assessor, current stage or "placement", and target stage ([Roadmap planning](./roadmap-planning.md)).
2. Collect evidence per criterion from its producing page ([Stage criteria](./stage-criteria.md)), using the section 09 control KPIs where they exist ([KPI catalog](../09-measurement-kpis/kpi-catalog.md)).
3. Mark each criterion met, not met, or not applicable; without evidence it is not met, and the record names the evidence needed.
4. Record each gap with its owner (by default the workstream owner), producing page, and roadmap item.
5. Propose a placement or confirm the stage; an assessment never changes the stage on its own.
6. The AI council receives the result ([Gate reviews](./gate-reviews.md)).

Microsoft likewise advises against a single overall score for its own maturity model [S-495].

### Maturity assessment: record

One row per assessed criterion; the record's tool and store are the organization's choice. Illustrative example:

| Criterion | Level | Status (met, not met, not applicable) | Evidence | Gap | Gap owner | Producing page | Roadmap item |
|---|---|---|---|---|---|---|---|
| Foundation security: Conditional Access tested in report-only | Organization | Not met | `<none recorded>` | `<no report-only policy>` | security and compliance reviewer | [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md) | `<roadmap item id>` |

### Maturity assessment: triggers and scope

North Star default, adjustable:

| Trigger | Assessor | Criteria checked | Receives |
|---|---|---|---|
| Before a gate review | Program lead | Next gate's exit criteria, plus mandatory controls of the current and all passed stages | AI council |
| A business unit joins | Program lead | Same scope, at the unit's starting stage ([Federation](./federation.md)) | AI council |
| After an organization revert | Program lead | Same scope, at the reverted stage | AI council |
| Yearly | Program lead | Same scope | AI council |
| First placement | Program lead | Exit criteria and mandatory controls of all stages | AI council (placement decision) |
| After target confirmed | Program lead | Yearly: target stage's exit criteria plus all mandatory controls | AI council |

A failed mandatory control is a risk trigger for a targeted re-check ([Sustain and revert](./sustain-and-revert.md)); other criteria of passed stages are not re-assessed.

### Maturity assessment: placement and not applicable

North Star defaults, adjustable:

- **Placement**: an AI council placement decision places an organization that started without the North Star, counting from Foundation, in the first stage whose exit criteria, including its mandatory controls, are not all met (met or confirmed not applicable), or in Foundation if none are met. From then on, that stage's mandatory controls apply and its gate is next. Later-stage criteria already met are recorded and reused for those gates within the evidence age rules ([Evidence packs](./evidence-packs.md)).
- **Not applicable**: only when the criterion's subject doesn't exist in scope (for example no regulated unit, no region with residency requirements, no custom integration), proven by the business-unit, region, or integration inventory with a reason. The AI council confirms it in the gate decision; it doesn't block the gate and is checked again at the next assessment.

A business-unit assessment counts organization-level criteria as met while the organization's own assessment shows them met ([criterion levels](./stage-criteria.md)).

### Maturity assessment: Microsoft sources

Record group-level outputs only (licenses: [Licensing and cost](../03-licensing-and-cost/index.md)); verified 2026-11-24:

- **Copilot readiness report** (Microsoft 365 admin center): eligible users and suggested pilot candidates, the top 25% of non-licensed users by app use [S-157].
- **DSPM data risk assessment** (Microsoft Purview): weekly for the top 100 SharePoint sites by usage, plus custom assessments [S-106].
- **Audit** (Microsoft Purview): Copilot and Cowork interactions logged under Audit (Standard) [S-103].
- **Conditional Access** (Microsoft Entra ID; needs Microsoft Entra ID P1 [S-465]): report-only results in the sign-in logs [S-490].
- **Microsoft Agent 365 registry export**: agents with owner, publisher, and status, and ownerless agents [S-082]; a core capability included with the Microsoft cloud subscription [S-081].
- **Admin center settings**: agent User access [S-087]; spending policies that select Cowork, the only Cowork access grant [S-045].

Microsoft's Agentic AI adoption maturity model may inform the yearly assessment as an optional diagnostic, never a gate criterion ([overview](./index.md)) [S-484].

### Maturity assessment: worked example

Illustrative example. Profile: Copilot Chat on for all employees; 300 Microsoft 365 Copilot licenses live in two business units; Cowork not enabled; audit on; no oversharing assessment; no other evidence.

The first assessment checks all stages. The Foundation mandatory control "oversharing assessment" and the security clause "baseline controls in place" are not met, so the AI council places the organization in Foundation; the next gate is the Foundation gate (from Foundation to Controlled pilot). "Audit enabled" and "Cowork access limited by spending policy" are met. Not met, each with a roadmap item:

| Dimension | Foundation criterion not met | Gap owner | Producing page |
|---|---|---|---|
| Mandatory controls | Oversharing assessment; incident path | security and compliance reviewer | [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md), [Incident response](../05-security-compliance-responsible-ai/incident-response.md) |
| Mandatory controls | Agent access off outside the platform test group; Copilot settings reviewed; AI council and platform owner named; asset inventory schema | platform owner | [Capabilities and controls](./capabilities-and-controls.md) |
| Cross-cutting | Architecture and policies approved; pilot scope risk-assessed; SEC-L and COS-L meet thresholds; audit and cost controls tested | program lead | [Stage criteria](./stage-criteria.md) |
| Cost | Persona entitlement plan, cost owners named | cost owner | [Entitlements](../03-licensing-and-cost/entitlements-and-license-planning.md) |
| Governance | Bodies, charter, and risk tiers approved | platform owner | [Monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md) |
| Security | Baseline controls in place, Conditional Access tested in report-only, agent access test recorded | security and compliance reviewer | [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md) |
| Extensibility | Extension types and maker personas agreed | platform owner | [Maker enablement](../06-extensibility/maker-enablement.md) |
| Adoption | Adoption strategy and wave plan approved | program lead | [Measuring adoption](../07-adoption-change/measuring-adoption.md) |
| Integration | Network and identity runbooks verified; integration inventory started | enterprise architect | [Integration workflows](../08-integration-workflows/index.md) |
| Measurement | Baselines recorded (VAL-L); minimum KPI set and stage thresholds set | program lead | [Value measurement](../09-measurement-kpis/value-measurement.md) |

The live state: the 300 licenses come under the Foundation controls, or each gap becomes a section 04 exception with an expiry ([Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)); Copilot Chat stays on for all employees, provided the Copilot settings review closes (audit is already on); agent access narrows to the platform team's test group (User access "Specific users or groups" [S-087]), with the tenant test recorded.

### Maturity assessment: edge cases

- Capabilities live beyond the placed stage: brought under its controls, or section 04 exceptions with an expiry.
- One business unit only: no stage is skipped; absent subjects, such as the regulated-unit pattern, are not applicable with inventory proof.
- Merger, divestiture, or reorganization: the affected units are assessed again.

## Recommendations

1. Run the first assessment against all stages before widening any rollout.
2. Count missing evidence as not met, and name the evidence that closes the gap.
3. Give every gap an owner and a roadmap item before the next steering review.
4. Use Microsoft's maturity model as a diagnostic only.

## Diagrams

### D-10-05 – Assessment and placement

**Tier**: generic

```mermaid
flowchart TD
  A["Set scope: organization or business unit"] --> B["Collect evidence per criterion"]
  B --> C{"Status per criterion"}
  C -->|"evidence shows it"| M["Met"]
  C -->|"no evidence"| N["Not met"]
  C -->|"subject absent, inventory proof"| X["Not applicable"]
  M --> F["Count from Foundation"]
  N --> F
  X --> F
  F --> Q{"All exit criteria of this stage met or not applicable?"}
  Q -->|"yes"| NX["Next stage in order: Controlled pilot, Production, Scale, Agentic enterprise"]
  NX --> Q
  Q -->|"no"| P["Placed stage: first stage not fully met"]
  P --> G["Gaps with owner, producing page, and roadmap item"]
  G --> D["AI council placement decision"]
```

**Legend**: Rectangles are assessment steps and results; diamonds are decisions; labeled arrows give the condition; the arrow back from "Next stage in order" checks the stages one at a time.

**Caption**: Supports proposing a placement, counting from Foundation, and turning the gaps of the placed stage into owned roadmap items.

**Description**: The assessor sets the scope, the organization or a business unit, and collects evidence for each criterion. Each criterion is met when evidence shows it, not met when there is no evidence, or not applicable when its subject is absent, with inventory proof. Counting from Foundation, the assessor asks whether all exit criteria of the stage are met or not applicable; if yes, the next stage in order is checked: Controlled pilot, Production, Scale, and Agentic enterprise. The first stage not fully met is the placed stage. Its gaps get an owner, a producing page, and a roadmap item, and the AI council makes the placement decision.

**Sources**: North Star design; no product facts.

### D-10-06 – Assessment evidence from Microsoft sources

**Tier**: product-specific

![Diagram of assessment evidence from Microsoft sources: in the Microsoft 365 admin center, the Copilot readiness report and the agent settings, spending policies, and Cowork access; in Microsoft Purview, the DSPM data risk assessment and the audit of Copilot and Cowork interactions; Microsoft Entra ID Conditional Access in report-only or enforced state; and the Microsoft Agent 365 registry export all feed the program lead, who records the status per criterion in the assessment record, turns gaps into roadmap items, and sends the result to the AI council for the placement decision.](./diagrams/maturity-assessment.drawio.svg)

**Steps**:

1. The readiness report shows eligible users and suggested pilot candidates (Microsoft 365 Copilot only).
2. The DSPM data risk assessment shows oversharing on the most used sites.
3. Audit status confirms that Copilot and Cowork interactions are recorded.
4. Conditional Access results show report-only or enforced policies.
5. The registry export lists live agents and their owners.
6. Admin center settings show agent access, spending policies, and Cowork access.
7. The program lead records the status per criterion and turns gaps into roadmap items.
8. The AI council receives the result and decides the placement.

**Legend**: Boundary boxes show the Microsoft products and the program; numbered markers match the Steps list; the unnumbered connector continues step 7. Official icons: Microsoft Entra ID [S-003] and Microsoft Agent 365 from the Power Platform set [S-073]. Generic Microsoft 365 glyphs [S-002]: Data Bar Vertical (readiness report), Settings (admin center settings), Lock Shield (DSPM data risk assessment), Document Bullet List (audit), People (program lead), Clipboard Task List (assessment record), Flag (roadmap items), and People Team (AI council). The Microsoft 365 admin center and Microsoft Purview have no official icon and are labeled boundary boxes; the assessment record's tool is the organization's choice.

**Caption**: Shows which Microsoft source evidences which assessment finding, and how the findings become a placement proposal and roadmap items.

**Description**: In the Microsoft 365 admin center, the Copilot readiness report shows eligible users and suggested pilot candidates for Microsoft 365 Copilot only (step 1). In Microsoft Purview, the DSPM data risk assessment shows oversharing on the most used sites (step 2), and audit status confirms that Copilot and Cowork interactions are recorded (step 3). Microsoft Entra ID shows Conditional Access policies in report-only or enforced state (step 4). The Microsoft Agent 365 registry export lists live agents and their owners (step 5). Admin center settings show agent access, spending policies, and Cowork access (step 6). All six feed the program lead, who records the status per criterion in the assessment record and turns gaps into roadmap items (step 7). The AI council receives the result and decides the placement (step 8).

**Sources**: [S-002], [S-003], [S-073], [S-157], [S-106], [S-103], [S-490], [S-082], [S-087], [S-045].

## Security, governance, and measurement implications

- The record holds group-level data only ([Measurement privacy](../09-measurement-kpis/measurement-privacy.md)); readiness report data isn't intended to evaluate employee performance [S-157].
- A failed mandatory control found by any assessment is a risk trigger ([Sustain and revert](./sustain-and-revert.md)).
- The AI council records placements and not applicable confirmations.

## Known limitations and status

- The stages and this method are a North Star design; a Microsoft 365 Copilot-specific maturity model or stage gates: not documented by Microsoft (verified 2026-11-24).
- Readiness report: Microsoft 365 Copilot licensing only, not Copilot Chat, Cowork, or agents; not in government clouds [S-157] (verified 2026-11-24).
- DSPM replaces "DSPM for AI (classic)" [S-112], though some Purview tables keep the classic name; custom assessment results expire after 30 days [S-106]; a DSPM license matrix: not documented by Microsoft (verified 2026-11-24).
- A group-scoped Conditional Access enforcement report: not documented by Microsoft (verified 2026-11-24); the insights workbook filters by user [S-465].
- The registry page calls the export both CSV and Excel [S-082] (verified 2026-11-24).

## Deferred detail

- Deferred: Assessment questionnaires and tooling (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Roadmap and maturity overview](./index.md)
- [Stage criteria](./stage-criteria.md)
- [Gate reviews](./gate-reviews.md)
- [Evidence packs](./evidence-packs.md)
- [Roadmap planning](./roadmap-planning.md)
- [Capabilities and controls](./capabilities-and-controls.md)
- [Federation](./federation.md)
- [Sustain and revert](./sustain-and-revert.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-112] Learn about Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about
- [S-157] Microsoft Copilot Readiness Report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-readiness
- [S-465] Conditional Access insights and reporting workbook: https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-conditional-access-insights-reporting
- [S-484] Introduction to the Agentic AI adoption maturity model: https://learn.microsoft.com/en-us/agents/adoption-maturity-model/
- [S-490] Conditional Access report-only mode and policy insights: https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-report-only
- [S-495] How to use the agentic AI adoption maturity model: https://learn.microsoft.com/en-us/agents/adoption-maturity-model/maturity-model-how-to-use
