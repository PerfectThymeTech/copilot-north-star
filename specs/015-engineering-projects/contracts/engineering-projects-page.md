# Contract: Engineering projects page

**Feature**: [015-engineering-projects](../spec.md) | **File**: `docs/12-appendix/engineering-projects.md`

The single home of the engineering project portfolio (FR-001). It follows the section page standard (FR-014) so the validator's section checks apply unchanged, and adds fixed structures for the portfolio checks ([validator contract](./validator-portfolio-checks.md)).

## Front matter

```yaml
---
title: Engineering projects
section: 12-appendix
status: foundation
audience: [enterprise architect, platform owner, program lead, cost owner, security and compliance reviewer, business-unit governance lead]
last-reviewed: <YYYY-MM-DD>
diagram-style: reference
length-justification: <one sentence: the portfolio keeps every project's gaps, roadmap fields, work steps, and Copilot and Cowork answer on one page so the program lead can turn assessment gaps into roadmap items from one reading.>
owner: enterprise architect
---
```

`owner` is informational (FR-023); the validator ignores unknown keys.

## Headings, in order

The ten required `##` headings appear in the validator's order. Content per heading:

| Heading | Content |
|---|---|
| `# Engineering projects` | Title |
| `## Summary` | At most 150 words: what the portfolio is, that it is "North Star default, adjustable", how projects relate to the maturity assessment and roadmap, the three classes, and that the page is an interim appendix placement (DR-143) |
| `## Purpose and audience` | Who uses it and how: the enterprise architect owns it; the program lead turns projects that match assessment gaps into section 10 roadmap items (horizon and status set by the organization); workstream owners plan their projects. Scope: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork; Copilot Studio is out of scope; non-commercial clouds and the organization-specific annex are excluded |
| `## Key considerations` | The portfolio subsections below |
| `## Recommendations` | Numbered list, about 6 to 8 items: start from the assessment, build shared projects once, keep manual procedures as fallbacks, review Copilot and Cowork output before use, keep pre-authorized routine sends within the R5 bounds, judge acknowledged items' relevance, re-check claims quarterly |
| `## Diagrams` | D-12-01, D-12-02, D-12-03 ([diagrams contract](./diagrams.md)) |
| `## Security, governance, and measurement implications` | The shared rules: own account only, with the Microsoft 365 Admin agent read-only under an admin's own roles (FR-010); no admin roles and no tenant, license, or access changes by Copilot or Cowork; managed identities for unattended automation; group-level data only for Copilot and Cowork steps (FR-011); review before output is sent, published, or used, with the bounded pre-authorized routine send (FR-005); the section 06 route for any extension (FR-022); regional instances for data-storing projects (FR-001); measurement privacy |
| `## Known limitations and status` | Bullets: preview and planned claims with dates; the undocumented items in research R3 and R5; the snapshot date of the gap inventory; the interim placement |
| `## Deferred detail` | At least one `- Deferred: … (deepen in …)` entry, for example per-project designs (deepen in the owning section) |
| `## Related sections` | Relative links to the section 03 to 11 pages the portfolio draws on, including Roadmap planning, Maturity assessment, Stage criteria, and the Automation catalog |
| `## References` | `[S-nnn]` list with titles and URLs, as on section pages |

## Key considerations subsections, in order

Each is a `###` heading starting with "Engineering projects: " (unique across the documentation, so no duplicate-heading warning). Subsections 1 and 2 are hand-written and come before the generated region, which runs from subsection 3 up to `## Recommendations`; the generator refuses to run if either lies inside it. Subsections 6 to 9 appear once every row of their table is complete, in US2 and US3 (P4-U1).

1. `### Engineering projects: how the portfolio is built`: the six gap source types, the per-clause engineering test, the snapshot date and size of the gap inventory (kept with the feature specification, not linked), and the dispositions. Labeled "North Star default, adjustable".
2. `### Engineering projects: classes and work steps`: the class table and rule, including the "(planned)" rule with fallback labels; the three step labels; the review rule and its single exception, with its record fields; scheduled runs; the Microsoft 365 Admin agent read-only; and custom-engine agents and Work IQ API callers counting as tools.
3. `### Engineering projects: capabilities used`: one table, "Capability · Used for · License or billing · Status · Data boundary · Source", one row per capability the page names, in a step or in the catalog enhancements, acknowledged items, or content work tables, and no unused row (FR-005). Generated.
4. `### Engineering projects: portfolio summary`: the summary table (below).
5. `### Engineering projects: <Stage>`: one subsection per stage that has projects, in stage order (Foundation, Controlled pilot, Production, Scale, Agentic enterprise), each holding its project entries in id order.
6. `### Engineering projects: catalog task enhancements`: eight rows (FR-012).
7. `### Engineering projects: acknowledged items` (FR-008).
8. `### Engineering projects: content work` (FR-020).
9. `### Engineering projects: Microsoft product gaps` (FR-021).
10. `### Engineering projects: retired projects`: only once a project is retired (FR-013).

## Portfolio summary table

The first table after its heading:

```markdown
| Id | Name | Workstream | Stage | Effort | Class |
|---|---|---|---|---|---|
| [EP-01](#ep-01--short-name) | Short name | Security and compliance | Foundation | M | Combined |
```

- One row per active project, in id order.
- The Id cell links to the entry's heading anchor (GitHub slug: lowercase, punctuation other than hyphens removed, spaces to hyphens; the en dash leaves two hyphens), which validator check P2 checks (P5-G1).
- Name, Workstream, Stage, Effort, and Class equal the entry's values (SC-016).

## Project entry

```markdown
#### EP-01 – Short name

| Field | Value |
|---|---|
| Gaps | [Oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md): site remediation runbook; [Stage criteria](../10-roadmap-maturity/stage-criteria.md): oversharing assessment |
| Outcome | One sentence. |
| Component | Control plane |
| Workstream | Security and compliance |
| Owner | security and compliance reviewer |
| Stage | Foundation |
| Gate criteria | Foundation gate mandatory controls: oversharing assessment; also Controlled pilot gate governance clause: pilot oversharing remediated |
| Dependencies | none |
| Effort | M |
| Success measure | [SEC-L](../09-measurement-kpis/kpi-catalog.md) … |
| Class | Combined |
| Security and compliance | Identities: …; data: …; audit: …; pre-authorized routine sends: none; regional instances: not needed |

**Work steps**:

1. Tool: … (the organization's choice; managed identity).
2. Copilot or Cowork: Cowork drafts … for the site owner; the security and compliance reviewer reviews it before it is sent [S-021].
3. Person: The [site owner](../05-security-compliance-responsible-ai/oversharing-remediation.md) …

**Cost consideration**: Cowork credits fall under the spending policy that already covers each person; no figures (section 03 forecast).
```

Rules:
- The heading is `#### EP-nn – Name` with an en dash.
- The field table has exactly the twelve fields above, in that order, with non-empty values.
- `**Work steps**:` is followed by three to six numbered items, each starting with `Copilot or Cowork:`, `Tool:`, or `Person:`.
- `Class` may end in " (planned)" (FR-005).
- `Gate criteria` is "none" for a project no gate needs; its `Stage` then follows the FR-003 placement rule, and its `Success measure` is a section 09 KPI or a completion check.
- A pre-authorized routine send's full record appears once, in `Security and compliance`, in the data model's format; the step names only "pre-authorized routine send to <recipients>" ([data-model.md](../data-model.md#pre-authorized-routine-send)).
- `Gaps` lists one item per documenting page: the page link and up to three of the main gap names on that page, then "and n more" where needed. It includes the pages of the automation catalog task rows the project builds (P3-I1).
- A `Copilot or Cowork:` step names its capability exactly as in the capabilities used table, what it does, and the reviewer, and cites the source; it doesn't repeat the license, status, or data boundary.
- A project whose steps or catalog enhancement use Cowork has exactly one `**Cost consideration**:` line after the steps, in the wording above; other projects have none, and steps don't repeat it (P4-U2).
- About 150 to 250 words per entry, including the table but not the Gaps field or the Cost consideration line; `check_015.py content` flags entries outside that range (P3-I3).

## Other tables

| Subsection | Columns |
|---|---|
| Capabilities used | Capability · Used for · License or billing · Status · Data boundary · Source |
| Catalog task enhancements | Task · Building project · Enhancement · Reviewing role |
| Acknowledged items | Item · Likely mechanism · Copilot or Cowork enhancement · Relevance |
| Content work | Item · Drafting capability · Reviewer and owner |
| Microsoft product gaps | Gap · Affected projects · Workaround · Tracking |
| Retired projects | Id · Date · Reason · Merged into |

The acknowledged items subsection opens with one sentence naming the enterprise automation the page assumes, including examples that no documented gap points to; only items an inventory row points to are rows.

Fields follow [data-model.md](../data-model.md). Catalog enhancements, acknowledged items, and content work rows name capabilities exactly as in the capabilities used table, with a reviewing role, and follow the review and approval rules as steps do. A catalog enhancements row counts as part of its building project, whose entry carries the Cost consideration line when it uses Cowork, and any pre-authorized routine send record (P3-U1, P4-U2). An item appearing on several pages takes one row linking every page (FR-020, FR-021).

## Content rules

- No prices, rates, or commercial terms (FR-017).
- The page never names GitHub Copilot and proposes no out-of-scope Copilot product (FR-009, research R4).
- Every capability claim carries a source id; preview claims carry "preview" and a date; planned claims carry "planned", the announcement source, the date checked, and a released fallback (FR-005).
- Scheduled runs always name the product, "Cowork scheduled prompt" or "Copilot Chat scheduled prompt", never a bare "scheduled task"; the rename is noted once, with the drafts-only rule, as "being renamed Copilot Chat scheduled tasks" (P4-I1).
- Glossary names; owner, delivery, and reviewing roles are glossary roles. A `Person:` step may also name another actor that a North Star page names, for example the site owner, with a link to that page (P4-I3). "The organization's choice" marks optional examples (FR-006).
- Links are relative; the gap inventory isn't linked from `docs/`.
