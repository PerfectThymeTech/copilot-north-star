# Contract: Validator changes for the engineering projects page

**Feature**: [015-engineering-projects](../spec.md) | **File**: `tools/validate-docs.ps1`

Two changes (FR-014, FR-016, FR-019): the page joins the section page checks, and a new portfolio block checks the portfolio's own rules permanently. Nothing else in the validator changes.

## 1. Section page checks for the page

- After building `$sectionPages` (sections 01 to 11), append one entry for `docs/12-appendix/engineering-projects.md`, with the `12-appendix` folder as its `Section`. Fail with "docs/12-appendix/engineering-projects.md is missing" when the file doesn't exist.
- Effects, with no other change to the loop:
  - front matter keys, `section: 12-appendix`, status, audience roles, and `diagram-style`;
  - the ten required headings in order; Summary length warning; Deferred entries; Related sections link; References source ids;
  - the 900-word rule with `length-justification`;
  - diagrams: ids must start with `D-12-`; Tier, Legend, Caption, Description, and Sources; Mermaid for generic; the `.drawio.svg` image, uncompressed draw.io XML, and Steps list for the product-specific diagram;
  - the product-specific diagram joins `$productSvgs`, so the icon checks I-REG, I-PH, I-CON, I-VAR, and I-UNI apply;
  - the diagram ids join `$diagramDefs`, so the diagram index must list D-12-01 to D-12-03;
  - duplicate `###` heading warnings.
- Add `'12-appendix/engineering-projects.md'` to the light-check list of appendix pages.
- Update the synopsis to mention `specs/015-engineering-projects`.

## 2. Portfolio block

A new block, `# ---------- Engineering projects portfolio (specs/015-engineering-projects) ----------`, after the icon block. It reads the page once and runs these checks. Each failure message names the check id and the project id or row.

| Id | Check | Fails when |
|---|---|---|
| P1 | Ids | An `EP-nn` id is malformed, appears twice among the entry headings, or appears in both the summary table and the Retired projects table |
| P2 | Summary and entries | A summary row has no entry, an entry has no summary row, or Name, Workstream, Stage, Effort, or Class differ between them, or a summary Id's link target isn't the GitHub slug of its entry heading |
| P3 | Fields | An entry's field table lacks one of the twelve fields, has them out of order, or has an empty value |
| P4 | Values | Workstream isn't one of the five; Stage isn't one of the five stages; Effort isn't S, M, L, or XL; Class isn't one of the three classes, optionally with " (planned)"; a Component value isn't a glossary architecture component; the Owner's leading role isn't a glossary role |
| P5 | Work steps | An entry has no `**Work steps**:` list, fewer than three or more than six numbered steps, or a step that doesn't start with `Copilot or Cowork:`, `Tool:`, or `Person:` |
| P6 | Class rule | The Class (without " (planned)") doesn't match the FR-004 rule for the step labels ([data-model.md](../data-model.md#work-step)), or no step is labeled `Copilot or Cowork:` or `Tool:` |
| P7 | Dependencies | A Dependencies value names an `EP-nn` that isn't an active project or is placed at a later stage than the dependent project; a catalog enhancements row's Building project isn't an active project (when that table is present); or the dependencies form a cycle |
| P8 | Relevance marks | An acknowledged items row's Relevance isn't exactly "relevance to be judged", "relevant", or "not relevant" (when that table is present) |
| P9 | Content rules | The page contains "GitHub Copilot", or a price pattern: a currency symbol or ISO code next to a number (`$`, `€`, `£`, `USD`, `EUR`, `GBP`) |
| P10 | Diagram agreement | D-12-01's Mermaid block doesn't show every active id exactly once, or D-12-02's arrows differ from the dependencies between projects listed in the entries |

Parsing:
- Summary table: `Get-TableRows` after `Engineering projects: portfolio summary`; the id is the link text in the first cell, and its target must be `#` plus the entry heading's GitHub slug (lowercase; characters other than letters, digits, spaces, and hyphens removed; spaces to hyphens) (P5-G1).
- Entries: `(?m)^#### (EP-\d{2}) – (.+)$`; an entry ends at the next heading of level 2 to 4. The field table is the first table in the entry; the steps are the numbered lines after `**Work steps**:`.
- Retired projects: `Get-TableRows` after `Engineering projects: retired projects`, if present.
- Catalog task enhancements: `Get-TableRows` after `Engineering projects: catalog task enhancements`; Building project is the second column; if present.
- Stage order: Foundation, Controlled pilot, Production, Scale, Agentic enterprise.
- Acknowledged items: `Get-TableRows` after `Engineering projects: acknowledged items`; Relevance is the last column; if present.
- Cycle check: depth-first search over the active ids.
- P10: the Mermaid blocks after `### D-12-01 – ` and `### D-12-02 – `. Node ids are `EPnn`, read as `EP-nn`; D-12-01 holds each active id exactly once, and the `-->` arrows of D-12-02, from prerequisite to dependent project, equal the dependencies between projects in the entries. P10 is added in T033, once both diagrams exist.
- The catalog task enhancements, acknowledged items, content work, and Microsoft product gaps tables are optional while the feature is built (P4-U1); T037 confirms all four are present.

## Negative tests

Each test edits the page in the working tree, runs `pwsh -NoProfile -File tools/validate-docs.ps1`, checks that the named failure appears, and restores with `git checkout -- docs/12-appendix/engineering-projects.md`.

| Id | Edit | Expected failure |
|---|---|---|
| N1 | Change one entry heading's id to another active project's id | P1 duplicate id |
| N2 | Delete one summary row | P2 entry without summary row |
| N3 | Delete the `Effort` row from one entry's field table | P3 missing field |
| N4 | Set one entry's Workstream to "Operations" | P4 value |
| N5 | Remove the label from one work step | P5 unlabeled step |
| N6 | Change one "Combined" entry's Class to "Copilot or Cowork" (and its summary row) | P6 class rule |
| N7 | Add `EP-99` to one entry's Dependencies | P7 unknown dependency |
| N8 | Make two projects depend on each other | P7 cycle |
| N9 | Set one acknowledged item's Relevance to "maybe" | P8 relevance mark |
| N10 | Add "USD 5" to one entry's Outcome | P9 price |
| N11 | Rename the diagram id D-12-03 to D-11-99 on the page | Section check: id doesn't match the section number |
| N12 | Make one Foundation project depend on a Production project | P7 later-stage dependency |
| N13 | Set one entry's Component to "Automation platform" | P4 value (component) |
| N14 | Set one catalog enhancements row's Building project to `EP-99` | P7 inactive building project |
| N15 | Delete work steps from one entry until two remain | P5 step count |
| N16 | Delete one arrow from D-12-02's Mermaid block | P10 diagram agreement |
| N17 | Change one summary Id link's anchor to `#ep-99--missing` | P2 summary link target |

After N1 to N17 are restored, the full run reports 0 failures and 0 warnings (SC-011, SC-021).
