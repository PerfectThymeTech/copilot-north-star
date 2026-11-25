---
title: Stage criteria
section: 10-roadmap-maturity
status: foundation
audience: [program lead, AI council, enterprise architect, platform owner, security and compliance reviewer]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: The five stage tables with one evidence clause per dimension must stay together as the single home of gate criteria.
---

# Stage criteria

## Summary

This page is the single home of the stage gate criteria. Each maturity stage has objectives, KPIs, entry criteria, and a table of exit criteria: mandatory controls, cross-cutting criteria, and one evidence clause per dimension, each with a criterion level, a class, and a producing page. North Star defaults with their home here: mandatory controls as gate criteria, testable definitions, the Production not-applicable rule, champion coverage, criterion levels, criteria change control, and clause labels.

## Purpose and audience

Program leads and the AI council assess and decide gates against these tables ([Maturity assessment](./maturity-assessment.md), [Gate reviews](./gate-reviews.md)); architects and platform owners plan the work behind each clause; security and compliance reviewers check control criteria. Copilot Studio is out of scope.

## Key considerations

### Stage criteria: reading the tables

- North Star default, adjustable: a stage's mandatory controls are control criteria of its own gate ([gate scope](./gate-reviews.md)). Each mandatory controls row includes "section 05 baseline controls for this stage in place, for the risk tiers in use", listed in [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md); a control whose minimum tier isn't in use is not applicable, with the inventory as proof. A control already shown by a clause reads `evidenced by the <dimension> clause`, and one evidence pack item satisfies both.
- Class: security and compliance, reliability, and governance criteria and every mandatory control are control criteria; all others are "other", the only class that can become a gate condition ([Gate reviews](./gate-reviews.md)). The Class column names the "other" parts of mixed rows.
- KPI status at a gate follows the section 09 [gate hold rule](../09-measurement-kpis/reviews-and-actions.md).

### Stage criteria: Foundation

Objectives: agree taxonomy, risk tiers, architecture, and operating model; make data ready. KPIs: [SEC-L](../09-measurement-kpis/kpi-catalog.md), [COS-L](../09-measurement-kpis/kpi-catalog.md), [GOV-L](../09-measurement-kpis/kpi-catalog.md), [VAL-L](../09-measurement-kpis/kpi-catalog.md). Entry criteria: executive sponsor and program lead named.

| Dimension | Exit criterion (evidence clause) | Level | Class | Producing page |
|---|---|---|---|---|
| Mandatory controls | Section 05 baseline controls for this stage in place, for the risk tiers in use, including audit enabled, oversharing assessment, and Cowork access limited by spending policy; agent access off outside the platform test group (both evidenced by the security clause); AI council and platform owner named (evidenced by the governance clause); Copilot settings reviewed; asset inventory schema; incident path | Organization | Mandatory control | [05 baseline](../05-security-compliance-responsible-ai/control-baseline.md); [capabilities](./capabilities-and-controls.md) |
| Cross-cutting | Architecture and policies approved; pilot scope risk-assessed; SEC-L and COS-L meet thresholds; audit and cost controls tested | Organization | Control criterion (COS-L part: other) | [04 tiers](../04-governance-operating-model/risk-tiers.md); [05 baseline](../05-security-compliance-responsible-ai/control-baseline.md); [09 targets](../09-measurement-kpis/targets-and-thresholds.md) |
| Cost | persona entitlement plan, cost owners named | Organization | Other | [03 entitlements](../03-licensing-and-cost/entitlements-and-license-planning.md) |
| Governance | bodies, charter, and risk tiers approved | Organization | Control criterion | [04 monitoring](../04-governance-operating-model/monitoring-and-improvement.md) |
| Security | baseline controls in place, Conditional Access tested in report-only, agent access test recorded | Organization | Control criterion | [05 baseline](../05-security-compliance-responsible-ai/control-baseline.md); [capabilities](./capabilities-and-controls.md) |
| Extensibility | extension types and maker personas agreed | Organization | Other | [06 enablement](../06-extensibility/maker-enablement.md) |
| Adoption | adoption strategy and wave plan approved | Organization | Other | [07 measuring](../07-adoption-change/measuring-adoption.md) |
| Integration | network and identity runbooks verified; integration inventory started | Organization | Other | [08 overview](../08-integration-workflows/index.md) |
| Measurement | baselines recorded (VAL-L); minimum KPI set and stage thresholds set | Organization | Other | [09 value](../09-measurement-kpis/value-measurement.md); [09 targets](../09-measurement-kpis/targets-and-thresholds.md) |

### Stage criteria: Controlled pilot

Objectives: validate scenarios with named groups: built-in capabilities, skills-only plugins, agents, Cowork, prebuilt connectors, and custom integrations for named pilot groups (changed from "built-in capabilities and skills-only plugins first", [DR-105](../12-appendix/decision-log.md)). KPIs: [ADO-L](../09-measurement-kpis/kpi-catalog.md), [ADO-O](../09-measurement-kpis/kpi-catalog.md), [QUA-O](../09-measurement-kpis/kpi-catalog.md), [SEC-O](../09-measurement-kpis/kpi-catalog.md), [COS-O](../09-measurement-kpis/kpi-catalog.md), [VAL-O](../09-measurement-kpis/kpi-catalog.md). Entry criteria: Foundation exit criteria met.

| Dimension | Exit criterion (evidence clause) | Level | Class | Producing page |
|---|---|---|---|---|
| Mandatory controls | Section 05 baseline controls for this stage in place, for the risk tiers in use; Conditional Access (MFA, compliant device) for pilot group and labeling baseline (both evidenced by the security clause); DLP; audit review; ring-scoped rollout; human approval of actions; weekly review; support channel; baseline test sets | Business unit (tenant-wide controls: organization's evidence) | Mandatory control | [05 baseline](../05-security-compliance-responsible-ai/control-baseline.md); [capabilities](./capabilities-and-controls.md) |
| Cross-cutting | Outcome targets met (VAL-O); no unresolved critical findings (SEC-O); cost forecast validated (COS-O); owners accept risk | Business unit | Control criterion (VAL-O and COS-O parts: other) | [09 targets](../09-measurement-kpis/targets-and-thresholds.md); [05 overview](../05-security-compliance-responsible-ai/index.md); [03 forecasting](../03-licensing-and-cost/credit-budgeting-and-forecasting.md) |
| Cost | pilot spending policy with alerts, forecast; pay-as-you-go billing policy with budget and alerts where pilot groups use metered agents | Business unit | Other | [03 spending](../03-licensing-and-cost/spending-policy-patterns.md) |
| Governance | approvals within target times, pilot oversharing remediated, including the sources of pilot connectors | Business unit | Control criterion | [04 monitoring](../04-governance-operating-model/monitoring-and-improvement.md) |
| Security | Conditional Access enforced for the pilot group, pilot wave closed, labeling baseline on | Business unit | Control criterion | [05 baseline](../05-security-compliance-responsible-ai/control-baseline.md); [05 oversharing](../05-security-compliance-responsible-ai/oversharing-remediation.md) |
| Extensibility | catalog live, pilot extensions recorded with tier | Business unit (catalog part: organization's evidence) | Other | [06 enablement](../06-extensibility/maker-enablement.md) |
| Adoption | pilot wave closed, an active champion in every pilot team | Business unit | Other | [07 measuring](../07-adoption-change/measuring-adoption.md) |
| Integration | pilot integrations recorded with owner, tier, and reference design | Business unit | Other | [08 overview](../08-integration-workflows/index.md) |
| Measurement | pilot value study closed with labeled results; KPI extract complete for the named KPIs | Business unit | Other | [09 value](../09-measurement-kpis/value-measurement.md); [09 reviews](../09-measurement-kpis/reviews-and-actions.md) |

### Stage criteria: Production

Objectives: promote repeatable scenarios to supported service. KPIs: [REL-L](../09-measurement-kpis/kpi-catalog.md), [REL-O](../09-measurement-kpis/kpi-catalog.md), [QUA-L](../09-measurement-kpis/kpi-catalog.md), [QUA-O](../09-measurement-kpis/kpi-catalog.md), [SEC-O](../09-measurement-kpis/kpi-catalog.md), [COS-O](../09-measurement-kpis/kpi-catalog.md). Entry criteria: Controlled pilot exit criteria met.

| Dimension | Exit criterion (evidence clause) | Level | Class | Producing page |
|---|---|---|---|---|
| Mandatory controls | Section 05 baseline controls for this stage in place, for the risk tiers in use; dev, test, and production separation, release approval, and regression, adversarial, and security testing (evidenced by the extensibility clause; not applicable without Medium- or High-tier items); service levels (evidenced by the integration clause); Conditional Access for all users (evidenced by the security clause); incident runbooks (evidenced by the cross-cutting clause) | Organization | Mandatory control | [05 baseline](../05-security-compliance-responsible-ai/control-baseline.md); [06 pipeline](../06-extensibility/release-pipeline.md) |
| Cross-cutting | Two stable release cycles (REL-L, REL-O); tested rollback; operational acceptance; audit evidence complete (SEC-O) | Organization | Control criterion | [06 pipeline](../06-extensibility/release-pipeline.md); [08 operations](../08-integration-workflows/integration-operations.md); [05 compliance](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| Cost | monthly showback, license reclamation active | Organization | Other | [03 optimization](../03-licensing-and-cost/optimization-and-unit-economics.md) |
| Governance | registry owners complete, exceptions within expiry | Organization | Control criterion | [04 monitoring](../04-governance-operating-model/monitoring-and-improvement.md) |
| Security | Conditional Access enforced for all users, incident containment tested, audit retention verified | Organization | Control criterion | [05 incidents](../05-security-compliance-responsible-ai/incident-response.md); [05 compliance](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| Extensibility | pipeline live for Medium and High, threat model applied | Organization | Control criterion | [06 enablement](../06-extensibility/maker-enablement.md) |
| Adoption | light track open, pilot and one further wave closed, support targets met, an active champion in every team of each live wave | Business unit | Other | [07 measuring](../07-adoption-change/measuring-adoption.md) |
| Integration | tier service levels monitored, recovery tested, inventory complete | Organization | Control criterion | [08 overview](../08-integration-workflows/index.md) |
| Measurement | consolidated measurement data store running, with snapshots of short-history sources | Organization | Other | [09 foundation](../09-measurement-kpis/measurement-data-foundation.md) |

North Star default, adjustable: when the extension and integration inventory holds no Medium- or High-tier item, "two stable release cycles", "pipeline live for Medium and High", and the pipeline-dependent mandatory controls are not applicable, confirmed by the AI council in the gate decision; they apply again from the first Medium- or High-tier release.

### Stage criteria: Scale

Objectives: federate delivery across business units with reusable components. KPIs: [REU-L](../09-measurement-kpis/kpi-catalog.md), [REU-O](../09-measurement-kpis/kpi-catalog.md), [GOV-L](../09-measurement-kpis/kpi-catalog.md), [GOV-O](../09-measurement-kpis/kpi-catalog.md), [ADO-L](../09-measurement-kpis/kpi-catalog.md), [COS-O](../09-measurement-kpis/kpi-catalog.md). Entry criteria: Production exit criteria met.

| Dimension | Exit criterion (evidence clause) | Level | Class | Producing page |
|---|---|---|---|---|
| Mandatory controls | Section 05 baseline controls for this stage in place, for the risk tiers in use; risk tiers; catalog; inventory reconciled with deployed assets (evidenced by the cross-cutting clause); quarterly owner, access, and value review; showback | Organization | Mandatory control | [05 baseline](../05-security-compliance-responsible-ai/control-baseline.md); [04 monitoring](../04-governance-operating-model/monitoring-and-improvement.md) |
| Cross-cutting | Several business units deliver without weakening controls; GOV-O within threshold; inventory reconciles; cost and value reviewed (VAL-O, COS-O) | Organization | Control criterion (cost and value review: other) | [04 monitoring](../04-governance-operating-model/monitoring-and-improvement.md); [09 value](../09-measurement-kpis/value-measurement.md) |
| Cost | unit cost per successful task, optimization review held | Business unit | Other | [03 optimization](../03-licensing-and-cost/optimization-and-unit-economics.md) |
| Governance | business-unit governance leads active, recertification on schedule | Business unit | Control criterion | [04 monitoring](../04-governance-operating-model/monitoring-and-improvement.md) |
| Security | regulated-unit pattern applied | Business unit | Control criterion | [05 baseline](../05-security-compliance-responsible-ai/control-baseline.md) |
| Extensibility | shared templates reused, retirement tested, Agent Builder sharing widened | Organization | Other | [06 enablement](../06-extensibility/maker-enablement.md) |
| Adoption | organization-wide launch done, re-enablement running, champion ratio met across the wave program | Business unit | Other | [07 measuring](../07-adoption-change/measuring-adoption.md) |
| Integration | shared hosting platform and reference designs reused across units | Organization | Other | [08 overview](../08-integration-workflows/index.md) |
| Measurement | reporting views live for the six audiences | Organization | Other | [09 reporting](../09-measurement-kpis/reporting-views.md) |

### Stage criteria: Agentic enterprise

Objectives: delegate bounded multi-step work across systems with defined autonomy limits. KPIs: [VAL-O](../09-measurement-kpis/kpi-catalog.md), [SEC-O](../09-measurement-kpis/kpi-catalog.md), [REL-O](../09-measurement-kpis/kpi-catalog.md), [GOV-O](../09-measurement-kpis/kpi-catalog.md), [QUA-O](../09-measurement-kpis/kpi-catalog.md). Entry criteria: Scale exit criteria met. No stage follows; target confirmed and the yearly check: [Sustain and revert](./sustain-and-revert.md).

| Dimension | Exit criterion (evidence clause) | Level | Class | Producing page |
|---|---|---|---|---|
| Mandatory controls | Section 05 baseline controls for this stage in place, for the risk tiers in use; continuous evaluation; runtime risk monitoring, realized through Microsoft Agent 365 risk signals, which need Microsoft 365 E7 or Agent 365 [S-082]; tested way to block an agent or remove Cowork access (evidenced by the cross-cutting clause); model-change regression; executive risk review | Organization | Mandatory control | [05 baseline](../05-security-compliance-responsible-ai/control-baseline.md); [capabilities](./capabilities-and-controls.md); [11 quality evaluation](../11-continuous-evaluation/quality-evaluation.md) |
| Cross-cutting | Agentic processes improve outcomes within approved risk and cost limits and stay reversible and accountable; reviewed annually | Organization | Control criterion (VAL-O and COS-O parts: other) | [09 value](../09-measurement-kpis/value-measurement.md); [04 monitoring](../04-governance-operating-model/monitoring-and-improvement.md) |
| Cost | total cost per extension reviewed | Organization | Other | [03 optimization](../03-licensing-and-cost/optimization-and-unit-economics.md) |
| Governance | High-tier agents recertified quarterly | Organization | Control criterion | [04 monitoring](../04-governance-operating-model/monitoring-and-improvement.md) |
| Security | High-tier impact assessments current | Organization | Control criterion | [05 responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md) |
| Extensibility | High tier red-teamed at recertification | Organization | Control criterion | [06 enablement](../06-extensibility/maker-enablement.md) |
| Adoption | Cowork module, Frontier subset, and Scale champion coverage sustained | Business unit | Other | [07 measuring](../07-adoption-change/measuring-adoption.md) |
| Integration | High-tier workflow designs current; containment playbooks tested | Organization | Control criterion | [08 overview](../08-integration-workflows/index.md) |
| Measurement | agentic scenarios measured in value studies and reviewed annually | Organization | Other | [09 value](../09-measurement-kpis/value-measurement.md) |

### Stage criteria: testable definitions

North Star default, adjustable.

| Criterion | Stage | Met when |
|---|---|---|
| Several business units deliver without weakening controls | Scale | At least three business units, or all in-scope units if fewer, each with a named business-unit governance lead, deliver their own scenarios or extensions, with no control KPI in act and no open High-tier exception |
| Two stable release cycles | Production | Two consecutive scheduled releases through the section 06 [release pipeline](../06-extensibility/release-pipeline.md) (monthly by default), each with REL-L and REL-O on track under the section 09 thresholds, no unplanned rollback, and no critical incident caused by the release |
| Operational acceptance | Production | Operations and support sign a handover of incident runbooks (section 05), monitoring and tier service levels (06, 08), the support model and service desk path (07), and a tested rollback, co-signed by the business owner; met when every item is evidenced and both have signed |
| Agentic processes within limits | Agentic enterprise | VAL-O on track for the agentic scenarios, COS-O within budget, block and access removal tested within the last 12 months, and every High-tier agent recertified |
| Continuous evaluation | Agentic enterprise | Every approved Medium- and High-tier item has a current test pack, its scheduled runs in the last quarter were on time, no security failure is open, and the section 11 process targets were met on the figures for the last full quarter ([Quality evaluation](../11-continuous-evaluation/quality-evaluation.md), [Process and currency](../11-continuous-evaluation/process-and-currency.md)) |
| Model-change regression | Agentic enterprise | Every Microsoft model or provider change in the last 12 months that affected deployed agents had its re-tests finished before it reached users, or within 10 business days of detection |

### Stage criteria: champion coverage

North Star default, adjustable, carried by the adoption clauses:

- Controlled pilot and Production: every team in a live wave has at least one active champion.
- Scale: the [section 07 ratio](../07-adoption-change/champions-and-community.md) is met across all teams in the wave program.
- Agentic enterprise: Scale coverage is sustained, with the section 07 Frontier subset.

Threshold row "ADO-L Champion coverage per team": [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md).

### Stage criteria: levels, changes, and labels

North Star defaults, adjustable:

- **Criterion levels**: each exit criterion is tagged organization or business unit. A business-unit assessment counts organization criteria as met while the organization's own assessment shows them met, with its evidence linked; an organization criterion that stops being met counts as not met for all units.
- **Criteria change control**: changes need AI council approval and a [decision log](../12-appendix/decision-log.md) entry and apply from the next gate. Where the stage is already passed, a new mandatory control is met within one quarter, checked at the next assessment, or the gap is a risk trigger for a targeted re-check ([Sustain and revert](./sustain-and-revert.md)); new non-control criteria are met by the next gate. A change to a section 05 baseline control's stage or minimum tier is a stage criteria change.
- **Clause labels**: how-to-produce tables in sections 04, 06, 07, and 08 may quote clause text word for word (first-letter case aside) as a label linked here; a clause change updates those labels in the same change. No page outside section 10 adds or changes a gate criterion.

Edge case: a criterion that depends on a preview or Frontier feature, or on a feature Microsoft withdraws, uses a generally available alternative or is waived through a section 04 exception with an expiry ([Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)); the change follows criteria change control.

## Recommendations

1. Assess and decide gates against these tables only, and change them only through criteria change control.
2. Map each evidence pack item to its clause; one item covers a mandatory control evidenced by a clause.
3. Record not-applicable criteria with inventory proof for the AI council to confirm.
4. Update the quoted clause labels in sections 04, 06, 07, and 08 with the clause.

## Diagrams

### D-10-03 – Stage criteria anatomy

**Tier**: generic

```mermaid
flowchart LR
  S["Maturity stage: Foundation, Controlled pilot, Production, Scale, Agentic enterprise"] --> O["Objectives"]
  S --> K["KPIs (section 09 ids)"]
  S --> N["Entry criteria (previous stage's exit criteria)"]
  S --> X["Exit criteria"]
  X --> M["Mandatory controls row"]
  X --> C["Cross-cutting row"]
  X --> D["Evidence clause per dimension (seven dimensions)"]
  M --> L{"Level: organization or business unit"}
  C --> L
  D --> L
  L --> T{"Class: mandatory control, control criterion, or other"}
  T --> P["Producing page (sections 03 to 09)"]
  P --> A["Assessment status: met, not met, or not applicable"]
```

**Legend**: Rectangles are parts of a stage and of a stage criterion; diamonds are the tags every criterion carries; arrows read "has" or "leads to".

**Caption**: Supports reading a stage table: which criteria a gate checks, which tags decide how a criterion is evidenced and whether it can become a gate condition, and where its evidence is produced.

**Description**: Each maturity stage, from Foundation through Controlled pilot, Production, and Scale to Agentic enterprise, has objectives, KPIs from section 09, entry criteria (the previous stage's exit criteria), and exit criteria. The exit criteria are a mandatory controls row, a cross-cutting row, and one evidence clause for each of seven dimensions. Every criterion is tagged with a level (organization or business unit) and a class (mandatory control, control criterion, or other), links the producing page in sections 03 to 09, and gets an assessment status of met, not met, or not applicable.

**Sources**: North Star design (DR-104); no product facts.

### D-10-04 – Evidence clause production

**Tier**: product-specific

![Diagram of evidence clause production: cost management and spending policies in the Microsoft 365 admin center, AI council records and the Microsoft Agent 365 registry, Microsoft Entra ID Conditional Access with Microsoft Purview audit and Data Security Posture Management (DSPM), catalog and release pipeline records, wave-close summaries and champion records, integration records with Azure Monitor, and the KPI scorecard or store feed the section 10 stage criteria, which the stage gate checks for the stage it closes; usage reports feed the KPI scorecard, and agent settings feed the agent access test.](./diagrams/stage-criteria.drawio.svg)

**Steps**:

1. Cost evidence comes from cost management and spending policies (section 03).
2. Governance evidence comes from AI council records and the Agent 365 registry (section 04).
3. Security evidence comes from Microsoft Entra and Microsoft Purview (section 05).
4. Extensibility evidence comes from the catalog and the release pipeline (section 06).
5. Adoption evidence comes from wave-close summaries and champion records (section 07).
6. Integration evidence comes from integration records and Azure Monitor (section 08).
7. Measurement evidence comes from the KPI scorecard or store (section 09).
8. Each clause links its producing page, and the gate checks the clauses of the stage it closes.

**Legend**: Boundary boxes show the Microsoft services, the organization's Azure subscription, program records, and section 10; numbered markers match the Steps list, and steps 2 and 6 have two sources each; the dashed arrow is the agent access test, and the other unnumbered arrow is a KPI input. Official Microsoft Agent 365 icon from the Power Platform set [S-073], Microsoft Entra ID icon [S-003], and Azure Monitor icon [S-005]. Generic Microsoft 365 glyphs [S-002]: People Team for AI council records, Arrow Sync for catalog and release pipeline records, Calendar Month for wave-close summaries, Document Bullet List for integration records, Data Bar Vertical for the KPI scorecard or store (the tool is the organization's choice), Clipboard Task List for the stage criteria, and Checkmark Circle for the stage gate. The Microsoft 365 admin center and Microsoft Purview have no official icon: the admin center is a labeled boundary box with labeled neutral shapes, and Purview audit and DSPM are labeled neutral shapes.

**Caption**: Shows where the evidence for each dimension's clause comes from, so workstream owners know which Microsoft service or program record to produce before a gate.

**Description**: Sources sit above and below the section 10 box. Below it, in the Microsoft 365 admin center, cost management and spending policies give the cost evidence (step 1), agent settings give the agent access test for the Foundation security clause (dashed), and usage reports feed the KPI scorecard. In program records, AI council records give governance evidence together with the Microsoft Agent 365 registry with owners above (step 2); catalog and release pipeline records give extensibility evidence (step 4); wave-close summaries and champion records give adoption evidence (step 5); integration records give integration evidence together with Azure Monitor in the organization's Azure subscription above (step 6); and the KPI scorecard or store gives measurement evidence (step 7). Above, Microsoft Entra ID Conditional Access, Microsoft Purview audit, and Data Security Posture Management (DSPM) give the security evidence (step 3). All evidence reaches the stage criteria, where each clause links its producing page, and the stage gate checks the clauses of the stage it closes (step 8).

**Sources**: [S-002], [S-003], [S-005], [S-073], [S-063], [S-087], [S-142], [S-082], [S-490], [S-103], [S-112], [S-480]

## Security, governance, and measurement implications

- Mandatory controls and control criteria never become gate conditions ([Gate reviews](./gate-reviews.md)); [Capabilities and controls](./capabilities-and-controls.md) maps each control to Microsoft settings.
- Evidence packs hold group-level data only ([Evidence packs](./evidence-packs.md)).

## Known limitations and status

- Microsoft-defined stage gates for Microsoft 365 Copilot rollouts: not documented by Microsoft (verified 2026-11-24); Microsoft's maturity model is compared on the [overview](./index.md) [S-484].
- Agent 365 risk signals need Microsoft 365 E7 or Agent 365; counts can lag the security portals by up to an hour, and the updated risk view is rolling out gradually (verified 2026-11-24) [S-082]. Agent 365 is generally available for the commercial segment, per user [S-024]; licenses: [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md).
- Evidence source licenses: [Evidence packs](./evidence-packs.md); for example, Conditional Access needs Microsoft Entra ID P1 [S-465].
- Government and sovereign clouds are not assessed.

## Deferred detail

- Deferred: Organization-specific numeric targets per criterion (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Roadmap and maturity overview](./index.md)
- [Maturity assessment](./maturity-assessment.md)
- [Gate reviews](./gate-reviews.md)
- [Evidence packs](./evidence-packs.md)
- [Capabilities and controls](./capabilities-and-controls.md)
- [Sustain and revert](./sustain-and-revert.md)
- [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md)
- [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-112] Learn about Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about
- [S-142] Microsoft Copilot reports for IT admins: https://learn.microsoft.com/en-us/copilot/manage/copilot-admin-reports
- [S-465] Conditional Access insights and reporting workbook: https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-conditional-access-insights-reporting
- [S-480] Metrics in Azure Monitor: https://learn.microsoft.com/en-us/azure/azure-monitor/metrics/data-platform-metrics
- [S-484] Introduction to the Agentic AI adoption maturity model: https://learn.microsoft.com/en-us/agents/adoption-maturity-model/
- [S-490] Conditional Access report-only mode and policy insights: https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-report-only
