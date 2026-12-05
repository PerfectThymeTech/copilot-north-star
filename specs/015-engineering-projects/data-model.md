# Data Model: Engineering Projects

**Date**: 2026-12-03 | **Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

The feature produces documentation, not software, so these "entities" are the structured records the page and the gap inventory hold. Field names in `code` are the exact labels the page and the validator use ([page contract](./contracts/engineering-projects-page.md), [validator contract](./contracts/validator-portfolio-checks.md)).

## Engineering project

One coherent, fundable build outcome, owned by one workstream, built once for the organization (spec FR-001, FR-003).

| Field | Rule | Spec |
|---|---|---|
| Id | `EP-nn`, two digits, assigned in stage order at first publication; never reused or renumbered; new projects take the next free number | FR-003, SC-017 |
| Name | Short noun phrase; unique | FR-003 |
| `Gaps` | One item per documenting page: the page link and up to three of the main gap names on that page, then "and n more" where needed; the gap inventory holds the full mapping, including the rows of the automation catalog tasks the project builds (P3-I1); not counted in the entry's 150 to 250 words (P3-I3) | FR-003, SC-001, SC-023 |
| `Outcome` | One sentence: what exists when the project is done | FR-003 |
| `Component` | One or more of the seven glossary architecture components, comma-separated | FR-003, SC-003 |
| `Workstream` | One of: Licensing and cost; Governance and extensibility; Security and compliance; Integration; Adoption, measurement, and continuous evaluation | FR-003, FR-018 |
| `Owner` | A glossary role; defaults to the workstream owner. Another role may deliver it when a cited page assigns the work: "program lead (delivered by the platform owner, `[section 09](…)`)" | FR-003 |
| `Stage` | One of the five stages; the earliest stage whose gate needs the project, or, with gate criterion "none", the stage its source page names, or Scale | FR-003, SC-010 |
| `Gate criteria` | The gate criterion clause it serves at its stage, plus later ones it also serves; or "none" | FR-003 |
| `Dependencies` | Project ids placed at the same or an earlier stage, North Star prerequisites with links, or "none" | FR-003, FR-013, SC-010 |
| `Effort` | S, M, L, or XL (relative, undefined) | FR-003 |
| `Success measure` | A section 09 KPI or section 10 exit criterion where one fits; otherwise "Completion check: …" | FR-003, SC-024 |
| `Class` | "Copilot or Cowork", "Combined", or "Automation only", optionally followed by " (planned)" | FR-004, FR-005 |
| `Security and compliance` | Identities (the person's own account, or a managed identity and its role); the most sensitive data (label or data class); audit evidence; any pre-authorized routine send; whether regional instances may be needed | FR-003, FR-005 |
| Work steps | Three to six numbered steps (see Work step) | FR-003, FR-004 |
| Cost consideration | Only when a step or the project's catalog enhancement uses Cowork: one line after the work steps, "**Cost consideration**: Cowork credits fall under the spending policy that already covers each person; no figures (section 03 forecast)." Steps don't repeat it, and it isn't counted in the entry's 150 to 250 words (P4-U2) | FR-005, FR-012 |
| State | Active (in the summary table and entries) or retired (in the Retired projects table) | FR-013 |

**Relationships**: a project closes one or more gaps, and a gap may be closed by several projects (many to many); a project depends on zero or more active projects (acyclic); a business unit's or region's gap maps to the same project id (FR-001).

## Work step

| Field | Rule |
|---|---|
| Label | Exactly one of `Copilot or Cowork:`, `Tool:`, `Person:` at the start of the list item |
| Text | What the step does |
| For `Copilot or Cowork:` | The capability, named exactly as in the capabilities used table (from [research R3](./research.md#r3-copilot-and-cowork-capabilities-for-work-steps)), what it does, the reviewing role, and the capability's source id; the license or billing, status, and data boundary are only in the table; "planned" with an announcement source, date, and released fallback where it applies; "pre-authorized routine send to <list>" where R5 allows it (see Pre-authorized routine send) |
| For `Tool:` | The tool (firm default, optional example marked "the organization's choice", or a generic name), what it does, and its identity (managed identity for unattended work); custom-engine agents and Work IQ API callers are tools |
| For `Person:` | A glossary role, or another actor a North Star page names, with a link to that page (for example the site owner, P4-I3); and the decision or action |
| Not done by Copilot or Cowork | When a step could look like Copilot or Cowork work but isn't, the step says why and names the alternative (FR-007) |

**Class rule** (FR-004), with C = steps labeled `Copilot or Cowork:` and T = steps labeled `Tool:`:

| C | T | Class |
|---|---|---|
| ≥ 1 | 0 | Copilot or Cowork |
| ≥ 1 | ≥ 1 | Combined |
| 0 | ≥ 1 | Automation only |
| 0 | 0 | Not a project (people only) |

For the " (planned)" mark, the class is computed again with each planned step replaced by its released fallback's label (`Copilot or Cowork` for a released Copilot or Cowork capability, `Tool` for another tool, `Person` for a manual procedure). The class ends in " (planned)" when that class differs, and the fallback version must still have at least one `Copilot or Cowork:` or `Tool:` step.

## Pre-authorized routine send

An exception to the review rule (FR-005), so it carries the fields constitution Principle IV requires of any exception.

| Field | Rule |
|---|---|
| Recipients | A fixed internal list named in the project (for example "the cost owners' group") |
| Scenario tier | Low under the section 04 risk tier criteria |
| Content | Group-level only |
| Effect | Changes no shared system, tenant configuration, license, or access; the send isn't itself a decision record, and recipients who use its content in a decision review it first in the forum that decides (analysis decision 2026-12-04 A1) |
| Decision use | "none", or the forum, linked, that reviews the content before any decision, for example the section 03 monthly cost review (P3-A1) |
| Owner | The accountable person whose account runs the Cowork scheduled prompt |
| Rationale | One sentence |
| Expiry | The next quarterly compliance review, where it is renewed or removed (FR-023) |

The full record appears once, in the project's `Security and compliance` field, as "pre-authorized routine send to <recipients>; Low tier; group-level; decision use: <none, or reviewed in <linked forum> before deciding>; owner <role>; rationale: <sentence>; expires at the next quarterly review". The work step names only "pre-authorized routine send to <recipients>". A send in a catalog enhancement is recorded in its building project's field (analysis decision 2026-12-04 U1).

## Gap inventory row

Committed as `specs/015-engineering-projects/gap-inventory.csv` ([gap inventory contract](./contracts/gap-inventory.md)).

| Column | Rule |
|---|---|
| `id` | `G-nnnn`, stable within the snapshot |
| `page` | Path under `docs/`, for example `10-roadmap-maturity/stage-criteria.md` |
| `type` | Primary source type: exit criterion clause, Deferred detail, Deferred detail (annex), known limitation, manual procedure, organization's choice, Microsoft not documented |
| `also` | Other source types the text matches, comma-separated, or empty |
| `text` | The item's text, whitespace-normalized |
| `engineering` | For exit criterion clauses only: yes or no, with the R2 test |
| `disposition` | project, acknowledged item, content work, automation catalog task, Microsoft product gap, or excluded; an exit criterion clause with engineering "yes" is only project or acknowledged item (P4-A1) |
| `target` | The project id, the table row name, the catalog task (which counts for its building project, P3-I1), or empty for excluded |
| `rule` | The disposition rule id (`GR-1` …) when the disposition comes from a rule; empty when written for the row |
| `reason` | Required when `rule` is empty; short |
| `snapshot` | The date the inventory was built |

A second section of the same file isn't possible in CSV, so the rules live in `specs/015-engineering-projects/gap-inventory-rules.md`: one row per rule with id, statement, and row count (FR-002).

## Acknowledged item

Only items that rows of the gap inventory point to. Examples of enterprise automation that no documented gap points to are named only in the page's statement of assumed enterprise automation.

| Field | Rule |
|---|---|
| Item | Linked to every page where it appears; these links are its related North Star pages |
| Likely mechanism | The enterprise automation that usually closes it |
| Copilot or Cowork enhancement | Capability with source and reviewing role, or "none" |
| Relevance | Exactly "relevance to be judged", "relevant", or "not relevant"; all "relevance to be judged" at first publication |

## Content work item

| Field | Rule |
|---|---|
| Item | Linked to every page that defers it |
| Drafting capability | In-scope Copilot or Cowork capability with its source |
| Reviewer and owner | Glossary role |

## Microsoft product gap

| Field | Rule |
|---|---|
| Gap | With source and verification date, linked to every page that documents it |
| Affected projects | One or more active project ids |
| Workaround | Interim workaround or manual procedure |
| Tracking | Link to section 11 change intake |

## Capability entry

One row of the capabilities used table (FR-005).

| Field | Rule |
|---|---|
| Capability | The name steps use, for example "Cowork scheduled prompt" or "Researcher agent" |
| Used for | What program steps use it for |
| License or billing | The prerequisite; the Cowork row also states that credits fall under the spending policy that already covers the person |
| Status | GA, preview with date, or rolling out |
| Data boundary | The person's permissions, sensitivity labels, and DLP, plus any capability-specific limit |
| Source | Source id |

Every capability the page names, in a step or in the catalog enhancements, acknowledged items, or content work tables, has exactly one row, and no row is unused (analysis decision 2026-12-04 I2).

## Catalog task enhancement

| Field | Rule |
|---|---|
| Task | Linked to the automation catalog and the task's home page |
| Building project | The active project id that builds the task's automation |
| Enhancement | Copilot or Cowork capability with source, or "none" with the reason |
| Reviewing role | Glossary role, or "–" when the enhancement is "none" |

An enhancement counts as part of its building project: that project's entry carries the Cost consideration line when the enhancement uses Cowork (P4-U2), and the record of any pre-authorized routine send, and the review and approval rules apply to the row as to a step (P3-U1).

## Retired project

| Field | Rule |
|---|---|
| Id | The retired id |
| Date | YYYY-MM-DD |
| Reason | Closed, merged, or dropped, with one sentence |
| Merged into | An active id, or "–" |

The Retired projects table appears only once the first project is retired.

## State transitions

```mermaid
stateDiagram-v2
  [*] --> Active: first publication or added later (next free id)
  Active --> Active: updated by change intake or a pull request that changes a gap
  Active --> Retired: closed, merged, or dropped
  Retired --> [*]
```

Acknowledged items move from "relevance to be judged" to "relevant" or "not relevant" at the owner's review and stay in the table.

## Volumes (2026-12-03 first pass; built 2026-12-05)

| Item | Expected | Built |
|---|---|---|
| Gap inventory rows | about 730 (772 before clause merging) | 749 |
| Exit criterion clauses after merging | about 100 | 119 (41 judged "yes") |
| Projects | about 20 expected from the first pass; no fixed range, the grouping rule alone sets the number (FR-003) | 14 |
| Work steps | about 60 to 120 | 57 |
| Acknowledged items | about 8 to 20 | 5 |
| Content work items | about 10 to 15 | 12 |
| Microsoft product gaps on the page | about 8 to 12 | 15 |
| Catalog task enhancements | 8 | 8 |
| Diagrams | 3 (D-12-01 to D-12-03) | 3 |
| New sources | about 8 to 11 (S-566 onward) | set when the page is generated |
| New glossary terms | 9 | 9 |
