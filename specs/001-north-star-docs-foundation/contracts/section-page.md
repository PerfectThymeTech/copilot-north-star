# Contract: Section Page

Applies to `docs/NN-<slug>/index.md` for sections 01–11. Section 12 (`docs/12-appendix/`) uses the
register contracts instead, and `docs/README.md` follows the entry page rules at the end.

## Front matter (YAML)

```yaml
---
title: <Section title>
section: <NN-slug>
status: foundation        # foundation | deferred
audience: [<role>, ...]   # values from the glossary's canonical role list
last-reviewed: YYYY-MM-DD
---
```

## Required headings, in order

1. `# <Section title>`
2. `## Summary` – standalone, executive level, no more than 150 words (warning if exceeded)
3. `## Purpose and audience`
4. `## Key considerations` – covers the topics listed for the matching FR in the spec
5. `## Recommendations` – 3 to 7 concise numbered recommendations that stay focused on the core
   action; where material, add a short inline note (one sentence) on assumptions, trade-offs,
   alternatives, or licensing/cost implications. Do not pad every recommendation.
6. `## Diagrams` – one `generic` and one `product-specific` diagram that follow
   [diagram.md](./diagram.md)
7. `## Security, governance, and measurement implications` – content, or links to the home section (FR-022)
8. `## Known limitations and status` – preview or limited items with status and verification date, or
   the text `None identified as of YYYY-MM-DD`
9. `## Deferred detail` – bullet list of topics deferred to later specs, each written as
   `Deferred: <topic> (deepen in <section or page>)`; at least one entry
10. `## Related sections` – at least one relative link to another section
11. `## References` – Microsoft Learn links, each carrying a source id `[S-nnn]` present in
    [source-register.md](./source-register.md)

## Rules

- Target length is about one to two pages (roughly 400–900 words excluding diagrams and references);
  exceeding it produces a validator warning, not a failure.
- Product claims carry an inline source id; claims about preview, limited, or regional availability
  state the status.
- Copilot Studio MAY appear only in a scope statement or, in the reference section, a short factual
  note (FR-021).
- Components named in diagrams use glossary names and appear in the
  [traceability view](./traceability.md).
- No secrets, tenant identifiers, customer data, or non-public information (FR-023).
- Links to other sections use relative paths; a topic is explained in its home section only (FR-004,
  checked by manual review; duplicate headings across pages produce a warning).
- Official product names are used as listed in the glossary.

## Entry page rules (`docs/README.md`)

Contains the vision, scope (in: Microsoft 365 Copilot and Cowork; out: Copilot Studio), intended
audiences, a generic overview diagram with section number `00` (for example `D-00-01`), a link to a
product-specific overview diagram from another section using its original id, a reading order,
and a table that links to every section with its one-line purpose and status.

## Other pages (light checks)

`docs/contributing.md` and the `docs/12-appendix/` pages must exist, start with a title heading, and
have resolving links. Appendix pages follow their own contracts.

## Validation (automated)

- Sections 01–11: front matter present and valid; `section` equals the folder name; `audience` values
  exist in the glossary.
- All required headings present, in order.
- Both diagram tiers per section; each diagram passes [diagram.md](./diagram.md).
- Every relative link resolves; every `[S-nnn]` exists in the source register.
- At least one `Deferred:` entry naming where it would be added, and one related-section link.
