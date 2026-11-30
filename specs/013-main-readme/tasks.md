# Tasks: Main README

**Input**: Design documents from `/specs/013-main-readme/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. Quality is enforced by `tools/validate-docs.ps1` (extended in US4 with the README checks and negative tests N1 to N6), the session check `check_013.py`, the banner review, and the reader test in [quickstart.md](./quickstart.md).

**Organization**: Tasks are grouped by user story. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: The user story the task belongs to (US1–US4)

## Authoring rules that apply to every task

- **One landing page.** The root `README.md` follows [contracts/readme-page.md](./contracts/readme-page.md): banner → `# Microsoft 365 Copilot and Cowork North Star` → overview → entry link → `## Strategic objectives` → `## Scope` → `## Target architecture` → `## Get started` → trademark line. Each story task writes its own block at its fixed position in the skeleton from T004 and never moves another block. `docs/README.md` stays unchanged.
- **Length.** "At most 200 counted words" (FR-003): rendered text only; alt text, the trademark line, link targets, link titles, image paths, and separators aren't counted. Each block keeps the budget of [research R1](./research.md#r1-readme-structure-wording-and-word-budget-fr-002-fr-003-fr-006-to-fr-014) (draft total 190). Alt text is "30 words or fewer". After each README task, run the word count of `check_013.py`.
- **Exact text.** These stay identical to their source, because the validator compares them:
  - vision sentence: "From assisted work to delegated work: one trusted Copilot and Cowork platform that every employee uses, every leader can measure, and the organization keeps current.";
  - scope sentence: "Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork are in scope; Copilot Studio is out; the commercial cloud and one production tenant are assumed.";
  - the five objective full names, as link titles with the first letter capitalized: "Better everyday work for every employee", "More work delegated safely to Cowork and agents", "Trusted and compliant AI on the organization's data", "Value proven and cost controlled", "Capabilities built once, reused, and kept current";
  - the purpose sentence, the first sentence of `docs/README.md`: "A general North Star architecture and adoption plan for Microsoft 365 Copilot and Copilot Cowork in an enterprise.";
  - the objective labels, the D-01-01 node labels without numbers: Better everyday work · Work delegated safely · Trusted and compliant AI · Value proven, cost controlled · Built once, reused, kept current.
- **Names.** Glossary component names: Users and personas, Microsoft 365 Copilot experience, Copilot Cowork experience, Extensibility plane, Data and action plane, Control plane, Observability. Maturity stages are "five evidence-gated maturity stages" without restating criteria.
- **Single homes** (FR-015). No content beyond the overview, objectives, scope, architecture summary, and the trademark line: no product claims, status, prices, numbers, badges, or further images.
- **Links.** Relative paths from the repository root, with the anchors of [research R2](./research.md#r2-link-targets-and-anchors-fr-007-fr-008-fr-011-fr-013). Link titles are used only on the five objective labels. Verify each target exists before linking.
- **Logo.** Only the Copilot logo from S-558 (`https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg`), unmodified and uniformly scaled, only in the banner, as the logo exception DR-140 under constitution Principle II (version 1.3.0). No other product icon, logo, or brand mark anywhere in the README or banner; never the Copilot Studio icon.
- **Generated images.** The image tool draws only the abstract background: no text, letters, logos, icons, people, or buildings. The raw image stays in the session folder `C:\Users\mabuss\.copilot\session-state\9b36c187-7e54-41d1-ac03-8b19f3b824d5\files\images\` and is never committed.
- **Shared files.** `README.md`, `tools/validate-docs.ps1`, and `docs/12-appendix/*.md` are edited by one task at a time.
- **Line endings.** All edited files use CRLF; preserve them and normalize mixed endings after editing.
- **Session tools.** Helpers live in `C:\Users\mabuss\.copilot\session-state\9b36c187-7e54-41d1-ac03-8b19f3b824d5\files\tools\` and are never committed. Mark tasks done with `python C:\Users\mabuss\.copilot\session-state\9b36c187-7e54-41d1-ac03-8b19f3b824d5\files\tools\mark_013.py <Txxx>`.
- **Package mirrors.** Install Python packages only from `https://packagefeedproxy.microsoft.io/pypi/simple`.

---

## Phase 1: Setup

- [X] T001 Confirm the setup and create the session helpers in `C:\Users\mabuss\.copilot\session-state\9b36c187-7e54-41d1-ac03-8b19f3b824d5\files\tools\` (not committed):
  - the branch is `013-main-readme`; Pillow imports (if not, `python -m pip install --index-url https://packagefeedproxy.microsoft.io/pypi/simple pillow`);
  - download `https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg` to `C:\Users\mabuss\.copilot\session-state\9b36c187-7e54-41d1-ac03-8b19f3b824d5\files\logo-013\logo_copilot.svg` and confirm it is the 20 × 20 Copilot logo (2,958 bytes on 2026-11-28; if the size changed, re-render it and note the new size for S-558);
  - create `mark_013.py` from `mark_012.py`, with the path `specs\013-main-readme\tasks.md`;
  - create `compose_banner_013.py`: reads a JSON spec (background path, crop band, logo path, tile and logo sizes and position, title lines, tagline, font sizes, title, desc) and writes an SVG with `viewBox="0 0 1536 384"`, a clip path with corner radius 16, `role="img"` and `aria-labelledby` to `title` and `desc`, the cropped background as JPEG (quality about 82, base64), a white rounded-square tile, the logo bytes base64-encoded unmodified in an `image` element, and white text with a subtle shadow in the font stack "Segoe UI, Arial, sans-serif"; it never adds an "Illustrative" label;
  - create `check_013.py` implementing [quickstart.md](./quickstart.md) section 3: the word count with the algorithm of [validator-readme-checks.md](./contracts/validator-readme-checks.md#word-count); the block order; the purpose sentence; the objective labels against the D-01-01 nodes; the seven component names; the six anchors of research R2 by GitHub slug rules; alt text at most 30 words; the banner size, dimensions, exactly one embedded logo, and no "Illustrative" text; git hygiene; and the DR-140, S-558 ("Used in" reads "root README (banner)"), contributing (Landing page bullet and Icons sentence), revalidation (Target architecture icon item names DR-140), and Sync Impact Report entries.
- [X] T002 Commit the spec artifacts in `specs/013-main-readme/` (`spec.md`, `plan.md`, `research.md`, `data-model.md`, `contracts/`, `quickstart.md`, `tasks.md`, `checklists/`) with `docs(spec): add main README tasks`.

---

## Phase 2: Foundational (Blocking Prerequisites)

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T003 Amend the constitution, then record the logo exception and its source in one task, so the logo is allowed before it's used and the new source is never uncited (FR-017, FR-018):
  - the constitution amendment of [research R11](./research.md#r11-constitution-amendment-for-the-logo-analysis-k1) is already applied and committed (`a816b7c`, Sync Impact Report updated during the second analysis pass): confirm `.specify/memory/constitution.md` reads version `1.3.0` with the **Logo exception** passage in Principle II;
  - append the S-558 row of [readme-artifacts.md](./contracts/readme-artifacts.md#source-register-s-558-in-docs12-appendixsource-registermd) to the table in `docs/12-appendix/source-register.md`, after S-557, with "Used in" `root README (banner)` and the byte size confirmed in T001;
  - append DR-140 "Copilot logo in the README banner" from the same contract to the end of `docs/12-appendix/decision-log.md`, with all eight required fields plus **Owner** ("repository maintainer") and **Expires** ("2027-11-28, or earlier when Microsoft publishes an official Copilot icon in one of its architecture icon sets; each quarterly compliance review re-checks the icon sets, and the owner renews or closes the exception at expiry");
  - DR-136 stays unchanged (research R8);
  - run `pwsh -File tools/validate-docs.ps1`: 0 failures, 0 warnings (DR ids sequential, S-558 cited).
- [X] T004 Replace the root `README.md` with the skeleton, in this order (FR-002):
  - `# Microsoft 365 Copilot and Cowork North Star`;
  - the entry link `**[Start reading the documentation →](docs/README.md)**`, so the README never loses its link to the entry point (FR-012);
  - the headings `## Strategic objectives`, `## Scope`, `## Target architecture`, and `## Get started`, each empty;
  - the trademark line as the last line, in italics: "*Microsoft, Microsoft 365, Copilot, and the Copilot logo are trademarks of the Microsoft group of companies. This project isn't affiliated with or endorsed by Microsoft.*" (research R6).

**Checkpoint**: The constitution allows the logo exception, the exception is recorded, and the README skeleton links the entry point. Commit `docs(appendix): record Copilot logo exception and source`, then `docs(readme): add landing page skeleton` (the constitution amendment is already committed).

---

## Phase 3: User Story 1 - Grasp the project at first sight (Priority: P1) 🎯 MVP

**Goal**: A first-time visitor sees the banner, the title, the purpose and vision, the five objectives, and the scope within a minute.

**Independent Test**: A person who hasn't seen the repository reads the README for 60 seconds and states the purpose, that Copilot Studio is out of scope, and at least three objectives (SC-001); the banner stays legible in light, dark, and grayscale (US1/AC3).

- [X] T005 [P] [US1] Generate the banner background with the image tool at 1536 × 1024 (landscape) with the prompt of [research R4](./research.md#r4-banner-background-and-composition-fr-004): "Wide abstract banner background: a smooth deep-blue to indigo gradient, a single bright four-pointed star on the right third with a soft glow, and a few fine, thin geometric lines and faint connected points sweeping from left to right. Minimal, calm, premium. No text, no letters, no logos, no icons, no people, no buildings." Keep the raw PNG in `C:\Users\mabuss\.copilot\session-state\9b36c187-7e54-41d1-ac03-8b19f3b824d5\files\images\`. View it: the central 1536 × 384 band has the star on the right third and a darker left half; it has no text, letters, logos, icons, people, or buildings. Regenerate up to three times otherwise.
- [X] T006 [US1] Write `C:\Users\mabuss\.copilot\session-state\9b36c187-7e54-41d1-ac03-8b19f3b824d5\files\specs\banner-013.json` and compose `docs/images/north-star-banner.svg` with `compose_banner_013.py`, per the banner table in [readme-artifacts.md](./contracts/readme-artifacts.md#banner-docsimagesnorth-star-bannersvg) (depends on T001, T005):
  - "1536 × 384 (`viewBox="0 0 1536 384"`), corners clipped with radius 16";
  - `title` "Microsoft 365 Copilot and Cowork North Star"; `desc` "Banner: the Copilot logo, the title Microsoft 365 Copilot and Cowork North Star, and the tagline From assisted work to delegated work, over an abstract blue gradient with a single star.";
  - the logo from `C:\Users\mabuss\.copilot\session-state\9b36c187-7e54-41d1-ac03-8b19f3b824d5\files\logo-013\logo_copilot.svg`, "scaled uniformly to about 140 pixels, on a white rounded-square tile about 168 pixels high, left";
  - the title "White, bold, about 46 pixels, two lines: 'Microsoft 365 Copilot and Cowork' and 'North Star'"; the tagline "'From assisted work to delegated work', white at about 70% opacity, about 26 pixels"; legible at the README's full width (about 830 pixels or more);
  - "Not present: any other product icon, logo, or brand mark; an 'Illustrative' label; a caption"; file size "at most about 400 KB".

  Render it with `render_011.py` in color and `--gray` and view both: the logo is drawn at full tile size (verified for this embedding on 2026-11-30; if a renderer shows it at 20 pixels, wrap the unchanged `image` element in a group scaled with `transform`, per [research R5](./research.md#r5-copilot-logo-source-and-embedding-fr-018), and never edit the logo's bytes), and the text and logo are legible. Also open the SVG in the integrated browser to confirm it renders the same.
- [X] T007 [US1] Above the title in `README.md`, add the banner image: `![Banner: the Copilot logo with the title Microsoft 365 Copilot and Cowork North Star and the tagline From assisted work to delegated work.](docs/images/north-star-banner.svg)`. Between the title and the entry link, add the overview paragraph: the purpose sentence, then the vision sentence, both exact (FR-004, FR-006; depends on T004, T006).
- [X] T008 [US1] Under `## Strategic objectives` in `README.md`, add one line of the five labels separated by ` · `, each linking `docs/01-vision-and-scope/index.md#strategic-objectives` with its full name as the link title, for example `[Better everyday work](docs/01-vision-and-scope/index.md#strategic-objectives "Better everyday work for every employee")`, in section 01's order; "exactly five" link titles in the README (FR-007).
- [X] T009 [US1] Under `## Scope` in `README.md`, add the scope sentence exactly, then `[Boundaries and caveats](docs/01-vision-and-scope/index.md#scope-and-boundaries)` (FR-008).

**Checkpoint**: The README opens with the banner, title, purpose, vision, objectives, and scope. Run the US1 test with the README preview. Commit `docs(readme): add banner, overview, objectives, and scope`.

---

## Phase 4: User Story 2 - Get into the documentation (Priority: P1)

**Goal**: Every visitor reaches the documentation entry point in one click, and each role knows where to start.

**Independent Test**: From the rendered README, reach `docs/README.md` in one click from a link before the first `##` heading, and section 01's starting pages by role in one click (SC-002).

- [X] T010 [US2] Under `## Get started` in `README.md`, before the trademark line, add one line of links separated by ` · `: `[Where each role starts](docs/01-vision-and-scope/index.md#who-benefits-and-where-to-start)` · `[All sections](docs/README.md#sections)` · `[Documentation home](docs/README.md)` · `[Contributing](docs/contributing.md)` · `[MIT License](LICENSE)` (FR-012 to FR-014).
- [X] T011 [US2] Confirm in `README.md` that the entry link from T004 sits directly after the overview paragraph and before the first `##` heading, and that every link target in the README exists (run `check_013.py` order and anchor checks) (FR-012, SC-002).

**Checkpoint**: The entry point is one click away at the top and at the end. Commit `docs(readme): add get started links`.

---

## Phase 5: User Story 3 - See the target architecture at a glance (Priority: P2)

**Goal**: A reader names the two experiences, the two shared planes, the Control plane, and Observability, sees their products in D-02-17, and reaches section 02 in one click.

**Independent Test**: After reading the architecture block, a reader names the seven components and reaches the D-02-17 block in section 02 in one click (US3).

- [ ] T012 [US3] Under `## Target architecture` in `README.md`, add (FR-009 to FR-011):
  - the two-sentence summary: "Users and personas reach two experiences, the Microsoft 365 Copilot experience and the Copilot Cowork experience, which run on a shared Extensibility plane and Data and action plane under one Control plane and one Observability component. The platform grows through five evidence-gated maturity stages." (all seven glossary component names);
  - the image `![North Star enterprise architecture: the seven components with their Microsoft products and official icons, the eleven sections around them, and the five maturity stages.](docs/02-target-architecture/diagrams/enterprise-architecture.drawio.svg)`, with the diagram file unchanged;
  - the caption line `*D-02-17 North Star enterprise architecture: [full diagram, legend, and steps](docs/02-target-architecture/index.md#d-02-17--north-star-enterprise-architecture); generic view: [D-02-01](docs/02-target-architecture/index.md#d-02-01--platform-at-a-glance); product facts are cited in the linked sections, with verification dates in the [source register](docs/12-appendix/source-register.md).*`, so both diagram tiers are one click away (constitution Principle II)

**Checkpoint**: The README is complete; run the word count (at most 200). Commit `docs(readme): add target architecture summary`, so the negative tests in T014 can restore it with `git checkout`.

---

## Phase 6: User Story 4 - Trust that the README stays right (Priority: P3)

**Goal**: The validator fails when the README's links or images break, its sentences or objective names drift from section 01, it stops naming a glossary component, or it exceeds 200 words; the contributing guide and revalidation checklist name the README.

**Independent Test**: Negative tests N1 to N6 each produce exactly their expected failure, and the validator passes again after each revert (SC-009).

- [ ] T013 [P] [US4] Add the "Root README" block to `tools/validate-docs.ps1`, after the "Links, source ids, content safety (all pages)" block and before "Git hygiene", per [validator-readme-checks.md](./contracts/validator-readme-checks.md) (FR-016):
  - inputs: `README.md` at `$Root` (missing: `README.md is missing at the repository root`); the section 01 Summary with links replaced by their text, split into sentences after `.`, `!`, or `?` followed by whitespace; vision = first sentence, objectives = the sentence containing `define success:`, scope = last sentence (missing: `README check: cannot read the <name> sentence from the section 01 Summary`);
  - R-LINK: targets matched by `\]\(([^)\s]+)(?:\s+"[^"]*")?\)` outside code fences resolve relative to the repository root; `http:`, `https:`, `mailto:`, and `#` targets skipped; anchors ignored; message `README.md:<line> broken link '<target>'`;
  - R-SAFE: the existing `$guid` and `$secret` patterns; messages `README.md contains a GUID-like identifier (possible tenant or object id)` and `README.md contains a possible secret`;
  - R-VISION and R-SCOPE: collapse runs of whitespace, including line breaks, to one space in the README text, then require the sentences verbatim; messages `README.md vision sentence differs from the section 01 Summary` and `README.md scope sentence differs from the section 01 Summary`;
  - R-OBJ: "exactly five" link titles matched by `\]\([^)\s]+\s+"([^"]+)"\)`; each, first letter lowercased, occurs in the objectives sentence, in order; messages `README.md has <n> objective link titles; expected 5`, `README.md objective '<title>' doesn't match the section 01 Summary`, `README.md objectives are out of order`;
  - R-COMP: every name in the existing `$components` list (the glossary's "Architecture components" table) occurs in the README text, collapsed as for R-VISION, exactly as written (case-sensitive); message `README.md doesn't name the component '<name>'`;
  - R-WORDS: the word count algorithm (remove code fences and HTML comments; remove images; replace links with their text; drop lines containing `are trademarks of the Microsoft group of companies`; remove HTML tags; count whitespace tokens containing `[\p{L}\p{N}]`); message `README.md has <n> words (limit 200)`;
  - add to the header synopsis: "and the repository's root README (links, images, sync with section 01, glossary component names, at most 200 words; specs/013-main-readme)".
- [ ] T014 [US4] Run `pwsh -File tools/validate-docs.ps1` on the completed README: 0 failures, 0 warnings, and the README word count equals `check_013.py`'s. Then run negative tests N1 to N6 of [validator-readme-checks.md](./contracts/validator-readme-checks.md#negative-tests-sc-009) one at a time on `README.md`, confirm exactly the expected failure (R-VISION, R-SCOPE, R-OBJ, R-WORDS, R-LINK, R-COMP), restore with `git checkout -- README.md` (committed at the end of Phase 5), and confirm the validator passes again; record the six results for the PR (depends on T007 to T013).
- [ ] T015 [P] [US4] In `docs/contributing.md`, per [readme-artifacts.md](./contracts/readme-artifacts.md#contributing-guide-docscontributingmd-conventions), word for word (FR-017): add the "Landing page" bullet at the end of the "Conventions" list, and append the logo exception sentence to the existing **Icons** bullet: "Where no official icon set has an icon for a named Microsoft product, the constitution's logo exception allows its official logo, unmodified, recorded in a decision record with source, owner, and expiry (for example DR-140)." Then, in the Sync Impact Report of `.specify/memory/constitution.md`, change "⚠ pending (specs/013-main-readme, task T015)" to "✅ updated (specs/013-main-readme)".
- [ ] T016 [P] [US4] In `docs/12-appendix/revalidation-checklist.md` (FR-017, FR-018):
  - "Target architecture items", "Pages to update": append "and the root [README](../../README.md) (component names)";
  - "Vision and scope items", "Pages to update": append "and the root [README](../../README.md)";
  - "Target architecture items", the existing item "Official icons for products that have none in the published sets: …": insert before its source ids "; when an official Microsoft 365 Copilot icon is published, replace the Copilot logo in the README banner and close or renew the logo exception DR-140 (expires 2027-11-28)", and add `[S-558]` to its source ids; no separate item.

**Checkpoint**: Drift, broken links, a missing component name, and growth past 200 words fail the validator. Commit `feat(validator): check root README links, sync, components, and length`, `docs(contributing): add landing page rule and logo exception`, and `docs(appendix): add README revalidation items`.

---

## Phase 7: Polish & Validation

- [ ] T017 Run `pwsh -File tools/validate-docs.ps1` (0 failures, 0 warnings, SC-008) and `python C:\Users\mabuss\.copilot\session-state\9b36c187-7e54-41d1-ac03-8b19f3b824d5\files\tools\check_013.py` (all PASS, [quickstart.md](./quickstart.md) section 3). Confirm `git ls-files docs/assets` prints nothing and no raw generated image is tracked. Then do the claims review of [quickstart.md](./quickstart.md#claims-review-sc-007): compare each README sentence, caption, and link text with its source in the "Exact text and its sources" table of [readme-page.md](./contracts/readme-page.md#exact-text-and-its-sources), and record the result for the PR (SC-007).
- [ ] T018 Review the banner and the README rendering ([quickstart.md](./quickstart.md) section 4): color and grayscale renders of `docs/images/north-star-banner.svg`; the README preview in the light and dark themes, wide and narrow; the banner and D-02-17 keep their own backgrounds; hovering each objective label shows its full name (FR-005, SC-006). Re-check on GitHub after the push in T020.
- [ ] T019 Run the reader test of [quickstart.md](./quickstart.md) section 5 (SC-001, SC-002) and record the result for the PR description.
- [ ] T020 Commit any remaining changes with a Conventional Commit message (each phase was committed at its checkpoint). Push the branch with `git push -u origin 013-main-readme` and open a pull request titled `docs(readme): rewrite main README landing page`. Using `--body-file`, include the constitution compliance check against the five core principles and the workflow gate; the constitution amendment to version 1.3.0 with its rationale, migration impact (none on existing documents), and Sync Impact Report, which a repository maintainer must approve before merge; the logo exception DR-140 (source S-558, owner, expiry 2027-11-28, mitigations); the negative test results (T014); the session check and claims review (T017); and the reader test (T019).

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: none.
- **Foundational (Phase 2)**: depends on Setup. It blocks all stories: the constitution amendment (already committed), DR-140, and S-558 must exist before the logo is used, and the skeleton fixes the block positions.
- **User stories (Phases 3–6)**: depend on Foundational. The README tasks (T007 to T012) edit the same file and run one at a time. T005, T013, T015, and T016 touch other files and can run in parallel with them.
- **Polish (Phase 7)**: depends on all previous phases.

### User Story Dependencies

- **US1 (P1)**: independent after Foundational. T006 needs T001 and T005; T007 needs T006.
- **US2 (P1)**: independent after Foundational; T011 checks the order once the overview (T007) exists.
- **US3 (P2)**: independent after Foundational.
- **US4 (P3)**: T013, T015, and T016 are independent; T014 needs the completed README (T007 to T012) and T013.

## Parallel Example: After Phase 2

```text
Task: "Generate the banner background with the image tool"                       (T005)
Task: "Add the Root README block to tools/validate-docs.ps1"                      (T013)
Task: "Add the Landing page bullet and Icons sentence to docs/contributing.md"   (T015)
Task: "Edit docs/12-appendix/revalidation-checklist.md"                            (T016)
```

The README blocks (T007 to T012) run one at a time in `README.md`.

## Implementation Strategy

### MVP (User Story 1)

1. Phases 1 and 2.
2. Phase 3: the banner, title, overview, objectives, and scope.
3. Run the US1 test. The entry link from the skeleton already works.

### Incremental Delivery

1. US1, then US2 (P1: first impression; navigation).
2. US3 (P2: architecture summary and D-02-17).
3. US4 (P3: validator checks, negative tests, contributing guide, revalidation checklist).
4. Polish, then the PR.

### Notes

- Never commit icon sets, the raw generated image, customer data, tenant identifiers, or secrets.
- Mark tasks done with `mark_013.py <Txxx>` as they complete, and commit at each phase checkpoint with the message given there (`type(scope): description`).
