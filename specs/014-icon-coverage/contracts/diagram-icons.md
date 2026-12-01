# Contract: Diagram icons, Legends, and illustrations

**Files**: the 97 product-specific `.drawio.svg` diagrams, their section pages (Legends, descriptions, alt text, known limitations), and the section 02 illustrations | **Requirements**: FR-001 to FR-008, FR-010 | **Research**: R1 to R9, R14, R17, R18

## Diagram spec fields (session generator `gen_reference.py`)

| Field | Today | After this feature |
|---|---|---|
| `icon` | One reference, `<set>:<name>` with sets m365, entra, azure, powerplatform | One reference, or a list of up to three references; adds the sets `fluent:` and `logo:` |
| `inner` | Italic product name inside a dashed placeholder | The name inside an icon chip; a node with `inner` and `icon` renders as a chip |
| `box_w` | Placeholder width | The chip width; widened, keeping its center, only if the name doesn't fit beside the icons |
| `row` | – | New, optional: the register row number for an icon node without a caption or with an ambiguous one |

The generator refuses:
- the Copilot Studio icon (as today);
- an `icon` list longer than three;
- an unknown set or file;
- a placeholder whose name isn't on the exception list, passed as a `--exceptions` file. This is a guard, not a substitute for the validator.

## Rendering

**Icon node** (single icon): unchanged from today.
- A 48 × 48 image centered on `x` at `y`.
- The caption lines at `y + 66 + 15k`, centered on `x`.

**Icon node** (2–3 icons):
- 48 × 48 images with 8 px gaps, centered as a group on `x`.
- A transparent container cell carries the caption.
- Edges attach to the container's sides.

**Icon chip**:
- The box at the placeholder's position, `box_w` × 48, `rx=6`, fill `#ffffff`, stroke `#605e5c` 1.5 px solid.
- 32 × 32 icons with 6 px gaps, starting 8 px from the left edge, vertically centered.
- The inside name at 11 px italic `#323130`, left-aligned 8 px after the last icon, vertically centered, wrapped to the box.
- The caption beneath, as for icon nodes.

**General rules**:
- **Icons**: embedded as base64 SVG, unmodified, and scaled uniformly. A logo without a viewBox (the Copilot logo) is given its intrinsic viewBox only in the `<image>` element's container, never by editing the file's bytes.
- **Order**: icons in multi-icon nodes and chips follow the order of names in the label. A shared logo appears once, at the position of its first product. Whatever the label's subject, names after a colon or in brackets add icons only when they are named products or vendors; features, attributes, and concepts there add none (analysis decision 2026-11-30). A product named inside such a phrase still adds its icon ("Message center (Graph API)", "Restricted part (Highly Confidential, Entra group)", "Spending policy (Cowork access)"), but the name of a setting or location ("Retention (Microsoft Copilot experiences)") and a scope or exclusion statement ("Compliance Manager (Copilot only; not Cowork)") add none (implementation decision 2026-12-01).

## Mapping a node to icons

1. Compute the node's name (data model).
2. Look it up in the register map:
   - as a listed variant of a named row;
   - as a multi-name label, split into product, vendor, or feature names (FR-005);
   - as a concept type.
3. Set `icon` to the row's icon reference, or to a list for multi-name labels.
4. Nodes without a caption use their `row` hint.
5. A name with no mapping stops the build; it isn't silently left as a placeholder.

## Legend pattern (each changed product-specific diagram)

Each Legend keeps its first sentences (boundaries, markers, arrows) and replaces its icon sentence with:

```markdown
Icons ([icon register](../12-appendix/icon-register.md)): <official icon sets shown, each with its source id, for example "Microsoft Entra [S-003], Azure [S-005], Power Platform [S-073]">; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: <logos shown, each with its source id>. <For a third-party logo: "The OpenAI logo is a trademark of OpenAI.">
```

Rules:
- Only the sources actually shown appear; the pattern's parts are dropped when absent.
- A gap sentence remains only for a placeholder on the exception list.
- "Labeled neutral shape", "no official icon", and "icon gap" statements are removed from:
  - the Legend;
  - the **Description**;
  - the image alt text;
  - the SVG `<desc>`;
  - known limitations.
- The relative link depth matches the page; section pages are one folder deep, so the link is `../12-appendix/icon-register.md`.

## Illustrations

| Illustration | Change |
|---|---|
| `docs/02-target-architecture/images/platform-hero.svg` | "Microsoft 365 Copilot" and "Copilot Cowork" shapes become the Copilot logo with their labels |
| `docs/02-target-architecture/images/trust-boundaries.svg` | "Microsoft Purview", "Microsoft Defender XDR", and "External systems" shapes become their register glyphs |
| `integrations-map.svg`, `maturity-journey.svg` (section 02), `outcomes-for-people.svg` (section 01) | Recomposed only if an icon they show differs from the register |
| `vision-hero.svg`, `journey-to-the-north-star.svg` (section 01) | Unchanged: no product icons or names |
| `docs/images/north-star-banner.svg` | Unchanged (DR-140) |

All recomposed illustrations meet three conditions:
- they use their existing background and keep the "Illustrative" pill;
- they are at most 400 KB;
- they stay legible in grayscale.

## Checks per diagram (session check, before commit)

- At most 400 KB.
- Color and grayscale renders at native size (slide width) show no overlap, readable captions, and arrows meeting the node.
- 0 placeholders, except names on the exception list.
- Every icon maps to the register row its name maps to.
- The draw.io XML is uncompressed, with no `assets/icons` reference and no GUID-like identifiers.
