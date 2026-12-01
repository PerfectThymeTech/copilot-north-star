# Feature Specification: Icon Coverage

**Feature Branch**: `014-icon-coverage`

**Created**: 2026-11-30

**Status**: Draft

**Input**: User description: "So many images just have placeholders instead of Icons. Find the appropriate icons for each component and replace the placeholders to improve visual clarity and consistency across all sections. Use a relaxed rule to find the right icons. At the end of this spec, there should be an icon for all services and features except for rare exceptions. Update all diagrams and also re-generate images if required."

## Context

The documentation carries two kinds of visuals:

- **Diagrams**: every section has a generic diagram (inline Mermaid, vendor-neutral by constitution Principle II) and product-specific diagrams. There are 97 product-specific diagrams (`.drawio.svg`) in sections 01 to 11.
- **Illustrations**: eight AI-generated illustrations composed with the section 02 method (DR-136): three in section 01, four in section 02, and the README banner.

Today's icon rule (constitution Principle II, contributing guide "Icons"): use official icons from Microsoft icon sets, unmodified; where none exists, use a generic glyph or a labeled neutral shape and say so in the legend. Since constitution version 1.3.0, a product's official logo, as served by Microsoft on a Microsoft website, may be used as a recorded logo exception when no icon set has an icon for it; DR-140 (the Copilot logo in the README banner) is the only one so far.

An inventory on 2026-11-30 found:

- **308 labeled neutral shapes** (white dashed boxes with a product or feature name) in **82 of the 97** product-specific diagrams, next to 877 icons. By section: 01: 3; 02: 60; 03: 2; 04: 7; 05: 30; 06: 28; 07: 43; 08: 39; 09: 44; 10: 28; 11: 24.
- **230 distinct labels**. The most frequent: Copilot Cowork (13), Microsoft 365 Copilot (10), Microsoft Purview (9), Copilot Chat (8), Work IQ (6), Microsoft Defender XDR (5), Microsoft Graph (4), Message center (3), Microsoft Purview audit (3), and vendor-hosted MCP servers (3). Others are product features (sensitivity labels, DLP, audit, eDiscovery, Insider Risk Management, Copilot usage reports, the Copilot Dashboard), other Microsoft products (Microsoft Edge, Viva Engage, Viva Insights, the Microsoft 365 admin center), organization-built or third-party parts (an ITSM tool, remote MCP servers, AI model providers), and process items (exceptions, alerts, unapproved AI apps).
- The 877 existing icon nodes use 113 distinct images and aren't consistent: 28 labels appear with more than one icon; for example, the 39 icon nodes for Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, and Work IQ in 23 diagrams use 9 different generic glyphs.
- The local official icon sets have no icon for, among others, Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, Microsoft Purview, Microsoft Graph, Work IQ, Viva, Microsoft Edge, Outlook, SharePoint, OneDrive, or the Microsoft 365 admin center. The revalidation checklist tracks this gap.
- Illustrations: the section 02 platform hero and trust boundaries illustrations each carry two labeled shapes; the section 01 hero and journey illustrations carry no product icons or names by decision (2026-11-27); the README banner carries the Copilot logo (DR-140).

Every product-specific diagram has a Legend that names its icon sets and its icon gaps, and some descriptions and known limitations mention labeled neutral shapes.

## Clarifications

### Session 2026-11-30

- Q: Which icon sources may the relaxed rule use? → A: Official Microsoft icon sets first; then a Microsoft product's official logo from a Microsoft website (logo exception); for a product feature, its product's icon or a fitting glyph from Microsoft's own icon libraries; for a named third-party product or vendor, its official logo from the vendor's own brand or press resources, which needs a constitution amendment; and a fitting generic Microsoft glyph for unnamed, organization-chosen, or organization-built parts.
- Q: Where should the icon register live, the single list that maps each product or feature to its one icon and source? → A: A new appendix page, `docs/12-appendix/icon-register.md`, with one table (product or feature, label variants, icon, source id, kind), linked from the documentation home's appendix list, the contributing guide, and each Legend.
- Q: Which Microsoft icon library should supply the generic glyphs for features, concepts, and organization-built or unnamed parts? → A: The Microsoft 365 architecture glyphs already used (S-002) first; Fluent UI System Icons, Microsoft's maintained open-source icon library, for concepts that set lacks, recorded as a new icon source.
- Q: Should each product logo get its own decision record, or should one record cover all new logos in a table? → A: One new decision record for all new logo exceptions, with a table (product or vendor, logo source id, owner) and a shared expiry of 2027-11-30; DR-140 stays the README banner's record.
- Q: Should the documentation validator fail when a product-specific diagram still contains a placeholder that isn't on the icon register's exception list? → A: Yes; the validator finds labeled neutral shapes in every product-specific diagram and fails for any whose label isn't on the exception list.
- Q: How should a placeholder that names several products show its icons? → A: One icon per distinct product or vendor named, side by side, up to three; features named in the label add no icons; with more than three, only the main (first-named) product's icon.
- Q: How should a replaced placeholder look: icons inside the existing box, or the icon-above-label style the diagrams already use? → A: An icon chip: the box keeps its position and size, 32 px icons sit at its left with the label to their right, and the dashed border becomes solid; a box is widened slightly only where several icons need room. (Superseded during planning; see the correction below.)
- Q: When a named Microsoft product has no icon or logo of its own, should it use its product family's logo or a distinct glyph? → A: Its product family's official logo (for example the Copilot logo for Copilot Chat, Copilot Cowork, and Work IQ); the label tells them apart, and a logo shared by several products in one chip appears once.
- Q: When a placeholder names a product feature on its own, such as "Microsoft Purview Audit", "Audit (CopilotInteraction)", or "Copilot usage report", should it show a glyph for the feature or its product's icon? → A: A feature glyph: one fitting glyph from the Microsoft 365 glyphs or Fluent UI System Icons, the same for all the feature's label variants; labels that name the product itself keep the product's icon or logo.
- Q: Should boxes for process steps, rules, and documents, such as "Pilot wave (6–8 weeks)", "Manager briefing", "Minimum group size (at least 10)", or "KPI scorecard", also get glyphs, or only boxes for services, features, and components? → A: Everything gets a glyph: process steps, rules, and documents get the best-fitting glyph (Microsoft 365 glyphs, then Fluent UI System Icons), so every placeholder becomes an icon chip, and the 95% target counts all 308.
- Q: Which form of a logo should an icon chip show: the symbol alone, or the full logo including the company's name in lettering? → A: The symbol only, as published, in the variant its guidelines give for light backgrounds; if only a wordmark is published, the item uses a generic glyph instead.
- Q: Should the icons already in the diagrams also be brought in line with the icon register, or should only the replaced placeholders follow it? → A: All icons: the register covers every product, feature, and concept in all product-specific diagrams; existing icon nodes whose icon differs from the register's get the register's icon, keeping their node style, size, label, and position; SC-002 applies to all icons.
- Q: How detailed should the icon register be: one row per named product or feature plus one row per type of generic concept, or one row for every distinct label? → A: Named products and features get one row each, listing all their label variants; generic concepts are grouped by type (for example person or role, group or committee, document or record, report or dashboard, process step or wave), with one glyph and example labels per type.
- Q: Should the documentation validator also fail when the same label shows different icons in different diagrams? → A: Yes; the validator fails when one label (or one chip's set of labels) shows different embedded icons across product-specific diagrams; checking each icon against the register stays a review step.
- Q: How should the icon register page show the icons, given that icon files may never be committed and may only appear embedded in an image? → A: One generated `.svg` icon sheet on the register page that embeds every register icon next to its row number and name; the table rows carry the same numbers; the sheet has no diagram id.
- Q: Apart from products sharing a family logo, may two different register rows use the same icon? → A: No; every register row has its own icon, family logos (FR-003 step 2) are the only shared icons, and reviewers check this on the icon sheet.
- Q: Should the constitution amendment also allow a product family's logo for a Microsoft product without a logo of its own, and name Fluent UI System Icons as an allowed Microsoft icon source? → A: Yes; amendment 1.4.0 covers third-party logos, a product family's official logo for a named Microsoft product without its own icon or logo, and Microsoft's maintained icon libraries (Microsoft 365 architecture glyphs, Fluent UI System Icons) as official Microsoft icon sources.
- Q: Should the validator's same-icon check treat all label variants in one register row as the same thing, and should it also enforce that register rows don't share icons? → A: Both: the validator fails when the label variants of one register row show different icons in the diagrams (unlisted labels keep the exact-label check), and when two register rows name the same icon file, except rows marked as family logos; whether a diagram embeds the file its row names stays a review step.
- Q: When a label names several features rather than several products, which icons should it show, and does the same rule apply to existing icon nodes that name several products? → A: One rule for all: a label naming several features or products shows one icon per distinct feature or product, side by side, up to three (a shared logo once; with more than three, only the first-named); existing icon nodes follow the same rule with their 48 px icons side by side above the unchanged label.
- Q (correction during planning, 2026-11-30): The chip question assumed placeholders hold their label inside the box; in fact 289 of the 308 are empty 48 px-tall dashed boxes with the caption beneath, at the same spot and size as an icon node, and 19 hold a product name inside plus a caption beneath. Given that, how should placeholders be replaced? → A: The 289 empty boxes become icon nodes: 48 px icons, up to three side by side, centered where the box was, caption unchanged beneath, no layout change. Only the 19 boxes with a product name inside become icon chips: solid border, 32 px icons at the left, the name to their right, caption unchanged beneath.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Recognize every product at a glance (Priority: P1)

An executive sponsor, an enterprise architect, or a platform owner looks at any product-specific diagram and recognizes each Microsoft service and feature from its icon, without reading every label.

**Why this priority**: Placeholders make a third of the product-specific diagrams look unfinished and slow down recognition, which is the point of the product-specific tier.

**Independent Test**: Open the product-specific diagrams of one section that had placeholders; every Microsoft service and feature shows an icon next to its name, and no placeholder remains except a listed exception.

**Acceptance Scenarios**:

1. **Given** a product-specific diagram that showed a labeled neutral shape for a Microsoft service or feature, **When** the reader opens it, **Then** that item shows its icon at the same position with its unchanged caption: as an icon node like the existing ones, or, where the box held a product name, as an icon chip with that name.
2. **Given** all 97 product-specific diagrams, **When** they are checked, **Then** no labeled neutral shape remains except the items on the exception list, each with its reason.
3. **Given** an updated diagram, **When** it's viewed at slide size and in grayscale, **Then** every icon and label stays legible and nothing overlaps.

---

### User Story 2 - See the same icon for the same thing everywhere (Priority: P1)

A reader moving across sections sees the same icon for the same product or feature every time, so icons become a reliable visual language.

**Why this priority**: The placeholders use 230 different labels, often for the same thing ("Audit", "Microsoft Purview audit", "Audit (CopilotInteraction)"); without one mapping, new icons would be inconsistent across sections.

**Independent Test**: Pick five products or features that appear in several sections; each shows the same icon in every diagram.

**Acceptance Scenarios**:

1. **Given** one product or feature shown in several diagrams, as an icon node or an icon chip, **When** the reader compares them, **Then** it has the same icon everywhere.
2. **Given** the icon register, **When** a contributor looks up a product or feature, **Then** they find exactly one icon, its source, and the label variants it covers; for a generic concept, they find its type's one glyph.

---

### User Story 3 - Trust that every icon is legitimate (Priority: P2)

A reviewer checks that every icon comes from an allowed source, is unmodified, and is recorded, so the relaxed rule doesn't weaken the constitution.

**Why this priority**: A relaxed rule widens the sources; without traceability, a model-drawn or wrong icon could slip in.

**Independent Test**: Pick ten new icons; each traces to an allowed source in the icon register, and each product logo used under the logo exception has a decision record with source, owner, and expiry.

**Acceptance Scenarios**:

1. **Given** any icon in a diagram or illustration, **When** the reviewer traces it, **Then** it comes from an allowed source in the icon register and is unmodified.
2. **Given** a diagram's Legend, **When** it's compared with the icons shown, **Then** it names exactly the icon sources shown and any remaining gaps.
3. **Given** a product shown with its official logo, **When** the reviewer checks it, **Then** a decision record holds its source, owner, and expiry, and the revalidation checklist re-checks it quarterly.

---

### User Story 4 - Illustrations match the diagrams (Priority: P3)

A stakeholder sees the same icons in the illustrations as in the diagrams, where the illustrations show products at all.

**Why this priority**: Illustrations are secondary to diagrams, but labeled shapes in them look inconsistent once the diagrams have icons.

**Independent Test**: Open the section 02 illustrations; the labeled shapes for products have become the register's icons, and the section 01 hero and journey still show no product icons.

**Acceptance Scenarios**:

1. **Given** a section 02 illustration that showed a labeled shape for a product, **When** it's recomposed, **Then** the shape becomes that product's register icon with its label, and the illustration stays within its size limit and legible.
2. **Given** the section 01 hero and journey illustrations, **When** this feature is complete, **Then** they still show no product icons or product names.

---

### Edge Cases

- One placeholder names several products ("Microsoft 365 Copilot and Copilot Cowork", "AI model providers: Anthropic, OpenAI; SpaceXAI"): it shows one icon per distinct product or vendor named, side by side, up to three, and keeps its label. Features named in the label (for example "Microsoft Purview (labels, DLP, audit)") add no icons; with more than three products, it shows only the main (first-named) product's icon. A label naming several features ("Sensitivity labels and DLP", "Audit, retention, and eDiscovery") shows one glyph per feature the same way, and an existing icon node naming several products ("OneDrive and SharePoint") shows their icons side by side above its label.
- A named Microsoft product has no icon or logo of its own (for example Copilot Chat, Copilot Cowork, or Work IQ, if Microsoft publishes only the Copilot logo): it shows its product family's official logo, and its label tells it apart; "Microsoft 365 Copilot and Copilot Cowork" then shows the Copilot logo once.
- One feature has several label variants ("Audit", "Microsoft Purview audit", "Audit (CopilotInteraction)"): all variants use the same register icon.
- A feature of a product has no icon of its own (for example sensitivity labels or eDiscovery): it shows the one feature glyph the register assigns, not its product's logo, so audit, DLP, and labels boxes side by side look different; a label whose subject is the product, with features in brackets, shows the product's icon or logo.
- A named third-party product or vendor (for example an AI model provider): it shows the vendor's official logo with an attribution; an unnamed, organization-chosen, or organization-built part ("the organization's ITSM tool", a remote MCP server in general): it uses a generic glyph that fits its role and keeps its label.
- A vendor's currently provided logo doesn't match the name the documentation uses (SpaceXAI: its brand page (x.ai/legal/brand-guidelines) now redirects to spacexsi.com, where the company calls itself SpaceX Super Intelligence (SpaceXSI) and its logo download provides only the SpaceX symbol and wordmark, which don't match the name "SpaceXAI" that Microsoft Learn uses): it uses a generic glyph until the name settles, recorded in the logo decision record and re-checked quarterly (implementation decision 2026-12-01).
- A vendor's published brand guidelines don't allow its logo in third-party documentation, or no official logo file is published, or only a wordmark without a symbol is published: the item uses a generic glyph and keeps its label.
- An item is out of scope (Copilot Studio, other Copilot-branded products, personal accounts): it keeps a label without an icon, as section 01 and DR-139 require; the Copilot Studio icon is never used.
- A placeholder has an empty label: it's checked and either given the right label and icon or removed, without changing the diagram's meaning.
- Microsoft later publishes an official icon for a product shown with its logo or a generic glyph: the revalidation checklist flags it, and the register and diagrams switch to it.
- A new icon has a strong color on a colored group fill: it stays recognizable in color and in grayscale; the icon itself is never recolored.
- A diagram grows larger after icons are embedded: it stays at most 400 KB.

## Requirements *(mandatory)*

### Functional Requirements

**Scope**

- **FR-001**: The feature MUST update every product-specific diagram in sections 01 to 11 that contains labeled neutral shapes for services, features, other components, process steps, rules, or documents (82 of the 97 on 2026-11-30), every product-specific diagram whose existing icon nodes differ from the icon register (decided 2026-11-30), and the illustrations whose labeled shapes stand for products. The generic (Mermaid) diagrams stay vendor-neutral, without icons, as constitution Principle II requires.
- **FR-002**: Each labeled neutral shape, whether it stands for a service, feature, component, process step, rule, or document (decided 2026-11-30), MUST be replaced by an icon next to the unchanged label, at the same position, so that at least 95% of all 308 placeholders show icons, as icon nodes or icon chips (FR-005). Every remaining placeholder MUST be on an exception list with its reason; allowed reasons are out-of-scope items (FR-010) and items with no fitting icon under the rule of FR-003.
- **FR-003**: Icons MUST be chosen with a relaxed rule (decided 2026-11-30), in this order of preference:
  1. a Microsoft product's or service's own icon from an official Microsoft icon set;
  2. a Microsoft product's official logo, as served by Microsoft on a Microsoft website, under the constitution's logo exception; a Microsoft product with no icon or logo of its own uses its product family's official logo (decided 2026-11-30; allowed by the amendment of FR-014), for example the Copilot logo for Copilot Chat, Copilot Cowork, and Work IQ, and its label tells it apart; a named Microsoft product with no icon, no own logo, and no usable family logo (for example Microsoft Purview, Microsoft Defender XDR, Microsoft Graph, Microsoft Teams, Outlook, SharePoint, OneDrive, Microsoft Edge, Viva Engage, Viva Insights, or the Microsoft 365 admin center) shows its own distinct glyph from Microsoft's icon libraries (see the last paragraph of this requirement) and stays on the revalidation checklist (analysis decision 2026-11-30);
  3. for a feature of a Microsoft product (for example sensitivity labels, DLP, audit, or eDiscovery in Microsoft Purview, or the Copilot usage report), one glyph that fits the feature from Microsoft's own icon libraries (see the last paragraph of this requirement), the same for all the feature's label variants (decided 2026-11-30). This applies when the label's subject is the feature, even if the product name qualifies it ("Microsoft Purview Audit", "Purview audit: JailbreakDetected"); when the label's subject is the product, with features only in brackets or after a colon ("Microsoft Purview (labels, DLP, audit)"), it shows the product's icon or logo; a label whose subject is several features ("Sensitivity labels and DLP") shows one glyph per feature, as FR-005 describes;
  4. for a third-party product or vendor that the documentation names (for example an AI model provider), its official logo from the vendor's own brand or press resources, used as the vendor's published usage guidelines allow, under the logo exception extended by FR-014;
  5. for a generic concept, a process step, rule, or document (for example "Pilot wave (6–8 weeks)", "Minimum group size (at least 10)", or "KPI scorecard"), or an unnamed, organization-chosen, or organization-built part (for example "the organization's ITSM tool" or a remote MCP server in general), the glyph that best fits its role from Microsoft's own icon libraries.

  Microsoft's own icon libraries for glyphs are, in this order (decided 2026-11-30): the Microsoft 365 architecture glyphs already used in the diagrams (S-002), then Fluent UI System Icons, Microsoft's maintained open-source icon library, for concepts the first set lacks; Fluent UI System Icons is registered as a new icon source, and both libraries are named as official Microsoft icon sources in the constitution amendment (FR-014).

  Every icon is used unmodified (never redrawn, recolored, cropped, or distorted), keeps its label next to it, and is never drawn by the image model. A logo, Microsoft or third-party, is shown as its published symbol alone, without a wordmark (the name set in lettering), in the variant its guidelines give for light backgrounds (decided 2026-11-30); if only a wordmark is published, the item uses a generic glyph under step 5 instead.
- **FR-004**: The same product, feature, or concept MUST use the same icon in every diagram and illustration, for existing icon nodes as well as replaced placeholders (decided 2026-11-30). One icon register MUST map each product, feature, or concept, with its label variants, to exactly one icon and its source. Conversely, every register row MUST have its own icon, so an icon means one thing, and the same glyph in another size, style, or color counts as the same icon (analysis decision 2026-11-30, fourth pass); the only shared icons are family logos (FR-003 step 2); the validator checks this in the register table and reviewers see it on the icon sheet (decided 2026-11-30). The register is a new appendix page, `docs/12-appendix/icon-register.md` (decided 2026-11-30), with one numbered table: product, feature, or concept type, label variants, icon file name, source id from the source register, and kind, one of six (analysis decision 2026-11-30): official icon set, logo exception, family logo, third-party logo, Microsoft 365 glyph, or Fluent UI System Icons glyph. Named products and features get one row each, listing all their label variants; generic concepts are grouped by type (for example person or role, group or committee, document or record, report or dashboard, process step or wave), one row and one glyph per type, with example labels (decided 2026-11-30), so a label the register doesn't list takes the glyph of its type. The page shows the icons on one generated `.svg` icon sheet (decided 2026-11-30) that embeds every register icon next to its row number and name, as diagrams do, because icon files are never committed; the sheet has no diagram id and isn't in the diagram index, but like a diagram it carries a title, a legend explaining the numbers and marking each kind, and a caption stating that it supports the one-icon-per-row decision (analysis decision 2026-11-30, second pass). The page also holds the exception list (FR-002) and the third-party trademark attributions (FR-009). It is linked from the documentation home's appendix list, the contributing guide, and each updated Legend.

**Diagrams**

- **FR-005**: Updated diagrams MUST keep their content, ids, numbered markers, Steps lists, and layout; only two things change: existing icon nodes whose icon differs from the register's get the register's icon, keeping their node style, 48 px icon size, label, and position; and placeholders change into icons (decided 2026-11-30, corrected during planning): an empty placeholder box (289 of 308) becomes an icon node, its 48 px icons centered where the box was and its caption unchanged beneath, exactly like the existing icon nodes; a box with a product name inside (19 of 308) becomes an icon chip that keeps its position and size, its dashed border becomes solid, its 32 px icons sit at its left and the name to their right, its caption unchanged beneath, and it is widened slightly, about its center, where several icons or the name beside the icon need room (16 of the 19, all with one icon; implementation decision 2026-12-01). A label naming several products, vendors, or features, on a placeholder or an existing icon node, shows one icon per distinct product, vendor, or feature, side by side, up to three (decided 2026-11-30): 32 px in an icon chip, 48 px above the unchanged caption in an icon node. Whatever the label's subject, names after a colon or in brackets add icons only when they are named products or vendors; features, attributes, and concepts there add none (analysis decision 2026-11-30). A product named inside such a phrase still adds its icon ("Message center (Graph API)", "Restricted part (Highly Confidential, Entra group)", "Spending policy (Cowork access)"), but the name of a setting or location ("Retention (Microsoft Copilot experiences)") and a scope or exclusion statement ("Compliance Manager (Copilot only; not Cowork)") add none (implementation decision 2026-12-01). A logo shared by several of the products named appears once; with more than three, only the first-named one's icon is shown. Labels stay readable at slide size and in grayscale, with no overlaps. Two layout adjustments keep the section 02 posters free of overlaps, without changing their content (implementation decision 2026-12-01): D-02-02 "Architecture on a page" is 60 px wider (1,700 px), with its tenant column widened to fit the control-plane chips, and in D-02-17 "North Star enterprise architecture" the Microsoft 365 Copilot experience box takes 30 px from the Copilot Cowork experience box.
- **FR-006**: Each updated diagram's Legend MUST name exactly the icon sources it shows and its remaining gaps; diagram descriptions and known limitations that mention labeled neutral shapes or missing icons MUST be updated to match.
- **FR-007**: Each diagram MUST stay a single editable `.drawio.svg` with embedded icons that renders on GitHub, and no diagram may exceed 400 KB; the same hard limit applies to the illustrations (analysis decision 2026-11-30). The icon sheet is exempt: as one editable `.drawio.svg`, it embeds each of its about 160 icons twice (render layer and draw.io XML) and measures about 890 KB (implementation decision 2026-12-01).

**Illustrations**

- **FR-008**: The section 02 illustrations whose labeled shapes stand for products MUST be recomposed with the register's icons, using the same backgrounds where possible; a background is regenerated only if the new icons don't fit. The section 01 hero and journey illustrations stay without product icons or names (decided 2026-11-27); the section 01 outcomes illustration and the README banner stay as they are unless an icon they show changes in the register.

**Records and guidance**

- **FR-009**: Each logo used under the logo exception, Microsoft or third-party, MUST be recorded with its source, owner, and expiry, and re-checked at each quarterly compliance review. All new logos are recorded in one new decision record with a table (product or vendor, logo source id, owner) and a shared expiry of 2027-11-30 (decided 2026-11-30); DR-140 stays the record of the README banner's Copilot logo, and the diagrams reuse that logo under the new record; each new icon source MUST be registered in the source register; the revalidation checklist item on products without official icons MUST list what is still shown by logo or generic glyph. Third-party logos MUST carry a trademark attribution naming their owner exactly as the vendor's brand or legal page states it, in the icon register's trademark section and in the Legend of each diagram that shows one, and the documentation MUST NOT suggest that the vendor endorses it (analysis decision 2026-11-30). The logo decision record MUST also record Microsoft's trademark guidance that its logos and product icons need a license, and the mitigations: recorded exceptions, a trademark footnote, no implied endorsement, and the quarterly re-check (analysis decision 2026-11-30).
- **FR-010**: Out-of-scope items (Copilot Studio, other Copilot-branded products, personal accounts) MUST keep labels without icons, as section 01 and DR-003 and DR-139 require; the Copilot Studio icon MUST NOT be used anywhere.
- **FR-011**: The contributing guide's Icons convention MUST describe the relaxed rule of FR-003 and point to the icon register, so later contributors follow it.
- **FR-012**: The documentation validator MUST be extended (decided 2026-11-30) to find the labeled neutral shapes in every product-specific diagram and fail for any whose label isn't on the icon register's exception list, so placeholders can't return unnoticed. It MUST also fail (decided 2026-11-30) when one label, or the set of names on one multi-icon node or chip, shows different embedded icons across product-specific diagrams; when the label variants listed in one register row show different icons, so variants such as "Audit (CopilotInteraction)" and "Microsoft Purview Audit" can't drift apart; and when two register rows use the same glyph, comparing their icon file names normalized to a glyph identity that ignores size, style, and color variants (analysis decision 2026-11-30, fourth pass), unless every row sharing it except at most one has the kind family logo (for example the Copilot logo, shared by Microsoft 365 Copilot and its family-logo rows). Whether a diagram embeds the file its row names stays a review step; after this feature it MUST report 0 failures and 0 warnings.
- **FR-013**: Changes MUST be limited to the product-specific diagrams, the affected illustrations, the Legends, descriptions, and known limitations that mention icons, the new icon register page, its icon sheet, and its link in the documentation home's appendix list, the constitution (FR-014), the documentation validator (FR-012), the decision log, the source register, the revalidation checklist, and the contributing guide. Diagram ids, the diagram index, the glossary, and the traceability view stay unchanged.
- **FR-014**: The constitution MUST be amended (MINOR version 1.4.0, with a Sync Impact Report, rationale, and migration impact, approved by a repository maintainer before merge) so that Principle II covers every source the relaxed rule uses (decided 2026-11-30): (a) Microsoft's maintained icon libraries, the Microsoft 365 architecture glyphs and Fluent UI System Icons, count as official Microsoft icon sources; (b) the logo exception also allows a product family's official logo, as served by Microsoft on a Microsoft website, for a named Microsoft product that has no icon or logo of its own; (c) the product-specific tier's rule "use official product icons for each named Microsoft service or component" reads "where one exists, and otherwise the logo or glyph the icon register assigns" (analysis decision 2026-11-30); and (d) the logo exception also covers third-party products and vendors that the documentation names: their official logo symbol (without wordmark) from the vendor's own brand or press resources, unmodified, used as the vendor's published guidelines allow, recorded in a decision record with source, owner, and expiry, re-checked quarterly, and attributed to its owner.

### Key Entities *(include if feature involves data)*

- **Placeholder**: a labeled neutral shape (white, dashed border, 48 px tall) in a product-specific diagram, with a caption beneath and, in 19 cases, a product name inside; its name (the inside name if present, else the caption), diagram, and position. Once replaced, an empty box becomes an **icon node** (48 px icons, caption beneath) and a box with an inside name becomes an **icon chip** (the same box with a solid border, 32 px icons at the left, the name to their right, caption beneath).
- **Icon register entry**: a row of `docs/12-appendix/icon-register.md`, for one named product or feature or for one type of generic concept: its name, its label variants (or example labels for a concept type), its icon, the icon's file name, source id, and kind (official icon set, logo exception, family logo, third-party logo, Microsoft 365 glyph, or Fluent UI System Icons glyph). Third-party logos are attributed in the register's trademark section, not in their row.
- **Logo exception**: a product's published logo symbol (never a wordmark), from a Microsoft website for Microsoft products or from the vendor's own brand or press resources for third-party products, with source, owner, expiry, quarterly re-check, and for third parties an attribution; all new logo exceptions share one decision record with a row each and the expiry 2027-11-30.
- **Exception list entry**: a placeholder kept without an icon, with its reason.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: At least 95% of the 308 placeholders found on 2026-11-30 show an icon; 100% of the remaining ones are on the exception list with a reason.
- **SC-002**: Across all product-specific diagrams, icon nodes and icon chips alike, 0 labels for the same product, feature, or concept show two different icons (28 did on 2026-11-30); 100% of register entries map to exactly one icon, and 0 icons are used by two register rows except family logos.
- **SC-003**: 100% of icons trace to an allowed source in the icon register; 0 icons are drawn by the image model, recolored, or distorted; 0 Copilot Studio icons appear.
- **SC-004**: 100% of updated diagrams have a Legend that names exactly the icon sources shown and remaining gaps; 0 descriptions or known limitations still claim an icon is missing where one is now shown.
- **SC-005**: In two parts (analysis decision 2026-11-30): shown ten randomly chosen updated items whose register kind is official icon set, logo exception, family logo, or third-party logo, with captions hidden, a stakeholder names at least 9; and shown ten randomly chosen items whose kind is Microsoft 365 glyph or Fluent UI System Icons glyph, in their diagrams (sample defined by kind: analysis decision 2026-11-30, second pass), with captions visible, the stakeholder locates at least 9 within one minute.
- **SC-006**: The documentation validator reports 0 failures and 0 warnings, and it fails when a test edit adds an unlisted placeholder to any product-specific diagram or gives a label or label variant a second, different icon in another diagram, or gives two register rows the same glyph, even in another size, style, or color; every diagram and illustration is at most 400 KB (the icon sheet is exempt, FR-007), and every diagram stays legible in grayscale at slide size.
- **SC-007**: The section 01 hero and journey illustrations show 0 product icons; 100% of logos used, Microsoft and third-party, have a decision record with source, owner, and expiry; 100% of third-party logos carry an attribution to their owner.

## Assumptions

- "Placeholders" means the labeled neutral shapes in product-specific diagrams and the labeled shapes in illustrations; generic Mermaid diagrams are vendor-neutral by constitution Principle II and keep no icons.
- "All services and features" means every Microsoft service, product, and product feature shown, plus third-party parts, organization-built parts, process steps, rules, and documents, which get a logo or glyph under FR-003; "rare exceptions" are out-of-scope items and items with no fitting icon, together at most 5% of the placeholders.
- Icon sets and downloaded logos stay in the ignored `docs/assets/icons/` folder and are never committed; only the icons a diagram uses are embedded.
- The logo exception of constitution version 1.3.0 covers a named Microsoft product's own logo only, and Principle II names only official Microsoft icon sets; this feature's amendment 1.4.0 adds family logos, third-party logos, and Microsoft's maintained icon libraries, and lets the product-specific tier use the register's logo or glyph where no official product icon exists (FR-014).
- The session-local generators and diagram specs used to build the diagrams are available, so diagrams can be regenerated rather than redrawn; where a spec is missing, the diagram is edited in place.
- Diagram content (components, building blocks, flows, steps) is final; this feature changes only how items are shown.
- The other next steps in the user's notes (what must be tested live, and engineering projects using Copilot or Cowork) are later specifications.
