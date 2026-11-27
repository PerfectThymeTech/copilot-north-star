# Tasks: Vision and Scope

**Input**: Design documents from `/specs/012-vision-and-scope/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. Quality is enforced by `tools/validate-docs.ps1`, plus the session checks, the visual review, and the reader tests in [quickstart.md](./quickstart.md).

**Organization**: Tasks are grouped by user story. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: The user story the task belongs to (US1–US6)

## Authoring rules that apply to every content task

- **One page.** All section 01 content goes into `docs/01-vision-and-scope/index.md`, following [contracts/vision-page.md](./contracts/vision-page.md):
  - the front matter;
  - the hero under the H1;
  - the ten required headings in order;
  - the `###` blocks of Key considerations in the FR-004 order: Case for change → early poster image → Strategic objectives (with the goal-mapping chain) → Guiding principles → Who benefits and where to start → Scope and boundaries (with **How to use this North Star**) → Journey and steering.

  Each story task writes its own block at its fixed position in the skeleton from T005. It never moves another block.
- **Length.**
  - The validator's count (every word outside `## Diagrams` and `## References`, including front matter, tables, captions, and alt text) is about 1,600: target 1,600, at most 1,700 (FR-003).
  - Each block stays within its budget in [research.md R1](./research.md#r1-page-structure-block-order-and-word-budget). Table pipes and link targets count as words, so cells stay short.
  - Alt text is 30 words or fewer.
  - After each story task, run the word count in the session check (T032 script) and trim prose before table rows when a block overruns.
- **Single homes** (FR-021). Nothing is restated from sections 02 to 11:
  - configuration, thresholds, targets, decision rights, risk tier rules, stage criteria, KPI definitions, prices, procedures, or durations;
  - Microsoft frameworks (Copilot controls, adoption guidance, the Agentic AI adoption maturity model) are not described or compared;
  - no design area block, list, or poster card (FR-014).
- **Names.**
  - Use the glossary names: Microsoft 365 Copilot, Copilot Chat, Copilot Cowork (short form Cowork), Microsoft Agent 365, Microsoft Entra ID, and the thirteen canonical roles in lowercase.
  - Maturity stages: Foundation, Controlled pilot, Production, Scale, Agentic enterprise.
  - KPI dimensions: Adoption, Business value, Quality, Security and compliance, Reliability, Cost, Reuse, Governance.
  - The six program functions: cost management cycle, operating model and forums, adoption program, measurement program, roadmap and maturity, continuous evaluation.
  - "Organizational objective" means the organization's own objective; "strategic objective" and "guiding principle" link the glossary on first use.
  - The consumer app is "the consumer Copilot app" (research R4).
- **Vision sentence.** Use it exactly: "From assisted work to delegated work: one trusted Copilot and Cowork platform that every employee uses, every leader can measure, and the organization keeps current." The same words go in the Summary, the README, and the poster vision band.
- **Diagrams.**
  - D-01-01 is inline Mermaid `flowchart TB`.
  - D-01-02 is a reference-style `.drawio.svg` with uncompressed draw.io XML, made with the session-local `gen_reference.py` (kept outside the repository); render a PNG and review it before use.
  - Both have Tier, Legend, Caption, Description, and Sources. D-01-02 also has `**Steps**:` matching its markers.
  - The Legend lists only the icon sets and gaps the diagram shows.
  - The diagram Sources line cites "North Star design ([decision log](../12-appendix/decision-log.md), DR-138)" plus the icon sources.
- **Illustrations** (DR-136 method). Each one is:
  - an icon-free, text-free background from the image tool;
  - scaled to about 1200 pixels wide and embedded as a JPEG in an SVG composition made with the session-local `compose_011.py`;
  - overlaid with official icons in white circles, unmodified, product and group names as SVG text pills, and a corner label "Illustrative";
  - at most about 400 KB, stored as `docs/01-vision-and-scope/images/<name>.svg`, which is both the source and the displayed image;
  - referenced outside `## Diagrams` with alt text and the caption `*Illustrative; the diagrams on this page are authoritative.*`

  The raw PNG stays in the session folder and is never committed.
- **Tables.** Use the formats in [contracts/vision-artifacts.md](./contracts/vision-artifacts.md) and the rows in [data-model.md](./data-model.md).
- **Links.** Relative links only, relative to `docs/01-vision-and-scope/`. Verify each target exists before linking. Never delete a link to pass validation.
- **Verification** (FR-022).
  - Use the facts in [research.md](./research.md) R2 to R4, verified 2026-11-26.
  - Cite every product, availability, licensing, and naming claim with `[S-nnn]`, and label preview, Frontier, or changing items with status and date.
  - Research figures carry "Microsoft-reported" and "Work Trend Index, May 2026", and are never framed as a target or expected benefit (FR-009).
  - Where Microsoft is silent, write "not documented by Microsoft (verified 2026-11-26)".
- **Scope.** Copilot Studio appears only as a scope label, with no icon. The commercial cloud and one production tenant are assumed. Government and sovereign clouds are caveats.
- **Placeholders and confidentiality.** Organization-specific content uses angle-bracket placeholders. No customer data, tenant identifiers, personal data, prices, or secrets.
- **Decision tags.** Tags such as "decided …", "plan decision …", or "analysis decision …" are spec traceability; never copy them into `docs/`.
- **Icons.** Official icons only, unmodified, from the ignored `docs/assets/icons/`:
  - Microsoft Entra set (S-003): `entra/Microsoft Entra architecture icons - Oct 2023/Microsoft Entra color icons SVG/Microsoft Entra ID color icon.svg`;
  - Power Platform set (S-073): `powerplatform/Agent365_scalable.svg` only; never Copilot Studio;
  - Microsoft 365 generic glyphs (S-002) from `m365/Microsoft Blue/48x48 Dark Blue Icon/`: `People.svg`, `Bot.svg`, `Lock Shield.svg`, `Data Trending.svg`, `Arrow Sync.svg`, `Cloud.svg`, `Building.svg`, `People Team.svg`, `Megaphone Loud.svg`, `Shapes Three.svg`, `Flag.svg`, `Checkmark Circle.svg`;
  - there is no official icon for Microsoft 365 Copilot, Copilot Chat, or Copilot Cowork, so use a labeled neutral shape or a text pill and say so in the Legend.
- **Shared files.** These are edited by one task at a time, so tasks touching them are not `[P]`: `docs/01-vision-and-scope/index.md`, `docs/12-appendix/*.md`, `docs/README.md`, `docs/contributing.md`, and `docs/02-target-architecture/context-and-capabilities.md`.
- **Line endings.** The docs and spec files use CRLF. Preserve each file's line endings, and normalize mixed endings after editing.
- **Sources.**
  - The reserved ids S-553 to S-557 are in the session file `sources-012-rows.json` (T001).
  - The task that first cites a source registers it in the same task with `sources_012.py add <ids>`, so no registered source is ever uncited.
  - Add `01` to the `Used in` column of a reused source with `sources_012.py used 01 <ids>` when first cited. T026 removes `01` from sources the page no longer cites.

---

## Phase 1: Setup

- [X] T001 Confirm the setup and create the session-local helpers in `C:\Users\mabuss\.copilot\session-state\9b36c187-7e54-41d1-ac03-8b19f3b824d5\files\tools\` (not committed):
  - the branch is `012-vision-and-scope`, and `git check-ignore -v docs/assets/icons/entra` reports the icons as ignored;
  - every icon in the Icons rule exists;
  - `gen_reference.py` runs on `test-spec.json`;
  - `compose_011.py` runs on `specs\ill-platform-hero.json`;
  - Pillow imports in the session Python; if not, install it from the mirror with `python -m pip install --index-url https://packagefeedproxy.microsoft.io/pypi/simple pillow`;
  - create `sources_012.py` from `sources_011.py`: rows path `sources-012-rows.json`, retrieval date `2026-11-26`, default `Used in` `01`;
  - create `mark_012.py` from `mark_011.py`, with the path `specs\012-vision-and-scope\tasks.md`;
  - create `sources-012-rows.json` with five rows: `id`, `title`, `url`, `retrieved` 2026-11-26, `status`, `used_in` `01`, and `notes` with the page date and the fact used, taken from research R2 to R4.

    | Id | Title | URL | Status | Notes |
    |---|---|---|---|---|
    | S-553 | Copilot Cowork (Frontier) in GCC | https://learn.microsoft.com/en-us/copilot/cowork/cowork-government | preview | Page dated 2026-11-18 (updated 2026-11-26). Cowork available in GCC as Frontier; GPT-6.1 in Azure Government, no Anthropic models, web search off by default, web only, App Builder and functional plugins not available; covers GCC only, so GCC High and DoD not documented. |
    | S-554 | 2026 Work Trend Index Annual Report: Agents, human agency, and the opportunity for every organization | https://www.microsoft.com/en-us/worklab/work-trend-index/agents-human-agency-and-the-opportunity-for-every-organization | verified | Published 2026-05-05. Microsoft-reported research: survey of 20,000 AI users in 10 markets (2026-02-18 to 2026-04-20) and Microsoft 365 signals. Figures used: 66% say AI lets them spend more time on high-value work; organizational factors account for twice the reported AI impact of individual effort; 19% of AI users are in the Frontier. Not product documentation. |
    | S-555 | What is Microsoft Security Copilot? | https://learn.microsoft.com/en-us/copilot/security/microsoft-security-copilot | verified | Product name: Microsoft Security Copilot, a security analysis solution for defenders. Named as out of scope only. |
    | S-556 | About GitHub Copilot | https://docs.github.com/en/copilot/get-started/about-github-copilot | verified | Official GitHub Docs (GitHub is a Microsoft company). Product name: GitHub Copilot, an AI assistant for software development. Named as out of scope only. |
    | S-557 | FAQs about AI capabilities in Dynamics 365 | https://learn.microsoft.com/en-us/dynamics365/copilot/faqs-about-ai-dynamics365 | verified | Names "Copilot in Dynamics 365 and Power Platform". Named as out of scope only. |

    Before reserving an id, search `docs/12-appendix/source-register.md` for the URL (including redirects). If it is already registered, drop the row and use the existing id. Re-open each URL on the authoring date and update the page date in `notes`.
- [X] T002 Commit the spec artifacts in `specs/012-vision-and-scope/` (`spec.md`, `plan.md`, `research.md`, `data-model.md`, `contracts/`, `quickstart.md`, `tasks.md`, `checklists/`) with `docs(spec): add vision and scope tasks`.

---

## Phase 2: Foundational (Blocking Prerequisites)

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T003 Add two rows to "Products and concepts" in `docs/12-appendix/glossary.md`, in the existing column format (Term | Definition | Source | Preferred name | Deprecated or avoided synonyms), source `[S-001]` (research R13; FR-023):
  - `Strategic objective`: one of the five outcome-based North Star objectives in [Vision and scope](../01-vision-and-scope/index.md), each with a desired outcome, the Microsoft products that realize it, KPI dimensions, delivering sections, and one accountable owner. The organization relates its own organizational objectives to them. Preferred name "strategic objective"; avoid "pillar".
  - `Guiding principle`: one of the six program principles in [Vision and scope](../01-vision-and-scope/index.md) that guide how the program decides and behaves. They are distinct from the section 02 platform principles, which apply them, and from the constitution's documentation principles. Preferred name "guiding principle"; avoided synonym "–".
- [X] T004 Add decision records to `docs/12-appendix/decision-log.md` after DR-137, in the existing format (Status accepted; Date 2026-11-26; Context; Options considered; Decision; Consequences; Affects; Sources):
  - **DR-138** "Section 01 as one vision page with outcome objectives":
    - **Context**: the foundation page was a placeholder written before sections 02 to 11 matured, with five pillars and the constitution principles restated as guiding principles.
    - **Options**: an overview plus subpages; one page with design areas; one page without design areas.
    - **Decision**:
      - one page;
      - the vision sentence;
      - five outcome-based strategic objectives replacing the pillars, each with KPI dimensions, delivering sections, and one accountable owner. Objective 5 is owned by the platform owner, consistent with section 04's decision rights, section 09's Reuse owner, and section 11's currency owner;
      - six guiding principles mapped to the section 02 platform principles;
      - five stakeholder groups covering the thirteen roles;
      - no design areas, linking D-02-17 instead;
      - the "Vision on a page" poster, also shown after the case for change;
      - three illustrations, each with its reason: the hero catches the reader with the destination; the journey shows the path through the five stages, composed differently from section 02's; the outcomes image shows people benefiting next to the stakeholder table;
      - at most three Microsoft-reported figures from the 2026 Work Trend Index, never targets;
      - the README teasers copied word for word;
      - each objective names two or three realizing Microsoft products, and the poster's principle chips and stage chevrons name their realizing products and capabilities (constitution Principle I);
      - the "Trust first" principle opens with Zero Trust and least privilege by default (constitution Principle IV);
      - dated product status appears once, under Known limitations;
      - the page targets about 1,600 words, with a stop at 1,700.
    - **Consequences**: section 01 is the single home of the vision, objectives, principles, scope, and reading paths; section 02's known limitation about the rewrite is removed.
    - **Affects**: 01-vision-and-scope, 02-target-architecture, README, contributing, 12-appendix.
    - **Sources**: [S-001].
  - **DR-139** "Other Copilot-branded products and personal accounts out of scope":
    - **Context**: "Copilot" is a family name, and sections 02 to 11 never mention the other products.
    - **Decision**: the North Star covers Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork for work or school accounts on any supported client. GitHub Copilot, Microsoft Security Copilot, and Copilot in Dynamics 365 and Power Platform are out of scope, named once in section 01. Personal Microsoft accounts are out of scope, including Cowork for personal accounts and the consumer Copilot app. A request to bring one into the program follows the section 04 exception path. It complements DR-003.
    - **Affects**: 01-vision-and-scope, 12-appendix.
    - **Sources**: [S-555], [S-556], [S-557], [S-021].

  Register S-555, S-556, and S-557 in this task with `sources_012.py add S-555 S-556 S-557` before DR-139 cites them (depends on T001). Section 01 cites them later, in T012.
- [X] T005 Replace `docs/01-vision-and-scope/index.md` with the page skeleton of [contracts/vision-page.md](./contracts/vision-page.md) (FR-001):
  - front matter exactly as in the contract, with `last-reviewed: 2026-11-26` and a draft `length-justification` (finalized in T032);
  - `# Vision and scope`;
  - the ten required headings in order;
  - under Key considerations, the headings `### Case for change`, `### Strategic objectives`, `### Guiding principles`, `### Who benefits and where to start`, `### Scope and boundaries`, and `### Journey and steering`, in that order;
  - `## Deferred detail` with exactly these lines (research R12):
    - `- Scope decision rules and risk appetite: [Policy framework](../04-governance-operating-model/policy-framework.md)`
    - `- Deferred: Non-commercial cloud guidance (deepen in 12-appendix)`
    - `- Deferred: Organization-specific objectives, goal mapping, and deviations (deepen in an organization-specific annex, outside the North Star)`
  - `## Related sections` with links to the [section 02 overview](../02-target-architecture/index.md), the [glossary](../12-appendix/glossary.md), and the [decision log](../12-appendix/decision-log.md); later tasks add section links only where needed.

  All old content is removed: the five pillars, the restated constitution principles, the audiences table, the topic map, the old D-01-01 and D-01-02 blocks, and the old known limitations. Keep `diagrams/north-star-scope.drawio.svg` until T007 deletes it.

**Checkpoint**: Glossary terms, decision records, and the page skeleton exist; the story blocks can be written.

---

## Phase 3: User Story 1 - Grasp the North Star in minutes (Priority: P1) 🎯 MVP

**Goal**: A stakeholder opening section 01 understands, within a few minutes, what the program aims for, why now, what it delivers, where its boundaries are, and how it grows.

**Independent Test**: A stakeholder who hasn't read the documentation reads the page and the poster for five minutes, then states the vision, at least three strategic objectives, and the main scope boundaries (spec US1, SC-001).

- [X] T006 [P] [US1] Create the hero illustration `docs/01-vision-and-scope/images/vision-hero.svg` (research R11; FR-006):
  - **Background**: generate it with the image tool from the prompt in [contracts/vision-artifacts.md](./contracts/vision-artifacts.md#illustrations): a bright guiding star above a connected organization at dawn, with people in buildings and open spaces linked by soft light threads; no text, logos, icons, layers, domes, paths, or stages.
  - **Composition**: compose it with `compose_011.py` from a new session spec `specs\ill-vision-hero.json`, with:
    - text pills "Microsoft 365 Copilot" and "Copilot Cowork";
    - the Microsoft Entra ID and Microsoft Agent 365 icons in white circles with the pill "Trusted by design";
    - the corner label "Illustrative".
  - **Checks**:
    - at most about 400 KB, with a JPEG background about 1200 pixels wide;
    - render to PNG in color and grayscale and review: no model-drawn text or logos;
    - the motif must read as the destination, not section 02's platform hero (layers under a dome) and not a path.
- [X] T007 [P] [US1] Create the poster `docs/01-vision-and-scope/diagrams/vision-on-a-page.drawio.svg` (D-01-02, about 1600 × 900; FR-005, FR-007), using `gen_reference.py` and a new session spec `specs\01-02-vision-on-a-page.json`, with the layout in [contracts/vision-artifacts.md](./contracts/vision-artifacts.md#d-01-02--vision-on-a-page-product-specific):
  1. **Vision band**: the vision sentence word for word (marker 1).
  2. **Objective cards** (marker 2): five cards with name and desired outcome from [data-model.md](./data-model.md#strategic-objectives), with the glyphs `People`, `Bot`, `Lock Shield`, `Data Trending`, and `Arrow Sync`.
  3. **Principle chips** (marker 3): six chips with the principle names, each naming the one to three poster products of [data-model.md](./data-model.md#guiding-principles) (for example Trust first: Microsoft Entra, Microsoft Purview, Microsoft Agent 365, with their official icons where they exist; names checked against the glossary and the section 02 catalog).
  4. **Scope band** (marker 4):
     - **In scope**: labeled neutral shapes for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork.
     - **Out of scope**: dashed labels with no icons for Copilot Studio, other Copilot-branded products, and personal Microsoft accounts.
     - **Assumptions**: `Cloud` glyph "Commercial cloud"; `Building` glyph "One production tenant"; Microsoft Entra ID and Microsoft Agent 365 icons with "License baseline: Microsoft 365 E5 + Microsoft 365 Copilot; Agent 365 or E7 for Agentic enterprise".
  5. **Stage chevrons** (marker 5): Foundation, Controlled pilot, Production, Scale, and Agentic enterprise, with a gate badge between stages; each chevron names the main capability it unlocks from the poster capability column of [data-model.md](./data-model.md#maturity-stage-summary) (the section 10 overview's capabilities column), with no criteria or durations.

  Constraints:
  - no design area cards and no platform components (FR-005, FR-014);
  - render to PNG at 1600 × 900 in color and grayscale; check legibility at slide size and no overlaps.

  Then delete `docs/01-vision-and-scope/diagrams/north-star-scope.drawio.svg` with `git rm`.
- [X] T008 [US1] Write the opening of `docs/01-vision-and-scope/index.md` (FR-004, FR-008; SC-009):
  - **Hero**: under the H1, the hero image `![<alt, 30 words or fewer: a guiding star above a connected organization where people work alongside Microsoft 365 Copilot and Copilot Cowork>](./images/vision-hero.svg)` and the caption line (depends on T006).
  - **`## Summary`** (at most 150 words; budget 130), in this order:
    1. the vision sentence exactly;
    2. one elaboration sentence: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork as one enterprise platform to adopt, govern, and evolve, not a license rollout;
    3. one sentence naming the five strategic objectives;
    4. one scope sentence: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork in scope; Copilot Studio out; the commercial cloud and one production tenant assumed;
    5. optionally, one sentence pointing to the poster below.
  - **`## Purpose and audience`** (budget 40; no table): two or three sentences naming the five stakeholder groups (leadership and sponsors; business and finance; program and adoption; architecture, platform, and makers; security, compliance, and operations), pointing to the table under "Who benefits and where to start", and linking the [glossary](../12-appendix/glossary.md).
- [X] T009 [US1] Write `### Case for change` (budget 100) and the early poster image in `docs/01-vision-and-scope/index.md` (FR-009, FR-020; research R3):
  - **Facts from sections 02 to 11**, cited or linked:
    - Cowork performs multi-step work and asks for approval before each action [S-021];
    - agents and extensions are built and published at scale ([section 06](../06-extensibility/index.md));
    - Microsoft changes Copilot every month, and the program evaluates each change [S-497] ([section 11](../11-continuous-evaluation/index.md)).
  - **Exactly three figures**, each labeled "Microsoft-reported (Work Trend Index, May 2026)" [S-554]:
    - 66% of AI users say AI lets them spend more time on high-value work;
    - organizational factors account for twice the reported AI impact of individual effort;
    - 19% of AI users are in the "Frontier", where capability and organizational readiness reinforce each other.

    Frame them as why the program, not tools alone, decides value; never as a target or expected benefit.
  - **Early poster image** (budget 40): directly after the block, `![<alt, 30 words or fewer>](./diagrams/vision-on-a-page.drawio.svg)` with a one-line caption pointing to "D-01-02 under Diagrams" and to the [North Star enterprise architecture](../02-target-architecture/index.md) (D-02-17) (depends on T007).

  Register S-554 in this task with `sources_012.py add S-554`, and add `01` to the Used in of S-021 and S-497 with `sources_012.py used 01 S-021 S-497` if missing.
- [X] T010 [US1] Write the D-01-02 block under `## Diagrams` in `docs/01-vision-and-scope/index.md`, after the place reserved for D-01-01 (FR-005, FR-020; depends on T007):
  - `### D-01-02 – Vision on a page`, with `**Tier**: product-specific` and `![<alt>](./diagrams/vision-on-a-page.drawio.svg)`;
  - `**Steps**:` five items matching markers 1 to 5; steps 3 and 5 say that the chips name the realizing products and the chevrons the capability each stage unlocks;
  - `**Legend**`: the Microsoft Entra ID icon [S-003], the Microsoft Agent 365 icon from the Power Platform set [S-073], and the generic Microsoft 365 glyphs used (People, Bot, Lock Shield, Data Trending, Arrow Sync, Cloud, Building) [S-002]. It states that Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork have no official icon and are labeled neutral shapes, that products and capabilities named on the principle chips and stage chevrons without an official icon in the listed sets are text labels, and that out-of-scope items carry no icon;
  - `**Caption**`: supports the decision on what the program aims for and where its boundaries are, and links [D-02-17](../02-target-architecture/index.md) for how the platform is built;
  - `**Description**`: one paragraph walking the five rows;
  - `**Sources**`: "North Star design ([decision log](../12-appendix/decision-log.md), DR-138, DR-139)", [S-002], [S-003], [S-073].

  Add `01` to the Used in column of S-073 if missing (S-002 and S-003 already list `01–11 (icons)`).

**Checkpoint**: The opening, case for change, and poster stand alone; a reader can run the US1 test.

---

## Phase 4: User Story 2 - Know what's in scope and what isn't (Priority: P1)

**Goal**: A reader classifies any request, product, account type, or environment as in scope, out of scope, or in scope with a caveat, and knows where to go next.

**Independent Test**: Using only section 01, a reader classifies the 10 sample requests in [quickstart.md](./quickstart.md#5-reader-tests-spec-success-criteria) and names the next step, with at least 9 of 10 correct in under 10 minutes (spec US2, SC-002).

- [X] T011 [US2] Write `### Scope and boundaries` in `docs/01-vision-and-scope/index.md` (budget 150 for the table; FR-015). Use the table `| Boundary | What it covers |` with the rows In scope, Out of scope, Assumptions, Caveats, and Status of facts, from [data-model.md](./data-model.md#scope-items):
  - **In scope**: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork for work or school accounts on any supported client, and the Microsoft products and organization-built parts that extend, ground, control, and observe them [S-020], [S-021]. Link the [section 02 catalog](../02-target-architecture/logical-architecture.md).
  - **Out of scope**:
    - Copilot Studio as a design basis (a scope label only; see [section 02](../02-target-architecture/context-and-capabilities.md) and [DR-003](../12-appendix/decision-log.md));
    - personal Microsoft accounts, including Cowork for personal accounts and the consumer Copilot app [S-021] (the dated preview label stays under Known limitations) ([DR-139](../12-appendix/decision-log.md));
    - other Copilot-branded products: GitHub Copilot [S-556], Microsoft Security Copilot [S-555], and Copilot in Dynamics 365 and Power Platform [S-557], each named once ([DR-139](../12-appendix/decision-log.md));
    - other AI platforms, except as [AI outside the platform](../02-target-architecture/data-identity-security-flows.md);
    - organization-specific decisions and data.
  - **Assumptions**:
    - the Microsoft commercial cloud;
    - one production tenant ([tenant and environments](../08-integration-workflows/tenant-and-environments.md));
    - the license baseline: Microsoft 365 E5 plus Microsoft 365 Copilot, with Microsoft Agent 365 [S-024] or Microsoft 365 E7 [S-069] for the Agentic enterprise stage. Link [solution architecture](../02-target-architecture/solution-architecture.md).
  - **Caveats**:
    - government clouds: features and availability differ for Copilot and Cowork; see Known limitations [S-023], [S-553], [S-549], [S-224]. The dated detail lives only under Known limitations (T013);
    - organizations without the assumed licenses: the vision holds; link the E3 fallbacks in the [control baseline](../05-security-compliance-responsible-ai/control-baseline.md) and the plans in [purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md).
  - **Status of facts**: product facts are verified on Microsoft Learn on the dates in the [source register](../12-appendix/source-register.md); preview and limited items are labeled.

  Run `sources_012.py add S-553`. Run `sources_012.py used 01` for S-023, S-024, S-069, S-224, and S-549 where `01` is missing.
- [X] T012 [US2] Write the **How to use this North Star** paragraph right after the scope table in `docs/01-vision-and-scope/index.md` (budget 55; FR-016). It has three or four sentences:
  - the scope boundaries above are fixed;
  - defaults labeled adjustable in sections 03 to 11 may be changed;
  - the organization records each deviation as a decision in its organization-specific annex;
  - where a control is involved, the deviation is an exception with owner, rationale, and expiry, using the [exception template](../12-appendix/exception-template.md) through [approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md). Requests outside the scope take the same path.

  Confirm the boundaries agree with the section 02 scope boundary (`docs/02-target-architecture/context-and-capabilities.md`) and DR-003.
- [X] T013 [US2] Write the scope-related bullets of `## Known limitations and status` in `docs/01-vision-and-scope/index.md` (shared budget 80). This block is the one home of dated product status; the scope table cites source ids only:
  - Cowork for personal accounts is in preview (verified 2026-11-26) [S-021];
  - government clouds: Copilot is available in GCC, GCC High, and DoD, with differing features and later releases [S-023]; Cowork in GCC is a Frontier feature, and Microsoft doesn't document Cowork for GCC High or DoD [S-553]; OpenAI-operated models, Frontier, and Deferred release aren't available there [S-549], [S-224] (verified 2026-11-26);
  - Microsoft Agent 365 is generally available for the Commercial segment (verified 2026-11-24) [S-024];
  - Learn names the work app "Microsoft Copilot" and the chat "Microsoft Copilot Chat"; this North Star keeps the glossary names (verified 2026-11-26) [S-020].

  Add each cited source to `## References` in the format `- [S-nnn] <title>: <url>`.
- [X] T014 [US2] Remove the bullet "Section 01 will be rewritten after sections 02 to 12; …" from `## Known limitations and status` in `docs/02-target-architecture/context-and-capabilities.md`, keeping the Learn naming bullet; change nothing else on that page (FR-023; SC-011).

**Checkpoint**: The scope block, the exception path, and the caveats are complete; the US2 test can run.

---

## Phase 5: User Story 3 - Connect the program to the organization's objectives (Priority: P1)

**Goal**: A business owner or program lead maps the strategic objectives to the organization's objectives and sees how each objective is delivered, measured, and owned.

**Independent Test**: For each strategic objective, a reader names its desired outcome, KPI dimensions, delivering sections, and owner role in under 10 minutes (spec US3, SC-003).

- [X] T015 [US3] Write `### Strategic objectives` in `docs/01-vision-and-scope/index.md` (budget 235; FR-010):
  - One intro sentence linking the [strategic objective](../12-appendix/glossary.md) term and the [KPI catalog](../09-measurement-kpis/kpi-catalog.md).
  - The table `| Objective | Desired outcome | Realized by | Evidence (section 09) | Delivered by | Owner |` with the five rows of [data-model.md](./data-model.md#strategic-objectives):
    - **Realized by**: the two or three products of the data model, with names checked against the [glossary](../12-appendix/glossary.md) and the [section 02 catalog](../02-target-architecture/logical-architecture.md) before writing;
    - **Delivered by**: short section links such as `[07](../07-adoption-change/index.md)`;
    - **Owner**: "<accountable> (<contributor>, <contributor>)", for example "platform owner (enterprise architect, program lead)" for objective 5.
  - Data-model constraints, verbatim:
    - "Exactly 5 rows; names are outcomes, not platform capabilities";
    - "All eight KPI dimensions appear: Adoption, Business value, Quality, Security and compliance, Reliability, Cost, Reuse, and Governance";
    - "Delivering sections together cover 02 to 11";
    - "One accountable owner per row, and at most two contributors per row";
    - "No numeric targets, thresholds, or prices";
    - "Every row names two or three realizing Microsoft products or capabilities, with names verified against the glossary and the section 02 catalog (constitution Principle I); desired outcomes stay within about 10 words".
- [X] T016 [US3] Write the goal-mapping chain directly below the objectives table in `docs/01-vision-and-scope/index.md` (budget 50; FR-012):
  - one sentence saying the organization relates each of its organizational objectives (and its digital transformation strategy) to one or more strategic objectives, so each [wave outcome](../07-adoption-change/adoption-strategy.md) has an objective to serve;
  - the one-row table `| Organizational objective | Strategic objective | KPI dimension | Wave outcome |` with `<organizational objective>`, `1 Better everyday work`, `Adoption, Business value`, and `<wave outcome with baseline>`.

  Data-model constraint, verbatim: "The example uses placeholders only. Section 01 states no organization-specific objectives."
- [X] T017 [US3] Write the D-01-01 block under `## Diagrams` in `docs/01-vision-and-scope/index.md`, before D-01-02 (FR-005; research R10):
  - `### D-01-01 – From vision to outcomes` and `**Tier**: generic`;
  - a Mermaid `flowchart TB`:
    - `V["Vision: from assisted work to delegated work"]`;
    - a subgraph `OBJ["Strategic objectives"]` with `O1` to `O5` (short names);
    - `S["Sections 02 to 11 deliver"]` and `G["Stakeholder outcomes: five groups"]`;
    - edges `V --> O1..O5`, `O1..O5 --> S`, `S --> G`, and `G -.->|"stage gates measure outcomes and steer the next stage"| OBJ` (back to the objectives; the vision stays fixed);
    - no planes, components, or product names;
  - Legend, Caption (supports the decision on how the objectives connect the vision to outcomes and evidence), Description, and Sources "North Star design ([decision log](../12-appendix/decision-log.md), DR-138)".

  Render it in the session Mermaid harness (`files\mermaid\`) and confirm the dashed edge is drawn dashed and ends at the objectives subgraph.

**Checkpoint**: Objectives, the chain, and the generic diagram are complete; the US3 test can run.

---

## Phase 6: User Story 4 - Find my starting point (Priority: P2)

**Goal**: Each of the thirteen canonical roles finds where to start and which sections matter most.

**Independent Test**: For each canonical role, a reader reaches the role's first starting page in under two minutes from section 01 (spec US4, SC-004).

- [X] T018 [P] [US4] Create `docs/01-vision-and-scope/images/outcomes-for-people.svg` (research R11):
  - **Background**: five groups of people in a bright open workplace, each in its own zone, with work flowing smoothly between them; no text, logos, or icons.
  - **Overlay**: five group pills (Leadership and sponsors; Business and finance; Program and adoption; Architecture, platform, and makers; Security, compliance, and operations), each with one glyph (`People Team`, `Data Trending`, `Megaphone Loud`, `Shapes Three`, `Lock Shield`), and the "Illustrative" label.
  - **Checks**: at most about 400 KB; render and review in color and grayscale.
- [X] T019 [US4] Write `### Who benefits and where to start` in `docs/01-vision-and-scope/index.md` (budget 205 including the illustration; FR-011, FR-019):
  - the illustration `![<alt, 30 words or fewer>](./images/outcomes-for-people.svg)` and the caption (depends on T018);
  - the table `| Group | Roles | Desired outcome | Start here |` with the five rows of [data-model.md](./data-model.md#stakeholder-groups). Starting pages are links relative to `docs/01-vision-and-scope/`, each followed by its short question, separated by `;`;
  - one sentence linking topic routing to the [section 02 overview](../02-target-architecture/index.md) and the [documentation home](../README.md) instead of repeating it.

  Data-model constraints, verbatim:
  - "All thirteen canonical roles appear exactly once";
  - "Each outcome traces to at least one objective";
  - "Each group has two or three starting pages, each with a question";
  - "Starting pages together reach sections 02 to 11".

**Checkpoint**: Every role has a starting page; the US4 test can run.

---

## Phase 7: User Story 5 - See how the program grows and who steers it (Priority: P2)

**Goal**: A program lead or the AI council sees the journey from Foundation to Agentic enterprise, that each stage is evidence-gated, and who decides.

**Independent Test**: A reader names the five maturity stages in order, what each achieves, and who decides at a stage gate, and reaches section 10 in one click (spec US5).

- [X] T020 [P] [US5] Create `docs/01-vision-and-scope/images/journey-to-the-north-star.svg` (research R11):
  - **Background**: a voyage seen from the shore at dusk: a ship leaves a harbor and passes four lighthouses toward a star on the horizon; no text, logos, or icons.
  - **Overlay**: text labels at the harbor (Foundation) and the four lighthouses (Controlled pilot, Production, Scale, Agentic enterprise); the Microsoft Entra ID icon at Foundation and the Microsoft Agent 365 icon at Agentic enterprise; the "Illustrative" label.
  - **Checks**:
    - the composition must differ from `docs/02-target-architecture/images/maturity-journey.svg` (a rising path from left to right);
    - at most about 400 KB; render and review in color and grayscale.
- [X] T021 [US5] Write `### Journey and steering` in `docs/01-vision-and-scope/index.md` (budget 135; FR-017, FR-018):
  - **Journey**:
    - the illustration `![<alt, 30 words or fewer>](./images/journey-to-the-north-star.svg)` and the caption (depends on T020);
    - five list items from [data-model.md](./data-model.md#maturity-stage-summary), in the form `**<Stage>**: <what it achieves>`;
    - one sentence: the AI council advances a stage at its stage gate on evidence, see [Roadmap and maturity](../10-roadmap-maturity/index.md).

    Data-model constraint, verbatim: "No criteria, evidence, durations, or targets appear".
  - **Steering**: one or two sentences naming the executive sponsor, the AI council, the Copilot center of excellence, and the six program functions, linking [Governance and operating model](../04-governance-operating-model/index.md) and [Operations, governance, and adoption](../02-target-architecture/operations-governance-adoption.md).
- [X] T022 [US5] Write `## Recommendations` in `docs/01-vision-and-scope/index.md` (budget 100; FR-002): the five ordered first moves of [data-model.md](./data-model.md#first-moves-recommendations), one sentence each with one link to its home:
  1. name the executive sponsor and the AI council ([operating model](../04-governance-operating-model/operating-model.md));
  2. map the organizational objectives to the five strategic objectives (this page and [adoption strategy](../07-adoption-change/adoption-strategy.md));
  3. set the Foundation stage scope and its stage gate ([stage criteria](../10-roadmap-maturity/stage-criteria.md));
  4. fix oversharing before the first wave ([oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md));
  5. turn on measurement from day one ([KPI catalog](../09-measurement-kpis/kpi-catalog.md)).

  No procedures are restated.

**Checkpoint**: The journey, steering, and first moves are complete; the US5 test can run.

---

## Phase 8: User Story 6 - Trust the vision as Microsoft changes (Priority: P3)

**Goal**: An enterprise architect confirms that the principles and claims are traceable and current.

**Independent Test**: Every guiding principle traces to a section 02 platform principle or decision record, and every product or scope claim cites a source with a verification date (spec US6, SC-005, SC-006).

- [X] T023 [US6] Write `### Guiding principles` in `docs/01-vision-and-scope/index.md` (budget 130; FR-013):
  - one intro sentence: these program principles guide how the program decides; the section 02 [platform principles](../02-target-architecture/context-and-capabilities.md) apply them; the [constitution](../../.specify/memory/constitution.md) governs how the documentation is written. Link the [guiding principle](../12-appendix/glossary.md) term;
  - the table `| Principle | What it means | Applied by |` with the six rows of [data-model.md](./data-model.md#guiding-principles). Applied by names the platform principles and DR ids, each linking the [decision log](../12-appendix/decision-log.md).

  Data-model constraint, verbatim: "Every principle names at least one platform principle or decision record. All six section 02 platform principles appear in the Applied by column." The "Trust first" row's meaning opens with "Zero Trust and least privilege by default" (constitution Principle IV).

  Check that the constitution link resolves from `docs/01-vision-and-scope/`. If the validator rejects links outside `docs/`, name the constitution in text instead.
- [X] T024 [US6] Complete the remaining blocks of `docs/01-vision-and-scope/index.md`:
  - **`## Security, governance, and measurement implications`** (budget 70), three bullets:
    - security (constitution Principle IV): objective 3 and "Trust first" are realized through [Microsoft Entra identity and access](../05-security-compliance-responsible-ai/identity-and-access.md), [Microsoft Purview data protection](../05-security-compliance-responsible-ai/data-protection.md), [oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md), [responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md), and audit and residency in [compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md); name all six;
    - governance: the AI council owns the principles, and deviations follow "How to use this North Star", linking [section 04](../04-governance-operating-model/index.md);
    - measurement: each objective names its KPI dimensions, linking [section 09](../09-measurement-kpis/index.md).
  - **Known limitations**: add one bullet: the case for change figures are Microsoft-reported survey results from May 2026, not North Star targets [S-554].
  - **Related sections**: add [Licensing and cost](../03-licensing-and-cost/index.md), [Adoption and change](../07-adoption-change/index.md), and [Roadmap and maturity](../10-roadmap-maturity/index.md) if they are not yet linked.
  - **`## References`**: every `[S-nnn]` cited on the page, once each, in the format `- [S-nnn] <title>: <url>`, ordered as first cited.
  - Confirm that every product, availability, licensing, and naming claim on the page cites a source, and that preview, Frontier, or changing claims carry status and date (SC-006).
- [X] T025 [US6] Add a section `## Vision and scope items` before `## How to revalidate` in `docs/12-appendix/revalidation-checklist.md`, with the intro line "Pages to update: [Vision and scope](../01-vision-and-scope/index.md)." and these unchecked items:
  - Cowork availability by account type: work or school GA, personal accounts preview [S-021];
  - Copilot in GCC, GCC High, and DoD, and Cowork in government clouds (GCC Frontier; GCC High and DoD not documented) [S-023], [S-553];
  - the Work Trend Index figures used in the case for change and their date; replace them when a newer edition is published [S-554];
  - the names of the out-of-scope Copilot-branded products [S-555], [S-556], [S-557];
  - Microsoft Agent 365 availability and Microsoft 365 E7 contents for the license assumption [S-024], [S-069].
- [X] T026 [US6] Update `docs/12-appendix/source-register.md`:
  - S-023: retrieved `2026-11-26`; notes: "Page dated 2026-11-09 (updated 2026-11-10). Copilot is available in GCC, GCC High, and DoD; features can differ and releases lag commercial. Cowork in GCC is documented separately as Frontier [S-553]; GCC High and DoD not documented for Cowork."
  - Recompute the `Used in` column for every source section 01 cited before or cites now (S-002, S-003, S-006, S-020 to S-025, S-069, S-073, S-224, S-497, S-549, S-553 to S-557). Add `01` where the page cites the source; remove `01` where it no longer does. Keep `01–11 (icons)` entries unchanged.

  Confirm with the validator that no registered source is uncited.

**Checkpoint**: Principles are traceable and every claim is sourced and dated; the US6 test can run.

---

## Phase 9: Cross-Cutting Updates

**Purpose**: The README, contributing guide, and remaining registers, and the consistency sweep (FR-023).

- [X] T027 Update `docs/README.md` (depends on T008 and T011):
  - `## Vision`: replace the paragraph with the vision sentence word for word, followed by `See [Vision and scope](./01-vision-and-scope/index.md).`
  - `## Scope`: replace the bullets with the Summary's scope sentence word for word, followed by the same link. This removes the cloud assumption and status-of-facts bullets, which now live in section 01.
  - Section table: change the section 01 purpose to "Vision, strategic objectives, guiding principles, scope, and where each reader starts". The status stays foundation.
  - Leave the Audiences block, the topic table, and D-00-01 unchanged.
- [X] T028 Update `docs/contributing.md`:
  - topic lookup: keep "Which products and clouds are covered"; add "Program vision, strategic objectives, and guiding principles" and "Where each role starts reading", both pointing to `[01 Vision and scope](./01-vision-and-scope/index.md)`;
  - follow-up table: keep `| 01 | Non-commercial cloud guidance | 12-appendix |`, and add `| 01 | Organization-specific objectives, goal mapping, and deviations | organization-specific annex (outside the North Star) |` after it;
  - confirm that every 01 follow-up row matches a `Deferred:` entry on the page.
- [X] T029 Update `docs/12-appendix/diagram-index.md` (FR-007): replace the D-01-01 and D-01-02 rows with `| D-01-01 | From vision to outcomes | generic | 01 | inline |` and `| D-01-02 | Vision on a page | product-specific | 01 | docs/01-vision-and-scope/diagrams/vision-on-a-page.drawio.svg |` (depends on T010 and T017).
- [X] T030 Update the Sections column in the first table of `docs/12-appendix/traceability.md`: keep `01` only in rows whose component or realizing product the rewritten page names (research R13). Expected:
  - keep `01` in Users and personas, Microsoft 365 Copilot experience, Copilot Cowork experience, Extensibility plane (the page names agents and the poster Copilot connectors), Control plane, and Observability;
  - remove it from Data and action plane, unless the final page names one of its products (for example Microsoft Graph or Work IQ).

  Change no other column (depends on T024).
- [X] T031 Search all of `docs/` for statements that conflict with the new section 01, and fix them:
  - references to the old D-01-01 or D-01-02 titles, `north-star-scope.drawio.svg`, "five pillars", or section 01 "being rewritten" (outside dated decision records);
  - "design area" on the page or poster;
  - inbound links to `01-vision-and-scope/index.md` that no longer fit their link text: section 02's "guiding principles" and "Program scope and vision", and section 07's "organizational objective … in Vision and scope".

  Keep corrections outside section 01 to FR-023; record any substantive one in DR-138's consequences.

---

## Phase 10: Polish & Validation

- [X] T032 Run `pwsh -File tools/validate-docs.ps1` across `docs/`, and fix all failures and warnings in `docs/01-vision-and-scope/index.md` and the edited files (0 and 0). Then run a session check script `check_012.py` (not committed) that implements [quickstart.md](./quickstart.md) section 2:
  - the word count by the validator method: target 1,600, at most 1,700; then finalize the `length-justification` sentence;
  - the Summary is at most 150 words, opens with the exact vision sentence, names the five objectives, and has the scope sentence;
  - the hero comes before `## Summary`; "Purpose and audience" has no table;
  - the Key considerations order;
  - reachability: the objectives, the stakeholder table, and the D-02-17 link reach the folders 02 to 11;
  - the README Vision and Scope sentences equal the section 01 sentences;
  - no "design area".

  Also confirm that:
  - `git ls-files docs/assets` prints nothing;
  - no file in `docs/` outside `12-appendix/decision-log.md` contains "decided 20", "plan decision", or "analysis decision";
  - S-553 to S-557 are each registered and cited;
  - the plan's Design Views link to `docs/01-vision-and-scope/diagrams/vision-on-a-page.drawio.svg` resolves.
- [X] T033 Render `docs/01-vision-and-scope/diagrams/vision-on-a-page.drawio.svg` (D-01-02) and the three illustrations in `docs/01-vision-and-scope/images/` to PNG (`render_011.py`, color and `--gray`), and D-01-01 in the Mermaid harness. Check, per [quickstart.md](./quickstart.md) section 4:
  - markers match the Steps; no overlaps; legible in grayscale;
  - legends list only the icons and gaps shown;
  - only official, unmodified icons, with no Copilot Studio icon;
  - no model-drawn text or logos;
  - each SVG is at most about 400 KB;
  - alt text is 30 words or fewer;
  - the three motifs are distinct (SC-008).
- [X] T034 Spot-check five claims in `docs/01-vision-and-scope/index.md` against their sources on the authoring date, and record the claim, source id, and outcome for the PR description (SC-006, FR-022):
  - Cowork for work or school accounts is GA and for personal accounts is in preview [S-021];
  - Cowork in GCC is Frontier and covers GCC only [S-553];
  - Copilot is available in GCC, GCC High, and DoD [S-023];
  - Microsoft Agent 365 is GA for the Commercial segment [S-024];
  - the three Work Trend Index figures and their publication date [S-554].
- [X] T035 Run the reader tests and the structural checks in [quickstart.md](./quickstart.md) (SC-001 to SC-011), including the 10 sample requests, and record the results for the PR description.
- [X] T036 Commit `docs/` and `specs/012-vision-and-scope/` with Conventional Commit messages, for example:
  - `docs(vision): rewrite vision and scope as one page`;
  - `docs(appendix): register vision and scope terms, decisions, and sources`;
  - `docs(readme): take vision and scope teasers from section 01`.

  Push the branch and open a pull request titled `docs(vision): rewrite vision and scope`. Using `--body-file`, include:
  - the constitution compliance check against the five core principles and the workflow gate (the plan's design views and traceability view);
  - the spot-check results, the reader test results, and the session check results.

---

---

## Phase 11: Illustrations without product icons (implementation request 2026-11-27)

**Purpose**: The hero and journey illustrations show no product icons or product names; the journey keeps its five stage labels.

- [X] T037 Record the request in `specs/012-vision-and-scope/` (spec Clarifications, FR-006, US1/AC4, Key Entities; plan; research R11; both contracts; quickstart) and add one sentence to DR-138's Decision in `docs/12-appendix/decision-log.md`: the hero and journey illustrations carry no product icons or product names, and the journey keeps its stage labels.
- [X] T038 [P] Recompose `docs/01-vision-and-scope/images/vision-hero.svg` from the same background with `compose_011.py`, removing the Microsoft Entra ID and Microsoft Agent 365 icons, their labels, the "Trusted by design" pill, and the "Microsoft 365 Copilot" and "Copilot Cowork" pills; keep the "Illustrative" label; update the SVG title and description in the session spec `specs\ill-vision-hero.json`.
- [X] T039 [P] Recompose `docs/01-vision-and-scope/images/journey-to-the-north-star.svg`, removing the Microsoft Entra ID and Microsoft Agent 365 icons and labels and keeping the five stage labels and the "Illustrative" label; update the SVG title and description in `specs\ill-journey-to-the-north-star.json`.
- [X] T040 Update the hero alt text in `docs/01-vision-and-scope/index.md` so it names no products (30 words or fewer); render both illustrations in color and grayscale; run `pwsh -File tools/validate-docs.ps1` (0 failures, 0 warnings) and the session check `check_012.py`; commit, push, and update the pull request description (depends on T037 to T039).

**Checkpoint**: The hero and journey illustrations carry no product icons or names.

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: none.
- **Foundational (Phase 2)**: depends on Setup. It blocks all stories: the glossary terms, the decision records (DR-139 needs S-555 to S-557 registered), and the page skeleton.
- **User stories (Phases 3–8)**: depend on Foundational. Each story writes its own blocks of the same page, so the page tasks run one at a time. The visual tasks (T006, T007, T018, T020) are separate files and run in parallel.
- **Cross-cutting (Phase 9)**: T027 needs the Summary (T008) and scope (T011); T029 needs both diagram blocks (T010, T017); T030 needs the final page (T024).
- **Polish (Phase 10)**: depends on all previous phases.

### User Story Dependencies

- **US1 (P1)**: independent after Foundational. T008 needs T006; T009 and T010 need T007.
- **US2 (P1)**: independent after Foundational. The Summary's scope sentence (T008) and the scope table (T011) must agree.
- **US3 (P1)**: independent after Foundational. The objective names in T015 must equal those in the Summary (T008) and on the poster (T007).
- **US4 (P2)**: independent; T019 needs T018. Starting pages must use the role names of the glossary.
- **US5 (P2)**: independent; T021 needs T020. The stage names must equal the poster chevrons (T007).
- **US6 (P3)**: runs after US1 to US5 have written their blocks, because T024 completes the References and T026 recomputes `Used in` from the final citations.

## Parallel Example: After Phase 2

```text
Task: "Create the hero illustration docs/01-vision-and-scope/images/vision-hero.svg"                    (T006)
Task: "Create the poster docs/01-vision-and-scope/diagrams/vision-on-a-page.drawio.svg"                 (T007)
Task: "Create docs/01-vision-and-scope/images/outcomes-for-people.svg"                                   (T018)
Task: "Create docs/01-vision-and-scope/images/journey-to-the-north-star.svg"                             (T020)
```

The page blocks (T008 to T017, T019, T021 to T024) run one at a time in `docs/01-vision-and-scope/index.md`. Register tasks run one at a time.

## Implementation Strategy

### MVP (User Story 1)

1. Phases 1 and 2.
2. Phase 3: the hero, Summary, Purpose and audience, case for change, and the poster (early image and D-01-02).
3. Run the US1 test. The other blocks stay empty under their headings until their stories run.

### Incremental Delivery

1. US1, then US2, then US3 (P1: the opening and poster; scope and the exception path; objectives, chain, and D-01-01).
2. US4, then US5 (stakeholder groups; journey, steering, and first moves).
3. US6 (principles, implications, references, and registers).
4. README, contributing guide, diagram index, traceability, the consistency sweep, and polish, then the PR.

### Notes

- Never commit icon sets, raw generated images, customer data, tenant identifiers, or secrets.
- Mark tasks done with `mark_012.py <Txxx>` as they complete, and commit after each phase with `type(scope): description`.

## Phase 12: Convergence

- [X] T041 Rewrite `## Purpose and audience` in `docs/01-vision-and-scope/index.md` as two or three sentences of prose (budget 40 words, no table) that name the five stakeholder groups, point to the table under "Who benefits and where to start", and link the [glossary](../12-appendix/glossary.md); keep the validator word count at or below 1,700 by trimming prose elsewhere, never required items, per FR-004, FR-011, and the vision-page contract (partial)
- [X] T042 Link "strategic objectives" to the [glossary](../12-appendix/glossary.md) at its first use, in the Summary's objectives sentence of `docs/01-vision-and-scope/index.md`, leaving the vision and scope sentences unchanged so the README teasers still match, per FR-004 and the vision-page contract Terms rule (partial)
- [X] T043 Remove the blank line inside the `## Known limitations and status` list of `docs/01-vision-and-scope/index.md`, so the case-for-change figures bullet joins the list, per FR-002 and the vision-artifacts contract Known limitations format (partial)
- [X] T044 Finish recording the illustration request: in `specs/012-vision-and-scope/plan.md`, update the Icons bullet ("labeled neutral shapes or text pills") and Constitution Check row II ("Three illustrations … with official icons on top"), and in `research.md` R11's rationale ("they appear as text pills"), so they state that the hero and journey carry no product icons or product names and only the outcomes illustration carries official glyphs, per T037 (partial)
