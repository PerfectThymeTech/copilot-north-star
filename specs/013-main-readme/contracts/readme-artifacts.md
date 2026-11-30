# Contract: README Artifacts

Formats for the banner, the logo exception, and the edits outside the root README (FR-017, FR-018). Facts and choices are in [research.md](../research.md).

## Banner: `docs/images/north-star-banner.svg`

| Property | Value |
|---|---|
| Size | 1536 × 384 (`viewBox="0 0 1536 384"`), corners clipped with radius 16 |
| Root | `role="img"`, `aria-labelledby` pointing to `title` and `desc` |
| `title` | "Microsoft 365 Copilot and Cowork North Star" |
| `desc` | "Banner: the Copilot logo, the title Microsoft 365 Copilot and Cowork North Star, and the tagline From assisted work to delegated work, over an abstract blue gradient with a single star." |
| Background | The generated image (research R4), cropped to 1536 × 384, embedded as JPEG (quality about 82); no text, letters, logos, icons, people, or buildings drawn by the image model |
| Logo | The unmodified S-558 file as a data URI, scaled uniformly to about 140 pixels, on a white rounded-square tile about 168 pixels high, left (research R5) |
| Title | White, bold, about 46 pixels, two lines: "Microsoft 365 Copilot and Cowork" and "North Star"; font stack "Segoe UI, Arial, sans-serif"; subtle shadow |
| Tagline | "From assisted work to delegated work", white at about 70% opacity, about 26 pixels |
| Not present | Any other product icon, logo, or brand mark; an "Illustrative" label; a caption |
| File size | At most about 400 KB |
| Raw image | Stays in the session folder; never committed |

The README alt text (30 words or fewer): "Banner: the Copilot logo with the title Microsoft 365 Copilot and Cowork North Star and the tagline From assisted work to delegated work."

## Decision record: DR-140 in `docs/12-appendix/decision-log.md`

```markdown
## DR-140 – Copilot logo in the README banner

- **Status**: accepted
- **Date**: 2026-11-28
- **Context**: The repository's landing page should make Copilot recognizable at first sight. Constitution Principle II requires icons from official Microsoft icon sets, unmodified, and since version 1.3.0 allows a product's official logo as a recorded logo exception when no set has its icon. On 2026-11-28 none of the sets has a Microsoft 365 Copilot icon: Azure Public Service Icons V25, the Microsoft 365 architecture icons, Microsoft Entra architecture icons, Power Platform icons (whose only Copilot icon is Copilot Studio's, out of scope), and Dynamics 365 icons.
- **Options considered**: No icon, with "Microsoft 365 Copilot" set large in the banner; the Microsoft 365 "Bot" glyph, labeled; the Copilot logo that Microsoft Learn serves, as a recorded logo exception.
- **Decision**: The README banner shows the Copilot logo from Microsoft Learn [S-558], unmodified and scaled uniformly, once and only in the banner, as a logo exception under constitution Principle II (version 1.3.0). The banner otherwise follows the DR-136 method (an icon-free, text-free generated background in an editable SVG), without the "Illustrative" label, because it conveys no architecture content.
- **Owner**: repository maintainer
- **Expires**: 2027-11-28, or earlier when Microsoft publishes an official Copilot icon in one of its architecture icon sets; each quarterly compliance review re-checks the icon sets, and the owner renews or closes the exception at expiry.
- **Consequences**: The README ends with a trademark and non-endorsement line; the pull request description documents the logo exception and the constitution amendment; the revalidation checklist carries the quarterly re-check. No other page uses the logo.
- **Affects**: README (repository root), 12-appendix
- **Sources**: [S-558], [S-002], [S-003], [S-005], [S-073]
```

## Source register: S-558 in `docs/12-appendix/source-register.md`

```markdown
| S-558 | Copilot logo (Microsoft Learn) | https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg | 2026-11-28 | verified | root README (banner) | The Copilot logo that Microsoft Learn serves as its product logo: a 20 × 20 SVG with gradient fills (2,958 bytes on 2026-11-28). Used unmodified, scaled uniformly, only in the README banner, under the exception DR-140. Not part of an official architecture icon set; Azure V25, Microsoft 365, Microsoft Entra, Power Platform, and Dynamics 365 icons were checked on 2026-11-28 and have no Microsoft 365 Copilot icon. |
```

## Contributing guide: `docs/contributing.md` "Conventions"

```markdown
- **Landing page**: the root [README](../README.md) repeats section 01's vision and scope sentences word for word, the five objective names (as link titles) with their D-01-01 short forms, and section 02's component names; its banner carries the Copilot logo as a logo exception (DR-140). A change to any of them updates the README in the same pull request; the validator fails when the README's links or images break, its sentences or objective names drift from section 01, it stops naming a glossary component, or it exceeds 200 words.
```

Add one sentence at the end of the existing **Icons** bullet (second analysis pass, C1):

```markdown
Where no official icon set has an icon for a named Microsoft product, the constitution's logo exception allows its official logo, unmodified, recorded in a decision record with source, owner, and expiry (for example DR-140).
```

Then change the constitution's Sync Impact Report line "Runtime guidance requiring updates: docs/contributing.md … ⚠ pending (specs/013-main-readme, task T015)" to "… ✅ updated (specs/013-main-readme)".

## Revalidation checklist: `docs/12-appendix/revalidation-checklist.md`

- **Target architecture items**, "Pages to update": append "and the root [README](../../README.md) (component names)".
- **Vision and scope items**, "Pages to update": append "and the root [README](../../README.md)".
- **Target architecture items**, the existing item "Official icons for products that have none in the published sets: …": insert before its source ids (second analysis pass, D1):

  ```markdown
  ; when an official Microsoft 365 Copilot icon is published, replace the Copilot logo in the README banner and close or renew the logo exception DR-140 (expires 2027-11-28)
  ```

  and add `[S-558]` to its source ids. No separate item is added, because this item and the Licensing and cost item on icon availability already re-check Copilot icons each quarter.

## Constitution amendment: `.specify/memory/constitution.md`

Version 1.2.0 → 1.3.0, as in [research R11](../research.md#r11-constitution-amendment-for-the-logo-analysis-k1):
- Principle II: one added passage, "**Logo exception**: where no official Microsoft icon set contains an icon for a named Microsoft product, that product's official logo, as served by Microsoft on a Microsoft website, MAY be used unmodified as a logo exception. Each logo exception MUST be recorded in a decision record with its source, owner, and expiry, MUST be re-checked at each quarterly compliance review, and MUST be replaced once an official icon is published."
- Workflow & Quality Gates: "icons official" becomes "icons official or recorded as logo exceptions".
- The version line reads `1.3.0`, last amended 2026-11-28, and a Sync Impact Report heads the file; it lists the contributing guide's Icons convention as runtime guidance to update, pending until T015 adds the sentence above.

## Unchanged

`docs/README.md`, sections 01 to 11, all diagrams, the diagram index, the glossary, and the traceability view. DR-136 gets no amendment line (research R8).
