# Contract: Source Register

Applies to `docs/12-appendix/source-register.md` (FR-016, FR-019, FR-020).

## Format

A Markdown table with one row per source:

| Column | Rule |
|---|---|
| Id | `S-<nnn>`, unique, never reused |
| Title | Document or page title |
| URL | Absolute URL; Microsoft Learn preferred |
| Retrieved | Verification date, `YYYY-MM-DD` |
| Status | `verified`, `preview`, `limited`, `unverified`, or `draft-only` |
| Used in | Section ids that cite it |
| Notes | Caveats (regional limits, naming changes), optional |

## Required entries

- The researcher's draft (`draft-only`).
- Each official icon set used in diagrams (source and retrieval date); where icons come from a
  Microsoft published reference diagram instead of a downloadable set, the diagram page URL and
  retrieval date. The icon files themselves are kept locally in the ignored `docs/assets/icons/` and
  are never committed.
- Each Microsoft Learn page cited anywhere in the docs.

## Rules

- A status other than `verified` MUST be reflected where the source is cited, with the
  verification date (FR-019).
- Commercial cloud is assumed; regional or cloud limitations are recorded in Notes.
- Re-verification updates `Retrieved` and, if needed, `Status`; the revalidation checklist lists the
  sources to re-check first.

## Validation (automated)

- Table parses; ids unique; dates valid; statuses from the allowed set.
- Every `[S-nnn]` cited in a page exists; every row is cited by at least one page, or is marked
  `draft-only` or an icon set.
