# Data Model: Main README

Phase 1 of [plan.md](./plan.md). The "data" is documentation content: blocks of the root README, the banner and its logo, the logo exception, and the validator checks. Formats are in [contracts/](./contracts/).

## README block

| Field | Description |
|---|---|
| Order | 1 to 8, as in [readme-page.md](./contracts/readme-page.md#order-fr-002) |
| Heading | None (banner, title, overview, entry link) or a `##` heading |
| Content | Text, links, or an image |
| Source | Section 01 Summary, D-01-01, section 02 Summary, glossary, or the documentation home |
| Budget | Counted words (research R1); total at most 200 |

**Validation**: the order is fixed; the entry link comes before the first `##` heading; total counted words at most 200 (R-WORDS).

## Objective label

| Field | Description |
|---|---|
| Label | D-01-01 node text without the number, for example "Better everyday work" |
| Full name | The objective's name in the section 01 Summary, first letter capitalized; the link title |
| Target | `docs/01-vision-and-scope/index.md#strategic-objectives` |
| Position | 1 to 5, in section 01's order |

**Validation**: exactly five; each full name occurs in the Summary's objectives sentence, in order (R-OBJ); labels match D-01-01 (session check).

## Synced sentence

| Field | Description |
|---|---|
| Kind | Purpose, vision, or scope |
| Source | Documentation home (purpose) or section 01 Summary (vision, scope) |
| Text | Identical to the source |

**Validation**: the vision and scope sentences are checked by the validator (R-VISION, R-SCOPE); the purpose sentence is checked by the session check.

## Architecture summary

| Field | Description |
|---|---|
| Sentences | Two |
| Components | All seven glossary names: Users and personas, Microsoft 365 Copilot experience, Copilot Cowork experience, Extensibility plane, Data and action plane, Control plane, Observability |
| Visual | D-02-17, unchanged, with alt text (30 words or fewer) and a caption linking its block in section 02, the generic D-02-01, and the source register |

**Validation**: all seven names present (R-COMP and the session check); no product names other than those in the component names; no status, prices, or numbers other than "five" stages.

## Banner

| Field | Description |
|---|---|
| File | `docs/images/north-star-banner.svg` |
| Size | 1536 × 384; at most about 400 KB |
| Background | Generated, abstract, text-free and icon-free; JPEG |
| Logo | Copilot logo, S-558, unmodified, uniformly scaled, on a white tile |
| Text | Title (two lines) and tagline |
| Alt text | 30 words or fewer, in the README |

**Validation**: exactly one product logo; no model-drawn text or icons; legible in color, grayscale, light theme, and dark theme; raw image not tracked (SC-006).

## Logo exception (DR-140)

| Field | Value |
|---|---|
| Principle | Constitution Principle II, logo exception (version 1.3.0) |
| Owner | Repository maintainer |
| Rationale | No official Microsoft 365 Copilot icon exists; Copilot should be recognizable at first sight |
| Expiry | 2027-11-28, or earlier when an official icon is published |
| Review | Each quarterly compliance review re-checks Microsoft's architecture icon sets |
| Mitigations | Logo once, only in the banner; source registered (S-558); trademark line; exception and amendment documented in the PR; the revalidation checklist's icon item names DR-140 |

**State transitions**: active → closed (official icon published; the banner switches to it) or active → renewed (owner sets a new expiry at review) or active → removed (expiry reached without renewal; the banner keeps only the title text).

## Validator README check

| Field | Description |
|---|---|
| Id | R-LINK, R-SAFE, R-VISION, R-SCOPE, R-OBJ, R-COMP, R-WORDS |
| Input | The root README, the section 01 Summary, and the glossary's component names |
| Result | A failure with the message in [validator-readme-checks.md](./contracts/validator-readme-checks.md#checks), or nothing |

**Validation**: each negative test N1 to N6 produces exactly its expected failure, and the validator passes again after the revert (SC-009).
