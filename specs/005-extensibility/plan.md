# Implementation Plan: Extensibility

**Branch**: `005-extensibility` | **Date**: 2026-11-18 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/005-extensibility/spec.md`

## Summary

Deepen section 06 into the single home for how the organization extends Microsoft 365 Copilot and Copilot Cowork:
- Rewrite the section overview with a reading path, the extension landscape (skills, plugins, connectors and actions, agents), and the end-to-end extension lifecycle.
- Add eight pages:
  - extension types (choice guide including custom-engine agents)
  - build standard (skills, plugins, declarative agents, manifests, secrets, versioning)
  - release pipeline (source control, validation, packaging, environments, approval, rollback)
  - connectors and actions (synced and federated Copilot connectors, MCP hosting, API plugins, authentication, confirmation)
  - extension threat model (threat scenarios, mitigations by tier, red-team depth, vendor review questionnaire)
  - publishing and catalog (publishing paths, registries plus governance record, user-managed extensions, retirement)
  - testing and operations (pre-release tests by tier, monitoring signals, recertification triggers)
  - maker enablement (personas, templates, community, reuse)

Every page carries a generic Mermaid diagram and a product-specific diagram in the reference-architecture style of sections 03 to 05 (18 diagrams, D-06-01 to D-06-18; the existing D-06-01 to D-06-03 are replaced and `extension-landscape.drawio.svg` is deleted). Product diagrams use official Microsoft 365, Microsoft Entra, Azure, and Microsoft Agent 365 icons. Skills, plugins, declarative agents, Copilot Cowork, and Microsoft Purview have no official icon and use labeled neutral shapes (research R11).

North Star defaults from the clarifications are labeled "North Star default, adjustable":
- maker personas and the tiers each may build;
- MCP hosting by tier;
- pipeline required for Medium and High extensions published to the organization (platform team shared pipeline for business makers); personal and user-shared extensions user-managed;
- Agent Builder sharing limited to trained business makers until the Scale stage;
- registries plus a governance record as the catalog;
- red-team depth by tier;
- custom-engine agents never below Medium;
- user-managed extensions (personal skills, plugins and Agent Builder agents shared with specific people) controlled after sharing; publishing to the organization is the only controlled path;
- 30-day retirement notice.

Cross-section edits stay minimal:
- extended REU-L and REU-O definitions in section 09;
- an "Extensibility evidence:" clause per stage in section 10;
- re-pointed deferred entries in sections 05 and 08.

Learn conflicts (Work IQ Dev Tools status, federated connector write support, Agent Builder naming) are stated on the pages with the verification date (research R2, R5). No validator change is needed.

## Technical Context

**Language/Version**: Markdown (GFM), Mermaid, draw.io (`.drawio.svg`, uncompressed XML), PowerShell 7+ for validation

**Primary Dependencies**: None at runtime. Authoring aids: the draw.io VS Code extension and the session-local reference diagram helper (`gen_reference.py`, not committed)

**Storage**: Files in the Git repository; icon sets in the ignored `docs/assets/icons/`

**Testing**: `tools/validate-docs.ps1` (unchanged) plus the reader tests in [quickstart.md](./quickstart.md)

**Target Platform**: GitHub rendering of Markdown, Mermaid, and SVG

**Project Type**: Documentation set

**Performance Goals**: N/A. Reader goals from the spec (SC-001 to SC-010), for example correct extension type for 9 of 10 sample requests, a complete build plan, and the right page found in 5 minutes.

**Constraints**:
- Copilot Studio appears only as a scope statement.
- Commercial cloud is assumed.
- Official icons only, unmodified and never committed.
- About 400–900 words per page; going over requires a `length-justification`.
- One home per topic: licensing and cost in 03; tiers, approvers, and recertification in 04; security controls, Entra Agent ID, and incident response in 05. Section 06 links instead of restating.
- Azure hosting of custom-engine agents and MCP servers is shown as an organizational choice and otherwise deferred.
- Code samples stay short (manifest fragments and folder trees); no full projects.

**Scale/Scope**:
- 9 pages in section 06 (1 rewritten, 8 new).
- 18 diagrams (9 generic, 9 product-specific).
- Minimal edits to sections 05, 08, 09, 10 and the appendix.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.2.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Every extension type, pattern, and pipeline stage names the Microsoft tool, manifest version, admin surface, owner, tier, and status; manifest fragments and limits are cited. | Pass |
| II. Visual-first, two tiers, official icons, editable sources | Each page has a Mermaid and a reference-style `.drawio.svg`. Only official icons are used; extensibility icon gaps use labeled neutral shapes (research R11). | Pass |
| III. Layered, consistent views and traceability | New or updated glossary terms (T003): plugin, declarative agent, custom-engine agent, Plugins page, agent action, remote MCP server, Work IQ Dev Tools, governance record, maker persona, vendor review, user-managed extension. The Extensibility layer traceability row is updated; no new components. | Pass |
| IV. Secure, governed, compliant by design | Threat model with mitigations by tier, red-team depth, vendor review, vault-stored credentials, confirmation for data-modifying tools, publisher category controls, and retirement; security configuration links to section 05. | Pass |
| V. Scalable, phased, measurable | Pipeline and catalog scale extension delivery; "Extensibility evidence:" per stage gate (section 10); REU-L and REU-O extended (section 09). | Pass |
| Source accuracy, naming, decision records | Claims verified on Learn on 2026-11-18 ([research.md](./research.md)) and cited with dates; conflicts stated. Decision records from DR-065 (T005, T037) cover the plugin terminology and Plugins page, Work IQ Dev Tools as default tooling with the status conflict, North Star extensibility defaults (maker personas, MCP hosting, pipeline by tier, red-team depth, custom-engine minimum tier, retirement notice), the catalog model, publishing to the organization as the only controlled path (user-managed extensions as a known product gap), Agent Builder sharing, licensing of catalog and tool controls, federated connector write tools, source id overflow, content placement and diagram replacement, and superseding DR-036. | Pass |
| Accessibility and confidentiality | Alt text, Steps lists, grayscale legibility; no customer or tenant data; sample manifests use placeholder values only. | Pass |
| Conventional Commits and PR compliance check | Applied to commits and the PR. | Pass |

No violations. Complexity Tracking is not required.

**Post-design re-check (after Phase 1)**: Pass.
- The page contract reuses the 002 subpage and reference diagram contracts and the 003 length rule.
- The data model links tiers, approvers, and security controls to sections 04 and 05 instead of restating them.
- Documented platform gaps (no package rollback, no tenant switch for user sharing, a single skill can't be blocked, owner and version missing from the Tools registry) are stated with the compensating North Star practice.

## Project Structure

### Documentation (this feature)

```text
specs/005-extensibility/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── extensibility-page.md        # Page contract (front matter, rules, length)
│   └── extensibility-artifacts.md   # Table formats: types, manifests, pipeline, patterns, MCP hosting, threats, vendor review, catalog, tests, personas
├── checklists/
│   └── requirements.md
└── tasks.md                         # Created by /speckit-tasks
```

### Source Code (repository root)

```text
docs/
├── 06-extensibility/
│   ├── index.md                     # Rewritten overview, reading path, extension landscape, lifecycle
│   ├── extension-types.md           # New: comparison, decision path, hosts and limits, custom-engine agents
│   ├── build-standard.md            # New: skill, plugin, and declarative agent authoring rules, manifests, secrets, versioning
│   ├── release-pipeline.md          # New: source control, validation, packaging, environments, approval, rollback
│   ├── connectors-and-actions.md    # New: connector patterns, MCP hosting, API plugins, authentication, confirmation
│   ├── extension-threat-model.md    # New: threat scenarios, mitigations by tier, red-team depth, vendor review
│   ├── publishing-and-catalog.md    # New: publishing paths, catalog record, user-shared plugins, retirement
│   ├── testing-and-operations.md    # New: tests by tier, monitoring signals, recertification triggers
│   ├── maker-enablement.md          # New: personas, templates, community, reuse
│   └── diagrams/                    # 9 reference-style .drawio.svg (existing extension-landscape.drawio.svg, D-06-03, deleted)
├── 05-security-compliance-responsible-ai/*.md   # Threat model and vendor review deferred entries re-pointed
├── 08-integration-workflows/index.md            # Build and publish mechanics deferred entry re-pointed
├── 09-measurement-kpis/index.md                 # REU-L and REU-O extended
├── 10-roadmap-maturity/index.md                 # "Extensibility evidence:" per stage
├── contributing.md, README.md                   # Topic lookup, follow-up topics, section 06 purpose
└── 12-appendix/
    ├── glossary.md                  # Extensibility terms
    ├── source-register.md           # S-129, S-134, S-135, S-137 to S-139, S-250 onward
    ├── diagram-index.md             # D-06-01 … D-06-18
    ├── decision-log.md              # New decision records from DR-065
    ├── traceability.md              # Extensibility layer products
    └── revalidation-checklist.md    # Extensibility items (tool status, manifest versions, conflicts)
```

**Structure Decision**: Keep the foundation layout. Deepen section 06 with flat pages in its folder, one or two per user story (research R1). Cross-section content goes only where its single home already is (research R12).

## Complexity Tracking

No constitution violations; nothing to justify.
