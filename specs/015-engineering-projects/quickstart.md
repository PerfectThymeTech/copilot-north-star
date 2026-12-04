# Quickstart: Validating the engineering projects feature

**Feature**: [015-engineering-projects](./spec.md) | **Plan**: [plan.md](./plan.md)

Runnable checks that prove the feature works end to end. Contracts and the data model hold the rules; this guide only says how to check them.

## Prerequisites

- PowerShell 7+ and Python 3.11+ (`PYTHONIOENCODING=utf-8`); Python packages only through `https://packagefeedproxy.microsoft.io/pypi/simple`.
- The session tools: `gen_reference.py`, `render_011.py` (resvg), and the feature's check script `check_015.py`.
- The icon sets in the ignored `docs/assets/icons/`.

## Scenario 1: the validator passes

```powershell
pwsh -NoProfile -File tools/validate-docs.ps1
```

Expected: 0 failures and 0 warnings; a note accepts the page's length with its justification. (SC-011, FR-019)

## Scenario 2: the portfolio checks catch broken pages

Run negative tests N1 to N17 from the [validator contract](./contracts/validator-portfolio-checks.md#negative-tests), one at a time, restoring the page after each with `git checkout -- docs/12-appendix/engineering-projects.md`. Expected: each run fails with the named check; after the last restore, Scenario 1 passes again. (SC-021)

## Scenario 3: the gap inventory is complete

```powershell
python <session>\tools\check_015.py inventory specs/015-engineering-projects/gap-inventory.csv docs/12-appendix/engineering-projects.md
```

Expected:
- every row has one disposition, and every rule's row count matches `gap-inventory-rules.md`;
- every exit criterion clause has an engineering judgment, and every "yes" maps to a project or an acknowledged item, never to an automation catalog task;
- the catalog task enhancements, acknowledged items, content work, and Microsoft product gaps tables are all on the page;
- every active project, acknowledged item, content work item, and product gap on the page is the target of at least one row, with automation catalog task rows counting for their building project;
- every table row, and every project's Gaps field, links every page of the inventory rows that point to it.

(SC-001, SC-002, SC-023; [gap inventory contract](./contracts/gap-inventory.md))

## Scenario 4: a reader can trace and use a project

1. Pick ten inventory rows at random with type "exit criterion clause" and engineering "yes", or type "Deferred detail": each shows its disposition and target, and the target exists on the page. (US1)
2. From `docs/README.md`, follow the appendix pages line to the page, then a summary table id: the project entry opens. Two links. (SC-009)
3. Copy one project into the section 10 roadmap item columns: every column except horizon and status is filled from the entry. (US4)
4. For one project of each class, state from the entry alone whether and how Copilot or Cowork applies to each step, the tools, the reviewer, and the source. (US2, SC-009)

## Scenario 5: diagrams match the tables

```powershell
python <session>\tools\check_015.py diagrams docs/12-appendix/engineering-projects.md
python <session>\tools\render_011.py docs/12-appendix/diagrams/engineering-projects.drawio.svg
python <session>\tools\render_011.py docs/12-appendix/diagrams/engineering-projects.drawio.svg --gray
```

Expected:
- every active id appears once in D-12-01 and once in D-12-03;
- no project box in D-12-03 shows more than three product icons, and Copilot or Cowork is among them when a step uses them;
- D-12-02's arrows equal the project dependencies (also validator check P10);
- every icon in D-12-03 comes from a register row;
- each diagram's Sources line starts with the DR-143 citation;
- the color and grayscale renders are legible.

([diagrams contract](./contracts/diagrams.md), US5, SC-011)

## Scenario 6: claims and scope

```powershell
python <session>\tools\check_015.py content docs/12-appendix/engineering-projects.md
```

Expected:
- every "Copilot or Cowork:" step cites a source id; every "preview" claim has a date; every "planned" claim has an announcement source, a date, and a released fallback (SC-004);
- no step reads row-level or per-user data (SC-020);
- every pre-authorized routine send's step names the send and its recipients, and the project's Security and compliance field holds its one full record: a Low-tier scenario, a fixed internal list, group-level content, a decision use, an owner, a rationale, and an expiry (SC-015);
- every capability a step or a catalog enhancements, acknowledged items, or content work row names has one row in the capabilities used table, and no row is unused (SC-004);
- no bare "scheduled task" or "scheduled prompt" appears without "Cowork" or "Copilot Chat" (FR-005);
- every catalog enhancements row names an active building project (SC-007);
- every catalog, acknowledged, or content work row that names a Copilot or Cowork capability names a reviewing role (SC-015, SC-022);
- every project entry has 150 to 250 words without its Gaps field and Cost consideration line (FR-013);
- every project whose steps or catalog enhancement use Cowork has exactly one `**Cost consideration**:` line after its steps, and no other project has one (FR-005);
- "GitHub Copilot" appears zero times; Copilot Studio appears only in the scope statement; no Security Copilot experience is proposed (SC-006);
- no unresolved `[src:<key>]` remains on the page or in DR-143's entry, and no recorded source id has changed (P5-U1);
- no prices (FR-017); every success measure is a KPI, an exit criterion, or a labeled completion check (SC-024).

## Scenario 7: records and links

Expected:
- DR-143 is present, and DR-110 has its "Amended by" line;
- the new sources are registered and cited, with no uncited source (the validator also checks this);
- the nine glossary terms, the revalidation checklist section, and the contributing rule are present;
- the documentation home, Roadmap planning, Maturity assessment, and Automation catalog link to the page;
- the diagram index lists D-12-01 to D-12-03.

([records contract](./contracts/records-and-links.md))

## Scenario 8: only allowed files changed

```powershell
git --no-pager diff --name-only main...HEAD
```

Expected: only the files listed under "Edits" in the [plan](./plan.md#edits), plus `specs/015-engineering-projects/`.
