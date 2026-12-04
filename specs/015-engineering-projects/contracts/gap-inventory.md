# Contract: Gap inventory

**Feature**: [015-engineering-projects](../spec.md) | **Files**: `specs/015-engineering-projects/gap-inventory.csv`, `specs/015-engineering-projects/gap-inventory-rules.md`

The completeness record behind the page (FR-002, SC-001, SC-002). It is a dated snapshot, committed with the feature and not maintained afterwards (FR-023). It isn't published in `docs/` and isn't linked from it.

## Extraction

A session script reads every Markdown page in `docs/01-*` to `docs/11-*` and writes one row per item ([research R1](../research.md#r1-gap-inventory-unit-format-and-extraction)):

| Source type | Unit | Where |
|---|---|---|
| exit criterion clause | One clause after the R2 merge rules | `10-roadmap-maturity/stage-criteria.md`, the five stage tables |
| Deferred detail | One `- Deferred:` line; lines naming the organization-specific annex get type "Deferred detail (annex)" | `## Deferred detail` |
| known limitation | One bullet | `## Known limitations and status` |
| manual procedure | One sentence or table row matching "manual" or "manually" | All other blocks except Diagrams, Related sections, References |
| organization's choice | One sentence or table row matching "organization's choice" | As above |
| Microsoft not documented | One sentence or table row matching "not documented", "isn't documented", "doesn't document", "no API", "not available", or "undocumented" | As above |

Precedence (one primary type per item): exit criterion clause > Deferred detail > known limitation > manual procedure > organization's choice > Microsoft not documented; lower matches go in `also`.

## CSV columns

`id, page, type, also, text, engineering, disposition, target, rule, reason, snapshot`, as defined in [data-model.md](../data-model.md#gap-inventory-row). UTF-8, CRLF line endings, RFC 4180 quoting.

## Dispositions

Every row gets exactly one:

| Disposition | Target |
|---|---|
| project | `EP-nn` |
| acknowledged item | The acknowledged items row name |
| content work | The content work row name |
| automation catalog task | The catalog task name; the row counts for the task's building project, read from the catalog table (P3-I1); not used for exit criterion clauses judged "yes" (P4-A1) |
| Microsoft product gap | The product gaps row name, or "inventory only" when it blocks or limits no project (FR-021) |
| excluded | Empty; `reason` or `rule` required |

## Rules file

`gap-inventory-rules.md` holds one table: `Rule | Statement | Rows`. Expected rules, final wording at implementation:

| Rule | Statement |
|---|---|
| GR-1 | A Deferred detail entry naming the organization-specific annex is excluded (FR-020) |
| GR-2 | A known limitation that only informs, with no work implied (for example a stated Microsoft limit), is excluded |
| GR-3 | An item about government or sovereign clouds is excluded (scope) |
| GR-4 | An exit criterion clause judged "engineering: no" is excluded with the R2 reason |
| GR-5 | A Microsoft not documented statement that blocks or limits no project is a Microsoft product gap, "inventory only" |
| GR-6 | A section 02 statement that summarizes a gap from sections 03 to 11 takes the disposition of the detailed item |

The "Rows" column is computed from the CSV, so the counts always match.

## Checks (session script, before commit)

- Every row has a disposition, and every `project` target is an active id on the page (SC-001).
- Every exit criterion clause has `engineering` set, and every "yes" clause has the disposition "project" or "acknowledged item", never "automation catalog task"; a clause a catalog task automates targets the task's building project (SC-002; P4-A1).
- Every rule's row count equals the CSV count.
- Every project on the page is the target of at least one row, counting automation catalog task rows for their building project (SC-001; P3-I1).
- Every acknowledged item, content work item, and product gap row on the page is the target of at least one row; an item appearing on several pages is one target (SC-023).
- Every table row links every page of the inventory rows that point to it, and every project's Gaps field links every page of the inventory rows that point to the project, including its automation catalog task rows (SC-023).
- Until a table is on the page, rows that target it are checked against its file in the portfolio source (P4-U1).
