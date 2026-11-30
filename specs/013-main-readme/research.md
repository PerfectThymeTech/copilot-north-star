# Research: Main README

Phase 0 of [plan.md](./plan.md). Each item resolves an open point of the spec or the Technical Context. Facts were checked on 2026-11-28.

## R1. README structure, wording, and word budget (FR-002, FR-003, FR-006 to FR-014)

- **Decision**: Eight blocks in the order of FR-002, with this budget in counted words (FR-003: rendered text only; alt text, the trademark line, link targets, link titles, image paths, and separators excluded).

  | Block | Content | Budget |
  |---|---|---|
  | Banner | Image only; alt text excluded | 0 |
  | Title | `# Microsoft 365 Copilot and Cowork North Star` | 7 |
  | Overview | Purpose sentence, then the vision sentence | 43 |
  | Entry link | **Start reading the documentation →** | 4 |
  | Strategic objectives | Heading, five short labels with full names as link titles | 21 |
  | Scope | Heading, scope sentence, link "Boundaries and caveats" | 28 |
  | Target architecture | Heading, two-sentence summary naming the seven components, D-02-17, one caption linking D-02-17's block, D-02-01, and the source register | 74 |
  | Get started | Heading, five links; trademark line excluded | 13 |
  | **Total** | | **190 (limit 200)** |

  The full draft text is in [contracts/readme-page.md](./contracts/readme-page.md); its wording MAY be refined within the budget.
- **Rationale**:
  - The draft keeps every required block and leaves 10 words of headroom; the count was computed with the word count algorithm of the validator contract.
  - The architecture summary reads: "Users and personas reach two experiences, the Microsoft 365 Copilot experience and the Copilot Cowork experience, which run on a shared Extensibility plane and Data and action plane under one Control plane and one Observability component. The platform grows through five evidence-gated maturity stages." It names all seven glossary components and is consistent with the section 02 Summary.
  - The purpose sentence is the documentation home's opening sentence, word for word.
- **Alternatives considered**:
  - A component table without products (rejected in clarification: no table).
  - The section 01 objectives sentence (rejected in clarification: short labels).

## R2. Link targets and anchors (FR-007, FR-008, FR-011, FR-013)

- **Decision**: Relative links from the repository root, with GitHub heading anchors:
  - objectives: `docs/01-vision-and-scope/index.md#strategic-objectives`;
  - scope: `docs/01-vision-and-scope/index.md#scope-and-boundaries`;
  - where each role starts: `docs/01-vision-and-scope/index.md#who-benefits-and-where-to-start`;
  - D-02-17: `docs/02-target-architecture/index.md#d-02-17--north-star-enterprise-architecture` (the en dash is dropped, leaving two hyphens);
  - D-02-01, the generic tier (analysis K2): `docs/02-target-architecture/index.md#d-02-01--platform-at-a-glance`;
  - all sections: `docs/README.md#sections`;
  - entry point `docs/README.md`, contributing guide `docs/contributing.md`, license `LICENSE`, source register `docs/12-appendix/source-register.md`.
- **Rationale**: GitHub builds anchors by lowercasing the heading, dropping punctuation other than hyphens and spaces, and turning spaces into hyphens. The validator checks paths but ignores anchors, so the quickstart adds a session check for the six anchors.
- **Alternatives considered**: Absolute GitHub URLs (rejected: they break in a local clone and on forks).

## R3. Banner file, size, and format (FR-004, FR-005)

- **Decision**: `docs/images/north-star-banner.svg`, 1536 × 384 pixels (4:1), with:
  - the generated background embedded as JPEG (quality about 82), under about 400 KB in total;
  - rounded corners (radius 16) through a clip path, so it sits cleanly on light and dark pages;
  - its own dark-blue background, so white text stays legible in GitHub's light and dark themes;
  - `role="img"` with a `title` and `desc`;
  - no "Illustrative" label (FR-005).
- **Rationale**:
  - `docs/assets/` is ruled out: the validator fails when any file under it is tracked, because icon sets live there.
  - `.github/` holds agent and workflow configuration, and a new root folder would add clutter. A `docs/images/` folder keeps all documentation media under `docs/`, like the section `images/` folders.
  - 1536 pixels is the image tool's widest landscape output, so the banner is sharp without upscaling.
- **Alternatives considered**: `docs/assets/banner.svg` (fails the git hygiene check); a PNG banner (not editable, against DR-136); 1200 pixels wide as in DR-136 (blurry at full README width on high-density screens).

## R4. Banner background and composition (FR-004)

- **Decision**:
  - **Image tool prompt**: "Wide abstract banner background: a smooth deep-blue to indigo gradient, a single bright four-pointed star on the right third with a soft glow, and a few fine, thin geometric lines and faint connected points sweeping from left to right. Minimal, calm, premium. No text, no letters, no logos, no icons, no people, no buildings." Generated at 1536 × 1024 and cropped to the central 1536 × 384 band.
  - **On top**, from left to right:
    - the Copilot logo (R5) on a white rounded-square tile about 168 pixels high, vertically centered at about x = 150;
    - the title in white, bold, about 46 pixels, in two lines ("Microsoft 365 Copilot and Cowork" / "North Star") at about x = 280;
    - the tagline "From assisted work to delegated work" in white at about 70% opacity, about 26 pixels, below the title.
  - Text uses the font stack "Segoe UI, Arial, sans-serif" with a subtle shadow; the star stays clear on the right.
- **Rationale**:
  - The abstract motif was chosen in clarification.
  - The left-aligned logo and text over the darker gradient give strong contrast in color and grayscale.
  - The white tile gives the logo contrast in grayscale without modifying it.
- **Alternatives considered**: A centered layout (rejected: it collides with the star); the logo without a tile (low grayscale contrast against dark blue).

## R5. Copilot logo source and embedding (FR-018)

- **Decision**: Use `https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg`, the Copilot logo that Microsoft Learn serves as its product logo. Facts:
  - retrieved 2026-11-28, 2,958 bytes;
  - a 20 × 20 SVG with gradient fills and no `viewBox`;
  - registered as S-558.

  Embed its bytes unmodified as a base64 data URI in an SVG `image` element, scaled uniformly to about 140 pixels. This was verified on 2026-11-30: the logo, which has no `viewBox`, scales to 140 pixels in both the integrated browser and `render_011.py`. The logo's bytes are never edited; if a renderer ever fails to scale it, wrap the unchanged `image` element (20 × 20) in a group scaled with `transform` instead (third analysis pass, I1).
- **Rationale**:
  - **Icon sets checked on 2026-11-28; none has a Microsoft 365 Copilot icon**:
    - Azure Public Service Icons V25 (November 2026);
    - the Microsoft 365 architecture icons;
    - Microsoft Entra architecture icons;
    - Power Platform icons, whose only Copilot icon is Copilot Studio's, which is out of scope;
    - Dynamics 365 icons (February 2026 package).
  - Learn is Microsoft's official documentation site, so the logo comes from an official Microsoft page as FR-018 requires.
  - Uniform scaling isn't distortion; the logo is neither redrawn nor recolored.
- **Alternatives considered**:
  - The Copilot Studio icon (rejected: wrong, out-of-scope product).
  - A logo from a press kit or brand site (rejected: no stable official URL found; Learn's file is stable and versioned with the site).
  - The Microsoft 365 "Bot" glyph (rejected in clarification).

## R6. Trademark line (FR-018)

- **Decision**: The README's last line, in italics: "Microsoft, Microsoft 365, Copilot, and the Copilot logo are trademarks of the Microsoft group of companies. This project isn't affiliated with or endorsed by Microsoft."
- **Rationale**: "The Microsoft group of companies" is Microsoft's usual attribution wording. Naming the logo covers the banner, and the non-endorsement sentence is the main mitigation of the exception. The line is excluded from the word count (clarified 2026-11-28).
- **Alternatives considered**: Putting the notice in `LICENSE` (rejected: readers of the landing page wouldn't see it).

## R7. Validator extension (FR-016, SC-005, SC-009)

- **Decision**: A new block "Root README" in `tools/validate-docs.ps1`, after the "Links, source ids, content safety (all pages)" block, which defines the `$guid` and `$secret` patterns the README reuses, and before "Git hygiene", with seven checks; the details are in [contracts/validator-readme-checks.md](./contracts/validator-readme-checks.md):
  1. relative links and images resolve (the existing link regex; `http(s):`, `mailto:`, and `#` targets skipped; anchors after `#` ignored);
  2. no GUID-like identifiers or secret patterns (the existing patterns);
  3. the vision sentence of the section 01 Summary appears in the README verbatim, after runs of whitespace, including line breaks, are collapsed to one space on both sides (analysis U2);
  4. the scope sentence of the section 01 Summary appears verbatim, compared the same way;
  5. exactly five link titles, and each, with its first letter lowercased, appears in the section 01 Summary's objectives sentence, in order;
  6. at most 200 counted words;
  7. every component name in the glossary's "Architecture components" table (the existing `$components` list) occurs in the README, exactly as written, after whitespace is collapsed (R-COMP; second analysis pass, E1).

  The script header and the contributing rule mention the README checks.
- **Rationale**:
  - **Section 01 sentences**: extracted from the "## Summary" paragraph after link text replaces each link. The vision sentence is the first sentence, the scope sentence the last, and the objectives sentence the one containing "define success:". A missing Summary or sentence fails with a clear message.
  - **Objective names**: they contain commas ("capabilities built once, reused, and kept current"), so checking each link title as a substring, in order, is more reliable than splitting the sentence.
  - **Word count** (FR-003), in this order:
    - remove HTML comments and images (`![alt](path)`);
    - replace links with their text;
    - drop the line containing "are trademarks of the Microsoft group of companies";
    - remove HTML tags;
    - count whitespace-separated tokens that contain a letter or digit.
- **Alternatives considered**: A separate script (rejected in clarification: one validator); checking the full objectives sentence (rejected in clarification: short labels).

## R8. Registers and guide edits (FR-017, FR-018)

- **Decision**:
  - **DR-140 "Copilot logo in the README banner"**, with the eight required fields plus Owner and Expires:
    - Status: accepted; Date: 2026-11-28;
    - Context: no official Copilot icon in the icon sets of R5; the landing page should make Copilot recognizable at first sight;
    - Options considered: no icon with a large product name; the Microsoft 365 "Bot" glyph; the Copilot logo as a recorded logo exception;
    - Decision: the Copilot logo from S-558, unmodified, once, only in the banner, as a logo exception under constitution Principle II (version 1.3.0, R11); the banner otherwise follows the DR-136 method without the "Illustrative" label, because it conveys no architecture content;
    - Owner: repository maintainer;
    - Expires: 2027-11-28, or when Microsoft publishes an official Copilot icon; re-checked at each quarterly compliance review;
    - Consequences: the README carries the trademark line; the pull request documents the logo exception and the amendment; the revalidation checklist carries the re-check;
    - Affects: 12-appendix and the root README;
    - Sources: [S-558], [S-002], [S-003], [S-005], [S-073].
  - **S-558** "Copilot logo (Microsoft Learn)":
    - URL as in R5; Retrieved 2026-11-28; Status verified;
    - Used in "root README (banner)", because "00" denotes `docs/README.md` in the diagram index (second analysis pass, I2);
    - Notes: the 20 × 20 SVG, unmodified, used under DR-140, with the icon sets checked.
  - **Contributing guide**: one Conventions bullet, "Landing page", stating:
    - which items the root README repeats: the vision and scope sentences, the objective names and their D-01-01 short forms, and the component names;
    - that a change to any of them updates the README in the same pull request;
    - that the validator checks links, images, the sentences, the objective and component names, and the 200-word cap.
  - **Contributing guide, Icons convention**: one added sentence, "Where no official icon set has an icon for a named Microsoft product, the constitution's logo exception allows its official logo, unmodified, recorded in a decision record with source, owner, and expiry (for example DR-140)." (second analysis pass, C1)
  - **Revalidation checklist**:
    - "Pages to update" of the Vision and scope items and of the Target architecture items adds the root README (`../../README.md`);
    - the existing Target architecture item "Official icons for products that have none in the published sets: …" is extended with "; when an official Microsoft 365 Copilot icon is published, replace the Copilot logo in the README banner and close or renew the logo exception DR-140 (expires 2027-11-28) [S-558]"; no separate item, because two items already re-check Copilot icons (second analysis pass, D1).
- **Rationale**:
  - DR-140 complements DR-136 instead of correcting it: DR-136 covers illustrations next to diagrams, and the banner only reuses its method. So DR-136 gets no "Amended by" line, and FR-017's limit of one decision record holds.
  - DR-140 cites S-558, which satisfies the validator rule that every registered source is cited by a page.
- **Alternatives considered**: Recording the exception in the exception template (rejected: that template is for the organization's control exceptions, not for this repository's constitution).

## R9. GitHub rendering (FR-005, FR-016, SC-005, SC-006)

- **Decision**: Reference both images with Markdown image syntax and relative paths.
- **Rationale**:
  - **SVGs on GitHub**: GitHub serves README SVGs as images, so embedded data-URI JPEG and SVG content renders, as it already does for the section 01 and 02 illustrations. Web fonts don't load, so text uses the system font stack.
  - **D-02-17 in the dark theme**: it draws a full-size white background rectangle (checked 2026-11-28), so it stays readable.
  - **Link titles**: GitHub keeps them as `title` attributes and shows them on hover.
- **Alternatives considered**: An HTML `<picture>` element with light and dark variants (rejected: not needed, because both images carry their own backgrounds).

## R10. Authoring aids (not committed)

- **Decision**:
  - a session-local compositor `compose_banner_013.py` (Pillow, from the PyPI mirror) builds the banner from a JSON spec;
  - `render_011.py` renders color and grayscale PNGs for review;
  - a session check `check_013.py` verifies the anchors, the word count, the alt text lengths, the banner size, and that no raw image or icon set is tracked.
- **Rationale**: `compose_011.py` always adds an "Illustrative" pill and draws text as small pills, which doesn't fit a banner.
- **Alternatives considered**: Extending `compose_011.py` (rejected: risks changing the existing illustrations).

## R11. Constitution amendment for the logo (analysis K1)

- **Decision**: Amend `.specify/memory/constitution.md` from version 1.2.0 to 1.3.0 (MINOR, materially expanded guidance) in this feature:
  - Principle II adds a **logo exception**: where no official Microsoft icon set contains an icon for a named Microsoft product, that product's official logo, as served by Microsoft on a Microsoft website, MAY be used unmodified. Each logo exception MUST be recorded in a decision record with its source, owner, and expiry, re-checked at each quarterly compliance review, and replaced once an official icon is published.
  - Workflow & Quality Gates: reviews confirm icons are "official or recorded as logo exceptions".
  - A Sync Impact Report heads the file: version change, modified principle and section, no template changes, the contributing guide's Icons convention as runtime guidance to update (pending until T015), and DR-140 as the first logo exception.
- **Rationale**: Principle II is non-negotiable, so a decision record alone can't override it; the governance section requires an explicit amendment by pull request with a Sync Impact Report, rationale, migration impact, and a maintainer's approval. The amendment is bounded, so it doesn't weaken the rule for products that have official icons.
- **Alternatives considered**: Dropping the logo; the Microsoft 365 "Bot" glyph; a deviation justified only in the pull request (rejected: it would leave a non-negotiable principle broken).

## Gaps and inconsistencies

- **Gap**: Microsoft publishes no Microsoft 365 Copilot icon in its architecture icon sets (checked 2026-11-28; R5). Recorded under DR-140 and in the revalidation checklist.
- **Inconsistency**: Learn names the work app "Microsoft Copilot", while the glossary uses "Microsoft 365 Copilot" (S-020, known since section 02). The README follows the glossary.
