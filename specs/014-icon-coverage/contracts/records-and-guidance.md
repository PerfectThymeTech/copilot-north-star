# Contract: Records and guidance

**Files**:
- `.specify/memory/constitution.md`
- `docs/12-appendix/decision-log.md`
- `docs/12-appendix/source-register.md`
- `docs/12-appendix/revalidation-checklist.md`
- `docs/contributing.md`
- `docs/README.md`

**Requirements**: FR-009, FR-011, FR-013, FR-014 | **Research**: R10, R15, R16

## Constitution 1.4.0

**Principle II**: the sentence "Icons MUST come from official Microsoft icon sets and MUST NOT be redrawn, recolored, or distorted." and the logo exception that follows it are replaced with:

> Icons MUST come from official Microsoft icon sources and MUST NOT be redrawn, recolored, cropped, or distorted. Official Microsoft icon sources are Microsoft's published architecture icon sets and its maintained icon libraries, the Microsoft 365 architecture glyphs and Fluent UI System Icons. **Logo exception**: where no official Microsoft icon set contains an icon for a named Microsoft product, that product's official logo, as served by Microsoft on a Microsoft website, MAY be used unmodified; where the product has no icon or logo of its own, its product family's official logo MAY stand in for it, with the product's name beside it. A named third-party product or vendor MAY be shown with its official logo symbol, without wordmark, from the vendor's own brand or press resources, where the vendor's published guidelines allow such use, with an attribution to its owner and without implying endorsement. Each logo exception MUST be recorded in a decision record with its source, owner, and expiry, MUST be re-checked at each quarterly compliance review, and MUST be replaced once an official icon is published.

**Principle II, product-specific tier** (analysis decision 2026-11-30): "- **Product-specific designs**: physical and solution views that use official product icons for each named Microsoft service or component." becomes:

```markdown
- **Product-specific designs**: physical and solution views that use official product icons for
  each named Microsoft service or component where one exists, and otherwise the logo or glyph the
  icon register assigns.
```

**Workflow & Quality Gates**: "icons official or recorded as logo exceptions" becomes "icons from official Microsoft icon sources or recorded as logo exceptions".

**Version line**: `**Version**: 1.4.0 | **Ratified**: 2026-11-13 | **Last Amended**: 2026-11-30`

**Sync Impact Report**: replaces the 1.3.0 report.
- Version change: 1.3.0 → 1.4.0 (MINOR: materially expanded guidance in Principle II).
- Modified principles: II. Visual-First Communication. Four changes:
  - Microsoft's maintained icon libraries are official icon sources;
  - the logo exception adds family logos;
  - the logo exception adds third-party logo symbols where vendor guidelines allow;
  - the product-specific tier uses official product icons where they exist, and otherwise the icon register's logo or glyph.
- Modified sections: Workflow & Quality Gates. The review rule's icon wording changes.
- Added sections: none. Removed sections: none.
- Templates requiring updates: none ✅
- Runtime guidance requiring updates: `docs/contributing.md` "Icons" convention, rewritten for the relaxed rule and the icon register ✅ updated (specs/014-icon-coverage).
- Migration impact:
  - all product-specific diagrams follow the icon register;
  - placeholders become icons;
  - existing icons are aligned;
  - logo exceptions are recorded in DR-142;
  - the validator enforces the register (specs/014-icon-coverage).
- Follow-up TODOs: none.

## DR-141: Icon coverage: relaxed icon rule, icon register, and icon checks

| Field | Draft |
|---|---|
| Status | accepted |
| Date | 2026-11-30 |
| Context | On 2026-11-30, 308 labeled neutral shapes stood in 82 of the 97 product-specific diagrams, and 28 labels showed more than one icon across diagrams. Official icon sets have no icon for most Microsoft 365 products shown [S-002], [S-005], [S-073]. |
| Options considered | Keep placeholders where no official icon exists; official icons and logos only, with placeholders elsewhere; a relaxed rule with an icon register (chosen) |
| Decision | Icons follow the relaxed rule in five steps: official icon; the product's or its family's logo, or, for a named Microsoft product with no icon and no usable logo, its own distinct glyph, kept on the revalidation checklist; feature glyph; third-party logo where allowed; and concept glyph. The glyph libraries are the Microsoft 365 glyphs [S-002], then Fluent UI System Icons [S-559]. One icon register maps every product, feature, and concept to one icon, and every row has its own icon except family logos. Empty placeholders become icon nodes, and placeholders with a product name inside become icon chips. Existing icons are aligned. The validator fails on unlisted placeholders, on one name with different icons, on register variants with different icons, and on two rows sharing an icon file. |
| Consequences | 97 diagrams regenerated; Legends link the register; products without an icon or usable logo (Microsoft Purview, Defender XDR, Graph, Teams, Outlook, SharePoint, OneDrive, Edge, Viva, the Microsoft 365 admin center) show a distinct glyph and stay on the revalidation checklist; contributors add rows to the register for new items |
| Affects | 01-vision-and-scope to 11-continuous-evaluation, 12-appendix |
| Sources | [S-002], [S-003], [S-005], [S-073], [S-559] |

## DR-142: Logo exceptions in diagrams

| Field | Draft |
|---|---|
| Status | accepted |
| Date | 2026-11-30 |
| Context | Constitution 1.4.0 allows recorded logo exceptions: Microsoft logos, family logos, and third-party logo symbols. Microsoft's trademark guidance says logos and product icons need a license [S-565]; vendors publish their own terms [S-561], [S-562], [S-563], [S-564]. |
| Options considered | No logos; logos only for Microsoft products; logos wherever the owner's published guidelines allow (chosen) |
| Decision | The diagrams and illustrations use the logos in the table below, unmodified, symbol only, light-background variant, with the trademark section of the icon register and Legend attributions for third-party logos. Not used: the SharePoint, Office, and Edge files on Microsoft Learn (raster, outdated, or not renderable); the Anthropic and GitHub logos (their guidelines require prior approval); the SpaceXAI symbol (implementation decision 2026-12-01: the vendor's guidelines now provide only SpaceX marks under the name SpaceX Super Intelligence, which don't match the name Microsoft Learn uses). Mitigations for Microsoft's license requirement [S-565]: recorded exceptions in the table, the trademark footnote and third-party attributions in the icon register, no implied endorsement by or affiliation with the owners, and the quarterly re-check (convergence 2026-12-01, FR-009). |
| Owner | repository maintainer |
| Expires | 2027-11-30, or earlier for a logo when an official icon is published; each quarterly compliance review re-checks the sources and the vendors' guidelines, and the owner renews or closes the exception at expiry |
| Consequences | Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, Work IQ, and Microsoft Copilot show the Copilot logo; SpaceXAI and Anthropic show the "AI model provider" glyph; the quarterly re-check covers SpaceXAI's brand and naming and switches to a logo once they settle |
| Affects | 01-vision-and-scope to 11-continuous-evaluation, 12-appendix |
| Sources | [S-558], [S-560], [S-561], [S-562], [S-563], [S-564], [S-565] |

Logo table, in the record's Decision:

| Product or vendor | Logo source | Kind | Owner |
|---|---|---|---|
| Microsoft 365 Copilot | [S-558] | logo exception | repository maintainer |
| Copilot Chat, Copilot Cowork, Work IQ, Microsoft Copilot | [S-558] | family logo | repository maintainer |
| Exchange Online (only if shown) | [S-560] | logo exception | repository maintainer |
| OpenAI | [S-561] | third-party logo | repository maintainer |

**DR-005** ("Official icon sets stay local and are never committed"): its decision says "Where no official icon exists, use a labeled neutral shape and record the gap." After its Sources line, add `- **Amended by**: DR-141 (2026-11-30)`.

**DR-140**: after its Sources line, add `- **Amended by**: DR-142 (2026-11-30)`.

## Source register rows

Each row is a 7-column row in the register's format: id, title, URL, verified date, status, used in, notes.

| Id | Title | URL | Notes (draft) |
|---|---|---|---|
| S-559 | Fluent UI System Icons | https://github.com/microsoft/fluentui-system-icons | MIT License, © Microsoft Corporation; npm package `@fluentui/svg-icons` 1.1.347 (2026-11-25), `{name}_{size}_{style}.svg`; color style marked deprecated; used unmodified, color style where published, else filled; files kept locally and never committed |
| S-560 | Exchange logo (Microsoft Learn) | https://learn.microsoft.com/en-us/media/logos/logo_exchange.svg | 64 × 64 vector, 1,282 bytes (2026-11-30); logo exception DR-142 |
| S-561 | OpenAI brand guidelines and logos | https://openai.com/brand/ | Blossom symbol `OAI_OpenAI-Blossom_Black.svg` from https://cdn.openai.com/brand/openai-logos.zip; use when directly related to OpenAI services, exactly as provided, acknowledging ownership, no implied endorsement |
| S-562 | SpaceX Super Intelligence (SpaceXSI) brand guidelines | https://spacexsi.com/legal/brand-guidelines | Redirected from https://x.ai/legal/brand-guidelines (2026-12-01); accurate references, logos "exactly as provided at the download link", no implied endorsement; the download (https://spacexsi.com/images/brand/spacex-logos-svg.zip) provides only SpaceX marks, so no logo is shown for "SpaceXAI", the name Microsoft Learn uses |
| S-563 | Anthropic trademark guidelines | https://www.anthropic.com/legal | Effective 2024-08-01; marks only as specifically permitted and in materials approved beforehand, so no Anthropic logo is shown |
| S-564 | GitHub logo guidelines | https://brand.github.com/foundations/logo | Permitted uses listed, but prior written permission required; the standalone Invertocat is for GitHub-owned environments, so no GitHub logo is shown |
| S-565 | Microsoft trademarks | https://www.microsoft.com/en-us/legal/intellectualproperty/trademarks | Logos and product icons need a license; recommended trademark footnote; basis for DR-142's risk statement |

Further details per row:
- **Verified**: 2026-11-30.
- **Status**: verified.
- **Used in**:
  - S-559 to S-561: "01–11 (icons), 12 (icon register)";
  - S-562 to S-565: "12 (icon register), decision log".

If no Exchange row exists, S-560 is dropped and the later ids move down by one, here and in DR-142.

## Revalidation checklist

The Target architecture item "Official icons for products that have none in the published sets: …" is replaced with:

```markdown
- [ ] Icons and logos ([icon register](./icon-register.md)):
  - Microsoft products still shown by logo or glyph: Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, Work IQ, Microsoft Copilot (Copilot logo); Microsoft Purview, Microsoft Defender XDR, Microsoft Graph, Microsoft Teams, Outlook, SharePoint, OneDrive, Microsoft Edge, Viva Engage, Viva Insights, and the Microsoft 365 admin center (glyphs). Re-check the official icon sets and Microsoft Learn logos, and switch to an official icon when one is published.
  - Re-check the logo exceptions DR-140 (expires 2027-11-28) and DR-142 (expires 2027-11-30), their sources, and the vendors' guidelines; re-check SpaceXAI's brand and its name in Microsoft Learn, and switch to its logo once they match.
  - Note whether Anthropic or GitHub now allow their logos in documentation.
  - Check that Fluent UI System Icons still publishes the color style used.

  Sources: [S-002], [S-005], [S-073], [S-558], [S-559], [S-561], [S-562], [S-563], [S-564].
```

## Contributing guide: Icons convention

The current Icons bullet is replaced with:

```markdown
- **Icons**: every product, feature, and concept in a product-specific diagram shows the one icon the [icon register](./12-appendix/icon-register.md) assigns, unmodified (no cropping, flipping, rotating, recoloring, or distortion), with its label beside it. Icons are chosen in this order:
  1. the product's icon from an official Microsoft icon set;
  2. the product's official Microsoft logo, or its product family's, as a logo exception; a named Microsoft product with no icon and no usable logo shows its own distinct glyph and stays on the revalidation checklist;
  3. for a feature, a fitting glyph;
  4. for a named third-party product or vendor, its logo symbol where its guidelines allow;
  5. otherwise, the glyph of the item's concept type.

  Glyphs come from the Microsoft 365 architecture glyphs, then Fluent UI System Icons. Every register row has its own icon; family logos are the only shared icons. Add a row before using a new icon; logos also need a decision record (for example DR-142). Placeholders (white dashed boxes) are allowed only for names on the register's exception list, and the validator enforces this. Icon files are never committed: keep them in the ignored `docs/assets/icons/` folder, and embed only the icons a diagram uses.
```

## Documentation home

- In the section table's appendix row, the description becomes "Glossary, decision log, source register, diagram index, traceability, exception template, revalidation checklist, icon register".
- The "Appendix pages:" line ends with `, [revalidation checklist](./12-appendix/revalidation-checklist.md), [icon register](./12-appendix/icon-register.md).`
