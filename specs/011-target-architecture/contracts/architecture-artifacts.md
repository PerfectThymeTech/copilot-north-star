# Contract: Architecture Artifacts

Table formats used on the section 02 pages. Entity rules are in [data-model.md](../data-model.md); content decisions are in [research.md](../research.md). Keep cells short, because table text counts toward page length.

## Overview: components at a glance (`index.md`)

| Component | What it does | Main Microsoft products | Detail |
|---|---|---|---|

Seven rows, in the canonical order. "Detail" links the catalog anchor on `logical-architecture.md`.

## Overview: reading path (`index.md`)

| Question | Page |
|---|---|

Seven rows, one per view page.

## Overview: where the detail lives (`index.md`)

| Question | Section |
|---|---|

Nine rows, one per section 03 to 11, each a short reader question its single home answers, for example "How is it licensed, and what does it cost?" (analysis decision 2026-11-26, third pass).

## Roles (`index.md`)

| Role | Uses section 02 to |
|---|---|

## Architecture principles (`context-and-capabilities.md`)

| Principle | Applied by |
|---|---|

Six rows; "Applied by" holds DR ids.

## Decisions at a glance (`context-and-capabilities.md`)

| Layer | Decision | Record |
|---|---|---|

19 rows (research R10; 15 to 20 allowed).

## Building block catalog (`logical-architecture.md`)

One table per component, under a `### Logical architecture: <component>` heading:

| Building block | What it is | Microsoft product or capability | Status (date) | Stage | Detail |
|---|---|---|---|---|---|

Rules:
- "What it is" links the glossary term where one exists.
- "Stage" holds the maturity stage that introduces it.
- "Detail" links the one owning page.
- The licensing dependency goes in the product cell as "(needs <plan>)" only where a plan beyond the baseline applies; a sentence above the first table states that the baseline (Microsoft 365 E5 plus Microsoft 365 Copilot) applies to every building block (analysis decision 2026-11-26).
- Where the detail spans sections, "Detail" links the owning page first, then "also" with short links to the other sections (analysis decision 2026-11-26).
- Names use the owning section's terms; a combined name built from them is allowed (analysis decision 2026-11-26).
- Microsoft Agent 365 is primary in the Control plane; the Extensibility plane and Observability rows name it in a secondary role (analysis decision 2026-11-26).

## Products by boundary (`solution-architecture.md`)

| Boundary | Microsoft products and services | License (03) |
|---|---|---|

## Quality attributes (`solution-architecture.md`)

| Attribute | What Microsoft provides (source, status) | What the organization designs for | Detail |
|---|---|---|---|

Five rows (research R7).

## Integration paths (`integrations.md`)

| Path | Direction | Boundary crossed | Component | Status (date) | Detail |
|---|---|---|---|---|---|

11 rows (research R4).

## Dependencies (`dependencies-and-maturity.md`)

| Building block | Depends on | Type | Detail |
|---|---|---|---|

The rows are grouped by type: internal, Microsoft, organizational.

## Building blocks by stage (`dependencies-and-maturity.md`)

| Stage | Building blocks introduced or extended | Detail |
|---|---|---|

Five rows; "Detail" links the section 10 capability unlock table. Scale and Agentic enterprise name the building blocks and program functions they extend (analysis decision 2026-11-26).

## Trust boundaries (`data-identity-security-flows.md`)

| Boundary | Contains | Control families (05) |
|---|---|---|

Seven rows (research R6).

## Microsoft-connected services (`data-identity-security-flows.md`)

| Service | Processor role | EU Data Boundary | Default and control | Detail |
|---|---|---|---|---|

## Reference flows (`data-identity-security-flows.md`)

| Flow | Boundaries crossed | Controls applied |
|---|---|---|

Five rows.

## AI outside the platform (`data-identity-security-flows.md`)

| Entry | Discovered, governed, or blocked by | Status | Detail |
|---|---|---|---|

Three rows (research R9).

## Program functions (`operations-governance-adoption.md`)

| Program function | Section | Roles | Acts on | Detail |
|---|---|---|---|---|

Six rows (research R11).
