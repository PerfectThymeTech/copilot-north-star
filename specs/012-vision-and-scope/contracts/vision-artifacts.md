# Contract: Vision Artifacts

Formats for the blocks of `docs/01-vision-and-scope/index.md`, its two diagrams and three illustrations, and the edits outside section 01 (FR-023). Content rows are in [data-model.md](../data-model.md); facts and choices are in [research.md](../research.md).

## Page blocks

### Strategic objectives table

`| Objective | Desired outcome | Realized by | Evidence (section 09) | Delivered by | Owner |`

- **Objective**: number and name, for example "1 Better everyday work for every employee".
- **Desired outcome**: about 10 words or fewer.
- **Realized by**: two or three Microsoft products or capabilities, glossary names verified against the section 02 catalog (constitution Principle I).
- **Evidence**: KPI dimension names, linking the [KPI catalog](../../../docs/09-measurement-kpis/kpi-catalog.md) once in the intro.
- **Delivered by**: section numbers as short links (`[07](../07-adoption-change/index.md)`).
- **Owner**: "<accountable> (<contributor>, <contributor>)".
- No targets or numbers.

### Goal-mapping chain

One sentence, then a one-row table: `| Organizational objective | Strategic objective | KPI dimension | Wave outcome |`. The row uses angle-bracket placeholders, linking [section 09](../../../docs/09-measurement-kpis/kpi-catalog.md) and the [section 07 adoption strategy](../../../docs/07-adoption-change/adoption-strategy.md).

### Guiding principles table

`| Principle | What it means | Applied by |`

- **Applied by**: section 02 platform principle names and DR ids linking the [decision log](../../../docs/12-appendix/decision-log.md).
- One intro sentence distinguishes the guiding principles from the section 02 platform principles and links the constitution as the authoring standard.

### Stakeholder group table

`| Group | Roles | Desired outcome | Start here |`

- **Roles**: canonical role names.
- **Desired outcome**: ends with the objective numbers in parentheses.
- **Start here**: two or three links, each followed by its question in a few words, separated by `;`.

### Scope table

`| Boundary | What it covers |`

- Rows: In scope, Out of scope, Assumptions, Caveats, Status of facts.
- Each row cites its sources and links its home section. Caveats are brief; dated product status is under Known limitations only. The Out of scope row links DR-003 (Copilot Studio) and DR-139 (other Copilot-branded products and personal accounts) in the decision log.
- **How to use this North Star** follows as a bold lead-in paragraph.

### Journey and steering

- The journey illustration, then five list items `**<Stage>**: <what it achieves>`.
- One sentence: the AI council advances a stage at its stage gate on evidence ([section 10](../../../docs/10-roadmap-maturity/index.md)).
- Steering: one or two sentences naming the executive sponsor, the AI council, the Copilot center of excellence, and the six program functions, linking [section 04](../../../docs/04-governance-operating-model/index.md) and the [operations, governance, and adoption page](../../../docs/02-target-architecture/operations-governance-adoption.md).

### Recommendations

Five numbered first moves, each in one sentence with one link to its home section.

### Known limitations

`- <statement> (verified <date>) [S-nnn].`

## Diagrams

### D-01-01 – From vision to outcomes (generic)

- `flowchart TB`.
- Nodes:
  - `V` vision;
  - `O1` to `O5` objectives, in a subgraph `OBJ["Strategic objectives"]`;
  - `S` "Sections 02 to 11 deliver";
  - `G` "Stakeholder outcomes: five groups".
- Edges: `V --> O1..O5`; `O1..O5 --> S`; `S --> G`; and `G -.->|"stage gates measure outcomes and steer the next stage"| OBJ` (dashed, back to the objectives; the vision stays fixed).
- No planes, components, or product names.
- Sources: [S-001].

### D-01-02 – Vision on a page (product-specific)

- File `docs/01-vision-and-scope/diagrams/vision-on-a-page.drawio.svg`, about 1600 × 900, uncompressed draw.io XML.
- Rows from top to bottom:
  1. Vision band: the vision sentence word for word (marker 1).
  2. Five objective cards: name, desired outcome, and one generic Microsoft 365 glyph (People, Bot, Lock Shield, Data Trending, Arrow Sync) (marker 2).
  3. Six principle chips, each naming one to three realizing Microsoft products from the data model (marker 3; constitution Principle I).
  4. Scope band (marker 4):
     - **In scope**: labeled neutral shapes for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork.
     - **Out of scope**: dashed labels for Copilot Studio, other Copilot-branded products, and personal accounts.
     - **Assumptions**: Cloud glyph "Commercial cloud"; Building glyph "One production tenant"; Microsoft Entra ID icon and Microsoft Agent 365 icon "License baseline: E5 + Microsoft 365 Copilot; Agent 365 or E7 for Agentic enterprise".
  5. Five stage chevrons with gate badges: Foundation, Controlled pilot, Production, Scale, Agentic enterprise, each naming the main capability it unlocks from the section 10 overview (marker 5; constitution Principle I).
- **Steps**: five items matching markers 1 to 5.
- **Legend**: names the icon sets shown and the icon gaps:
  - Microsoft Entra ID [S-003];
  - Microsoft Agent 365 from the Power Platform set [S-073];
  - generic Microsoft 365 glyphs [S-002];
  - no official icon for Microsoft 365 Copilot, Copilot Chat, or Copilot Cowork, so these are labeled neutral shapes;
  - no icon for out-of-scope items.
- **Caption**: supports the decision on what the program aims for and where its boundaries are; links D-02-17 for how the platform is built.
- Legible at slide size and in grayscale: labels carry the meaning, not color.

## Illustrations

| File | Background prompt (icon-free, text-free) | Overlay |
|---|---|---|
| `images/vision-hero.svg` | A bright guiding star above a connected organization at dawn: people in modern buildings and open spaces linked by soft light threads; calm, optimistic, wide; no text, logos, icons, layers, domes, paths, or stages | Pills "Microsoft 365 Copilot" and "Copilot Cowork"; Microsoft Entra ID and Microsoft Agent 365 icons in white circles with "Trusted by design"; "Illustrative" label |
| `images/journey-to-the-north-star.svg` | A voyage seen from the shore at dusk: a ship leaves a harbor and passes four lighthouses toward a star on the horizon; no text, logos, or icons | Text labels at the harbor (Foundation) and the four lighthouses (Controlled pilot, Production, Scale, Agentic enterprise); Microsoft Entra ID at Foundation; Microsoft Agent 365 at Agentic enterprise; "Illustrative" label |
| `images/outcomes-for-people.svg` | Five groups of people in a bright open workplace, each group in its own zone, with work flowing smoothly between them; no text, logos, or icons | Five group pills, one generic Microsoft 365 glyph per group (People Team, Data Trending, Megaphone Loud, Shapes Three, Lock Shield); "Illustrative" label |

Each SVG is at most about 400 KB, with a JPEG background about 1200 pixels wide. The raw generated images are not committed. The reasons are recorded in DR-138.

## Edits outside section 01

| File | Change |
|---|---|
| `docs/README.md` | `## Vision`: the vision sentence word for word plus `See [Vision and scope](./01-vision-and-scope/index.md).` `## Scope`: the Summary's scope sentence word for word plus the same link; the cloud and status-of-facts bullets are removed. Section 01 row purpose: "Vision, strategic objectives, guiding principles, scope, and where each reader starts". |
| `docs/02-target-architecture/context-and-capabilities.md` | Remove the known limitation "Section 01 will be rewritten…". The Known limitations block keeps its Learn naming bullet. |
| `docs/contributing.md` | Topic lookup: add "Program vision, strategic objectives, and guiding principles" and "Where each role starts reading", both pointing to `[01 Vision and scope](./01-vision-and-scope/index.md)`. Follow-up table: add `\| 01 \| Organization-specific objectives, goal mapping, and deviations \| organization-specific annex (outside the North Star) \|`. |
| `docs/12-appendix/glossary.md` | Two rows in "Products and concepts": Strategic objective (avoided synonym "pillar"); Guiding principle. Source [S-001]. |
| `docs/12-appendix/decision-log.md` | DR-138 "Section 01 as one vision page with outcome objectives"; DR-139 "Other Copilot-branded products and personal accounts out of scope". Each has Status, Date, Context, Options considered, Decision, Consequences, Affects, and Sources. |
| `docs/12-appendix/diagram-index.md` | Replace the D-01-01 and D-01-02 rows: `\| D-01-01 \| From vision to outcomes \| generic \| 01 \| inline \|`; `\| D-01-02 \| Vision on a page \| product-specific \| 01 \| docs/01-vision-and-scope/diagrams/vision-on-a-page.drawio.svg \|`. |
| `docs/12-appendix/source-register.md` | New rows S-553 to S-557; S-023 retrieved 2026-11-26 with updated notes; the "Used in" column matches the section 01 citations. |
| `docs/12-appendix/revalidation-checklist.md` | A new section "Vision and scope items" before "How to revalidate", with the items of research R13. |
| `docs/12-appendix/traceability.md` | The Sections column keeps "01" only in rows whose component or realizing product the page names (research R13). |
