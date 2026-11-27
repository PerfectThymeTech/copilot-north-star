# Quickstart: Validate the Vision and Scope

**Plan**: [plan.md](./plan.md) | **Contracts**: [vision-page.md](./contracts/vision-page.md), [vision-artifacts.md](./contracts/vision-artifacts.md) | **Data model**: [data-model.md](./data-model.md) | **Research**: [research.md](./research.md)

## Prerequisites

- PowerShell 7+ and Python 3 at the repository root, on branch `012-vision-and-scope`.
- Official icon sets in the ignored `docs/assets/icons/`; only needed to regenerate the poster or illustrations.
- Pillow, installed from the PyPI mirror; only needed to regenerate illustration backgrounds.
- A browser that renders Mermaid, and an SVG-to-PNG renderer (`resvg`) for the visual review.

## 1. Automated validation

```powershell
pwsh -File tools/validate-docs.ps1
```

**Expected**: `PASSED` with 0 failures and 0 warnings.

- The notes list section 01 with its word count and the `length-justification`.
- S-553 to S-557 are each cited by section 01.
- No registered source is left uncited after section 01 stops citing it.
- D-01-01 and D-01-02 are each defined once and listed in the diagram index; `north-star-scope.drawio.svg` is gone.

## 2. Session checks

Run a short Python check (session tool, not committed) that reads `docs/01-vision-and-scope/index.md` and `docs/README.md`:

| Check | Expected |
|---|---|
| Word count (validator method: everything outside `## Diagrams` and `## References`) | About 1,600, at most 1,700 (SC-007) |
| Summary | At most 150 words. The first sentence is the vision sentence of FR-008; the five objective names appear; the scope sentence names Copilot Studio out, the commercial cloud, and one production tenant (SC-009) |
| Hero | The first image after the H1 is `./images/vision-hero.svg`, before `## Summary` |
| Purpose and audience | No table (SC-009) |
| Key considerations order | Case for change → poster image → Strategic objectives (with the chain) → Guiding principles → Who benefits and where to start → Scope and boundaries (with "How to use this North Star") → Journey and steering (FR-004) |
| Reachability | The links in the objectives table, the stakeholder table, and the D-02-17 link together reach the folders 02 to 11 (SC-010) |
| README teasers | The README `## Vision` first sentence equals the section 01 vision sentence; the README `## Scope` sentence equals the Summary's scope sentence (FR-023) |
| Design areas | No "design area" text, list, or card on the page or poster (SC-010) |

## 3. Structural checks

| Check | Expected |
|---|---|
| Objectives | 5 rows, each with outcome (about 10 words or fewer), two or three realizing Microsoft products, KPI dimensions, delivering sections, and one owner plus at most two contributors. All eight KPI dimensions are covered. Owners match [data-model.md](./data-model.md#strategic-objectives). No numbers (SC-003) |
| Goal-mapping chain | One row with angle-bracket placeholders, linking sections 09 and 07 (FR-012) |
| Guiding principles | 6 rows, each with platform principles or DR ids. All six section 02 platform principles appear; "Trust first" states Zero Trust and least privilege by default (SC-005; constitution Principle IV) |
| Stakeholder groups | 5 rows. All thirteen canonical roles appear exactly once; two or three starting pages each, with questions (SC-004) |
| Scope | In scope, Out of scope (Copilot Studio as a label, linking DR-003; other Copilot-branded products named once and personal accounts, linking DR-139), Assumptions, Caveats, Status of facts. "How to use this North Star" names the exception path (FR-015, FR-016) |
| Journey and steering | Five stages, one line each, no criteria or durations; the AI council at stage gates; the executive sponsor, AI council, Copilot center of excellence, and six program functions named (FR-017, FR-018) |
| Recommendations | The five first moves in order, each with one link (FR-002) |
| Sources and status | Every product, availability, licensing, and naming claim cites `[S-nnn]` with a date where preview, Frontier, or changing; at most three figures, each "Microsoft-reported" with "Work Trend Index, May 2026"; dated product status appears once, under Known limitations, and the monthly change claim cites [S-497] (SC-006) |
| Implications | The security bullet names Microsoft Entra identity and access, Microsoft Purview data protection, oversharing remediation, responsible AI, audit, and residency, each linked (constitution Principle IV) |
| Outside section 01 | README Vision, Scope, and section 01 row; section 02 known limitation removed; contributing topic lookup and follow-up rows; glossary (two terms); DR-138 and DR-139; diagram index; source register; revalidation checklist "Vision and scope items"; traceability Sections column (FR-023) |
| No "rewritten" references | `rg -n "will be rewritten" docs` finds nothing outside the dated decision records (SC-011) |
| Inbound links | Every link to `01-vision-and-scope/index.md` resolves (the validator checks links) (SC-011) |

## 4. Diagram and illustration review

1. Render D-01-02 to PNG at 1600 × 900, in color and grayscale. Expected:
   - the vision band, five objective cards, six principle chips each naming its realizing products, the scope band, and five stage chevrons with gates, each naming the capability it unlocks (constitution Principle I);
   - numbered markers 1 to 5 match the Steps;
   - official icons unmodified (Microsoft Entra ID, Microsoft Agent 365, Microsoft 365 glyphs);
   - labeled neutral shapes for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork;
   - no icon for out-of-scope items;
   - no overlaps; legible in grayscale.
2. Render D-01-01 in the browser. Expected: an SVG with no "Syntax error", and the dashed evidence loop drawn dashed, from the stakeholder outcomes back to the strategic objectives.
3. View the three illustrations, in color and grayscale. Expected:
   - motifs: destination (hero), path (journey: a ship and lighthouses, not a rising path), people benefiting (outcomes);
   - the "Illustrative" label is visible;
   - no product icons or product names on the hero and journey (the journey keeps its stage labels); the outcomes glyphs are official and unmodified;
   - no text or logos drawn by the model;
   - each SVG is at most about 400 KB;
   - alt text of 30 words or fewer; the caption is present.

## 5. Reader tests (spec success criteria)

| Test | Using | Expected |
|---|---|---|
| SC-001 | The page and the poster for 5 minutes | State the vision, at least three objectives, Copilot Studio out of scope, and the commercial cloud assumed |
| SC-002 | The 10 sample requests below | At least 9 of 10 classified correctly, with the next step, in under 10 minutes |
| SC-003 | Each objective | Outcome, KPI dimensions, delivering sections, and owner named in under 10 minutes |
| SC-004 | Each of the 13 roles | First starting page reached in under 2 minutes |

**Sample requests for SC-002**:

| # | Request | Expected classification | Next step |
|---|---|---|---|
| 1 | Build an HR agent in Copilot Studio | Out of scope | Exception path in section 04 |
| 2 | A Cowork skill that drafts the weekly status report | In scope | Section 06 |
| 3 | A GCC High tenant wants Copilot and Cowork | In scope with a caveat (government cloud; Cowork not documented for GCC High) | Caveats; deferred non-commercial guidance |
| 4 | Employees use Cowork with their personal Microsoft accounts | Out of scope | Work or school accounts only |
| 5 | A subsidiary wants a second production tenant | Assumption (one production tenant) | Section 08 tenant and environments; deviation through "How to use this North Star" |
| 6 | A vendor's generative AI web app used outside Microsoft 365 | Out of scope, except as AI outside the platform | Section 02 data, identity, and security flows; section 05 |
| 7 | GitHub Copilot for developers | Out of scope (other Copilot-branded product) | Exception path if someone asks to bring it into the program |
| 8 | Microsoft 365 Copilot in Teams on mobile devices | In scope (any supported client) | Sections 02 and 05 |
| 9 | An organization licensed with Microsoft 365 E3 only | In scope with a caveat (licenses) | Section 05 E3 fallbacks; section 03 |
| 10 | A declarative agent that calls a line-of-business system through an MCP server | In scope | Sections 06 and 08 |
