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
- **Context**: The repository's landing page should make Copilot recognizable at first sight. Constitution Principle II requires icons from official Microsoft icon sets, unmodified. On 2026-11-28 none of the sets has a Microsoft 365 Copilot icon: Azure Public Service Icons V25, the Microsoft 365 architecture icons, Microsoft Entra architecture icons, Power Platform icons (whose only Copilot icon is Copilot Studio's, out of scope), and Dynamics 365 icons.
- **Options considered**: No icon, with "Microsoft 365 Copilot" set large in the banner; the Microsoft 365 "Bot" glyph, labeled; the Copilot logo that Microsoft Learn serves, as a recorded exception.
- **Decision**: The README banner shows the Copilot logo from Microsoft Learn [S-558], unmodified and scaled uniformly, once and only in the banner, as an exception to constitution Principle II. The banner otherwise follows the DR-136 method (an icon-free, text-free generated background in an editable SVG), without the "Illustrative" label, because it conveys no architecture content.
- **Owner**: repository maintainer
- **Expires**: 2027-11-28, or earlier when Microsoft publishes an official Copilot icon in one of its architecture icon sets; each quarterly compliance review re-checks the icon sets, and the owner renews or closes the exception at expiry.
- **Consequences**: The README ends with a trademark and non-endorsement line; the pull request description justifies the deviation; the revalidation checklist carries the quarterly re-check. No other page uses the logo.
- **Affects**: README (repository root), 12-appendix
- **Sources**: [S-558], [S-002], [S-003], [S-005], [S-073]
```

## Source register: S-558 in `docs/12-appendix/source-register.md`

```markdown
| S-558 | Copilot logo (Microsoft Learn) | https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg | 2026-11-28 | verified | 00 (README banner) | The Copilot logo that Microsoft Learn serves as its product logo: a 20 × 20 SVG with gradient fills (2,958 bytes on 2026-11-28). Used unmodified, scaled uniformly, only in the README banner, under the exception DR-140. Not part of an official architecture icon set; Azure V25, Microsoft 365, Microsoft Entra, Power Platform, and Dynamics 365 icons were checked on 2026-11-28 and have no Microsoft 365 Copilot icon. |
```

## Contributing guide: one bullet in `docs/contributing.md` "Conventions"

```markdown
- **Landing page**: the root [README](../README.md) repeats section 01's vision and scope sentences word for word, the five objective names (as link titles) with their D-01-01 short forms, and section 02's component names. A change to any of them updates the README in the same pull request; the validator fails when the README's links or images break, its sentences or objective names drift from section 01, or it exceeds 200 words.
```

## Revalidation checklist: `docs/12-appendix/revalidation-checklist.md`

- **Target architecture items**, "Pages to update": append "and the root [README](../../README.md) (component names)".
- **Vision and scope items**, "Pages to update": append "and the root [README](../../README.md)".
- **Vision and scope items**, one new item:

  ```markdown
  - [ ] Copilot logo exception (DR-140, expires 2027-11-28): check Microsoft's architecture icon sets for an official Copilot icon; replace the README banner logo when one exists; renew or close the exception [S-558], [S-005], [S-073].
  ```

## Unchanged

`docs/README.md`, sections 01 to 11, all diagrams, the diagram index, the glossary, and the traceability view. DR-136 gets no amendment line (research R8).
