# Contract: Validator icon checks

**File**: `tools/validate-docs.ps1` | **Requirements**: FR-002, FR-004, FR-012, SC-002, SC-006 | **Research**: R13

## Placement

- **Light appendix checks**: `12-appendix/icon-register.md` joins the list of required appendix pages.
- **Collecting diagrams**: the section-page loop already resolves each product-specific diagram's file (`$svgPath`); it also adds that path to a new list `$productSvgs`.
- **New block**: `# ---------- Icons (specs/014-icon-coverage) ----------` runs after "Exception template" and before "Links, source ids, content safety".
- **Synopsis**: the header gains "the icon register and icon checks (specs/014-icon-coverage)".

## Reading the inputs

**Register**:
- `Get-TableRows $iconRegister 'Register'` gives the rows: No., name, variants, icon file, source, and kind.
- `Get-TableRows $iconRegister 'Exceptions'` gives the exception names.
- Variants are split on `;` not preceded by a backslash; `\;` inside a variant stands for a literal semicolon, which GitHub renders as `;` (implementation decision 2026-12-01: 14 diagram labels contain a semicolon). For concept types, the leading `e.g.` is removed.
- Names are normalized: HTML entities decoded, `<br>` and line breaks turned into spaces, repeated spaces collapsed, trimmed, and compared case-insensitively.

**Diagrams**: for each path in `$productSvgs`:
1. Read the `content` attribute, HTML-decode it once, and parse it as XML.
2. Index the `mxCell` elements by `id`.
3. Classify the vertices:

| Cell | Recognized by |
|---|---|
| placeholder | the style contains `dashed=1`, `fillColor=#ffffff`, `strokeColor=#605e5c`, and `verticalLabelPosition=bottom` |
| image cell | the style contains `image=data:image/svg+xml,`; its fingerprint is the SHA-256 of the data up to the next `;` |
| container | a vertex that is the parent of image cells |
| inside-name text | a `fontStyle=2` text cell inside a placeholder's or chip's geometry (placeholders) or with the chip as parent (chips) |

4. Build one node record per placeholder, per container, and per image cell that isn't in a container:
   - the name is the inside name if present, else the cell's or container's value;
   - the icons are the fingerprints of its image cells in document order.
5. Nodes with an empty name are skipped by I-CON and I-VAR.

### Glyph identity

I-UNI compares icon file names after normalizing each to a glyph identity (analysis decision 2026-11-30, fourth pass):
1. Take the file name without its extension, in lowercase.
2. Remove a trailing parenthetical, such as " (1)" or " (product family)".
3. Remove an Entra variant suffix: " color icon", " bw icon", or " filled bw icon".
4. Replace spaces and hyphens with underscores.
5. Remove a Fluent suffix `_<size>_<style>`, where size is 10, 12, 16, 20, 24, 28, 32, or 48 and style is regular, filled, color, or light.
6. Remove a Microsoft 365 color-variant suffix: `_dark`, `_gray`, or `_light`, optionally preceded by `_blue` or `_teams`.

For example:
- "People Team.svg" (any color folder) and `people_team_48_color.svg` are both `people_team`;
- "Microsoft Entra ID color icon.svg" and "Microsoft Entra ID BW icon.svg" are both `microsoft_entra_id`.

## Checks

| Id | Fails when | Message (pattern) |
|---|---|---|
| I-REG | The register page is missing; has no `## Register` table; a row has fewer than 6 cells, an empty cell, a non-sequential number, a source id missing from the source register, or a kind outside the allowed list; or an exception row has an empty reason | `icon-register.md: <problem>` |
| I-PH | A placeholder's name is not on the exception list | `<diagram> has a placeholder '<name>' that is not on the icon register's exception list` |
| I-CON | One name maps to two or more different fingerprint tuples across product-specific diagrams | `'<name>' shows different icons in <diagram A> and <diagram B>` |
| I-VAR | Within one register row, the single-icon nodes named by its listed variants have two or more different fingerprints | `icon-register.md row <n> '<row name>': variants show different icons (<variant A> in <diagram A>, <variant B> in <diagram B>)` |
| I-UNI | A glyph identity appears in two or more rows, and more than one of those rows has a kind other than `family logo` | `icon-register.md: glyph '<identity>' is used by rows <n> ('<file n>'), <m> ('<file m>')` |

Allowed kinds:
- official icon set;
- logo exception;
- family logo;
- Microsoft 365 glyph;
- Fluent UI System Icons glyph;
- third-party logo.

All five checks fail the run. None is a warning, because the spec requires 0 failures and 0 warnings on completion.

## Performance

Parsing 97 XML documents and hashing about 1,200 embedded icons adds well under 10 seconds to a run on a developer machine.

## Negative tests

Each test edits a scratch copy in the working tree, runs the validator, checks the failure, and restores with `git checkout -- <file>`.

| Id | Edit | Expected failure |
|---|---|---|
| N1 | In one regenerated diagram, change one icon node's style back to the placeholder style (`dashed=1;fillColor=#ffffff;strokeColor=#605e5c;verticalLabelPosition=bottom`, no `image=`) | I-PH names the diagram and the placeholder |
| N2 | In one diagram, replace the base64 of a named product's icon (for example Microsoft Entra ID) with another icon's base64 | I-CON names the product and two diagrams |
| N3 | In one diagram, give a node named by a listed variant (for example "Audit (CopilotInteraction)") another glyph's base64, where no other node has that exact name | I-VAR names the row and both variants |
| N4 | In the register, set a non-family-logo row's icon file to another size or style of another non-family-logo row's glyph (for example `people_team_24_regular.svg` where a row uses "People Team.svg") | I-UNI names the glyph identity and both rows |
| N5 | In the register, delete the `## Register` heading | I-REG reports the missing table |
| N6 | Add a placeholder's name to the exceptions table with an empty reason | I-REG reports the empty reason |

After N1 to N6 are restored, the full run reports 0 failures and 0 warnings.
