# Feature Specification: Engineering Projects

**Feature Branch**: `015-engineering-projects`

**Created**: 2026-12-01

**Status**: Draft

**Input**: User description: "What engineering projects can you identify based on the North Star and the gaps identified in the adoption framework? Can we use Copilot/Cowork for some of these engineering gaps to automate some of these processes? Write down how COpilot or Cowork could be applied to address these gaps. If Copilot or Cowork cannot be used then highlight why and suggest alternative approaches. Often Copilot and Cowork can also not be used on its own which is fine as well, so document how they can be combined with other tools or processes to achieve the desired outcome. Things which are usually already automated in an enterprise should be noted as such and just be acknowledged. Additional Copilot or Cowork integration should be mentioned if possible though. Create a single doc which captures all potential engineering projects which we would work on to enable the Copilot integration at scale."

## Context

Sections 01 to 11 of the North Star describe what to build and run for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork. The adoption framework in section 10 then turns each unmet exit criterion into an owned roadmap item:

- **Stage criteria** sets about 50 exit criteria across five maturity stages: Foundation, Controlled pilot, Production, Scale, and Agentic enterprise.
- **The maturity assessment** marks each criterion as met, not met, or not applicable. Every gap gets an owner, a producing page, and a roadmap item.
- **Roadmap planning** assigns each roadmap item to one of five workstreams, each with an owner role:

  | Workstream | Owner role |
  |---|---|
  | Licensing and cost | cost owner |
  | Governance and extensibility | platform owner |
  | Security and compliance | security and compliance reviewer |
  | Integration | enterprise architect |
  | Adoption, measurement, and continuous evaluation | program lead |

  Each item records a capability or control, the gate criterion it serves, an owner, a horizon, its dependencies, and a status.

What the North Star doesn't have is one place that lists the engineering work an organization must do to run the program at scale. Across sections 01 to 11, an extraction on 2026-12-03 found 772 documented items that may point to such work, each counted once under its primary source type:

| Gap source | Items | Notes |
|---|---|---|
| Known-limitation bullets | 326 | Many say Microsoft doesn't document an API, setting, or limit. |
| Section 10 exit criterion clause fragments | 142 | About 100 whole clauses once fragments are merged. |
| "Not documented or not available" statements | 91 | Outside the known limitations. |
| Deferred detail entries for the organization-specific annex | 61 | Excluded from the portfolio. |
| Mentions of manual procedures | 56 | |
| Components left to "the organization's choice" | 55 | For example the consolidated measurement data store, the evidence pack store, the assessment and roadmap tools, and the ITSM tool. |
| Other Deferred detail entries | 41 | Most are templates and runbooks. A few are engineering work: registry export automation, per-business-unit spending policy change automation, chargeback rate cards, per-service credit benchmarks, pay-as-you-go meter-level forecasting, and support cost allocation for extensions. |
| **Total** | **772** | About 730 after the clause fragments are merged. The earlier estimate of about 830 (2026-12-01) counted overlapping pattern matches more than once. |

The section 11 **Automation catalog** already covers eight recurring program tasks:

- message center intake;
- the monthly inactivity check and licensing group changes;
- license review notices;
- the monthly re-enablement record;
- source snapshots and the restricted load step;
- the KPI extract;
- evidence pack assembly;
- showback.

For each task, the catalog records the trigger, owner, Microsoft API and its status, data protection, manual procedure, and the stage from which the task is automated. The catalog's defaults:

- Each task starts as a manual procedure.
- Beta and preview APIs are allowed only with a fallback.
- Each automation runs as its own managed identity.

The page that introduces a task stays its home.

Scope follows DR-003 and DR-139:

- **In scope**: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork for work or school accounts.
- **Out of scope**: Copilot Studio, GitHub Copilot, Microsoft Security Copilot, and Copilot in Dynamics 365 and Power Platform. A request to bring one of them in follows the section 04 exception path.

Constitution Principle I names Microsoft 365, Entra, Purview, Azure, and Power Platform as the capabilities that realize a design, so those services may be combined with Copilot and Cowork.

## Clarifications

### Session 2026-12-01

- Q: Where does the single engineering projects page live? → A: In the appendix, for now: `docs/12-appendix/engineering-projects.md`. The placement is interim and recorded in the decision record; moving the page into a section later is a new decision.
- Q: How does the page treat GitHub Copilot? → A: The page doesn't name it at all. DR-139 keeps it out of scope, and the page proposes no code-writing tool.
- Q: How are content-only gaps (templates, runbooks, agendas) handled? → A: They don't become projects. They are listed in one table of content work that Copilot or Cowork can draft, with the drafting capability and the role that reviews it.
- Q: How many engineering projects should the portfolio hold, meaning how big is one project? → A: About 15 to 25 projects, one per coherent, fundable build outcome that one workstream owns; gaps closed by the same build outcome are grouped into one project.
- Q: Is the portfolio a recommended default every organization works through, or a catalog each organization picks from? → A: A North Star default, adjustable: an organization takes on the projects whose gaps its maturity assessment finds; the section 10 stage criteria stay unchanged, and gates advance on evidence, not on finished projects.
- Q: Should the page also list Microsoft product gaps (things Microsoft doesn't document or provide), or keep them only in the gap inventory? → A: The page lists only the product gaps that block or limit a project, in one short table with the affected project, the interim workaround or manual procedure, and a link to section 11 change intake; all others stay in the gap inventory.
- Q: Where the North Star leaves a tool to the organization's choice, should the page name specific Microsoft services for combined projects? → A: Yes, as cited optional examples marked "the organization's choice", as section 08 does for Azure Logic Apps and Power Automate; the firm North Star defaults (for example Microsoft Graph, Microsoft Entra ID, Microsoft Purview, Microsoft Agent 365) stay as they are.
- Q: How should the effort sizes be defined? → A: As a relative T-shirt size, S, M, L, or XL, with no further definition; the organization interprets the sizes.

### Session 2026-12-02

- Q: Does every documented item found in sections 01 to 11 (about 830) need its own row and disposition in the gap inventory? → A: Yes. Every item gets a row with its page link; clear groups may take their disposition from a stated rule (for example, a purely informational limitation that implies no work is excluded), and each rule is recorded with the number of rows it covers.
- Q: When Copilot or Cowork does part of a program process, whose account does it run under? → A: Only the accountable person's own account, with that person's permissions, licenses, and Conditional Access; no shared or service accounts are licensed for Copilot or Cowork, and unattended steps stay with an automation that runs as its own managed identity.
- Q: When a project builds a Copilot or Cowork extension for a program process, which governance route does it follow? → A: The normal section 06 route (release pipeline, catalog, governance record), with the risk tier set by the section 04 criteria; personal skills and other user-managed extensions aren't used for program processes.
- Q: When a project or content work item covers a gap that a section page lists under Deferred detail, should that section page change? → A: No. The Deferred entries stay unchanged, because the gap stays open until the organization builds the project; the new page links to each gap's source page, one way only.
- Q: Should Copilot and Cowork applicability be shown only as one overall answer per project, or also for each project's main work steps? → A: Both. Each project keeps one overall class for the tables and diagrams and lists three to six main work steps, each saying who does it: Copilot or Cowork with a reviewer, another tool, or a person; a step Copilot or Cowork can't do gives the reason and an alternative.
- Q: May the page propose Copilot or Cowork capabilities that Microsoft has announced but not yet released? → A: Yes, in work steps, labeled "planned" with the announcement source (for example the Microsoft 365 roadmap or a Message center post), the date checked, and a released fallback; section 11 change intake tracks each one, and a project whose class depends on a planned step shows its class as "(planned)".
- Q: At what point must the named person review the output of a Copilot or Cowork step? → A: Before any output is sent, published, or used in a decision; any Cowork action that sends, shares, or changes something needs the person's approval first.
- Q: When a project serves exit criteria at more than one stage, at which single stage is it placed? → A: At the earliest stage whose gate needs it; the later gate criteria it also serves are listed in its entry.
- Q: When program roles use Cowork in a project's work steps, which spending policy covers the Copilot Credits it consumes? → A: The person's existing spending policy; no program policy is added, because Microsoft applies one policy per user and service. Each project with a Cowork step notes it, without figures, for the cost owner's section 03 forecast.
- Q: Who owns the engineering projects page, and what triggers a review of it? → A: The enterprise architect owns it. It is reviewed at each quarterly compliance review with the revalidation checklist, and updated when section 11 change intake records a change affecting a project or a section page adds or closes a gap.
- Q: Can an engineering project consist only of steps people do by hand, and if so, which class does it get? → A: No. Every project has at least one step done by Copilot, Cowork, or another tool, and "with human review" needs at least one Copilot or Cowork step; work done only by people is recorded in the gap inventory as content work or excluded. Projects without any Copilot or Cowork step are valid: they rely fully on automation with other tools and are classed "not applicable".
- Q: What test decides that a section 10 exit criterion needs engineering? → A: The test is applied per clause: a clause needs engineering when its evidence needs something built or integrated (a data store or pipeline, an automation, an integration, an extension, a report, or a test setup) beyond admin settings, policies, and documents; the gap inventory records the judgment for each clause.
- Q: How should the 15 to 25 project entries be laid out on the single page? → A: A portfolio summary table first (id, name, workstream, stage, effort, class), then one heading per project, grouped by stage, with a short field table and a numbered list of work steps; about 150 to 250 words per project.
- Q: After this feature ships, how will the page's owner learn that a section page has added or closed a gap? → A: The gap inventory stays a dated snapshot. `docs/contributing.md` gains a rule: a pull request that adds, changes, or removes a Deferred detail entry, a known limitation, or a manual procedure states whether it affects the engineering projects page, and updates the page if it does.
- Q: When a later update closes, merges, or drops a project, what happens to its id? → A: Ids are never reused or renumbered. The project leaves the summary table and entries and goes into a short "Retired projects" table with its id, date, reason, and the id it merged into, if any; new projects take the next free number.
- Q: From the Scale stage, when a business unit's assessment finds a gap that a project closes, does the unit build its own copy, or does the organization build it once? → A: The organization builds it once as a shared capability; the unit's gap maps to the same project id, which the owning workstream extends for that unit (for example by onboarding its data or groups) instead of the unit building a copy.
- Q: Should the three applicability classes keep their names or be renamed so each says who does the work? → A: Renamed to "Copilot or Cowork" (Copilot or Cowork plus people), "Combined" (Copilot or Cowork plus other tools), and "Automation only" (other tools, no Copilot or Cowork), formerly "with human review", "combined", and "not applicable"; review stays required for every Copilot or Cowork step in every class.
- Q: Should the page have exactly the two required diagrams, or more? → A: Three: D-12-01, a generic portfolio map of projects on a stage-by-workstream grid with class marks and no dependency arrows; D-12-02, a separate generic dependency diagram; and D-12-03, a product-specific diagram with one lane per workstream, each project a box with the icons of the Microsoft products it combines with Copilot and Cowork.
- Q: For the eight tasks already in the section 11 automation catalog, should the page propose Copilot or Cowork enhancements on top of the existing automation? → A: Yes, in one short table: each task linked to the catalog and its home page, with an optional Copilot or Cowork enhancement, its source, and its reviewing role, or "none"; triggers, APIs, and manual procedures stay in the catalog.
- Q: Does the 15 to 25 project range still apply after later updates retire, merge, or add projects? → A: The range is dropped, at first publication and afterwards; the number of projects follows from the one-build-outcome-per-project rule alone.
- Q: May a Copilot or Cowork step read per-person data, or only group-level data? → A: Group-level data only. Copilot or Cowork steps never read row-level or per-user extracts, user-detail reports, or raw audit exports; those stay with the section 09 restricted load step, an automation with its own managed identity.
- Q: Should the documentation validator permanently check the portfolio's own rules? → A: Yes. The validator gains portfolio checks: unique, never-reused ids across the summary and Retired projects tables; summary rows matching the project entries; every required field present; each project's class matching its work steps; and dependencies that point to existing projects without cycles. Each work step starts with a fixed label: "Copilot or Cowork:", "Tool:", or "Person:".
- Q: When a work step uses a custom-engine agent or the Work IQ API, does it count as "Copilot or Cowork" or as "Tool"? → A: As "Tool". "Copilot or Cowork" covers only work that runs on Microsoft's Copilot or Cowork orchestration: Copilot Chat, Microsoft's agents, Agent Builder and declarative agents, and Cowork with its skills, plugins, and connectors.
- Q: Which gaps count as usually already automated in an enterprise, and so go in the acknowledged items table? → A: All candidates, for now: there is no fixed list and no filtering. Every gap that existing enterprise automation might close is listed with its likely mechanism and an optional Copilot or Cowork enhancement, and each row is marked "relevance to be judged" for a later review.
- Q: When the same gap appears on several section pages, should the page's tables show it once or once per page? → A: Once: one row per distinct item, linking every page where it appears; the gap inventory keeps one row per occurrence and maps each to that table row.

### Session 2026-12-03

- Q: Where does a project go when no section 10 gate criterion needs it? → A: At the stage its source page names for the work (for example the automation catalog's "automated from" stage), or Scale if none is named; its gate criterion reads "none", and its success measure comes from a section 09 KPI.
- Q: Should each project entry state its own security and compliance points, or does one shared section cover all projects? → A: Both. The page's shared "Security, governance, and measurement implications" section holds the common rules, and each project adds one "Security and compliance" field naming its identities (person or managed identity), the most sensitive data it touches (label or data class), and its audit evidence.
- Q: When a project stores data and the organization has regions with data residency requirements, does "built once" still mean a single store? → A: No. It stays one project with one design and one id; where a region's residency rules require it, the project deploys a regional instance, and only group-level results are combined centrally. The entry states whether the project stores data and so may need regional instances.
- Q: Must a project's owner always be its workstream's owner, or may it be another role? → A: The owner defaults to the workstream owner; a different glossary role may deliver the project when a North Star page assigns that work to it, cited in the entry, and the workstream owner stays accountable.
- Q: Which values can an acknowledged item's relevance mark take after the later review, and what happens to rows judged not relevant? → A: Three fixed values, "relevance to be judged", "relevant", and "not relevant"; judged rows stay in the table with their mark.
- Q: May a project introduce a new architecture component, or must every project build or extend the seven existing section 02 components? → A: Every project builds or extends one or more of the seven existing components, named in a "Component" field; no project introduces a new component.
- Q: What is a project's success measure when no existing section 09 KPI or section 10 exit criterion fits it? → A: A "completion check", labeled as such: an observable done condition, for example "manual procedure replaced, runs each cycle, fallback tested". An existing KPI or exit criterion is used wherever one fits, and the page never defines new KPIs.
- Q (planning decision 2026-12-03): May a project use a Cowork scheduled task or a Copilot Chat scheduled prompt for an unattended step under the accountable person's own account? → A: Yes, including pre-authorized actions for low-risk routine sends, recorded per project. Microsoft Learn documents that Cowork scheduled tasks run unattended as the user who created them and can have actions pre-authorized, and that Copilot Chat scheduled prompts run unattended with approval only as prompt wording (checked 2026-12-03). A routine send counts as low-risk only when the Cowork scenario is Low tier under the section 04 criteria, the recipients are a fixed internal list named in the project, the content is group-level, and the action changes no shared system, tenant configuration, license, or access and doesn't feed a decision. Copilot Chat scheduled prompts produce drafts only.
- Q (analysis decision 2026-12-03, K1): May a work step use the Microsoft 365 Admin agent for read-only questions and summaries under an admin's own account? → A: Yes, read-only only: questions and summaries under the signed-in admin's own roles, never proposing or confirming a change; FR-010 and the admin-roles edge case say so.
- Q (analysis decision 2026-12-03, C1): Should the spec require every pre-authorized routine send to record an owner, a rationale, and an expiry? → A: Yes: the owner is the accountable person whose account runs the scheduled task, the rationale is one sentence, and the expiry is the next quarterly compliance review, where it is renewed or removed (constitution Principle IV).
- Q (analysis decision 2026-12-03, U1): How should each step's Copilot or Cowork facts fit within the 150 to 250 words of an entry? → A: A capabilities used table states each capability's license or billing, status, and data boundary once, with its source; each step names the capability, what it does, and the reviewer, and cites the source.
- Q (analysis decision 2026-12-03, G1): Must every automation catalog task name the project that builds its automation? → A: Yes. Each catalog enhancements row names its building project; the monthly inactivity check with licensing group changes and the license review notices, which no project owning their data builds, go into a license lifecycle automation project (Licensing and cost, from Scale).
- Q (analysis decision 2026-12-03, U2): What should a project's Gaps field list? → A: One item per documenting page: the page link and up to three of its main gap names, then "and n more" where needed; the gap inventory holds the full mapping.
- Q (analysis decision 2026-12-03, I1): Should "a project depends only on projects at the same or an earlier stage" be a spec rule checked by the validator? → A: Yes, in FR-013, SC-010, the data model, and validator check P7, with a negative test.
- Q (analysis decision 2026-12-03, I2): What happens to an example of existing enterprise automation that no documented gap points to? → A: It isn't a row of the acknowledged items table; it's named only in the page's statement of assumed enterprise automation, so every row stays traceable to the gap inventory.
- Q (analysis decision 2026-12-03, I3): Should D-12-03 show every Microsoft product a project uses? → A: Up to three per project: the products its steps rely on most, always including Copilot or Cowork when a step uses them; the others are named in the diagram's Description.
- Q (analysis decision 2026-12-03, A1): How is a planned step counted when deciding the "(planned)" mark? → A: It's replaced by its released fallback's label (a manual procedure counts as Person); "(planned)" is added when that class differs, and the fallback version must keep at least one Copilot or Cowork or Tool step.
- Q (analysis decision 2026-12-03, A2): How should FR-007's example reason about unattended work be worded? → A: "the work needs deterministic processing, data movement, or a system identity", noting that unattended work that only drafts or prepares can use a Cowork scheduled task or a Copilot Chat scheduled prompt.
- Q (analysis decision 2026-12-03, T1): Which name does the review exception use? → A: "Pre-authorized routine send" everywhere, with a ninth glossary term.
- Q (analysis decision 2026-12-03, I4): Should the spec's inventory figures follow the extraction? → A: Yes: 772 items on 2026-12-03 by primary source type, about 730 after merging clause fragments, with a note that the earlier pattern counts overlapped.
- Q (analysis decision 2026-12-03, G2): Should a check verify that each table row links every page its inventory rows come from? → A: Yes, in the session check `check_015.py inventory`, for table rows and for project Gaps fields.

### Session 2026-12-04

- Q (analysis decision 2026-12-04, I1): Where do the hand-written subsections "how the portfolio is built" and "classes and work steps" go? → A: Before `### Engineering projects: capabilities used`, where the generated region starts; the generator refuses to run if either lies inside its region.
- Q (analysis decision 2026-12-04, A1): What does "doesn't feed a decision" mean for a pre-authorized routine send, given that showback goes to the monthly cost review, where decisions are recorded? → A: The bound is narrowed: the send isn't itself a decision record, and recipients who use its content in a decision review it first in the forum that decides, for example the section 03 monthly cost review for showback. The showback catalog enhancement keeps its pre-authorized routine send, recorded in its building project's Security and compliance field.
- Q (analysis decision 2026-12-04, I2): Which capabilities does the capabilities used table cover? → A: Every capability the page names, in a work step or in the catalog enhancements, acknowledged items, or content work tables; a row is unused only when none of them names it.
- Q (analysis decision 2026-12-04, T1): How does the page name scheduled runs, now that Microsoft is renaming Copilot Chat scheduled prompts to scheduled tasks? → A: Always with the product, "Cowork scheduled task" or "Copilot Chat scheduled prompt", never a bare "scheduled task"; the rename is noted once with the drafts-only rule, and the session check flags a bare use.
- Q (analysis decision 2026-12-04, I3): Does an acknowledged item need a related North Star page apart from its own page links? → A: No. The item's links to every page where it appears are its related North Star pages; there is no separate field.
- Q (analysis decision 2026-12-04, G1): Must every FR-014 portfolio check have a negative test? → A: Yes. N13 (Component outside the glossary), N14 (inactive building project), and N15 (two work steps) join N1 to N12, and SC-021 lists every check.
- Q (analysis decision 2026-12-04, U1): Where is a pre-authorized routine send recorded? → A: Its full record (recipients, Low tier, group-level content, owner, rationale, and expiry) appears once, in the project's Security and compliance field, in one format; the work step names only the send and its recipients.
- Q (analysis decision 2026-12-04, I6): Where does the portfolio summary table sit? → A: It opens the project listing, after the subsections on how the portfolio is built, classes and work steps, and capabilities used; FR-013 says so, and the page contract's order stays.
- Q (analysis decision 2026-12-04, P3-I1): How do gaps closed by an automation catalog task count for the project that builds the task's automation? → A: The rows keep the disposition "automation catalog task" with the task as target; the checks follow each one through the catalog table to the task's building project, so it counts as pointing to that project (SC-001), and the project's Gaps field links its page (SC-023).
- Q (analysis decision 2026-12-04, P3-A1): How is the forum rule of a pre-authorized routine send made checkable? → A: Its record names a decision use: "none", or the forum, linked, that reviews the content before deciding, for example the section 03 monthly cost review for showback.
- Q (analysis decision 2026-12-04, P3-I2): Does a Copilot or Cowork step name its prerequisite? → A: No. It names its capability, what it does, its reviewer, and its source; the prerequisite is in the capabilities used table, in FR-004 and the Applicability class entity as in FR-005.
- Q (analysis decision 2026-12-04, P3-I3): Do the 150 to 250 words per entry include the Gaps field? → A: No. The budget counts the entry without its Gaps field, and the session check flags entries outside it, which are fixed before commit.
- Q (analysis decision 2026-12-04, P3-U1): Do the rules for Copilot or Cowork steps apply to table rows that name a capability? → A: Yes. A catalog enhancement counts as part of its building project, whose entry carries the Cowork cost consideration and any pre-authorized routine send record; the review and approval rules and their checks apply to every catalog enhancements, acknowledged items, or content work row that names a Copilot or Cowork capability; and acknowledged item enhancements name a reviewing role.
- Q (analysis decision 2026-12-04, P3-D1): Which user story holds the reader scenario for automation catalog tasks? → A: US3, which delivers the catalog task enhancements table; the page's method subsection links the catalog and that table without listing the tasks.
- Q (analysis decision 2026-12-04, P3-U2): Should FR-014 list the relevance-mark and content checks the validator enforces? → A: Yes: a wrong relevance mark, and the page naming GitHub Copilot or stating a price, both also in SC-021.
- Q (analysis decision 2026-12-04, P4-U1): How does the page look before its four tables are complete? → A: The generator writes each of the catalog task enhancements, acknowledged items, content work, and Microsoft product gaps tables only once every row in its source file is complete, and leaves the subsection out until then; the validator's table checks run only when the table is present, and the final validation requires all four.
- Q (analysis decision 2026-12-04, P4-U2): Where does a project's Cowork cost consideration go? → A: In one line after its work steps, "**Cost consideration**:", present exactly when a step or the project's catalog enhancement uses Cowork; steps don't repeat it, and it doesn't count toward the entry's words.
- Q (analysis decision 2026-12-04, P4-A1): Which disposition does an exit criterion clause that needs engineering take when an automation catalog task automates it? → A: "project", with the task's building project as target; such clauses never take "automation catalog task", so SC-002 holds.
- Q (analysis decision 2026-12-04, P4-G1): How do the diagrams stay in agreement with the entries after the feature? → A: Validator check P10 requires D-12-01 to show every active id exactly once and D-12-02's arrows to equal the dependencies between projects, with negative test N16; after the feature, the whole page is maintained by hand.
- Q (analysis decision 2026-12-04, P4-I1): How is the rename of Copilot Chat scheduled prompts worded on the page? → A: "being renamed Copilot Chat scheduled tasks", so the product name stays attached and the check for a bare "scheduled task" stays strict.
- Q (analysis decision 2026-12-04, P4-I2): Should FR-014 and SC-021 list the value checks for Workstream, Stage, Effort, Class, and Owner? → A: Yes.
- Q (analysis decision 2026-12-04, P4-G2): What triggers the owner's review of the acknowledged items' relevance? → A: The revalidation checklist gains an item for acknowledged items still marked "relevance to be judged", reviewed at each quarterly compliance review.
- Q (analysis decision 2026-12-04, P4-I3): Who may a Person step name? → A: A glossary role, or another actor that a North Star page names, for example the site owner, with a link to that page; owner, delivery, and reviewing roles stay glossary roles.
- Q (implementation decision 2026-12-05): Which name does the page use for Cowork's recurring runs? → A: "Cowork scheduled prompt", Microsoft's current name on the Cowork page (S-538, dated 2026-11-25, managed from the Automations page, up to 25 per user), with "Copilot Chat scheduled prompt" for Copilot Chat. This replaces "Cowork scheduled task" from analysis decision T1; the product name is still always attached.
- Q (analysis decision 2026-12-04, P5-C1): How do the three diagrams reference DR-143, as the constitution requires of decision records? → A: Each diagram's Sources line starts with `North Star design ([decision log](./decision-log.md), DR-143)`, as existing diagrams cite their decisions; D-12-03 keeps its icon and capability sources after it, and the session check fails a diagram without it.
- Q (analysis decision 2026-12-04, P5-U1): How do new source ids stay stable, and how does hand-written text cite new sources? → A: The generator gives each new source key the next free id from S-566 in first-citation order, records it in the session source map, and never changes it; it resolves source keys anywhere on the page and in DR-143's entry, so hand-written text cites new sources by key.
- Q (analysis decision 2026-12-04, P5-G1): Should the validator check that each summary Id links to its entry? → A: Yes. Check P2 fails when a summary link's target isn't the GitHub slug of its entry heading, with negative test N17.
- Q (analysis decision 2026-12-04, P5-I1): What does the license edge case say about the prerequisite? → A: The capabilities used table states it, and the project's Cost consideration line marks Cowork use.
- Q (analysis decision 2026-12-04, P5-G2): How are task checkmarks and T002's research update committed? → A: Each task marks itself done before its commit, which stages `tasks.md`; tasks without their own commit go into the next commit; T006 also stages `research.md` if T002 changed it.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See the engineering portfolio traced to its gaps (Priority: P1)

An enterprise architect or platform owner opens one page and sees every engineering project needed to run Copilot and Cowork at scale. Each project shows the documented gaps it closes, its workstream, owner, stage, and dependencies.

**Why this priority**: This is the deliverable the user asked for. Without a complete, traceable portfolio, nothing else on the page has a basis.

**Independent Test**: Take ten gaps at random from the gap inventory that are classified as engineering. Each one must appear on a project or be listed with another recorded disposition, and every project must link at least one gap.

**Acceptance Scenarios**:

1. **Given** the engineering projects page, **When** a reader looks up any project, **Then** they find:
   - its id and name;
   - the gaps it closes, as one linked item per documenting page;
   - its outcome, the architecture components it builds or extends, workstream, owner role, the stage and gate criterion it serves, and its dependencies;
   - its relative effort and success measure;
   - its main work steps and its overall applicability class;
   - its security and compliance field: identities, most sensitive data, and audit evidence.
2. **Given** a section 10 exit criterion clause that needs engineering under the FR-002 test, **When** a reader searches the page, **Then** they find the project that produces its evidence, or an acknowledged item that covers it.

---

### User Story 2 - Know how Copilot or Cowork applies to each project (Priority: P1)

A program lead or platform owner reads, for each project, one of three answers:

- **Copilot or Cowork**: Copilot or Cowork does the work, with people reviewing and deciding.
- **Combined**: Copilot or Cowork does part of the work, together with other tools or processes.
- **Automation only**: Copilot or Cowork isn't used. The project relies fully on automation with other tools, and the page says why Copilot or Cowork isn't used.

**Why this priority**: This is the second half of the request. Readers need a verified answer before they commit effort to automation.

**Independent Test**: For any project, a reader can state from the project's entry alone whether and how Copilot or Cowork applies to each main work step, which other tools are involved, and who reviews the output.

**Acceptance Scenarios**:

1. **Given** a project in the "Copilot or Cowork" class, **When** the reader reads it, **Then** each Copilot or Cowork step names:
   - the in-scope capability, for example Copilot Chat, a Microsoft agent, an Agent Builder agent, a declarative agent, or a Cowork task with a skill, plugin, or connector;
   - what the capability does in the process;
   - the human review point and the accountable role;
   - the capability's source, an official Microsoft page;

   and the capabilities used table gives the capability's license or billing, status, and data boundary once, with its source and verification date (FR-005).
2. **Given** a project in the "Combined" class, **When** the reader reads it, **Then** the page names the other tools or processes and splits the work:
   - the other tool provides, for example, the trigger, schedule, data movement, system of record, or deterministic action;
   - Copilot or Cowork does, for example, the summarizing, drafting, assembly, or review.
3. **Given** a project in the "Automation only" class, **When** the reader reads it, **Then** the page states the reason and at least one alternative approach that names the capability realizing it.
4. **Given** a Copilot or Cowork capability that Microsoft documents only as preview, **When** the page proposes it, **Then** it is labeled preview with the verification date and has a fallback that isn't preview.
5. **Given** a Copilot or Cowork capability that Microsoft has announced but not yet released, **When** a work step proposes it, **Then** the step labels it "planned" with the announcement source, the date checked, and a released fallback, and the project's class shows "(planned)" if it depends on that step.

---

### User Story 3 - Recognize what the enterprise already automates (Priority: P2)

A platform owner sees every gap that automation an enterprise already runs might close. These items are acknowledged briefly instead of being planned again, and each is marked "relevance to be judged" so that a later review can decide which ones matter. Where Copilot or Cowork can add value on top, the page says how.

**Why this priority**: It keeps the portfolio focused on new work. It also answers the request to note existing automation and mention extra Copilot or Cowork integration.

**Independent Test**: Every acknowledged item names its likely enterprise mechanism, either a Copilot or Cowork enhancement with a source or "none", and a relevance mark. No acknowledged item also appears as a project.

**Acceptance Scenarios**:

1. **Given** a gap that existing enterprise automation might close, **When** the reader looks it up, **Then** the page shows it in the acknowledged items table with:
   - the likely mechanism;
   - a link to every North Star page where it appears;
   - an optional Copilot or Cowork enhancement with its source and reviewing role;
   - the mark "relevance to be judged".

   Examples of such automation, not a closed list: identity lifecycle, group-based licensing, ticket routing in the IT service management (ITSM) tool, security log ingestion, release pipelines, endpoint management, and automatic labeling.
2. **Given** an acknowledged item for which no Copilot or Cowork enhancement is documented, **When** the reader reads it, **Then** the entry says "none" rather than omitting the column.
3. **Given** a task in the section 11 automation catalog, **When** a reader looks for it in the catalog task enhancements table, **Then** the row links the catalog and the task's home page rather than restating the task, names the project that builds its automation, and shows an optional Copilot or Cowork enhancement with its reviewing role, or "none".

---

### User Story 4 - Sequence the projects on the roadmap (Priority: P2)

The program lead turns the projects that match the gaps found by the organization's maturity assessment into section 10 roadmap items. Projects are grouped by the stage they are placed at (FR-003) and ordered by their dependencies, so prerequisites in other workstreams start in time.

**Why this priority**: Constitution Principle V requires phased delivery with owners, dependencies, and success metrics. Sequencing lets the portfolio be acted on.

**Independent Test**: Copy any project into a section 10 roadmap item. Every field of the roadmap item is filled from the project, except the horizon and the status, which the organization sets.

**Acceptance Scenarios**:

1. **Given** the portfolio, **When** the program lead reads it, **Then** each project is placed at exactly one stage, and the dependencies between projects have no cycles.
2. **Given** a project with a dependency on a project in another workstream, **When** the program lead plans the stage, **Then** the dependency is visible both in the project entry and in the dependency diagram (D-12-02).

---

### User Story 5 - See the portfolio at a glance (Priority: P3)

Executives and architects see the portfolio in three diagrams:

- a generic portfolio map of projects on a stage-by-workstream grid, with the applicability class marked and no dependency arrows (D-12-01);
- a generic dependency diagram of the projects and the dependencies between them (D-12-02);
- a product-specific view, with one lane per workstream, that shows the Microsoft products each project combines with Copilot and Cowork, using the icons from the icon register, each project a box with up to three product icons: the products its steps rely on most, always including Copilot or Cowork when a step uses them; any others are named in the diagram's Description (D-12-03). Products named only as optional examples are marked as the organization's choice in the Legend.

**Why this priority**: Constitution Principle II requires both diagram tiers. The text tables remain the source of truth.

**Independent Test**: All three diagrams pass the validator's diagram and icon checks, read well in grayscale, and show the same project ids as the tables.

**Acceptance Scenarios**:

1. **Given** the portfolio map, **When** a reader views it, **Then** every project id appears once, at its stage and in its workstream, with its applicability class.
2. **Given** the dependency diagram, **When** a reader views it, **Then** every dependency between projects listed in the project entries appears as one arrow, and no other arrow appears.
3. **Given** the product-specific diagram, **When** a reader views it, **Then** every project id appears once, in its workstream lane, with at most three product icons, and every named Microsoft product carries the icon its register row assigns.

---

### Edge Cases

- **A Microsoft product limitation causes the gap.** Examples: no API, a beta-only API, or an undocumented limit. It isn't a project on its own. If it blocks or limits a project, it goes in the Microsoft product gaps table (FR-021). Otherwise it stays in the gap inventory only.
- **No gate criterion needs the project**, for example it only automates a manual procedure. It is placed at the stage its source page names, or Scale, with gate criterion "none" and, as its success measure, a section 09 KPI or, where none fits, a labeled completion check (FR-003). Section 10 says every roadmap item serves a stage criterion so that no capability is planned ahead of its controls; such a project is planned after the items its stage's gate needs and never enables a capability ahead of its controls, and DR-143 records this as an extension of the section 10 rule.
- **One gap needs several projects, or one project closes several gaps.** The mapping is many to many, and each pairing is listed once on the project.
- **The same gap appears on several section pages**, for example a template deferred on eight pages, or a section 02 summary of a gap from sections 03 to 11. The content work, acknowledged items, and Microsoft product gaps tables show it in one row that links every page where it appears; the gap inventory keeps one row per occurrence and maps each to that row (FR-002).
- **An automation catalog task already covers the gap.** The task isn't restated and isn't a separate project. Its automation is built by a named project: the project that owns the task's data (for example the consolidated measurement platform builds the source snapshots, the restricted load step, and the KPI extract), or a project for tasks no such project builds (license lifecycle automation for the monthly inactivity check and the license review notices). The catalog enhancements table names the building project, and any Copilot or Cowork addition to the task goes in the same row (FR-012).
- **The proposed capability needs a license or billing the persona lacks.** For example, Cowork needs usage-based billing and a spending policy. The capabilities used table states the prerequisite, and the project's Cost consideration line marks Cowork use (FR-005). A program role's Cowork use runs under the spending policy that already covers that person; no program policy is added, because Microsoft applies one policy per user and service, so program use can't be billed apart from the person's other Cowork use (FR-005).
- **A region has data residency requirements.** A project that stores data, such as the measurement data store, deploys a regional instance of the same design under the same project id, and only group-level results are combined centrally (FR-001). The residency rules themselves stay organization-specific, as section 10 defers them.
- **A business unit finds a gap that an existing project closes.** From Scale, a unit holds its own stage and runs its own assessment. Its gap maps to the same project id, and the owning workstream extends the shared project for the unit instead of the unit building a copy (FR-001).
- **A project is no longer needed**, for example because Microsoft ships a capability that closes its gaps, or it merges into another project. It leaves the summary table and entries and goes into the Retired projects table with its id, date, reason, and the id it merged into; its id is never reused, so roadmap items that copied it stay valid (FR-013).
- **An announced capability slips, changes, or is withdrawn.** The step's released fallback applies. Section 11 change intake records the change, and the step, the project's class, and its "(planned)" mark are updated.
- **The work would need admin roles or tenant-wide permissions.** Copilot or Cowork isn't proposed for it. A human admin or an automation with its own managed identity takes the action; Copilot or Cowork may prepare drafts. The one use of an admin's roles is the Microsoft 365 Admin agent, read-only: questions and summaries under the signed-in admin's own roles, never proposing or confirming a change (FR-010).
- **A project needs a new agent, plugin, skill, or connector.** It follows the section 06 route with a risk tier from the section 04 criteria (FR-022). A personal skill, even a quick one, isn't proposed for a program process.
- **The work must run unattended.** A Cowork scheduled prompt or a Copilot Chat scheduled prompt may run it under the accountable person's own account when the step drafts or prepares something, or makes a pre-authorized routine send allowed by FR-005. A step that needs a system identity, deterministic processing, admin roles, data movement, or row-level data goes to an automation that runs as its own managed identity (FR-010, FR-011), and Copilot or Cowork may assist the person before or after it.
- **A Copilot or Cowork step would send, share, or change something**, for example mail to employees or a file in the evidence pack store. The person approves the action first, and no output is sent, published, or used in a decision before the named reviewer has reviewed it (FR-005). The only exception is a pre-authorized routine send in a Low-tier Cowork scheduled prompt to a fixed internal list, with group-level content, recorded in the project (FR-005).
- **The work would process usage data about individuals.** The section 09 measurement privacy rules apply (group-level reporting), and Copilot or Cowork is never proposed to evaluate individual employees. A step that handles row-level or per-user data goes to the restricted load step; Copilot or Cowork works only on its group-level output (FR-011).
- **The gap exists only for non-commercial clouds or the organization-specific annex.** It is excluded, with one statement saying so.
- **Closing the gap needs only people's work**, with no step for Copilot, Cowork, or another tool. It isn't a project; the gap inventory records it as content work or excluded (FR-004).
- **Closing the gap is content work rather than engineering**, for example templates, runbooks, or agendas. It doesn't become a project. It goes in the content work table with the Copilot or Cowork drafting capability and the role that reviews the draft (FR-020).
- **The project would need an out-of-scope product.** The product isn't proposed, and an alternative is given. The page doesn't name GitHub Copilot (FR-009).
- **A project would need a part the architecture doesn't name**, for example a shared automation platform. It is described as part of an existing component, such as the Data and action plane or Observability, and the project names that component; no new architecture component is introduced (FR-003).
- **The organization already has a tool of the needed kind**, for example ITSM or a data platform. Where the North Star leaves the tool open, the page names a Microsoft service only as a cited optional example marked "the organization's choice" (FR-006), so the existing tool remains a valid choice.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The feature MUST deliver one documentation page, `docs/12-appendix/engineering-projects.md`, that is the single home of the engineering project portfolio. The appendix placement is interim; moving the page into a section later is a new decision. Other pages link to it and don't restate its entries. The portfolio is labeled "North Star default, adjustable": an organization takes on the projects whose gaps its maturity assessment finds. The section 10 stage criteria don't change, and a gate advances on evidence, not on finished projects. Each project is built once for the organization as a shared capability. When a business unit that holds its own stage, from Scale, finds a gap a project closes, the gap maps to the same project id, and the owning workstream extends the project for that unit, for example by onboarding its data or groups; the page MUST NOT propose a per-unit copy of a project. Where a region's data residency rules require it, a project that stores data deploys a regional instance of the same design under the same id, and only group-level results are combined centrally; the page MUST NOT propose a separate project per region.
- **FR-002**: The page MUST derive its projects from the documented gaps of sections 01 to 11:
  - the section 10 exit criterion clauses that need engineering to be met at the scale of their stage. The test is applied per clause, not per row: a clause needs engineering when its evidence needs something built or integrated, such as a data store or pipeline, an automation, an integration, an extension, a report, or a test setup, beyond admin settings, policies, and documents. The gap inventory records the judgment for each clause of the five stages;
  - Deferred detail entries;
  - known limitations;
  - manual procedures;
  - components left to the organization's choice;
  - statements that Microsoft doesn't document or provide a capability.

  A gap inventory MUST be kept as a feature artifact, outside `docs/`, so that completeness can be checked. It is a snapshot dated when it is built and isn't kept current after the feature; FR-023 keeps the page current instead. It has one row per documented item of these source types in sections 01 to 11 (772 items on 2026-12-03, about 730 once exit criterion clause fragments are merged; the final count is the one the extraction writes), each with its page link and one disposition. Clear groups MAY take their disposition from a stated rule, for example "a purely informational limitation that implies no work is excluded"; the inventory records each rule and the number of rows it covers. The dispositions are:
  - project;
  - acknowledged item;
  - content work;
  - automation catalog task, which counts for the project that builds the task's automation (FR-012): the row counts as pointing to that project, and the project's Gaps field links its page. A section 10 exit criterion clause that needs engineering never takes this disposition: when a catalog task automates it, it is a project row targeting the task's building project;
  - Microsoft product gap;
  - excluded, with a reason.
- **FR-003**: The number of projects isn't fixed; it follows from the grouping rule. Each project is one coherent, fundable build outcome that one workstream owns, and gaps closed by the same build outcome are grouped into one project rather than split. Each project MUST record:
  - a stable id (EP-01, EP-02, and so on) and a name. Ids are never reused or renumbered, and a new project takes the next free number;
  - the gaps it closes: one item per documenting page, with the page link and up to three of the main gap names on that page, followed by "and n more" where the page has more; the gap inventory holds the full row-level mapping;
  - its outcome;
  - a "Component" field naming the one or more existing architecture components from the glossary that it builds or extends: Users and personas, Microsoft 365 Copilot experience, Copilot Cowork experience, Extensibility plane, Data and action plane, Control plane, or Observability. A project MUST NOT introduce a new architecture component; parts such as a shared automation platform or a data store are described as part of an existing component;
  - one of the five section 10 workstreams;
  - an owner role from the glossary, which defaults to the workstream owner. A different glossary role MAY deliver the project when a North Star page assigns that work to it; the entry then names that delivery role with a link to the page, and the workstream owner stays accountable for the roadmap item and its evidence;
  - the stage it is placed at, which is the earliest stage whose gate needs it, and the gate criterion it serves there, plus any later gate criteria it also serves. A project that no gate criterion needs, for example one that only automates a manual procedure or works around a known limitation, is placed at the stage its source page names for that work, such as the automation catalog's "automated from" stage, or at Scale if none is named; its gate criterion reads "none";
  - its dependencies, on other projects or on North Star prerequisites;
  - its relative effort as a T-shirt size: S, M, L, or XL, relative only and not defined further, so the organization interprets the sizes;
  - a success measure linked to an existing section 09 KPI or section 10 exit criterion wherever one fits; a project whose gate criterion is "none" uses a section 09 KPI where one fits. Where none fits, the success measure is a "completion check", labeled as such: an observable done condition, for example "manual procedure replaced, runs each cycle, fallback tested". The page MUST NOT define new KPIs; section 09 stays their only home;
  - its main work steps, three to six, each starting with a fixed label that says who does it: "Copilot or Cowork:" (with the reviewing role), "Tool:", or "Person:";
  - its overall Copilot and Cowork applicability class;
  - a "Security and compliance" field naming only what is specific to the project: the identities it uses (the person's own account, or a managed identity and its role), the most sensitive data it touches (sensitivity label or data class), its audit evidence, and any pre-authorized routine send of its steps or its catalog enhancements (FR-005, FR-012). It also states whether the project stores data and so may need regional instances where residency rules require them (FR-001). The common rules (FR-005, FR-010, FR-011, FR-022) live once in the page's "Security, governance, and measurement implications" section and aren't repeated per project.
- **FR-004**: Each project MUST carry exactly one of three applicability classes:
  - **Copilot or Cowork**: Copilot or Cowork does the work, and people review and decide.
  - **Combined**: Copilot or Cowork works together with other tools or processes.
  - **Automation only**: Copilot or Cowork isn't used; the page gives the reason and the automation that does the work.

  Every Copilot or Cowork step is reviewed by a named role in every class (FR-005).

  Every project MUST have at least one step done by Copilot, Cowork, or another tool; work done only by people isn't a project and is recorded in the gap inventory as content work or excluded.

  A step is labeled "Copilot or Cowork:" only when the work runs on Microsoft's Copilot or Cowork orchestration: Copilot Chat, Microsoft's agents, Agent Builder and declarative agents, or Cowork with its skills, plugins, and connectors. A custom-engine agent, which has its own orchestration and models and is hosted by the organization, and an app that calls the Work IQ API are labeled "Tool:" and follow the rules for tools, including FR-010's managed identity for unattended work.

  The overall class follows from the work steps:
  - "Copilot or Cowork" when at least one step is done by Copilot or Cowork and every other step by a person;
  - "Combined" when at least one step is done by Copilot or Cowork and at least one by another tool;
  - "Automation only" when no step is done by Copilot or Cowork: the project relies fully on automation with other tools, and people only approve or decide.

  FR-005 to FR-007 apply to each step as well as to the project: a Copilot or Cowork step names its capability, what it does, its reviewer, and its source, with the prerequisite in the capabilities used table, and a step Copilot or Cowork can't do gives the reason and an alternative.

  Gaps that automation an enterprise already runs might close (FR-008) and content-only gaps (FR-020) MUST NOT become projects.
- **FR-005**: For the "Copilot or Cowork" and "Combined" classes:
  - Each Copilot or Cowork step MUST name the specific in-scope capability, what it does in the process, and the reviewing role, and MUST cite the capability's source.
  - The page MUST state each capability's license or billing prerequisite, status, and data boundary (the permissions of the person it acts for, sensitivity labels, and data loss prevention (DLP)) once, in a capabilities used table with its source, instead of repeating them in every step. Every capability the page names, in a work step or in the catalog enhancements, acknowledged items, or content work tables, has exactly one row, and no row is unused.
  - A Cowork step runs under the spending policy that already covers the person. The Cowork row of the capabilities used table states this, and each project with a Cowork step, or with a catalog enhancement that uses Cowork (FR-012), marks it once, without figures, in a "**Cost consideration**:" line after its work steps, for the cost owner's section 03 forecast; steps don't repeat it; the page MUST NOT propose a separate program spending policy.
  - The review happens before any output is sent, published, or used in a decision, and any Cowork action that sends, shares, or changes something needs the person's approval first. The only exception is a pre-authorized routine send in a Cowork scheduled prompt, allowed when the Cowork scenario is Low tier under the section 04 risk tier criteria, the recipients are a fixed internal list named in the project, the content is group-level, and the action changes no shared system, tenant configuration, license, or access, and the send isn't itself a decision record: recipients who use its content in a decision review it first in the forum that decides, for example the section 03 monthly cost review for showback. As constitution Principle IV requires of any exception, each pre-authorized routine send records its owner (the accountable person whose account runs the Cowork scheduled prompt), a one-sentence rationale, and an expiry at the next quarterly compliance review, where it is renewed or removed. Its full record, with the recipients, Low tier, group-level content, decision use ("none", or the forum, linked, that reviews the content before deciding), owner, rationale, and expiry, appears once, in the project's Security and compliance field; the work step names only the send and its recipients, and a send in a catalog enhancement is recorded in its building project's field. A Copilot Chat scheduled prompt produces drafts only, because its approval exists only as prompt wording. The page always names the product, "Cowork scheduled prompt" or "Copilot Chat scheduled prompt", and never writes a bare "scheduled task", because Microsoft is renaming Copilot Chat scheduled prompts; the rename is noted once, with the drafts-only rule, as "being renamed Copilot Chat scheduled tasks", so the product name stays attached. These review and approval rules apply to every catalog enhancements, acknowledged items, or content work row that names a Copilot or Cowork capability, as they do to steps.

  Each capability claim MUST cite official Microsoft documentation with a verification date. A preview capability MUST be labeled preview with its date and MUST have a fallback that isn't preview. A capability Microsoft has announced but not yet released MAY be proposed in a work step only if it is labeled "planned" with its announcement source, such as the Microsoft 365 roadmap or a Message center post, and the date checked. It MUST have a released fallback (generally available, or the manual procedure or another tool) and is tracked through section 11 change intake. For the "(planned)" mark, the class is computed again with each planned step replaced by its released fallback's label: "Copilot or Cowork" for a released Copilot or Cowork capability, "Tool" for another tool, and "Person" for a manual procedure. When that class differs, the project shows its class with "(planned)", and the fallback version MUST still have at least one Copilot or Cowork or Tool step.
- **FR-006**: For the "Combined" class, the page MUST name the other tools or processes and split the responsibilities:
  - what the other tool does, for example trigger, schedule, data movement, system of record, approval, or deterministic action;
  - what Copilot or Cowork does, for example summarize, draft, reason, assemble, or review.

  Where the North Star leaves a tool to the organization's choice, the page MAY name a Microsoft service only as a cited optional example marked "the organization's choice", as section 08 does. Firm North Star defaults, such as Microsoft Graph, Microsoft Entra ID, Microsoft Purview, and Microsoft Agent 365, are named as defaults. The page MUST NOT turn an organization's choice into a firm default.
- **FR-007**: For the "Automation only" class, the page MUST state the reason, for example:
  - no documented Copilot or Cowork capability;
  - the work needs deterministic processing, data movement, or a system identity (unattended work that only drafts or prepares can use a Cowork scheduled prompt or a Copilot Chat scheduled prompt);
  - the work needs admin roles or app-only permissions;
  - the work would process data about individuals that the privacy rules prohibit;
  - the work needs an out-of-scope product.

  It MUST give at least one alternative approach that names the capability realizing it; for a project that relies fully on automation, the alternative is that automation. It MUST also note any part that Copilot or Cowork can still assist with, such as drafting.
- **FR-008**: The page MUST list every gap that automation an enterprise already runs might close in one acknowledged items table, with no project fields. There is no fixed list of such automation and no filtering by relevance: the table is inclusive for now. It holds only items that rows of the gap inventory point to; an example of common enterprise automation that no documented gap points to isn't a row and is named only in the page's statement of assumed enterprise automation. Each row gives:
  - the item, linked to every page where it appears; these links are its related North Star pages;
  - the likely mechanism;
  - an optional Copilot or Cowork enhancement with its source and reviewing role, or "none";
  - a relevance mark with one of three values: "relevance to be judged", "relevant", or "not relevant". Every row is "relevance to be judged" when the page is first published; a later review by the page owner (FR-023) sets which items are relevant for automation. Rows judged "not relevant" stay in the table with their mark.
- **FR-009**: The page MUST NOT propose Copilot Studio, Microsoft Security Copilot, or Copilot in Dynamics 365 and Power Platform as tools, and MUST NOT name GitHub Copilot at all. Power Platform, Azure, Microsoft Graph, Microsoft Entra, and Microsoft Purview services MAY be named as combined tools.
- **FR-010**: Copilot or Cowork MUST NOT be proposed to hold admin roles or to change tenant configuration, licenses, or access on its own. Such actions stay with an accountable human role, or with an automation that runs as its own managed identity, as in the section 11 catalog defaults. Copilot or Cowork MAY prepare the drafts for these actions. Copilot or Cowork MUST run only under the accountable person's own account, with that person's permissions, licenses, and Conditional Access; the page MUST NOT propose shared or service accounts licensed for Copilot or Cowork. The Microsoft 365 Admin agent MAY be used read-only, for questions and summaries under the signed-in admin's own roles; a work step MUST NOT use it to propose or confirm a change.
- **FR-011**: Projects that process usage or activity data MUST follow the section 09 measurement privacy rules. The page MUST NOT propose Copilot or Cowork to evaluate individual employees. A Copilot or Cowork step MUST read only group-level data, such as the KPI extract, reporting views, and evidence pack items. It MUST NOT read row-level or per-user extracts, user-detail reports, or raw audit exports; those stay with the section 09 restricted load step, an automation with its own managed identity.
- **FR-012**: The page MUST link the section 11 automation catalog rather than restate it. Each catalog task's automation MUST be built by a named project, which references the catalog and the task's home page and adds only its own engineering scope. Tasks that no project owning their data builds are grouped into a project for them, such as license lifecycle automation for the monthly inactivity check and the license review notices. The page MUST also list the eight catalog tasks in one short catalog enhancements table: each task linked to the catalog and its home page, with the project that builds its automation and an optional Copilot or Cowork enhancement, its source, and its reviewing role, or "none". Triggers, APIs, and manual procedures stay in the catalog. An enhancement follows FR-005 and FR-010: it runs under the accountable person's own account and doesn't replace the automation's managed identity. An enhancement counts as part of its building project, whose entry carries the Cost consideration line when the enhancement uses Cowork and holds any pre-authorized routine send record (FR-005).
- **FR-013**: The page MUST:
  - order projects by the stage they are placed at (FR-003);
  - show the dependency order, with no cycles in the dependencies and with each project depending only on projects placed at the same or an earlier stage;
  - give each project every field a section 10 roadmap item needs except horizon and status, which the organization sets;
  - open the project listing with one summary table, after the subsections on how the portfolio is built, classes and work steps, and capabilities used, listing every project once, with its id, name, workstream, stage, effort, and overall class;
  - follow it with one heading per project, grouped by stage, each holding a short field table and a numbered list of its work steps, in about 150 to 250 words per project, not counting the Gaps field, which lists every documenting page (FR-003), or the Cost consideration line (FR-005);
  - list each closed, merged, or dropped project in a short "Retired projects" table, with its id, the date, the reason, and the id it merged into, if any, instead of in the summary table and entries. The table appears once the first project is retired.
- **FR-014**: Although it sits in the appendix, the page MUST follow the section page standard:
  - front matter, with `section: 12-appendix`, and the required headings;
  - a Summary of at most 150 words, and a length justification if the page exceeds 900 words;
  - Known limitations and status, Deferred detail with where each entry would be deepened, Related sections, and References.

  It MUST include three diagrams, each with a title, legend, caption, description, and sources that cite DR-143, as the constitution requires of decision records, and all three listed in the diagram index:
  - D-12-01, generic: the portfolio map, with projects on a stage-by-workstream grid, class marks, and no dependency arrows;
  - D-12-02, generic: the dependency diagram, with every dependency between projects as one arrow;
  - D-12-03, product-specific: one lane per workstream, each project a box with the icons of the Microsoft products it combines with Copilot and Cowork, and no dependency arrows.

  The product-specific diagram MUST use icons from the icon register; any missing row is added before its first use.

  The validator checks appendix pages only for a title, and collects diagrams only from sections 01 to 11 and the documentation home. It MUST therefore be extended so that this page gets the same front matter, heading, length, diagram, and icon checks as a section page. It MUST also gain permanent portfolio checks that fail when:
  - a project id is duplicated or reused across the summary table and the Retired projects table;
  - a summary row doesn't match a project entry, an entry has no summary row, or a summary link doesn't point to its entry's heading;
  - a Component field names something other than a glossary architecture component;
  - a Workstream, Stage, Effort, or Class value isn't one of the allowed values, or the Owner doesn't start with a glossary role;
  - an entry lacks a field FR-003 requires, or has fewer than three or more than six work steps;
  - a work step doesn't start with "Copilot or Cowork:", "Tool:", or "Person:";
  - a project's class doesn't match the FR-004 rule for its labeled steps;
  - a dependency names a project that doesn't exist or is placed at a later stage, or the dependencies form a cycle;
  - a catalog enhancements row names a building project that isn't an active project;
  - an acknowledged items row's relevance mark isn't exactly one of the three values (FR-008);
  - the page names GitHub Copilot or states a price (FR-009, FR-017);
  - D-12-01 doesn't show every active project id exactly once, or D-12-02's arrows differ from the dependencies between projects listed in the entries.
- **FR-015**: The feature MUST record the portfolio method in a new decision record, DR-143: the gap sources, the applicability classes, the acknowledged-item and content work rules, the scope, the interim appendix placement, and the placement of projects that no gate criterion needs as an extension of the section 10 rule that every roadmap item serves a stage criterion. It MUST register new sources in the source register and add new terms, such as engineering project and applicability class, to the glossary.
- **FR-016**: These pages MUST link to the new page:
  - the documentation home: its appendix row in the section table, its appendix pages line, and its topic table;
  - Roadmap planning;
  - the maturity assessment;
  - the automation catalog.

  The validator's appendix page list MUST include the page, and navigation and traceability records MUST be updated where the validator's rules require it. Deferred detail entries, known limitations, and other gap statements on section pages MUST stay unchanged: the gaps stay open until the organization builds the projects, and the new page links to each gap's source page, one way only.
- **FR-017**: The page MUST NOT state prices, rates, or commercial terms; effort is relative only.
- **FR-018**: Each of the five workstreams MUST have at least one project, or the page MUST state why it needs none.
- **FR-019**: The documentation validator MUST report 0 failures and 0 warnings after the change.
- **FR-020**: The page MUST list content-only gaps, such as evidence templates, runbooks, and agenda templates, in one content work table, with no project fields. Each row gives:
  - the item, linked to every page that defers it;
  - the in-scope Copilot or Cowork capability that can draft it, with its source;
  - the role that reviews and owns the result.

  Organization-specific annex items stay excluded.
- **FR-021**: The page MUST list, in one short Microsoft product gaps table, only the product gaps that block or limit a project, for example a missing API, a beta-only API, or an undocumented limit. Each row gives:
  - the gap, with its source and verification date, linked to every page that documents it;
  - the affected project or projects;
  - the interim workaround or manual procedure;
  - a link to section 11 change intake, which re-checks the gap when Microsoft changes the product.

  All other product gaps stay in the gap inventory only.

  The content work, acknowledged items, and Microsoft product gaps tables MUST show a gap that appears on several pages in one row per distinct item, linking every page where it appears. The gap inventory keeps one row per occurrence and maps each to its table row.
- **FR-022**: A project that builds an agent, plugin, skill, or connector for a program process MUST follow the normal section 06 route: build standard, release pipeline, catalog, and governance record, with its risk tier set by the section 04 risk tier criteria and no default tier. The page MUST NOT propose personal skills, or other user-managed extensions, for program processes.
- **FR-023**: The page MUST name the enterprise architect as its owner. It is reviewed at each quarterly compliance review with the revalidation checklist, which MUST gain entries for the page's preview claims, planned claims, Microsoft product gaps, pre-authorized routine sends, and acknowledged items still marked "relevance to be judged". It is also updated when section 11 change intake records a change that affects a project, or when a section page adds or closes a gap. To catch the latter, `docs/contributing.md` MUST gain a rule: a pull request that adds, changes, or removes a Deferred detail entry, a known limitation, or a manual procedure states whether it affects the engineering projects page, and updates the page in the same pull request if it does. After the feature, the whole page, including the parts the session generator wrote, is maintained by hand, and the validator keeps D-12-01 and D-12-02 in agreement with the entries (FR-014).

### Key Entities *(include if feature involves data)*

- **Engineering project**: one coherent, fundable build outcome, owned by one workstream, that closes one or more documented gaps. It is built once for the organization and extended for business units, never copied per unit. It is active or retired (closed, merged, or dropped); a retired project keeps its id, which is never reused. It has an id, a name, gaps, an outcome, a workstream, the existing architecture components it builds or extends, an owner role (the workstream owner unless a cited North Star page assigns the work to another role), a stage and gate criterion, dependencies, relative effort, a success measure, three to six work steps, an overall applicability class, and a security and compliance field.
- **Gap**: a documented shortfall in sections 01 to 11, with a source type (exit criterion, Deferred detail, known limitation, manual procedure, organization's choice, or Microsoft not documented), the page that documents it, and one disposition (FR-002).
- **Work step**: one of a project's three to six main steps, labeled with who does it ("Copilot or Cowork:" with a reviewing role, "Tool:", or "Person:") and, for a step Copilot or Cowork can't do, the reason and an alternative. A custom-engine agent or a Work IQ API caller counts as a tool, not as Copilot or Cowork (FR-004).
- **Applicability class**: how Copilot or Cowork applies to a project, derived from its work steps. It is one of "Copilot or Cowork", "Combined", or "Automation only", with its capabilities, review points, and sources (each capability's prerequisite is in the capabilities used table), or its reason and alternative.
- **Combined tool or process**: a firm North Star default, a Microsoft service named as an optional example of the organization's choice, or a process that a "Combined" project relies on, with the part of the work it does.
- **Acknowledged item**: a gap that automation an enterprise already runs might close, linked to every page where it appears, with its likely mechanism, an optional Copilot or Cowork enhancement, and a relevance mark: "relevance to be judged" until a later review, then "relevant" or "not relevant", with the row kept either way.
- **Catalog task enhancement**: one row per automation catalog task, naming the project that builds its automation and an optional Copilot or Cowork addition with its source and reviewing role, or "none"; the task itself stays in the catalog.
- **Capability entry**: one row of the capabilities used table: an in-scope Copilot or Cowork capability with its license or billing prerequisite, status, data boundary, and source, cited by every step and table row that names it.
- **Pre-authorized routine send**: the single exception to the review rule (FR-005): a send in a Low-tier Cowork scheduled prompt to a fixed internal list, with group-level content, recorded with its decision use, owner, rationale, and expiry at the next quarterly review.
- **Content work item**: a content-only gap, such as a template, runbook, or agenda, with the Copilot or Cowork capability that can draft it and the role that reviews it.
- **Microsoft product gap**: a gap caused by something Microsoft doesn't document or provide. It is shown on the page only when it blocks or limits a project, with the affected projects, the interim workaround, and the change intake link.
- **Gap inventory**: the feature artifact with one row per documented item of the FR-002 source types, each with its page link and disposition, plus the disposition rules and their row counts. It shows completeness and is not published in `docs/`.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of projects link at least one documented gap, counting the gaps of the automation catalog tasks they build. The gap inventory has one row for every documented item of the FR-002 source types, and 100% of rows have a disposition, either written for the row or taken from a recorded rule.
- **SC-002**: The gap inventory records the FR-002 engineering judgment for 100% of the section 10 exit criterion clauses, and 100% of clauses judged to need engineering map to a project or an acknowledged item, never to an automation catalog task.
- **SC-003**: Each project is one build outcome owned by one workstream and names only existing glossary architecture components, no two projects deliver the same build outcome, 100% of projects have every field FR-003 requires, and no project states a price.
- **SC-004**: 100% of Copilot and Cowork capability claims cite official Microsoft documentation verified during this feature, 100% of preview claims carry a label, a date, and a fallback, and 100% of planned claims carry the "planned" label, an announcement source, the date checked, and a released fallback. Every capability the page names, in a Copilot or Cowork step or in the catalog enhancements, acknowledged items, or content work tables, has exactly one row in the capabilities used table, and no row is unused.
- **SC-005**: 100% of "Automation only" projects, and of steps Copilot or Cowork can't do, give a reason and at least one alternative. 100% of projects list three to six work steps, at least one of them done by Copilot, Cowork, or another tool, and each project's overall class matches the FR-004 rule for its steps, so no project matches two classes.
- **SC-006**: The page proposes no out-of-scope product as a tool and names GitHub Copilot zero times.
- **SC-007**: The page links all eight automation catalog tasks, names for each the active project that builds its automation, gives each an optional Copilot or Cowork enhancement with its source and reviewing role, or "none", and restates none of their triggers, APIs, or manual procedures.
- **SC-008**: Each of the five workstreams has at least one project or an explicit statement why it needs none.
- **SC-009**: A reader reaches any project from the documentation home in at most two links. For any project, the reader can tell whether and how Copilot or Cowork applies from that project's entry alone.
- **SC-010**: Every project sits at exactly one stage, placed by the FR-003 rule: the earliest stage whose gate needs it, or, with gate criterion "none", the stage its source page names or Scale. The dependency graph has no cycles, and no project depends on a project placed at a later stage.
- **SC-011**: The validator reports 0 failures and 0 warnings, and all three diagrams remain legible in grayscale.
- **SC-012**: 100% of content work items name a drafting capability with a source and a reviewing role, and none of them also appears as a project.
- **SC-013**: 100% of rows in the Microsoft product gaps table name at least one affected project, a workaround or manual procedure, a source with its verification date, and the change intake link, and no product gap appears that affects no project.
- **SC-014**: 100% of projects that build an agent, plugin, skill, or connector name the section 06 route and the section 04 risk tier criteria, and the page proposes no personal skill or other user-managed extension for a program process.
- **SC-015**: 100% of Copilot and Cowork steps, and of table rows that name a Copilot or Cowork capability, place the review before the output is sent, published, or used in a decision, and 100% of steps and rows in which Cowork sends, shares, or changes something name the person's approval before the action, except recorded pre-authorized routine sends. 100% of pre-authorized routine sends have one full record in the project's Security and compliance field, naming the Low-tier scenario, the fixed internal recipient list, group-level content, a decision use, an owner, a rationale, and an expiry at the next quarterly review, and the step or catalog row names the send and its recipients.
- **SC-016**: The summary table lists every project exactly once, and its id, name, workstream, stage, effort, and class match the project's own entry.
- **SC-017**: Every project id appears exactly once across the summary table and the Retired projects table, and no id is reused or renumbered.
- **SC-018**: `docs/contributing.md` contains the FR-023 pull-request rule for changes to Deferred detail entries, known limitations, and manual procedures.
- **SC-019**: Each build outcome appears as exactly one project for the whole organization, and no project is listed per business unit or per region.
- **SC-020**: No Copilot or Cowork step names a row-level or per-user extract, a user-detail report, or a raw audit export as its input.
- **SC-021**: The validator fails on a deliberately broken copy of the page for each FR-014 portfolio check (duplicate id, missing summary row, broken summary link, component outside the glossary, value outside the allowed values, missing field, step count outside three to six, unlabeled step, wrong class, unknown dependency, later-stage dependency, cycle, inactive building project, wrong relevance mark, GitHub Copilot or a price, diagram out of agreement) and passes on the published page.
- **SC-022**: 100% of acknowledged items link every page where the item appears, name a likely mechanism, a Copilot or Cowork enhancement with its source and reviewing role or "none", and a relevance mark that is exactly one of "relevance to be judged", "relevant", or "not relevant"; at first publication every mark is "relevance to be judged".
- **SC-023**: No distinct item appears in more than one row of the content work, acknowledged items, or Microsoft product gaps tables, and each row links every page where its item appears; each project's Gaps field likewise links every page that documents a gap it closes.
- **SC-024**: 100% of success measures name an existing section 09 KPI or section 10 exit criterion, or are labeled "completion check" with an observable done condition, and the page defines no new KPI.

## Assumptions

- "Copilot" means Microsoft 365 Copilot and Copilot Chat, including Microsoft's agents and agents built with Agent Builder or as pro-code declarative agents, but not Copilot Studio. Custom-engine agents and apps that call the Work IQ API are tools, not Copilot (FR-004). "Cowork" means Copilot Cowork with its skills, plugins, and connectors.
- "Adoption framework" means the section 10 maturity framework (stages, exit criteria, maturity assessment, roadmap items) together with the section 07 adoption guidance. "Gaps" covers the documented gaps across sections 01 to 11.
- Applicability is judged for running or assisting the process a project delivers. Which tool writes a project's code is the engineering team's choice, and the page names none.
- Non-commercial clouds and organization-specific annex items are out of scope, as elsewhere in the North Star.
- The page assumes an enterprise already runs common automation, for example identity lifecycle, group-based licensing, ITSM routing, security log ingestion, release pipelines, endpoint management, and automatic labeling. The page states this assumption; the examples don't limit the acknowledged items table, and an example that no documented gap points to appears only in this statement (FR-008).
- Effort is a relative T-shirt size (S, M, L, XL) that the organization interprets. Horizons and dates are left to the organization's roadmap.
- Where the North Star leaves a component to the organization's choice, the page refers to it generically, for example "the organization's ITSM", and adds a Microsoft service only as a cited optional example (FR-006).
- Released capabilities are verified on Microsoft Learn, and announced ones on the Microsoft 365 roadmap or in Message center, during this feature; both are re-checked through the revalidation checklist.
- Pages other than the new one change only where they add links or update the shared records (decision log, source register, glossary, icon register, diagram index, revalidation checklist), and `docs/contributing.md` gains the FR-023 pull-request rule. The validator changes only as FR-014 and FR-016 require.
- The page is expected to exceed 900 words by far, at about 150 to 250 words for each project plus the shared tables, and will carry a length justification.
