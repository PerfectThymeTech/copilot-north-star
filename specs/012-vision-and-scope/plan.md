# Implementation Plan: Vision and Scope

**Branch**: `012-vision-and-scope` | **Date**: 2026-11-26 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `specs/012-vision-and-scope/spec.md`

## Summary

Rewrite section 01 (`docs/01-vision-and-scope/index.md`) as the front door of the North Star. It is one page that catches every stakeholder and orients them in minutes:
- the vision;
- the case for change;
- five outcome-based strategic objectives;
- six guiding principles;
- who benefits and where each role starts;
- the scope and how to use the North Star;
- the journey through the five maturity stages and who steers it.

It is aligned with the final sections 02 to 11 and links them instead of restating them. The current page is a placeholder, and all of it is replaced. Copilot Studio stays out of scope; the commercial cloud and one production tenant are assumed.

### Page and visuals

- One page, about 1,600 words by the validator's count (at most 1,700), with a `length-justification` and a word budget per block (research R1).
- **Order**:
  - the hero illustration under the H1;
  - the Summary: vision sentence, elaboration, five objectives, scope;
  - "Purpose and audience" as prose;
  - "Key considerations": case for change → early poster image → objectives with the goal-mapping chain → principles → stakeholder groups with the "outcomes for people" illustration → scope and boundaries with "How to use this North Star" → journey with its illustration, and steering.
- **Diagrams**:
  - D-01-01 "From vision to outcomes", generic Mermaid;
  - D-01-02 "Vision on a page", a reference-style poster with official icons and labeled neutral shapes, whose caption links D-02-17.

  The old D-01-01 and D-01-02 are replaced, and `north-star-scope.drawio.svg` is deleted (research R10).
- **Illustrations**: three, made with the DR-136 method, each with its own motif:
  - destination (hero);
  - path (a voyage past four lighthouses, distinct from section 02's rising path);
  - people benefiting (outcomes) (research R11).

### Decisions

Clarification decisions (spec, 2026-11-26; 29 answers): single page; five outcome-based objectives replacing the pillars, each with one accountable owner; six guiding principles mapped to the section 02 platform principles; five stakeholder groups covering all thirteen roles; no design areas, with a link to D-02-17 instead; the "Vision on a page" poster, also shown right after the case for change; three illustrations with distinct motifs; at most three Microsoft-reported figures; five first moves; the "How to use this North Star" block; the goal-mapping chain using "organizational objective" (section 07's term); README teasers taken word for word from section 01; other Copilot-branded products named once as out of scope; the vision sentence "From assisted work to delegated work: one trusted Copilot and Cowork platform that every employee uses, every leader can measure, and the organization keeps current."

Plan-phase decision (asked per research finding; recorded in the spec Clarifications as "plan decision 2026-11-26"):
- Objective 5 is owned by the **platform owner**, with the enterprise architect and the program lead contributing. This is consistent with section 04's decision rights, section 09's Reuse dimension owner, and section 11's currency owner (research R5).

Analysis decisions (asked one per finding in `/speckit-analyze` on 2026-11-26; recorded in the spec as "analysis decision 2026-11-26"):
- the security implication names Microsoft Entra identity and access, Microsoft Purview data protection, oversharing remediation, responsible AI, audit, and residency, each linked (constitution Principle IV) (K1);
- word budget: target 1,600, at most 1,700, with rebalanced block budgets; a minimal draft counted about 1,750 words before deduplication (U1);
- dated product status appears once, under Known limitations; the scope table cites source ids only (D1);
- illustrations carry alt text and the "Illustrative" caption, not a legend or description; SC-008 aligned (I1);
- the targets and return-on-investment edge case is covered by the section 09 and 03 overview links (C1);
- the monthly change claim cites [S-497] (U2);
- GitHub Copilot is sourced from GitHub Docs, the official documentation of a Microsoft company (A1);
- the D-01-01 evidence loop returns to the strategic objectives (I2).

Second analysis pass (2026-11-26; recorded in the spec as "analysis decision 2026-11-26, second pass"):
- each objective names two or three realizing Microsoft products in a "Realized by" column; desired outcomes stay within about 10 words (constitution Principle I) (K1);
- "Trust first" opens with Zero Trust and least privilege by default (constitution Principle IV) (K2);
- the task budgets quote research R1: objectives 235, stakeholders 205, principles 130; total about 1,665, at most 1,700 (I1);
- the scope table drops the undated "(preview)" label (U1);
- S-497 appears in research R13 and the traceability view (I2).

Third analysis pass (2026-11-26; recorded in the spec as "analysis decision 2026-11-26, third pass"):
- the poster's principle chips name one to three realizing products, and its stage chevrons name the main capability each stage unlocks from section 10; the page text is unchanged (constitution Principle I) (K1);
- DR-138 records all analysis decisions, and the glossary definition of strategic objective mentions the realizing products (I1).

Fourth analysis pass (2026-11-26; recorded in the spec as "analysis decision 2026-11-26, fourth pass"):
- the scope table links DR-003 and DR-139, and the poster's Sources cite DR-139 (constitution: decision records referenced from documents and diagrams) (K1);
- the plan's design view and the spec's Key Entities describe the poster's realizing products and stage capabilities (I1).

Fifth analysis pass (2026-11-26; recorded in the spec as "analysis decision 2026-11-26, fifth pass"):
- traceability keeps "01" in six component rows and drops it only from Data and action plane (I1);
- the poster legend states that products and capabilities without an official icon are text labels (I2);
- the tasks cite FR-001, FR-007, FR-020, and FR-022 by id (U1).

Sixth analysis pass (2026-11-26; recorded in the spec as "analysis decision 2026-11-26, sixth pass"):
- the earlier answer on page length carries an amendment note pointing to the target of about 1,600 with a stop at 1,700 (I1).

Implementation request (2026-11-27; recorded in the spec as "implementation request 2026-11-27"):
- the hero and journey illustrations carry no product icons or product names; the journey keeps its five stage labels; the outcomes illustration keeps its generic glyphs.

### Research findings resolved without a new decision

- **Government clouds**:
  - Learn now documents "Copilot Cowork (Frontier) in GCC" with feature differences.
  - GCC High and DoD are not documented for Cowork.
  - Copilot is available in GCC, GCC High, and DoD.
  - OpenAI-operated models, Frontier, and Deferred release aren't available in government clouds.

  Section 01 states these as caveats with dates (research R2).
- **Research figures**: three figures from the 2026 Work Trend Index (published 2026-05-05), each labeled "Microsoft-reported" (research R3).
- **Product names**: Microsoft Security Copilot, GitHub Copilot, and Copilot in Dynamics 365 and Power Platform are cited from official sources. The consumer app is written "the consumer Copilot app", because Learn names the work app "Microsoft Copilot" (research R4).
- **Icons**: there are no official icons for Microsoft 365 Copilot, Copilot Chat, or Copilot Cowork, so the poster shows them as labeled neutral shapes (research R10); the hero and journey illustrations carry no product icons or product names (research R11; implementation request 2026-11-27).

### Cross-section edits (FR-023)

- **README**: the Vision and Scope teasers (word for word from section 01), with the cloud and status-of-facts bullets moved out, and the section 01 row.
- **Section 02**: the known limitation about section 01 being rewritten is removed from `context-and-capabilities.md`.
- **Contributing guide**: two topic lookup rows and one follow-up row.
- **Appendix**:
  - glossary: two terms;
  - DR-138 and DR-139;
  - diagram index: D-01-01 and D-01-02;
  - source register: S-553 to S-557, S-023 refreshed, and the "Used in" column corrected;
  - revalidation checklist: "Vision and scope items";
  - traceability: the Sections column.
- No other section 02 to 11 page changes. No validator change.

## Technical Context

**Language/Version**: Markdown (GFM), Mermaid, draw.io (`.drawio.svg`, uncompressed XML), SVG compositions for illustrations, PowerShell 7+ for validation

**Primary Dependencies**: None at runtime. Authoring aids, none committed:
- the session-local reference diagram helper (`gen_reference.py`), which already supports bands, chevrons, badges, and per-node size;
- the illustration compositor (`compose_011.py`);
- the image generation tool for icon-free backgrounds;
- `resvg` for PNG renders;
- Pillow, from the PyPI mirror, for JPEG backgrounds.

**Storage**:
- Files in the Git repository: `docs/01-vision-and-scope/index.md`, `diagrams/vision-on-a-page.drawio.svg`, and `images/*.svg` (three, at most about 400 KB each).
- Icon sets stay in the ignored `docs/assets/icons/`.

**Testing**: `tools/validate-docs.ps1` (unchanged), plus the session checks and reader tests in [quickstart.md](./quickstart.md)

**Target Platform**: GitHub rendering of Markdown, Mermaid, and SVG

**Project Type**: Documentation set

**Performance Goals**: N/A for the documentation. The reader goals come from the spec:
- SC-001: vision, objectives, and boundaries stated after 5 minutes;
- SC-002: 9 of 10 requests classified in 10 minutes;
- SC-004: every role's first page reached in under 2 minutes.

**Constraints**:
- **Length**: about 1,600 words by the validator's count; target 1,600, at most 1,700; `length-justification`.
- **Single homes**: section 01 is the single home of the program vision, strategic objectives, desired outcomes, guiding principles, scope boundaries, and role-based reading paths. It restates nothing homed in sections 02 to 11.
- **Final sections**: sections 02 to 11 are final; edits outside section 01 are limited to FR-023.
- **Scope**: Copilot Studio only as a scope label; commercial cloud; one production tenant.
- **Icons**: official and unmodified, never committed as sets; no model-drawn icons.
- **Confidentiality**: no customer data, tenant identifiers, personal data, prices, or secrets; placeholders in angle brackets.

**Scale/Scope**:
- 1 page rewritten.
- 2 diagrams (1 generic, 1 product-specific) and 3 illustrations; 1 diagram file deleted.
- Edits in 3 files outside the appendix (README, section 02 context and capabilities, contributing guide) and 6 appendix registers.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.2.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Each objective names its realizing Microsoft products and its delivering sections, where the configuration lives. On the poster, each guiding principle names its realizing products and each maturity stage the capability it unlocks. The scope names the products in and out, with sources. D-02-17 is linked for the architecture. | Pass |
| II. Visual-first, two tiers, official icons, editable sources | D-01-01 is generic Mermaid; D-01-02 is a reference-style `.drawio.svg` with official icons and labeled neutral shapes. Three illustrations are editable SVG compositions, labeled illustrative; only the outcomes illustration carries official glyphs, and the hero and journey carry no product icons or product names (implementation request 2026-11-27). This plan carries the design views the workflow gate requires ([Design Views](#design-views)). | Pass at approval |
| III. Layered, consistent views and traceability | Section 01 is the context layer. Names (components, stages, KPI dimensions, roles, program functions) match the glossary and sections 02 to 11. The traceability view below maps requirements to page blocks and visuals; the appendix traceability Sections column is corrected. | Pass |
| IV. Secure, governed, compliant by design | "Trust first" states Zero Trust and least privilege by default; objective 3 and the security implication name identity and access, data protection, oversharing, responsible AI, audit, and residency, linked to section 05. Out-of-scope requests and deviations route to section 04's exception path with owner, rationale, and expiry. Government cloud caveats are dated. | Pass |
| V. Scalable, phased, measurable | Five maturity stages with stage gates (section 10); each objective names its KPI dimensions (section 09) and one owner; no restated targets. | Pass |
| Source accuracy, naming, decision records | Facts verified on 2026-11-26 ([research.md](./research.md)). The research figures are labeled Microsoft-reported. DR-138 and DR-139 record the section structure and the scope decision. | Pass |
| Accessibility and confidentiality | Alt text of 30 words or fewer, Steps list, grayscale-legible poster and illustrations; placeholders only. | Pass |
| Conventional Commits and PR compliance check | Applied to commits and the PR. | Pass |

No violations. Complexity Tracking is not required.

**Post-design re-check (after Phase 1)**: Pass.
- The page contract reuses the foundation, reference diagram, and section 02 illustration contracts.
- The data model reuses glossary roles, section 09 KPI dimensions, section 10 stages, and the section 02 platform principles instead of defining new ones.
- Owners are checked against sections 04, 09, and 11.
- Gaps and inconsistencies are stated with dates (research "Gaps" and "Inconsistencies").
- No NEEDS CLARIFICATION remains.

## Design Views

Added under the constitution's workflow gate: "A specification or plan MUST NOT be approved unless it includes the diagrams required by Principle II and a traceability view required by Principle III".

### Generic design view: how section 01 routes readers

**Tier**: generic

```mermaid
flowchart TB
  H["Hero and Summary: vision, objectives, scope"]
  K["Case for change and Vision on a page"]
  O["Strategic objectives and goal-mapping chain"]
  P["Guiding principles"]
  G["Stakeholder groups and starting pages"]
  S["Scope and boundaries; How to use this North Star"]
  J["Journey and steering"]
  D217["Section 02: North Star enterprise architecture (D-02-17)"]
  SEC["Sections 03 to 11: single homes of the detail"]
  H --> K --> O --> P --> G --> S --> J
  O -->|"delivering sections"| SEC
  G -->|"starting pages"| SEC
  K -->|"architecture"| D217
  P -.->|"applied by platform principles"| D217
  S -->|"exceptions"| SEC
  J -->|"stage gates"| SEC
```

**Legend**: Rectangles are the section 01 blocks, in reading order, and the sections they route to. Solid arrows are links; the dashed arrow is the principle mapping to section 02's platform principles.

**Caption**: Supports the decision on how one section 01 page orients every reader and routes them to the single homes in sections 02 to 11 without restating them.

**Description**: The reader moves from the hero and Summary through the case for change and the poster to the objectives, principles, stakeholder groups, scope, and journey. Objectives route to their delivering sections, stakeholder groups to their starting pages, scope to the exception path, and the journey to the stage gates. The poster and principles lead to section 02's architecture and platform principles.

### Product-specific design view

**Tier**: product-specific

The product-specific view is D-01-02, "Vision on a page": [vision-on-a-page.drawio.svg](../../docs/01-vision-and-scope/diagrams/vision-on-a-page.drawio.svg). The tasks produce it, and the pull request, which approves the spec, plan, and docs together, is held while this link fails. It shows:
- the vision band;
- five objective cards with Microsoft 365 glyphs;
- six principle chips naming their realizing products;
- a scope band: labeled neutral shapes for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork; dashed out-of-scope labels; assumptions with the official Microsoft Entra ID and Microsoft Agent 365 icons;
- the five maturity stages with gates, each naming the capability it unlocks.

Its caption links D-02-17, "North Star enterprise architecture" ([enterprise-architecture.drawio.svg](../../docs/02-target-architecture/diagrams/enterprise-architecture.drawio.svg)).

### Traceability view

| Requirements | Page block | Visuals | Microsoft products or sources |
|---|---|---|---|
| FR-001 to FR-004, FR-008 | Front matter, hero, Summary, Purpose and audience | Hero illustration | Microsoft 365 Copilot, Copilot Chat, Copilot Cowork [S-020], [S-021] |
| FR-009 | Case for change | Early poster image | Copilot Cowork [S-021]; Message center [S-497]; Work Trend Index 2026 [S-554] |
| FR-010, FR-012 | Strategic objectives, goal-mapping chain | D-01-01, D-01-02 | Section 09 KPI dimensions; section 07 wave outcomes |
| FR-013 | Guiding principles | D-01-02 | Section 02 platform principles; decision log |
| FR-011, FR-019 | Who benefits and where to start | Outcomes illustration | Glossary roles |
| FR-015, FR-016 | Scope and boundaries; How to use this North Star | D-01-02 scope band | Microsoft Agent 365 [S-024], Microsoft 365 E7 [S-069], government clouds [S-023], [S-553], [S-549], [S-224], other Copilot-branded products [S-555], [S-556], [S-557] |
| FR-017, FR-018 | Journey and steering | Journey illustration, D-01-02 stages | Section 10 stages; section 04 bodies |
| FR-002 | Recommendations (five first moves) | – | Sections 04, 05, 07, 09, 10 |
| FR-005 to FR-007, FR-014, FR-020 | Diagrams | D-01-01, D-01-02 | Microsoft Entra ID [S-003], Microsoft Agent 365 icon [S-073], Microsoft 365 glyphs [S-002] |
| FR-021 to FR-023 | Cross-section edits and registers | – | – |

## Project Structure

### Documentation (this feature)

```text
specs/012-vision-and-scope/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── vision-page.md          # Page contract: front matter, order, rules, length, validation
│   └── vision-artifacts.md     # Block formats, diagram and illustration specs, edits outside section 01
├── checklists/
│   └── requirements.md
└── tasks.md                    # Created by /speckit-tasks
```

### Source Code (repository root)

```text
docs/
├── 01-vision-and-scope/
│   ├── index.md                                 # Rewritten vision page
│   ├── diagrams/
│   │   └── vision-on-a-page.drawio.svg          # New D-01-02 (north-star-scope.drawio.svg deleted)
│   └── images/
│       ├── vision-hero.svg                      # Destination
│       ├── journey-to-the-north-star.svg        # Path
│       └── outcomes-for-people.svg              # People benefiting
├── README.md                                    # Vision and Scope teasers; section 01 row
├── contributing.md                              # Topic lookup and follow-up rows
├── 02-target-architecture/context-and-capabilities.md   # Known limitation about section 01 removed
└── 12-appendix/
    ├── glossary.md                  # Strategic objective, Guiding principle
    ├── decision-log.md              # DR-138, DR-139
    ├── diagram-index.md             # D-01-01, D-01-02
    ├── source-register.md           # S-553 to S-557; S-023 refreshed; Used in corrected
    ├── revalidation-checklist.md    # Vision and scope items
    └── traceability.md              # Sections column
```

**Structure Decision**: Keep the folder, file, and title, so inbound links keep working. One page carries the whole section (clarified 2026-11-26), and diagrams and images sit in subfolders as in section 02.

## Complexity Tracking

No constitution violations; nothing to justify.
