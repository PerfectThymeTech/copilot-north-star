# Contract: Extensibility Page

Applies to `docs/06-extensibility/index.md` and every new page in that folder. It extends the section subpage contract (`specs/002-licensing-cost-management/contracts/section-subpage.md`), the reference diagram contract (`specs/002-licensing-cost-management/contracts/reference-diagram.md`), and the length rule of `specs/003-governance-operating-model/contracts/governance-page.md`.

## Front matter

```yaml
---
title: <Page title>
section: 06-extensibility
status: foundation
audience: [<roles from the glossary>]
last-reviewed: YYYY-MM-DD
diagram-style: reference
length-justification: <one sentence>   # optional; only when the page exceeds 900 words
---
```

## Rules

- Same ten required headings in order as all section pages.
- Every page has one generic Mermaid diagram and one product-specific `.drawio.svg` in reference style with a `**Steps**:` list. Diagram ids `D-06-01` onward are unique across section 06 and follow reading order; the Legend lists only the icon sets and icon gaps that diagram shows.
- Every page links back to `./index.md` in Related sections. The overview contains a reading path table with the question each page answers.
- North Star default values carry the label "North Star default, adjustable".
- Risk tiers, approvers, lifecycle gates, and recertification cadence link to section 04; security controls, Entra Agent ID, detection, and incident response link to section 05; licensing and credits link to section 03.
- Every product claim cites `[S-nnn]`; preview, rolling-out, or limited items carry status and date; gaps say "not documented by Microsoft (verified <date>)".
- Copilot Studio appears only as a scope statement.

## Length

Target 400–900 words outside Diagrams and References. A page, including an edited page in another section, may exceed 900 words only with a one-sentence `length-justification`.

## Validation (automated)

All checks of `tools/validate-docs.ps1` (no validator change is required for this feature).
