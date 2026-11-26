# Implementation Plan: Continuous Evaluation and Improvement

**Branch**: `010-continuous-evaluation` | **Date**: 2026-11-24 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `specs/010-continuous-evaluation/spec.md`

## Summary

Deepen section 11 (`docs/11-continuous-evaluation`) into the single home for **how** the organization keeps Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork current and safe as Microsoft changes them. The section is renamed "Continuous evaluation and improvement" and covers two loops: the evaluation of Microsoft (and vendor) changes, and the continuous quality evaluation of the organization's own agents and extensions. As the last content section, it also resolves the automation items and detection rules that other sections deferred here.

- Rewrite the section overview with both loops at a glance, the Microsoft platforms involved (Microsoft 365 admin center, Microsoft Agent 365, Microsoft Purview, Microsoft Entra), a reading path for nine pages, and a role table.
- Add nine pages (research R1):
  - change intake (sources to monitor with status, the Microsoft Copilot Roadmap as early signal, weekly review, change types, triage within 5 business days, one record per feature, the vendor notice clause);
  - evaluation criteria (the record template, ten criteria with blocking flags, pass, concern, or fail scoring, cost, availability, accessibility, and legal and works council rules, record access, retention; resolves the section 11 deferred entry);
  - pilots and release timing (scoping control rule and early observation, pilot defaults, pilot result rule, concurrent pilots, Microsoft release timing, business change freezes);
  - adoption decisions (seven options including accept and prepare, decision makers through section 04, decision time, conditions, defer and revisit, business-unit scope, emergency switch-off, off until evaluated, follow-through, communication, hand-offs to section 10);
  - quality evaluation (test packs by tier, metrics and thresholds, impact-based selection, ownership and standardization, red-team handling, test tooling, test run costs, wrong-answer test sets, evidence for the section 10 definitions);
  - model evaluation (model and provider changes in Copilot and Cowork, Cowork model templates, the approved model list and selection criteria for custom-engine agents, retirement lead time);
  - automation catalog (one row per deferred program task, with Microsoft API status, data protection, manual procedure, and the stage it is automated from);
  - detection rules (seven categories with Microsoft data sources, status, license, owner, and review triggers; no query content);
  - process and currency (process targets, prioritization, reporting, North Star revalidation).

Every page carries a generic Mermaid diagram and a product-specific diagram in the reference-architecture style of sections 03 to 10, which makes 20 diagrams, D-11-01 to D-11-20. The existing D-11-01 and D-11-02 are replaced, and `feature-intake.drawio.svg` is deleted (research R12).

North Star defaults from the clarifications are labeled "North Star default, adjustable" on one home page each (contract [evaluation-page.md](./contracts/evaluation-page.md)):
- change intake: monitoring cadence and owner, early signal, triage time, record identity, vendor notice clause;
- evaluation criteria: criteria and blocking criteria, scoring, cost and availability scoring, accessibility, legal and works council, record access, retention;
- pilots and release timing: pilot defaults, scoping control rule, pilot result, concurrent pilots, business change freezes;
- adoption decisions: options, decision makers, decision time, conditions, defer and revisit, business-unit scope, emergency switch-off, communication, off until evaluated;
- quality evaluation: test packs, thresholds, cadence and selection, ownership, red-team handling, tooling, test run costs;
- model evaluation: approved model list, selection criteria, retirement lead time;
- automation catalog: automation timing and data protection;
- detection rules: ownership and review;
- process and currency: process targets, prioritization, revalidation.

Plan-phase decisions (asked one per research finding and recorded in the spec Clarifications as "plan decision 2026-11-24"):
- Message center now often posts on launch day [S-497], so the Microsoft Copilot Roadmap is the weekly early signal (RSS or the release communications MCP server [S-498]) and a change item opens at "In development" or "Rolling out"; the 95% "decided before reaching users" target counts only changes announced ahead, and launch-day changes get a separate target (research R3, R11);
- Cowork spending policies use customized model templates instead of automatic model selection; a new model goes first into a pilot policy's template for the Frontier subset or a pilot group (that policy must win the selection order), then into production templates after evaluation; a new provider stays off at the provider setting, scoped to users or groups; whether new models join customized templates automatically is stated as not documented (research R6, R8);
- preview test tools, CLIs, and developer tooling may run the test packs, acting only on test identities and nonproduction data; High-tier security categories also need a non-preview path under the section 04 rule; Cowork skills and Copilot connectors use scripted test sets (research R7).

Research findings resolved from existing single homes or clarifications without a new decision:
- the section 06 vendor review questionnaire on `extension-threat-model.md` already has a "Change notification" row; the notice clause is added there (research R13);
- Deferred release covers only items tagged both Major update and Deferred feature and only the services listed on the release options page, and Targeted release retires in January 2027; pages state this scope (research R5);
- not every model change is communicated, and admins cannot pin models in Microsoft 365 Copilot or Copilot Chat [S-504]; scheduled regression runs and production signals cover changes without notice (research R7, R8);
- the Copilot usage user detail API, the audit query record types, and the Copilot Cost Management API carry conflicting or beta status; the automation catalog states each status and keeps the manual fallback (research R9);
- no Microsoft Sentinel analytics templates for Copilot are documented; the detection rules page says so (research R10).

Analysis decisions (asked one per finding in `/speckit-analyze` on 2026-11-25; recorded in the spec as "analysis decision 2026-11-25"):
- two revalidation levels: the "Before each review" checklist items before each design authority review (every 2 weeks), the full checklist quarterly; the section 04 "Feature revalidation" row and the checklist introduction are aligned (I1);
- section 09 thresholds: QUA-L in two rows (security categories 100%, band 0; quality at or above baseline at least 90%, 95% at Agentic enterprise, band 10%) and GOV-O with a Controlled pilot baseline, at least 95% from Production, band 10% (A3, A2);
- service descriptions and licensing terms are checked monthly by the cost owner, the one exception to the weekly review (C1);
- undocumented evidence is scored concern and must be confirmed by a tenant test or the pilot before adoption; an unconfirmed blocking criterion counts as a fail (U1);
- detection rule categories list a typical section 05 severity range; the actual severity is set at triage (U2);
- the section 04 decision time counts from the triage outcome "evaluate"; 90% of launch-day changes are decided within it (A1);
- the "continuous evaluation" definition counts the process targets on the figures for the last full quarter (A4);
- "announced ahead" on change items, a record status, and the pilot release audience are aligned across spec, data model, and tasks (I2);
- test pack categories keep the FR-016 names with a "builds on (section 06)" mapping (I3);
- business units may request their own evaluation, and test failures go to the item owner (C2);
- FR-001 names replacement deferred entries, wording in the sentence of a retargeted link, and the revalidation alignment (I4);
- the placeholder check exempts dated decision records (A5).

Second analysis pass (2026-11-25):
- a period with nothing to count is "no qualifying changes" and on track, not no data, for GOV-O (5), QUA-L (4), and the launch-day target; the rule is added to the section 09 KPI catalog edge cases (U1);
- the checklist's Product Terms item moves from "Before each review" to the licensing and cost items (I1);
- routine credit alerts stay with the section 03 monthly cost review; the detection category covers suspected misuse only (U2);
- the platform owner triages every change item, the clock starts at logging when there is no post, and changes not announced ahead count toward the launch-day target (U3);
- the Product Terms is named without a source id (A1).

Third analysis pass (2026-11-25):
- for a change without a scoping control, early observation of the first users confirms undocumented evidence; still unconfirmed at decision time means decline where the change can be turned off, otherwise accept and prepare (U1);
- the glossary term "change item" covers observed changes, including licensing terms changes from the monthly check (I1);
- the page contract lists the second-pass defaults on their home pages (I2);
- T028 adds the process and currency link to the section 10 "continuous evaluation" definition (C1).

Fourth analysis pass (2026-11-25):
- changes to admin controls: value recorded before and verified after rollout; new settings for new models, providers, agents, or tools off until evaluated; a weakened or removed mandatory control is a major Microsoft change (U1);
- control coverage checks the Conditional Access target for a new app, and the follow-through updates it under section 05 (C1).

Fifth analysis pass (2026-11-25):
- the cross-section live-test list and the engineering projects (including Copilot or Cowork automation of gaps) are follow-up work after this feature, using its gaps, revalidation items, and automation catalog as input (X1);
- the D-11-04 and D-11-18 diagram specs show the cost owner and the routing of credit alerts (I1).

Sixth analysis pass (2026-11-25):
- the Message center intake is a pointer row to section 08 in the automation catalog, and the change intake page links section 08 for the API and Planner sync (I1);
- the spec's count of pages linking the section 11 overview is corrected to 18 (I2).

Seventh analysis pass (2026-11-25):
- the Constitution check and the data model allow pointer rows in the automation catalog for tasks whose automation another section documents (I1).

Eighth analysis pass (2026-11-25):
- the plan carries design views (generic Mermaid view, linked product-specific view D-11-02, traceability view) for the constitution workflow gate (C1);
- licensing group changes are membership changes with the section 08 administrative-unit-scoped role; S-522 is not cited (I1);
- measurement snapshots use the usage summary and trend reports [S-407], [S-408], never the per-user report (I2);
- the re-enablement record is compiled from organizational message details and champion session and contact logs (I3);
- the pilot diagram separates the generally available pilot group from the Frontier subset (I4).

Ninth analysis pass (2026-11-25):
- the Agent 365 licensing label separates included usage insights for Microsoft-built agents from paid third-party insights, risk signals, conditions-based rules, and the Graph registry API (I1);
- the pages link the section 03 policy selection rule instead of restating it, with a test-account check of the pilot policy; the S-063 note records the rule (I2);
- the S-231 refresh records that provider access can be assigned to users or Entra security groups (C1).

Tenth analysis pass (2026-11-25):
- Relevance and Coherence never below Microsoft's default threshold of 3 of 5 (A1);
- the process targets use the triage clock with the logging fallback (I1); the defer revisit follows its reason before the 90-day limit (I2); the retirement step is a completion deadline (I3);
- declarative agents and API or MCP plugins get separate tooling rows, with the Evaluations CLI v2 as the default even while in preview (I4);
- DSPM for AI and Insider Risk Management licensing are stated separately (I5); Foundry lifecycles name the 12-month partners and the six-month Grok minimum (I6); Defender for Cloud covers the Azure OpenAI and Azure AI Model Inference resources of custom-engine agents (I7).

Eleventh analysis pass (2026-11-25):
- the Copilot Credits gap is a generally available programmatic API or scheduled export, with the generally available admin center Consumption tab export as the manual fallback; beta and preview APIs are used where they're the only programmatic option, labeled, with a fallback (I1).

Twelfth analysis pass (2026-11-25):
- the decision time has two cases: changes announced ahead are decided before they reach users; launch-day changes and changes first seen at rollout are decided within the section 04 decision time from triage, using early observation (I1);
- FR-023's opening sentence carries the logging fallback, the announced-ahead scope of the 95% target, and the 90% launch-day target (I2).

Thirteenth analysis pass (2026-11-25):
- decision tags in tasks.md are never copied into pages; the 13 tags already on the section 09 pages are removed as an editorial correction, and T042 checks that no page outside the decision log contains them (L1);
- changes first seen at rollout are announced as soon as they are decided (I1).

Fourteenth analysis pass (2026-11-25):
- a vendor's refusal of the notice clause is accepted only as a section 04 exception with an owner, a rationale, compensating controls, and an expiry of at most 90 days (C1);
- the S-457 refresh keeps `AuditLogsQuery.Read.All` for Copilot audit queries and notes the service-scoped permissions (I1);
- the section 06 recertification triggers for model, connector or MCP server, and host cover the owner's own changes; Microsoft-side and vendor-side changes run as section 11 trigger runs, and threat scenario 8 points to them (I2);
- D-11-02 shows re-tests before the decision is applied (I3);
- continuous evaluation covers Foundry agents only, while scheduled trace evaluation also covers external agents registered in Foundry (I4).

Fifteenth analysis pass (2026-11-25):
- the pull request approves the spec, plan, and docs together, so Principle II reads "Pass at approval" and T042 holds the pull request while the D-11-02 link fails (C1);
- the vendor review fails a vendor without a 30-day commitment unless an active section 04 exception covers the gap (I1);
- a new, removed, or changed tool recertifies whoever makes it; the section 06 summary and build standard are qualified to match the narrowed triggers (I2);
- the generic design view sends affected changes to re-tests before the adoption decision (I3);
- the section 06 post-release Quality row points to section 11 test runs (I4);
- the evaluation record keeps the post or logged, triage, evaluate, and decision dates that the process targets use (U1);
- the data model announces changes first seen at rollout as soon as they are decided (I5);
- the evaluation record status follows outcome-based transitions (I6).

Sixteenth analysis pass (2026-11-25):
- a recorded pilot pauses the decision clock from its start to its end, including the extension; early observation doesn't, and a pilot that can't end before the change reaches users needs the pre-emptive options first (I1);
- the evaluation record reaches a decision without a pilot on a pilot skip, a fail that leads to decline or defer, or a change announced ahead without a scoping control; early observation comes before the decision only for launch-day changes and changes first seen at rollout (I2).

Seventeenth analysis pass (2026-11-25):
- the generic design view, D-11-01, and D-11-02 show the direct path to a decision without a pilot and when early observation runs (I1);
- only unconfirmed evidence on a blocking criterion forces decline or accept and prepare; a non-blocking criterion can be adopted with a condition to confirm it within 90 days (A1);
- section 07 `measuring-adoption.md` links section 11 for Frontier pilots and announcement timing (I2).

Eighteenth analysis pass (2026-11-25):
- a change without a scoping control that can be turned off tenant-wide has the options adopt, adopt with conditions, defer, or decline; otherwise accept and prepare (I1);
- showback is automated from Production on the beta Copilot Cost Management API, and a generally available API is the trigger to migrate (I2).

Cross-section edits stay minimal (FR-001, research R13):
- all 25 deferred entries that point to section 11 resolved or re-pointed, and the matching contributing rows;
- links from pages that rely on section 11 to the page that now covers their topic;
- section 10: "placeholder" removed from `roadmap-planning.md` and diagram D-10-12; two testable definitions ("continuous evaluation", "model-change regression") added to `stage-criteria.md` under the criteria change control;
- section 09: a GOV-O measure (changes announced ahead decided before they reach users, 95%) and a QUA-L measure (re-tests passed after Microsoft changes, in two threshold rows) in `kpi-catalog.md` and `targets-and-thresholds.md`;
- section 06: the vendor notice clause in the vendor review questionnaire, with a section 04 exception where a vendor won't commit to 30 days' notice; the recertification triggers for model, connector or MCP server, and host narrowed to the owner's own changes, with tool changes kept as a trigger; the testing and operations summary, the build standard, the post-release Quality row, and threat scenario 8 aligned;
- section 04: the "Feature revalidation" row in `monitoring-and-improvement.md` aligned with the two revalidation levels, together with the revalidation checklist introduction and the move of its Product Terms item;
- the title "Continuous evaluation and improvement" in `docs/README.md`, the contributing guide, and the link text that names section 11;
- the appendix registers (glossary terms, sources S-496 to S-531 and refreshed notes, diagram index, decision records from DR-118, traceability, revalidation checklist).

No validator change is needed.

## Technical Context

**Language/Version**: Markdown (GFM), Mermaid, draw.io (`.drawio.svg`, uncompressed XML), PowerShell 7+ for validation

**Primary Dependencies**: None at runtime. Authoring aids: the draw.io VS Code extension and the session-local reference diagram helper (`gen_reference.py`, not committed)

**Storage**: Files in the Git repository; icon sets in the ignored `docs/assets/icons/` (Azure, Microsoft Entra, Microsoft 365, Power Platform)

**Testing**: `tools/validate-docs.ps1` (unchanged) plus the reader tests in [quickstart.md](./quickstart.md)

**Target Platform**: GitHub rendering of Markdown, Mermaid, and SVG

**Project Type**: Documentation set

**Performance Goals**: N/A for the documentation. Reader goals come from the spec (SC-001 to SC-011), for example a change taken from intake to a decision path in 30 minutes and a test pack defined in 30 minutes.

**Constraints**:
- Copilot Studio appears only as a scope statement.
- Commercial cloud is assumed; government and sovereign cloud differences are caveats.
- Official icons only, unmodified and never committed.
- About 400–900 words per page; going over requires a `length-justification`.
- The folder name `11-continuous-evaluation` is kept; the title changes to "Continuous evaluation and improvement".
- One home per topic. Section 11 is the single home of change intake and triage, the evaluation record and criteria, pilots, adoption decisions and follow-through, test packs, model evaluation and selection, the automation catalog, detection rule categories, process targets, and the revalidation process. It links section 03 (licensing, spending policies, showback), 04 (decision rights, forums, risk tiers, decision times, exceptions, recertification), 05 (control baseline, threat protection, incident severities, compliance and privacy), 06 (pre-release tests, recertification triggers, release pipeline, vendor review), 07 (Frontier subset, communication templates, training, support), 08 (ITSM intake automation, hosting, integration patterns, test environment), 09 (KPI definitions, thresholds, review cadence, measurement privacy), and 10 (release audiences, capability unlock table, change tests, targeted re-checks, stage criteria).
- Third-party systems are named by category only; the evaluation record store, test tool, automation tool, and SIEM are the organization's choice.
- No customer data, tenant identifiers, real dates, personal data, red-team prompt content, or detection query content; examples use placeholders.

**Scale/Scope**:
- 10 pages in section 11 (1 rewritten, 9 new).
- 20 diagrams (10 generic, 10 product-specific).
- Minimal edits to sections 01, 03, 04, 05, 06, 07, 08, 09, 10, the contributing guide, the README, and the appendix.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.2.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Every step names the Microsoft product feature that realizes it: Message center and its Graph API, the Microsoft Copilot Roadmap RSS and release communications MCP server, release preferences and Frontier, Copilot settings, spending policies and model templates, Agent 365 registries, availability, block, and observability, Purview audit, DSPM, and DLP, Entra groups and Conditional Access, Microsoft Foundry evaluators and the Evaluations CLI, Defender and Sentinel connectors. Every automation row names its API, status, and permission, or points to the section that does (the Message center intake: section 08). | Pass |
| II. Visual-first, two tiers, official icons, editable sources | Each page has a Mermaid diagram and a reference-style `.drawio.svg`; official icons only; gaps use labeled neutral shapes (research R12). This plan carries the design views the workflow gate requires: a generic Mermaid view, the product-specific view D-11-02 (linked; produced by T037), and a traceability view ([Design Views](#design-views)); the spec, plan, and docs are approved together in the pull request, and T042 holds the pull request while the D-11-02 link fails (analysis decision 2026-11-25, fifteenth pass). | Pass at approval (D-11-02 produced by T037; link checked by T042) |
| III. Layered, consistent views and traceability | The overview shows the context; intake, criteria, pilots, decisions, and process show the logical operating model; quality, model evaluation, automation, and detection show the physical Microsoft services. Risk tiers, forums, KPI ids, release audiences, and roles stay identical across sections; new terms go to the glossary; traceability rows gain section 11. | Pass |
| IV. Secure, governed, compliant by design | New models, providers, agents, and tools stay off until evaluated where a control exists; blocking criteria and security categories at 100%; red-team sets by category only, restricted and labeled; restricted record part; emergency switch-off; vendor notice clause; group-level pilot feedback with deletion of per-user feedback; detection categories mapped to section 05 incident response; preview tools never the only High-tier security control. | Pass |
| V. Scalable, phased, measurable | Impact-based test selection, depth by tier, shared templates; automation timing by stage; process targets with two section 09 KPIs; prioritization when the backlog exceeds capacity; concurrent pilot limit. | Pass |
| Source accuracy, naming, decision records | Claims verified on Learn on 2026-11-24 ([research.md](./research.md)); decision records cover the defaults, the title change, the section 09 and 10 targeted changes, and register refreshes. | Pass |
| Accessibility and confidentiality | Alt text, Steps lists, grayscale legibility; accessibility criterion and test category; placeholders only. | Pass |
| Conventional Commits and PR compliance check | Applied to commits and the PR. | Pass |

No violations. Complexity Tracking is not required.

**Post-design re-check (after Phase 1)**: Pass.
- The page contract reuses the 009 page contract with section 11 values; the artifact formats keep tables short (one row per criterion, option, category, or task).
- The data model reuses the section 04 risk tiers, forums, and decision times, the section 07 Frontier subset and announcements, the section 09 KPI ids and privacy rules, and the section 10 change tests and release audiences instead of defining new ones.
- Microsoft facts, North Star defaults, and the organization's choices are labeled separately.
- Where Microsoft documentation is silent or inconsistent, the pages say so with the verification date (research "Gaps" and "Inconsistencies").
- No NEEDS CLARIFICATION remains in the Technical Context.
- The workflow gate is met at approval, which is the pull request that approves the spec, plan, and docs together: the Design Views section holds a generic view, the linked product-specific view D-11-02 (produced by T037; T042 holds the pull request while its link fails), and a traceability view (analysis decision 2026-11-25, eighth pass; analysis decision 2026-11-25, fifteenth pass).

## Design Views

Added under the constitution's workflow gate ("A specification or plan MUST NOT be approved unless it includes the diagrams required by Principle II and a traceability view required by Principle III"; analysis decision 2026-11-25, eighth pass).

### Generic design view: continuous evaluation and improvement

**Tier**: generic

```mermaid
flowchart LR
  SRC["Microsoft and vendor change sources<br/>(Roadmap, Message center, release notes,<br/>service descriptions, vendor notices)"] --> CI["Change intake<br/>change-intake.md"]
  CI --> EC["Evaluation criteria<br/>evaluation-criteria.md"]
  EC --> PL["Pilot, or early observation for launch-day changes<br/>pilots-and-release-timing.md"]
  PL --> AD["Adoption decision and follow-through<br/>adoption-decisions.md"]
  EC -->|"no pilot before the decision"| AD
  CI --> ME["Model and provider evaluation<br/>model-evaluation.md"]
  ME --> AD
  CI -->|"change touches agent dependencies"| QE["Test packs and re-tests<br/>quality-evaluation.md"]
  QE -->|"re-test results"| AD
  AD --> S10["Section 10: roadmap, capability unlocks,<br/>targeted re-checks"]
  AD --> PC["Process and currency<br/>process-and-currency.md"]
  QE --> PC
  PC --> S09["Section 09: GOV-O and QUA-L measures"]
  AC["Automation catalog<br/>automation-catalog.md"] -.-> CI
  DR["Detection rules<br/>detection-rules.md"] -.-> AD
```

**Legend**: Rectangles are section 11 pages or the sections they hand off to; solid arrows are the flow of a change; dashed arrows are supporting inputs.

**Caption**: Supports the decision on how section 11 is split into pages and how a change moves from intake to decision, re-test, and hand-off.

**Description**: Microsoft and vendor change sources feed change intake, which triages each change into the evaluation criteria; a pilot, or early observation for a launch-day change or one first seen at rollout, leads to the adoption decision, and other changes reach the decision without a pilot (pilot skipped, a fail that leads to decline or defer, or a change announced ahead without a scoping control, which is observed during rollout as follow-through); the decision leads to its follow-through; model and provider changes join the same decision path; a change that touches the dependencies of the organization's agents and extensions starts re-tests, whose results feed the adoption decision before it is applied; decisions hand off to section 10, and process measures and North Star currency report to section 09; the automation catalog supports intake, and detection rules feed decisions on harmful features.

### Product-specific design view

**Tier**: product-specific

The product-specific view is D-11-02, "Evaluation landscape in Microsoft products": [evaluation-landscape.drawio.svg](../../docs/11-continuous-evaluation/diagrams/evaluation-landscape.drawio.svg). T037 produces it, and T042 holds the pull request, which approves the spec, plan, and docs together, while this link fails. It shows Microsoft release information (Microsoft Copilot Roadmap, Message center, release notes), the Microsoft 365 tenant (Microsoft 365 admin center with Copilot settings, Frontier, release preferences, spending policies, and model templates; Microsoft Agent 365; Microsoft Purview; Microsoft Entra ID), Microsoft Foundry evaluators in the organization's Azure subscription, and the program records (evaluation record, deciding forum, Frontier subset, test packs, North Star pages), with official icons where they exist.

### Traceability view

| Requirements | Page | Diagrams | Microsoft products realizing it |
|---|---|---|---|
| FR-007, FR-008 | `change-intake.md` | D-11-03, D-11-04 | Microsoft Copilot Roadmap (RSS, release communications MCP server), Message center and its Graph API, release notes, Microsoft Agent 365 registry, service health |
| FR-009, FR-010 | `evaluation-criteria.md` | D-11-05, D-11-06 | Microsoft Purview audit and DLP, Microsoft Agent 365 registries, Microsoft Entra Conditional Access, admin center cost management |
| FR-011, FR-012 | `pilots-and-release-timing.md` | D-11-07, D-11-08 | Frontier, release preferences, Microsoft Entra groups, spending policies and model templates, agent availability |
| FR-013 to FR-015, FR-020 | `adoption-decisions.md` | D-11-09, D-11-10 | Admin center settings, Microsoft Agent 365 availability and block, Microsoft Purview policies, Microsoft Entra groups and Conditional Access |
| FR-016, FR-017, FR-020 | `quality-evaluation.md` | D-11-11, D-11-12 | Microsoft 365 Copilot Evaluations CLI, Work IQ Dev Tools, Microsoft Foundry evaluators and AI Red Teaming Agent, Microsoft Agent 365 observability |
| FR-018, FR-019 | `model-evaluation.md` | D-11-13, D-11-14 | AI providers setting, Cowork model templates, Foundry Models, Azure OpenAI |
| FR-022 | `automation-catalog.md` | D-11-15, D-11-16 | Microsoft Graph usage reports and group membership, Microsoft Entra ID Governance lifecycle workflows, Cost Management, Agent 365 Package Management API |
| FR-027 | `detection-rules.md` | D-11-17, D-11-18 | Microsoft Purview, Microsoft Defender XDR, Microsoft Agent 365 risk signals, Microsoft Entra ID Protection for agents, Microsoft Sentinel, Microsoft Defender for Cloud |
| FR-021, FR-023 | `process-and-currency.md` | D-11-19, D-11-20 | Section 09 measures; Microsoft Learn for revalidation |
| FR-001 to FR-006, FR-024 to FR-026 | `index.md` and cross-section edits | D-11-01, D-11-02 | Microsoft 365 admin center, Microsoft Agent 365, Microsoft Purview, Microsoft Entra, Microsoft Foundry |

The component-level traceability stays in `docs/12-appendix/traceability.md` (Control plane and Observability rows, updated in T040).

## Project Structure

### Documentation (this feature)

```text
specs/010-continuous-evaluation/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── evaluation-page.md        # Page contract (front matter, rules, default homes, length)
│   └── evaluation-artifacts.md   # Table formats: reading path, roles, sources, triage, record and criteria, scoring rules, scoping controls, pilot plan, decision options, follow-through, test pack, model checks, automation catalog, detection categories, process targets, revalidation
├── checklists/
│   └── requirements.md
└── tasks.md                      # Created by /speckit-tasks
```

### Source Code (repository root)

```text
docs/
├── 11-continuous-evaluation/
│   ├── index.md                        # Rewritten overview: two loops, platforms, reading path, roles
│   ├── change-intake.md                # New: sources, early signal, triage, record identity, vendor notices (US1)
│   ├── evaluation-criteria.md          # New: record template, criteria, scoring, access, retention (US1)
│   ├── pilots-and-release-timing.md    # New: scoping controls, pilots, release timing, freezes (US2)
│   ├── adoption-decisions.md           # New: options, decision makers, conditions, off until evaluated, follow-through, hand-offs (US1, US2, US5)
│   ├── quality-evaluation.md           # New: test packs, thresholds, cadence, red-team handling, tooling, costs (US3)
│   ├── model-evaluation.md             # New: model and provider changes, model templates, approved model list (US4)
│   ├── automation-catalog.md           # New: deferred program tasks with APIs, status, and stages (US6)
│   ├── detection-rules.md              # New: detection rule categories, sources, ownership (US6)
│   ├── process-and-currency.md         # New: process targets, prioritization, revalidation (US5, US6)
│   └── diagrams/                       # 10 reference-style .drawio.svg (feature-intake.drawio.svg deleted)
├── 01-vision-and-scope/index.md                                                                        # Section 11 link text
├── 03-licensing-and-cost/index.md, license-lifecycle.md                                                  # Deferred entries resolved
├── 04-governance-operating-model/monitoring-and-improvement.md   # Feature revalidation row aligned with the two revalidation levels
├── 05-security-compliance-responsible-ai/agent-and-extension-security.md, threat-protection.md           # Deferred entries resolved
├── 06-extensibility/index.md, build-standard.md, extension-types.md, extension-threat-model.md, release-pipeline.md, testing-and-operations.md   # Deferred entries resolved; vendor notice clause; recertification triggers narrowed; summary, build standard, and Quality signal row aligned; threat scenario 8 detection
├── 07-adoption-change/index.md, champions-and-community.md, communication-templates.md, measuring-adoption.md, support-and-feedback.md   # Deferred entries resolved; link text
├── 08-integration-workflows/index.md, hosting-architecture.md, integration-patterns.md, itsm-integration.md   # Deferred entries resolved; link text
├── 09-measurement-kpis/index.md, kpi-catalog.md, measurement-data-foundation.md, reviews-and-actions.md, targets-and-thresholds.md, value-measurement.md   # Deferred entries resolved; GOV-O and QUA-L measures; decision tags removed
├── 10-roadmap-maturity/index.md, capabilities-and-controls.md, evidence-packs.md, roadmap-planning.md, stage-criteria.md, sustain-and-revert.md   # Deferred entries resolved; placeholder removed (page and D-10-12); testable definitions
├── README.md                                                                                             # Section 11 title and purpose in the section table and topic lookup
├── contributing.md                                                                                       # Topic lookup, follow-up topics, section 11 title
└── 12-appendix/
    ├── glossary.md                  # Evaluation terms; updated "Evaluation record"
    ├── source-register.md           # S-496 to S-531; refreshed notes for changed pages
    ├── diagram-index.md             # D-11-01 … D-11-20
    ├── decision-log.md              # New decision records from DR-118
    ├── traceability.md              # Section 11 in Control plane and Observability
    └── revalidation-checklist.md    # Continuous evaluation items from research Gaps and Inconsistencies; introduction aligned with the two revalidation levels
```

**Structure Decision**: Keep the foundation layout and folder name. Deepen section 11 with flat pages in its folder, one reader question per page (research R1). Cross-section content goes only where its single home already is (research R13).

## Complexity Tracking

No constitution violations; nothing to justify.
