# Contract: Vision Page

Applies to `docs/01-vision-and-scope/index.md`. It extends:
- the section page structure of the foundation (`specs/001-north-star-docs-foundation/contracts/`);
- the reference diagram contract (`specs/002-licensing-cost-management/contracts/reference-diagram.md`);
- the illustration rules of `specs/011-target-architecture/contracts/architecture-page.md`.

## Front matter

```yaml
---
title: Vision and scope
section: 01-vision-and-scope
status: foundation
audience: [executive sponsor, AI council, business owner, program lead, enterprise architect, platform owner, security and compliance reviewer]
last-reviewed: 2026-11-26
diagram-style: reference
length-justification: <one sentence stating the added value of carrying the whole section on one page>
---
```

Audience values come from the glossary's canonical roles. The title, folder, and file name stay, so inbound links keep working.

## Page order

1. `# Vision and scope`
2. Hero image `![<alt>](./images/vision-hero.svg)`, then the caption line `*Illustrative; the diagrams on this page are authoritative.*`
3. `## Summary` (at most 150 words): vision sentence → one-sentence elaboration → the five strategic objectives in one sentence → scope boundary in one sentence. An optional last sentence may point to the poster below.
4. `## Purpose and audience`: two or three sentences of prose, no table. It names the five stakeholder groups and points to the table below. Glossary link.
5. `## Key considerations`, with these `###` blocks in this order:
   1. `### Case for change`: facts from sections 02 to 11 with citations or links, and at most three "Microsoft-reported" figures [S-554];
   2. the early poster image `![<alt>](./diagrams/vision-on-a-page.drawio.svg)` with a one-line caption pointing to D-01-02 under Diagrams and to D-02-17;
   3. `### Strategic objectives`: the objectives table, then the goal-mapping chain with one placeholder row;
   4. `### Guiding principles`: the principles table;
   5. `### Who benefits and where to start`: the "outcomes for people" illustration and caption, then the stakeholder group table;
   6. `### Scope and boundaries`: the scope table, then **How to use this North Star** as a bold lead-in paragraph of three or four sentences;
   7. `### Journey and steering`: the journey illustration and caption, five stage lines, the stage gate sentence, and the steering sentences.
6. `## Recommendations`: the five ordered first moves.
7. `## Diagrams`: D-01-01, then D-01-02.
8. `## Security, governance, and measurement implications`: three bullets. The security bullet names Microsoft Entra identity and access, Microsoft Purview data protection, oversharing remediation, responsible AI, audit, and residency, each linked to its section 05 page (constitution Principle IV).
9. `## Known limitations and status`: dated bullets.
10. `## Deferred detail`: the DR-055 pointer and two `Deferred:` entries.
11. `## Related sections`: the section 02 overview (D-02-17), the section overviews needed, the glossary, and the decision log.
12. `## References`: `[S-nnn]` entries for every source cited on the page.

## Rules

- **No design areas** (FR-014): no design area block, list, or poster cards. Readers who want the architecture follow the D-02-17 link.
- **Single homes** (FR-021): nothing restated from sections 02 to 11. That covers configuration, thresholds, targets, decision rights, risk tier rules, stage criteria, KPI definitions, prices, procedures, and durations. Microsoft frameworks are not described or compared.
- **Names**: components, maturity stages, KPI dimensions, roles, and program functions match the glossary and sections 02 to 11. Product names follow the glossary; Learn naming is noted under known limitations [S-020].
- **Terms**: "strategic objective" and "guiding principle" link the glossary on first use; "organizational objective" is the term for the organization's own objectives.
- **Sources and status** (FR-022):
  - Every product, availability, licensing, and naming claim cites `[S-nnn]`.
  - Preview, Frontier, or changing items carry their status and date.
  - Research figures carry "Microsoft-reported" and "Work Trend Index, May 2026".
  - Dated product status appears once, under Known limitations; the scope table cites source ids only.
- **Scope** (FR-015, FR-016): Copilot Studio appears only as a scope label. Other Copilot-branded products are named once. A request outside the scope routes to [approvals and exceptions](../../../docs/04-governance-operating-model/approvals-and-exceptions.md) with the [exception template](../../../docs/12-appendix/exception-template.md).
- **Placeholders** (FR-012): organization-specific content uses angle-bracket placeholders. No customer data, tenant identifiers, personal data, prices, or secrets.
- **Diagrams**:
  - D-01-01 is inline Mermaid (`flowchart TB`).
  - D-01-02 is a reference-style `.drawio.svg` with uncompressed draw.io XML, numbered markers, and a `**Steps**:` list.
  - Both have Tier, Legend, Caption, Description, and Sources.
  - The early image is not a diagram block and has no id of its own.
- **Illustrations** (FR-006):
  - three SVG compositions in `./images/`, referenced outside `## Diagrams`;
  - alt text of 30 words or fewer;
  - the caption "Illustrative; the diagrams on this page are authoritative";
  - at most about 400 KB each, with an embedded JPEG background about 1200 pixels wide;
  - any official icons placed on top unmodified (the hero and journey carry no product icons or product names), and the label "Illustrative".

## Length

- The word count is the validator's count: every word outside `## Diagrams` and `## References`, including front matter, tables, captions, and alt text.
- Budget per block: [research.md R1](../research.md#r1-page-structure-block-order-and-word-budget). Target 1,600, at most 1,700 (FR-003).
- A `length-justification` is required, because the page exceeds 900 words.
- If a block overruns its budget, trim prose before table rows. Never trim required items (objectives, roles, scope rows, first moves).

## Validation (automated)

- All checks of `tools/validate-docs.ps1`, with 0 failures and 0 warnings.
- The session checks in [quickstart.md](../quickstart.md):
  - word count;
  - block order;
  - reachability of sections 02 to 11;
  - README teasers equal to the section 01 sentences.
- No validator change.
