# Implementation Plan: Measurement and KPIs

**Branch**: `008-measurement-kpis` | **Date**: 2026-11-23 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `specs/008-measurement-kpis/spec.md`

## Summary

Deepen section 09 (`docs/09-measurement-kpis`) into the single home for **how** the organization measures Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork.

- Rewrite the section overview with the measurement model at a glance, the North Star measurement principles, a reading path for eight pages, and a table of who owns each dimension.
- Add eight pages:
  - KPI catalog (definitions for the 16 existing ids, including agent measures inside the existing dimensions; one owner per dimension; source-of-record rule with the Cowork split; COS-O cost per Cowork task; change control);
  - targets and thresholds (minimum KPI set per stage, threshold approach, status rule with tolerance band and "no data", default numbers for control and hygiene measures, risk-tier variants for control KPIs, peer benchmarks as context);
  - value measurement (scenarios and workflows, baseline and outcome windows, staggered wave comparison, sample rule and the Business Impact report minimum, re-baselining, value signal strength, the Copilot impact survey default, the optional value-to-cost calculation with its finance and program checks);
  - reviews and actions (review cadence per stage mapped to section 04 forums, corrective action per dimension, the KPI part of the section 10 evidence pack, gate hold and release rules);
  - data sources (Microsoft measurement sources with status, license, minimum group size, latency, history, snapshot cadence, access role, and export options; how Microsoft Agent 365 and Microsoft Purview contribute, including the audit role);
  - measurement data foundation (manual combination in the first two stages with the scorecard as the evidence of record, a consolidated group-level store from Production with snapshots of short-history sources, the restricted load step for row-level extracts, store ownership and access reviews, report templates, the cost pipeline with a beta fallback);
  - measurement privacy (links the section 07 reporting default and adds the rules for individual evaluation, survey and time-study data, retention, transparency, and works council consultation);
  - reporting views (six audiences with KPIs, sources, cadence, owner, access level, agent breakdown, and benchmark context).

Every page carries a generic Mermaid diagram and a product-specific diagram in the reference-architecture style of sections 03 to 08, which makes 18 diagrams, D-09-01 to D-09-18. The existing D-09-01 and D-09-02 are replaced, and `measurement-sources.drawio.svg` is deleted (research R13).

North Star defaults from the clarifications are labeled "North Star default, adjustable" on one home page each:
- catalog: dimension ownership; the source-of-record rule; change control;
- targets: the threshold approach; the status rule, including "no data"; default numbers for control and hygiene measures; risk-tier variants;
- value: the comparison approach; measurement windows; the sample rule; re-baselining; the survey default; the value-to-cost check;
- reviews: the review cadence; the gate hold rule and its release path;
- foundation: the staged data foundation; group-level store contents; store ownership; snapshot cadence; the restricted load step and its deletion rule; the drop zone; pull identities and automation classification; data protection, including Power BI template use;
- privacy: retention; transparency; the identification policy.

Plan-phase decisions (asked one per research finding and recorded in the spec Clarifications on 2026-11-23; research R3, R5, R8, R10, R11):
- COS-O: the monthly measure is credits per Cowork task, labeled as conversation threads; credits per successful task (section 03) is measured in value studies and the section 03 sampled review, because Microsoft records no completed task;
- Cowork adoption by group comes from the Consumption Dashboard, tenant totals from the admin center Cowork report, because the Copilot Dashboard has no Cowork metrics;
- Purview audit feeds control KPIs and investigations plus a monthly aggregated agent and plugin breakdown; raw exports are deleted under the restricted load step rule (at the latest 7 days after extraction);
- short history: the scorecard is the evidence of record before Production; from Production the store snapshots sources with less than 13 months of history monthly, and weekly for 30 days or less; early snapshots of Agent 365 and data security posture are advised at the controlled pilot where time permits;
- the Business Impact report is used only at its 65 and 65 minimum and is labeled directional;
- one restricted load step aggregates every row-level extract (Purview audit, Viva Insights queries, the Consumption Dashboard export) to groups at or above the minimum group size and deletes the raw extract; per-user admin center exports are never loaded.

Analysis decisions (asked one per finding in `/speckit-analyze` on 2026-11-23; recorded in the spec requirements as "analysis decision 2026-11-23"):
- pull identities: one managed identity per automated pull with least-privilege application permissions, run as section 08 automation workflows with integration records; a separate load-step identity; Insights Analyst and Audit Reader held by named members of the platform owner's team; the all-services audit query permission recorded as a quarterly-renewed section 04 exception (Constitution IV);
- data protection: the restricted landing area gets the highest confidential label, encryption, and load-step-only access; the store and views are labeled Confidential; access to all three is logged and reviewed quarterly (Constitution IV);
- the restricted load step aggregates at the section 07 minimum (the source's threshold or 10, whichever is higher), merges agents with fewer than 10 users into "other agents", and deletes raw extracts at the latest 7 days after extraction;
- audit data is queried monthly against the 180-day retention, not through the 7-day Management Activity API;
- COS-O credits per Cowork task: cost management credits divided by Cowork report tasks over the same period at every stage, with tasks summed from the monthly Cowork CSV from Production (second pass, superseding the Consumption Dashboard export, which has no task counts); credits per Cowork session by group from the custom consumption query from Production, the one named source-of-record exception;
- license utilization keeps numeric defaults as cost hygiene, with section 03 reclamation as the corrective action;
- SEC-L gains a "control baseline readiness" measure for the Foundation gate; QUA-L counts Medium and High-tier extensions only;
- survey and time-study participation is voluntary with notice; the section 05 privacy assessment decides the legal basis;
- the section 10 pointer states both gate paths.

Second analysis pass (2026-11-23):
- the Viva Insights Power BI templates are used only by named Insights Analysts in a restricted workspace and never shared; results reach others only through the store;
- manual and delegated extracts enter the restricted landing area only through a write-only drop zone, from managed devices, with logged uploads; the load-step identity maps users to groups with Entra attributes;
- reports without an API (Copilot Chat, Cowork, Agents usage, verified: no API including beta): Cowork measures by group from the custom consumption query (auto-refresh to Azure Data Lake), agent and Copilot Chat use from the audit aggregate, Cowork tasks by group from the monthly Cowork CSV through the drop zone, and tenant-level readings for the rest;
- measurement automations are High tier with a Medium service level; the platform owner owns their integration records and the audit permission exception;
- the raw extract deletion rule has its home on the data foundation page; the privacy page links it;
- canonical terms "restricted landing area" and "drop zone" enter the glossary and the traceability Observability row with the restricted load step.

Third analysis pass (2026-11-23):
- Cowork tasks by group come from the Cowork CSV only where the section 07 privacy assessment has approved identifiable reports; otherwise tenant totals only;
- the load-step identity looks up group attributes in Entra ID at load time with `User.Read.All`; no mapping table is kept, and the organizational data file is never copied;
- labels apply where the store technology supports them; otherwise a resource tag or Data Map classification with the same controls;
- Cowork active and retained users from the consumption query are labeled derived and reconciled monthly with the Consumption Dashboard, whose value counts;
- "AI Cost Dashboard" is recorded as Microsoft's alternate name for the Consumption Dashboard.

Cross-section edits stay minimal (FR-001):
- resolved deferred entries in sections 03, 07, 08, and 10;
- links from pages that produce KPI measures to their definitions;
- a pointer in section 10 to the gate hold rule;
- a pointer in section 07 wave planning to the comparison-wave constraint;
- the section 04 policy framework's budget variance placeholder ("*x*%") replaced by a link to the COS-O threshold, and the section 05 data protection pointer aligned (label coverage to SEC-L, DLP matches to SEC-O);
- the contributing guide's topic lookup and follow-up topics, and the README purpose of section 09;
- the appendix registers.

No validator change is needed.

## Technical Context

**Language/Version**: Markdown (GFM), Mermaid, draw.io (`.drawio.svg`, uncompressed XML), PowerShell 7+ for validation

**Primary Dependencies**: None at runtime. Authoring aids: the draw.io VS Code extension and the session-local reference diagram helper (`gen_reference.py`, not committed)

**Storage**: Files in the Git repository; icon sets in the ignored `docs/assets/icons/` (Azure, Microsoft Entra, Microsoft 365, Power Platform)

**Testing**: `tools/validate-docs.ps1` (unchanged) plus the reader tests in [quickstart.md](./quickstart.md)

**Target Platform**: GitHub rendering of Markdown, Mermaid, and SVG

**Project Type**: Documentation set

**Performance Goals**: N/A for the documentation. Reader goals come from the spec (SC-001 to SC-011), for example a pilot KPI set in 30 minutes and a value study design in 45 minutes.

**Constraints**:
- Copilot Studio appears only as a scope statement.
- Commercial cloud is assumed; government and sovereign cloud differences are caveats.
- Official icons only, unmodified and never committed.
- About 400–900 words per page; going over requires a `length-justification`.
- The folder name `09-measurement-kpis`, the eight dimensions, and the 16 KPI ids are kept.
- One home per topic. Section 09 is the single home of KPI definitions, thresholds, value measurement, measurement data, measurement privacy rules beyond section 07, and reporting views. It links to section 03 (cost reviews, showback, unit economics), 04 (forums, decision rights, exceptions, access reviews), 05 (privacy and compliance controls), 07 (adoption reporting privacy and re-enablement defaults, communication channels, waves), 08 (integration signals), and 10 (gate criteria).
- Third-party systems are named by category only; the reporting and data store technology is the organization's choice.
- No customer data, tenant identifiers, or real KPI values; examples use placeholders.

**Scale/Scope**:
- 9 pages in section 09 (1 rewritten, 8 new).
- 18 diagrams (9 generic, 9 product-specific).
- Minimal edits to sections 03, 04, 05, 06, 07, 08, 10, the contributing guide, the README, and the appendix.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.2.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Every KPI names its calculation, source of record, owner, cadence, and coverage gap. Every data source names the Microsoft product, license, role, latency, history, and export option. Examples: the Microsoft 365 admin center usage reports, Adoption Score, the Copilot Dashboard and Copilot Analytics in Viva Insights, Viva Pulse, cost management and the Copilot Cost Management API (beta), Azure Cost Management, Microsoft Agent 365, and Microsoft Purview audit and data security posture. | Pass |
| II. Visual-first, two tiers, official icons, editable sources | Each page has a Mermaid diagram and a reference-style `.drawio.svg`; official icons only; gaps use labeled neutral shapes (research R13). | Pass |
| III. Layered, consistent views and traceability | The overview shows the measurement model; catalog, targets, value, and reviews pages show the logical view; data sources and foundation pages show the physical data flow; privacy and views pages show access. KPI ids and dimension names stay identical across sections; new terms go to the glossary; the traceability Observability row gains the new products. | Pass |
| IV. Secure, governed, compliant by design | Group-level reporting by default (section 07); no individual evaluation, with per-user use limited to the license review and security investigations; a group-level consolidated store with quarterly access reviews, where row-level extracts (audit, Viva Insights queries, the Consumption Dashboard export) are aggregated in a restricted load step and deleted within 7 days; a managed identity per automated pull with least-privilege permissions and the broad audit permission recorded as a section 04 exception; the highest confidential label on the landing area and Confidential on the store and views, with access logged; least-privilege report roles; retention limits; transparency notice and quarterly summary; works council consultation where required. | Pass |
| V. Scalable, phased, measurable | Thresholds per maturity stage; staged data foundation; staggered wave comparison; the gate hold rule; review cadence per stage. | Pass |
| Source accuracy, naming, decision records | Claims verified on Learn on 2026-11-23 ([research.md](./research.md)); decision records cover the measurement defaults, the KPI catalog changes, and any correction of earlier statements. | Pass |
| Accessibility and confidentiality | Alt text, Steps lists, grayscale legibility; placeholders only; no real KPI values. | Pass |
| Conventional Commits and PR compliance check | Applied to commits and the PR. | Pass |

No violations. Complexity Tracking is not required.

**Post-design re-check (after Phase 1)**: Pass.
- The page contract reuses the 007 integration page contract with section 09 values.
- The data model reuses the section 04 risk tiers, the section 10 stages, and the section 07 privacy default instead of defining new ones.
- Microsoft facts, North Star defaults, and the organization's choices are labeled separately in every catalog and source table.
- Where Microsoft documentation is silent or inconsistent, the pages say so with the verification date (research "Gaps").
- Principle IV holds after the six plan-phase decisions: per-user admin center exports never reach the store, row-level extracts pass only through the restricted load step and are deleted, and Microsoft-estimated signals are never counted as value.
- Principle I holds for the beta and preview sources: the Cost Management API (beta) has the admin center export as fallback, and every preview or Frontier source is labeled with status and date.
- Principle IV re-checked after `/speckit-analyze`: pull identities and data protection for the landing area, store, and views are now specified (analysis decisions C1 and C2).
- No NEEDS CLARIFICATION remains in the Technical Context.

## Project Structure

### Documentation (this feature)

```text
specs/008-measurement-kpis/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── measurement-page.md        # Page contract (front matter, rules, length)
│   └── measurement-artifacts.md   # Table formats: KPI catalog, minimum set, thresholds, status rule, value study, value signals, reviews, corrective actions, evidence, data sources, foundation, privacy rules, reporting views
├── checklists/
│   └── requirements.md
└── tasks.md                       # Created by /speckit-tasks
```

### Source Code (repository root)

```text
docs/
├── 09-measurement-kpis/
│   ├── index.md                         # Rewritten overview, measurement model, principles, reading path, dimension owners
│   ├── kpi-catalog.md                   # New: KPI definitions, source of record, ownership, change control (US1)
│   ├── targets-and-thresholds.md        # New: minimum set, thresholds, status rule, benchmarks (US1, US3)
│   ├── value-measurement.md             # New: baselines, comparison, windows, samples, signals, value-to-cost (US2)
│   ├── reviews-and-actions.md           # New: cadence, corrective action, evidence pack, gate hold (US3)
│   ├── data-sources.md                  # New: Microsoft measurement sources, Agent 365 and Purview (US4)
│   ├── measurement-data-foundation.md   # New: staged foundation, store, templates, cost pipeline (US4)
│   ├── measurement-privacy.md           # New: privacy and trust rules (US5)
│   ├── reporting-views.md               # New: six audience views (US6)
│   └── diagrams/                        # 9 reference-style .drawio.svg (measurement-sources.drawio.svg deleted)
├── 03-licensing-and-cost/index.md, optimization-and-unit-economics.md, usage-tracking-and-showback.md   # Deferred cost automation entries resolved
├── 04-governance-operating-model/monitoring-and-improvement.md, policy-framework.md   # Definition and threshold links; budget variance placeholder resolved
├── 05-security-compliance-responsible-ai/data-protection.md      # SEC-L and SEC-O pointer aligned with the catalog
├── 07-adoption-change/*.md                                       # Deferred value and KPI entries resolved; comparison-wave pointer
├── 08-integration-workflows/index.md, integration-operations.md, network-runbook.md, reference-designs.md, workflow-design.md   # Deferred dashboard and KPI entries resolved
├── 03-08 pages that cite KPI ids                                   # Link target moved to kpi-catalog.md (T037), for example 03 license-lifecycle.md, 04 index.md and risk-tiers.md, 05 and 06 pages, 07 champions-and-community.md
├── 10-roadmap-maturity/index.md                                  # Deferred thresholds resolved; pointer to the gate hold rule
├── contributing.md, README.md                                    # Topic lookup, follow-up topics, section 09 purpose
└── 12-appendix/
    ├── glossary.md                  # Measurement terms
    ├── source-register.md           # Section 09 sources; new ids from S-402
    ├── diagram-index.md             # D-09-01 … D-09-18
    ├── decision-log.md              # New decision records from DR-096
    ├── traceability.md              # Observability products
    └── revalidation-checklist.md    # Measurement items
```

**Structure Decision**: Keep the foundation layout and folder name. Deepen section 09 with flat pages in its folder, one reader question per page (research R1). Cross-section content goes only where its single home already is (research R14).

## Complexity Tracking

No constitution violations; nothing to justify.
