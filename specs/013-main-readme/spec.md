# Feature Specification: Main README

**Feature Branch**: `013-main-readme`

**Created**: 2026-11-28

**Status**: Draft

**Input**: User description: "In this spec I want you to work on the main README and do the following: Create a nice banner for the README file to make it visually appealing and immediately engaging for readers. Provide an overview of the project, including its purpose, scope, and key objectives. Summarize the target architecture and the main components involved in implementing Microsoft 365 Copilot and Cowork within the organization. Ensure the README is very short, concise, engaging, and easily understandable for all stakeholders. Keep the link to the entry point of the documentation for easy navigation."

## Context

The repository's root `README.md` is the landing page that GitHub shows on the repository home. Today it has three lines:

- the title "Microsoft Copilot + Cowork - North Star", which doesn't follow the glossary names;
- one sentence: "A general North Star architecture and adoption plan for Microsoft 365 Copilot and Copilot Cowork (Copilot Studio is out of scope).";
- a link to the documentation entry point, `docs/README.md`.

The documentation home `docs/README.md` is the entry point of the documentation:

- its title is "Microsoft 365 Copilot and Cowork North Star";
- its Vision and Scope are one sentence each, taken word for word from section 01;
- it has an audiences line, the table of sections 01 to 12, the topic table, and the generic overview diagram D-00-01;
- the documentation validator checks it, but checks nothing outside `docs/`, so the root README's links are not checked today.

The sections that the README summarizes are final:

- **01 Vision and scope** is the single home of the vision, the five strategic objectives, the guiding principles, the scope, and where each reader starts (DR-138, DR-139). Its Summary holds the vision sentence, the objectives sentence, and the scope sentence.
- **02 Target architecture** is the home of the architecture: one platform with two experiences on shared planes, under one Control plane and one Observability component; seven components, each with its main Microsoft products; D-02-01 "Platform at a glance" (generic), D-02-02 "Architecture on a page", and D-02-17 "North Star enterprise architecture", which shows the seven components with official icons, the eleven sections around them, and the five maturity stages.

Illustrations follow the section 02 method (DR-136): an icon-free, text-free background from the image tool, embedded in an editable SVG composition, with any official icons and text placed on top. On 2026-11-27 the section 01 hero and journey illustrations were changed to carry no product icons or product names.

The repository is licensed under the MIT License, and `docs/contributing.md` is the contributing guide.

## Clarifications

### Session 2026-11-28

- Q: How short is "very short"? → A: At most 200 visible words; the seven components are named without products, which are shown in the embedded diagram and one click away in section 02.
- Q: What text should the banner carry? → A: The title "Microsoft 365 Copilot and Cowork North Star" and the tagline "From assisted work to delegated work", placed on top as text; the Markdown title stays below the banner.
- Q: Which architecture visual should the README show? → A: The existing D-02-17 "North Star enterprise architecture", embedded unchanged.
- Q: Should image alt text count toward the README's 200-word limit? → A: No; only rendered text counts (headings, prose, lists, and captions), and each alt text is capped at 30 words.
- Q: How should the root README's links and images be checked, now and whenever the README changes? → A: Extend the documentation validator to also check the root README's relative links and images.
- Q: What should the banner show, given that no official Microsoft 365 Copilot icon is published in Microsoft's architecture icon sets? → A: An abstract, minimal banner (a smooth blue gradient with a single star and fine geometric lines, no scene) with the Copilot logo from Microsoft's brand resources placed prominently, recorded as an exception to constitution Principle II with owner, rationale, and expiry. (Amended 2026-11-28: constitution Principle II now provides this as a logo exception; see the analysis decision on the logo.)
- Q: Should the new trademark and non-endorsement line count toward the README's 200-word limit? → A: No; it's a legal notice, excluded from the count like alt text, and keeps its full wording.
- Q: Besides broken links, should the extended docs validator also flag when the root README drifts from section 01 or grows past 200 words? → A: Yes; it also checks that the vision sentence, the scope sentence, and the five objective names match section 01 exactly, and that the README stays at or under 200 words as counted in FR-003.
- Q: When should the Copilot logo exception expire if Microsoft hasn't published an official Copilot icon by then? → A: 2027-11-28 (twelve months), with a re-check of Microsoft's architecture icon sets at each quarterly compliance review.
- Q: Should the README show the five strategic objectives as a bulleted list, or reuse section 01's objectives sentence exactly as written? → A: Neither; one line of short labels, each linking to section 01 and carrying the objective's full name, which the drift check compares.
- Q (analysis decision 2026-11-28): How is the Copilot logo resolved, given that constitution Principle II is non-negotiable and requires official icon sets? → A: The constitution is amended to version 1.3.0 in this feature: where no official Microsoft icon set has an icon for a named Microsoft product, its official logo from a Microsoft website may be used unmodified as a logo exception, recorded in a decision record with source, owner, and expiry, re-checked quarterly, and replaced once an official icon is published; a Sync Impact Report is included.
- Q (analysis decision 2026-11-28): Does the README's architecture block offer both diagram tiers? → A: Yes; D-02-17 is embedded and the caption links the generic D-02-01 "Platform at a glance".
- Q (analysis decision 2026-11-28): What is required for the banner's text on a narrow screen? → A: Legibility is required at the README's full width (about 830 pixels or more); on narrow screens the banner scales down, and its title and tagline are repeated in text by the Markdown title and the vision sentence.
- Q (analysis decision 2026-11-28): Does the validator collapse whitespace before the sentence checks? → A: Yes; runs of whitespace, including line breaks, become one space on both sides before the vision and scope sentences are compared.
- Q (analysis decision 2026-11-28): How does the caption describe where product facts are verified? → A: "product facts are cited in the linked sections, with verification dates in the source register".
- Q (analysis decision 2026-11-28, second pass): Does this feature update the contributing guide's Icons rule and the constitution's Sync Impact Report for the logo exception? → A: Yes; the Icons rule gains one sentence on the logo exception, and the Sync Impact Report lists the contributing guide as updated runtime guidance.
- Q (analysis decision 2026-11-28, second pass): How does the README meet the rule that terms link to the glossary? → A: The clause is dropped; the README explains no terms, so it needs no glossary links.
- Q (analysis decision 2026-11-28, second pass): Where does the revalidation checklist track the logo exception? → A: The existing Target architecture item on official icons is extended to name DR-140 and the README banner; no separate item is added.
- Q (analysis decision 2026-11-28, second pass): Does the validator also check the seven component names? → A: Yes; it fails when the README doesn't name every component in the glossary's "Architecture components" table.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Grasp the project at first sight (Priority: P1)

A first-time visitor, such as an executive sponsor, an enterprise architect, a program lead, or a partner, opens the repository page. Within a minute they understand what the project is, what it aims for, and where its boundaries are, and they want to read on.

**Why this priority**: The root README is the first thing every visitor sees. If it doesn't catch and orient them, the documentation goes unread.

**Independent Test**: A person who has never seen the repository reads the README for 60 seconds, then states the project's purpose, that Copilot Studio is out of scope, and at least three of the five strategic objectives.

**Acceptance Scenarios**:

1. **Given** the repository page, **When** it loads, **Then** a banner appears first, followed by the title and a short overview of the project's purpose and vision.
2. **Given** the overview, **When** the visitor reads it, **Then** it states the purpose, the vision sentence, the five strategic objectives as short labels that link to their full names in section 01, and the scope boundary, each matching section 01.
3. **Given** the banner, **When** it's viewed in a light theme, a dark theme, or grayscale, **Then** its text and the Copilot logo stay legible, it shows no other product icons or logos, and it makes no claim beyond the README text.
4. **Given** a viewer that doesn't display the banner, **When** the visitor reads the README, **Then** the banner's alt text conveys its title and tagline, and the README still reads completely.

---

### User Story 2 - Get into the documentation (Priority: P1)

Any visitor finds the entry point of the documentation in one click, and a visitor with a specific role knows where to start.

**Why this priority**: The README is a front door, not the documentation itself; its main job after orienting the visitor is to send them to the right page.

**Independent Test**: From the repository page, a reader reaches `docs/README.md` in one click without scrolling past the overview, and reaches section 01's starting pages by role in one click.

**Acceptance Scenarios**:

1. **Given** the README, **When** the visitor looks for the documentation, **Then** a clearly labeled link to the documentation entry point appears directly after the overview and again at the end.
2. **Given** a visitor with a role, **When** they look for where to start, **Then** the README links section 01's stakeholder group table instead of repeating it.
3. **Given** a visitor looking for a specific section, **When** they look for it, **Then** the README links the documentation home's section table instead of repeating it.

---

### User Story 3 - See the target architecture at a glance (Priority: P2)

An enterprise architect, a platform owner, or an executive sponsor sees the shape of the target architecture and its seven components, sees the Microsoft products that realize them in the diagram, and knows where the detail lives.

**Why this priority**: The architecture is the core of the North Star; a one-glance summary lets every stakeholder place the platform before opening section 02.

**Independent Test**: After reading the architecture block, a reader names the two experiences, the two shared planes, the Control plane, and Observability, finds the Microsoft products that realize them in the diagram, and reaches section 02 in one click.

**Acceptance Scenarios**:

1. **Given** the architecture block, **When** the reader reads it, **Then** one or two sentences summarize the platform, consistent with the section 02 Summary.
2. **Given** the architecture summary, **When** the reader looks at it, **Then** all seven components appear with their glossary names, and the products that realize them are shown in the diagram and one click away in section 02.
3. **Given** the architecture visual, **When** the reader views it, **Then** it shows the architecture, has alt text, and its caption links the full diagram block with its legend, steps, and sources.
4. **Given** the architecture block, **When** it's compared with section 02, **Then** it adds no building blocks, configuration, licensing detail, status, or prices.

---

### User Story 4 - Trust that the README stays right (Priority: P3)

A maintainer or enterprise architect checks that the README agrees with sections 01 and 02 and stays current as they change.

**Why this priority**: A landing page that drifts from the documentation loses credibility, but drift is a slower risk than a weak first impression.

**Independent Test**: Compare the README's sentences and names with the section 01 Summary and the section 02 component table, and follow every link and image.

**Acceptance Scenarios**:

1. **Given** the README's vision and scope sentences, **When** they're compared with section 01 and the documentation home, **Then** they're identical.
2. **Given** every link and image in the README, **When** each is followed on GitHub and in a local clone, or the documentation validator runs, **Then** each resolves.
3. **Given** a change to section 01's vision, scope, or objectives, or to a section 02 component name, **When** a contributor makes it, **Then** the documentation validator fails until the root README's vision sentence, scope sentence, and objective names match section 01 again and the README names every glossary component, and the contributing guide and the revalidation checklist name the root README as a page to update.
4. **Given** an edit that grows the README, **When** the documentation validator runs, **Then** it fails if the README exceeds 200 words as counted in FR-003.

---

### Edge Cases

- A visitor uses a dark theme: the banner's text stays legible, because the banner carries its own background.
- A viewer doesn't render images, or blocks SVG: the alt text carries the banner's title and tagline and the diagram's meaning, and every README fact is also in text.
- A visitor reads on a narrow screen: the banner scales down with the page, its title and tagline are repeated in text right below it, and the README has no wide tables.
- A visitor wants depth: every block links its home in section 01, section 02, or the documentation home; the README restates no detail.
- A visitor asks whether Copilot Studio is covered: the scope sentence says it's out, and links section 01.
- Microsoft renames a product: README names follow the glossary, and the revalidation checklist lists the README.
- A component is renamed in the glossary: the documentation validator fails until the README uses the new name.
- Microsoft publishes an official Copilot icon in one of its architecture icon sets, or changes the Copilot logo: the banner switches to the official icon or the current logo, and the exception is closed or renewed.
- The logo exception reaches its expiry without an official icon: the repository maintainer renews it with a new date or replaces the logo with the title text alone.
- Section 01's vision or scope sentence, or an objective name, changes: the README and the documentation home change in the same pull request, and the documentation validator fails until the README matches.
- The repository is cloned and previewed locally: relative links and images work outside GitHub.

## Requirements *(mandatory)*

### Functional Requirements

**Scope and structure**

- **FR-001**: The feature MUST rewrite the repository's root `README.md`, the landing page shown on the repository home. `docs/README.md` stays the entry point of the documentation and is not restructured; changes outside the root README are limited to FR-017.
- **FR-002**: The README MUST follow this order: the banner; the title `Microsoft 365 Copilot and Cowork North Star`, matching the documentation home; the overview (purpose and vision); the link to the documentation entry point; the strategic objectives; the scope; the target architecture (a summary that names the seven components, and the visual); and a closing block (where to start, the documentation entry point again, contributing, license, and the trademark line of FR-018). Headings and wording MAY be refined.
- **FR-003**: The README MUST be very short: at most 200 visible words (decided 2026-11-28), counting the rendered text (headings, prose, lists, and captions) but not image alt text, the trademark line of FR-018, link targets, link titles, image paths, or separators (decided 2026-11-28); each alt text is capped separately at 30 words. It uses plain language, short sentences, and a visual in place of long prose; it explains no terms, so it needs no glossary links (analysis decision 2026-11-28, second pass).

**Banner**

- **FR-004**: The README MUST open with a banner made with the section 02 method (DR-136): an AI-generated, icon-free, text-free background from the image tool, embedded as a compressed image in an editable SVG composition of at most about 400 KB, in a wide format of about four times as wide as tall. Its motif is abstract and minimal (decided 2026-11-28): a smooth blue gradient with a single North Star and fine geometric lines, no scene, distinct from the section 01 hero. On top are the Copilot logo, placed prominently (decided 2026-11-28; FR-018), the project title "Microsoft 365 Copilot and Cowork North Star", and the tagline "From assisted work to delegated work" as text (decided 2026-11-28); the Markdown title stays below the banner. It carries no other product icons, logos, or brand marks, and no text or icons drawn by the image model. Its alt text, of 30 words or fewer, gives the title and tagline and names the logo. The raw generated image MUST NOT be committed.
- **FR-005**: The banner's text and logo MUST stay legible in GitHub's light and dark themes and in grayscale, at the README's full width (about 830 pixels or more); on a narrow screen the banner scales down with the page, and its title and tagline are repeated in text by the Markdown title and the vision sentence (analysis decision 2026-11-28). The banner conveys no architecture content, so it needs no "Illustrative" label or caption.

**Overview, objectives, and scope**

- **FR-006**: The overview MUST state the purpose in one sentence, consistent with the documentation home's opening ("A general North Star architecture and adoption plan for Microsoft 365 Copilot and Copilot Cowork in an enterprise"), then the vision sentence word for word from section 01: "From assisted work to delegated work: one trusted Copilot and Cowork platform that every employee uses, every leader can measure, and the organization keeps current."
- **FR-007**: The README MUST show the five strategic objectives as one line of short labels separated by middle dots, in section 01's order (decided 2026-11-28). The labels reuse the short forms of section 01's D-01-01 diagram, so no new terms are introduced: Better everyday work · Work delegated safely · Trusted and compliant AI · Value proven, cost controlled · Built once, reused, kept current. Each label links to the strategic objectives in section 01, for their desired outcomes, owners, and KPI dimensions, and carries the objective's full name word for word from the section 01 Summary as its link title, shown on hover (better everyday work for every employee; more work delegated safely to Cowork and agents; trusted and compliant AI on the organization's data; value proven and cost controlled; capabilities built once, reused, and kept current). It states no targets or numbers.
- **FR-008**: The README MUST state the scope with the section 01 scope sentence word for word ("Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork are in scope; Copilot Studio is out; the commercial cloud and one production tenant are assumed."), linking section 01 for the boundaries, assumptions, and caveats.

**Target architecture**

- **FR-009**: The README MUST summarize the target architecture in one or two sentences consistent with the section 02 Summary: one platform with two experiences, the Microsoft 365 Copilot experience and the Copilot Cowork experience, on a shared Extensibility plane and Data and action plane, under one Control plane and one Observability component, growing through five evidence-gated maturity stages. It links section 02.
- **FR-010**: The README MUST name the seven components with their glossary names, in the architecture summary or a compact list, without a table and without products (decided 2026-11-28): Users and personas, Microsoft 365 Copilot experience, Copilot Cowork experience, Extensibility plane, Data and action plane, Control plane, and Observability. The realizing Microsoft products are shown with official icons in the embedded D-02-17 (FR-011) and listed per component in the section 02 component table, which the README links; this is how the landing page meets constitution Principle I. It adds no building blocks, configuration, licensing detail, status, or prices.
- **FR-011**: The README MUST show the architecture with an existing section 02 diagram, embedded as an image without changes and with no new diagram id: D-02-17 "North Star enterprise architecture" (decided 2026-11-28), which shows the platform, the seven components with their realizing products and official icons, the eleven sections around it, and the five maturity stages. It has alt text of 30 words or fewer and a one-line caption that links the full diagram block in section 02, which holds the legend, steps, description, and sources, and links D-02-01 "Platform at a glance", the generic view, so the README offers both diagram tiers: D-02-17 embedded and D-02-01 linked (analysis decision 2026-11-28; constitution Principle II).

**Navigation**

- **FR-012**: The README MUST keep a clearly labeled link to the documentation entry point, `docs/README.md`, directly after the overview, so it's visible without scrolling past the overview, and repeat it in the closing block.
- **FR-013**: The closing block MUST link section 01's stakeholder group table ("Who benefits and where to start") for each role's starting pages, and the documentation home for the section table; the README repeats neither.
- **FR-014**: The closing block MUST link the contributing guide (`docs/contributing.md`) and the license (`LICENSE`).

**Accuracy, consistency, and single homes**

- **FR-015**: The README MUST NOT restate content beyond FR-006 to FR-010 and the trademark line of FR-018. Every statement traces to section 01, section 02, or the documentation home; it adds no product, availability, licensing, or naming claim of its own, no preview or Frontier status, and no prices, customer data, tenant identifiers, personal data, or secrets. Product and component names match the glossary. A short phrase in the diagram caption states that product facts are cited in the linked sections, with verification dates in the source register, which it links (analysis decision 2026-11-28).
- **FR-016**: Every relative link and image in the README MUST resolve on GitHub and in a local clone. The documentation validator (`tools/validate-docs.ps1`) MUST be extended to check, on every run, failing on any mismatch (decided 2026-11-28); today it checks only `docs/`:
  - that the root README's relative links and images resolve;
  - that the README's vision sentence and scope sentence are identical to those in the section 01 Summary, and that the five full objective names in the labels' link titles are identical to the names in the section 01 Summary, ignoring the case of the first letter; runs of whitespace, including line breaks, are collapsed to one space on both sides before comparing (analysis decision 2026-11-28);
  - that the README names every component in the glossary's "Architecture components" table, exactly as written there (analysis decision 2026-11-28, second pass);
  - that the README has at most 200 words, counted as in FR-003.
- **FR-017**: Changes outside the root README MUST be limited to:
  - the banner file;
  - the constitution: the logo exception in Principle II, version 1.3.0, with a Sync Impact Report that lists the contributing guide as updated runtime guidance (analysis decisions 2026-11-28);
  - the documentation validator: the root README checks of FR-016 (links and images, sync with section 01, component names, and the word cap);
  - the decision log: one record for the logo exception (FR-018); the source register: one entry for the logo's source;
  - the contributing guide: one rule that the root README repeats section 01's vision and scope sentences word for word (as the documentation home does), the objective names and their D-01-01 short forms, and section 02's component names, so a change to any of them updates the README in the same pull request; and one sentence in the Icons convention on the constitution's logo exception (analysis decision 2026-11-28, second pass);
  - the revalidation checklist: the root README added to the pages to update for the vision and scope items and for section 02 component and product names, and the existing Target architecture item on official icons extended to name the logo exception (FR-018; analysis decision 2026-11-28, second pass).

  `docs/README.md`, sections 01 to 11, and the diagrams stay unchanged.

**Logo exception**

- **FR-018**: Because no Microsoft architecture icon set (Azure, Microsoft 365, Microsoft Entra, Power Platform, Dynamics 365; checked 2026-11-28) contains a Microsoft 365 Copilot icon, the banner MUST use the Copilot logo from an official Microsoft brand or product page, unmodified (not redrawn, recolored, cropped, or distorted), as a logo exception under constitution Principle II, which this feature amends to version 1.3.0 to allow it (decided 2026-11-28; analysis decision 2026-11-28). The exception MUST be recorded as a decision record in the decision log with:
  - **Owner**: the repository maintainer;
  - **Rationale**: Copilot is the product the North Star is about, and the user wants it recognizable at first sight; no official icon exists for documentation use;
  - **Expiry**: 2027-11-28 (twelve months, decided 2026-11-28), or earlier when Microsoft publishes an official Copilot icon in one of its architecture icon sets; each quarterly compliance review re-checks the icon sets, and renewal at expiry is decided by the repository maintainer;
  - **Mitigations**: the logo identifies the product the documentation covers and appears once, only in the banner; the logo's source is registered in the source register; the README states in one short line that Microsoft, Microsoft 365, and Copilot are trademarks of Microsoft and that the project isn't affiliated with or endorsed by Microsoft; the pull request description documents the logo exception and the constitution amendment; and the revalidation checklist's existing Target architecture item on official icons, checked at each quarterly compliance review, names the logo exception and the replacement of the logo with the official icon once published.

### Key Entities *(include if feature involves data)*

- **Banner**: a wide decorative title image with an abstract generated background, the Copilot logo (logo exception, DR-140), title and tagline text, and alt text; no other product icons.
- **Logo exception**: a decision record with owner, rationale, expiry, and mitigations for the Copilot logo, plus its source register entry and the revalidation checklist's icon item.
- **Overview teaser**: the purpose sentence, the vision sentence, the five strategic objective labels (short forms from D-01-01, with full names as link titles), and the scope sentence, each traced to section 01 or the documentation home.
- **Component names**: the seven components' glossary names in the architecture summary; their realizing products are in the embedded D-02-17 and the section 02 component table.
- **Architecture visual**: a reference to an existing section 02 diagram, with its own alt text and a caption linking the full diagram block.
- **Navigation link**: the documentation entry point, section 01's starting pages by role, the documentation home's section table, the contributing guide, and the license.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A visitor who has never seen the repository, after 60 seconds with the README, correctly states the project's purpose, that Copilot Studio is out of scope, and at least three of the five strategic objectives.
- **SC-002**: A visitor reaches the documentation entry point in one click, from a link that appears before the first second-level heading of the README.
- **SC-003**: The README has at most 200 visible words, counted as in FR-003, and reads in about one minute.
- **SC-004**: 7 of 7 components appear with glossary names, and the embedded diagram shows their realizing products; 5 of 5 objective labels carry a full name identical to section 01, and the vision and scope sentences are identical to section 01; 0 names differ from the glossary.
- **SC-005**: 0 broken links or images, on GitHub and in a local clone, and the documentation validator reports a failure when a root README link or image doesn't resolve; every image has alt text of 30 words or fewer.
- **SC-006**: The banner's text and logo are legible in the light theme, the dark theme, and grayscale; it has exactly 1 product logo (the unmodified Copilot logo, covered by the logo exception with source, owner, and expiry) and 0 other product icons or logos, 0 model-drawn text or icons, is at most about 400 KB, and its raw generated image is not committed.
- **SC-007**: The README makes 0 claims that aren't in sections 01 or 02 or the documentation home, apart from the trademark line of FR-018, and contains 0 prices, tenant identifiers, or secrets.
- **SC-008**: After the changes outside the README, the documentation validator still reports 0 failures and 0 warnings.
- **SC-009**: The documentation validator reports a failure when a test edit changes one word of the README's vision sentence, scope sentence, or an objective's full name in a link title, removes a component name, or pushes the README past 200 words; it passes again once the edit is reverted.

## Assumptions

- "The main README" is the repository's root `README.md`; "the entry point of the documentation" is `docs/README.md`, which keeps that role and stays unchanged.
- The readers are all stakeholders, including non-technical ones; GitHub is the main place the README is read, and a local Markdown preview is the second.
- The banner follows the section 02 illustration method (DR-136), and the image tool used for earlier illustrations is available; icon sets are never committed. Unlike the section 01 hero and journey (2026-11-27), the banner carries the Copilot logo, under the exception of FR-018.
- The README reuses existing diagrams, so the diagram index doesn't change; the README's facts come from pages that already cite their sources. The decision log and the source register change only for the logo exception (FR-018).
- The README is a landing page, not a section page, so the section page structure (front matter, ten headings, references) doesn't apply.
- Badges, the GitHub repository description, topics, and social preview image are out of scope.
- The items listed as next steps in the user's notes (an inventory of what must be tested live, replacing placeholder shapes with icons across all sections, and engineering projects that use Copilot or Cowork) are later specifications, not part of this one.
