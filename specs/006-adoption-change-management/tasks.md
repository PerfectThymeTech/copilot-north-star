# Tasks: Adoption and Change Management

**Input**: Design documents from `/specs/006-adoption-change-management/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. Quality is enforced by `tools/validate-docs.ps1` and the reader tests in [quickstart.md](./quickstart.md).

**Organization**: Tasks are grouped by user story. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: User story the task belongs to (US1–US6)

## Authoring rules that apply to every content task

- **Page contract.** Pages in `docs/07-adoption-change/` follow [contracts/adoption-page.md](./contracts/adoption-page.md):
  - front matter with `section: 07-adoption-change`, `status: foundation`, `audience` from the glossary roles, `last-reviewed` set to the authoring date, and `diagram-style: reference`;
  - the ten required headings in order;
  - Summary of at most 150 words;
  - 3–7 concise recommendations;
  - at least one `Deferred: <topic> (deepen in <section or page>)` entry;
  - a link back to `./index.md` in Related sections;
  - Microsoft Learn or Microsoft adoption site references with `[S-nnn]` ids.
- **Length.** About 400–900 words outside Diagrams and References; the limit is aspirational. A page (including an edited page in another section) may exceed 900 words only with a one-sentence `length-justification` in its front matter stating the added value (FR-006).
- **Diagrams.** Each page has one generic Mermaid diagram and one product-specific `.drawio.svg` in reference style per `specs/002-licensing-cost-management/contracts/reference-diagram.md`:
  - white canvas, titled boundary boxes, official icons with the product name beneath, numbered markers, and a `**Steps**:` list that matches the markers;
  - Legend, Caption, Description, and Sources; the **Legend lists only the icon sets and icon gaps that diagram actually shows**;
  - generate with the session-local helper `gen_reference.py` (kept outside the repository), render a PNG, and review it visually before use;
  - ids follow reading order: index D-07-01/02, adoption strategy 03/04, personas and scenarios 05/06, training curriculum 07/08, champions and community 09/10, change management 11/12, communication templates 13/14, support and feedback 15/16, measuring adoption 17/18.
- **Tables.** Use the formats in [contracts/adoption-artifacts.md](./contracts/adoption-artifacts.md). Keep cells short; table text counts toward length.
- **North Star defaults.** Label each "North Star default, adjustable" on its single home page and link there from other pages:
  - program scope (home: `adoption-strategy.md`): all employees with Copilot Chat (Basic) get a light track (self-paced basics, responsible use, community), open to all employees from the Controlled pilot stage once the Identity and access controls of the section 05 security control baseline (MFA plus compliant device through Conditional Access) cover all employees who can reach Copilot Chat, otherwise from the Production stage, when section 10 requires Conditional Access for all users; independent of waves; the full wave program (champions, scenarios, wave support) covers Microsoft 365 Copilot (Premium) and Cowork users;
  - waves (home: `adoption-strategy.md`): pilot wave 6–8 weeks with 50–300 users; standard waves of about 500–2,000 users, 8 weeks each (2 weeks prepare, launch, 4 weeks support, 2 weeks review); the next wave may start after the previous launch; the organization-wide launch is the final wave that enables all remaining Microsoft 365 Copilot (Premium) and Cowork users once at least two waves have closed (the pilot wave plus at least one standard wave) and the kit is stable (the last closed wave met the support targets and its review required no new template, training module, or support process), with the same communication kit and support period, linked to the section 10 stage gates;
  - manager briefing (home: `change-management.md`): about 45 minutes before launch (wave outcome, modeling use, responding to job and monitoring concerns, the group-level reporting stance); a wave readiness criterion with at least 80% of the wave's people managers briefed;
  - progress reporting (home: `change-management.md`): a monthly one-page adoption report from the program lead to the executive sponsor and business owners (wave status, ADO and VAL KPIs from section 09, risks, decisions needed), a quarterly summary to the AI council at one of its monthly meetings (section 04 AI council forum; the program lead presents as its secretary), and a wave-close summary after each wave review;
  - organizational message roles (home: `communication-templates.md`): the program lead holds the Organizational Messages Writer role, the platform owner holds the Organizational Messages Approver role, and the cost owner stays accountable for the 30-day and 60-day notice content under section 03 and signs off those templates;
  - training gates (home: `training-curriculum.md`): Cowork access (the spending policy group in section 03) only after a short (about 30 minutes) Cowork and responsible-use module; Microsoft 365 Copilot (Premium) onboarding within the first two weeks, tracked but not gated;
  - Copilot Academy availability (home: `training-curriculum.md`): Copilot Academy stays available to all users (Microsoft's default) because the light track depends on it; restricting it to Copilot-licensed users needs a documented reason and replacement light-track content (for example Microsoft's Copilot help and learning page) [S-279];
  - champions (home: `champions-and-community.md`): about one champion per 50 users, at least one per team or site; 2 hours a week during a wave's first 3 months, then 2 hours a month; non-monetary recognition (champion role in performance goals, certificate or badge, early feature access through the Frontier subset, quarterly sponsor recognition); a named subset of about 10% of champions plus the platform team is the Frontier pilot audience for section 11;
  - support targets (home: `support-and-feedback.md`): how-to within 1 business day; access or license within 2 business days; quality issues triaged within 5 business days; suspected data exposure or harmful output immediately to section 05 incident response, whose targets apply;
  - in-product feedback (home: one "In-product feedback to Microsoft" row in the "Control baseline default settings" table of `../05-security-compliance-responsible-ai/control-baseline.md`, the single home of data-handling settings; `support-and-feedback.md` explains the feedback loop and links to the row): "Allow users to submit feedback to Microsoft" and "Allow users to receive and respond to in-product surveys from Microsoft" on; "Allow users to include screenshots and attachments when they submit feedback to Microsoft" and "Allow users to include log files and relevant content samples when feedback is submitted to Microsoft" off; "Allow Microsoft to follow up on feedback submitted by users" off, because it shares user contact details with Microsoft outside the support model (it also ends feedback status notifications); "Allow users to access feedback portal" at Microsoft's default; a regulated business unit may turn feedback and surveys off with a documented reason; state Microsoft's default (not configured behaves as enabled) and recommendation (enable feedback and content samples) in the row [S-162];
  - reporting privacy (home: `measuring-adoption.md`): group-level reporting only, minimum group size of Microsoft's threshold or at least 10, whichever is higher; per-user last-activity data only for the section 03 license review by the cost owner and platform owner; "Conceal user, group, and site names in all reports" stays on unless the organization's privacy assessment (and works council consultation where required) approves identifiable reports for the section 03 license review; if approved, limit roles with user details (for example Reports Reader) to the cost owner and platform owner and give other viewers Usage Summary Reports Reader (with no user details) [S-159]; if identifiable reports are not approved, users still get the 30-day organizational message (Microsoft selects the inactive recipients and no names are shown; whether name concealment affects usage targeting is not documented by Microsoft, verified 2026-11-19) [S-291], the champion's re-enablement offer becomes an open session for low-usage groups, no manager notice is sent, and license decisions follow the group-level rule homed on `../03-licensing-and-cost/license-lifecycle.md` (T033);
  - re-enablement (home: `measuring-adoption.md`): at the section 03 30-day inactivity review, a custom organizational message to the "Inactive Copilot users" segment with the champion's re-enablement offer (15-minute session or two role scenarios) [S-291]; open champion sessions for users the message cannot reach; when identifiable reports are approved, a manager email notice and direct champion contact; at 60 days the reclamation notice follows section 03 rules; when identifiable reports are not approved, the reporting privacy fallback applies.
- **Single homes.** Personas and entitlements, license review and reclamation, and credits link to `../03-licensing-and-cost/` pages (`entitlements-and-license-planning.md`, `license-lifecycle.md`, `spending-policy-patterns.md`). Roles, decision rights, and business-unit governance link to `../04-governance-operating-model/` pages (`decision-rights-and-forums.md`, `operating-model.md`). Acceptable use, responsible AI, the Identity and access controls of the security control baseline, data-handling settings, and incident response link to `../05-security-compliance-responsible-ai/` pages (`responsible-ai.md`, `control-baseline.md`, `incident-response.md`, `data-protection.md`). Maker personas, templates, and the extension catalog link to `../06-extensibility/` pages (`maker-enablement.md`, `publishing-and-catalog.md`). KPI definitions link to `../09-measurement-kpis/index.md`; stage gates to `../10-roadmap-maturity/index.md`; feature evaluation to `../11-continuous-evaluation/index.md`. Never restate their tables. Verify the target file name exists before linking.
- **Verification.** Verify every product claim on Microsoft Learn or Microsoft's adoption site on the authoring date, using the facts in [research.md](./research.md) (R2–R11) and the session research report. Cite with `[S-nnn]`; label preview, rolling-out, or limited items with status and date; where Microsoft is silent write "not documented by Microsoft (verified <date>)". State these conflicts with the verification date:
  - Microsoft's phase models differ: User Enablement Guide (Get ready, Onboard & engage, Deliver impact, Extend & optimize) [S-151], leaders page (Set the strategy, Get ready, Launch Copilot, Track impact) [S-288], IT admin guide five steps [S-145];
  - the Copilot Dashboard minimum group size default is 10 (at least 5) [S-154], while another Viva Insights page cites five [S-155];
  - Learn now names the app "Microsoft Copilot" while the Success Kit and Cowork pages say "Microsoft 365 Copilot" (the North Star keeps "Microsoft 365 Copilot", DR-025) [S-147];
  - champion ratio and time commitment are not documented by Microsoft; never cite third-party ratio figures.
- **Licensing labels.** State the license each adoption capability needs, with source: Copilot Dashboard (no Viva Insights or Copilot license needed to view; tenant with at least one Copilot license gets adoption and Copilot Chat insights; agent insights, benchmarks, manager view, and delegation need at least 50 Copilot or 50 Viva Insights licenses) [S-141], [S-287]; Viva Engage Copilot adoption community (no Viva Suite or Copilot license) [S-140]; Copilot Academy (Viva Learning Seeded or Viva Learning service plan; enabled by default for all Microsoft 365 users; knowledge administrators can restrict it to Copilot-licensed users) [S-279]; Viva Pulse Copilot impact template (Viva Suite, Viva Workplace Analytics and Employee Feedback, Viva Glint, or Microsoft Copilot; pre-built audiences in public preview) [S-143]; agent pinning and assignment are basic governance actions included with Microsoft 365 plans [S-081]; Frontier needs no Copilot license to enroll [S-223]; organizational messages: custom messages and advanced targeting need a tenant with a Microsoft 365, Office 365, or Windows Enterprise E3 or E5 license; authors need the Organizational Messages Writer role; custom messages need approval by an Organizational Messages Approver who is not the author; Windows delivery needs Windows 11 Enterprise 24H2 or 25H2 on Microsoft Entra joined or hybrid joined devices; email is limited to eight premade templates [S-291]. Prices and plans link to section 03.
- **Templates and privacy.** Templates use `<placeholders>` only; no personal data, tenant identifiers, or hard-coded app URLs (use `<Copilot app link>`). Works council, employee representative, and privacy content carries "Examples only; not legal advice".
- **Terminology.** Canonical names: Microsoft 365 Copilot; Copilot Chat; Copilot Cowork (short: Cowork); Microsoft Agent 365; Microsoft Copilot Dashboard; Copilot Analytics; Viva Engage; Viva Insights; Viva Pulse; Viva Learning; Copilot Academy; Copilot Success Kit; Scenario Library; Prompt Gallery; Adoption Score; organizational messages; Frontier; Standard release; adoption champion; business-unit governance lead; program lead; business owner (glossary roles). Role mapping, stated on first mention in each page: executive sponsor = AI council member (section 04 operating model); service desk = operations and support; platform team = the platform owner's team; people managers = line managers, not a governance role. Front matter `audience` values use glossary roles only; no new canonical roles.
- **Icons.** Official icons only: Microsoft 365 generic glyphs (S-002; for example `People`, `People Team`, `People Community`, `People Audience`, `Person`, `Presenter`, `Hat Graduation`, `Megaphone Loud`, `Mail`, `Chat`, `Comment Multiple`, `Headset`, `Question Circle`, `Calendar Month`, `Data Trending`, `Data Bar Vertical`, `Heart Pulse`, `Ribbon Star`, `Flag`, `Map`, `Clipboard Task List`, `Checkmark Circle`, `Lightbulb`), Microsoft Entra (S-003), Azure (S-005), Power Platform (S-073; Microsoft Agent 365 icon only, never Copilot Studio). Viva Engage, Viva Insights, Viva Learning, Viva Pulse, Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, the Microsoft 365 admin center, Microsoft Purview, and the adoption site have no official icon: use a generic glyph or labeled neutral shape and say so in the Legend.
- **Scope and confidentiality.** Copilot Studio appears only as a scope statement. No customer, tenant, or non-public information (FR-025). Third-party change management frameworks may be named only as optional examples.
- **Links.** Link only to pages that already exist when the task runs, except sibling pages in section 07 listed in the plan. Per-story validation fixes failures in the story's own files but keeps broken links to sibling section 07 pages that a later story creates (never delete them to pass validation); they must resolve by T042 (0 failures).
- **Shared files.** `docs/12-appendix/*.md`, `docs/03-…/*.md`, `docs/05-…/*.md`, `docs/06-…/*.md`, `docs/09-…/index.md`, `docs/10-…/index.md`, `docs/11-…/index.md`, `docs/contributing.md`, and `docs/README.md` are edited by one task at a time; tasks touching them are not `[P]`.
- **Sources.** New source rows are added by the register task of the story whose pages first cite them (titles and URLs in the New sources table of [research.md](./research.md)), so no source is ever uncited. Section 07 ids S-145 to S-159, S-161, S-162 go in the section 07 block; S-279 onward go after S-278 in the overflow block. Add `07` to the `Used in` column of reused sources when first cited.

---

## Phase 1: Setup

- [X] T001 Confirm the branch is `006-adoption-change-management`, that `git check-ignore -v docs/assets/icons/m365` reports the icons as ignored, that the glyphs named in the authoring rules exist in `docs/assets/icons/m365/Microsoft Blue/48x48 Dark Blue Icon/` (for example `Megaphone Loud.svg`, `Hat Graduation.svg`, `Headset.svg`, `People Community.svg`, `Ribbon Star.svg`), that `docs/assets/icons/powerplatform/Agent365_scalable.svg` exists, and that the session-local helper `gen_reference.py` runs on a sample spec
- [X] T002 Commit the spec artifacts in `specs/006-adoption-change-management/` with `docs(spec): add adoption and change management spec, plan, and tasks`

---

## Phase 2: Foundational (Blocking Prerequisites)

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T003 Update `docs/12-appendix/glossary.md` (terms only, no new roles):
  - add `Adoption wave` (North Star unit of rollout: pilot wave, standard wave, or organization-wide launch, each with outcome, sponsor, readiness criteria, and support period);
  - add `Organization-wide launch` (North Star final wave that enables all remaining Microsoft 365 Copilot (Premium) and Cowork users once the pilot wave and at least one standard wave have closed and the kit is stable);
  - add `Copilot Chat light track` (North Star enablement for all employees with Copilot Chat (Basic): self-paced basics, responsible use, community; open from the Controlled pilot stage once Conditional Access covers all employees, otherwise from Production; independent of waves);
  - add `Manager briefing` (North Star 45-minute session before a wave launch);
  - add `Re-enablement offer` (North Star champion offer at the 30-day inactivity review before license reclamation);
  - add `Frontier subset` (North Star named group of about 10% of champions plus the platform team enrolled in Frontier as the pilot audience) [S-223];
  - add `Copilot Success Kit` (Microsoft's adoption kit on the adoption site with implementation, user enablement, and technical readiness guides, the Scenario Library, and templates) [S-150];
  - add `Copilot Academy` (Microsoft learning program in Viva Learning, enabled by default for Microsoft 365 users) [S-279];
  - add `Adoption Score (AI adoption)` (admin center category: 100 means every licensed user is active on at least 12 of the past 28 days) [S-161];
  - add `Organizational messages` (messages scheduled in the Microsoft 365 admin center and delivered on Windows surfaces, in Teams, or by premade email; premade or, in E3 or E5 tenants, fully custom; can target groups or licensed users who stopped using Copilot) [S-291].
- [X] T004 Add source rows S-145, S-147, S-149, S-151, S-152, S-154, S-155, S-159, S-162 (section 07 block), and S-288, S-291 (overflow block after S-278) to `docs/12-appendix/source-register.md`, plus S-150, S-161, S-279 cited by the glossary, verified on the retrieval date with page date and a short note from [research.md](./research.md) and the session research report. Add `07` to `Used in` for S-223 if missing. Other new sources are added by each story's register task.
- [X] T005 Add decision records to `docs/12-appendix/decision-log.md` (next sequential ids from DR-076), citing only sources already in the register; each record's **Affects** line lists section folders only (for example `03-licensing-and-cost`, `05-security-compliance-responsible-ai`, `07-adoption-change`, `12-appendix`), and diagram ids appear only in the Decision text, as in DR-074, because D-07-03 to D-07-18 do not exist when T006 runs:
  - **North Star adoption defaults**: program scope (Copilot Chat light track for all employees from the Controlled pilot stage once Conditional Access covers all employees, otherwise from Production; full program for Premium and Cowork), wave sizes and durations, organization-wide launch as the final wave for the remaining Premium and Cowork users and its condition (pilot plus at least one standard wave closed; stable kit), manager briefing at 80%, Cowork module before Cowork access, Premium onboarding within two weeks, Copilot Academy available to all users, champion ratio, time, and recognition, support targets, re-enablement offer by custom organizational message to inactive Copilot users, progress reporting rhythm, organizational message roles (program lead Writer, platform owner Approver, cost owner signs off notices) [S-001], [S-291];
  - **Phase model**: each wave uses the four User Enablement Guide phases; Microsoft's pages use different phase models (verified 2026-11-19) [S-151], [S-288], [S-145];
  - **Champion ratio is a North Star design**: Microsoft documents no ratio or time commitment; third-party figures are not used [S-151];
  - **In-product feedback deviates from Microsoft's recommendation**: feedback and surveys on; screenshots and attachments and log files and content samples off; Microsoft follow-up off (direct contact path to users outside the support model); feedback portal at Microsoft's default; Microsoft recommends enabling content samples and not configured behaves as enabled; the defaults live in the section 05 settings table [S-162];
  - **Reporting privacy and report name concealment**: group-level reporting with a minimum group size of at least 10 (Copilot Dashboard default 10, at least 5; another Viva page cites five); "Conceal user, group, and site names in all reports" stays on unless a privacy assessment (and works council consultation where required) approves identifiable reports for the section 03 license review; if approved, user-detail report roles only for the cost owner and platform owner and Usage Summary Reports Reader (with no user details) for other viewers; showing identifiable data is an audited event; without approval, the group-level fallback applies (the 30-day organizational message still reaches inactive users without names, open group sessions, no manager notice, license decisions per licensing group under the section 03 rule) [S-154], [S-155], [S-159], [S-291];
  - **Frontier subset of champions**: about 10% of champions plus the platform team enrolled in Frontier as the default named audience of the section 11 Pilot step; Frontier agents published from 2026-03-29 are available only to Frontier-enrolled users [S-223];
  - **Naming**: Learn's "Microsoft Copilot" app name noted; the North Star keeps "Microsoft 365 Copilot" (DR-025) [S-147];
  - **Source id overflow for section 07**: S-145 to S-159, S-161, S-162, then S-279 onward;
  - **Adoption content placement and diagram replacement**: ADO-L, ADO-O, VAL-L, VAL-O extended in 09; "Adoption evidence:" per stage in 10; deferred entries re-pointed in 03, 06, 10, 11; the in-product feedback row in the section 05 settings table; the Frontier subset as the default audience in the section 11 Pilot row; D-07-01 and D-07-02 replaced by D-07-01 to D-07-18; `adoption-enablers.drawio.svg` deleted.
- [X] T006 Run `pwsh -File tools/validate-docs.ps1` and confirm 0 failures before story work

**Checkpoint**: Glossary, first sources, and decisions ready

---

## Phase 3: User Story 1 - Plan the adoption strategy and rollout waves (Priority: P1) 🎯 MVP

**Goal**: The program lead turns business outcomes into a sequenced wave plan with readiness checks.

**Independent Test**: For an organization with five business units, produce a wave plan (order, size, outcomes, sponsors, readiness checks, calendar, organization-wide launch) (spec US1, SC-001).

- [X] T007 [US1] Create `docs/07-adoption-change/adoption-strategy.md`. It covers:
  - the adoption strategy outline table "Element | Content | Owner" (outcomes with baseline and business owner, executive sponsor, scope, success measures linked to ADO and VAL KPIs in `../09-measurement-kpis/index.md`, risks) using roles from `../04-governance-operating-model/decision-rights-and-forums.md` (FR-007);
  - one sentence stating how wave outcomes serve the organization's objectives and digital transformation strategy, linking `../01-vision-and-scope/index.md` (FR-007);
  - the program scope default (light track for all employees from the Controlled pilot stage once the section 05 Identity and access controls cover them, otherwise from Production, independent of waves; full wave program for Premium and Cowork; the organization-wide launch is the final wave for the remaining Premium and Cowork users) (North Star default, adjustable);
  - Microsoft's adoption guidance: the Copilot Success Kit contents [S-150], the adoption hub [S-149], the four User Enablement Guide phases used inside every wave (prepare = Get ready; launch = Onboard & engage; support = Deliver impact; review = Extend & optimize) [S-151], and the phase-model conflict with the leaders page [S-288] and the IT admin guide's five steps used as the technical readiness checklist, including completing the readiness assessment first [S-145];
  - the wave plan table "Wave | Scope and size | Outcome and baseline | Sponsor and business owner | Readiness | Dates" with the wave defaults verbatim from the authoring rules (FR-008);
  - the wave readiness checklist table "Criterion | Evidence | Single home": license and Cowork access (spending policy grants Cowork access [S-006]; link `../03-licensing-and-cost/entitlements-and-license-planning.md`), license eligibility from the Copilot readiness report [S-157], oversharing wave closure (link `../05-security-compliance-responsible-ai/oversharing-remediation.md`), stage gate (link `../10-roadmap-maturity/index.md`), communications ready (link `communication-templates.md`), support ready (link `support-and-feedback.md`), manager briefing at 80% (link `change-management.md`), Cowork module completed (link `training-curriculum.md`); plus one program-level row checked once, not per wave, for the light track start: the section 05 Identity and access controls (MFA plus compliant device through Conditional Access) cover all employees who can reach Copilot Chat (link `../05-security-compliance-responsible-ai/control-baseline.md`), otherwise the light track opens at Production (link `../10-roadmap-maturity/index.md`);
  - the wave calendar template table "Week | Activity | Owner | Template" for an 8-week standard wave with example durations, labeled as an example, plus the organization-wide launch conditions (FR-008);
  - a short worked example, labeled as an example, applying the defaults to a 300-user organization (it replaces the old 300-person example on the overview): light track for everyone, one pilot wave, about 6 champions with at least one per team, then the organization-wide launch; it states that the launch condition is adjusted because the organization is smaller than one standard wave (the organization-wide launch follows the closed pilot once the kit is stable), that the pilot and the organization-wide launch meet the section 10 Production evidence (pilot and one further wave closed), and that the light track follows the section 05 Identity and access condition;
  - generic diagram `D-07-03` (wave lifecycle: prepare, launch, support, review, next wave, organization-wide launch).
- [X] T008 [US1] Create `docs/07-adoption-change/diagrams/adoption-strategy.drawio.svg` and embed it in `adoption-strategy.md` with Steps, Legend, Caption, Description, and Sources (depends on T007). It is `D-07-04`:
  - **Boundaries**: program (executive sponsor, program lead, business owners as glyphs); Microsoft 365 admin center (labeled shape: Copilot readiness report, group-based licensing, spending policy for Cowork); adoption resources (labeled shape: Copilot Success Kit, adoption hub); waves (pilot, standard waves, organization-wide launch as labeled shapes).
  - **Numbered steps**: set outcomes and sponsors, check readiness, assign licenses and Cowork access by group, run pilot wave, run standard waves, organization-wide launch.
- [X] T009 [US1] In `docs/10-roadmap-maturity/index.md`, replace the deferred entry "a calendar-based rollout plan for a specific organization (deepen in 07-adoption-change)" with a pointer to `../07-adoption-change/adoption-strategy.md` (wave calendar template; organization-specific plans stay out of scope), keeping at least one Deferred entry. Then update `docs/12-appendix/diagram-index.md` (add `D-07-03`, `D-07-04`; the old D-07-01 and D-07-02 rows are replaced in T040) and `docs/12-appendix/source-register.md` (add S-157 and any other new id cited; `Used in` 07 for S-006, S-021) (depends on T007, T008)
- [X] T010 [US1] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US1 files (keep broken links to sibling section 07 pages that a later story creates, per the Links rule), and run SC-001 from `specs/006-adoption-change-management/quickstart.md`

**Checkpoint**: US1 complete and independently reviewable (MVP)

---

## Phase 4: User Story 2 - Enable personas with scenarios and training (Priority: P1)

**Goal**: Each persona gets scenarios per host and a training path that matches its entitlement.

**Independent Test**: For five sample personas, select scenarios, entitlement (from section 03), and training path (spec US2, SC-002).

- [X] T011 [P] [US2] Create `docs/07-adoption-change/personas-and-scenarios.md`. It covers:
  - the adoption view of personas: reuse the section 03 license personas (`../03-licensing-and-cost/entitlements-and-license-planning.md`) and section 06 maker personas (`../06-extensibility/maker-enablement.md`); no competing persona set (FR-009);
  - the persona scenarios table "Persona | Entitlement | Scenarios (host) | Training path" for at least the five section 03 example personas plus a business maker and a people manager, with two or three scenarios per relevant host (Microsoft 365 Copilot, Copilot Chat, Cowork, approved agents) and cross-industry examples; training paths link `training-curriculum.md`;
  - scenario sources: the Scenario Library in the Copilot Success Kit [S-150]; Prompt Gallery inside Copilot and Copilot Chat [S-280]; Cowork prompting framework and Task Packs on the adoption site [S-289];
  - approved agents: Researcher and Analyst are the only agents Microsoft pre-installs or pre-pins; admins install agents to Copilot or make them available to users [S-286]; pinning and assigning to users or groups are basic governance actions included with Microsoft 365 plans [S-081]; users find approved agents on the Plugins page (Built by your org) [S-254]; only agents published through the section 06 catalog are promoted (link `../06-extensibility/publishing-and-catalog.md`); admin control of the "Featured" section: not documented by Microsoft (verified <date>);
  - Copilot Chat demand signals feed license planning in section 03;
  - generic diagram `D-07-05` (persona to entitlement to scenarios to training path).
- [X] T012 [US2] Create `docs/07-adoption-change/diagrams/personas-and-scenarios.drawio.svg` and embed it in `personas-and-scenarios.md` (depends on T011). It is `D-07-06`:
  - **Boundaries**: personas (People, Person Wrench glyphs); entitlements (Copilot Chat, Premium, Premium plus Cowork as labeled shapes); Microsoft 365 hosts (Microsoft 365 Copilot, Copilot Chat, Copilot Cowork as generic glyphs); approved agents (Microsoft Agent 365 official icon for the registry; Researcher and Analyst as labeled shapes); scenario sources (Scenario Library, Prompt Gallery as labeled shapes).
  - **Numbered steps**: persona mapped to entitlement, scenarios chosen per host, approved agents pinned by audience, training path assigned.
- [X] T013 [P] [US2] Create `docs/07-adoption-change/training-curriculum.md`. It covers:
  - the training curriculum table "Track | Audience | Modules | Format | Gate | Source (status)" for: Copilot Chat basics (everyone; Copilot Academy) [S-279]; Premium onboarding (within two weeks, tracked); Cowork and responsible-use module (gate before Cowork access); manager briefing (link `change-management.md`); champion track; maker track (link `../06-extensibility/maker-enablement.md`); administrator track [S-282] (FR-010);
  - the training gate default (North Star default, adjustable) (FR-011) and the Copilot Academy availability default (North Star default, adjustable) (FR-010);
  - Microsoft learning resources with status: end-user path "Draft, Analyze, and Present with Microsoft Copilot" (MS-4018) [S-281]; Copilot Academy (enabled by default for all Microsoft 365 users, eight languages, knowledge administrators can restrict it to Copilot-licensed users) [S-279]; in-app Copilot onboarding (Frontier preview, Windows and web, English only, about 10–15 minutes) [S-148]; the earlier MS-4007 path now redirects to the adoption hub [S-149]; no manager-specific Learn path (not documented by Microsoft, verified <date>);
  - the Cowork module content: delegating multi-step work, approving each action before it happens [S-021], checking credits under Settings > Usage and with `/cost` (uses no credits) [S-285], requesting more credits [S-289], when not to use Cowork, and acceptable use from `../05-security-compliance-responsible-ai/responsible-ai.md`; credit rules link `../03-licensing-and-cost/spending-policy-patterns.md`; Microsoft's Cowork pilot charter and scorecard [S-284]; prerequisites [S-283];
  - every end-user track teaches the acceptable use guidance owned by section 05 (Cowork approvals, AI-generated content disclosure; link `../05-security-compliance-responsible-ai/responsible-ai.md`); section 07 owns the training and section 05 the guidance content;
  - formats, languages, and accessibility: Copilot Academy languages, captioned live sessions, accessible materials, frontline-friendly short formats; in-app onboarding English only (labeled);
  - generic diagram `D-07-07` (tracks by entitlement with gates).
- [X] T014 [US2] Create `docs/07-adoption-change/diagrams/training-curriculum.drawio.svg` and embed it in `training-curriculum.md` (depends on T013). It is `D-07-08`:
  - **Boundaries**: learners (People, Person, Presenter glyphs); Microsoft learning (Hat Graduation glyph for Microsoft Learn paths; labeled shapes for Copilot Academy in Viva Learning and in-app onboarding, Frontier); organization content (Cowork module, manager briefing, champion track as labeled shapes); access (Microsoft 365 admin center labeled shape: spending policy group for Cowork).
  - **Numbered steps**: everyone takes Copilot Chat basics, Premium users onboard within two weeks, Cowork module completed, user added to the Cowork spending policy group, managers briefed, champions and makers trained.
- [X] T015 [US2] In `docs/03-licensing-and-cost/entitlements-and-license-planning.md`, replace the deferred entry "industry-specific persona catalogs (deepen in 07-adoption-change)" with a pointer to `../07-adoption-change/personas-and-scenarios.md` (cross-industry scenarios) and add "Deferred: industry-specific persona catalogs (deepen in 08-integration-workflows)", keeping at least one Deferred entry. Then update `docs/12-appendix/diagram-index.md` (`D-07-05` to `D-07-08`) and `docs/12-appendix/source-register.md` (add S-148, S-280, S-281, S-282, S-283, S-284, S-285, S-286, S-289 and any other new id cited; `Used in` 07 for S-081, S-254) (depends on T011–T014)
- [X] T016 [US2] Run `pwsh -File tools/validate-docs.ps1`, fix failures in the story's files (keep broken links to sibling section 07 pages that a later story creates, per the Links rule), and run SC-002 from `quickstart.md`

**Checkpoint**: US1 and US2 work independently

---

## Phase 5: User Story 3 - Build the champion network and community (Priority: P2)

**Goal**: Each business unit has a sized champion network and community channels that scale peer learning.

**Independent Test**: Design the champion network and community for a 2,000-person business unit (spec US3, SC-003).

- [X] T017 [US3] Create `docs/07-adoption-change/champions-and-community.md`. It covers:
  - the champion program table "Element | North Star default | Why" for selection criteria, ratio, protected time, responsibilities (demonstrate scenarios, run team sessions, collect feedback, make re-enablement offers at the 30-day review), cadence (monthly champion forum), recognition, renewal (yearly), and inactive-champion detection and replacement (FR-012);
  - Microsoft facts: champion ratio and time commitment are not documented by Microsoft (verified <date>); champion duties sit alongside the core job [S-152], [S-290]; the Microsoft Champions Community is a free program [S-153]; the User Enablement Guide launches the champion program during Onboard & engage [S-151];
  - the Frontier subset (North Star default, adjustable): enrollment of specific users and groups, admin roles, preview status, no Copilot license needed, Frontier agents only for enrolled users [S-223]; the subset tests features against the section 11 evaluation record (`../11-continuous-evaluation/index.md`) and prepares scenarios and messages for adopted features; it is the default named audience of the section 11 Pilot step;
  - the community channels table "Channel | Purpose | Owner | Capability (source)": the Viva Engage Copilot adoption community (no Viva Suite or Copilot license) [S-140]; the champion forum; the maker community from `../06-extensibility/maker-enablement.md` (FR-013);
  - the adoption champion role and business-unit governance link to `../04-governance-operating-model/operating-model.md`;
  - generic diagram `D-07-09` (champion lifecycle: select, onboard, active, review, renew or replace).
- [X] T018 [US3] Create `docs/07-adoption-change/diagrams/champions-and-community.drawio.svg` and embed it in `champions-and-community.md` (depends on T017). It is `D-07-10`:
  - **Boundaries**: business unit (business-unit governance lead, champions, teams as glyphs); community (Viva Engage Copilot adoption community, champion forum, maker community as labeled shapes); Microsoft 365 admin center (labeled shape: Frontier enrollment for the subset); program (program lead, sponsor recognition).
  - **Numbered steps**: champions selected per team, onboarded with the champion track, active in the community, Frontier subset tests new features, quarterly recognition, inactive champions replaced.
- [X] T019 [US3] In `docs/11-continuous-evaluation/index.md`, change the Pilot row of the process table from "Enable for a named audience, fixed period, success criteria, rollback" to "Enable for a named audience (default: the [Frontier subset](../07-adoption-change/champions-and-community.md) of champions and the platform team), fixed period, success criteria, rollback" (minimal edit; section 07 stays the single home of the subset; keep the page's length state accurate). Then update `docs/12-appendix/diagram-index.md` (`D-07-09`, `D-07-10`) and `docs/12-appendix/source-register.md` (add S-153, S-290 and any other new id cited; `Used in` 07 for S-140, S-223) (depends on T017, T018)
- [X] T020 [US3] Run `pwsh -File tools/validate-docs.ps1`, fix failures in the story's files (keep broken links to sibling section 07 pages that a later story creates, per the Links rule), and run SC-003 from `quickstart.md`

**Checkpoint**: US1–US3 work independently

---

## Phase 6: User Story 4 - Communicate and manage change (Priority: P2)

**Goal**: Sponsors and managers lead the change with a planned calendar and ready-to-use messages.

**Independent Test**: For one wave, produce the stakeholder map, communication calendar, and four messages (spec US4, SC-004).

- [X] T021 [P] [US4] Create `docs/07-adoption-change/change-management.md`. It covers:
  - the stakeholder map table "Stakeholder | Concern | Role in the change | Message owner" (executive sponsor, business owners, people managers, employees, employee representatives or works council, IT and service desk, security and compliance reviewer) (FR-014);
  - sponsor and manager roles; the manager briefing default (North Star default, adjustable) with its content;
  - concerns and responses: job impact, monitoring (state the group-level reporting stance, link `measuring-adoption.md`), quality and trust, shadow AI (steer to approved tools; controls in `../05-security-compliance-responsible-ai/data-protection.md`);
  - employee representatives and works councils: some countries or regions require consultation or approval before deploying certain technology, with Germany and the Netherlands as examples [S-155]; "Examples only; not legal advice";
  - the communication calendar table "When | Audience | Message | Channel | Owner" for one standard wave (announcement, invitation and readiness, launch, weekly tips for the support period, review), linking templates in `communication-templates.md`; channels include email, Teams, Viva Engage, and organizational messages [S-146];
  - optional third-party change frameworks named only as examples;
  - the progress-reporting table "Report | Audience | Cadence | Content | Owner | Forum" with the progress reporting default (North Star default, adjustable), linking forums to `../04-governance-operating-model/decision-rights-and-forums.md` and KPIs to `../09-measurement-kpis/index.md` (FR-014);
  - generic diagram `D-07-11` (change journey: awareness, understanding, trial, habit, advocacy).
- [X] T022 [US4] Create `docs/07-adoption-change/diagrams/change-management.drawio.svg` and embed it in `change-management.md` (depends on T021). It is `D-07-12`:
  - **Boundaries**: leaders (executive sponsor, business owner, people managers); employees and representatives (People Audience glyph; works council as labeled shape); channels (Mail, Chat, Megaphone Loud glyphs; Viva Engage and organizational messages as labeled shapes); program (program lead).
  - **Numbered steps**: sponsor announces, works council consulted where required, managers briefed, launch messages sent, concerns answered, feedback collected, progress reported to the sponsor and AI council.
- [X] T023 [P] [US4] Create `docs/07-adoption-change/communication-templates.md` with short templates in fenced text blocks (subject, audience, body with `<placeholders>`, call to action, owner) per [contracts/adoption-artifacts.md](./contracts/adoption-artifacts.md) (FR-015):
  - leadership announcement (Microsoft provides a leadership intro email template on the adoption site [S-150]);
  - wave invitation and readiness (welcome email and organizational messages per [S-146]);
  - launch-day message; weekly tip;
  - 30-day inactivity notice with the re-enablement offer, written for a custom organizational message (title, message, link) targeted at the "Inactive Copilot users" usage segment (licensed users with no Copilot use in the prior 28 days, two days before the section 03 30-day review; labeled) on Windows surfaces, with no names visible to admins; the message requirements from the licensing labels rule and the Teams usage-targeting conflict on the Learn page, stated with date [S-291]; a manager email variant used only when identifiable reports are approved; users the message cannot reach are covered by open champion sessions; tenants without custom messages can use Microsoft's premade inactive-user message from the Copilot usage report (three message types linking to Microsoft help) [S-147]; the rule and timing link `../03-licensing-and-cost/license-lifecycle.md` and the offer default links `measuring-adoption.md`;
  - 60-day reclamation notice to user and manager following the section 03 rules (user keeps Copilot Chat after reclamation per section 03; Cowork access ends with the license); used only when identifiable reports are approved (otherwise the group-level fallback in `measuring-adoption.md`);
  - adopted-feature announcement (what changed, who gets it, how to use it, known limits, status), following the section 11 evaluation (`../11-continuous-evaluation/index.md`);
  - manager briefing invitation;
  - the organizational message roles default (North Star default, adjustable) with the requirements from the licensing labels rule [S-291];
  - Microsoft's Success Kit user engagement templates as an alternative source [S-150];
  - generic diagram `D-07-13` (template use along the wave timeline).
- [X] T024 [US4] Create `docs/07-adoption-change/diagrams/communication-templates.drawio.svg` and embed it in `communication-templates.md` (depends on T023). It is `D-07-14`:
  - **Boundaries**: authors (program lead, champions, cost owner); templates (labeled shapes per template group); delivery (Microsoft 365 admin center labeled shape: organizational messages (custom message to inactive Copilot users; premade alternative); Mail and Chat glyphs; Viva Engage labeled shape); recipients (users and managers).
  - **Numbered steps**: leadership announcement, invitation, launch and weekly tips, 30-day notice with re-enablement offer, 60-day reclamation notice, adopted-feature announcement.
- [X] T025 [US4] In `docs/03-licensing-and-cost/license-lifecycle.md`, replace "user and manager notification templates for review and reclamation (deepen in 07-adoption-change)" with a pointer to `../07-adoption-change/communication-templates.md`; in `docs/11-continuous-evaluation/index.md`, replace "communication templates for adopted features (deepen in 07-adoption-change)" with a pointer to the same page; each page keeps at least one Deferred entry. Then update `docs/12-appendix/diagram-index.md` (`D-07-11` to `D-07-14`) and `docs/12-appendix/source-register.md` (add S-146 and any other new id cited; `Used in`) (depends on T021–T024)
- [X] T026 [US4] Run `pwsh -File tools/validate-docs.ps1`, fix failures in the story's files (keep broken links to sibling section 07 pages that a later story creates, per the Links rule), and run SC-004 from `quickstart.md`

**Checkpoint**: US1–US4 work independently

---

## Phase 7: User Story 5 - Support users and close the feedback loop (Priority: P2)

**Goal**: Every user question has a tier, owner, and target, and every feedback item reaches the right place.

**Independent Test**: For five sample issues, name the tier, owner, response target, and destination (spec US5, SC-005).

- [X] T027 [US5] Create `docs/07-adoption-change/support-and-feedback.md`. It covers:
  - the support model table "Tier | Handles | Owner | Response (North Star default)" for self-help (Copilot Academy, knowledge base, community), champion, service desk, platform team, with the support target default (North Star default, adjustable) (FR-016);
  - the knowledge base content the service desk needs (how to get access, entitlement differences, Cowork credits and access requests, known limits with status, where to report risky output);
  - the feedback triage table "Item | Destination | Owner | Next step" routing to enablement, governance backlog (`../04-governance-operating-model/decision-rights-and-forums.md`), incident response (`../05-security-compliance-responsible-ai/incident-response.md`), extension backlog (`../06-extensibility/testing-and-operations.md`), or Microsoft (FR-017);
  - in-product feedback: the six policy names in the Cloud Policy service (access feedback portal; submit feedback to Microsoft; receive in-product surveys; include screenshots and attachments; allow Microsoft to follow up; include log files and relevant content samples, which "may include Microsoft Copilot prompt and response interactions"); not configured behaves as enabled; Microsoft recommends enabling feedback and content samples [S-162]; applicability to Copilot Chat and Cowork specifically: not documented by Microsoft (verified <date>); one sentence on why content samples, screenshots, and Microsoft follow-up are off, linking the single-home "In-product feedback to Microsoft" row in `../05-security-compliance-responsible-ai/control-baseline.md` (do not label or restate the default here);
  - enabling feedback is the fifth step of Microsoft's IT admin guide [S-145];
  - generic diagram `D-07-15` (issue intake, tiering, routing).
- [X] T028 [US5] Create `docs/07-adoption-change/diagrams/support-and-feedback.drawio.svg` and embed it in `support-and-feedback.md` (depends on T027). It is `D-07-16`:
  - **Boundaries**: users (Person, Question Circle glyphs); support tiers (self-help, champion, service desk with Headset glyph, platform team); destinations (governance backlog, incident response, extension backlog as labeled shapes); Microsoft (labeled shape: in-product feedback governed by Cloud Policy).
  - **Numbered steps**: user asks or reports, champion or service desk answers within target, quality items triaged, data exposure routed to incident response, feedback to Microsoft without content samples, recurring items change training.
- [X] T029 [US5] In `docs/05-security-compliance-responsible-ai/control-baseline.md`, add one row "In-product feedback to Microsoft" to the "Control baseline default settings" table with the in-product feedback default from the authoring rules and Microsoft's default and recommendation [S-162]; "Who may change it, and when" is "Same rule", and a regulated business unit may turn feedback and surveys off with a documented reason; link `../07-adoption-change/support-and-feedback.md` for the feedback loop; minimal edit, no restructuring, and keep the page's `length-justification` accurate. Then update `docs/12-appendix/diagram-index.md` (`D-07-15`, `D-07-16`) and `docs/12-appendix/source-register.md` (any new id cited; `Used in` 05 and 07 for S-162) (depends on T027, T028)
- [X] T030 [US5] Run `pwsh -File tools/validate-docs.ps1`, fix failures in the story's files (keep broken links to sibling section 07 pages that a later story creates, per the Links rule), and run SC-005 from `quickstart.md`

**Checkpoint**: US1–US5 work independently

---

## Phase 8: User Story 6 - Measure and sustain adoption (Priority: P3)

**Goal**: The program measures adoption at group level, reinforces use, and re-enables before reclaiming licenses.

**Independent Test**: For a wave three months after launch with a low-usage team of 8 people, list signals with sources, privacy rules, and actions (spec US6, SC-006).

- [X] T031 [US6] Create `docs/07-adoption-change/measuring-adoption.md`. It covers:
  - the adoption signals table "Signal | Source (status) | Owner | Cadence | Privacy and threshold" (FR-018): Copilot Dashboard adoption, impact, and sentiment with license thresholds [S-141], [S-287]; Microsoft Copilot usage report (per-user last activity, for the license review only) [S-182]; Copilot Chat usage for unlicensed users [S-158]; Cowork usage [S-180]; Agents usage report (preview) [S-256]; Viva Pulse Copilot impact template (licensing; pre-built audiences in public preview) [S-143]; Adoption Score AI adoption (100 = every licensed user active on at least 12 of the past 28 days; Cowork not listed) [S-161]; cadence weekly during wave support, monthly afterwards; KPI definitions link `../09-measurement-kpis/index.md`;
  - privacy controls: Copilot Dashboard minimum group size default 10, at least 5, set by the AI Administrator or Viva Insights Administrator, effective within 24 hours [S-154] (conflict with five on [S-155], stated with date); managers see aggregated team insights only [S-156]; Viva Insights de-identification [S-155]; "Conceal user, group, and site names in all reports" on by default, changed by Global Administrators, audited, and the Usage Summary Reports Reader role [S-159]; the reporting privacy default and its fallback when identifiable reports are not approved (North Star default, adjustable); a group below the threshold is combined with a neighboring group or measured through sentiment or champion feedback;
  - reinforcement after launch (refresher content, new scenarios, recognition) and the re-enablement default (North Star default, adjustable), with the 30-day and 60-day steps linked to `../03-licensing-and-cost/license-lifecycle.md` (FR-019);
  - continuous learning about new features through the Frontier subset (`champions-and-community.md`) and the section 11 evaluation;
  - Microsoft Agent 365 and Microsoft Purview for adoption (FR-020): agent usage from the Agents usage report and promoted agents (link `personas-and-scenarios.md`); Purview Data Security Posture Management AI activity, Communication Compliance for Copilot interactions, and Insider Risk Management risky AI usage as aggregate signals that shape responsible-use training, with licensing and configuration linked to section 05 [S-044], [S-226], [S-225], [S-100];
  - how to produce each "Adoption evidence:" clause in the section 10 stage table, using the exact clauses added by T037 (Foundation: adoption strategy and wave plan approved; Controlled pilot: pilot wave closed, champions active; Production: light track open, pilot and one further wave closed, support targets met; Scale: organization-wide launch done, re-enablement running; Agentic enterprise: Cowork module and Frontier subset sustained), linking `../10-roadmap-maturity/index.md` without restating gate criteria (FR-022, SC-011);
  - generic diagram `D-07-17` (measure, review, act loop with privacy gate).
- [X] T032 [US6] Create `docs/07-adoption-change/diagrams/measuring-adoption.drawio.svg` and embed it in `measuring-adoption.md` (depends on T031). It is `D-07-18`:
  - **Boundaries**: signal sources (Microsoft Copilot Dashboard, Microsoft 365 admin center reports and Adoption Score, Viva Pulse as labeled shapes; Data Trending glyph); privacy controls (minimum group size, report name concealment as labeled shapes); program review (program lead, business owners, champions); actions (reinforcement, re-enablement offer, license review in section 03).
  - **Numbered steps**: usage and sentiment collected, privacy thresholds applied, monthly review by group, low-usage group gets re-enablement, license review follows section 03, results feed KPIs.
- [X] T033 [US6] In `docs/03-licensing-and-cost/license-lifecycle.md`, add a short factual note to the existing Known limitations and status list (minimal edit, no restructuring): the Microsoft 365 admin center conceals user, group, and site names in all reports by default, a Global Administrator changes it, and showing identifiable data is audited; the license review needs identifiable last-activity data, so see the reporting privacy default in `../07-adoption-change/measuring-adoption.md` [S-159]. Add the group-level rule to the page's recommendations (minimal addition, labeled "North Star default, adjustable"; section 03 is its single home): when the privacy assessment does not approve identifiable reports, the cost owner decides license changes per licensing group from group-level usage in the Copilot Dashboard [S-141], and no per-user reclamation runs. Keep the page's length state accurate. Then update `docs/12-appendix/diagram-index.md` (`D-07-17`, `D-07-18`) and `docs/12-appendix/source-register.md` (add S-156, S-158, S-287 and any other new id cited; `Used in` 07 for S-044, S-100, S-180, S-182, S-225, S-226, S-256; 03 for S-141, S-159) (depends on T031, T032)
- [X] T034 [US6] Run `pwsh -File tools/validate-docs.ps1`, fix failures in the story's files (keep broken links to sibling section 07 pages that a later story creates, per the Links rule), and run SC-006 from `quickstart.md`

**Checkpoint**: All user stories complete

---

## Phase 9: Section Overview and Cross-Cutting Updates

**Purpose**: Rewrite the overview, replace the old diagrams, and update shared files

- [X] T035 Rewrite `docs/07-adoption-change/index.md` completely as the section overview per `contracts/adoption-page.md`. It contains:
  - a summary and scope statement (Copilot Studio out of scope);
  - the adoption model at a glance: program scope, waves with the four Microsoft phases, champions, communication, support, measurement;
  - Microsoft's adoption resources in brief (adoption hub, Copilot Success Kit, Learn adoption pages) [S-149], [S-150], [S-145] and a one-line naming note (Learn's "Microsoft Copilot") [S-147];
  - a reading path table "Question | Page" linking all eight pages with the question each answers, covering the five SC-009 questions;
  - key recommendations; known limitations (preview and conflicting items with dates; government and sovereign cloud caveats, for example Viva Pulse integration worldwide only and Copilot Dashboard GCC differences [S-141]).
  Remove content now homed on subpages (key considerations list; the 300-person example, replaced by the worked example in `adoption-strategy.md` from T007). Keep the deferred entry "KPI definitions, baselines, and value reporting for adoption (deepen in 09-measurement-kpis)"; replace "Role-specific training curricula and use-case libraries per persona (deepen in 07-adoption-change playbook pages)" by the new pages; replace "Champion program operating details and incentives (deepen in 04-governance-operating-model)" by `champions-and-community.md`; add new deferred entries where needed (for example "Industry-specific scenario libraries (deepen in 08-integration-workflows)") (FR-002, FR-024). New generic diagram `D-07-01` (adoption at a glance) replaces the old adoption loop.
- [X] T036 Create a new reference-style `docs/07-adoption-change/diagrams/adoption-overview.drawio.svg` embedded in `index.md` as `D-07-02`, and delete `docs/07-adoption-change/diagrams/adoption-enablers.drawio.svg` (depends on T035):
  - **Boundaries**: program (sponsor, program lead, business owners); enablement (champions, Copilot Academy, Viva Engage community as labeled shapes; Hat Graduation and People Community glyphs); users (Copilot Chat light track; Premium and Cowork wave users; Microsoft 365 Copilot and Copilot Cowork as generic glyphs); measurement (Microsoft Copilot Dashboard and admin center reports as labeled shapes; Data Trending glyph).
  - **Numbered steps**: plan waves, enable with champions and training, launch and support, measure at group level, re-enable or reclaim, feed the next wave.
- [X] T037 In `docs/09-measurement-kpis/index.md` (placeholder section; minimal edits), extend `ADO-L` (add: Copilot Chat light track reach, Copilot Academy completion, champion coverage per team), `ADO-O` (add: retained Premium and Cowork users per wave), `VAL-L` (add: scenarios per persona with baseline), and `VAL-O` (add: wave outcomes versus baseline) and their data sources (Copilot Dashboard [S-141], Adoption Score AI adoption [S-161]), without new KPI ids or rows (FR-021). In the stage table of `docs/10-roadmap-maturity/index.md` (no new column), append "Adoption evidence: …" (3–12 words) to each stage's Exit criteria: Foundation: adoption strategy and wave plan approved; Controlled pilot: pilot wave closed, champions active; Production: light track open, pilot and one further wave closed, support targets met; Scale: organization-wide launch done, re-enablement running; Agentic enterprise: Cowork module and Frontier subset sustained (FR-022, SC-011). Keep both pages' existing `length-justification` accurate.
- [X] T038 In `docs/06-extensibility/maker-enablement.md`, replace "Maker training curriculum and community operating model (deepen in 07-adoption-change)" with pointers to `../07-adoption-change/training-curriculum.md` (maker track) and `../07-adoption-change/champions-and-community.md` (community), keeping at least one Deferred entry (FR-024).
- [X] T039 Update `docs/contributing.md`: topic lookup rows for each new section 07 page (for example "Plan rollout waves" → `adoption-strategy.md`, "Training per role and Cowork module" → `training-curriculum.md`, "Champion network size and recognition" → `champions-and-community.md`, "License review and reclamation notices" → `communication-templates.md`, "Support targets and feedback triage" → `support-and-feedback.md`, "In-product feedback to Microsoft defaults" → `05-security-compliance-responsible-ai/control-baseline.md`, "Measuring adoption and privacy" → `measuring-adoption.md`), replacing the existing "Champions, training, communication plan" row; follow-up topics: remove the resolved rows "03 | Industry-specific persona catalogs | 07-adoption-change" (replace by the 08 row from T015), "03 | User and manager notification templates for license review and reclamation", "06 | Maker training curriculum and community operating model", "07 | Role-specific training curricula and use-case libraries per persona", "07 | Champion program operating details and incentives", "10 | A calendar-based rollout plan for a specific organization", "11 | Communication templates for adopted features"; keep "07 | KPI definitions, baselines, and value reporting for adoption"; add any new section 07 deferred topics. Update the section 07 row purpose in `docs/README.md` (depends on T035)
- [X] T040 Update `docs/12-appendix/diagram-index.md` (replace the old rows D-07-01 "Adoption journey and feedback loop" and D-07-02 "Adoption enablers in Microsoft 365" with the new D-07-01 and D-07-02 titles and source paths, and keep D-07-03 to D-07-18 from the story tasks), `docs/12-appendix/traceability.md` (Adoption and enablement products: Copilot Success Kit, Copilot Academy, Viva Engage community, Microsoft Copilot Dashboard, organizational messages, Frontier; Users and personas: light track and wave program; products and sections only, requirement ids stay from feature 001), and `docs/12-appendix/revalidation-checklist.md` (new "Adoption items" heading: Microsoft phase models and adoption URLs, Copilot Dashboard license thresholds and minimum group size, report name concealment default, organizational message requirements (custom message licensing, the 28-day "Inactive Copilot users" segment, Windows 11 Enterprise versions, Teams usage-targeting conflict, premade usage-report message), feedback policy names and defaults and Cowork applicability, Copilot Academy availability and languages, in-app onboarding Frontier status, Viva Pulse preview audiences, Agents usage report preview, Frontier enrollment, champion ratio still undocumented, "Microsoft Copilot" naming) (depends on T035, T036)
- [X] T041 Search all docs for statements that conflict with the new adoption content and fix them: references to `adoption-enablers.drawio.svg` or the old D-07-01 and D-07-02 titles, "one champion per team of about 15" or other champion ratios, Prompt Lab or Copilot Lab as current names, MS-4007 as a current Learn path, and adoption statements in `docs/01-vision-and-scope/index.md`, `docs/02-target-architecture/index.md`, `docs/04-governance-operating-model/*.md`, `docs/08-integration-workflows/index.md`, and `docs/09-measurement-kpis/index.md`. Record any substantive correction in `docs/12-appendix/decision-log.md` (Constitution III). Corrections outside section 07 stay minimal and factual, without restructuring (FR-001).

---

## Phase 10: Polish & Validation

- [X] T042 Run `pwsh -File tools/validate-docs.ps1` across all docs and fix remaining failures and warnings; every link between section 07 pages now resolves. Confirm that pages above 900 words appear only as accepted NOTEs with a justification, and that `git ls-files docs/assets` prints nothing. Read each section 07 page and confirm every product or licensing statement carries an `[S-nnn]` citation, every preview, limited, conflicting, or changing item has a status and date, each North Star default is labeled on exactly one home page, and Microsoft's defaults are stated where the North Star differs (SC-007, SC-008).
- [X] T043 Render all section 07 Mermaid diagrams with Mermaid and all section 07 `.drawio.svg` files. Check that numbered markers match each Steps list, labels do not overlap, diagrams read in grayscale, legends list only the icons and gaps shown, and only official icons are used (no Copilot Studio, no Viva or Copilot logos from unofficial sources).
- [X] T044 Spot-check five adoption claims against Microsoft Learn or the adoption site (Copilot Dashboard minimum group size and license thresholds, report name concealment default, feedback policy names and defaults, Copilot Academy availability, Frontier enrollment) and record claim, source id, and outcome for the PR description (SC-007)
- [X] T045 Run the reader tests in `specs/006-adoption-change-management/quickstart.md` (SC-001 to SC-006, SC-009) and the cross-section checks (SC-010, SC-011), and record the results for the PR description
- [X] T046 Commit with Conventional Commit messages, push the branch, and open a pull request titled `docs(adoption): add adoption and change management guidance`. Include the constitution compliance check, spot-check results, and reader test results, using `--body-file`.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: none
- **Foundational (Phase 2)**: depends on Setup; blocks all stories (glossary, first sources, decisions). New sources are added per story by the register tasks.
- **User Stories (Phases 3–8)**: depend on Foundational. Pages are separate files and can be written in parallel, but shared files (`docs/12-appendix/*`, sections 03, 06, 10, 11) are edited one task at a time.
- **Section 05 and 11 edits**: T029 (section 05 settings row) and T019 and T025 (section 11) edit shared files one at a time
- **Overview and cross-cutting (Phase 9)**: depends on all story pages existing (the reading path links them)
- **Polish (Phase 10)**: depends on all previous phases

### User Story Dependencies

- **US1, US2 (P1)**: independent after Foundational; US1 and US2 pages link later sibling pages, which stay unresolved until those stories run (Links rule)
- **US3, US4, US5 (P2)**: independent; US4 templates link the re-enablement default on the US6 page and the training page (US2); links to the US6 page stay unresolved until US6 runs and resolve by T042
- **US6 (P3)**: independent; links the champion (US3) and template (US4) pages and sections 03, 09, 10

## Parallel Example: After Phase 2

```text
Task: "Create docs/07-adoption-change/adoption-strategy.md ..."
Task: "Create docs/07-adoption-change/personas-and-scenarios.md ..."
Task: "Create docs/07-adoption-change/training-curriculum.md ..."
Task: "Create docs/07-adoption-change/change-management.md ..."
Task: "Create docs/07-adoption-change/communication-templates.md ..."
```

`adoption-strategy.md` (T007), `champions-and-community.md` (T017), `support-and-feedback.md` (T027), and `measuring-adoption.md` (T031) can also start in parallel; they are not marked `[P]` only because each is the single page of its story. Each diagram task follows its page task; register tasks run one at a time.

## Implementation Strategy

### MVP (User Story 1)

1. Phases 1 and 2
2. Phase 3 (adoption strategy and waves)
3. Validate and review (links to later sibling pages stay unresolved until those stories run)

### Incremental Delivery

1. US1 → US2 (P1: strategy and waves, personas and scenarios, training)
2. US3 → US4 → US5 (champions and community, change management and templates, support and feedback)
3. US6 (measuring and sustaining adoption)
4. Overview rewrite, cross-section updates, consistency sweep, and polish, then PR

### Notes

- Never commit icon sets, customer data, or tenant identifiers
- Commit after each phase with `type(scope): description`

---

## Phase 11: Convergence

- [X] T047 In `docs/07-adoption-change/personas-and-scenarios.md` (approved agents subsection), add one sentence for a user who shares a personal skill or plugin widely: champions and the service desk point the maker to publishing through the section 06 catalog (link `../06-extensibility/publishing-and-catalog.md`), without restating section 06 rules, per spec Edge Cases (user-shared extension) (missing)
- [X] T048 Align the Cowork credit path with Learn ("Usage" in Settings and more; `/cost` uses no credits) in `docs/07-adoption-change/training-curriculum.md` and in the S-285 note of `docs/12-appendix/source-register.md` per FR-025 (partial)
- [X] T049 Use the canonical name "Microsoft 365 Copilot" in the Viva Pulse license list of `docs/07-adoption-change/support-and-feedback.md`, matching `measuring-adoption.md`, per DR-082 and the tasks Terminology rule (contradicts)
- [X] T050 Replace the unmapped role term "business sponsor" in `docs/07-adoption-change/adoption-strategy.md` (strategy outline and standard-wave row) with canonical roles (the executive sponsor for the program; the business owner as sponsor of a standard wave) per the tasks Terminology rule and FR-007 (contradicts)
