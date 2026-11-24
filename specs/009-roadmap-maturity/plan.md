# Implementation Plan: Roadmap and Maturity

**Branch**: `009-roadmap-maturity` | **Date**: 2026-11-24 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `specs/009-roadmap-maturity/spec.md`

## Summary

Deepen section 10 (`docs/10-roadmap-maturity`) into the single home for **how** the organization plans and governs its progression with Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork.

- Rewrite the section overview with the maturity path at a glance (stage summary with typical durations), the North Star principles, Microsoft's Agentic AI adoption maturity model as a diagnostic with an indicative mapping, a reading path for eight pages, and a role table.
- Add eight pages (research R1):
  - stage criteria (the single home of gate criteria: one table per stage with a cross-cutting row and one evidence clause per dimension, including the new measurement clause; criterion levels and classes; testable definitions; criteria change control; the clause label rule);
  - maturity assessment (method, placement counting from Foundation, met, not met, or not applicable, criterion levels for business units, triggers and scope, the SC-001 worked example);
  - gate reviews (process and forums, seven decision options, conditional advance, gate names, gate risk acceptance by the executive sponsor, records; the section 09 gate hold rule linked);
  - evidence packs (templates per gate plus placement and target confirmed variants, KPI extract layout, evidence age, privacy and retention, platform evidence from Agent 365, Purview, Entra, and the admin center);
  - roadmap planning (workstreams and owners, items, three horizons, target stage, typical durations, critical-path dependencies, review and change, communication, planning ahead with Message center and the Microsoft Copilot Roadmap);
  - capabilities and controls (capability unlock table, Foundation agent access with its tenant test, autonomy per stage, Microsoft controls by stage, release audiences, Agent 365 licensing by stage);
  - federation (stage unit, business-unit entry paths including the failed fast-track rule, regions and regulated units, integration rollout sequence with the financial services example);
  - sustain and revert (target reached, re-check triggers and timing, major Microsoft change and policy change tests, revert rule and actions with Microsoft controls, path back, business-unit stages in an organization revert).

Every page carries a generic Mermaid diagram and a product-specific diagram in the reference-architecture style of sections 03 to 09, which makes 18 diagrams, D-10-01 to D-10-18. The existing D-10-01 and D-10-02 are replaced, and `maturity-controls.drawio.svg` is deleted (research R11).

North Star defaults from the clarifications are labeled "North Star default, adjustable" on one home page each (contract [roadmap-page.md](./contracts/roadmap-page.md)):
- stage criteria: testable definitions, champion coverage per stage, criteria change control, criterion levels, clause labels;
- assessment: method, placement, not applicable, cadence and scope;
- gate reviews: gate names, decision options, conditional advance, gate risk acceptance;
- evidence packs: templates, evidence age, privacy and retention;
- roadmap: workstream owners, target stage, horizons, durations, review and change, communication;
- capabilities: default sequence, Copilot Chat and agent access, custom integrations, prebuilt connectors, pay-as-you-go agents, autonomy, release audiences;
- federation: stage unit, first business-unit stages, starting stage, fast track, integration rollout sequence;
- sustain and revert: target reached, triggers and timing, change tests, revert rule, path back, business-unit stages.

Plan-phase decisions (asked one per research finding and recorded in the spec Clarifications on 2026-11-24):
- Microsoft's Agentic AI adoption maturity model is named once as a Microsoft diagnostic with an indicative mapping (Foundation 100 to 200, Controlled pilot 200, Production 300, Scale 400, Agentic enterprise 400 to 500), labeled a North Star interpretation and never a gate criterion; DR-037's context is amended (research R4);
- Foundation agent access is enforced with User access set to the platform team's test group, Agent Builder sharing "No users", and pay-as-you-go billing off, evidenced by a recorded tenant test with an unlicensed and a licensed account; a failed test becomes a section 04 exception with compensating controls (research R8).

Research findings resolved from existing single homes without a new decision:
- Agent 365 licensing by stage follows the section 05 control baseline (High-tier agent identities and runtime protection from Production, fallback manual registry review); at Agentic enterprise runtime risk monitoring needs Agent 365 risk signals (research R8);
- Frontier stays away from regulated data and production processes per section 07; Deferred release is labeled with its documented service scope (research R8);
- Audit (Premium) keeps Copilot records 180 days by default; the Production "audit retention verified" acceptance rule checks the retention policy against section 05 (research R6).

Analysis decisions (asked one per finding in `/speckit-analyze` on 2026-11-24; recorded in the spec as "analysis decision 2026-11-24"):
- each stage's mandatory controls are control criteria of its own gate; a gate checks the exit criteria and mandatory controls of the stage it closes plus the mandatory controls of all earlier stages, and placement checks both for every stage (C1);
- skills-only plugins from the section 06 catalog for named pilot groups from the Controlled pilot and waves from Production; personal skills come with Copilot Chat and Cowork access; the Controlled pilot objective keeps skills-only plugins (E1);
- the Scale measurement clause is "reporting views live for the six audiences" only; the value-to-cost calculation stays optional in section 09 (F1);
- the uncovered edge cases go to the stage criteria page (preview or withdrawn features), the evidence packs page (owner-supplied evidence), and the gate reviews page (a changed executive sponsor or AI council) (E2);
- the Production release criteria are not applicable, with inventory proof, when no Medium- or High-tier item exists (C2);
- the Controlled pilot extensibility criterion is tagged business unit, and "baselines recorded (VAL-L)" moves to the Foundation measurement clause (I1);
- the roadmap page states that Microsoft publishes no program stage durations (D1).

Second analysis pass (2026-11-24):
- a mandatory control already shown by a clause reads "evidenced by the <dimension> clause"; one pack item satisfies both (M1);
- one pack item evidences earlier stages' mandatory controls through control KPI status or dated confirmations (M2);
- the pipeline-dependent Production mandatory controls follow the release not-applicable rule (M3);
- the capabilities page's Microsoft controls table maps the stage criteria and adds no gate criterion (M4).

Third analysis pass (2026-11-24):
- the page contract's defaults list and maturity model wording are synced with the task authoring rules (P1);
- the gate scope rule is homed on the gate reviews page; the stage criteria page links it (P2).

Fourth analysis pass (2026-11-24):
- each stage's mandatory controls include the section 05 baseline controls assigned to it, for the risk tiers in use (B1);
- the spec's Key Entities are aligned with the data model (K1).

Fifth analysis pass (2026-11-24):
- a change to a section 05 baseline control's stage or minimum tier is a stage criteria change; SC-007 allows criteria changes outside section 10 only through that route; section 05 `control-baseline.md` gets a one-line pointer (S1).

Sixth analysis pass (2026-11-24):
- FR-001 allows targeted changes with a clear scope that another requirement or a recorded decision names explicitly: the section 07 adoption clause labels, the section 09 champion coverage row, the section 06 release cadence sentence, and the section 05 change-control pointer (X1).

Cross-section edits stay minimal (FR-001, research R12):
- resolved deferred entries in sections 07, 08, 09, and 10, and the matching contributing rows;
- links from evidence-producing pages in sections 03 to 09 to `stage-criteria.md` (and from section 09 to `evidence-packs.md`);
- section 07 adoption clause labels updated word for word;
- section 06 release pipeline: monthly default release cadence;
- section 05 control baseline: one sentence that stage or tier changes follow the section 10 criteria change control;
- section 09 thresholds: ADO-L champion coverage row;
- the contributing guide's topic lookup and the README purpose of section 10;
- the appendix registers (glossary terms and the executive sponsor role, sources S-484 to S-493, diagram index, decision records from DR-103, traceability, revalidation checklist).

No validator change is needed.

## Technical Context

**Language/Version**: Markdown (GFM), Mermaid, draw.io (`.drawio.svg`, uncompressed XML), PowerShell 7+ for validation

**Primary Dependencies**: None at runtime. Authoring aids: the draw.io VS Code extension and the session-local reference diagram helper (`gen_reference.py`, not committed)

**Storage**: Files in the Git repository; icon sets in the ignored `docs/assets/icons/` (Azure, Microsoft Entra, Microsoft 365, Power Platform)

**Testing**: `tools/validate-docs.ps1` (unchanged) plus the reader tests in [quickstart.md](./quickstart.md)

**Target Platform**: GitHub rendering of Markdown, Mermaid, and SVG

**Project Type**: Documentation set

**Performance Goals**: N/A for the documentation. Reader goals come from the spec (SC-001 to SC-011), for example a placement with gaps in 30 minutes and an evidence pack in 30 minutes.

**Constraints**:
- Copilot Studio appears only as a scope statement.
- Commercial cloud is assumed; government and sovereign cloud differences are caveats (for example the readiness report, Deferred release, and Frontier are not available in government clouds).
- Official icons only, unmodified and never committed.
- About 400–900 words per page; going over requires a `length-justification`.
- The folder name `10-roadmap-maturity`, the five stage names and their order, and the existing evidence clause meanings are kept.
- One home per topic. Section 10 is the single home of the stage criteria, the assessment method, gate mechanics, the evidence pack template, the roadmap structure, the capability sequence, federation, and the re-check and revert rules. It links section 03 (licensing, spending policies), 04 (decision rights, forums, risk tiers, exceptions), 05 (controls, incidents, regulated units), 06 (extensions, pipeline, Agent Builder sharing), 07 (waves, champions, Frontier subset), 08 (patterns, readiness checklists), 09 (KPIs, thresholds, gate hold rule, KPI extract fields), and 11 (placeholder).
- Third-party systems are named by category only; the roadmap tool, assessment tool, and evidence pack store are the organization's choice.
- No customer data, tenant identifiers, real dates, or personal data; examples use placeholders.

**Scale/Scope**:
- 9 pages in section 10 (1 rewritten, 8 new).
- 18 diagrams (9 generic, 9 product-specific).
- Minimal edits to sections 03, 04, 05, 06, 07, 08, 09, the contributing guide, the README, and the appendix.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.2.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Every stage control and capability unlock names the Microsoft product setting that realizes it: admin center User access, Sharing, and per-agent availability; spending policies for Cowork; pay-as-you-go billing policies; release preferences and Frontier; Entra Conditional Access, access reviews, and Agent ID; Purview audit, DSPM, and DLP; Agent 365 registry, block, and risk signals; SharePoint Advanced Management reports. Every revert action names its control. | Pass |
| II. Visual-first, two tiers, official icons, editable sources | Each page has a Mermaid diagram and a reference-style `.drawio.svg`; official icons only; gaps use labeled neutral shapes (research R11). | Pass |
| III. Layered, consistent views and traceability | The overview shows the context; stage criteria, assessment, gates, and roadmap show the logical operating model; capabilities and controls, evidence packs, and sustain and revert show the physical Microsoft controls. Stage names, KPI ids, risk tiers, and roles stay identical across sections; new terms go to the glossary; the traceability Observability and Adoption rows gain section 10. | Pass |
| IV. Secure, governed, compliant by design | Controls before capability at every stage; agent access off at Foundation with a tenant test; mandatory controls never conditional; group-level evidence packs with audit samples as metadata and 3-year retention; exceptions with owner and expiry; Frontier kept away from regulated data; revert actions include credential revocation beyond the agent block. | Pass |
| V. Scalable, phased, measurable | Five stages with entry and exit criteria, owners, KPIs, and evidence; business-unit federation and regions; rolling roadmap with horizons and durations; targeted re-checks instead of repeated gates. | Pass |
| Source accuracy, naming, decision records | Claims verified on Learn on 2026-11-24 ([research.md](./research.md)); decision records cover the defaults, the widened pilot objective, and the DR-037 amendment. | Pass |
| Accessibility and confidentiality | Alt text, Steps lists, grayscale legibility; placeholders only. | Pass |
| Conventional Commits and PR compliance check | Applied to commits and the PR. | Pass |

No violations. Complexity Tracking is not required.

**Post-design re-check (after Phase 1)**: Pass.
- The page contract reuses the 008 page contract with section 10 values; the artifact formats keep tables short (one table per stage and per gate).
- The data model reuses the section 04 risk tiers and forums, the section 07 waves and champion ratio, and the section 09 KPI ids, thresholds, and extract fields instead of defining new ones.
- Microsoft facts, North Star defaults, North Star interpretations (the maturity model mapping), and the organization's choices are labeled separately.
- Where Microsoft documentation is silent or inconsistent, the pages say so with the verification date (research "Gaps" and "Inconsistencies"); the Foundation agent access gap is closed by a tenant test with a recorded fallback (Principle IV).
- No NEEDS CLARIFICATION remains in the Technical Context.

## Project Structure

### Documentation (this feature)

```text
specs/009-roadmap-maturity/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── roadmap-page.md        # Page contract (front matter, rules, length)
│   └── roadmap-artifacts.md   # Table formats: stage summary, criteria, assessment, gate results, evidence pack, platform evidence, workstreams, roadmap items, dependencies, capability unlock, controls by stage, release audiences, business-unit entry, integration sequence, re-check triggers, revert actions
├── checklists/
│   └── requirements.md
└── tasks.md                   # Created by /speckit-tasks
```

### Source Code (repository root)

```text
docs/
├── 10-roadmap-maturity/
│   ├── index.md                        # Rewritten overview: maturity path, principles, Microsoft maturity model reference, reading path, roles
│   ├── stage-criteria.md               # New: stage tables, testable definitions, change control, clause labels (US1, US2)
│   ├── maturity-assessment.md          # New: method, placement, statuses, levels, triggers, worked example (US1)
│   ├── gate-reviews.md                 # New: process, decision options, conditions, gate names, risk acceptance (US2)
│   ├── evidence-packs.md               # New: templates per gate, KPI extract layout, evidence age, platform evidence (US2)
│   ├── roadmap-planning.md             # New: workstreams, horizons, durations, dependencies, communication (US3)
│   ├── capabilities-and-controls.md    # New: capability unlocks, agent access, autonomy, controls by stage, release audiences (US4)
│   ├── federation.md                   # New: business-unit entry, regions, regulated units, integration rollout (US5)
│   ├── sustain-and-revert.md           # New: target reached, re-check triggers, revert actions, path back (US6)
│   └── diagrams/                       # 9 reference-style .drawio.svg (maturity-controls.drawio.svg deleted)
├── 03-licensing-and-cost/entitlements-and-license-planning.md, optimization-and-unit-economics.md   # Gate evidence links to stage-criteria.md
├── 04-governance-operating-model/monitoring-and-improvement.md                                        # Gate evidence link
├── 05-security-compliance-responsible-ai/control-baseline.md, compliance-and-privacy.md, oversharing-remediation.md, responsible-ai.md   # Gate evidence links
├── 06-extensibility/maker-enablement.md, release-pipeline.md                                          # Gate evidence link; monthly release cadence
├── 07-adoption-change/index.md, champions-and-community.md, measuring-adoption.md                     # Deferred entries resolved; adoption clause labels
├── 08-integration-workflows/index.md, worked-examples.md                                              # Deferred entries resolved; gate evidence link
├── 09-measurement-kpis/reviews-and-actions.md, targets-and-thresholds.md                              # Deferred entry resolved; evidence pack link; champion coverage row
├── contributing.md, README.md                                                                          # Topic lookup, follow-up topics, section 10 purpose
└── 12-appendix/
    ├── glossary.md                  # Roadmap terms and the executive sponsor role
    ├── source-register.md           # S-484 to S-493; refreshed notes for changed pages
    ├── diagram-index.md             # D-10-01 … D-10-18
    ├── decision-log.md              # New decision records from DR-103
    ├── traceability.md              # Section 10 in Observability and Adoption and enablement
    └── revalidation-checklist.md    # Roadmap items from research Gaps and Inconsistencies
```

**Structure Decision**: Keep the foundation layout and folder name. Deepen section 10 with flat pages in its folder, one reader question per page (research R1). Cross-section content goes only where its single home already is (research R12).

## Complexity Tracking

No constitution violations; nothing to justify.
