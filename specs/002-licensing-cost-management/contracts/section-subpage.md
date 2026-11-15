# Contract: Section Subpage

Extends the foundation section-page contract (`specs/001-north-star-docs-foundation/contracts/section-page.md`) to every Markdown page inside a section folder `docs/NN-<slug>/` for sections 01–11, not only `index.md`.

## Applies to

- `docs/03-licensing-and-cost/index.md` (rewritten overview) and the seven new pages in `docs/03-licensing-and-cost/`.
- Any future page added inside a section folder.

## Front matter

```yaml
---
title: <Page title>
section: <NN-slug>            # equals the folder name
status: foundation
audience: [<role>, ...]       # values from the glossary role list (includes cost owner, finance partner)
last-reviewed: YYYY-MM-DD
diagram-style: reference      # optional; requires the Steps list in product-specific diagrams
---
```

## Required headings, in order

Same as the foundation contract: Summary, Purpose and audience, Key considerations, Recommendations, Diagrams, Security, governance, and measurement implications, Known limitations and status, Deferred detail, Related sections, References.

## Additional rules for section 03

- The overview (`index.md`) contains a reading path that links every page in the section with the question it answers.
- Every page links back to the overview in Related sections.
- Diagram ids are unique across section 03: `D-03-01` … `D-03-16`.
- Each page has one generic and one product-specific diagram (FR-003).
- Prices are not stated; illustrative numbers carry the label "Illustrative example" (FR-011).

## Validation (automated)

- All checks of the foundation contract run for every `.md` file in `docs/0[1-9]-*/` and `docs/1[01]-*/`.
- Length warning outside 400–900 words per page.
- With `diagram-style: reference`, each product-specific diagram block contains a `**Steps**:` field followed by a numbered list.
