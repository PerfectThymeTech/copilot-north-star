# Feature Specification: Vision and Scope

**Feature Branch**: `012-vision-and-scope`

**Created**: 2026-11-26

**Status**: Draft

**Input**: User description: "In this spec I want you to work on the vision and scope (docs/01-vision-and-scope) of implementing Microsoft 365 Copilot and Cowork within the organization, defining the strategic objectives, desired outcomes, and boundaries for the adoption and integration of these platforms. Consider all content in this section to be a placeholder. All content can be overwritten or refined as the vision and scope for Microsoft 365 Copilot and Cowork within the organization becomes clearer. Base the content on the overall target architecture, and the content sections 03 to 11, which provide detailed guidance on implementing each component and integration point within the organization. Consider all other sections to be final. You should focus on aligning the vision and scope with the target architecture and the detailed guidance provided in the subsequent sections and you have to make sure readers are being caught when reviewing this first section, ensuring clarity and engagement for all stakeholders. Use clear headings, concise language, and visual aids where appropriate to make the vision and scope easily understandable and compelling for all readers. Consider the 900 word limit to be aspirational to ensure concise and focused documentation of the governance operating model. If you go beyond this limit, ensure that the additional content adds significant value and clarity to the governance framework being described. Use great visuals and generated images to catch the reader's attention and make complex concepts easier to understand."

## Context

The section folder `docs/01-vision-and-scope` holds one foundation page, "Vision and scope" (status foundation, last reviewed 2026-11-16). It contains:

- a vision paragraph and five pillars (experiences, extensibility, trust, measured value, evidence-gated evolution);
- an in-scope and out-of-scope list, with Copilot Studio out of scope;
- "guiding principles" that restate the five constitution principles, which govern how the documentation is written rather than how the program runs;
- an audiences table for nine of the thirteen canonical roles, a cloud assumption, and a map of the six topics of the original brief;
- two diagrams: D-01-01 "North Star pillars and scope boundary" (Mermaid) and D-01-02 "North Star scope: in scope and out of scope" (`diagrams/north-star-scope.drawio.svg`);
- known limitations verified on 2026-11-13.

All of it is a placeholder written before sections 02 to 11 matured, and it MAY be overwritten. Sections 02 to 11 are final and are the basis for this section:

- **02 Target architecture**: one platform with two experiences on shared planes, under one Control plane and Observability; seven components; 44 building blocks; six platform principles that "apply the program's guiding principles" in section 01; seven views; the overview's D-02-17 "North Star enterprise architecture"; the scope boundary (Copilot Studio out, commercial cloud, one production tenant).
- **03 to 11**: two cost models and the license baseline (03); the hub-and-spoke operating model with the AI council and the Copilot center of excellence, and risk tiers (04); the control baseline with E3 fallbacks (05); extensions built, released, and published at scale (06); personas, waves, and sustained use (07); integration patterns and the single production tenant (08); 16 KPIs in eight dimensions (09); five maturity stages with evidence-gated stage gates (10); and two evaluation loops that keep the platform current (11).

Other pages depend on section 01:

- section 02 links it for the program scope and vision, its guiding principles, and sovereign cloud caveats, and states as a known limitation that section 01 will be rewritten after sections 02 to 12;
- section 07's adoption strategy says each wave outcome serves "an organizational objective and the digital transformation strategy in Vision and scope";
- the contributing guide's topic lookup routes "Which products and clouds are covered" to section 01, and its follow-up table holds "01 | Non-commercial cloud guidance | 12-appendix";
- the documentation home `docs/README.md` carries a short Vision and Scope of its own, a section table row for 01, and the generic overview diagram D-00-01;
- the diagram index lists D-01-01 and D-01-02.

The researcher's first draft in `docs/reference/` is input only (DR-004).

## Clarifications

### Session 2026-11-26

- Q: Should section 01 stay a single page, or become an overview plus a few pages? → A: A single page that carries everything, with rich visuals; it exceeds 900 words with a recorded justification. It must also highlight the strategic and core design areas. (Amended 2026-11-26: design areas removed from section 01; see the later answer on design areas.)
- Q: What are the strategic and core design areas that section 01 must highlight? → A: Sections 02 to 11 as ten design areas in two groups: strategic design areas, which set direction, funding, governance, and pace (03, 04, 07, 09, 10), and core design areas, which build, secure, connect, and keep the platform current (02, 05, 06, 08, 11). (Amended 2026-11-26: design areas removed from section 01; see the later answer on design areas.)
- Q: Should the strategic objectives describe outcomes the organization gains, or capabilities the platform provides? → A: Five outcome-based objectives: better everyday work for every employee; more work delegated safely to Cowork and agents; trusted and compliant AI on the organization's data; value proven and cost controlled; capabilities built once, reused, and kept current. They replace the current five pillars.
- Q: How should section 01's main diagram relate to section 02's North Star enterprise architecture (D-02-17)? → A: A new strategy poster, "Vision on a page", that shows why and what (vision, objectives with outcomes, strategic and core design area cards, principles, scope band, five stages) without platform internals, and links D-02-17 for how the platform is built. (Amended 2026-11-26: design areas removed from section 01; see the later answer on design areas.)
- Q: How should the reading paths for the 13 roles appear on the single page? → A: One table of five stakeholder groups (leadership and sponsors; business and finance; program and adoption; architecture, platform, and makers; security, compliance, and operations), each row naming its canonical roles, the group's desired outcome, and two or three starting pages; all 13 roles appear.
- Q: What should happen to the short Vision and Scope sections in `docs/README.md` once section 01 is their single home? → A: Keep both headings, each reduced to one sentence taken word for word from section 01 (the vision statement, and the scope in one line) plus a link to section 01; the README's cloud and status-of-facts notes move to section 01.
- Q: What may the "why now" case for change cite to make it compelling? → A: Facts already established in sections 02 to 11, plus at most two or three figures from Microsoft-published research (for example the Work Trend Index), each registered, labeled "Microsoft-reported" with its date, and never presented as an expected benefit or target.
- Q: Which guiding principles should the program follow? → A: Six: outcomes before licenses; trust first; people, not deployment; build once, reuse everywhere; evidence before scale; current by design.
- Q: Which generated illustrations should the page carry besides the hero image? → A: Three new illustrations in total: the hero, "the journey to the North Star" (five stages), and "outcomes for people" (stakeholder groups benefiting).
- Q: How long may the single section 01 page grow, counting words outside the diagrams and references? → A: Up to about 1,600 words, with the justification recorded. (Amended 2026-11-26: target about 1,600 with a stop at 1,700; see the analysis decision on the word budget.)
- Q: Where on the page should the hero illustration sit? → A: Directly under the page title, before the Summary, with its caption; the vision statement opens the Summary right below it.
- Q: How should the ten design areas be laid out on the page? → A: No table: the design areas appear only as cards on the vision poster, plus a one-line list of links on the page. (Amended 2026-11-26: design areas removed from section 01; see the later answer on design areas.)
- Q: What should the page's generic (vendor-neutral) diagram show? → A: "From vision to outcomes": vision → five strategic objectives → the strategic and core design areas that deliver them → stakeholder outcomes, with the evidence loop (stage gates measure outcomes and steer the next stage) as a dashed return arrow. (Amended 2026-11-26: design areas removed from section 01; see the later answer on design areas.)
- Q: Should section 01 show how the North Star relates to Microsoft's own adoption frameworks? → A: No; Microsoft frameworks stay in the sections that apply them, and section 01 adds no framework block.
- Q: How should the page help an organization connect its own goals to the five strategic objectives? → A: A short mapping chain with one placeholder example row: organizational goal → strategic objective → KPI dimension (section 09) → wave outcome (section 07). (Amended 2026-11-26: "organizational goal" is now "organizational objective"; see the later answer on terminology.)
- Q: Which of section 01's new terms should be added to the glossary? → A: Three: strategic objective, design area (strategic or core), and guiding principle; stakeholder group stays local to section 01. (Amended 2026-11-26: design areas removed from section 01; see the later answer on design areas.)
- Q: Should section 01 keep the ten design areas as their own block, keep them only on the poster, or drop them from the section? → A: Drop them from section 01; readers who want to see how sections 02 to 11 fit together follow the link to section 02's North Star enterprise architecture (D-02-17).
- Q: Should each strategic objective have one accountable owner role, or can it list several? → A: One accountable owner per objective with up to two contributing roles: (1) program lead; (2) platform owner; (3) security and compliance reviewer; (4) business owner, with the cost owner contributing; (5) enterprise architect. (Amended 2026-11-26: objective 5 is owned by the platform owner; see the plan decision on objective 5.)
- Q: What should the page's 3 to 7 recommendations focus on? → A: Five ordered "first moves" to start the program, each linking the section that holds the how: name the executive sponsor and AI council; map the organization's goals to the five objectives; set the Foundation stage scope and gate; fix oversharing before the first wave; turn on measurement from day one.
- Q: Should section 01 tell readers how prescriptive the North Star is, and how an organization records where it departs from it? → A: Yes, in a short "How to use this North Star" block: scope boundaries are fixed; the defaults in sections 03 to 11 are adjustable; each deviation is recorded as a decision in the organization-specific annex, or as an exception with owner and expiry where a control is involved.
- Q: Where should readers see the five objectives and the scope boundary "at a glance", before the detailed tables? → A: In the Summary: the vision sentence first, then the five objectives named in one sentence, then the scope boundary in one sentence; the detailed objectives and scope tables follow in Key considerations.
- Q: Where should the five-group stakeholder table sit, given that "Purpose and audience" comes before "Key considerations" and the case for change must come before any detailed table? → A: "Purpose and audience" stays two or three sentences of prose that name the five stakeholder groups and point to the table; the table and the "outcomes for people" illustration sit in Key considerations after the strategic objectives and guiding principles.
- Q: Where on the page should readers first see the "Vision on a page" poster, since "## Diagrams" comes after Recommendations, about 1,400 words down? → A: The poster image is shown a second time, without legend or steps, right after the case for change in Key considerations, with a caption that points to the full diagram block below; the full block (legend, Steps, description) stays under "## Diagrams".
- Q: What should section 01 call the organization's own goals, given that section 07 says each wave outcome serves "an organizational objective … in Vision and scope"? → A: "Organizational objective", matching section 07; the mapping chain becomes organizational objective → strategic objective → KPI dimension (section 09) → wave outcome (section 07), section 07 stays unchanged, and the glossary entry for strategic objective distinguishes it from the organization's own organizational objectives.
- Q: How should the ceiling of about 1,600 words be counted: exactly as the docs validator counts, or with some parts left out? → A: Exactly as the validator counts: every word outside "## Diagrams" and "## References", including front matter, tables, captions, and image alt text; the check is the validator's reported word count.
- Q: In what order should the rest of "Key considerations" follow the case for change and the early poster? → A: Strategic objectives with the goal-mapping chain directly below → guiding principles → stakeholder groups with the "outcomes for people" illustration → scope and boundaries followed by "How to use this North Star" → journey with its illustration, and steering.
- Q: What should the section 01 hero image show, so it doesn't repeat section 02's platform hero or this page's own "journey to the North Star" illustration? → A: The destination: a guiding North Star above a connected organization where people work alongside Copilot and Cowork, with no platform layers or dome (section 02's hero) and no path or stages (the journey illustration).
- Q: How should section 01 treat other Microsoft products named "Copilot", such as GitHub Copilot, Microsoft Security Copilot, Copilot in Dynamics 365 and Power Platform, and the consumer Microsoft Copilot app? → A: Name them once as out of scope: the North Star covers Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork on any supported client, and other Copilot-branded products are out of scope; the consumer app falls under personal Microsoft accounts; one such product is added to the scope-check sample requests.
- Q: Which vision sentence should open section 01's Summary and be copied word for word into the README? → A: "From assisted work to delegated work: one trusted Copilot and Cowork platform that every employee uses, every leader can measure, and the organization keeps current."
- Q (plan decision 2026-11-26): Who is the accountable owner of strategic objective 5, given that section 04 makes the platform owner accountable for platform policy and architecture, section 09 makes the platform owner owner of the Reuse dimension, and section 11 makes the program lead accountable for currency? → A: The platform owner, with the enterprise architect and the program lead contributing.
- Q (analysis decision 2026-11-26): How does section 01 meet constitution Principle IV, which asks every design to name identity and access, data protection, oversharing, responsible AI, auditability, and data residency? → A: One compact security bullet under "Security, governance, and measurement implications" names Microsoft Entra identity and access, Microsoft Purview data protection, oversharing remediation, responsible AI, audit, and residency, each linked to its section 05 page.
- Q (analysis decision 2026-11-26): How is the word budget rebalanced, given that a minimal draft of the required content counts about 1,750 words? → A: The target stays about 1,600 with a stop at 1,700; the block budgets are rebalanced (objectives, principles, implications, and known limitations up; front matter, hero, purpose, how-to-use, stakeholder, and journey blocks down), and prose is trimmed before table rows.
- Q (analysis decision 2026-11-26): Where does dated product status (for example Cowork for personal accounts in preview, Cowork in GCC as Frontier) appear? → A: Once, under Known limitations; the scope table states each caveat briefly with its source ids.
- Q (analysis decision 2026-11-26): Do the illustrations need a legend and a description like the diagrams? → A: No; diagrams have a title, legend, caption, and description, and illustrations have alt text and the "Illustrative" caption, as in section 02 (DR-136).
- Q (analysis decision 2026-11-26): Where does section 01 point readers who ask for numeric targets or a return on investment? → A: To the section 09 and section 03 overviews that the objectives table already links; no extra links are added.
- Q (analysis decision 2026-11-26): Does the case for change cite Microsoft's monthly change cadence or only link section 11? → A: It cites [S-497] and keeps the section 11 link.
- Q (analysis decision 2026-11-26): Which source confirms the name GitHub Copilot? → A: GitHub Docs ("About GitHub Copilot"), the official documentation of GitHub, a Microsoft company, noted as such in the source register.
- Q (analysis decision 2026-11-26): Where does the dashed evidence loop of D-01-01 point back to? → A: To the strategic objectives; the vision stays fixed.
- Q (analysis decision 2026-11-26, second pass): How does each strategic objective name the Microsoft capabilities that realize it, as constitution Principle I requires? → A: A short "Realized by" column in the objectives table with two or three products per objective, using glossary names verified against the section 02 catalog; desired outcomes stay within about 10 words.
- Q (analysis decision 2026-11-26, second pass): Where does section 01 state that Zero Trust and least privilege are the default posture (constitution Principle IV)? → A: In the "Trust first" guiding principle: Zero Trust and least privilege by default; permissions are the boundary, and the Control plane is on from the first pilot.
- Q (analysis decision 2026-11-26, second pass): Should the task word budgets match the rebalanced research budgets? → A: Yes; the tasks quote research R1, with the objectives block raised to 235 for the "Realized by" column and the stakeholder (205) and principles (130) blocks trimmed, keeping the total about 1,665 and the stop at 1,700.
- Q (analysis decision 2026-11-26, second pass): Should the scope table label Cowork for personal accounts "(preview)"? → A: No; the dated label appears only under Known limitations.
- Q (analysis decision 2026-11-26, second pass): Should S-497 appear in research R13's "Used in" list and in the plan's traceability view? → A: Yes, in both.
- Q (analysis decision 2026-11-26, third pass): How do the guiding principles and the maturity stages name the Microsoft capabilities that realize them, as constitution Principle I requires? → A: On the poster D-01-02: each principle chip names one to three realizing products, and each stage chevron names the main capability it unlocks from section 10; the page text stays as planned.
- Q (analysis decision 2026-11-26, third pass): Do DR-138 and the glossary definition of strategic objective include the analysis decisions? → A: Yes; DR-138 records the realizing products per objective, Zero Trust and least privilege in "Trust first", the poster's products per principle and stage, dated status only under Known limitations, and the length target of 1,600 with a stop at 1,700; the glossary definition mentions the realizing products.
- Q (analysis decision 2026-11-26, fourth pass): How does the page reference the scope decision records DR-003 and DR-139, as the constitution requires? → A: The scope table's Out of scope row links DR-003 after Copilot Studio and DR-139 after the other Copilot-branded products and personal accounts, in the decision log; the poster block's Sources also cite DR-139.
- Q (analysis decision 2026-11-26, fourth pass): Should the plan's design view and the spec's Key Entities describe the poster's realizing products and stage capabilities? → A: Yes, both are updated.
- Q (analysis decision 2026-11-26, fifth pass): Which traceability rows keep "01", now that the page names agents and the poster names Copilot connectors? → A: Six rows keep it (Users and personas, both experiences, Extensibility plane, Control plane, Observability); only the Data and action plane row drops it.
- Q (analysis decision 2026-11-26, fifth pass): Does the poster legend state the icon gaps of the products named on the principle chips and stage chevrons? → A: Yes; those without an official icon are text labels, and the legend says so.
- Q (analysis decision 2026-11-26, fifth pass): Should the tasks cite FR-001, FR-007, FR-020, and FR-022 by id? → A: Yes, in the tasks that already do the work.
- Q (analysis decision 2026-11-26, sixth pass): Should the earlier answer "Up to about 1,600 words" carry an amendment note pointing to the word budget decision? → A: Yes.
- Q (implementation request 2026-11-27): Should the hero and journey illustrations carry product icons and product names? → A: No; both show no product icons or product names, the journey keeps its five stage labels, and the outcomes illustration keeps its generic glyphs and group labels.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Grasp the North Star in minutes (Priority: P1)

An executive sponsor, a business owner, or an AI council member opens section 01 first. Within a few minutes they understand what the program aims for, why now, what it will deliver, where its boundaries are, and how it grows, and they want to keep reading.

**Why this priority**: Section 01 is the entry point for every stakeholder. If it doesn't catch and orient readers, the depth of sections 02 to 11 goes unread.

**Independent Test**: A stakeholder who hasn't read the documentation reads the section 01 page and its vision visual for five minutes, then states the vision, at least three strategic objectives, and the main scope boundaries.

**Acceptance Scenarios**:

1. **Given** the section 01 page, **When** the reader starts reading, **Then** the vision statement, a short case for change, the strategic objectives at a glance, and the scope boundary appear before any detailed table.
2. **Given** the vision-on-a-page visual, shown right after the case for change and again in full under Diagrams, **When** it's viewed alone, **Then** it shows the vision, the strategic objectives with their desired outcomes, the guiding principles, the scope boundary, and the five maturity stages.
3. **Given** a reader who wants to see how the sections fit together, **When** they look for it, **Then** section 01 links section 02's North Star enterprise architecture (D-02-17) instead of showing design areas itself.
4. **Given** the hero illustration, **When** the reader sees it, **Then** it conveys the North Star as the destination, a guiding star above a connected organization where people work alongside Copilot and Cowork, shows no platform layers or journey path, shows no product icons or product names (implementation request 2026-11-27), is labeled illustrative, and makes no claim beyond the text.

---

### User Story 2 - Know what's in scope and what isn't (Priority: P1)

A platform owner, an enterprise architect, or a security and compliance reviewer checks whether a request, product, account type, or environment is covered by the North Star, and what to do when it isn't.

**Why this priority**: Clear boundaries prevent scope creep, such as designs on Copilot Studio, and set expectations for clouds and tenancy before any planning.

**Independent Test**: Using only section 01, a reader classifies 10 sample requests (for example a Copilot Studio agent, a Cowork skill, a GCC High tenant, a personal Microsoft account, a second production tenant, a third-party agent, GitHub Copilot for developers) as in scope, out of scope, or in scope with a caveat, and names where to go next.

**Acceptance Scenarios**:

1. **Given** the scope and boundaries content, **When** the reader looks up a product or environment, **Then** it's listed as in scope, out of scope, an assumption, or a caveat, with a link to the section that holds the detail.
2. **Given** a request that falls outside the scope, **When** the reader checks what to do, **Then** they're routed to the exception path in section 04.
3. **Given** a boundary that section 02 also states, **When** the two are compared, **Then** they agree.

---

### User Story 3 - Connect the program to the organization's objectives (Priority: P1)

A business owner or program lead maps the North Star's strategic objectives to their organizational objectives and digital transformation strategy, and sees how each objective is delivered and measured.

**Why this priority**: Section 07 makes every adoption wave serve an organizational objective, which section 01 relates to the strategic objectives; without objectives that link to delivery and measurement, the program becomes a license rollout.

**Independent Test**: For each strategic objective, a reader names its desired outcome, the section 09 KPI dimensions that evidence it, the sections that deliver it, and the owner role, in under 10 minutes.

**Acceptance Scenarios**:

1. **Given** the strategic objectives, **When** the reader looks at one, **Then** they see its desired outcome, the KPI dimensions that measure it, the delivering sections, and the owner role, with no restated targets or thresholds.
2. **Given** an organization with its own organizational objectives, **When** the reader follows the alignment guidance, **Then** they can relate each organizational objective to one or more strategic objectives without the section prescribing organization-specific content.
3. **Given** the desired outcomes for each stakeholder group, **When** a stakeholder reads theirs, **Then** it traces to a strategic objective.

---

### User Story 4 - Find my starting point (Priority: P2)

Each of the thirteen canonical roles finds where to start reading and which sections matter most to them.

**Why this priority**: The documentation is large; a role-based reading path turns section 01 into the front door.

**Independent Test**: For each canonical role, a reader reaches the role's first recommended page in under two minutes from section 01.

**Acceptance Scenarios**:

1. **Given** the stakeholder group table, **When** a reader looks for their role, **Then** they find it in exactly one group, with the group's desired outcome and two or three starting pages and the question each one answers.
2. **Given** a topic question rather than a role, **When** the reader looks for it, **Then** section 01 links the existing topic routing instead of repeating it.

---

### User Story 5 - See how the program grows and who steers it (Priority: P2)

A program lead or the AI council sees the journey from Foundation to Agentic enterprise, that each stage is evidence-gated, and who decides.

**Why this priority**: The vision is credible only if the path to it is phased, measured, and owned (constitution Principle V).

**Independent Test**: A reader names the five maturity stages in order, what each one achieves in a phrase, and who decides at a stage gate, and reaches section 10 in one click.

**Acceptance Scenarios**:

1. **Given** the journey content, **When** the reader reads it, **Then** they see the five stages with one line each and a link to section 10, with no restated stage criteria.
2. **Given** the steering content, **When** the reader checks who runs the program, **Then** they see the AI council, the executive sponsor, and the program functions, linked to sections 04 and 02.

---

### User Story 6 - Trust the vision as Microsoft changes (Priority: P3)

An enterprise architect checks that section 01's principles and claims are traceable and current.

**Why this priority**: A vision that drifts from the architecture or from Microsoft's products loses credibility.

**Independent Test**: Every guiding principle traces to the section 02 platform principles or decision records, and every product or scope claim cites a source with a verification date.

**Acceptance Scenarios**:

1. **Given** a guiding principle, **When** the reader follows it, **Then** they reach the section 02 platform principles or decision records that apply it.
2. **Given** a product, availability, or naming statement, **When** the reader checks it, **Then** it cites a Microsoft source with status and verification date.

---

### Edge Cases

- A request depends on Copilot Studio: it's out of scope, appears only as a scope label, and is routed to the exception path in section 04.
- An organization runs in a government or sovereign cloud: the section states the commercial cloud assumption, names the known differences as caveats with status and date, and points to the deferred non-commercial cloud guidance.
- An organization lacks a license tier the North Star assumes (Microsoft 365 E5, Microsoft Agent 365 or Microsoft 365 E7): the vision still holds; the section names the dependency and links the fallbacks in sections 03 and 05.
- A user has a personal Microsoft account (for example Cowork for personal accounts): out of scope; the North Star covers work or school accounts.
- A stakeholder asks whether another Copilot-branded product (for example GitHub Copilot or Microsoft Security Copilot) is covered: it's out of scope, named once in the out-of-scope list; a request to bring it into the program follows the exception path in section 04.
- An organization wants several production tenants: the North Star assumes one production tenant; the section links the tenant decision in section 08.
- A stakeholder asks whether the North Star follows Microsoft's guidance: each strategic objective's delivering sections, and section 02's D-02-17, lead to the sections that apply Microsoft's frameworks; section 01 doesn't describe them itself.
- A stakeholder asks for numeric targets or a return on investment: section 01 states none; the strategic objectives link the section 09 and section 03 overviews, which lead to the targets, value measurement, and unit economics (analysis decision 2026-11-26).
- A section 01 statement conflicts with sections 02 to 11: those sections are final, so section 01 is corrected.
- Microsoft renames a product: names follow the glossary, with a dated naming note.
- An organization already has a digital transformation strategy: the objectives are related to it, not a replacement for it.
- Business units with different priorities: the section links section 10 federation rather than defining business-unit objectives.

## Requirements *(mandatory)*

### Functional Requirements

**Scope, structure, and conventions**

- **FR-001**: The guidance MUST rewrite the section folder `docs/01-vision-and-scope`; all current content is a placeholder and MAY be replaced. The folder name, the page `index.md`, and the title "Vision and scope" stay, so existing links keep working. Page structure (decided 2026-11-26): one page, `index.md`, carries all section 01 content; no subpages are added.
- **FR-002**: The section 01 page MUST follow the foundation conventions: front matter; the ten required headings in order; a summary of at most 150 words; three to seven concise recommendations; security, governance, and measurement implications; known limitations with status and verification date; at least one deferred entry; related sections; Microsoft Learn references with source ids. The recommendations are five ordered "first moves" that start the program (decided 2026-11-26), each linking the section that holds the how and restating none of it: (1) name the executive sponsor and the AI council (section 04); (2) map the organizational objectives to the five strategic objectives (this page and section 07); (3) set the Foundation stage scope and its stage gate (section 10); (4) fix oversharing before the first wave (section 05); (5) turn on measurement from day one (section 09). The wording MAY be refined. The security implication names Microsoft Entra identity and access, Microsoft Purview data protection, oversharing remediation, responsible AI, audit, and residency, each linked to its home page (analysis decision 2026-11-26; constitution Principle IV).
- **FR-003**: The page SHOULD stay within about 900 words outside diagrams and references; the limit is aspirational. Because one page carries the whole section (decided 2026-11-26), it is expected to exceed the limit, and then records a one-sentence `length-justification` that states the added value. It targets about 1,600 words outside diagrams and references (decided 2026-11-26) and MUST NOT exceed 1,700 (analysis decision 2026-11-26). All word counts are the documentation validator's count: every word outside "## Diagrams" and "## References", including front matter, tables, captions, and image alt text (decided 2026-11-26), so alt text and captions are kept short; every block stays as short as its purpose allows, using tables and visuals in place of prose.
- **FR-004**: The section MUST be written to catch and orient readers: the vision statement opens the Summary, "Purpose and audience" is two or three sentences of prose with no table, and the short case for change is the first block of Key considerations, before any table. Key considerations follows this order (decided 2026-11-26): case for change → "Vision on a page" poster image → strategic objectives with the goal-mapping chain directly below → guiding principles → stakeholder groups with the "outcomes for people" illustration → scope and boundaries followed by "How to use this North Star" → journey with the journey illustration, and steering. The page uses clear headings, short paragraphs, tables and visuals in place of long prose, plain language, and terms linked to the glossary instead of explained inline.
- **FR-005**: The section 01 page MUST carry at least one generic diagram (inline Mermaid) and one product-specific diagram. The generic diagram is "From vision to outcomes" (decided 2026-11-26): the vision, the five strategic objectives, the sections that deliver them (shown as one node for sections 02 to 11), and the stakeholder outcomes, with a dashed return arrow from the stakeholder outcomes to the strategic objectives (analysis decision 2026-11-26) for the evidence loop in which stage gates measure outcomes and steer the next stage; it doesn't repeat the platform planes of D-00-01 or the section 02 diagrams. The product-specific diagram is a `.drawio.svg` in the reference style of sections 02 to 11, with official icons, numbered markers, and a Steps list, and it MUST be a new strategy poster, "Vision on a page" (decided 2026-11-26): the vision at the top; the five strategic objectives, each with its desired outcome; the guiding principles, each naming one to three realizing Microsoft products; a scope band (in scope, out of scope, assumptions); and the five maturity stages along the bottom, each naming the main capability it unlocks from section 10 (analysis decision 2026-11-26, third pass; constitution Principle I). It shows no platform internals (components and building blocks stay in section 02), uses official icons or labeled neutral shapes, is readable at slide size and in grayscale, and its caption links D-02-17 for the architecture. The poster image also appears early (decided 2026-11-26): right after the case for change in Key considerations, with its own alt text, no legend or Steps, and a one-line caption pointing to the full diagram block under "## Diagrams", which holds the legend, Steps list, and description.
- **FR-006**: The section MUST include AI-generated illustrations, made with the section 02 method (DR-136): an icon-free, text-free background from the image tool, embedded as a JPEG about 1200 pixels wide in an SVG composition of at most about 400 KB, with any official icons placed on top unmodified (the hero and journey illustrations carry no product icons or product names (implementation request 2026-11-27)), the label "Illustrative", alt text, and the caption "Illustrative; the diagrams on this page are authoritative". Three new illustrations (decided 2026-11-26), each with a recorded reason: a hero directly under the page title, before the Summary, with its caption (decided 2026-11-26), so that the vision statement opening the Summary follows it, showing the destination (decided 2026-11-26): a guiding North Star above a connected organization where people work alongside Microsoft 365 Copilot and Copilot Cowork, with no platform layers or dome (the section 02 platform hero) and no path or stages (the journey illustration); "the journey to the North Star" in the journey block, showing the program's growth through the five maturity stages and distinct in composition from the section 02 maturity journey illustration; and "outcomes for people" next to the stakeholder group table, showing the stakeholder groups benefiting. The three illustrations use distinct motifs: the destination (hero), the path (journey), and people benefiting (outcomes). The raw generated images MUST NOT be committed.
- **FR-007**: The existing diagrams D-01-01 and D-01-02 MAY be redesigned or replaced, and `diagrams/north-star-scope.drawio.svg` deleted. Diagram ids follow the order of the full diagram blocks under "## Diagrams" from D-01-01 (the early poster image doesn't change the numbering), and every reference (diagram index, README, other pages) MUST be updated.

**Vision content**

- **FR-008**: The Summary (at most 150 words) MUST open with the vision sentence, then name the five strategic objectives in one sentence, then state the scope boundary in one sentence (Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork in scope; Copilot Studio out; the commercial cloud and one production tenant assumed) (decided 2026-11-26); the detailed objectives and scope tables follow in Key considerations. The vision sentence is (decided 2026-11-26): "From assisted work to delegated work: one trusted Copilot and Cowork platform that every employee uses, every leader can measure, and the organization keeps current." Its wording MAY be refined slightly without changing its meaning. A one-sentence elaboration follows it directly, before the objectives sentence, consistent with the section 02 summary: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork as one enterprise platform to adopt, govern, and evolve, not a license rollout. The README Vision repeats the vision sentence word for word (FR-023).
- **FR-009**: The section MUST give a short case for change ("why now"), grounded in facts already established in sections 02 to 11 and cited (for example delegated multi-step work with Cowork, agents and extensions at scale, and Microsoft's monthly change cadence). It MAY add at most three figures from Microsoft-published research, such as the Work Trend Index (decided 2026-11-26); each is registered in the source register, labeled "Microsoft-reported" with its publication or verification date, and never presented as an expected benefit, a target, or a North Star claim. No other market statistics or benefit claims are used.
- **FR-010**: The section MUST define five outcome-based strategic objectives (decided 2026-11-26), which replace the current five pillars: (1) better everyday work for every employee; (2) more work delegated safely to Cowork and agents; (3) trusted and compliant AI on the organization's data; (4) value proven and cost controlled; (5) capabilities built once, reused, and kept current. The wording MAY be refined, but each objective stays an outcome the organization gains, not a platform capability. Each states its desired outcome in plain language and names the section 09 KPI dimensions that evidence it (adoption, business value, quality, security and compliance, reliability, cost, reuse, governance), the sections that deliver it, and one accountable owner role from the glossary with up to two contributing roles (decided 2026-11-26). Default owners: (1) program lead; (2) platform owner; (3) security and compliance reviewer; (4) business owner, with the cost owner contributing; (5) platform owner, with the enterprise architect and the program lead contributing (plan decision 2026-11-26, checked against section 04's decision rights, section 09's dimension owners, and section 11's currency owner). Together the objectives cover all eight KPI dimensions. No numeric targets, thresholds, or prices are stated; those stay in sections 09 and 03. Each objective also names the two or three Microsoft products or capabilities that realize it ("Realized by", glossary names), and its desired outcome stays within about 10 words (analysis decision 2026-11-26, second pass; constitution Principle I).
- **FR-011**: The section MUST describe, in one table (decided 2026-11-26), five stakeholder groups, each with its canonical roles, its desired outcome traced to one or more strategic objectives, and two or three starting pages with the question each answers: leadership and sponsors (executive sponsor, AI council); business and finance (business owner, cost owner, finance partner); program and adoption (program lead, adoption champion, business-unit governance lead); architecture, platform, and makers (enterprise architect, platform owner, maker/developer); security, compliance, and operations (security and compliance reviewer, operations and support). All thirteen canonical roles appear exactly once. Employees in general are served through the adoption program and the first strategic objective. The table sits in Key considerations after the strategic objectives and the guiding principles, with the "outcomes for people" illustration next to it; "Purpose and audience" names the five groups in two or three sentences and points to the table (decided 2026-11-26).
- **FR-012**: The section MUST explain how an organization relates its own organizational objectives (the term section 07 uses, decided 2026-11-26) and digital transformation strategy to the strategic objectives, so that section 07's wave outcomes have an objective to serve. The format is a short mapping chain (decided 2026-11-26): organizational objective → strategic objective → KPI dimension (section 09) → wave outcome (section 07), with one example row whose organizational objective is a placeholder in angle brackets. It gives no organization-specific objectives; those are deferred to an organization-specific annex outside the North Star.
- **FR-013**: The section MUST state six program guiding principles (decided 2026-11-26): how the program decides and behaves, distinct from the constitution's documentation principles and from the section 02 platform principles. Each names the section 02 platform principles or decision records that apply it, and together they cover all six section 02 platform principles:
  1. **Outcomes before licenses**: every rollout serves a business outcome (applied by "Observable by default");
  2. **Trust first**: Zero Trust and least privilege by default (analysis decision 2026-11-26, second pass; constitution Principle IV); permissions are the boundary, and the Control plane is on from the first pilot ("Permissions are the boundary"; "A Control plane from the first pilot");
  3. **People, not deployment**: adoption is a change program for every role (the section 07 adoption decision records);
  4. **Build once, reuse everywhere**: one platform for both experiences, reuse before build ("One platform, two experiences"; "Reuse before build, and AI prepares while the system approves");
  5. **Evidence before scale**: stages advance on measured evidence ("Off until evaluated, with evidence before scale"; "Observable by default");
  6. **Current by design**: new capabilities stay off until evaluated, then are adopted deliberately ("Off until evaluated, with evidence before scale"; the section 11 decision records).

  The wording MAY be refined; the mapping is confirmed against the decision log while planning. The constitution is linked as the authoring standard, not restated as program principles.

**Design areas**

- **FR-014**: Section 01 MUST NOT present design areas (decided 2026-11-26, replacing the earlier strategic and core design areas): no design area block, list, or poster cards. Readers who want to see how sections 02 to 11 fit together follow a link to section 02's North Star enterprise architecture (D-02-17), and each strategic objective names the sections that deliver it.

**Scope and boundaries**

- **FR-015**: The section MUST state the scope and boundaries in one place, each item linked to its home section:
  - **In scope**: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork for work or school accounts on any supported client, and the Microsoft products and organization-built parts that extend, ground, control, and observe them (as named in the section 02 catalog);
  - **Out of scope**: Copilot Studio as a design basis (a scope label only); personal Microsoft accounts, including Cowork for personal accounts and the consumer Microsoft Copilot app; other Copilot-branded products (for example GitHub Copilot, Microsoft Security Copilot, and Copilot in Dynamics 365 and Power Platform), named once (decided 2026-11-26); other AI platforms except where the Control plane discovers, governs, or blocks them as AI outside the platform; organization-specific decisions and data;
  - **Assumptions**: the Microsoft commercial cloud; one production tenant; the license baseline of Microsoft 365 E5 plus Microsoft 365 Copilot, with Microsoft Agent 365 or Microsoft 365 E7 for the Agentic enterprise stage;
  - **Caveats**: government and sovereign clouds, and organizations without the assumed license tiers, each with the known differences or fallbacks linked. The scope table states each caveat briefly with its source ids; dated product status appears once, under Known limitations (analysis decision 2026-11-26).
  - **Status of facts**: product facts are verified on Microsoft Learn on the dates in the source register, and preview and limited items are labeled (moved from the README, decided 2026-11-26).
- **FR-016**: The scope and boundaries MUST agree with the section 02 scope boundary and decision records (for example DR-003 for Copilot Studio; the scope table links DR-003 and DR-139 in the decision log (analysis decision 2026-11-26, fourth pass)), and a request outside the scope MUST be routed to the exception path in section 04. The section MUST also give a short "How to use this North Star" block (decided 2026-11-26), of three or four sentences: the scope boundaries are fixed; the defaults labeled adjustable in sections 03 to 11 may be changed; the organization records each deviation as a decision in its organization-specific annex, or, where a control is involved, as an exception with owner, rationale, and expiry using the exception template (`docs/12-appendix/exception-template.md`) through section 04's approvals and exceptions.

**Journey, steering, and orientation**

- **FR-017**: The section MUST summarize the journey through the five section 10 maturity stages (Foundation, Controlled pilot, Production, Scale, Agentic enterprise) with one line each on what the stage achieves, state that the AI council advances stages on evidence at stage gates, and link section 10, without restating stage criteria, evidence, or durations.
- **FR-018**: The section MUST name who steers the program (the executive sponsor, the AI council, the Copilot center of excellence, and the six program functions) in a few sentences, linking section 04 and the section 02 operations, governance, and adoption page.
- **FR-019**: The role-based reading paths for all thirteen canonical glossary roles are the starting pages in the stakeholder group table of FR-011; no separate role table is added. Topic routing ("where does this topic live") is linked to the section 02 overview and the README, not repeated.
- **FR-020**: The section MUST link the section 02 overview and its North Star enterprise architecture (D-02-17) as the next step for readers who want the architecture, without redrawing the architecture.

**Accuracy, consistency, and single homes**

- **FR-021**: Section 01 MUST NOT restate content homed in sections 02 to 11 (configuration, thresholds, targets, decision rights, risk tier rules, stage criteria, KPI definitions, prices, procedures). Microsoft's own frameworks (for example Copilot controls, Microsoft's adoption guidance, and the Agentic AI adoption maturity model) stay in the sections that apply them; section 01 adds no block that describes or compares them (decided 2026-11-26). Names of components, building blocks, maturity stages, KPI dimensions, roles, and program functions MUST match the glossary and sections 02 to 11.
- **FR-022**: All product, availability, licensing, and naming claims MUST be verified against official Microsoft sources on the authoring date, cited with source ids from the source register, and labeled with status and verification date where preview, limited, or changing. No prices, customer data, tenant identifiers, personal data, or secrets are included.
- **FR-023**: Because sections 02 to 11 are final, changes outside section 01 MUST be limited to what the rewrite requires: the section 02 known limitation about section 01 being rewritten; the README's Vision and Scope, each reduced to one sentence taken word for word from section 01 plus a link to it, with the README's cloud and status-of-facts notes moved to section 01 (decided 2026-11-26), and the README's section 01 row; the contributing guide's topic lookup and follow-up table for section 01 topics and deferred entries; and the appendix registers (diagram index, source register, decision log with a record for the section 01 structure and vision, glossary for two new terms only, strategic objective (distinguished from the organization's own organizational objectives) and guiding principle (decided 2026-11-26), with section 01 linking them, traceability where it lists section 01, and the revalidation checklist for section 01 claims). All inbound links to section 01 MUST keep resolving.

### Key Entities *(include if feature involves data)*

- **Vision statement**: one sentence (FR-008) plus a short elaboration; the north star every other section serves, repeated word for word in the README Vision.
- **Organizational objective**: the organization's own objective, a placeholder in the North Star, related to one or more strategic objectives through the mapping chain; section 07's wave outcomes serve it.
- **Strategic objective**: name, desired outcome, realizing Microsoft products, section 09 KPI dimensions that evidence it, delivering sections, one accountable owner role, and up to two contributing roles.
- **Stakeholder group**: one of five groups, its canonical roles, its desired outcome and the strategic objectives it traces to, and its starting pages.
- **Guiding principle**: a program-level statement, the section 02 platform principles or decision records that apply it, and the realizing products shown on the poster.
- **Scope item**: category (in scope, out of scope, assumption, caveat), statement, home section, and status with date where it is a product fact.
- **Maturity stage summary**: stage name, one line on what it achieves, and the main capability it unlocks, shown on the poster; linked to section 10.
- **Illustration**: an illustrative image with alt text and caption, any official icons placed on top (none on the hero and journey), and a recorded reason.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A stakeholder who hasn't read the documentation, after five minutes with the section 01 page and its vision visual, correctly states the vision, at least three strategic objectives, and the two main boundaries (Copilot Studio out of scope; commercial cloud assumed).
- **SC-002**: Using only section 01, a reader classifies at least 9 of 10 sample requests as in scope, out of scope, or in scope with a caveat, and names where to go next, in under 10 minutes.
- **SC-003**: 100% of strategic objectives name a desired outcome, the Microsoft products that realize it, at least one section 09 KPI dimension, at least one delivering section, and exactly one accountable owner role; all eight KPI dimensions are covered; section 01 states 0 numeric targets, thresholds, or prices.
- **SC-004**: 100% of the thirteen canonical roles have a reading path, and a reader reaches their first recommended page in under two minutes.
- **SC-005**: 100% of guiding principles trace to a section 02 platform principle or decision record, and 100% of the six section 02 platform principles map to at least one guiding principle.
- **SC-006**: 100% of product, availability, licensing, and naming claims in section 01 cite an official source with a verification date; 0 unlabeled preview or changing claims remain; at most three research figures appear, each labeled "Microsoft-reported" with a date and none framed as a target.
- **SC-007**: The section 01 page meets the foundation conventions, carries both diagram tiers, passes the documentation validator with 0 failures and 0 warnings, records a length justification if it exceeds about 900 words, and has a validator-reported word count (everything outside "## Diagrams" and "## References", including front matter, tables, captions, and image alt text) of about 1,600 and at most 1,700.
- **SC-008**: Every section 01 diagram has a title, legend, caption, and description; every illustration has alt text and the "Illustrative" caption (analysis decision 2026-11-26); all stay legible in grayscale and use only official, unmodified icons or labeled neutral shapes; 0 icons are drawn by the image model.
- **SC-009**: The Summary contains the vision sentence first, the five strategic objectives by name, and the scope boundary, all within 150 words and before the first table of the page; "Purpose and audience" contains 0 tables, the case for change comes before the first table, the "Vision on a page" poster image appears directly after the case for change, and the Key considerations blocks follow the order in FR-004.
- **SC-010**: Section 01 contains 0 design area blocks, lists, or poster cards; 100% of sections 02 to 11 are reachable from section 01 through a strategic objective's delivering sections, a stakeholder group's starting pages, or the link to D-02-17.
- **SC-011**: 0 statements in section 01 contradict sections 02 to 11; 0 inbound links to section 01 break; 0 references to section 01 "being rewritten" remain outside dated decision records.

## Assumptions

- Sections 02 to 11 are final. Section 01 is aligned to them; where they disagree, section 01 changes.
- The North Star stays general: it serves any enterprise adopting Microsoft 365 Copilot and Copilot Cowork, so organization-specific objectives, targets, and decisions are placeholders or deferred to an organization-specific annex.
- The README remains the documentation home; its Vision and Scope become one-sentence teasers taken from section 01. Section 01 is the single home of the program vision, strategic objectives, desired outcomes, guiding principles, scope boundaries, and role-based reading paths.
- Illustrations follow the section 02 method (DR-136): an icon-free generated background, compressed into an editable SVG composition, with the official icon sets kept locally and never committed.
- Product facts are re-verified on Microsoft Learn on the authoring date, including Cowork availability for work or school accounts, Microsoft Agent 365 availability, the product naming on Learn, and Copilot and Cowork availability in government clouds.
- The researcher's draft in `docs/reference/` is input only.
- The items listed as next steps in the user's notes (an inventory of what must be tested live, replacing placeholder shapes with icons across all sections, and engineering projects that use Copilot or Cowork) are later specifications, not part of this one.
