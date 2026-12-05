# Contract: Records, sources, guidance, and links

**Feature**: [015-engineering-projects](../spec.md)

Everything outside the new page that the feature changes (FR-015, FR-016, FR-023). Section pages change only by one link each; their Deferred entries, limitations, and gap statements stay unchanged (FR-016).

## Decision log (`docs/12-appendix/decision-log.md`)

### DR-143 – Engineering project portfolio

- **Status**: accepted
- **Date**: the implementation date
- **Context**: Sections 01 to 11 document about 770 gaps (snapshot 2026-12-03), and section 10 turns assessment gaps into roadmap items, but no page lists the engineering work needed to run Copilot and Cowork at scale, or how Copilot and Cowork themselves can help.
- **Options considered**: a page in section 10, a page in section 11 next to the automation catalog, a new section 13, or an interim appendix page.
- **Decision**, in short paragraphs or bullets:
  - an interim appendix page, `engineering-projects.md`, owned by the enterprise architect; moving it into a section later is a new decision;
  - "North Star default, adjustable": organizations take on the projects whose gaps their maturity assessment finds; stage criteria are unchanged;
  - gap sources, the per-clause engineering test, and the snapshot gap inventory;
  - one project per fundable build outcome, built once for the organization, extended for business units, with regional instances where residency requires; only existing architecture components;
  - the three classes ("Copilot or Cowork", "Combined", "Automation only") derived from labeled work steps; custom-engine agents and Work IQ API callers count as tools;
  - own account only, with the Microsoft 365 Admin agent read-only under an admin's own roles; no admin roles or tenant, license, or access changes by Copilot or Cowork; group-level data only; review before output is sent, published, or used; scheduled runs allowed, with pre-authorized routine sends bounded to Low-tier scenarios, fixed internal recipients, group-level content, and content that isn't itself a decision record, each recorded with its decision use, an owner, a rationale, and an expiry at the next quarterly review;
  - a capabilities used table stating each capability's license, status, and data boundary once; acknowledged items (inclusive, relevance to be judged, traced to the gap inventory), content work, Microsoft product gaps that block or limit a project, and catalog task enhancements, each naming the project that builds the task's automation;
  - projects that no gate criterion needs are placed at the stage their source page names, or Scale, with gate criterion "none", planned after the items their stage's gate needs and never enabling a capability ahead of its controls; this extends DR-110's rule that roadmap items tie to gate criteria;
  - success measures: an existing KPI or exit criterion where one fits, otherwise a labeled completion check; no new KPIs;
  - ids never reused; retired projects listed.
- **Consequences**: the validator checks the page like a section page and enforces the portfolio rules (P1 to P10); contributors state in pull requests whether gap changes affect the page; the quarterly review re-checks preview and planned claims, product gaps, and pre-authorized routine sends.
- **Affects**: 10-roadmap-maturity, 11-continuous-evaluation, 12-appendix, D-12-01, D-12-02, D-12-03
- **Sources**: [S-001], [S-021], [S-487], [S-538], and the new capability sources the page cites.

### DR-110 amendment line

After DR-110's Sources line: `- **Amended by**: DR-143 (<date>)`. DR-110's decision text is unchanged.

## Source register (`docs/12-appendix/source-register.md`)

New rows from S-566, only for sources the page cites ([research R3](../research.md#r3-copilot-and-cowork-capabilities-for-work-steps)), each with title, URL, the retrieval date, status (`verified` or `preview`), "Used in" `12`, and a note with the page date and the facts relied on. Each id is assigned on first citation, recorded in the session source map, and never changed; hand-written page text and DR-143 cite new sources by key until the generator resolves them (P5-U1). Candidates:

| Candidate | URL |
|---|---|
| Scheduled prompts | https://learn.microsoft.com/en-us/copilot/manage/scheduled-prompts |
| Researcher agent | https://learn.microsoft.com/en-us/copilot/manage/researcher-agent |
| Get started with Analyst | https://support.microsoft.com/en-us/microsoft-365-copilot/get-started-with-analyst-in-microsoft-365-copilot |
| Get started with Copilot Notebooks | https://support.microsoft.com/en-us/microsoft-365-copilot/get-started-with-microsoft-365-copilot-notebooks |
| Microsoft 365 Admin agent | https://learn.microsoft.com/en-us/copilot/manage/copilot-ai-admin-agent |
| Access Planner Agent | https://support.microsoft.com/en-us/planner/copilot/access-planner-agent |
| Facilitator in Teams | https://learn.microsoft.com/en-us/microsoftteams/facilitator-teams |
| Get started with Copilot in Excel | https://support.microsoft.com/en-us/excel/copilot/get-started-with-copilot-in-excel |
| Draft and add content with Copilot in Word | https://support.microsoft.com/en-us/word/copilot/draft-and-add-content-with-copilot-in-word |
| Add knowledge sources in Agent Builder | https://learn.microsoft.com/en-us/plugins/agent-builder-add-knowledge |

Existing rows whose facts the page relies on (S-006, S-021, S-538 for Cowork scheduled prompts and pre-authorization; S-498; S-487) get "12" added to "Used in" and, where the note lacks the fact, a note update with the 2026 re-check date. Each URL is fetched again at implementation; a changed page updates the claim.

## Glossary (`docs/12-appendix/glossary.md`)

New term rows, `[S-001]` as source, each a North Star term:

| Term | Definition (short) |
|---|---|
| Engineering project | One fundable build outcome, owned by one workstream and built once for the organization, that closes documented gaps; listed with an `EP-nn` id on the engineering projects page |
| Applicability class | How Copilot or Cowork applies to an engineering project: Copilot or Cowork, Combined, or Automation only, derived from its work steps |
| Work step | One of a project's three to six main steps, labeled Copilot or Cowork, Tool, or Person |
| Acknowledged item | A gap that automation an enterprise already runs might close, listed with its likely mechanism and a relevance mark instead of a project |
| Content work item | A gap closed by writing content, such as a template or runbook, that Copilot or Cowork can draft for a named reviewer |
| Catalog task enhancement | An optional Copilot or Cowork addition to an automation catalog task; the task stays in the catalog |
| Microsoft product gap | Something Microsoft doesn't document or provide that blocks or limits an engineering project, with its workaround |
| Completion check | An observable done condition used as an engineering project's success measure when no KPI or exit criterion fits |
| Pre-authorized routine send | The single exception to the review rule: a send in a Low-tier Cowork scheduled prompt to a fixed internal list, with group-level content, recorded with its decision use, owner, rationale, and expiry at the next quarterly review |

## Revalidation checklist (`docs/12-appendix/revalidation-checklist.md`)

A new section, `## Engineering projects items`, with "Pages to update: `[Engineering projects](./engineering-projects.md)`" and checkbox items for:
- preview claims and their dates;
- planned claims: still announced, released, slipped, or withdrawn (S-487);
- Microsoft product gaps: still open, or closed by a Microsoft change;
- pre-authorized routine sends: still within the bounds;
- acknowledged items still marked "relevance to be judged": judge each as relevant or not relevant (FR-008; P4-G2);
- renames: Copilot Notebooks to Copilot Workspaces, Copilot Chat scheduled prompts to Copilot Chat scheduled tasks.

## Contributing guide (`docs/contributing.md`)

Under "Commits and pull requests", one rule (FR-023): a pull request that adds, changes, or removes a Deferred detail entry, a known limitation, or a manual procedure states in its description whether it affects the `[engineering projects page](./12-appendix/engineering-projects.md)`, and updates the page in the same pull request if it does. The follow-up topics list gets no new entry.

## Documentation home (`docs/README.md`)

- Sections table, 12 Appendix row: add "engineering projects" to the purpose list.
- Appendix pages line: add `[engineering projects](./12-appendix/engineering-projects.md)`.
- "Where each requested topic lives": add the row "Engineering projects to run Copilot and Cowork at scale | `[12 Appendix](./12-appendix/engineering-projects.md)`".

## Section pages: one link each

Under `## Related sections`, one bullet linking `../12-appendix/engineering-projects.md` on:
- `docs/10-roadmap-maturity/roadmap-planning.md`;
- `docs/10-roadmap-maturity/maturity-assessment.md`;
- `docs/11-continuous-evaluation/automation-catalog.md`.

Their `last-reviewed` dates don't change, since the content doesn't.

## Diagram index (`docs/12-appendix/diagram-index.md`)

Three rows at the end, section "12": D-12-01 and D-12-02 "inline"; D-12-03 `docs/12-appendix/diagrams/engineering-projects.drawio.svg`.

## Icon register (`docs/12-appendix/icon-register.md`)

Only if D-12-03 shows a product without a row: a new row with the next number, its name and variants, icon file, source, and kind, following DR-141. The icon sheet is regenerated if a row is added.

## Unchanged

The constitution, the traceability view (engineering projects aren't architecture components), section text other than the three links, the root README, and the README banner.
