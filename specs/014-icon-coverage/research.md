# Research: Icon Coverage

**Date**: 2026-11-30 | **Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

Inputs:
- the spec and its 25 clarification answers, including the planning correction on the placeholder layout;
- an inventory of all 97 diagram specs (session file `inventory-014.csv`, not committed);
- a web research pass on icon and logo sources (2026-11-30);
- local checks of the icon sets, the generators, the validator, and the Microsoft Learn logo files.

Every decision below resolves a "NEEDS CLARIFICATION" or a design choice in the [plan](./plan.md).

## R1. Source of truth: regenerate from the diagram specs

- **Decision**: Every product-specific diagram is regenerated from its session diagram spec with the session generator `gen_reference.py`, extended for this feature; no diagram is edited by hand.
  - Before regenerating, one stale spec label is synced: `10-roadmap-planning.json` says "Section 11 evaluation (placeholder)" where the committed diagram says "Section 11 evaluation".
- **Rationale**:
  - All 97 diagrams map to a spec, and all 97 come from `gen_reference.py`.
  - Regenerating each spec on 2026-11-30 reproduced 96 diagrams byte for byte; the 97th differed only in that one label.
  - The specs are therefore the true source, and regeneration keeps ids, numbered markers, captions, and edges unchanged (FR-005).
- **Alternatives considered**:
  - Editing the 97 SVG files in place: it would have to change the draw.io XML and the drawn SVG in step, which is error-prone.
  - Redrawing in draw.io: slow, and it loses the generators' consistent layout.

## R2. How a placeholder becomes an icon

**Decision** (spec FR-005, corrected during planning):

| Placeholder today | Count | After this feature |
|---|---|---|
| Empty dashed box, 48 px tall, caption beneath | 289 | Icon node: 48 px icons centered where the box was, caption unchanged beneath |
| Dashed box with an italic product name inside, caption beneath | 19 | Icon chip: the same box with a solid border, 32 px icons at the left, the name to their right, caption unchanged beneath |

Placement rules:
- **Several icons in one node**: up to three 48 px icons side by side with an 8 px gap, centered on the node's x; the node's arrows still attach to the outer icons' edges.
- **Several icons in one chip**: up to three 32 px icons with a 6 px gap, 8 px from the left edge. The box is widened, keeping its center, only if the name doesn't fit beside the icons.
- **Existing icon nodes** keep their 48 px icon size. Those naming several products get the same side-by-side layout.

- **Rationale**:
  - A placeholder box and an icon node have the same height (48 px) and the same caption offset (48 + 18 px), so an empty box can become an icon node without moving anything.
  - The 19 inside names are product names that the caption doesn't repeat, so the chip keeps them visible.
- **Alternatives considered**:
  - Chips everywhere: the decision before the planning correction. It would have produced bordered boxes holding only an icon for the 289 empty placeholders.
  - Icon nodes everywhere: drops the 19 inside names.

## R3. draw.io structure for multi-icon nodes and chips

- **Decision**: Keep today's single-icon node unchanged: one `mxCell` with `shape=image;…;image=data:image/svg+xml,<base64>` and the caption as its value. New structures:

| Node | Container cell | Child cells |
|---|---|---|
| Multi-icon node | Transparent (`fillColor=none;strokeColor=none;…;verticalLabelPosition=bottom`), carries the caption | One image cell per icon, with an empty value |
| Icon chip | Solid-bordered (`rounded=1;fillColor=#ffffff;strokeColor=#605e5c;verticalLabelPosition=bottom`, no `dashed`), carries the caption | One image cell per icon, plus one italic text cell (`fontStyle=2`) holding the inside name |

  The drawn SVG mirrors these cells, as it does today.
- **Rationale**:
  - The container keeps the caption and all its icons together when the diagram is edited in draw.io.
  - The validator can read each node's name and icons from the parent-child structure without parsing the drawn SVG (R13).
- **Alternatives considered**:
  - Putting the caption on the first image cell: the other icons lose their link to the caption.
  - A single HTML label with inline images: draw.io's export of HTML labels is less portable.

## R4. Icon sets on disk

- **Decision**: All icon files stay in the ignored `docs/assets/icons/` folder (git check-ignore confirmed for a new subfolder). Two new sets join the four existing ones:

| Prefix | Folder | Contents |
|---|---|---|
| `fluent:` | `docs/assets/icons/fluent/` | the `icons/` folder of the npm package `@fluentui/svg-icons` 1.1.347, fetched through the npm mirror `https://packagefeedproxy.microsoft.io/npm/` |
| `logo:` | `docs/assets/icons/logos/<owner>/` | `microsoft-learn/` for Microsoft Learn logos, plus one folder per vendor for files extracted from the vendor's own download |

  The generator's `find_icon` gains both prefixes. References name the file exactly, for example `fluent:people_team_48_regular` or `logo:openai/OAI_OpenAI-Blossom_Black`.
- **Rationale**:
  - Icon files are never committed (constitution, contributing guide, and the validator's git hygiene check).
  - Diagrams embed the bytes, so the folders are needed only to regenerate.
- **Alternatives considered**: Committing icon files beside the register. Rejected: it breaks the "never committed" rule, as decided in clarification.

## R5. Fluent UI System Icons: style and size

- **Facts**:
  - Repository: https://github.com/microsoft/fluentui-system-icons, MIT License, "Copyright (c) 2020 Microsoft Corporation".
  - The npm package `@fluentui/svg-icons` 1.1.347 (modified 2026-11-25) ships 21,850 SVGs named `{name}_{size}_{style}.svg`.
  - Sizes run from 10 to 48. Styles: regular (9,832 files), filled (9,955), light (224), and color (890).
  - The README marks the color style deprecated, and the default `#212121` fill is stripped, so glyphs render black.
- **Decision**:
  - Use the `color` style when it exists for the chosen glyph, otherwise `filled`.
  - Use the largest size available, 48 where it exists, scaled uniformly to 48 px in nodes and 32 px in chips.
  - Embed unmodified, and register the library as S-559 with its MIT notice on the icon register page.
- **Rationale**:
  - The color style matches the two-tone Microsoft 365 glyphs and the multicolor product icons around it.
  - Filled shapes read better than thin regular strokes at 48 px and in grayscale.
  - Embedding freezes the file, so the deprecation doesn't break diagrams; the revalidation checklist notes it.
- **Alternatives considered**:
  - Regular style only: thin and pale next to the existing icons.
  - Recoloring Fluent glyphs to Microsoft Blue: not allowed, icons stay unmodified.

## R6. Microsoft logos served by Microsoft Learn

- **Facts**: About 140 names were probed at `https://learn.microsoft.com/en-us/media/logos/logo_<name>.svg` (web research). The files that exist and matter here were downloaded and rendered locally:

| File | Size | Format | Design | Usable? |
|---|---|---|---|---|
| `logo_copilot.svg` (S-558) | 2,958 bytes | vector, 20 × 20, no viewBox | current Copilot logo | Yes |
| `logo_exchange.svg` | 1,282 bytes | vector, 64 × 64 | 2019-style Exchange logo | Yes |
| `logo_office.svg` | 7,831 bytes | wraps a PNG | retired Office logo | No |
| `logo_sharepoint.svg` | 228,152 bytes | wraps a PNG | 2019 design | No: about 300 KB embedded |
| `logo_edge.svg` | 6,385 bytes | PNG behind the malformed data URI `data:img/png` | – | No: renderers may refuse it; resvg drew nothing |

  No file exists for Teams, Outlook, OneDrive, Microsoft Purview, Defender XDR, Microsoft Graph, Viva, Agent 365, Work IQ, Copilot Chat, Copilot Cowork, Microsoft 365 Copilot, or the Microsoft 365 admin center.
- **Decision**:
  - Logos used: the Copilot logo (S-558) and the Exchange logo (new source), the latter only if the register has an Exchange row.
  - Office, SharePoint, and Edge files are not used:
    - SharePoint would break the 400 KB limit (FR-007);
    - Edge doesn't render reliably;
    - Office is a retired brand and the family of no product shown.
- **Rationale**: Only an official, renderable, current-enough vector logo meets FR-003 step 2 and FR-007.
- **Alternatives considered**:
  - Using the SharePoint raster logo: breaks the size limit wherever it appears with other icons.
  - Using the Office logo as a "Microsoft 365" family logo: misleading for Teams, Outlook, and OneDrive.

## R7. Named Microsoft products with no usable icon or logo

- **Decision**:
  - Products affected: Microsoft Purview, Microsoft Defender XDR, Microsoft Graph, Microsoft Teams, Outlook, SharePoint, OneDrive, Microsoft Edge, Viva Engage, Viva Insights, and the Microsoft 365 admin center.
  - Each gets its own register row with a distinctive, fitting glyph (kind "Microsoft 365 glyph" or "Fluent UI System Icons glyph"; FR-003 step 2, analysis decision 2026-11-30): Microsoft 365 glyphs (S-002) first, then Fluent (S-559).
  - Each stays on the revalidation checklist's list of products shown by glyph (FR-009).
  - Existing icon nodes that show Azure icons of other products are aligned too, for example "Microsoft Defender for Cloud" where the label means Defender XDR.
- **Rationale**:
  - FR-003 covers a product's own icon, its own logo, and its family logo. FR-009 expects products still "shown by logo or generic glyph".
  - A distinct glyph per product keeps the uniqueness rule (FR-004) and gives each product a recognizable mark.
- **Alternatives considered**:
  - The exception list: it would leave 70 or more placeholders, far above the 5% cap.
  - Another product's Azure icon, for example Defender for Cloud for Defender XDR: it shows the wrong product.

## R8. Scope of the family logo

- **Decision**: The family-logo rule (FR-003 step 2) applies to the Copilot family only.
  - Microsoft 365 Copilot shows the Copilot logo as its own logo (kind "logo exception").
  - Copilot Chat, Copilot Cowork, Work IQ, and "Microsoft Copilot" (the app) show it as kind "family logo".
  - Copilot features named on their own, such as the Copilot usage report, the Copilot Dashboard, Researcher, and Analyst, get feature glyphs (FR-003 step 3).
- **Rationale**:
  - These products carry the Copilot brand in their name, and Microsoft presents them under the Copilot logo.
  - No other family has a usable current logo (R6).
- **Alternatives considered**: Extending the family idea to "Microsoft 365" through the Office logo (rejected in R6).

## R9. Third-party logos

| Vendor | Facts (2026-11-30) | Decision |
|---|---|---|
| OpenAI | https://openai.com/brand/: use the logo when it relates directly to OpenAI services, exactly as provided, acknowledging OpenAI's ownership, without implying endorsement; the Blossom symbol is available as `OAI_OpenAI-Blossom_Black.svg` in https://cdn.openai.com/brand/openai-logos.zip | Use the Blossom Black symbol; attribution "OpenAI and the OpenAI logo are trademarks of OpenAI" |
| SpaceXAI | Microsoft Learn names "SpaceXAI models" (S-550). xAI joined SpaceX in February 2026 and was renamed SpaceXAI on 2026-07-06. Rechecked on 2026-12-01: https://x.ai/legal/brand-guidelines redirects to https://spacexsi.com/legal/brand-guidelines ("SpaceX Super Intelligence Brand Guidelines"), whose terms allow accurate references with logos "exactly as provided at the download link". That link (https://spacexsi.com/images/brand/spacex-logos-svg.zip) provides only `spacex-symbol-black.svg` and the SpaceX wordmark; the earlier SpaceXAI symbol (https://data.x.ai/logos/SpaceXAI_Grok_Assets.zip, June 2026) is no longer the provided logo | No logo (implementation decision 2026-12-01): "SpaceXAI" maps to the "AI model provider" concept type's glyph, like Anthropic. Pairing a SpaceX mark with the name "SpaceXAI" could mislead, and the old symbol breaks the "as provided" term. DR-142 records why, and the quarterly re-check switches to a logo once the name settles in Microsoft Learn |
| Anthropic | The trademark guidelines (effective 2024-08-01) allow use only "as specifically permitted by us and only in materials we approve beforehand"; symbol SVGs exist in the press kit | No logo (spec edge case: guidelines don't allow it). "Anthropic" maps to the "AI model provider" concept type's glyph |
| GitHub | https://brand.github.com/foundations/logo lists permitted uses, such as showing an integration, but its legal section requires prior written permission, and the standalone Invertocat is for GitHub-owned environments or where the brand is established | No logo. "GitHub repository" maps to the "source repository" concept type's glyph |

- **Rationale**: FR-003 step 4 and the spec's edge case allow a vendor logo only where the vendor's published guidelines allow it in third-party documentation; where they require prior approval, the item takes a glyph.
- **Alternatives considered**: Asking Anthropic and GitHub for permission. That is outside this feature; the revalidation checklist records it as an option.

## R10. Trademark guidance and attribution

- **Facts**: Microsoft's trademark page (https://www.microsoft.com/en-us/legal/intellectualproperty/trademarks) says logos and app or product icons "can never be used without an express license". It recommends the footnote "Microsoft, … are trademarks of the Microsoft group of companies."
- **Decision**:
  - The logo exceptions stay bounded as the constitution requires: official logos, unmodified, recorded with source, owner, and expiry, re-checked quarterly. DR-142 records this licensing risk and its mitigations.
  - The icon register page ends with a trademark section:
    - a Microsoft footnote naming Copilot and Exchange;
    - one attribution line per third-party logo;
    - a non-endorsement sentence.
  - Each Legend that shows a third-party logo names its owner in one short clause (FR-009).
- **Rationale**: This matches DR-140's treatment of the README banner and the vendors' attribution requests.
- **Alternatives considered**: No logos at all. Rejected in clarification: the relaxed rule chooses recognizable logos where they're allowed.

## R11. Register structure, label mapping, and concept types

- **Decision**:
  - **One map, kept in the session**: a session map (`register-014.json`) is the single working source for:
    - the register's rows: number, name, kind, icon reference, source id, and label variants or examples;
    - the assignment of every one of the 847 distinct node names to a row;
    - hints for the 29 unlabeled icon nodes.
  - **Generated from it**:
    - the register page's tables;
    - the icon sheet;
    - the rewritten diagram specs.
  - **Name**: a node's name is its inside name if present, otherwise its caption, with line breaks and repeated spaces collapsed. Matching is case-insensitive.
  - **Rows**:
    - named products, features, vendors, and the five strategic objectives get one row each, listing every variant;
    - generic concepts are grouped by type, one glyph each, with up to six example labels.
  - **Initial concept types**, from a keyword pass over the 847 names:
    - person or role;
    - group or committee;
    - document or record;
    - report or dashboard;
    - policy or setting;
    - process step or stage;
    - communication;
    - training;
    - license or cost;
    - data store;
    - agent;
    - extension or connector;
    - MCP server;
    - alert or incident;
    - request or ticket;
    - organization-built or vendor-hosted system;
    - AI model provider;
    - source repository;
    - cloud or tenant;
    - device.

    Types are split further where one glyph would hide a distinction the diagrams make, for example "approval" versus "request".
  - **Expected size**: roughly 100–150 rows (FR-004).
- **Rationale**:
  - One session map keeps the page, the sheet, and the diagrams consistent by construction.
  - The validator then checks the committed result independently.
- **Alternatives considered**: Editing the page and 97 specs by hand. Inconsistency would be likely.

## R12. Icon sheet

- **Decision**:
  - **File**: `docs/12-appendix/images/icon-sheet.drawio.svg`, generated from the register map.
  - **Layout**: a grid of rows, each with its number, its icon at 32 px, and its name; logos and third-party logos marked by kind.
  - **Format**: an editable `.drawio.svg`, so later contributors can add a row in draw.io without the session tools.
  - **Diagram id**: none, so it's not in the diagram index (FR-004, FR-013).
  - **Title, legend, and caption**: a title inside the sheet; a legend and a DR-141 decision caption on the page, as Principle II requires of diagrams (analysis decision 2026-11-30, second pass).
  - **Layout**: two columns about 840 px wide, so text stays legible at GitHub's page width without scaling.
  - **Size**: about 890 KB for 160 rows, because each icon is embedded twice: once in the SVG render layer and once in the editable draw.io XML. The planning estimate of about 300 KB counted one copy. The sheet is exempt from the 400 KB limit (implementation decision 2026-12-01). Measured alternatives: one plain `.svg`, about 381 KB but not editable; three editable sheets of at most 400 KB each.
- **Rationale**: It follows the convention that icons appear only embedded in an image, and it stays editable, like the diagrams.
- **Alternatives considered**: A plain `.svg`. It would be regenerable only with session tools.

## R13. Validator design

- **Decision**: A new "Icons (specs/014-icon-coverage)" block in `tools/validate-docs.ps1` reads two inputs:
  - the icon register page's tables, through the existing `Get-TableRows` helper;
  - the embedded draw.io XML (`content` attribute) of every product-specific diagram that the section pages define.

  Its checks (detailed in [validator-icon-checks.md](./contracts/validator-icon-checks.md)):

| Check | Fails when |
|---|---|
| I-REG | The register page or its tables are missing or malformed |
| I-PH | A placeholder cell (`dashed=1`, `fillColor=#ffffff`, `strokeColor=#605e5c`, `verticalLabelPosition=bottom`) has a name not on the exception list |
| I-CON | One name shows different icon fingerprints (SHA-256 of the embedded base64, as an ordered tuple for multi-icon nodes) across diagrams |
| I-VAR | The variants listed in one register row show different fingerprints |
| I-UNI | Two register rows share a glyph identity (the icon file name with size, style, and color variants normalized away) and the family-logo exemption doesn't apply |

  The register page is also added to the light appendix checks.
- **Rationale**:
  - The XML holds each node's caption, inside name, and icons in one structure (R3).
  - Fingerprinting the embedded bytes works without the ignored icon files in CI.
- **Alternatives considered**: Parsing the drawn SVG. The caption lines and images are separate elements whose grouping is implicit.

## R14. Legends, descriptions, and alt text

- **Decision**:
  - **Legends**: each changed diagram's Legend icon sentence is rewritten from the register in one pattern:
    - the icon sources shown, with source ids;
    - the logos under DR-142;
    - the third-party owners;
    - a link to the icon register (`docs/12-appendix/icon-register.md`);
    - remaining gaps only where an exception remains.
  - **Descriptions, alt text, and known limitations**: statements about labeled neutral shapes or missing icons are removed or corrected. 105 lines in 93 files match on 2026-11-30.
- **Rationale**: FR-006 and SC-004 require Legends to name exactly the sources shown, and no text may claim a gap that's now filled.
- **Alternatives considered**: A Legend that only links the register. The constitution requires a legend per diagram.

## R15. Records and guidance

- **Decision**:
  - **DR-141**: "Icon coverage: relaxed icon rule, icon register, and icon checks". It records the rule, the replacement design, the register, the uniqueness rule, and the validator checks.
  - **DR-142**: "Logo exceptions in diagrams". It holds one table (product or vendor, logo source id, owner), the shared expiry 2027-11-30, the trademark risk and mitigations, and the rejected logos (SharePoint, Edge, Office, Anthropic, GitHub).
  - **DR-005** gains "Amended by: DR-141 (2026-11-30)", because its rule "Where no official icon exists, use a labeled neutral shape and record the gap" no longer holds.
  - **DR-140** gains "Amended by: DR-142 (2026-11-30)", because its "No other page uses the logo" no longer holds.
  - **Sources**:
    - S-559 Fluent UI System Icons;
    - S-560 Exchange logo (Microsoft Learn), only if used;
    - S-561 OpenAI brand guidelines and logos;
    - S-562 SpaceX Super Intelligence (SpaceXSI) brand guidelines;
    - S-563 Anthropic trademark guidelines;
    - S-564 GitHub logo guidelines;
    - S-565 Microsoft trademark guidance.

    Ids are renumbered without gaps if S-560 isn't needed.
  - **Revalidation checklist**: the Target architecture icon item is rewritten to list what's still shown by logo or glyph, and to re-check:
    - DR-142's logos;
    - the deprecated Fluent color style;
    - SpaceXAI's brand and naming, and whether a logo can be shown;
    - Anthropic's and GitHub's permission position.
  - **Contributing guide**: the Icons convention describes the relaxed rule and links the register.
  - **Documentation home**: lists the icon register in the appendix row and the appendix pages line.
- **Rationale**: This follows the repository's conventions (sequential DR ids, "Amended by" lines, the source register's cited-or-icon rule) and FR-009 to FR-011.
- **Alternatives considered**:
  - One record for everything: it mixes a design decision with a time-bound exception that has its own expiry.
  - One record per logo: rejected in clarification.

## R16. Constitution 1.4.0

- **Decision**: A MINOR amendment of Principle II covering four things (FR-014):
  - **(a)** Microsoft's maintained icon libraries, the Microsoft 365 architecture glyphs and Fluent UI System Icons, count as official Microsoft icon sources.
  - **(b)** A product family's official logo may stand in for a named Microsoft product that has no icon or logo of its own.
  - **(c)** The product-specific tier uses official product icons for each named Microsoft service or component where one exists, and otherwise the logo or glyph the icon register assigns (analysis decision 2026-11-30).
  - **(d)** Named third-party products and vendors may show their official logo symbol where their published guidelines allow it, recorded, re-checked, and attributed.

  It also adds a Sync Impact Report, updates the review rule's wording on icons, and sets the version line to `1.4.0 | Last Amended: 2026-11-30`. The text is in [records-and-guidance.md](./contracts/records-and-guidance.md#constitution-140).
- **Rationale**: Without the amendment, family logos, Fluent glyphs, vendor logos, and glyphs for named products without an official icon would conflict with Principle II's wording.
- **Alternatives considered**: Treating them as covered by version 1.3.0. Rejected in clarification.

## R17. Illustrations

- **Decision**:
  - Recompose two section 02 illustrations with `compose_011.py`, extended for the new icon prefixes, on their existing backgrounds (all seven backgrounds are still in the session images folder):
    - **platform hero**: "Microsoft 365 Copilot" and "Copilot Cowork" become the Copilot logo with their labels;
    - **trust boundaries**: "Microsoft Purview", "Microsoft Defender XDR", and "External systems" become their register glyphs.
  - The other illustrations' official icons are checked against the register:
    - integrations map and maturity journey use Agent 365, Foundry, and API Management;
    - the section 01 outcomes illustration uses five Microsoft 365 glyphs for audiences.
  - Any illustration whose icon differs from the register is recomposed on its existing background (FR-008).
  - The section 01 hero and journey stay icon-free.
- **Rationale**: Illustrations follow the same register (FR-004). Their backgrounds stay, so only the icon layer changes.
- **Alternatives considered**: Regenerating backgrounds. Not needed, since the icons fit the existing composition slots.

## R18. Size and rendering

- **Decision**: Each regenerated diagram is checked against three things:
  - **size**: at most 400 KB, a hard limit in the session check. Today's largest is 261 KB; new icons add about 2–4 KB each.
  - **rendering**: color and grayscale PNG renders at native size (the diagrams' 1,200–1,640 px canvas, slide width) with `render_011.py`;
  - **visual review**: overlaps, legibility, and arrows meeting the outer icons of multi-icon nodes.
- **Rationale**: FR-007 and SC-006.
- **Alternatives considered**: A validator size check. Not required by the spec; the session check covers it.

## R19. Order of work

- **Decision**: Work proceeds in this order:
  1. tooling: icon sets, generator, composer;
  2. the register map, page, and icon sheet;
  3. diagram regeneration by section, with renders after each section;
  4. Legends, descriptions, and alt text;
  5. illustrations;
  6. records and guidance, including the constitution;
  7. validator checks and negative tests;
  8. full validation, the reader test (SC-005), and the claims review.

  Each phase is committed with a Conventional Commit message.
- **Rationale**: The register must exist before diagrams change. Section batches keep renders reviewable, and the validator lands last so it checks the finished state, with negative tests proving it fails on bad input.
- **Alternatives considered**: Validator first, used as a progress meter. It would fail for most of the work and hide real regressions.
