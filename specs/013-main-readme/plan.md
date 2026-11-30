# Implementation Plan: Main README

**Branch**: `013-main-readme` | **Date**: 2026-11-28 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `specs/013-main-readme/spec.md`

## Summary

Rewrite the repository's root `README.md` as a short, engaging landing page of about 190 counted words (at most 200). Its order:
- a banner;
- the title;
- the purpose and vision;
- the link to the documentation entry point;
- the five strategic objectives as short labels;
- the scope;
- a two-sentence architecture summary with the North Star enterprise architecture diagram D-02-17, whose caption links the generic D-02-01;
- the links to get started, ending with a trademark line.

`docs/README.md` stays the entry point and is unchanged; the README links it right after the overview and again at the end.

### Banner and logo

- **Banner**: `docs/images/north-star-banner.svg`, 1536 × 384, made with the DR-136 method:
  - an abstract generated blue gradient with a single star;
  - the Copilot logo on a white tile;
  - the title in two lines and the tagline "From assisted work to delegated work" (research R3, R4).
- **Logo**: Microsoft publishes no Microsoft 365 Copilot icon in its architecture icon sets (checked 2026-11-28), so the banner uses the Copilot logo that Microsoft Learn serves (S-558), unmodified. This is a logo exception under constitution Principle II, which this feature amends to version 1.3.0 to allow it, recorded in DR-140 with:
  - owner: the repository maintainer;
  - expiry: 2027-11-28, re-checked each quarter;
  - mitigations: a trademark and non-endorsement line in the README, the amendment and exception documented in the PR, and the revalidation checklist's icon item extended for DR-140 (research R5, R6, R8, R11).

### Validator

`tools/validate-docs.ps1` gains a "Root README" block that fails when (research R7):
- a link or image breaks;
- the vision sentence, the scope sentence, or an objective's full name drifts from the section 01 Summary;
- a glossary component name is missing;
- the README exceeds 200 counted words.

### Decisions

Clarification decisions (spec, 2026-11-28; ten answers):
- at most 200 counted words; the components are named without products;
- the banner carries the title and tagline;
- D-02-17 is the architecture visual;
- alt text isn't counted;
- the validator checks the README's links and images;
- an abstract banner with the Copilot logo as a recorded logo exception (allowed by constitution version 1.3.0 after the analysis);
- the trademark line isn't counted;
- the validator also checks the sync with section 01 and the word cap;
- the exception expires 2027-11-28 with quarterly re-checks;
- the objectives are one line of short labels with full names as link titles.

Plan-phase choices without a new decision (research):
- the banner lives in `docs/images/`, because `docs/assets/` fails the validator's git hygiene check (R3);
- the logo source is Microsoft Learn's `logo_copilot.svg` (R5);
- the objective labels reuse section 01's D-01-01 short forms (R1);
- DR-140 complements DR-136 instead of amending it (R8).

Analysis decisions (asked one per finding in `/speckit-analyze` on 2026-11-28; recorded in the spec as "analysis decision 2026-11-28" where they change the spec):
- the constitution is amended to version 1.3.0: Principle II allows a product's official logo, unmodified, as a logo exception when no official icon set has an icon for it, recorded with source, owner, and expiry (K1; research R11);
- the D-02-17 caption links the generic D-02-01, so the README offers both diagram tiers (K2);
- banner text must be legible at the README's full width; on narrow screens the Markdown title and the vision sentence repeat it (U1);
- each phase is committed, so the negative tests restore the README with `git checkout` (I1);
- the validator collapses whitespace on both sides before the sentence checks (U2);
- the caption says "product facts are cited in the linked sections, with verification dates in the source register" (I2);
- T017 adds a claims review for SC-007 (E1).

Second analysis pass (2026-11-28; recorded in the spec as "analysis decision 2026-11-28, second pass" where they change the spec):
- the contributing guide's Icons rule gains one sentence on the logo exception, and the constitution's Sync Impact Report lists the contributing guide as runtime guidance to update (C1);
- FR-003 drops "terms link to the glossary": the README explains no terms (U1);
- the existing Target architecture icon item in the revalidation checklist is extended for DR-140 instead of adding a new item (D1);
- a seventh validator check, R-COMP, requires every glossary component name in the README, with negative test N6 (E1);
- T002 and the constitution part of T003 are marked done (I1);
- S-558's "Used in" reads "root README (banner)", because "00" denotes `docs/README.md` in the diagram index (I2).

Third analysis pass (2026-11-30): the logo fallback that edited its markup is removed; the planned embedding was verified in the integrated browser and `render_011.py`, and any future fallback scales the unchanged `image` element with `transform` (I1).

### Edits outside the README (FR-017)

- `docs/images/north-star-banner.svg` (new).
- `.specify/memory/constitution.md`: the logo exception in Principle II, version 1.3.0, with a Sync Impact Report that lists the contributing guide as updated runtime guidance.
- `tools/validate-docs.ps1`: the "Root README" block and a header line.
- `docs/contributing.md`: one "Landing page" bullet under Conventions, and one sentence on the logo exception in the Icons convention.
- `docs/12-appendix/decision-log.md`: DR-140.
- `docs/12-appendix/source-register.md`: S-558.
- `docs/12-appendix/revalidation-checklist.md`: the root README in two "Pages to update" lines, and the existing Target architecture item on official icons extended for DR-140.

No change to `docs/README.md`, sections 01 to 11, diagrams, the diagram index, the glossary, or the traceability view.

## Technical Context

**Language/Version**: Markdown (GFM), SVG composition, PowerShell 7+ for the validator

**Primary Dependencies**: None at runtime. Authoring aids, none committed:
- the image generation tool, for the abstract background;
- a session-local banner compositor (`compose_banner_013.py`, Pillow from the PyPI mirror);
- `render_011.py` for color and grayscale PNG renders;
- a session check `check_013.py`.

**Storage**: Files in the Git repository: `README.md`, `docs/images/north-star-banner.svg` (at most about 400 KB), `tools/validate-docs.ps1`, and four docs pages. The Copilot logo is embedded in the banner; the raw generated image and icon sets aren't committed.

**Testing**:
- `tools/validate-docs.ps1`, extended, with 0 failures and 0 warnings;
- negative tests N1 to N6 for the new checks;
- the session check, the banner review, and the reader test in [quickstart.md](./quickstart.md).

**Target Platform**: GitHub rendering of the repository home (light and dark themes, wide and narrow windows), and a local Markdown preview

**Project Type**: Documentation set

**Performance Goals**: N/A. The reader goals come from the spec:
- SC-001: purpose, scope boundary, and three objectives stated after 60 seconds;
- SC-002: the entry point one click away, before the first `##` heading;
- SC-003: about one minute to read.

**Constraints**:
- **Length**: at most 200 counted words (rendered text only; alt text, the trademark line, link targets and titles, image paths, and separators excluded).
- **Exact sync**: the vision and scope sentences and the five objective names stay identical to section 01, as the validator checks.
- **Single homes**: no content beyond the overview, objectives, scope, architecture summary, and trademark line.
- **Icons**: only the Copilot logo, under DR-140; no other product icon or logo, and nothing drawn by the image model.
- **Confidentiality**: no customer data, tenant identifiers, personal data, prices, or secrets.

**Scale/Scope**:
- 1 README rewritten (8 blocks, 2 images, about 15 links).
- 1 banner created.
- 1 validator block with 7 checks.
- 3 register and guide files edited.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.3.0, as amended by this feature (v1.2.0 had no logo exception; analysis K1).

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | The README names the seven components; D-02-17 shows the Microsoft products and official icons that realize each, and the caption links section 02, where the component table lists them. | Pass |
| II. Visual-first, two tiers, official icons, editable sources | The README embeds D-02-17 (product-specific) and links D-02-01 (generic) in its caption, so both tiers are one click away; the banner is an editable SVG. The Copilot logo is a logo exception under the amended Principle II, recorded in DR-140 with source, owner, and expiry. This plan carries the design views the workflow gate requires. | Pass |
| III. Layered, consistent views and traceability | The README is the context layer's front door; component, stage, and objective names come from the glossary, section 01, and section 02 unchanged; the traceability view below maps requirements to blocks. | Pass |
| IV. Secure, governed, compliant by design | The README is a landing page, not a design; it names the Control plane and the trusted-AI objective and links section 01, whose starting pages route security reviewers to section 05. No secrets or identifiers. The exception has owner, rationale, and expiry. | Pass |
| V. Scalable, phased, measurable | The architecture summary names the five evidence-gated maturity stages; the objectives link to their KPI dimensions in section 01. | Pass |
| Source accuracy, naming, decision records | No new product claims; the logo source is registered (S-558) and the exception recorded (DR-140); names follow the glossary. | Pass |
| Accessibility and confidentiality | Alt text of 30 words or fewer for both images; banner legible in grayscale and both themes; full objective names on hover and one click away. | Pass |
| Conventional Commits, PR compliance check, and amendments | Applied; the PR carries the compliance check, the amendment's rationale, migration impact, and Sync Impact Report, and needs a maintainer's approval before merge. | Pass |

**Post-design re-check (after Phase 1 and the analysis)**: Pass.
- The contracts limit the logo to the banner and require the trademark line, the S-558 entry, DR-140, and the extended revalidation icon item.
- The validator checks keep the README in sync with section 01, so it can't drift from the single home of the vision.
- No NEEDS CLARIFICATION remains.

## Design Views

Added under the constitution's workflow gate: "A specification or plan MUST NOT be approved unless it includes the diagrams required by Principle II and a traceability view required by Principle III".

### Generic design view: how the README routes readers

**Tier**: generic

```mermaid
flowchart TB
  B["Banner: Copilot logo, title, tagline"]
  O["Overview: purpose and vision"]
  E["Entry link"]
  OBJ["Strategic objectives: five short labels"]
  S["Scope sentence"]
  A["Target architecture: seven components and D-02-17"]
  G["Get started and trademark line"]
  DH["Documentation home (docs/README.md)"]
  S01["Section 01: objectives, scope, starting pages"]
  S02["Section 02: D-02-17 and component table"]
  V["Validator: links, sync with section 01, component names, at most 200 words"]
  B --> O --> E --> OBJ --> S --> A --> G
  E --> DH
  OBJ --> S01
  S --> S01
  A --> S02
  G --> DH
  G --> S01
  V -.->|"checks"| O
  V -.->|"checks"| OBJ
  V -.->|"checks"| S
  V -.->|"checks"| A
```

**Legend**: Rectangles are the README blocks, in reading order, and the pages they route to. Solid arrows are reading order and links; dashed arrows are validator checks.

**Caption**: Supports the decision on how a 200-word landing page orients every visitor and routes them to the single homes, while the validator keeps it in sync with section 01.

**Description**: The visitor moves from the banner through the overview, the entry link, the objectives, the scope, and the architecture to the closing links. The entry link and the closing links lead to the documentation home; the objectives, scope, and where each role starts lead to section 01; the architecture leads to section 02. The validator checks the vision sentence, the objective names, and the scope sentence against section 01, and the component names against the glossary.

### Product-specific design view

**Tier**: product-specific

The product-specific view is the existing D-02-17 "North Star enterprise architecture" ([enterprise-architecture.drawio.svg](../../docs/02-target-architecture/diagrams/enterprise-architecture.drawio.svg)). The README embeds it unchanged and links the generic tier, D-02-01 "Platform at a glance", in its caption. D-02-17 shows:
- the seven components with their main building blocks and the official icons of Microsoft Entra ID, Microsoft Intune, Microsoft Agent 365, and the other products that have one;
- the eleven sections around them;
- the five maturity stages with gates.

The banner ([readme-artifacts.md](./contracts/readme-artifacts.md#banner-docsimagesnorth-star-bannersvg)) carries the Copilot logo under DR-140 and no architecture content.

### Traceability view

| Requirements | README block or artifact | Visuals | Sources |
|---|---|---|---|
| FR-001, FR-002, FR-003 | Whole README; order and length | – | – |
| FR-004, FR-005, FR-018 | Banner | Banner with the Copilot logo | Copilot logo [S-558]; DR-136, DR-140 |
| FR-006, FR-012 | Title, overview, entry link | – | Documentation home; section 01 Summary |
| FR-007 | Strategic objectives | – | Section 01 Summary and D-01-01 |
| FR-008 | Scope | – | Section 01 Summary |
| FR-009, FR-010, FR-011 | Target architecture | D-02-17 embedded; D-02-01 linked | Section 02 Summary and component table; source register |
| FR-013, FR-014 | Get started | – | Section 01 starting pages; documentation home; contributing guide; LICENSE |
| FR-015, FR-018 | Trademark line | – | DR-140 |
| FR-016 | Validator "Root README" block | – | Section 01 Summary |
| FR-017 | Constitution, contributing guide, decision log, source register, revalidation checklist | – | DR-140, S-558; constitution v1.3.0 |

## Project Structure

### Documentation (this feature)

```text
specs/013-main-readme/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── readme-page.md               # Order, draft text, exact text and sources, rules
│   ├── readme-artifacts.md          # Banner, DR-140, S-558, contributing bullet, revalidation edits
│   └── validator-readme-checks.md   # Six checks, word count, negative tests
├── checklists/
│   └── requirements.md
└── tasks.md                         # Created by /speckit-tasks
```

### Source Code (repository root)

```text
README.md                              # Rewritten landing page
.specify/memory/constitution.md        # Principle II logo exception (v1.3.0)
LICENSE                                # Linked, unchanged
tools/
└── validate-docs.ps1                  # "Root README" block (seven checks)
docs/
├── images/
│   └── north-star-banner.svg          # New banner with the Copilot logo (DR-140)
├── contributing.md                    # "Landing page" bullet; logo exception in the Icons convention
├── 02-target-architecture/diagrams/enterprise-architecture.drawio.svg   # D-02-17, embedded unchanged
└── 12-appendix/
    ├── decision-log.md                # DR-140
    ├── source-register.md             # S-558
    └── revalidation-checklist.md      # Root README in Pages to update; icon item extended for DR-140
```

**Structure Decision**: The root README stays the landing page and `docs/README.md` the entry point. All media stays under `docs/`, in a new `docs/images/` folder, because `docs/assets/` is reserved for untracked icon sets.

## Complexity Tracking

No violations after the version 1.3.0 amendment. Before it, the Copilot logo conflicted with Principle II (analysis K1). The amendment adds a bounded logo exception instead of waiving the rule: it applies only where no official icon set has the product's icon, and needs a decision record with source, owner, and expiry, a quarterly re-check, and replacement once an official icon exists. DR-140 is the first such record. The alternatives, no icon with a large product name and the labeled Microsoft 365 "Bot" glyph, were offered and declined.
