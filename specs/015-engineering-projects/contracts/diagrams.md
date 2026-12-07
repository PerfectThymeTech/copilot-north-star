# Contract: Diagrams D-12-01 to D-12-03

**Feature**: [015-engineering-projects](../spec.md) | **Page**: `docs/12-appendix/engineering-projects.md`

Three diagrams (spec clarification 2026-12-02; FR-014). Each has the fields the section checks require: `### D-12-nn – Title`, `**Tier**`, the diagram, `**Legend**`, `**Caption**`, `**Description**`, and `**Sources**`, and is listed in `docs/12-appendix/diagram-index.md` with section "12". In D-12-01 and D-12-02, Mermaid node ids are `EPnn` (no hyphen), and each node label starts with `EP-nn`, so validator check P10 can compare them with the entries (P4-G1).

## D-12-01 – Engineering portfolio map

- **Tier**: generic (inline Mermaid).
- **Layout**: `flowchart LR` with one subgraph per stage that has projects, left to right in stage order. Each node is one active project: `EP-nn` and a short name on the first line, the workstream on the second, and the class on the third. Every active id appears exactly once; no edges.
- **Class marks**: text, not color only: "[C]" Copilot or Cowork, "[C+T]" Combined, "[T]" Automation only, plus "(planned)" where it applies. Optional `classDef` shading is allowed as a second cue (grayscale-legible).
- **Legend**: subgraphs are stages; the second line is the workstream; the marks are the classes.
- **Caption**: supports choosing which projects to plan for the organization's next gate.
- **Description**: one paragraph per stage naming its projects and classes.
- **Sources**: `North Star design ([decision log](./decision-log.md), DR-143)`; [S-001] plus the sources of the stage criteria page.

## D-12-02 – Engineering project dependencies

- **Tier**: generic (inline Mermaid).
- **Layout**: `flowchart LR`; nodes are the active ids with short names; one arrow per dependency listed in the entries, from the prerequisite to the dependent project, and no other arrows. North Star prerequisites that aren't projects are omitted (they stay in the entries).
- **Legend**: an arrow means "must be in place before".
- **Caption**: supports sequencing prerequisites across workstreams so they start in time.
- **Description**: the dependency chains in words, prerequisites first.
- **Sources**: `North Star design ([decision log](./decision-log.md), DR-143)`; [S-001].

## D-12-03 – Engineering projects and the Microsoft products they combine

- **Tier**: product-specific; `docs/12-appendix/diagrams/engineering-projects.drawio.svg`, embedded with `![alt](./diagrams/engineering-projects.drawio.svg)`.
- **Source**: a session diagram spec, `12-engineering-projects.json`, rendered by the session generator (`gen_reference.py`) exactly like the 97 existing diagrams, with uncompressed draw.io XML and embedded icons; under 400 KB.
- **Layout**: five horizontal lanes (level-0 groups), one per workstream, numbered 1 to 5 with markers. Each project is a level-1 group box inside its lane, titled with its id and short name. Inside each project box sit up to three icon nodes, one per Microsoft product its work steps use, always including Copilot or Cowork when a step uses them, each captioned with the product's register name, so the icon checks compare them with every other diagram (I-CON). Copilot steps show the Copilot logo (Microsoft 365 Copilot) or the family logo (Copilot Chat, Copilot Cowork); a project with more than three products shows the three its steps rely on most and lists the rest in the Description. No dependency arrows.
- **Icons**: only register rows (`docs/12-appendix/icon-register.md`). A product without a row gets one added, with its source and kind, before the diagram is generated (FR-014). The validator's icon checks apply.
- **Steps** (the page uses `diagram-style: reference`): five numbered items, one per lane, naming its projects and products.
- **Legend**: lanes are workstreams; boxes are projects; icons are the Microsoft products the project combines with Copilot and Cowork; products marked "(the organization's choice)" are optional examples; icon sources with the register link and the DR-142 logo attribution, as on other product-specific diagrams.
- **Caption**: supports seeing which Microsoft products each workstream's projects rely on.
- **Description**: one paragraph per lane.
- **Sources**: `North Star design ([decision log](./decision-log.md), DR-143)`, then the icon sources and the capability sources the products cite.
- **Alt text**: one sentence per lane, naming projects and products.

## Checks

- Every active id appears once in D-12-01 and once in D-12-03 (US5); no project box has more than three product icons, and Copilot or Cowork is among them when a step uses them.
- D-12-01 shows every active id exactly once, and D-12-02's arrows equal the union of the entries' project dependencies; validator check P10 enforces both permanently, alongside `check_015.py diagrams` (P4-G1).
- Each diagram's Sources line starts with the DR-143 citation; `check_015.py diagrams` fails a diagram without it (constitution: decision records referenced from the relevant diagrams; P5-C1).
- Renders in color and grayscale stay legible (SC-011).
