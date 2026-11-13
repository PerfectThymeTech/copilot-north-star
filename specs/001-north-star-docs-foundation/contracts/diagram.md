# Contract: Diagram

Applies to every diagram in the documentation (FR-017, FR-018). Constitution Principle II.

## Tiers

- **generic**: vendor-neutral logical or conceptual view using neutral shapes and labels. Authored
  as an inline Mermaid fenced block.
- **product-specific**: solution or physical view using official Microsoft product icons. Authored
  as an editable `*.drawio.svg` file in the section's `diagrams/` folder.

## Presentation block

Each diagram in a page is preceded and followed by this block so it can be validated:

```markdown
### D-06-01 – <Title>

**Tier**: generic | product-specific

<diagram: Mermaid fenced block, or ![alt text](./diagrams/<name>.drawio.svg)>

**Legend**: <meaning of shapes, colors, and icons>

**Caption**: <the decision this diagram supports>

**Description**: <text equivalent of the diagram, readable without the image>

**Sources**: <[S-nnn] for icon sets and facts; for generic diagrams, facts only>
```

## Rules

- Id format `D-<section number>-<nn>`, unique across the docs and listed in the diagram index. The
  entry page uses section number `00`. A diagram reused on another page is linked with its original
  id and is not duplicated or re-indexed.
- Editable source is mandatory: the Mermaid block itself, or the `.drawio.svg` file (SVG that
  embeds the draw.io diagram as uncompressed XML so diffs stay readable). No image-only diagrams.
  Embedded icons increase file size, so embed only the icons the diagram uses.
- Product-specific diagrams use icons only from official Microsoft sources recorded in the source
  register, in this order: an official downloadable icon set; icons taken from Microsoft's published
  reference diagrams where no downloadable set exists (page URL and retrieval date recorded);
  otherwise a neutral labeled shape with a note in the legend. Icons MUST NOT be redrawn, recolored,
  cropped, rotated, or distorted.
- Icons are embedded inside the `.drawio.svg` file. The raw icon sets are never committed and a
  diagram MUST NOT reference files under the ignored `docs/assets/icons/` path.
- Legible in grayscale: meaning is never conveyed by color alone (labels or patterns also used).
- Component names match the glossary, are identical across layers, and appear in the traceability view.
- No tenant identifiers, customer names, or secrets in labels.

## Validation (automated)

- Each presentation block contains Tier, Legend, Caption, Description, and Sources.
- Referenced `.drawio.svg` files exist, contain draw.io content metadata stored as uncompressed
  XML, and do not reference `docs/assets/icons/`.
- Every diagram id appears exactly once in the diagram index, with its section and tier.
- Every content section (01–11) contains both tiers; `docs/README.md` contains the generic overview.
