# Contract: Icon register page

**File**: `docs/12-appendix/icon-register.md` (new) | **Requirements**: FR-002, FR-004, FR-009, FR-012 | **Research**: R11, R12, R15

## Order and content

1. `# Icon register`: the title heading the validator's light checks require.
2. **Purpose**, one short paragraph: the register maps every product, feature, and concept shown in the product-specific diagrams to exactly one icon and its source, so the same thing looks the same everywhere and every icon is traceable. Diagrams' Legends link here.
3. **How icons are chosen**: the relaxed rule as a numbered list of five steps (FR-003), each one line, plus two short rules:
   - **form**: icons are unmodified, a logo is shown as its symbol only, and labels stay next to icons;
   - **uniqueness**: one icon per row, and family logos are the only shared icons.
4. **Icon sheet**: `![Icon sheet: every register icon with its row number and name](./images/icon-sheet.drawio.svg)`. The sheet carries a title inside the image, "Icon register: one icon per product, feature, or concept". The page follows the image with:
   - a **Legend**: numbers match the table's "No." column; small kind markers set apart official icons, logos, family logos, third-party logos, and glyphs; the sheet is editable in draw.io;
   - a **Caption**: "Supports the decision that every product, feature, and concept shows one icon, and every icon means one thing (DR-141)."

   Principle II's title, legend, and caption rule is met even though the sheet has no diagram id (analysis decision 2026-11-30, second pass).
5. `## Register`: the table below.
6. `## Exceptions`: the exception table, or one sentence plus an empty table if there are none.
7. `## Trademarks`:
   - the Microsoft footnote;
   - one attribution per third-party logo;
   - a non-endorsement sentence;
   - the Fluent UI System Icons MIT notice.
8. `## Sources`: the icon sets and logo sources cited, as source-register ids.

No front matter is needed; appendix pages aren't section pages.

## Register table

```markdown
| No. | Product, feature, or concept type | Label variants | Icon file | Source | Kind |
|---|---|---|---|---|---|
| 1 | Microsoft 365 Copilot | Microsoft 365 Copilot; Microsoft 365 Copilot (Premium); … | logo_copilot.svg | [S-558] | logo exception |
| 2 | Copilot Cowork | Copilot Cowork; Cowork; Copilot Cowork (Cowork host app); … | logo_copilot.svg | [S-558] | family logo |
| … | Microsoft Purview Audit | Audit; Microsoft Purview Audit; Audit (CopilotInteraction); … | <fluent or Microsoft 365 glyph file> | [S-559] | Fluent UI System Icons glyph |
| … | Person or role (concept type) | e.g. Platform owner; Approver; Maker; … | <glyph file> | [S-002] | Microsoft 365 glyph |
```

Column rules: see [data-model.md](../data-model.md#icon-register-row-docs12-appendixicon-registermd-register-table).

Ordering:
1. Microsoft products and features, grouped by product family: Copilot, Microsoft 365, identity and security, Azure, Power Platform;
2. third-party products and vendors;
3. the strategic objectives;
4. concept types, alphabetical.

## Exceptions table

```markdown
| Name | Diagrams | Reason |
|---|---|---|
```

If it's empty, it's preceded by "No placeholders remain on <date>."

## Trademarks section (draft)

> Microsoft, Copilot, and Exchange are trademarks of the Microsoft group of companies. OpenAI and the OpenAI logo are trademarks of OpenAI. SpaceXAI and its logo are trademarks of <owner exactly as SpaceXAI's brand or legal page states it, recorded in T002>. Logos are shown unmodified to identify the products and services the documentation describes; their use doesn't imply endorsement by, or affiliation with, their owners. Logo exceptions are recorded in DR-140 and DR-142. Fluent UI System Icons © Microsoft Corporation, used under the MIT License [S-559].

Each third-party attribution names the owner exactly as the vendor's brand or legal page states it, recorded at download (T002); attributions live here and in each Legend that shows the logo, not in table rows (analysis decision 2026-11-30). The Exchange name is dropped if no Exchange row exists.

## Links to the page

- [Documentation home](../../../docs/README.md), in two places:
  - the appendix row of the section table, whose description gains "icon register";
  - the "Appendix pages:" line, which gains `[icon register](./12-appendix/icon-register.md)`.
- [Contributing guide](../../../docs/contributing.md): the Icons convention links the page.
- Each changed diagram's Legend: a relative link to the page.

## Acceptance

- The validator's I-REG check passes; see [validator-icon-checks.md](./validator-icon-checks.md).
- Every icon on the sheet appears once, numbered as in the table.
- Every row's source id exists in the source register.
- The page cites S-563, S-564, and S-565, so the "every source is cited" rule holds.
