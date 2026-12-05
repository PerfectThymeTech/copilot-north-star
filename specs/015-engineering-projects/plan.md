# Implementation Plan: Engineering Projects

**Branch**: `015-engineering-projects` | **Date**: 2026-12-03 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `specs/015-engineering-projects/spec.md`

## Summary

Add one appendix page, `docs/12-appendix/engineering-projects.md`, that lists the engineering projects needed to run Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork at scale. Each project traces to documented gaps, carries every field a section 10 roadmap item needs, and says in labeled work steps how Copilot or Cowork applies: alone with review, combined with other tools, or not at all (research R1–R14).

### How

- **Gap inventory**: a session script extracts every documented gap in sections 01 to 11 (772 items on 2026-12-03) into `specs/015-engineering-projects/gap-inventory.csv`. Each item gets one source type and one disposition, written per row or taken from a recorded rule (R1). Exit criterion clauses are merged into whole clauses and judged against the engineering test (R2).
- **Portfolio**: about 20 candidate projects across all five workstreams (R8), each one build outcome on existing architecture components. The final list, ids, and classes come from the full inventory.
- **Copilot and Cowork answers**: every step uses a capability verified on Microsoft Learn or Microsoft Support on 2026-12-03 (R3). These include Copilot Chat and Copilot Chat scheduled prompts, Cowork and Cowork scheduled prompts, Researcher, Analyst, Copilot Notebooks, Copilot in Excel and Word, Agent Builder agents, the Microsoft 365 Admin agent, Planner Agent, Facilitator, and the Release Communications MCP server. Security Copilot experiences and pay-as-you-go agents stay out (R4).
- **Page**: the section page standard, with the portfolio under Key considerations. It has a capabilities used table, a summary table, entries per stage, and four further tables: catalog task enhancements, acknowledged items, content work, and Microsoft product gaps ([page contract](./contracts/engineering-projects-page.md)).
- **Diagrams**: D-12-01 (portfolio map) and D-12-02 (dependencies) in Mermaid; D-12-03 (workstream lanes with product icons) as a generated `.drawio.svg` with register icons ([diagrams contract](./contracts/diagrams.md)).
- **Validator**: the page joins the section page checks, and a new block enforces checks P1 to P10, with negative tests N1 to N17 ([validator contract](./contracts/validator-portfolio-checks.md)).
- **Records**: DR-143, with DR-110 amended by it; sources from S-566; eight glossary terms; a revalidation checklist section; the contributing rule; links from the documentation home and three section pages ([records contract](./contracts/records-and-links.md)).

### Decisions

Clarification decisions (spec, 2026-12-01 to 2026-12-03; 40 answers in nine rounds):
- an interim appendix page owned by the enterprise architect;
- "North Star default, adjustable", picked by assessment gaps;
- one project per fundable build outcome, built once and extended per business unit, with regional instances where residency requires;
- existing architecture components only;
- three classes named "Copilot or Cowork", "Combined", and "Automation only", derived from labeled steps;
- custom-engine agents and Work IQ API callers count as tools;
- own account only;
- group-level data only;
- review before output is used;
- the section 06 route for extensions;
- planned capabilities allowed when labeled, with a released fallback;
- an inclusive acknowledged items table with relevance marks;
- content work and product gaps tables;
- catalog task enhancements;
- three diagrams;
- permanent validator checks;
- ids never reused;
- completion checks;
- GitHub Copilot not named.

**Planning decision (2026-12-03)**: Microsoft Learn documents that Cowork scheduled prompts run unattended as the user who created them, can have actions pre-authorized, and that Copilot Chat scheduled prompts run unattended with approval only in the prompt wording. The user chose to allow scheduled runs, including pre-authorized routine sends recorded per project. The spec records this as a planning decision. It bounds "low-risk" to:
- a Low-tier Cowork scenario;
- a fixed internal recipient list;
- group-level content;
- no change to systems, configuration, licenses, or access, and content that isn't itself a decision record (narrowed by analysis decision 2026-12-04 A1).

Copilot Chat scheduled prompts produce drafts only (R5). To meet Principle IV, each pre-authorized routine send also records an owner, a rationale, and an expiry at the next quarterly review ([data-model.md](./data-model.md#pre-authorized-routine-send)).

Plan-phase choices without a new spec decision (research):
- the inventory as CSV with source-type precedence (R1);
- clause merge rules (R2);
- Admin agent read-only, for questions and summaries only (R6; analysis decision K1);
- firm defaults and optional examples (R7);
- page structure and reuse of the section loop (R10);
- product icon nodes inside project boxes in D-12-03 (R11);
- DR-110 amended by DR-143 (R12);
- current Learn names, with renames noted (R14).

Analysis decisions (asked one per finding in `/speckit-analyze` on 2026-12-03; recorded in the spec as "analysis decision 2026-12-03"):
- K1: the Microsoft 365 Admin agent is allowed read-only, for questions and summaries under the admin's own roles, never proposing or confirming a change (FR-010).
- C1: the spec itself requires each pre-authorized routine send to record an owner, a rationale, and an expiry at the next quarterly review (FR-005, SC-015), as Principle IV requires of any exception.
- U1: a capabilities used table states each capability's license or billing, status, and data boundary once; steps name the capability, what it does, and the reviewer, and cite the source.
- G1: every catalog task names the project that builds its automation; a license lifecycle automation project (Licensing and cost, from Scale) builds the monthly inactivity check and the license review notices.
- U2: a project's Gaps field lists one item per documenting page, with up to three gap names and "and n more".
- I1: a project depends only on projects at the same or an earlier stage, checked by P7 with negative test N12.
- I2: examples of enterprise automation that no documented gap points to appear only in the assumption statement, not as acknowledged item rows.
- I3: D-12-03 shows up to three product icons per project, always including Copilot or Cowork when a step uses them.
- A1: the "(planned)" mark compares the class with each planned step replaced by its released fallback's label.
- A2: FR-007's example reason reads "deterministic processing, data movement, or a system identity".
- T1: "pre-authorized routine send" everywhere, with a ninth glossary term.
- I4: the spec uses the extraction's figures (772 items, about 730 after merging clause fragments).
- G2: `check_015.py inventory` checks that table rows and Gaps fields link every page of the inventory rows that target them.

Analysis decisions, second pass (asked one per finding in `/speckit-analyze` on 2026-12-04; I4 and I5 fix planning artifacts only, and the others are recorded in the spec as "analysis decision 2026-12-04"):
- I1: the hand-written subsections "how the portfolio is built" and "classes and work steps" come before `### Engineering projects: capabilities used`, where the generated region starts; the generator refuses to run if either lies inside it.
- A1: a pre-authorized routine send isn't itself a decision record; recipients who use its content in a decision review it first in the forum that decides. The showback send stays, and the section 03 monthly cost review reviews it.
- I2: the capabilities used table covers every capability the page names, in steps and in the catalog enhancements, acknowledged items, and content work tables.
- T1: scheduled runs always name the product, "Cowork scheduled task" or "Copilot Chat scheduled prompt", never a bare "scheduled task"; `check_015.py content` flags a bare use.
- I3: an acknowledged item's page links are its related North Star pages; there is no separate field.
- G1: negative tests N13 (Component), N14 (inactive building project), and N15 (two work steps) cover the rest of FR-014; SC-021 lists every check.
- U1: a pre-authorized routine send's full record appears once, in the project's Security and compliance field; the step names only the send and its recipients.
- I4: the plan and data model use nine glossary terms and about 730 inventory rows.
- I5: the R8 candidate table's license lifecycle automation row is indented like the others.
- I6: FR-013 says the summary table opens the project listing, after the method, classes, and capabilities used subsections.

Analysis decisions, third pass (asked one per finding in `/speckit-analyze` on 2026-12-04; recorded in the spec with ids P3-I1 to P3-U2):
- P3-I1: an automation catalog task row counts for the task's building project, through the catalog table, in the SC-001 check and the project's Gaps field.
- P3-A1: each pre-authorized routine send record names its decision use: "none", or the forum, linked, that reviews the content before deciding.
- P3-I2: FR-004 and the Applicability class entity no longer put the prerequisite in steps; it stays in the capabilities used table.
- P3-I3: the 150 to 250 words per entry exclude the Gaps field; `check_015.py content` flags entries outside the range.
- P3-U1: a catalog enhancement counts as part of its building project (Cowork cost consideration, send record); review and approval rules and checks apply to table rows naming a Copilot or Cowork capability; acknowledged item enhancements name a reviewing role.
- P3-D1: the catalog task reader scenario moves from US1 to US3; T014's method subsection links the catalog and the catalog task enhancements subsection without listing the tasks.
- P3-U2: FR-014 and SC-021 list the relevance-mark check (P8) and the content check (P9).

Analysis decisions, fourth pass (asked one per finding in `/speckit-analyze` on 2026-12-04; recorded in the spec with ids P4-U1 to P4-I3):
- P4-U1: the generator writes each of the four tables only once every row in its file is complete; P7's building-project check and P8 run only when their table is present; T025 adds the catalog link to the method subsection; T037 requires all four tables.
- P4-U2: the Cowork cost consideration is one fixed "**Cost consideration**:" line after the work steps, exactly when a step or the project's catalog enhancement uses Cowork; it isn't counted in the entry's words.
- P4-A1: an exit criterion clause that needs engineering gets "project" (a catalog task's building project when a task automates it) or "acknowledged item", never "automation catalog task".
- P4-G1: validator check P10 keeps D-12-01 and D-12-02 in agreement with the entries, with negative test N16; Mermaid node ids are `EPnn`; the page is maintained by hand after the feature.
- P4-I1: the rename note reads "being renamed Copilot Chat scheduled tasks".
- P4-I2: FR-014 and SC-021 list P4's value checks.
- P4-G2: the revalidation checklist gains an item for acknowledged items still "relevance to be judged".
- P4-I3: a Person step may name an actor a North Star page names, with a link; owner, delivery, and reviewing roles stay glossary roles.

Analysis decisions, fifth pass (asked one per finding in `/speckit-analyze` on 2026-12-05; recorded in the spec with ids P5-C1 to P5-G2):
- P5-C1 (critical, constitution): D-12-01 to D-12-03 cite DR-143 at the start of their Sources line; `check_015.py diagrams` enforces it.
- P5-U1: new source ids are recorded in `sources-015.json` once assigned and never change; the generator resolves `[src:<key>]` anywhere on the page and in DR-143.
- P5-G1: check P2 also checks each summary link's anchor, with negative test N17.
- P5-I1: the license edge case puts the prerequisite in the capabilities used table and Cowork use in the Cost consideration line.
- P5-G2: each task's commit stages `tasks.md` with its checkmark; T006 also stages `research.md` if T002 changed it.

Implementation decision (2026-12-05): source re-verification (T002) found that Microsoft's Cowork page calls Cowork's recurring runs "scheduled prompts"; the artifacts now say "Cowork scheduled prompt" instead of "Cowork scheduled task" (analysis decision T1 is otherwise unchanged).

Implementation decision (2026-12-05, review finding): the section 04 risk tier criteria class "unattended actions without approval" as High autonomy, so a Low-tier pre-authorized routine send can't exist, and DR-059 already rejected a tiered pre-authorization rule. The page uses no pre-authorized actions; every Cowork send waits for the person's approval, and the glossary gains eight terms. This supersedes the planning decision above and analysis decisions C1, T1, A1, U1, and P3-A1 where they concern pre-authorized routine sends.

### Edits

- **New page**: `docs/12-appendix/engineering-projects.md`.
- **New diagram**: `docs/12-appendix/diagrams/engineering-projects.drawio.svg` (new `diagrams/` folder in the appendix, following the section folders).
- **Appendix records**:
  - `decision-log.md`: DR-143, and DR-110's "Amended by" line;
  - `source-register.md`: S-566 onward, plus "Used in" updates;
  - `glossary.md`: eight terms;
  - `diagram-index.md`: three rows;
  - `revalidation-checklist.md`: the new section;
  - `icon-register.md` and `images/icon-sheet.drawio.svg`: only if D-12-03 needs a new row.
- **Documentation home**: `docs/README.md`, with the appendix row, the appendix pages line, and the topic table.
- **Contributing guide**: `docs/contributing.md`, one rule.
- **Section pages**: one Related sections link each on `docs/10-roadmap-maturity/roadmap-planning.md`, `docs/10-roadmap-maturity/maturity-assessment.md`, and `docs/11-continuous-evaluation/automation-catalog.md`.
- **Validator**: `tools/validate-docs.ps1`.
- **Feature artifacts**: `specs/015-engineering-projects/gap-inventory.csv` and `gap-inventory-rules.md`.

No change to the constitution, the traceability view, other section text, the root README, or the banner.

## Technical Context

**Language/Version**: Markdown (GFM) with inline Mermaid; draw.io `.drawio.svg` with uncompressed XML; PowerShell 7+ for the validator; CSV (RFC 4180, UTF-8, CRLF) for the gap inventory

**Primary Dependencies**: None at runtime. Authoring aids, none committed:
- the session generator `gen_reference.py` and the diagram spec `12-engineering-projects.json`;
- `render_011.py` (resvg, Pillow) for color and grayscale renders;
- `extract_015.py` for the inventory and a new `check_015.py` for the inventory, diagram, and content checks;
- the icon sets in the ignored `docs/assets/icons/`;
- Python packages only through `https://packagefeedproxy.microsoft.io/pypi/simple`.

**Storage**: Files in the Git repository; icons embedded as base64 in the diagram.

**Testing**: `tools/validate-docs.ps1` with 0 failures and 0 warnings; negative tests N1 to N17; `check_015.py` (inventory completeness, diagram and table agreement, claims and scope); renders; reader checks; see [quickstart.md](./quickstart.md).

**Target Platform**: GitHub rendering of Markdown, Mermaid, and `.drawio.svg` (light and dark themes; the diagram carries a white background); editing in draw.io

**Project Type**: Documentation set

**Performance Goals**: The validator run grows by under 2 seconds (one page parse, one diagram, a graph of about 20 nodes). Reader goal: from the documentation home, any project in two links (SC-009).

**Constraints**:
- **Scope**: no Copilot Studio, Security Copilot, Dynamics 365, or Power Platform Copilot proposals; GitHub Copilot never named; no prices.
- **Sources**: claims verified on official Microsoft pages and cited; preview labeled and dated; planned items with roadmap source and fallback.
- **Privacy and identity**: group-level data only for Copilot and Cowork; the person's own account; managed identities for automation.
- **Diagrams**: register icons, unmodified; under 400 KB; legible in grayscale; class marks as text.
- **Confidentiality**: no tenant identifiers, customer data, personal data, or secrets.

**Scale/Scope** (2026-12-03; see [data-model.md](./data-model.md#volumes-2026-12-03-first-pass)):
- 772 inventory items before clause merging, 142 exit criterion clause fragments (about 100 after merging);
- about 20 projects with 60 to 120 work steps;
- 8 catalog task enhancements, about 8 to 20 acknowledged items, 10 to 15 content work items, and 8 to 12 product gaps;
- 3 diagrams, about 10 new sources, 9 glossary terms, 1 decision record;
- page length 5,000 to 7,500 words.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.4.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Every project names the existing architecture components it builds, the Microsoft capabilities and tools in each step, its owner, stage, dependencies, and success measure; acknowledged items name the mechanism that realizes them. | Pass |
| II. Visual-first, two tiers, official icons, editable sources | Two generic Mermaid diagrams and one product-specific `.drawio.svg`, each with title, Legend, Caption, Description, and Sources; icons only from the icon register; the diagram is generated from an editable spec. | Pass |
| III. Layered, consistent views and traceability | Existing glossary components and roles only; no new component (FR-003); the traceability view below maps requirements to artifacts; the gap inventory traces every project to its gaps. | Pass |
| IV. Secure, governed, compliant by design | Own account only, no admin actions, managed identities for automation, group-level data only, review before use, the section 06 route and risk tiers, regional instances for residency; a Security and compliance field per project. No pre-authorized actions: every Cowork send waits for the person's approval. | Pass |
| V. Scalable, phased, measurable | Projects are placed by stage, ordered by dependencies, built once and extended per business unit and region, with success measures tied to section 09 KPIs, exit criteria, or completion checks. | Pass |
| Source accuracy, naming, decision records | Capabilities verified 2026-12-03 and cited (S-566 onward); preview and planned labels; Learn names with renames noted; DR-143, with DR-110 amended, cited from D-12-01 to D-12-03 (P5-C1). | Pass |
| Accessibility and confidentiality | Class marks as text; grayscale renders; alt text and descriptions; no identifiers, prices, or personal data. | Pass |
| Conventional Commits and the PR compliance check | Applied; the pull request states the five-principle check and the planning decision. | Pass |

**Post-design re-check (after Phase 1)**: Pass.
- The contracts keep every step's claim sourced and labeled.
- The validator enforces the portfolio rules, so later edits can't break them.
- No Cowork action is pre-authorized (implementation decision 2026-12-05).
- No NEEDS CLARIFICATION remains.

## Design Views

Added under the constitution's workflow gate: a plan needs the diagrams Principle II requires and a traceability view (Principle III).

### Generic design view: from gap to project and class

**Tier**: generic

```mermaid
flowchart LR
  G["Documented gaps in sections 01 to 11"]
  I["Gap inventory: one row per item, one disposition"]
  P["Engineering project"]
  A["Acknowledged item"]
  W["Content work item"]
  M["Microsoft product gap"]
  K["Automation catalog task"]
  X["Excluded, with reason or rule"]
  S["Labeled work steps: Copilot or Cowork, Tool, Person"]
  C["Class: Copilot or Cowork, Combined, Automation only"]
  R["Section 10 roadmap item"]
  V["Validator checks P1 to P10"]
  G --> I
  I --> P
  I --> A
  I --> W
  I --> M
  I --> K
  I --> X
  P --> S
  S --> C
  P --> R
  M -.->|"blocks or limits"| P
  V -.->|"checks"| P
```

**Legend**: Rectangles are records; solid arrows show how a gap becomes a record and a project becomes a roadmap item; dotted arrows show a product gap limiting a project and the validator checking projects.

**Caption**: Supports the decision on how each documented gap gets one disposition, and how a project's labeled steps decide its Copilot and Cowork class.

**Description**: Every documented gap in sections 01 to 11 becomes one row of the gap inventory with one disposition: an engineering project, an acknowledged item, a content work item, a Microsoft product gap, an automation catalog task, or excluded. A project's labeled work steps decide its class, and the program lead copies it into a section 10 roadmap item. Product gaps that block or limit a project are listed with it, and the validator checks the projects.

### Product-specific design view

**Tier**: product-specific

The product-specific view is D-12-03, "Engineering projects and the Microsoft products they combine", built in this feature from the session spec `12-engineering-projects.json` ([diagrams contract](./contracts/diagrams.md#d-12-03--engineering-projects-and-the-microsoft-products-they-combine)). It shows five workstream lanes; each project box holds the register icons of the products its steps use, for example:
- the Copilot logo [S-558] for Microsoft 365 Copilot, and as the family logo for Copilot Chat and Copilot Cowork;
- official icons for Microsoft Entra ID [S-003], Azure Logic Apps and Azure Container Apps [S-005], Power Automate [S-073], and Microsoft Agent 365 [S-073];
- Microsoft 365 glyphs [S-002] and Fluent UI System Icons [S-559] for Microsoft Purview, Microsoft Graph, Researcher, and Analyst.

### Traceability view

| Requirements | Artifact | Visuals | Sources |
|---|---|---|---|
| FR-001, FR-003, FR-013, FR-017, FR-018 | Engineering projects page: summary table and entries | D-12-01, D-12-02 | [S-001], section pages |
| FR-002 | Gap inventory CSV and rules file | – | – |
| FR-004 to FR-007, FR-010, FR-011, FR-022 | Work steps, classes, capabilities used table, shared implications section | D-12-03 | R3 sources (S-566 onward, existing ids) |
| FR-008, FR-012, FR-020, FR-021 | Acknowledged items, catalog enhancements, content work, product gaps tables | – | As cited per row |
| FR-009 | Content rules and check P9 | – | – |
| FR-014, FR-019 | Validator: section loop and portfolio block; negative tests | – | – |
| FR-015 | DR-143, DR-110 amended, sources, glossary | – | [S-487], R3 sources |
| FR-016 | Documentation home, section links, diagram index | – | – |
| FR-023 | Revalidation checklist section, contributing rule, page owner | – | – |

## Project Structure

### Documentation (this feature)

```text
specs/015-engineering-projects/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── gap-inventory.csv                    # Implementation output (snapshot)
├── gap-inventory-rules.md               # Implementation output
├── contracts/
│   ├── engineering-projects-page.md     # Page structure, entries, tables, content rules
│   ├── gap-inventory.md                 # Extraction, columns, dispositions, rules, checks
│   ├── validator-portfolio-checks.md    # Section loop reuse, P1–P10, negative tests
│   ├── diagrams.md                      # D-12-01 to D-12-03
│   └── records-and-links.md             # DR-143, sources, glossary, checklist, guide, links
├── checklists/
│   └── requirements.md
└── tasks.md                             # Created by /speckit-tasks
```

### Source Code (repository root)

```text
tools/
└── validate-docs.ps1                    # Section loop entry, light-check list, portfolio block, synopsis
docs/
├── README.md                            # Appendix row, appendix pages line, topic table
├── contributing.md                      # Pull-request rule
├── 10-roadmap-maturity/
│   ├── roadmap-planning.md              # Related sections link
│   └── maturity-assessment.md           # Related sections link
├── 11-continuous-evaluation/
│   └── automation-catalog.md            # Related sections link
└── 12-appendix/
    ├── engineering-projects.md          # New
    ├── diagrams/engineering-projects.drawio.svg   # New
    ├── decision-log.md                  # DR-143; DR-110 amended
    ├── source-register.md               # S-566 onward
    ├── glossary.md                      # Eight terms
    ├── diagram-index.md                 # D-12-01 to D-12-03
    ├── revalidation-checklist.md        # Engineering projects items
    └── icon-register.md                 # Only if a new row is needed
```

**Structure Decision**: The page sits with the other appendix pages (spec clarification 2026-12-01), and its product-specific diagram in a new `docs/12-appendix/diagrams/` folder, following the section folders' convention. The icon sheet stays in `images/`, because it isn't a numbered diagram. The gap inventory stays in the feature folder, outside `docs/` (FR-002).

## Complexity Tracking

No constitution violations.

One deliberate extension of an existing North Star rule, recorded rather than hidden. DR-110 ties roadmap items to gate criteria, while projects that no gate needs (gate criterion "none") are placed by their source page's stage, or Scale. DR-143 records the extension, DR-110 gets an "Amended by" line, and the guard keeps DR-110's intent: such projects come after their stage's gate items and never enable a capability ahead of its controls. The simpler alternative, letting only gate-needed gaps become projects, was rejected in clarification (2026-12-03).
