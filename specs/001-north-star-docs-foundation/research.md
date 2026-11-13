# Research: North Star Documentation Foundation

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md) | **Date**: 2026-11-13

All Technical Context unknowns from the plan are resolved below. Product facts used here are
limited to tooling and licensing of diagram assets; product capability facts for the documentation
itself are verified during authoring (FR-019) and recorded in the source register.

## R1. Documentation format and layout

- **Decision**: Plain Markdown with relative links, one folder per section under `docs/`, each with
  an `index.md` page (about 1–2 pages) and an optional `diagrams/` folder. A single entry page
  `docs/README.md` indexes all sections; `docs/contributing.md` holds contributor guidance.
- **Rationale**: Matches the constitution (Markdown, relative links), renders natively on GitHub
  with no build step, keeps one home per topic (FR-004), and lets later specs deepen a section by
  adding pages inside its folder without moving anything (FR-005).
- **Alternatives considered**: Static-site generator (MkDocs, Docusaurus) — adds a toolchain and
  hosting decision that this first spec does not need, and can be layered on later because the
  content is plain Markdown. Single long document — fails navigation and one-home requirements.
  Wiki — outside version control and PR review.

## R2. Section folder naming

- **Decision**: Numbered, kebab-case folders (`01-vision-and-scope` … `12-appendix`). The section 12
  folder is named `appendix` to avoid confusion with `docs/reference/`, which holds the
  researcher's raw input and is excluded from version control by `.gitignore`.
- **Rationale**: Numbering gives a stable reading order and the layered progression required by
  constitution Principle III; stable folder names make links durable.
- **Alternatives considered**: Unnumbered names (reorder-friendly but lose reading order);
  `12-reference` (collides conceptually with `docs/reference/`).

## R3. Generic (vendor-neutral) diagrams

- **Decision**: Mermaid, written as fenced `mermaid` blocks inline in the section page, each
  wrapped with a title, legend, caption, and a text description (alt text equivalent).
- **Rationale**: GitHub renders Mermaid natively, diffs are readable in PRs, the source is the
  diagram (FR-018 editable source), and no additional tooling is required.
- **Alternatives considered**: PlantUML (needs a renderer); draw.io for everything (binary-like XML
  diffs for simple logical diagrams); images only (fails editable-source rule).

## R4. Product-specific diagrams with official icons

- **Decision**: draw.io diagrams saved as editable `*.drawio.svg` files (SVG that embeds the
  diagram source), stored in the section's `diagrams/` folder and referenced from the page with
  alt text, title, legend, and caption. Author with the draw.io VS Code extension
  (`hediet.vscode-drawio`) configured to save uncompressed XML so diffs stay readable.
- **Rationale**: One file is both the editable source and the exported image, so they cannot drift
  (FR-018). The extension is already available in the maintainers' editor, and the format renders
  on GitHub.
- **Alternatives considered**: Visio plus exported PNG (two artifacts to keep in sync, proprietary
  source); Mermaid with icon fonts (cannot use official icons); separate `.drawio` + `.svg` files
  (drift risk).

## R5. Official icon sources and usage rules

- **Decision**: Use only icons from official Microsoft sets: Microsoft 365 architecture icons and
  templates (Microsoft Learn), Microsoft Entra architecture icons (Microsoft Learn), and Microsoft
  Purview reference-diagram icons published by Microsoft; Azure architecture icons where an Azure
  service is shown. Do not crop, rotate, recolor, or distort icons, and do not use them to
  represent non-Microsoft products. Record the source and retrieval date of each icon set in the
  source register. Where no official icon exists (for example a brand-new Cowork capability), use a
  neutral labeled shape and record the gap.
- **Storage rule (clarified)**: The icon sets are downloaded and kept locally under `docs/assets/icons/`,
  which is ignored by Git; they are never committed. Draw.io embeds the shapes and images a diagram
  uses inside the `.drawio.svg` file itself, so a diagram renders and stays editable without the
  raw icon sets. Diagrams MUST NOT reference ignored paths.
- **Source order (clarified)**: (1) an official downloadable set; (2) where none exists for a product
  (for example Microsoft Purview or newer Cowork capabilities), icons taken from Microsoft's
  published reference diagrams for that product, with the page URL and retrieval date in the source
  register; (3) otherwise a labeled neutral shape, with the gap recorded in the source register and
  the diagram legend.
- **Rationale**: Satisfies constitution Principle II and the spec edge case on missing icons;
  Microsoft Learn states the usage terms (architecture, training, documentation use permitted;
  no modification; no use for own products or marketing).
- **Alternatives considered**: Community icon repositories — convenient but not authoritative;
  allowed only as a pointer to find the official asset, never as the recorded source.
- **Open item for implementation**: confirm each icon set's current download location and terms on
  the day of use (they move); record in the source register (FR-019, FR-020).

## R6. Source verification and citation convention

- **Decision**: Every product claim is cited with a Microsoft Learn link (preferred) and listed in
  `docs/12-appendix/source-register.md` with: id, title, URL, retrieval date, and status
  (`verified`, `preview`, `limited`, `unverified`, `draft-only`). Inline claims use short bracketed
  ids (for example `[S-014]`) and each section ends with a "References" list.
- **Rationale**: Gives a single place to revalidate sources (FR-019, SC-004), and lets the
  validator check that every cited id exists and every claim-bearing section has references.
- **Alternatives considered**: Footnotes per page (duplicates, hard to revalidate); bare URLs
  (no status or date).

## R7. Handling the researcher's draft

- **Decision**: Treat the PDF as an input. Reuse its structure (design areas, target-state layers,
  maturity stages, KPI dimensions, extensibility lifecycle, RACI idea) but re-verify each fact.
  Items found to diverge from official documentation, plus all Copilot Studio-centric content, are
  logged in the decision log with the resolution (FR-020, FR-021, SC-008). The draft is registered
  in the source register with status `draft-only`.
- **Rationale**: The draft itself warns of fast-changing terminology (for example "add-on" versus
  Basic/Premium naming) and mixes in Copilot Studio guidance that is out of scope.
- **Alternatives considered**: Copy the draft verbatim (propagates unverified claims and out-of-scope
  content); ignore it (wastes useful structure).

## R8. Validation approach

- **Decision**: A dependency-free PowerShell script (`tools/validate-docs.ps1`, runs on PowerShell 7
  on Windows, macOS, Linux and in CI) that checks the structure contracts: required sections and
  headings per page for sections 01–11, light checks (exists, title or front matter, links) for
  `docs/README.md`, `docs/contributing.md`, and the appendix pages, relative links resolve, every
  diagram has the required metadata, `audience` values exist in the glossary's role list,
  component ids exist in the traceability view, cited source ids exist in the register, and
  forbidden patterns are absent (Copilot Studio mentions outside the allowed locations are flagged,
  GUID-like tenant identifiers and secrets patterns fail, files under `docs/assets/icons/` must not
  be tracked). Word-count limits and duplicate-heading or duplicate-topic checks produce warnings,
  not failures. The one-home-section rule remains a manual review item. Human review covers the
  judgment-based criteria (SC-002, SC-007, SC-009).
- **Rationale**: Automates the mechanical success criteria without adding a Node or Python
  toolchain (neither is guaranteed in the maintainers' environment), and runs identically locally and
  in CI.
- **Alternatives considered**: markdownlint-cli2 and lychee (good but need Node/Rust toolchains and
  do not check the project-specific contracts); manual review only (not repeatable).
- **Package sources note**: if any Node or Python tooling is added later, use the organization's
  package mirrors rather than public registries.

## R9. Agent 365 and Cowork content handling

- **Decision**: Agent 365 is described as a required control-plane component (spec clarification).
  Its availability and licensing are labeled with status and verification date. Cowork-specific
  preview or limited-support items (for example Purview support gaps, authentication limits) are
  labeled with status and date and listed in the section's "Known limitations" block.
- **Rationale**: Honors the clarified scope while avoiding unverified claims on fast-moving features.
- **Alternatives considered**: Treat Agent 365 as optional (contradicts clarification); omit
  limitations (violates FR-008, FR-019).

## R10. Which sections require both diagram tiers (FR-017)

- **Decision**: All content sections (01–11) require both a generic and a product-specific diagram.
  Section 12 requires the diagram index. The entry page has its own generic overview diagram
  (section number 00) and links to a product-specific diagram from another section using the
  original id.
- **Rationale**: Clarified during analysis: consistent presentation across sections and every topic
  gets an official-icon view of the products involved (constitution Principle II).
- **Alternatives considered**: Product-specific diagrams only in sections 02, 04, 05, 06, and 08
  (less effort, but inconsistent); only section 02 (leaves flows abstract).

## R11. Publishing

- **Decision**: Deferred. The docs are readable in the repository as is. A static-site build can be
  added by a later spec without restructuring (see R1).
- **Rationale**: Hosting and publishing format was explicitly deferred during clarification.

## R12. Traceability view, exceptions, and canonical names (analysis resolutions)

- **Decision**: `docs/12-appendix/traceability.md` is a table mapping component → capability →
  realizing Microsoft product → sections → requirement ids (constitution Principle III). Exceptions
  are recorded using `docs/12-appendix/exception-template.md` (owner, rationale, expiry, review
  date). Canonical role names and component names live in the glossary, and section front matter
  `audience` values must come from the glossary's role list. "Declarative agent" is the canonical
  agent-type term.
- **Recommendation style**: Recommendations stay short and focused on the core action; material
  assumptions, trade-offs, alternatives, and cost implications are added briefly inline only where
  relevant (constitution v1.2.0).
- **Reviews**: A single maintainer sign-off covers manual reviews in this first version, using a
  per-role reviewer checklist; a consolidated list of follow-up topics is kept in
  `docs/contributing.md`.
- **Rationale**: Closes the analysis findings while keeping the first version small.
