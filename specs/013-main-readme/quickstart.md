# Quickstart: Validate the Main README

Validation guide for [plan.md](./plan.md). It proves the README, the banner, the registers, and the validator extension meet the spec. Formats are in [contracts/](./contracts/); entities in [data-model.md](./data-model.md).

## Prerequisites

- PowerShell 7+ (`pwsh`), Git, and a browser.
- Python 3 with Pillow from the PyPI mirror (`UV_DEFAULT_INDEX=https://packagefeedproxy.microsoft.io/pypi/simple`), for the session compositor, render, and check scripts (not committed).
- The branch `013-main-readme` checked out.

## 1. Documentation validator

```powershell
pwsh -File tools/validate-docs.ps1
```

Expected: `PASSED: 0 failures, 0 warning(s)` (SC-008), with the root README checked by R-LINK, R-SAFE, R-VISION, R-SCOPE, R-OBJ, R-COMP, and R-WORDS.

## 2. Negative tests (SC-009)

The README is committed at the end of Phase 5, so `git checkout -- README.md` restores the new version. Run N1 to N6 of [validator-readme-checks.md](./contracts/validator-readme-checks.md#negative-tests-sc-009) one at a time: make the edit, run the validator, confirm exactly the expected failure, then restore the file with `git checkout -- README.md` and confirm the validator passes again.

## 3. Session check

Run the session check `check_013.py` (not committed). Expected, all PASS:

| Check | Expected |
|---|---|
| Counted words | At most 200 (FR-003), the same number the validator computes |
| Order | Banner, title, overview, entry link before the first `##`, objectives, scope, architecture, get started, trademark line last (FR-002, SC-002) |
| Purpose sentence | Identical to the first sentence of `docs/README.md` (FR-006) |
| Objective labels | Identical to the D-01-01 node labels without numbers, in order (FR-007) |
| Components | All seven glossary component names in the architecture summary (FR-010) |
| Anchors | The six anchors of research R2 exist as headings in their target pages (GitHub slug rules) |
| Alt text | Banner and D-02-17 alt text at most 30 words each (SC-005) |
| Banner | At most about 400 KB; 1536 × 384; one embedded logo; no "Illustrative" text (SC-006) |
| Git hygiene | No raw generated image, no file under `docs/assets/`, no icon set tracked |
| Registers | DR-140 has Owner and Expires; S-558 is cited by DR-140 and its "Used in" reads "root README (banner)"; the Target architecture icon item names DR-140; the contributing Landing page bullet and Icons sentence exist; the constitution's Sync Impact Report marks the contributing guide updated (FR-017, FR-018) |

### Claims review (SC-007)

Compare each README sentence, caption, and link text with its source in the "Exact text and its sources" table of [readme-page.md](./contracts/readme-page.md#exact-text-and-its-sources). Expected: no claim beyond sections 01 and 02 and the documentation home, apart from the trademark line; no product status, prices, numbers other than "five" stages, tenant identifiers, or secrets. Record the result for the PR.

## 4. Banner review

1. Render `docs/images/north-star-banner.svg` in color and grayscale with `render_011.py` and view both: the title, tagline, and logo are legible; there's no other logo, icon, or model-drawn text (FR-005, SC-006).
2. Open the README preview, or the pushed branch on GitHub, in the light theme and the dark theme: the banner and D-02-17 keep their own backgrounds and stay legible at full width (about 830 pixels or more); on a narrow window the banner scales down and the Markdown title and vision sentence carry its text.
3. Hover over each objective label: its full name appears.

## 5. Reader test (SC-001, SC-002)

Give the rendered README to a person who hasn't seen the repository, for 60 seconds. Expected: they state the purpose, that Copilot Studio is out of scope, and at least three objectives, and reach `docs/README.md` in one click.

## 6. Pull request

The pull request description includes the constitution compliance check, the amendment to version 1.3.0 with its rationale, migration impact, and Sync Impact Report, and the logo exception DR-140 (FR-018). A repository maintainer approves the amendment before merge.
