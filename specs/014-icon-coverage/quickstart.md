# Quickstart: Validate icon coverage

**Spec**: [spec.md](./spec.md) | **Contracts**: [contracts/](./contracts/)

## Prerequisites

- PowerShell 7+ and Python 3.11+ with `resvg_py` and Pillow. Install from the PyPI mirror: `UV_DEFAULT_INDEX=https://packagefeedproxy.microsoft.io/pypi/simple`.
- Node.js with npm configured for the mirror: `NPM_CONFIG_REGISTRY=https://packagefeedproxy.microsoft.io/npm/`.
- Icon sets in the ignored `docs/assets/icons/` folder:
  - the existing four sets: azure, entra, m365, powerplatform;
  - `fluent/`, the `icons/` folder of `@fluentui/svg-icons`;
  - `logos/microsoft-learn/`, `logos/openai/`, with the files named in [records-and-guidance.md](./contracts/records-and-guidance.md#source-register-rows).
- The session tools and diagram specs (not committed): `gen_reference.py`, `compose_011.py`, `render_011.py`, the register map, and the specs folder.

Confirm the icon folders stay untracked:

```powershell
git check-ignore -v docs/assets/icons/fluent docs/assets/icons/logos
git status --porcelain docs/assets   # expect no output
```

## Scenario 1: All placeholders replaced (SC-001, US1)

Run the session check over every product-specific diagram:

```powershell
python <session>/tools/check_014.py --placeholders
```

Expected:
- 0 placeholders, except names on the register's exception list;
- the report lists the 289 icon nodes and 19 icon chips that replaced the 308 placeholders found on 2026-11-30.

## Scenario 2: Same icon for the same thing (SC-002, US2)

```powershell
python <session>/tools/check_014.py --consistency
```

Expected:
- 0 names with more than one icon (28 on 2026-11-30);
- 0 register rows whose variants show different icons;
- 0 glyphs used by two rows, comparing glyph identities that ignore size, style, and color variants, except family logos.

Then a manual check: pick five products that appear in several sections (for example Microsoft 365 Copilot, Copilot Cowork, Microsoft Purview, Microsoft Entra ID, and Microsoft Agent 365) and open their diagrams; each shows the same icon everywhere.

## Scenario 3: Every icon is legitimate (SC-003, US3)

- Open `docs/12-appendix/icon-register.md` and its icon sheet. Every row has:
  - a source id that exists in the source register;
  - a kind from the allowed list;
  - its own icon, except family logos.
- Pick ten new icons in diagrams and trace each to its register row and source.
- Check that each logo has a row in DR-142 (or DR-140 for the banner) with source, owner, and expiry.
- Search the diagrams for the Copilot Studio icon; expect 0 hits:

  ```powershell
  python <session>/tools/check_014.py --forbidden
  ```

## Scenario 4: Diagrams render well (FR-005, FR-007, SC-006)

```powershell
python <session>/tools/render_011.py <diagrams…>          # color, at native size (slide width 1,200–1,640 px)
python <session>/tools/render_011.py <diagrams…> --gray   # grayscale
```

D-02-02 is 1,700 px wide after its layout adjustment (implementation decision 2026-12-01); render it at native size too.

Expected for every regenerated diagram:
- at most 400 KB;
- no overlaps, readable captions, and arrows meeting their nodes, in color and grayscale;
- ids, numbered markers, and Steps lists unchanged. Check with `git diff --stat` and the session check `--structure`, which compares node ids, edges, and markers with the previous version.

## Scenario 5: Legends tell the truth (SC-004)

```powershell
Select-String -Path (Get-ChildItem docs -Recurse -Filter *.md).FullName -Pattern 'neutral shape|labeled shape|no official icon|icon gap'
```

Expected: matches only in the icon register's exceptions section, the contributing guide's placeholder rule, and `docs/12-appendix/decision-log.md` (historical decision records and DR-141's context, which are never rewritten). Every changed diagram's Legend links the icon register and names exactly the sources shown.

## Scenario 6: Validator (FR-012, SC-006)

```powershell
pwsh -NoProfile -File tools/validate-docs.ps1
```

Expected: 0 failures and 0 warnings.

Then list the changed files with `git diff --name-only main...HEAD`. Every file must be inside FR-013's allowed paths or `specs/014-icon-coverage/`, and these must be absent:
- `docs/12-appendix/glossary.md`;
- `docs/12-appendix/diagram-index.md`;
- `docs/12-appendix/traceability.md`;
- `README.md`;
- `docs/images/north-star-banner.svg`.

Then run the negative tests N1 to N6 from [validator-icon-checks.md](./contracts/validator-icon-checks.md#negative-tests). Each must fail with the listed message. Restore each with `git checkout -- <file>`, and rerun to confirm a clean result.

## Scenario 7: Illustrations (FR-008, SC-007, US4)

- The section 02 platform hero shows the Copilot logo for Microsoft 365 Copilot and Copilot Cowork.
- Trust boundaries shows the register glyphs for Microsoft Purview, Microsoft Defender XDR, and External systems.
- Both keep their backgrounds and the "Illustrative" pill, and render legibly in grayscale.
- The section 01 hero and journey show 0 product icons or names.

## Scenario 8: Records (FR-009, FR-011, FR-014)

- The constitution reads version 1.4.0, with the Principle II text, the reworded product-specific tier line, and the Sync Impact Report from the contract.
- The decision log:
  - has DR-141 and DR-142 in sequence;
  - DR-005 carries "Amended by: DR-141 (2026-11-30)";
  - DR-140 carries "Amended by: DR-142 (2026-11-30)".
- The source register ends with the new rows. The contributing guide's Icons bullet matches the contract.
- The revalidation item lists the products still shown by logo or glyph.
- The documentation home links the icon register.

## Scenario 9: Reader test (SC-005)

Run both parts (SC-005, analysis decision 2026-11-30):

1. **Recognition**: show a stakeholder ten randomly chosen updated items whose register kind is official icon set, logo exception, family logo, or third-party logo, from different sections, each as a cropped render with the caption hidden. At least 9 must be named correctly.
2. **Finding**: name ten randomly chosen items whose register kind is Microsoft 365 glyph or Fluent UI System Icons glyph, such as Microsoft Purview, a feature, or a concept type, and show their diagrams with captions visible. The stakeholder must locate at least 9 within one minute.

Record the result in the session file `reader-test-014.txt`.
