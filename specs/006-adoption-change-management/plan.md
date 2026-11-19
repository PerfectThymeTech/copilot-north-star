# Implementation Plan: Adoption and Change Management

**Branch**: `006-adoption-change-management` | **Date**: 2026-11-19 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/006-adoption-change-management/spec.md`

## Summary

Deepen section 07 (`docs/07-adoption-change`) into the single home for how the organization moves people from access to sustained, valuable use of Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork:
- Rewrite the section overview with a reading path, the adoption model at a glance, and the program scope (a light Copilot Chat track for everyone from the Controlled pilot stage once Conditional Access covers all employees, otherwise from Production; the full wave program for Premium and Cowork users, ending with the organization-wide launch).
- Add eight pages:
  - adoption strategy and waves (strategy outline, wave plan, readiness checklist, wave calendar, organization-wide launch, 300-user worked example)
  - personas and scenarios (adoption view of the section 03 and 06 personas, scenarios per host, approved agents)
  - training curriculum (tracks by role and entitlement, Cowork module gate, Premium onboarding, manager briefing)
  - champions and community (champion program, Frontier subset, Viva Engage community, maker community)
  - change management (stakeholder map, sponsors and managers, concerns, works council examples, communication calendar, progress reporting)
  - communication templates (launch, invitation, weekly tip, 30-day notice with re-enablement offer, 60-day reclamation notice, adopted-feature announcement, manager briefing)
  - support and feedback (support tiers and targets, knowledge base, feedback triage, in-product feedback policies linked to the section 05 defaults)
  - measuring and sustaining adoption (signals and privacy, reinforcement, re-enablement, continuous learning, Agent 365 and Purview signals, stage evidence)

Every page carries a generic Mermaid diagram and a product-specific diagram in the reference-architecture style of sections 03 to 06 (18 diagrams, D-07-01 to D-07-18; the existing D-07-01 and D-07-02 are replaced and `adoption-enablers.drawio.svg` is deleted). Product diagrams use official Microsoft 365 generic glyphs, Microsoft Entra, Azure, and Microsoft Agent 365 icons; products without an official icon in these sets use labeled neutral shapes (research R11).

North Star defaults from the clarifications are labeled "North Star default, adjustable" on one home page each:
- program scope (Copilot Chat light track from the Controlled pilot stage once the section 05 Identity and access controls cover all employees, otherwise from Production; full program for Premium and Cowork);
- wave sizes and durations, and the organization-wide launch (final wave for the remaining Premium and Cowork users) and its condition (pilot plus at least one standard wave closed; stable kit);
- manager briefing as a readiness criterion (at least 80% briefed);
- progress reporting rhythm (monthly report, quarterly AI council summary, wave-close summary);
- organizational message roles (program lead Writer, platform owner Approver, cost owner signs off notices);
- Cowork module before Cowork access; Premium onboarding within two weeks; Copilot Academy available to all users;
- champion ratio, time, and recognition; Frontier subset of champions (default named audience of the section 11 Pilot step);
- support response targets;
- in-product feedback settings, homed as one row in the section 05 control baseline settings table (surveys on, Microsoft follow-up off; deviates from Microsoft's recommendation to enable content samples; research R9);
- group-level reporting with a minimum group size, and the admin report name concealment kept on unless a privacy assessment (and works council consultation where required) approves identifiable reports for the section 03 license review, with a group-level fallback when they are not, whose license-decision rule lives in section 03 (research R10);
- re-enablement offer at the 30-day review, delivered by a custom organizational message to inactive Copilot users.

Cross-section edits stay minimal:
- extended ADO-L, ADO-O, VAL-L, and VAL-O definitions in section 09;
- an "Adoption evidence:" clause per stage in section 10;
- one in-product feedback row in the section 05 control baseline settings table;
- the Frontier subset named as the default audience in the section 11 Pilot row;
- a report name concealment note and the group-level license-decision rule on the section 03 license lifecycle page;
- re-pointed deferred entries in sections 03, 06, 10, and 11, and the contributing follow-up topics.

Microsoft's adoption guidance uses different phase models on different pages; the four User Enablement Guide phases structure each wave (research R3). Microsoft documents no champion ratio, so the ratio is a labeled North Star default (research R7). No validator change is needed.

## Technical Context

**Language/Version**: Markdown (GFM), Mermaid, draw.io (`.drawio.svg`, uncompressed XML), PowerShell 7+ for validation

**Primary Dependencies**: None at runtime. Authoring aids: the draw.io VS Code extension and the session-local reference diagram helper (`gen_reference.py`, not committed)

**Storage**: Files in the Git repository; icon sets in the ignored `docs/assets/icons/`

**Testing**: `tools/validate-docs.ps1` (unchanged) plus the reader tests in [quickstart.md](./quickstart.md)

**Target Platform**: GitHub rendering of Markdown, Mermaid, and SVG

**Project Type**: Documentation set

**Performance Goals**: N/A. Reader goals from the spec (SC-001 to SC-011), for example a five-business-unit wave plan in 30 minutes and the right page found in 5 minutes.

**Constraints**:
- Copilot Studio appears only as a scope statement.
- Commercial cloud is assumed.
- Official icons only, unmodified and never committed.
- About 400–900 words per page; going over requires a `length-justification`.
- The folder name `07-adoption-change` is kept.
- One home per topic: personas, entitlements, and license review in 03; roles and decision rights in 04; acceptable use, responsible AI, data handling, and incident response in 05; maker personas and the extension catalog in 06; KPI definitions in 09; stage gates in 10; feature evaluation in 11. Section 07 links instead of restating.
- Templates use placeholders only; no personal data. Works council and privacy content is examples only, not legal advice.

**Scale/Scope**:
- 9 pages in section 07 (1 rewritten, 8 new).
- 18 diagrams (9 generic, 9 product-specific).
- Minimal edits to sections 03, 06, 09, 10, 11 and the appendix.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.2.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Every adoption activity names the Microsoft capability, owner, cadence, license, and status (for example the Copilot Dashboard, admin center reports, Viva Engage, Cloud Policy feedback settings, Frontier). | Pass |
| II. Visual-first, two tiers, official icons, editable sources | Each page has a Mermaid and a reference-style `.drawio.svg`; only official icons; icon gaps use labeled neutral shapes (research R11). | Pass |
| III. Layered, consistent views and traceability | Personas and roles reuse sections 03, 04, and 06; new terms go to the glossary (adoption wave, organization-wide launch, Copilot Chat light track, re-enablement offer, champion Frontier subset); the Adoption and enablement and Users and personas traceability rows are updated. | Pass |
| IV. Secure, governed, compliant by design | Light track opens only once Conditional Access covers all employees who can reach Copilot Chat (otherwise at Production); group-level reporting with a minimum group size, in-product feedback without content samples, responsible use training before Cowork access, incident routing to section 05, works council examples. | Pass |
| V. Scalable, phased, measurable | Wave model and organization-wide launch; "Adoption evidence:" per stage (section 10); ADO and VAL KPIs extended (section 09). | Pass |
| Source accuracy, naming, decision records | Claims verified on Learn on 2026-11-19 ([research.md](./research.md)); decision records from DR-076 cover the North Star adoption defaults, reporting privacy, feedback settings, the Frontier subset, and content placement. | Pass |
| Accessibility and confidentiality | Alt text, Steps lists, grayscale legibility; templates with placeholders only; accessibility and language formats considered in training. | Pass |
| Conventional Commits and PR compliance check | Applied to commits and the PR. | Pass |

No violations. Complexity Tracking is not required.

**Post-design re-check (after Phase 1)**: Pass.
- The page contract reuses the 002 subpage and reference diagram contracts and the 003 length rule.
- The data model links personas, license review, and stage gates to their single homes instead of restating them.
- Microsoft defaults that differ from the North Star defaults (for example feedback content samples on by default) are stated explicitly with the deviation and rationale.

## Project Structure

### Documentation (this feature)

```text
specs/006-adoption-change-management/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── adoption-page.md         # Page contract (front matter, rules, length)
│   └── adoption-artifacts.md    # Table formats: strategy, waves, readiness, calendar, personas, curriculum, champions, community, stakeholders, communications, progress reports, support, feedback, signals
├── checklists/
│   └── requirements.md
└── tasks.md                     # Created by /speckit-tasks
```

### Source Code (repository root)

```text
docs/
├── 07-adoption-change/
│   ├── index.md                          # Rewritten overview, reading path, adoption model, program scope
│   ├── adoption-strategy.md              # New: strategy outline, waves, readiness, calendar, organization-wide launch
│   ├── personas-and-scenarios.md         # New: adoption view of personas, scenarios per host, approved agents
│   ├── training-curriculum.md            # New: tracks by role and entitlement, gates, Microsoft learning resources
│   ├── champions-and-community.md        # New: champion program, Frontier subset, community channels
│   ├── change-management.md              # New: stakeholders, sponsors and managers, concerns, works council examples, calendar, progress reporting
│   ├── communication-templates.md        # New: message templates with placeholders
│   ├── support-and-feedback.md           # New: support tiers and targets, knowledge base, feedback triage, feedback policies (defaults in 05)
│   ├── measuring-adoption.md             # New: signals and privacy, reinforcement, re-enablement, continuous learning, stage evidence
│   └── diagrams/                         # 9 reference-style .drawio.svg (adoption-enablers.drawio.svg deleted)
├── 03-licensing-and-cost/*.md            # Deferred persona catalog and notification template entries re-pointed; concealment note
├── 05-security-compliance-responsible-ai/control-baseline.md  # In-product feedback defaults row
├── 06-extensibility/maker-enablement.md  # Deferred maker curriculum and community entry re-pointed
├── 09-measurement-kpis/index.md          # ADO-L, ADO-O, VAL-L, VAL-O extended
├── 10-roadmap-maturity/index.md          # "Adoption evidence:" per stage; calendar deferred entry re-pointed
├── 11-continuous-evaluation/index.md     # Communication templates deferred entry re-pointed; Pilot row names the Frontier subset
├── contributing.md, README.md            # Topic lookup, follow-up topics, section 07 purpose
└── 12-appendix/
    ├── glossary.md                       # Adoption terms
    ├── source-register.md                # S-145 to S-159, S-161, S-162, then S-279 onward
    ├── diagram-index.md                  # D-07-01 … D-07-18
    ├── decision-log.md                   # New decision records from DR-076
    ├── traceability.md                   # Adoption and enablement products
    └── revalidation-checklist.md         # Adoption items
```

**Structure Decision**: Keep the foundation layout and folder name. Deepen section 07 with flat pages in its folder, one or two per user story (research R1). Cross-section content goes only where its single home already is (research R12).

## Complexity Tracking

No constitution violations; nothing to justify.
