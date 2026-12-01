# Implementation Plan: Icon Coverage

**Branch**: `014-icon-coverage` | **Date**: 2026-11-30 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `specs/014-icon-coverage/spec.md`

## Summary

Replace the 308 labeled neutral shapes in 82 of the 97 product-specific diagrams with icons, and align the 877 existing icons, so every product, feature, and concept shows one consistent, traceable icon (research R1–R19).

### How

- **Icon register**: a new appendix page, `docs/12-appendix/icon-register.md`, maps every product, feature, and concept to one icon and its source (about 100–150 rows). It also carries an editable icon sheet, an exception list (expected empty), and a trademark section.
- **Relaxed rule**, in five steps (FR-003):
  1. official Microsoft icon sets;
  2. the product's own Microsoft logo, or its family's logo;
  3. feature glyphs;
  4. third-party logo symbols where the vendor's guidelines allow;
  5. concept-type glyphs.

  Glyphs come from the Microsoft 365 glyphs, then Fluent UI System Icons (MIT; `@fluentui/svg-icons` 1.1.347 through the npm mirror).
- **Diagrams**: all 97 are regenerated from their session specs; 96 regenerate byte for byte today, and one stale label is synced first (R1).
  - **Empty placeholders** (289) become icon nodes: 48 px icons where the box was, caption unchanged, no layout change.
  - **Placeholders with a product name inside** (19) become icon chips with a solid border, 32 px icons, and the name.
  - **Multi-name labels** show up to three icons side by side.
  - **Existing icon nodes** get the register's icon where it differs.
- **Legends**: each changed diagram's Legend names exactly the sources shown and links the register; text claiming icon gaps is removed.
- **Illustrations**: the section 02 platform hero and trust boundaries are recomposed on their existing backgrounds; other illustrations only if an icon they show changes.
- **Validator**: `tools/validate-docs.ps1` gains five checks (I-REG, I-PH, I-CON, I-VAR, I-UNI) with negative tests N1–N6 (R13).
- **Constitution 1.4.0**: Principle II covers Microsoft's icon libraries, family logos, and third-party logo symbols (R16).

### Icon sources (research R5–R9)

| Item | Icon |
|---|---|
| Microsoft 365 Copilot | Copilot logo [S-558], its own logo |
| Copilot Chat, Copilot Cowork, Work IQ, Microsoft Copilot | Copilot logo, as family logo |
| Exchange | Its Microsoft Learn logo, if shown |
| Microsoft Purview, Defender XDR, Graph, Teams, Outlook, SharePoint, OneDrive, Edge, Viva Engage, Viva Insights, the Microsoft 365 admin center | A distinct glyph each, kept on the revalidation checklist; Microsoft Learn has no usable logo for them: SharePoint's is a 228 KB raster, Edge's has a malformed data URI, Office's is retired |
| OpenAI | Blossom symbol |
| SpaceXAI | The "AI model provider" glyph; the vendor now provides only SpaceX marks under a new name (implementation decision 2026-12-01) |
| Anthropic | The "AI model provider" glyph; its guidelines require prior approval |
| GitHub | The "source repository" glyph; its guidelines require prior written permission |

### Decisions

Clarification decisions (spec, 2026-11-30; 19 answers in five rounds, plus one planning correction):
- the relaxed rule, with third-party logos;
- the register page;
- the Microsoft 365 glyphs, then Fluent;
- one logo decision record;
- the validator checks for placeholders, same-name consistency, row variants, and unique icon files;
- multi-name labels show up to three icons;
- the family logo;
- feature glyphs;
- concept glyphs for process items;
- logo symbols only;
- existing icons aligned;
- concept-type rows;
- the icon sheet;
- unique icons per row;
- constitution scope (a), (b), and (c).

**Planning correction (2026-11-30)**: the chip question assumed labels inside the boxes. The facts showed 289 empty boxes with captions beneath, so empty boxes become icon nodes and only the 19 with an inside name become chips. The user confirmed this, and the spec records it.

Plan-phase choices without a new spec decision (research):
- Fluent style: color where published, else filled (R5).
- Logo selection, from Microsoft Learn file checks (R6).
- Glyphs for named Microsoft products without a usable icon or logo (R7).
- The family logo applies to the Copilot family only (R8).
- Vendor-by-vendor logo outcomes (R9).
- Trademark section and attributions (R10).
- Records:
  - DR-141 for the rule and checks;
  - DR-142 for the logo table, with DR-140 amended by DR-142;
  - sources S-559 to S-565 (R15).
- Validator checks parse the embedded draw.io XML (R13).
- The icon sheet is an editable `.drawio.svg` without a diagram id (R12).

Analysis decisions (asked one per finding in `/speckit-analyze` on 2026-11-30; recorded in the spec as "analysis decision 2026-11-30"):
- K1: constitution 1.4.0 also rewords the product-specific tier line: official product icons where they exist, otherwise the register's logo or glyph.
- U1: FR-003 step 2 gives a named Microsoft product without an icon, own logo, or usable family logo its own distinct glyph, tracked on the revalidation checklist.
- A1: SC-005 becomes a two-part test:
  - recognition of items with official icons or logos, captions hidden;
  - finding glyph-shown items, captions visible.
- I1: six register kinds everywhere: official icon set, logo exception, family logo, third-party logo, Microsoft 365 glyph, Fluent UI System Icons glyph.
- C1: proceed with the Copilot and Exchange logos under DR-142, which records Microsoft's trademark guidance and the mitigations.
- U2: names after a colon or in brackets add icons only when they are named products or vendors, whatever the label's subject.
- A2: 400 KB is a hard limit for diagrams, illustrations, and the icon sheet. Implementation exempted the icon sheet (decision 2026-12-01): one editable sheet embeds each icon twice and measures about 890 KB.
- I2: third-party attributions live in the register's trademark section and the Legends, naming the owner as the vendor's brand or legal page states it.
- E1: T033 checks the changed files against FR-013.

Second analysis pass (2026-11-30; recorded in the spec as "analysis decision 2026-11-30, second pass"):
- I1: the contributing guide draft and DR-141 state the distinct-glyph rule for named Microsoft products without an icon or usable logo.
- K1: the icon sheet carries a title, and the page gives it a legend and a DR-141 decision caption, meeting Principle II's diagram rule.
- A1: the reader test's two samples are defined by register kind.

Third analysis pass (2026-11-30):
- I1: one allowed-matches list for the final scan, including the decision log's historical records.
- I2: the illustration tasks wait for the section 01 and 02 diagram tasks that edit the same pages.
- I3: T001 syncs the stale label before taking the baseline.
- I4: S-563 to S-565 are "Used in" the icon register and the decision log.

Fourth analysis pass (2026-11-30):
- U1: uniqueness compares a normalized glyph identity, so the same glyph in another size, style, or color counts as the same icon. This applies to validator check I-UNI, T008, the session check, the data model, FR-004, and FR-012.

Fifth analysis pass (2026-11-30):
- E1: research R15 and quickstart scenario 8 cover DR-005's "Amended by: DR-141" line as well as DR-140's.

Implementation decision (2026-12-01): "SpaceXAI" shows the "AI model provider" glyph instead of a logo. Its brand page now redirects to spacexsi.com, whose download provides only SpaceX marks under the name SpaceX Super Intelligence, which don't match the name Microsoft Learn uses.

### Edits (FR-013)

- **Diagrams**: the product-specific `.drawio.svg` files that change (expected: nearly all 97).
- **Pages**: the section pages' Legends, Descriptions, alt text, and known limitations that mention icons.
- **Illustrations**:
  - `docs/02-target-architecture/images/platform-hero.svg`;
  - `docs/02-target-architecture/images/trust-boundaries.svg`;
  - any other illustration whose icon changes in the register.
- **Icon register**: `docs/12-appendix/icon-register.md` (new) and `docs/12-appendix/images/icon-sheet.drawio.svg` (new).
- **Documentation home**: `docs/README.md`, the appendix row and the appendix pages line.
- **Constitution**: `.specify/memory/constitution.md`, version 1.4.0.
- **Validator**: `tools/validate-docs.ps1`, with the icon block, the light-check list, and the synopsis.
- **Appendix records**:
  - `docs/12-appendix/decision-log.md`: DR-141, DR-142, and "Amended by" lines on DR-005 (by DR-141) and DR-140 (by DR-142);
  - `docs/12-appendix/source-register.md`: S-559 onward;
  - `docs/12-appendix/revalidation-checklist.md`: the icon item.
- **Contributing guide**: `docs/contributing.md`, the Icons convention.

No change to diagram ids, the diagram index, the glossary, the traceability view, the README, or the README banner.

## Technical Context

**Language/Version**: Markdown (GFM); draw.io `.drawio.svg` with uncompressed XML; SVG composition for illustrations; PowerShell 7+ for the validator

**Primary Dependencies**: None at runtime. Authoring aids, none committed:
- the session generator `gen_reference.py`, extended for the `fluent:` and `logo:` sets, multi-icon nodes, chips, and the exceptions guard;
- `compose_011.py`, extended for the new icon sets;
- `render_011.py` (resvg, Pillow);
- a session check `check_014.py` and the register map `register-014.json`;
- icon sets in the ignored `docs/assets/icons/`:
  - the existing Azure, Entra, Microsoft 365, and Power Platform sets;
  - Fluent from `@fluentui/svg-icons` 1.1.347 through `https://packagefeedproxy.microsoft.io/npm/`;
  - logos from Microsoft Learn and the vendors' downloads.

**Storage**: Files in the Git repository. Icons are embedded as base64 in each diagram and image; icon files are never committed (`.gitignore` and the validator's git hygiene check).

**Testing**:
- `tools/validate-docs.ps1`, extended, with 0 failures and 0 warnings;
- negative tests N1–N6;
- session checks for placeholders, consistency, forbidden icons, structure, and size;
- color and grayscale renders;
- the reader test (SC-005);
- see [quickstart.md](./quickstart.md).

**Target Platform**: GitHub rendering of `.drawio.svg` and SVG images (light and dark themes; diagrams carry a white background); editing in draw.io

**Project Type**: Documentation set

**Performance Goals**: The validator run grows by less than 10 seconds (97 XML parses, about 1,200 hashes). Reader goal from the spec, SC-005, has two parts:
- at least 9 of 10 items of kind official icon set, logo exception, family logo, or third-party logo named with captions hidden;
- at least 9 of 10 items of kind Microsoft 365 glyph or Fluent UI System Icons glyph located within one minute.

**Constraints**:
- **Icons**: unmodified, symbol-only logos, labels beside icons, no image-model drawing, no Copilot Studio icon.
- **Uniqueness**: one icon per register row, with family logos the only shared icons.
- **Layout**: diagram ids, numbered markers, Steps lists, captions, and positions unchanged, except the two section 02 layout adjustments and the chip widening recorded in FR-005 (implementation decision 2026-12-01).
- **Size**: each diagram at most 400 KB.
- **Legends**: exact sources shown, linking the register.
- **Trademarks**: attributions, with no implied endorsement.
- **Confidentiality**: no customer data, tenant identifiers, personal data, prices, or secrets.

**Scale/Scope** (inventory of 2026-11-30; see [data-model.md](./data-model.md#volumes-2026-11-30)):
- 97 diagrams;
- 1,185 nodes: 877 icon nodes, 289 empty placeholders, 19 placeholders with an inside name;
- 847 distinct names and 117 icon references today;
- about 100–150 register rows;
- 105 icon-gap lines in 93 Markdown files;
- 2 to 5 illustrations;
- 2 decision records and 7 sources;
- 1 constitution amendment and 1 validator block with 5 checks.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.3.0, as amended by this feature to v1.4.0 (FR-014; [records-and-guidance.md](./contracts/records-and-guidance.md#constitution-140)).

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Diagram content stays final; icons make the products realizing each component recognizable, and the register names each product's real icon or logo source. | Pass |
| II. Visual-first, two tiers, official icons, editable sources | Every product-specific diagram stays an editable `.drawio.svg` with title, Legend, and caption; generic Mermaid diagrams stay vendor-neutral. Icons come from official Microsoft icon sources, unmodified; official product icons are used wherever they exist, and otherwise the register's logo or glyph, as the reworded tier line in 1.4.0 allows (analysis K1). Logos are recorded exceptions (DR-140, DR-142) allowed by the amended Principle II (1.4.0: icon libraries, family logos, third-party symbols). Legends name the exact sources. | Pass (with the 1.4.0 amendment) |
| III. Layered, consistent views and traceability | One icon per product, feature, or concept across all layers (register, validator I-CON, I-VAR, I-UNI); the traceability view below maps requirements to artifacts; diagram ids and the traceability page stay unchanged. | Pass |
| IV. Secure, governed, compliant by design | Trademark and licensing risk is recorded in DR-142 with owner, expiry, quarterly re-check, and mitigations; vendor guidelines are followed, with Anthropic and GitHub excluded. No secrets or identifiers. | Pass |
| V. Scalable, phased, measurable | Measurable outcomes SC-001 to SC-007; work in phases by section with renders and commits; the validator keeps the result from regressing. | Pass |
| Source accuracy, naming, decision records | New sources S-559 onward with verification dates; DR-141 and DR-142; the DR-140 "Amended by" line; names follow the glossary and Microsoft Learn (for example "SpaceXAI"). | Pass |
| Accessibility and confidentiality | Captions unchanged and beside icons; grayscale legibility checked; alt text and descriptions updated to the icons shown. | Pass |
| Conventional Commits, PR compliance check, and amendments | Applied; the PR carries the compliance check, the amendment's rationale, migration impact, and Sync Impact Report, and needs a maintainer's approval before merge. | Pass |

**Post-design re-check (after Phase 1)**: Pass.
- The contracts keep icons unmodified and traceable, and keep logos recorded and attributed.
- The validator enforces the register, so placeholders and inconsistent icons can't return.
- No NEEDS CLARIFICATION remains.

## Design Views

Added under the constitution's workflow gate: "A specification or plan MUST NOT be approved unless it includes the diagrams required by Principle II and a traceability view required by Principle III".

### Generic design view: from label to icon

**Tier**: generic

```mermaid
flowchart LR
  N["Diagram node name (inside name or caption)"]
  R["Icon register row"]
  S1["1 Official Microsoft icon set"]
  S2["2 Product or family logo"]
  S3["3 Feature glyph"]
  S4["4 Third-party logo symbol"]
  S5["5 Concept-type glyph"]
  X["Exception list"]
  D["Regenerated diagram: icon node or chip"]
  L["Legend: sources and register link"]
  V["Validator: I-REG, I-PH, I-CON, I-VAR, I-UNI"]
  N --> R
  R --> S1
  R --> S2
  R --> S3
  R --> S4
  R --> S5
  N -.->|"no fitting icon or out of scope"| X
  S1 --> D
  S2 --> D
  S3 --> D
  S4 --> D
  S5 --> D
  D --> L
  V -.->|"checks"| D
  V -.->|"checks"| R
  V -.->|"checks"| X
```

**Legend**: Rectangles are artifacts and rule steps. Solid arrows show how a node's name leads to its one icon; the dotted arrow is the exception path; dashed arrows are validator checks.

**Caption**: Supports the decision on how every node in a product-specific diagram gets exactly one traceable icon, in the relaxed rule's order, and how the validator keeps it that way.

**Description**: A node's name maps to one icon register row. The row's icon comes from the first applicable step of the relaxed rule, and the regenerated diagram shows it as an icon node or a chip. The Legend names the sources and links the register. Names with no fitting icon, or out of scope, go to the exception list. The validator checks the register, the placeholders, and the consistency of icons across diagrams.

### Product-specific design view

**Tier**: product-specific

The product-specific view is the icon sheet, `docs/12-appendix/images/icon-sheet.drawio.svg`, built in this feature. It shows every register row's actual icon with its number and name:
- official Microsoft icons (for example Microsoft Entra ID [S-003], Microsoft Intune [S-005], Microsoft Agent 365 [S-073]);
- the Copilot logo [S-558] for Microsoft 365 Copilot and, as the family logo, for Copilot Chat, Copilot Cowork, Work IQ, and Microsoft Copilot;
- Microsoft 365 glyphs [S-002] and Fluent UI System Icons [S-559] for features, concept types, and products without a usable icon;
- the OpenAI symbol.

Its layout is in [icon-register-page.md](./contracts/icon-register-page.md); D-02-17 "North Star enterprise architecture" shows the result in a real diagram after regeneration.

### Traceability view

| Requirements | Artifact | Visuals | Sources |
|---|---|---|---|
| FR-001, FR-002, FR-005, FR-007 | Regenerated product-specific diagrams | 97 `.drawio.svg` | [S-002], [S-003], [S-005], [S-073], [S-558], [S-559], logos |
| FR-003, FR-004, FR-010 | Icon register page and icon sheet | Icon sheet | All icon sources; DR-141 |
| FR-006 | Legends, descriptions, alt text, known limitations | – | As shown per diagram |
| FR-008 | Section 02 illustrations (and others if their icons change) | Platform hero, trust boundaries | Register |
| FR-009 | DR-142, DR-140 amended, source register, revalidation checklist | – | [S-558], [S-560]–[S-565] |
| FR-011 | Contributing guide Icons convention | – | DR-141 |
| FR-012 | Validator icon block, negative tests | – | – |
| FR-013 | Scope of edits (above) | – | – |
| FR-014 | Constitution 1.4.0 | – | – |

## Project Structure

### Documentation (this feature)

```text
specs/014-icon-coverage/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── icon-register-page.md        # Register page order, tables, trademarks, links
│   ├── diagram-icons.md             # Spec fields, rendering, mapping, Legends, illustrations, checks
│   ├── validator-icon-checks.md     # Five checks, parsing, negative tests
│   └── records-and-guidance.md      # Constitution 1.4.0, DR-141, DR-142, sources, checklist, guide, home
├── checklists/
│   └── requirements.md
└── tasks.md                         # Created by /speckit-tasks
```

### Source Code (repository root)

```text
.specify/memory/constitution.md         # Principle II 1.4.0
tools/
└── validate-docs.ps1                   # Icons block (five checks), light-check list, synopsis
docs/
├── README.md                           # Appendix row and appendix pages line
├── contributing.md                     # Icons convention
├── 01-vision-and-scope/ … 11-continuous-evaluation/
│   ├── *.md                            # Legends, descriptions, alt text, known limitations
│   ├── diagrams/*.drawio.svg           # Regenerated product-specific diagrams
│   └── images/*.svg                    # Section 02 illustrations recomposed (others only if needed)
├── 12-appendix/
│   ├── icon-register.md                # New
│   ├── images/icon-sheet.drawio.svg    # New
│   ├── decision-log.md                 # DR-141, DR-142; DR-140 amended
│   ├── source-register.md              # S-559 onward
│   └── revalidation-checklist.md       # Icon item
└── assets/icons/                       # Ignored: azure, entra, m365, powerplatform, fluent, logos
```

**Structure Decision**: The register lives with the other appendix pages, and its icon sheet in a new `docs/12-appendix/images/` folder, following the section folders' `images/` convention. Icon files stay in the ignored `docs/assets/icons/`, because `docs/assets/` is reserved for untracked icon sets.

## Complexity Tracking

No violations after the version 1.4.0 amendment. Before it, four planned uses would conflict with Principle II's wording (FR-014):
- glyphs for named products that have no official product icon (the tier line requires "official product icons for each named Microsoft service or component");
- glyphs from Fluent UI System Icons;
- the Copilot logo standing in for Copilot Chat, Copilot Cowork, and Work IQ;
- the OpenAI logo symbol.

The amendment widens the rule in bounded ways and doesn't waive it:
- icons stay unmodified and official or recorded;
- each logo needs a decision record with source, owner, and expiry, a quarterly re-check, and replacement once an official icon exists;
- third-party logos need the vendor's published permission and an attribution.

The alternative, keeping placeholders for every product without an official icon, was rejected in clarification.
