# Tasks: Icon Coverage

**Input**: Design documents from `/specs/014-icon-coverage/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. Quality is enforced by `tools/validate-docs.ps1`, which gains five icon checks with negative tests N1–N6 as SC-006 requires (US1 and US2). The session check `check_014.py`, color and grayscale renders, the legitimacy review, and the reader test in [quickstart.md](./quickstart.md) complete it.

**Organization**: Tasks are grouped by user story. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: The user story the task belongs to (US1–US4)

## Authoring rules that apply to every task

- **Paths.** The session folder is `C:\Users\mabuss\.copilot\session-state\9b36c187-7e54-41d1-ac03-8b19f3b824d5\files` (short: `<session>`). Session tools live in `<session>\tools\`, diagram specs in `<session>\specs\`, and renders in `<session>\render\`. None of them is committed. Mark tasks done with `python <session>\tools\mark_014.py <Txxx>`.
- **Source of truth.** Diagrams are only ever regenerated from their specs with `gen_reference.py`, never edited by hand (research R1). The register map `<session>\register-014.json` is the single working source for:
  - register rows;
  - name-to-row mapping;
  - the register page;
  - the icon sheet;
  - spec rewrites (research R11).
- **Spec lookup.** The spec for `docs/<NN-folder>/diagrams/<name>.drawio.svg` is the first file that exists of `<NN>-<name>.json`, `01-02-<name>.json` (section 01 only), `<name>2.json`, and `<name>.json`, in `<session>\specs\`.
- **Icon rule** (FR-003), in this order:
  1. official Microsoft icon set;
  2. the product's Microsoft logo, or its family's (the Copilot logo for Copilot Chat, Copilot Cowork, Work IQ, and Microsoft Copilot);
  3. a feature glyph;
  4. a third-party logo symbol where the vendor's guidelines allow (OpenAI only; SpaceXAI uses a glyph, implementation decision 2026-12-01);
  5. the concept type's glyph.

  Glyphs come from the Microsoft 365 glyphs [S-002] first, then Fluent UI System Icons [S-559]: color style where published, else filled, largest size. Anthropic and GitHub get glyphs, not logos (research R9). Products without a usable icon or logo get one distinct glyph each (research R7).
- **Icon form.** Icons are:
  - embedded as base64, unmodified (never redrawn, recolored, cropped, or distorted), and scaled uniformly;
  - shown with the caption beside or beneath;
  - logos as the symbol only, without wordmark;
  - never drawn by the image model;
  - never the Copilot Studio icon.
- **Uniqueness.** "Every register row MUST have its own icon"; family logos are the only shared icons (FR-004).
- **Replacement design** (FR-005):
  - **empty placeholder**: becomes an icon node, with 48 px icons centered where the box was and the caption unchanged beneath;
  - **box with an inside name**: becomes an icon chip: the same box with a solid border, 32 px icons at the left, the name to their right, the caption beneath;
  - **existing icon nodes**: keep their 48 px icon size;
  - **multi-name labels**: up to three icons side by side, a shared logo once, and "whatever the label's subject, names after a colon or in brackets add icons only when they are named products or vendors; features, attributes, and concepts there add none".
- **Unchanged.** Diagram ids, numbered markers, Steps lists, captions, the diagram index, the glossary, the traceability view, the root README, and the README banner.
- **Size.** Each diagram and illustration is "at most 400 KB".
- **Icon files.** Icon sets and downloaded logos stay in the ignored `docs/assets/icons/` (`fluent/`, `logos/microsoft-learn/`, `logos/openai/`, plus the existing sets) and are never committed. `git status --porcelain docs/assets` must stay empty.
- **Shared files.** `tools/validate-docs.ps1`, `docs/12-appendix/*.md`, `docs/contributing.md`, `docs/README.md`, and `.specify/memory/constitution.md` are edited by one task at a time.
- **Records.** Decision-log ids stay sequential: DR-141, then DR-142. A record that changes an older one adds "- **Amended by**: DR-xxx (2026-11-30)" after the older record's Sources line. A new source is registered in the same task as its first citation.
- **Line endings.** All edited files use CRLF. Preserve them, and normalize mixed endings after editing.
- **Package mirrors.** Python packages come only from `https://packagefeedproxy.microsoft.io/pypi/simple`, and npm packages only from `https://packagefeedproxy.microsoft.io/npm/`.

### Section procedure (used by T011–T021)

For section `<NN>` in `docs/<NN-folder>/`:

1. **Rewrite the specs.** Run `python <session>\tools\apply_register_014.py --section <NN>` to rewrite the section's diagram specs from the register map:
   - every node gets its register icons;
   - empty placeholders become icon nodes, and boxes with an inside name become chips;
   - existing icon nodes are aligned;
   - multi-name labels get up to three icons in label order, with a shared logo once.
2. **Fix spec descriptions.** In each rewritten spec's `description` (the diagram's SVG `<desc>`), replace any mention of labeled neutral shapes, placeholders, or missing icons with the icons now shown.
3. **Regenerate.** Regenerate every product-specific diagram of the section into `docs/<NN-folder>/diagrams/<name>.drawio.svg` with `python <session>\tools\gen_reference.py <spec> <out> --exceptions <session>\exceptions-014.json`.
4. **Check.** Run `python <session>\tools\check_014.py --section <NN> --placeholders --structure --size`. Expected:
   - 0 placeholders, except names on the exception list;
   - node ids, edges, step markers, and captions identical to `<session>\specs-pre-014\`;
   - every file "at most 400 KB".
5. **Review renders.** Render every changed diagram with `python <session>\tools\render_011.py <files>` and again with `--gray`, then view each PNG at native size:
   - no overlaps;
   - captions readable;
   - arrows meeting their nodes;
   - logos and glyphs recognizable in grayscale.

   Fix problems only by small moves of the changed icons, chips, or chip widths in the spec ("small layout adjustments where an icon needs room", FR-005), then regenerate and re-check. If small moves can't fix crowding, stop and report it rather than change diagram content.
6. **Update the pages.** In the section's pages (`docs/<NN-folder>/*.md`), rewrite each product-specific diagram's **Legend** icon sentence with the pattern in [diagram-icons.md](./contracts/diagram-icons.md#legend-pattern-each-changed-product-specific-diagram):
   - only the sources shown;
   - logos under DR-142;
   - the owner clause for any third-party logo;
   - the link `../12-appendix/icon-register.md`.

   Remove or correct every statement about labeled neutral shapes, placeholders, missing icons, or icon gaps in the **Description**, the image alt text (at most 30 words), and known limitations.
7. **Validate and commit.** Run `python <session>\tools\check_014.py --section <NN> --legends` and `pwsh -NoProfile -File tools/validate-docs.ps1` (0 failures, 0 warnings), mark the task done, and commit with the task's message.

---

## Phase 1: Setup

- [X] T001 Confirm the setup and the baseline for `<session>\specs\` and `docs/<NN-folder>/diagrams/`:
  - the branch is `014-icon-coverage`, and `resvg_py` and Pillow import;
  - create `<session>\tools\mark_014.py` from `mark_013.py`, with the path `specs\014-icon-coverage\tasks.md`;
  - in `<session>\specs\10-roadmap-planning.json`, change the group label "Section 11 evaluation (placeholder)" to "Section 11 evaluation", matching the committed diagram;
  - then copy `<session>\specs\` to `<session>\specs-pre-014\` as the structure baseline, so the baseline matches the committed diagrams;
  - regenerate all 97 product-specific diagrams from their specs (see "Spec lookup") into a temporary folder, and confirm all 97 are byte-identical to the committed files (research R1). Stop and report if any differs.
- [X] T002 [P] Fetch the icon sources into the ignored `docs/assets/icons/` and record their facts in `<session>\sources-014.txt` (research R4–R9):
  - **Fluent**: in a temporary folder, `npm pack @fluentui/svg-icons@1.1.347 --registry https://packagefeedproxy.microsoft.io/npm/`; extract `package/icons/` to `docs/assets/icons/fluent/`; expect about 21,850 SVGs named `{name}_{size}_{style}.svg`.
  - **Microsoft Learn**: `https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg` and `logo_exchange.svg` to `docs/assets/icons/logos/microsoft-learn/` (already downloaded during planning; re-check sizes: 2,958 and 1,282 bytes).
  - **OpenAI**: `OAI_OpenAI-Blossom_Black.svg` from `https://cdn.openai.com/brand/openai-logos.zip` to `docs/assets/icons/logos/openai/`.
  - **SpaceXAI**: no logo. The brand page now redirects to spacexsi.com, whose download provides only SpaceX marks, so "SpaceXAI" uses the "AI model provider" glyph (implementation decision 2026-12-01; research R9).

  Record each file's byte size, dimensions or viewBox, the download date, the package or zip date, and the brand page's owner name. Confirm `git check-ignore -v` for each folder, and that `git status --porcelain docs/assets` is empty. Don't extract the Anthropic or GitHub logos.
- [X] T003 Extend `<session>\tools\gen_reference.py` per [diagram-icons.md](./contracts/diagram-icons.md) (depends on T002):
  - `find_icon` supports `fluent:<file stem>` (exact file in `docs/assets/icons/fluent/`) and `logo:<folder>/<file stem>` (exact file under `docs/assets/icons/logos/`);
  - `icon` may be a list of up to three references (refuse more);
  - **multi-icon nodes** render 48 px icons with 8 px gaps, centered on `x`, in a transparent container cell that carries the caption, and edges attach to the container;
  - **chips**: a node with `inner` and `icon` renders as a chip: `box_w` × 48, `rx=6`, fill `#ffffff`, stroke `#605e5c` 1.5 px solid; 32 px icons with 6 px gaps from 8 px; the name at 11 px italic `#323130`, 8 px after the last icon; widened about its center only if the name doesn't fit;
  - an optional `row` field is stored for the check, not drawn;
  - `--exceptions <file>`: refuse a node without an icon whose name isn't listed;
  - keep the Copilot Studio refusal;
  - logo files without a viewBox (the Copilot logo) are embedded unchanged and scale in the `<image>` element, as verified on 2026-11-30.

  Re-run the T001 regeneration: all 97 must still be byte-identical, because specs without new fields render as before. Then generate `<session>\specs\test-spec.json` variants with a 3-icon node, a chip with 2 icons, a Fluent icon, and a logo icon, and render and view them.
- [X] T004 [P] Extend `<session>\tools\compose_011.py` so illustration specs accept `fluent:` and `logo:` icon references with the same rules as T003 (exact files, unmodified, Copilot Studio refused). Re-compose `<session>\specs\ill-platform-hero.json` to a temporary file, and confirm it matches the committed `docs/02-target-architecture/images/platform-hero.svg`.
- [X] T005 [P] Create `<session>\tools\check_014.py` implementing [quickstart.md](./quickstart.md) scenarios 1–5, with these options:

  | Option | Checks |
  |---|---|
  | `--placeholders` | Placeholder cells per diagram against `<session>\exceptions-014.json` |
  | `--consistency` | Names with different icon fingerprints; register rows whose variants differ; glyph identities (per [validator-icon-checks.md](./contracts/validator-icon-checks.md#glyph-identity)) used by two rows except family logos |
  | `--forbidden` | The bytes of `docs/assets/icons/powerplatform/CopilotStudio_scalable.svg` in any `.drawio.svg` or image |
  | `--structure` | Node ids, edges, markers, and captions against `<session>\specs-pre-014\` |
  | `--size` | Every diagram and illustration at most 400 KB (the icon sheet is exempt, implementation decision 2026-12-01) |
  | `--legends` | Icon-gap phrases in Markdown, outside the allowed matches (the icon register's exceptions section, the contributing guide's placeholder rule, and `docs/12-appendix/decision-log.md` (historical decision records and DR-141's context, which are never rewritten)), and each changed diagram's Legend linking the register and naming exactly the source ids of the icons it embeds |
  | `--section NN` | Limits a run to one section |

  It reads the embedded draw.io XML as [validator-icon-checks.md](./contracts/validator-icon-checks.md#reading-the-inputs) describes.
- [X] T006 Commit `specs/014-icon-coverage/tasks.md` with `docs(spec): add icon coverage tasks` (the spec, plan, research, data model, contracts, and quickstart are already committed).

---

## Phase 2: Foundational (Blocking Prerequisites)

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T007 Build the named rows of `<session>\register-014.json` from `<session>\inventory-014.csv` (depends on T002):
  - **Microsoft products and features**:
    - Microsoft 365 Copilot (Copilot logo, kind "logo exception");
    - Copilot Chat, Copilot Cowork, Work IQ, and Microsoft Copilot (Copilot logo, kind "family logo");
    - Exchange only if a node names the product (its Learn logo);
    - products with official icons: Microsoft Entra ID and its features, Microsoft Intune, Microsoft Agent 365, Microsoft Sentinel, Microsoft Defender for Cloud, Azure services, Microsoft Foundry, and Power Automate, keeping today's icon references where they show the right product;
    - products without a usable icon or logo, one distinct glyph each: Microsoft Purview, Microsoft Defender XDR, Microsoft Graph, Microsoft Teams, Outlook, SharePoint, OneDrive, Microsoft Edge, Viva Engage, Viva Insights, and the Microsoft 365 admin center;
    - features named on their own, one glyph each: for example Purview Audit, DLP, sensitivity labels, eDiscovery, Insider Risk Management, DSPM for AI, retention, Communication Compliance, Message center, the Copilot usage report, the Copilot Dashboard, the Consumption Dashboard, Researcher, Analyst, Adoption Score, and Cost Management.
  - **Third-party**: OpenAI (`logo:openai/OAI_OpenAI-Blossom_Black`), kind "third-party logo". Anthropic and SpaceXAI map to the "AI model provider" concept type.
  - **The five strategic objectives**, with the glyphs D-01-01 uses unless the uniqueness rule needs another.

  Each row has its number, name, kind, icon reference, source id, and all variants found in the inventory. A node's name is "the inside name if present, else the caption, with line breaks and repeated spaces collapsed; compared case-insensitively". Allowed kinds:
  - official icon set;
  - logo exception;
  - family logo;
  - Microsoft 365 glyph;
  - Fluent UI System Icons glyph;
  - third-party logo.
- [X] T008 Complete the register map `<session>\register-014.json` and the spec rewriter `<session>\tools\apply_register_014.py` (depends on T007):
  1. Add the concept-type rows of [data-model.md](./data-model.md#concept-type-initial-list-refined-while-building-the-register), one glyph each, with up to six example names, splitting a type where one glyph would merge two things a diagram shows side by side.
  2. Assign every one of the 847 names to a named row or a concept type, including Anthropic ("AI model provider") and "GitHub repository" ("source repository").
  3. Record multi-name splits per FR-005 (one icon per distinct product, vendor, or feature, up to three; a shared logo once; whatever the label's subject, names after a colon or in brackets add icons only when they are named products or vendors).
  4. Add `row` hints for the 29 caption-less icon nodes.
  5. Write `<session>\exceptions-014.json`, expected empty.
  6. Create `<session>\tools\apply_register_014.py`, which rewrites a section's specs from the map (the `icon` field, string or list) without touching any other field.
  7. Verify, and stop if any fails:
     - every name maps;
     - "no two rows use the same glyph identity, unless every row sharing it except at most one has the kind family logo", with identities normalized as [validator-icon-checks.md](./contracts/validator-icon-checks.md#glyph-identity) defines, so the same glyph in another size, style, or color counts as the same icon;
     - every icon file exists;
     - no Copilot Studio file is used.
  8. Render a draft icon sheet to `<session>\render\` and view it for duplicates and wrong icons.
- [X] T009 Amend the constitution in `.specify/memory/constitution.md` and add the records and sources in `docs/12-appendix/` in one task, so logos and Fluent glyphs are allowed and every new source is cited before any diagram uses them. Use [records-and-guidance.md](./contracts/records-and-guidance.md) (depends on T007, which decides whether the Exchange row and S-560 exist):
  - `.specify/memory/constitution.md`: the Principle II text, the reworded product-specific tier line ("… where one exists, and otherwise the logo or glyph the icon register assigns"), the Workflow & Quality Gates wording, the version line `1.4.0 | Last Amended: 2026-11-30`, and the Sync Impact Report replacing the 1.3.0 report;
  - `docs/12-appendix/source-register.md`: append S-559 onward after S-558, using the facts recorded in T002. If no Exchange row exists, drop S-560 and renumber the rest without gaps, here and in DR-142;
  - `docs/12-appendix/decision-log.md`:
    - append DR-141 and DR-142 with all eight required fields (DR-142 also has **Owner** "repository maintainer" and **Expires** "2027-11-30, …");
    - add "- **Amended by**: DR-141 (2026-11-30)" after DR-005's Sources line;
    - add "- **Amended by**: DR-142 (2026-11-30)" after DR-140's Sources line;
  - run `pwsh -NoProfile -File tools/validate-docs.ps1`: 0 failures, 0 warnings (DR ids sequential, every new source cited by DR-141 or DR-142).
- [X] T010 Create the icon register page `docs/12-appendix/icon-register.md` and its icon sheet `docs/12-appendix/images/icon-sheet.drawio.svg`, and link them from `docs/README.md` (depends on T008, T009):
  - generate `docs/12-appendix/images/icon-sheet.drawio.svg` from the map: an editable draw.io grid of every row's number, its icon at 32 px, and its name, under the title "Icon register: one icon per product, feature, or concept"; no diagram id; exempt from the 400 KB limit (implementation decision 2026-12-01: about 890 KB, because each icon is embedded twice);
  - write `docs/12-appendix/icon-register.md` in the order and with the tables of [icon-register-page.md](./contracts/icon-register-page.md):
    - title, purpose, the five-step rule, the icon sheet image with alt text, and the sheet's **Legend** and **Caption** from the contract ("Supports the decision that every product, feature, and concept shows one icon, and every icon means one thing (DR-141).");
    - `## Register`, with the columns No., Product, feature, or concept type, Label variants, Icon file, Source, Kind. "No." is a "sequential integer from 1, matching the icon sheet". For concept types, label variants are "up to six example names, prefixed 'e.g.'";
    - `## Exceptions`: "No placeholders remain on 2026-11-30." plus the empty table, unless T008 found exceptions;
    - `## Trademarks`, with the owner names recorded in T002;
    - `## Sources`;
  - `docs/README.md`: add "icon register" to the appendix row's description and `[icon register](./12-appendix/icon-register.md)` to the "Appendix pages:" line;
  - run the validator (0 failures, 0 warnings).

**Checkpoint**: The constitution allows the relaxed rule, the records and sources exist, and the register page and icon sheet are live. Commit `docs(constitution): amend Principle II for icon libraries and logos (1.4.0)`, then `docs(appendix): record icon rule, logo exceptions, and sources`, then `docs(appendix): add icon register and icon sheet`.

---

## Phase 3: User Story 1 - Recognize every product at a glance (Priority: P1) 🎯 MVP

**Goal**: Every placeholder in the product-specific diagrams becomes an icon (icon node or chip), and each diagram's Legend says exactly which icons it shows.

**Independent Test**: Open the product-specific diagrams of one section that had placeholders. Every service, feature, and concept shows an icon next to its unchanged caption; no placeholder remains except a listed exception; every icon and caption stays legible at slide size and in grayscale (US1 scenarios 1–3; quickstart scenarios 1, 4, 5).

Each section task also aligns that section's existing icon nodes to the register, because the register map assigns every node at once (FR-004, FR-005). This avoids a second regeneration and Legend pass; US2 then verifies and enforces consistency across sections. Every section task depends on T003, T005, T008, and T010, and follows the [Section procedure](#section-procedure-used-by-t011t021).

- [X] T011 [P] [US1] Apply the icon register to section 01 in `docs/01-vision-and-scope/`, per the Section procedure:
  - 1 diagram (D-01-02 `vision-on-a-page`): 0 empty placeholders, 3 with an inside name (chips), 17 icon nodes, some of them caption-less objective and gate badges that use their `row` hints;
  - 1 page; 1 icon-gap line;
  - commit `docs(vision): replace placeholders with register icons`.
- [X] T012 [P] [US1] Apply the icon register to section 02 in `docs/02-target-architecture/`, per the Section procedure:
  - 9 diagrams: 44 empty placeholders, 16 with an inside name (chips), 141 icon nodes;
  - 8 pages; 10 icon-gap lines;
  - D-02-17 `enterprise-architecture` is embedded in the root README, so also check its render there;
  - layout adjustments (implementation decision 2026-12-01, recorded in FR-005): D-02-02 widened from 1,640 to 1,700 px with its tenant column 60 px wider; D-02-17's Microsoft 365 Copilot experience box 30 px wider and its Copilot Cowork experience box 30 px narrower; chips widened about their center where the name doesn't fit beside the icon;
  - commit `docs(architecture): replace placeholders with register icons`.
- [X] T013 [P] [US1] Apply the icon register to section 03 in `docs/03-licensing-and-cost/`, per the Section procedure:
  - 8 diagrams: 2 empty placeholders, 65 icon nodes;
  - 8 pages; 5 icon-gap lines;
  - commit `docs(licensing): replace placeholders with register icons`.
- [X] T014 [P] [US1] Apply the icon register to section 04 in `docs/04-governance-operating-model/`, per the Section procedure:
  - 9 diagrams: 7 empty placeholders, 75 icon nodes;
  - 9 pages; 10 icon-gap lines;
  - commit `docs(governance): replace placeholders with register icons`.
- [X] T015 [P] [US1] Apply the icon register to section 05 in `docs/05-security-compliance-responsible-ai/`, per the Section procedure:
  - 10 diagrams: 30 empty placeholders, 71 icon nodes;
  - 10 pages; 10 icon-gap lines;
  - commit `docs(security): replace placeholders with register icons`.
- [X] T016 [P] [US1] Apply the icon register to section 06 in `docs/06-extensibility/`, per the Section procedure:
  - 9 diagrams: 28 empty placeholders, 67 icon nodes;
  - 9 pages; 9 icon-gap lines;
  - commit `docs(extensibility): replace placeholders with register icons`.
- [X] T017 [P] [US1] Apply the icon register to section 07 in `docs/07-adoption-change/`, per the Section procedure:
  - 9 diagrams: 43 empty placeholders, 58 icon nodes;
  - 9 pages; 9 icon-gap lines;
  - commit `docs(adoption): replace placeholders with register icons`.
- [X] T018 [P] [US1] Apply the icon register to section 08 in `docs/08-integration-workflows/`, per the Section procedure:
  - 14 diagrams: 39 empty placeholders, 116 icon nodes;
  - 11 pages; 14 icon-gap lines;
  - "AI model providers: Anthropic, OpenAI (subprocessors); SpaceXAI (opt-in)"-style labels show the AI-model-provider glyph once (for Anthropic and SpaceXAI) and the OpenAI logo, with the owner clause in the Legend (implementation note 2026-12-01: the only such label is in D-05-18, section 05, handled in T015);
  - commit `docs(integration): replace placeholders with register icons`.
- [X] T019 [P] [US1] Apply the icon register to section 09 in `docs/09-measurement-kpis/`, per the Section procedure:
  - 9 diagrams: 44 empty placeholders, 82 icon nodes;
  - 9 pages; 9 icon-gap lines;
  - commit `docs(measurement): replace placeholders with register icons`.
- [X] T020 [P] [US1] Apply the icon register to section 10 in `docs/10-roadmap-maturity/`, per the Section procedure:
  - 9 diagrams: 28 empty placeholders, 82 icon nodes;
  - 9 pages; 9 icon-gap lines;
  - includes `roadmap-planning`, whose spec label was synced in T001;
  - commit `docs(roadmap): replace placeholders with register icons`.
- [X] T021 [P] [US1] Apply the icon register to section 11 in `docs/11-continuous-evaluation/`, per the Section procedure:
  - 10 diagrams: 24 empty placeholders, 103 icon nodes;
  - 10 pages; 10 icon-gap lines;
  - commit `docs(evaluation): replace placeholders with register icons`.
- [X] T022 [US1] Add the validator's icon block, part 1, to `tools/validate-docs.ps1` per [validator-icon-checks.md](./contracts/validator-icon-checks.md) (depends on T011–T021):
  - add `12-appendix/icon-register.md` to the light appendix checks;
  - collect `$productSvgs` in the section-page loop;
  - add the block `# ---------- Icons (specs/014-icon-coverage) ----------` after "Exception template". It reads the register's `Register` and `Exceptions` tables with `Get-TableRows`, parses each product-specific diagram's embedded draw.io XML into node records, and implements:
    - **I-REG**: missing page or table; a row with fewer than 6 cells or an empty cell; a non-sequential number; an unknown source id; a kind outside "official icon set, logo exception, family logo, Microsoft 365 glyph, Fluent UI System Icons glyph, third-party logo"; an empty exception reason;
    - **I-PH**: a placeholder name not on the exception list;
  - add "the icon register and icon checks (specs/014-icon-coverage)" to the synopsis;
  - run the validator (0 failures, 0 warnings), then negative tests N1, N5, and N6, each restored with `git checkout -- <file>`, and record the outputs in `<session>\neg-tests-014.txt`;
  - commit `feat(validator): add icon register and placeholder checks`.

**Checkpoint**: No placeholder remains, every Legend is accurate, and the validator keeps placeholders from returning. US1 is complete and demonstrable.

---

## Phase 4: User Story 2 - See the same icon for the same thing everywhere (Priority: P1)

**Goal**: The same product, feature, or concept shows the same icon in every diagram, and an icon means one thing; the validator enforces both.

**Independent Test**: Pick five products or features that appear in several sections (for example Microsoft 365 Copilot, Copilot Cowork, Microsoft Purview, Microsoft Entra ID, Microsoft Agent 365); each shows the same icon everywhere. `check_014.py --consistency` reports 0 names with more than one icon (28 on 2026-11-30) (US2 scenarios 1–2; quickstart scenario 2).

- [X] T023 [US2] Add the validator's icon block, part 2, to `tools/validate-docs.ps1` (depends on T022):
  - **I-CON**: one name, or one multi-icon node's or chip's set of names, with different fingerprint tuples across diagrams;
  - **I-VAR**: the listed variants of one register row showing different icons;
  - **I-UNI**: one glyph identity (the icon file name normalized per the contract's "Glyph identity" rule) in two or more rows when more than one of them isn't a "family logo" row.

  Use the message patterns in the contract. Run the validator (0 failures, 0 warnings), then negative tests N2, N3, and N4, each restored; append the outputs to `<session>\neg-tests-014.txt`. Commit `feat(validator): add icon consistency and uniqueness checks`.
- [X] T024 [US2] Audit consistency across sections and the register variants in `docs/12-appendix/icon-register.md` (depends on T023):
  - run `check_014.py --consistency` (expect 0 findings);
  - open the diagrams of the five products in the Independent Test and confirm the same icon;
  - confirm every row's variant list in `docs/12-appendix/icon-register.md` matches the names now in the diagrams, with no stale or missing variants. If the map changed during US1, regenerate the register page and icon sheet from the map, and re-run the validator.

  Record the result in `<session>\consistency-014.txt`. Commit `docs(appendix): sync icon register variants` only if the page changed.

**Checkpoint**: Icons are consistent across sections and unique per meaning, enforced by the validator.

---

## Phase 5: User Story 3 - Trust that every icon is legitimate (Priority: P2)

**Goal**: Every icon traces to an allowed source, logos are recorded and attributed, and later contributors follow the same rule.

**Independent Test**: Pick ten new icons; each traces to an allowed source in the icon register, and each logo has a DR-142 row (DR-140 for the banner) with source, owner, and expiry. Legends name exactly the sources shown (US3 scenarios 1–3; quickstart scenarios 3, 5, 8).

- [X] T025 [P] [US3] Replace the Icons bullet in `docs/contributing.md` with the text of [records-and-guidance.md](./contracts/records-and-guidance.md#contributing-guide-icons-convention). It covers the five-step rule, the libraries' order, uniqueness, adding a register row before using a new icon, decision records for logos, placeholders only for exception-list names (validator-enforced), and icon files never committed. Keep the "Landing page" bullet unchanged (FR-011).
- [X] T026 [P] [US3] In `docs/12-appendix/revalidation-checklist.md`, replace the Target architecture item "Official icons for products that have none in the published sets: …" with the item in [records-and-guidance.md](./contracts/records-and-guidance.md#revalidation-checklist). It lists the products still shown by the Copilot logo or by glyphs, the DR-140 and DR-142 expiries, the vendor-guideline and SpaceXAI brand re-checks, Anthropic and GitHub, and the Fluent color style (FR-009).
- [X] T027 [US3] Update stale icon-gap statements in the `docs/12-appendix/source-register.md` notes (depends on T009):
  - S-002 ("Diagrams use a generic glyph with a text label and note this in the legend"): say products without an official icon are shown per the icon register;
  - S-004 ("diagrams use a labeled neutral shape and record the gap in the legend"): say Microsoft Purview is shown with its register glyph.

  Leave decision records unchanged except the "Amended by" lines added in T009.
- [X] T028 [US3] Review legitimacy and record it in `<session>\legitimacy-014.txt` (depends on T024–T027):
  - trace ten randomly chosen new icons to their register rows and sources;
  - match every logo shown to a DR-142 row (or DR-140);
  - confirm the trademark section's owner names against the vendors' brand pages;
  - `check_014.py --forbidden` reports 0 Copilot Studio icons;
  - `check_014.py --legends` reports every changed Legend linking the register and naming exactly the source ids embedded.

  Fix any finding in its section's pages. Commit `docs(appendix): update icon guidance and revalidation item` for T025–T027 and any fixes.

**Checkpoint**: Every icon is traceable, logos are recorded and attributed, and the guidance tells contributors how to keep it that way.

---

## Phase 6: User Story 4 - Illustrations match the diagrams (Priority: P3)

**Goal**: Illustrations that show products use the register's icons; the section 01 hero and journey stay icon-free.

**Independent Test**:
- The section 02 platform hero and trust boundaries show register icons in place of their labeled shapes, keep their backgrounds and the "Illustrative" pill, and stay legible in grayscale.
- The section 01 hero and journey show no product icons or names (US4 scenarios 1–2; quickstart scenario 7).

- [X] T029 [P] [US4] Recompose `docs/02-target-architecture/images/platform-hero.svg` with `compose_011.py` from `<session>\specs\ill-platform-hero.json` (depends on T004, T010, and T012, which edits the same page `docs/02-target-architecture/index.md`):
  - replace the labeled shapes "Microsoft 365 Copilot" and "Copilot Cowork" with `logo:microsoft-learn/logo_copilot` and their labels;
  - keep the background, the other icons, and the "Illustrative" pill;
  - at most 400 KB; render in color and grayscale and view;
  - update the page's alt text or Legend only if it mentions labeled shapes.
- [X] T030 [P] [US4] Recompose `docs/02-target-architecture/images/trust-boundaries.svg` from `<session>\specs\ill-trust-boundaries.json` the same way, replacing the labeled shapes "Microsoft Purview", "Microsoft Defender XDR", and "External systems" with their register glyphs (depends on T004, T010, and T012, which edits the same page `docs/02-target-architecture/data-identity-security-flows.md`).
- [X] T031 [US4] Check the other illustrations in `docs/01-vision-and-scope/images/` and `docs/02-target-architecture/images/` against the register (depends on T011, T012, T029, and T030, because T011 also edits `docs/01-vision-and-scope/index.md`):
  - `docs/02-target-architecture/images/integrations-map.svg`, `docs/02-target-architecture/images/maturity-journey.svg`, and `docs/01-vision-and-scope/images/outcomes-for-people.svg`: if any icon they show differs from its register row's icon, recompose on the same background (FR-008);
  - `docs/01-vision-and-scope/images/vision-hero.svg` and `docs/01-vision-and-scope/images/journey-to-the-north-star.svg` show no product icons or names;
  - `docs/images/north-star-banner.svg` is unchanged.

  Run the validator. Commit `docs(architecture): use register icons in illustrations`.

**Checkpoint**: Illustrations and diagrams share one visual language.

---

## Phase 7: Polish & Validation

- [X] T032 Run quickstart scenario 5 across `docs/`. Search for "neutral shape", "labeled shape", "no official icon", "icon gap", and "generic glyph", plus each diagram's SVG `<desc>`. Fix any remaining statement that claims a missing icon where one is now shown. Allowed matches: the icon register's exceptions section, the contributing guide's placeholder rule, and `docs/12-appendix/decision-log.md` (historical decision records and DR-141's context, which are never rewritten) (SC-004).
- [X] T033 Run the full validation of `docs/` with `tools/validate-docs.ps1` and the session checks:
  - quickstart scenarios 1–8;
  - `pwsh -NoProfile -File tools/validate-docs.ps1` (0 failures, 0 warnings);
  - `check_014.py` with all options;
  - every diagram and each illustration at most 400 KB (the icon sheet is exempt);
  - `git status --porcelain docs/assets` empty, and no icon file tracked;
  - `git diff --name-only main...HEAD` lists only files inside FR-013's allowed paths or `specs/014-icon-coverage/`, and none of `docs/12-appendix/glossary.md`, `docs/12-appendix/diagram-index.md`, `docs/12-appendix/traceability.md`, `README.md`, or `docs/images/north-star-banner.svg`.

  Record the results in `<session>\final-checks-014.txt`.
- [X] T034 Run the reader test (SC-005, quickstart scenario 9): in two parts. (1) Show a stakeholder ten randomly chosen updated items (kind official icon set, logo exception, family logo, or third-party logo), from different sections, each as a cropped render with the caption hidden; at least 9 must be named. (2) Name ten randomly chosen items (kind Microsoft 365 glyph or Fluent UI System Icons glyph) and show their diagrams with captions visible; the stakeholder must locate at least 9 within one minute. Record the result in `<session>\reader-test-014.txt`. Result 2026-12-01: part 1 scored 7 of 10 (not met; the misses are official icons that step 1 requires) and part 2 scored 10 of 10 (met); recorded as an open item in the pull request (user decision A).
- [X] T035 Push `014-icon-coverage` and open the pull request, with its body in `<session>\pr-014-body.md`, titled `docs(diagrams): replace placeholders with icons and add icon register`. The body carries:
  - the summary and counts (308 placeholders, 28 inconsistent names before; 0 after);
  - the compliance check against the five principles;
  - the constitution amendment's rationale, migration impact, and Sync Impact Report, needing a maintainer's approval before merge;
  - the logo exceptions (DR-142) with the rejected logos and why;
  - the validator checks and negative-test results;
  - the reader test;
  - a sample of before-and-after renders.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: none. T003 needs T002; T004 and T005 can run in parallel with T003.
- **Foundational (Phase 2)**: depends on Setup. It blocks all stories:
  - the register map (T007, T008) decides every icon;
  - the constitution, records, and sources (T009) allow logos and Fluent glyphs before use;
  - the register page (T010) is the Legends' link target and the validator's input.
- **User stories (Phases 3–6)**: depend on Foundational.
  - US1's section tasks T011–T021 touch different files and can run in parallel; T022 needs all of them.
  - US2 needs US1, because the consistency checks pass only once every section uses the register.
  - US3's T025 and T026 can start after Foundational; T027 and T028 come after US2.
  - US4 needs Foundational, T004, and the section 01 and 02 tasks (T011, T012), which edit the same pages; it still runs in parallel with sections 03–11.
- **Polish (Phase 7)**: depends on all previous phases.

### User Story Dependencies

- **US1 (P1)**: independent after Foundational; T022 needs T011–T021.
- **US2 (P1)**: needs US1 (T022) for the validator scaffold and the regenerated diagrams.
- **US3 (P2)**: T025 and T026 are independent; T027 needs T009; T028 needs T024–T027.
- **US4 (P3)**: after Foundational, T004, and T012 (T029, T030); T031 also needs T011, T029, and T030.

## Parallel Example: After Phase 2

```text
Task: "Apply the icon register to section 02"            (T012)
Task: "Apply the icon register to section 05"            (T015)
Task: "Apply the icon register to section 08"            (T018)
Task: "Replace the Icons bullet in docs/contributing.md" (T025)
Task: "Apply the icon register to section 09"            (T019)
```

The validator tasks T022 and T023 run one at a time in `tools/validate-docs.ps1`, and the appendix tasks one at a time in `docs/12-appendix/`.

## Implementation Strategy

### MVP (User Story 1)

1. Phases 1 and 2.
2. Phase 3: all 11 sections regenerated with register icons, Legends updated, and the placeholder check in the validator.
3. Run the US1 test. Existing icons are already aligned, because each section task applies the whole register.

### Incremental Delivery

1. US1: no placeholders, accurate Legends.
2. US2: cross-section consistency enforced by the validator.
3. US3: guidance, revalidation, and the legitimacy review.
4. US4: illustrations.
5. Polish, then the PR.

### Notes

- Never commit icon files, raw downloads, session tools, specs, customer data, tenant identifiers, or secrets.
- Mark tasks done with `mark_014.py <Txxx>` as they complete, and commit at each checkpoint, or per section in US1, with the message given (`type(scope): description`).


---

## Phase 8: Convergence

- [X] T036 Apply FR-005's bracket and colon rule (analysis decision U2: named products there add their icon) to the labels that name a product but don't show its icon, in label order: "Microsoft Sentinel playbook (Azure Logic Apps)" and "Cost management (admin center)" (D-08-20; the latter to match "Agents > Tools (Microsoft 365 admin center)"), "Message center (Graph API)" (D-11-04), "Pay-as-you-go billing policy (Copilot Chat)" (D-03-02), "Spending policies and model templates (Cowork)" (D-11-08), "Named pilot groups: Microsoft 365 Copilot, agents, Copilot Cowork" (D-10-14), and "All employees (Copilot Chat)" (D-07-08); decide, and record in the spec's FR-005, whether the attribute-like brackets of "Copilot usage report (Graph summary and trend)", "Restricted part (Highly Confidential, Entra group)", "Spending policy (Cowork access)", "Retention (Microsoft Copilot experiences)", and "Compliance Manager (Copilot only; not Cowork)" add icons; then update the OVERRIDES in `<session>\tools\build_register_014.py`, rebuild the register, run `apply_register_014.py`, regenerate the affected sections, run `overlap_014.py` and `check_014.py --placeholders --consistency --structure --size --legends`, regenerate the register page and icon sheet, update the affected Legends, and run the validator per FR-005 (partial)
- [X] T037 Render all 97 product-specific diagrams at native size in color and grayscale with `render_011.py` (after T036, and after T041 if it reworks a layout), review each for overlaps, readable captions, arrows meeting their nodes, and icons recognizable in grayscale, including D-02-02 at its new width; fix problems only by small moves, record the review in `<session>\visual-review-014.txt`, and confirm that D-02-17 renders correctly in the root README on the pushed branch (so far only D-01-02 was viewed in color and grayscale, D-02-02, D-02-12, and D-02-17 in color, and crops of 64 multi-icon nodes and chips) per US1/AC3, SC-006 (partial)
- [X] T038 Add the icon sources each product-specific diagram's Legend now cites (S-558, S-559, S-560, S-561) to that diagram block's **Sources** line, and remove icon-set sources the diagram no longer shows (S-003 from D-03-06, D-10-06, and D-11-18; S-005 from D-04-02, D-04-14, D-04-18, and D-08-08), keeping each page's References in step; on `main` all 97 blocks listed their Legend's icon sources, now 94 don't; run the validator per FR-006 (partial)
- [X] T039 Add "- **Amended by**: DR-141 (2026-11-30)" after the Sources line of DR-034 (Azure Cost Management icon as a visual cue for the admin center dashboard), DR-044 ("the generic glyph or labeled neutral shape rule still applies"), and DR-137 ("labeled neutral shapes where none exist"), and "- **Amended by**: DR-142 (2026-11-30)" after DR-136's (official icons only on illustrations, which now carry the Copilot logo), without editing their decision text, as was done for DR-005 and DR-140; run the validator per plan: records (R15, fifth analysis pass) (partial)
- [X] T040 State in DR-142 that the logos imply no endorsement by, or affiliation with, their owners, so the record lists all of FR-009's mitigations (recorded exceptions, trademark footnote, no implied endorsement, quarterly re-check); run the validator per FR-009 (partial)
- [X] T041 Ask the maintainer whether to keep the layout adjustments FR-005 doesn't allow, then record them as an implementation decision in the spec's FR-005, quickstart scenario 4, and T012, or rework them: D-02-02 widened from 1,640 to 1,700 px (beyond the 1,200–1,640 px slide width) with its tenant column 60 px wider; D-02-17's Microsoft 365 Copilot experience box 30 px wider and its Copilot Cowork experience box 30 px narrower; and 16 of 19 chips widened beyond their box for a single icon because the name doesn't fit beside it (FR-005 allows widening only where several icons need room) per FR-005 (contradicts)
- [X] T042 Restore the structural Legend explanations that the icon rewrite dropped, without icon-gap wording: in D-02-02 and D-02-17, that chips show the product in italics where the caption names the building block; in D-10-08, that the evidence pack store (the organization's choice) is a labeled box; in D-09-14, that the drop zone is named in the landing area label; run `check_014.py --legends` and the validator per FR-006 (partial)

---

## Phase 9: Convergence

- [ ] T043 Reword the D-10-08 Legend in `docs/10-roadmap-maturity/gate-reviews.md` so it no longer implies a single dashed box: the diagram has two dashed boxes (Evidence pack store and the AI council's Records), but T042's clause reads "the dashed box is the evidence pack store (the organization's choice)"; restore the original wording "the evidence pack store (the organization's choice) is a labeled dashed box" (or name both dashed boxes), keep it free of icon words, and run `check_014.py --legends` and the validator per FR-006 (partial)
