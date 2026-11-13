# Contract: Traceability View

Applies to `docs/12-appendix/traceability.md` (constitution Principle III; FR-016).

## Format

A Markdown table, one row per architecture component:

| Column | Rule |
|---|---|
| Component | Canonical name from the glossary, identical across all layers and diagrams |
| Capability | The business or platform capability the component realizes |
| Realizing product | Official Microsoft product or feature that realizes it, with `[S-nnn]` |
| Sections | Section ids that use it |
| Requirements | Spec requirement ids (FR-nnn) it supports |

## Rules

- Every component shown in a diagram has exactly one row; new components are added when the diagram
  is added.
- Capability and product names come from the glossary; no new names are introduced here.
- Rows for components that are not yet realized by a verified product are marked with the status
  label from the source register.

## Validation (automated)

- Table parses; component names are unique and exist in the glossary.
- Section ids and requirement ids exist; cited source ids exist in the register.
- Component names found in diagram labels (when detectable) appear in the table (warning if not).
