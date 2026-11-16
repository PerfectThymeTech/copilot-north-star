# Contract: Governance Page

Applies to `docs/04-governance-operating-model/index.md` and every new page in that folder. It extends the section subpage contract (`specs/002-licensing-cost-management/contracts/section-subpage.md`) and the reference diagram contract (`specs/002-licensing-cost-management/contracts/reference-diagram.md`).

## Front matter

```yaml
---
title: <Page title>
section: 04-governance-operating-model
status: foundation
audience: [<roles from the glossary, including business-unit governance lead>]
last-reviewed: YYYY-MM-DD
diagram-style: reference
length-justification: <one sentence>   # optional; only when the page exceeds 900 words
---
```

## Rules

- Same ten required headings in order as all section pages.
- Every page has one generic Mermaid diagram and one product-specific `.drawio.svg` in reference style, with a `**Steps**:` list. Diagram ids `D-04-01` to `D-04-18` are unique across section 04 and follow reading order.
- Every page links back to `./index.md` in Related sections. The overview contains a reading path table with the question each page answers.
- North Star default values carry the label "North Star default, adjustable".
- Risk tiers use the names Low, Medium, High, and Prohibited.
- Security control configuration is linked to section 05, not restated. Licensing is linked to section 03.

## Length

- Target: 400–900 words outside Diagrams and References.
- A page may exceed 900 words only with `length-justification` in its front matter, stating the added value in one sentence.
- Validation reports such a page as a NOTE ("accepted: <reason>") instead of a WARN. A page above 900 words without a justification still produces a WARN. Pages below 400 words still produce a WARN.

## Validation (automated)

- All checks of the 002 subpage contract, applied to every page in the folder.
- `length-justification` must be a non-empty single line when present. It may only be used on a page above 900 words; otherwise the validator warns that it is unnecessary.
