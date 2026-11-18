# Contract: Security Page

Applies to `docs/05-security-compliance-responsible-ai/index.md` and every new page in that folder. It extends the section subpage contract (`specs/002-licensing-cost-management/contracts/section-subpage.md`), the reference diagram contract (`specs/002-licensing-cost-management/contracts/reference-diagram.md`), and the length rule of the governance page contract (`specs/003-governance-operating-model/contracts/governance-page.md`).

## Front matter

```yaml
---
title: <Page title>
section: 05-security-compliance-responsible-ai
status: foundation
audience: [<roles from the glossary>]
last-reviewed: YYYY-MM-DD
diagram-style: reference
length-justification: <one sentence>   # optional; only when the page exceeds 900 words
---
```

## Rules

- Same ten required headings in order as all section pages.
- Every page has one generic Mermaid diagram and one product-specific `.drawio.svg` in reference style with a `**Steps**:` list. Diagram ids `D-05-01` onward are unique across section 05 and follow reading order; the Legend lists only the icon sets and icon gaps that diagram shows.
- Every page links back to `./index.md` in Related sections. The overview contains a reading path table with the question each page answers, a short note on the licenses the baseline requires (linking to section 03), and the Zero Trust and Copilot controls mapping.
- Controls that need Microsoft 365 E5 or an additional license are labeled with the license and an E3 fallback or manual compensating control.
- North Star default values carry the label "North Star default, adjustable".
- Risk tiers are referenced by name (Low, Medium, High, Prohibited) and link to `../04-governance-operating-model/risk-tiers.md`; criteria and approvers are not restated. Decision rights and exceptions link to section 04. Licensing links to section 03.
- Every product claim cites `[S-nnn]`; preview, rolling-out, or limited items carry status and date; gaps say "not documented by Microsoft (verified <date>)".
- Regulatory content is labeled as examples and not legal advice.
- Copilot Studio appears only as a scope statement.

## Length

Target 400–900 words outside Diagrams and References. A page, including an edited page in another section, may exceed 900 words only with a one-sentence `length-justification`; the validator reports it as an accepted NOTE.

## Validation (automated)

All checks of `tools/validate-docs.ps1` (no validator change is required for this feature).
