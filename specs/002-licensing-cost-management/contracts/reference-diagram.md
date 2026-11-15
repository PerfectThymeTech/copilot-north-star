# Contract: Reference-Architecture Diagram

Applies to product-specific diagrams in section 03 (FR-002c). Generic diagrams remain inline Mermaid per the foundation diagram contract.

## Visual rules

- White canvas, no swimlane bands.
- Rounded boundary boxes with a short title for each scope, for example "Microsoft 365 tenant", "Microsoft 365 admin center", "Azure subscription", "Finance and cost owners". Boxes may nest.
- Official Microsoft icons at a consistent size, unmodified, with the product name directly beneath. Where no official icon exists, use a generic Microsoft 365 glyph or a labeled neutral shape and say so in the legend.
- Connectors are orthogonal; each meaningful flow carries a numbered circular marker (1, 2, 3 …) in reading order.
- Meaning never depends on color; numbers, labels, and box titles carry it.
- Editable `.drawio.svg` with uncompressed XML; icons embedded; no references to `docs/assets/icons/`.

## Presentation block

```markdown
### D-03-nn – <Title>

**Tier**: product-specific

![<descriptive alt text>](./diagrams/<name>.drawio.svg)

**Steps**:

1. <what happens at marker 1>
2. <what happens at marker 2>

**Legend**: <boxes, icons, markers, icon gaps>

**Caption**: <the decision this diagram supports>

**Description**: <text equivalent>

**Sources**: <[S-nnn] for icon sets and facts>
```

## Validation

- Foundation diagram checks (Tier, Legend, Caption, Description, Sources, file exists, uncompressed XML, no ignored paths).
- `**Steps**:` followed by at least two numbered items when the page front matter has `diagram-style: reference`.
- Manual: numbered markers in the image match the Steps list; grayscale legibility.
