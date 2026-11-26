---
title: Evidence packs
section: 10-roadmap-maturity
status: foundation
audience: [program lead, AI council, security and compliance reviewer, platform owner, cost owner]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: Four gate templates, the KPI extract layout, and the platform evidence table must stay together so one pack can be assembled from one page.
---

# Evidence packs

## Summary

This page is the single home of the evidence pack template: fixed items, one template per gate from the Foundation gate (from Foundation to Controlled pilot) to the Scale gate (from Scale to Agentic enterprise), placement and target confirmed variants, the KPI extract layout, evidence age, and privacy and retention. It maps the Microsoft Agent 365, Microsoft Purview, and Microsoft Entra reports that evidence each gate. Criteria: [Stage criteria](./stage-criteria.md); gate process: [Gate reviews](./gate-reviews.md).

## Purpose and audience

The program lead, or the business-unit governance lead for a unit, assembles the pack; producers find their items; the AI council reads the pack at the gate. The evidence pack store is the organization's choice. Copilot Studio is out of scope.

## Key considerations

### Evidence packs: fixed items

North Star default, adjustable: the pack template per gate, made of these fixed items plus the gate tables below. The Foundation gate has no earlier-stage item; a control marked "evidenced by" a clause in [Stage criteria](./stage-criteria.md) gets no separate item; a business-unit pack links the organization's evidence for organization criteria. In an assembled pack, each item also records its date and its status (met, not met, or not applicable).

| Item | Content | Producer | Producing page | Acceptance rule | Evidence type (age) |
|---|---|---|---|---|---|
| KPI extract | One row per named KPI ([layout](#evidence-packs-kpi-extract-layout)) | Program lead | [Reviews and actions](../09-measurement-kpis/reviews-and-actions.md) | Section 09 status and gate hold rules applied | Reading (latest, 90 days) |
| Test and rollback results | Tests of controls and releases the stage added | Platform owner | [Testing and operations](../06-extensibility/testing-and-operations.md) | Dated pass or fail; fails have actions | Check (90 days) |
| Audit sample | Microsoft Purview search criteria, date, record count, result | Security and compliance reviewer | [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) | Expected Copilot and Cowork activities recorded | Check (90 days) |
| Cost report | Cost against forecast, by group | Cost owner | [Showback](../03-licensing-and-cost/usage-tracking-and-showback.md) | Variance explained | Reading (90 days) |
| Risk acceptance | Business owners' section 04 acceptances; residual risk rating; executive sponsor acceptance | Business owner; security and compliance reviewer; executive sponsor | [Gate reviews](./gate-reviews.md) | Every in-scope scenario covered | Approval (until changed) |
| Mandatory controls of earlier stages | Control KPI status, or a dated confirmation where no control KPI exists | Platform owner and security and compliance reviewer | [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md) | On track, watch, or confirmed; a control KPI in act or without data holds the gate (section 09) | Reading or confirmation (90 days) |
| Mandatory controls without a clause | One item per closing-stage mandatory control not evidenced by a clause | Control owner | [Stage criteria](./stage-criteria.md) | Configuration or record shows it in place | Check (90 days) |
| Owner-supplied evidence | Producer's record where Microsoft offers no report, for example Cowork coverage gaps | Producer of the clause | [KPI catalog](../09-measurement-kpis/kpi-catalog.md) | Record and acceptance rule named before the stage | Reading (90 days) |

### Evidence packs: Foundation gate

The Foundation gate checks the Foundation exit criteria and mandatory controls ([gate scope](./gate-reviews.md)); tests cover the audit and cost controls. One row per evidence clause:

| Item | Content | Producer | Producing page | Acceptance rule | Evidence type (age) |
|---|---|---|---|---|---|
| Cross-cutting | Architecture, policy, and pilot scope risk approvals | Program lead | [Risk tiers](../04-governance-operating-model/risk-tiers.md) | AI council approval recorded | Approval (until changed) |
| Cost | Persona entitlement plan with cost owners | Cost owner | [Entitlements](../03-licensing-and-cost/entitlements-and-license-planning.md) | Plan approved | Approval (until changed) |
| Governance | Minutes approving bodies, charter, risk tiers | Program lead | [Monitoring](../04-governance-operating-model/monitoring-and-improvement.md) | Each approval minuted | Approval (until changed) |
| Security | Baseline status; report-only results; agent access test | Security and compliance reviewer | [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md), [Capabilities](./capabilities-and-controls.md) | Neither test account opens or creates agents | Check (90 days) |
| Extensibility | Decision path and persona table | Platform owner | [Maker enablement](../06-extensibility/maker-enablement.md) | Approval recorded | Approval (until changed) |
| Adoption | Adoption strategy and wave plan | Program lead | [Measuring adoption](../07-adoption-change/measuring-adoption.md) | Approved under section 04 | Approval (until changed) |
| Integration | Runbook checklists; first inventory records | Platform owner | [Integration overview](../08-integration-workflows/index.md) | Checklists complete | Check (90 days) |
| Measurement | Baselines (VAL-L); KPI set and thresholds | Program lead | [Value measurement](../09-measurement-kpis/value-measurement.md) | Baseline per scenario; thresholds approved | Reading (90 days) |

### Evidence packs: Controlled pilot gate

The Controlled pilot gate (from Controlled pilot to Production) adds the Foundation mandatory controls; tests cover Conditional Access, DLP, and pilot extension rollback.

| Item | Content | Producer | Producing page | Acceptance rule | Evidence type (age) |
|---|---|---|---|---|---|
| Cross-cutting | Open critical findings; the rest is in the KPI extract and risk acceptance | Security and compliance reviewer | [Incident response](../05-security-compliance-responsible-ai/incident-response.md) | No critical finding open | Reading (90 days) |
| Cost | Pilot spending policy with alerts; forecast; pay-as-you-go billing policy where used | Cost owner | [Spending policies](../03-licensing-and-cost/spending-policy-patterns.md) | Scoped to pilot groups; alerts tested | Policy (until changed) |
| Governance | Approval times; oversharing remediation for pilot sites and connector sources | Platform owner | [Monitoring](../04-governance-operating-model/monitoring-and-improvement.md) | Within targets; remediation closed | Check (90 days) |
| Security | Conditional Access results for the pilot group; label policy status | Security and compliance reviewer | [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md) | Enforced for every pilot member | Check (90 days) |
| Extensibility | Record per pilot extension with tier; organization's catalog evidence | Platform owner | [Maker enablement](../06-extensibility/maker-enablement.md) | Every pilot extension recorded | Check (90 days) |
| Adoption | Wave-close summary; champion roster per team | Program lead | [Measuring adoption](../07-adoption-change/measuring-adoption.md) | Active champion in every pilot team | Check (90 days) |
| Integration | Record per pilot integration with owner, tier, reference design | Business owner | [Integration overview](../08-integration-workflows/index.md) | Every pilot integration approved | Approval (until changed) |
| Measurement | Pilot value study; KPI extract completeness | Program lead | [Value measurement](../09-measurement-kpis/value-measurement.md) | Labeled results; no named KPI missing | Check (90 days) |

### Evidence packs: Production gate

The Production gate (from Production to Scale) adds the Controlled pilot mandatory controls and two items. The release criteria and pipeline-dependent mandatory controls are not applicable, with the inventory as proof, without Medium- or High-tier items ([Stage criteria](./stage-criteria.md)).

| Item | Content | Producer | Producing page | Acceptance rule | Evidence type (age) |
|---|---|---|---|---|---|
| Operational acceptance handover | Runbooks, monitoring and tier service levels, support model and service desk path, tested rollback | Operations and support; business owner co-signs | [Stage criteria](./stage-criteria.md) | Every item evidenced; both signatures present | Approval (until changed) |
| Audit retention verified | Audit retention policy and its scope | Security and compliance reviewer | [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) | A Purview audit retention policy covers Copilot and Cowork records for the period section 05 requires; Audit (Premium) keeps them 180 days by default [S-454] | Policy (until changed) |
| Cross-cutting | Records of two consecutive scheduled releases | Platform owner | [Release pipeline](../06-extensibility/release-pipeline.md) | Both stable as defined | Reading (90 days) |
| Cost | Showback exports; reclamation counts | Cost owner | [Optimization](../03-licensing-and-cost/optimization-and-unit-economics.md) | Latest showback issued | Reading (90 days) |
| Governance | Registry snapshot; exception register | Platform owner | [Monitoring](../04-governance-operating-model/monitoring-and-improvement.md) | Every production agent owned; no overdue exception | Reading (90 days) |
| Security | Conditional Access results for all users; containment test | Security and compliance reviewer | [Incident response](../05-security-compliance-responsible-ai/incident-response.md) | Containment within the section 05 target | Check (90 days) |
| Extensibility | Pipeline run and threat model review per Medium and High release | Platform owner | [Maker enablement](../06-extensibility/maker-enablement.md) | One per such release | Check (90 days) |
| Adoption | Light track; two wave-close summaries; support report; champion roster | Program lead | [Measuring adoption](../07-adoption-change/measuring-adoption.md) | Active champion in every team of each live wave | Check (90 days) |
| Integration | Service level readings; recovery test; inventory | Operations and support | [Integration overview](../08-integration-workflows/index.md) | Recovery passed; inventory complete | Reading (90 days) |
| Measurement | Store load log with snapshots | Program lead | [Data foundation](../09-measurement-kpis/measurement-data-foundation.md) | Loads on schedule | Check (90 days) |

### Evidence packs: Scale gate

The Scale gate adds the Production mandatory controls; tests cover a retirement.

| Item | Content | Producer | Producing page | Acceptance rule | Evidence type (age) |
|---|---|---|---|---|---|
| Cross-cutting | Per-unit list (governance lead, own scenarios, control KPI status, High-tier exceptions); inventory reconciliation | Program lead | [Monitoring](../04-governance-operating-model/monitoring-and-improvement.md) | Meets the "several business units" definition | Reading (90 days) |
| Cost | Unit cost per successful task; optimization review | Cost owner | [Unit economics](../03-licensing-and-cost/optimization-and-unit-economics.md) | Review held | Check (90 days) |
| Governance | Business-unit governance minutes; recertification records | Program lead | [Monitoring](../04-governance-operating-model/monitoring-and-improvement.md) | No recertification overdue | Check (90 days) |
| Security | Regulated-unit configuration | Security and compliance reviewer | [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md) | Pattern applied per regulated unit | Check (90 days) |
| Extensibility | Reuse counts (REU-O); retirement record; sharing setting | Platform owner | [Maker enablement](../06-extensibility/maker-enablement.md) | One retirement completed with notice | Check (90 days) |
| Adoption | Launch summary; re-enablement record; champion roster | Program lead | [Measuring adoption](../07-adoption-change/measuring-adoption.md) | Champion ratio met across the wave program | Check (90 days) |
| Integration | Onboarding records; reused reference designs | Platform owner | [Integration overview](../08-integration-workflows/index.md) | Reuse recorded per onboarded unit | Check (90 days) |
| Measurement | Reporting view refresh records | Program lead | [Reporting views](../09-measurement-kpis/reporting-views.md) | Six views live | Check (90 days) |

### Evidence packs: placement and target confirmed variants

- **Placement**: the fixed items once, every gate table, and the Agentic enterprise exit criteria, each item marked under the [placement rule](./maturity-assessment.md); later-stage items already met are kept for reuse within the evidence age.
- **Target confirmed**: the target stage's gate table plus the mandatory controls of all stages; for Agentic enterprise, one item per exit criterion in [Stage criteria](./stage-criteria.md) ([target reached](./sustain-and-revert.md)).

### Evidence packs: KPI extract layout

One row per KPI the stage names ([Stage criteria](./stage-criteria.md)), grouped by dimension, control KPIs (SEC, REL, GOV) first; columns are the section 09 [KPI extract](../09-measurement-kpis/reviews-and-actions.md) fields as defined there. Illustrative example:

| Dimension | Measure | Stage threshold | Stage-entry baseline | Last two readings | Status | Source | Owner note | Corrective action |
|---|---|---|---|---|---|---|---|---|
| SEC | `<SEC-O measure>` | `<value, tier>` | `<value, date>` | `<value, date>`; `<value, date>` | `<status>` | `<source (status)>` | `<note>` | `<page, review>` |

### Evidence packs: evidence age

North Star default, adjustable:

- Readings, test results, audit samples, and review results are dated within 90 days before the gate review.
- Approvals, charters, and policies stay valid until they are changed or expire.
- The KPI extract uses the latest readings under the section 09 [status rule](../09-measurement-kpis/targets-and-thresholds.md).
- An item outside its age counts as missing, so its criterion is not met ([assessment method](./maturity-assessment.md)).

### Evidence packs: privacy and retention

North Star default, adjustable:

- A pack holds group-level data only, under the section 09 [measurement privacy](../09-measurement-kpis/measurement-privacy.md) rules: counts and summaries, never per-user rows.
- The audit sample is recorded as the Microsoft Purview search criteria, date, record count, and result; per-user records stay in Purview under section 05 controls.
- Packs and gate decisions are kept 3 years, like the section 09 aggregated KPI history.
- Examples use placeholders.

### Evidence packs: platform evidence

Each row evidences a gate without restating configuration and keeps only counts and summaries in the pack. Plans and prices: [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md). Statuses verified 2026-11-24.

| Platform | Evidence for the gate | Gates | License (03) | Status (date) |
|---|---|---|---|---|
| Microsoft Agent 365 | Registry export (owner, publisher, status, channel); ownerless and blocked counts [S-082] | Controlled pilot, Production, Scale | Registry and governance actions core (Microsoft cloud subscription); Graph API and risk signals need Agent 365 or Microsoft 365 E7 [S-081], [S-082] | GA, commercial, per user [S-024] |
| Microsoft Purview audit | Criteria (range up to 180 days, operations such as `CopilotInteraction`, record types), date, "Total results", result [S-488], [S-103] | All | Audit (Standard) 180 days; Premium longer with a policy [S-454] | GA |
| Microsoft Purview DSPM | Data risk assessment export: sensitive item and anyone-link counts, top 100 sites; export custom results before they expire (30 days) [S-106] | Foundation, Controlled pilot | Not documented by Microsoft (verified 2026-11-24) | New DSPM GA since May 2026 [S-491], [S-112] |
| SharePoint Advanced Management | Permission state counts; site access review completion; per-user reports stay out [S-092] | Controlled pilot | Included with a Microsoft Copilot license [S-092] | No preview label |
| Microsoft Purview DLP | Policy for the "Microsoft Copilot, Copilot Chat, and Copilot Cowork" location, simulation then on; alert counts [S-101] | Controlled pilot | Labeled files: E5-level; prompts: all Copilot Chat users [S-101] | Files GA; prompts preview, rolling out (verified 2026-11-24) |
| Microsoft Entra Conditional Access | Report-only, then enforced results (pilot group, all users) as sign-in counts [S-490] | Foundation, Controlled pilot, Production | Microsoft Entra ID P1; workbook needs Log Analytics [S-465] | GA; policy impact view preview (verified 2026-11-24) |
| Microsoft Entra access reviews | Completion counts from the history report (per-user CSV, 30 days) [S-489] | Scale | Microsoft Entra ID Governance or Microsoft Entra Suite; some capabilities P2 [S-202] | GA |
| Microsoft Entra Agent ID | Sponsors for High-tier agent identities [S-116] | Production, Scale | Agent 365 for Entra security features on agents [S-116] | GA; lifecycle policies preview (verified 2026-11-24) |
| Microsoft 365 admin center | Copilot Credit consumption by user, policy, service [S-437]; agent settings for the access test [S-087] | All; Foundation | [Credit budgeting](../03-licensing-and-cost/credit-budgeting-and-forecasting.md) | GA |

## Recommendations

1. Name each item's producer, and an owner-supplied record for every report gap, before the stage starts.
2. Build each pack from the table of the gate the stage closes.
3. Export short-lived results, such as DSPM custom assessments, within the evidence age.
4. Record the audit sample as search metadata, never as per-user records.
5. Keep packs and gate decisions 3 years.

## Diagrams

### D-10-09 – Evidence pack anatomy

**Tier**: generic

```mermaid
flowchart LR
  F["Fixed items"] --> A{"Within evidence age?"}
  C["One item per evidence clause"] --> A
  M["Mandatory controls without a clause"] --> A
  E["Mandatory controls of earlier stages"] --> A
  O["Owner-supplied evidence"] --> A
  A -->|"no"| R["Refresh the item"]
  R --> A
  A -->|"yes"| P{"Group-level data only?"}
  P -->|"no"| S["Aggregate; per-user records stay in the source tool"]
  S --> P
  P -->|"yes"| K["Evidence pack"]
  K --> G["Gate decision"]
  G --> T["Pack and decision kept 3 years"]
```

**Legend**: Rectangles are pack items, actions, and outcomes; diamonds are checks; labeled arrows give the check result.

**Caption**: Supports deciding whether a pack is complete and fit for a gate decision.

**Description**: Five kinds of items enter a pack: the fixed items, one item per evidence clause, the mandatory controls of the closing stage that no clause evidences, the mandatory controls of earlier stages, and owner-supplied evidence where no report exists. Each item is checked against the evidence age; an item outside its age is refreshed and checked again. Items within age are checked for group-level data; per-user data is aggregated, and per-user records stay in the source tool. The complete pack goes to the gate decision, and the pack and decision are kept 3 years.

**Sources**: North Star design; no product facts.

### D-10-10 – Platform evidence flow

**Tier**: product-specific

![Diagram of platform evidence flowing into the evidence pack: in the Microsoft 365 tenant, the Microsoft Agent 365 registry export, Microsoft Purview audit search, DSPM data risk assessment, and DLP policy, SharePoint Advanced Management permission reports and site access reviews, Microsoft Entra ID sign-in logs with Conditional Access results, Microsoft Entra ID Governance access review history, and admin center cost management feed a group-level summary step, together with the KPI scorecard or store; only group-level summaries enter the evidence pack in the evidence pack store, which goes to the AI council and is kept 3 years.](./diagrams/evidence-packs.drawio.svg)

**Steps**:

1. The registry export gives agents, owners, and status.
2. An audit search gives criteria, date, and the total count for the audit sample.
3. The DSPM assessment export gives oversharing counts for the top sites.
4. Permission reports and site access reviews show remediation progress.
5. Sign-in logs show Conditional Access in report-only or enforced.
6. Access review history gives completion counts.
7. Cost management and the KPI scorecard give the cost report and the KPI extract.
8. Only group-level summaries enter the pack, which goes to the AI council and is kept 3 years.

**Legend**: Boundary boxes show the Microsoft 365 tenant, measurement, and the program; numbered markers match the Steps list, and the number 7 on two connectors marks two parts of one step; the unnumbered connector from DLP adds policy mode and alert counts; connectors join a shared line into the summary step. Official icons: Microsoft Agent 365 from the Power Platform set [S-073]; Microsoft Entra ID and Microsoft Entra ID Governance from the Microsoft Entra set [S-003]. Microsoft 365 generic glyphs [S-002]: Data Bar Vertical for the KPI scorecard or store, Lock Shield for the group-level summary, Clipboard Task List for the evidence pack, People Team for the AI council. Microsoft Purview, SharePoint Advanced Management, the Microsoft 365 admin center, and the evidence pack store (the organization's choice) have no official icon and use titled boxes and dashed neutral shapes.

**Caption**: Shows which Microsoft report produces each platform item of an evidence pack, and where per-user data stops.

**Description**: In the Microsoft 365 tenant, the Microsoft Agent 365 registry export gives agents, owners, and status. In Microsoft Purview, an audit search gives the criteria, date, and total count of the audit sample, the DSPM data risk assessment export gives oversharing counts for the top sites, and the DLP policy adds its mode and alert counts. SharePoint Advanced Management permission reports and site access reviews show remediation progress. Microsoft Entra ID sign-in logs show Conditional Access results in report-only or enforced, and Microsoft Entra ID Governance access review history gives completion counts. Admin center cost management gives the cost report, and the KPI scorecard or store gives the KPI extract. All of these pass a group-level summary step, so only counts and summaries enter the evidence pack in the evidence pack store; the pack goes to the AI council and is kept 3 years.

**Sources**: [S-002], [S-003], [S-073], [S-082], [S-488], [S-106], [S-092], [S-490], [S-489], [S-437].

## Security, governance, and measurement implications

- Investigations and per-user records stay in Microsoft Purview under [incident response](../05-security-compliance-responsible-ai/incident-response.md).
- The section 09 [gate hold rule](../09-measurement-kpis/reviews-and-actions.md) applies to the KPI extract and earlier-stage controls; release of a held gate: [Gate reviews](./gate-reviews.md).
- Agent 365 premium evidence and Entra controls for agents need Agent 365 or Microsoft 365 E7 [S-081] (section 03).

## Known limitations and status

- Not documented by Microsoft (verified 2026-11-24): a group-scoped Conditional Access enforcement report (the workbook filters by user [S-465]) and the retention of Agent 365 registry and risk data [S-082]; export both at each gate.
- Audit (Premium) "up to one year" needs a retention policy for Copilot records; the default is 180 days [S-454] (verified 2026-11-24).
- The registry export is described as both CSV and Excel [S-082] (verified 2026-11-24).
- Purview capability tables still name "DSPM for AI (classic)" although the new DSPM is GA [S-491] (verified 2026-11-24).

## Deferred detail

- Covered in [Automation catalog](../11-continuous-evaluation/automation-catalog.md).
- Deferred: Evidence pack store configuration (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Roadmap and maturity overview](./index.md)
- [Stage criteria](./stage-criteria.md)
- [Gate reviews](./gate-reviews.md)
- [Maturity assessment](./maturity-assessment.md)
- [Sustain and revert](./sustain-and-revert.md)
- [Reviews and actions](../09-measurement-kpis/reviews-and-actions.md)
- [Measurement privacy](../09-measurement-kpis/measurement-privacy.md)
- [Security control baseline](../05-security-compliance-responsible-ai/control-baseline.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-092] SharePoint Advanced Management features in Microsoft Copilot licenses: https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-112] Learn about Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about
- [S-116] What is Microsoft Entra Agent ID?: https://learn.microsoft.com/en-us/entra/agent-id/what-is-microsoft-entra-agent-id
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-437] View Copilot Credit consumption in the Microsoft 365 admin center and on your Azure bill: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-compare-dashboard-views
- [S-454] Manage audit log retention policies: https://learn.microsoft.com/en-us/purview/audit-log-retention-policies
- [S-465] Conditional Access insights and reporting workbook: https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-conditional-access-insights-reporting
- [S-488] Search the audit log: https://learn.microsoft.com/en-us/purview/audit-search
- [S-489] Create and manage downloadable access review history report: https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-downloadable-review-history
- [S-490] Conditional Access report-only mode and policy insights: https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-report-only
- [S-491] What's new in Microsoft Purview: https://learn.microsoft.com/en-us/purview/whats-new
