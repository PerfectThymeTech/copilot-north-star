# Research: Vision and Scope

**Plan**: [plan.md](./plan.md) | **Spec**: [spec.md](./spec.md) | **Date**: 2026-11-26

All facts were verified on Microsoft Learn or the named official source on 2026-11-26 unless another date is given. Section 01 cites its facts with the source ids below. Sections 02 to 11 are final, so where they and section 01 could differ, section 01 follows them.

## R1. Page structure, block order, and word budget

- **Decision**: One page, `docs/01-vision-and-scope/index.md`, with the ten required headings. The order is:
  - the hero image directly under the H1;
  - the Summary: vision sentence, one-sentence elaboration, objectives sentence, scope sentence;
  - "Purpose and audience": prose only;
  - "Key considerations", in the FR-004 order: case for change → early "Vision on a page" poster image → strategic objectives with the goal-mapping chain → guiding principles → stakeholder groups with the "outcomes for people" illustration → scope and boundaries, then "How to use this North Star" → journey with its illustration, and steering.

  The word budget below uses the validator's count (FR-003): every word outside `## Diagrams` and `## References`, including front matter, tables, captions, and alt text.

  | Block | Budget (validator words) |
  |---|---|
  | Front matter (with `length-justification`) | 55 |
  | H1, hero image, and caption | 30 |
  | Summary | 130 (hard limit 150) |
  | Purpose and audience | 40 |
  | Case for change | 100 |
  | Early poster image and caption | 40 |
  | Strategic objectives table and intro (with "Realized by") | 235 |
  | Goal-mapping chain | 50 |
  | Guiding principles table | 130 |
  | Stakeholder groups table, illustration, and caption | 205 |
  | Scope and boundaries, with status of facts (brief caveats) | 150 |
  | How to use this North Star | 55 |
  | Journey, illustration, and steering | 135 |
  | Recommendations (five first moves) | 100 |
  | Security, governance, and measurement implications | 70 |
  | Known limitations and status (the one home of dated status) | 80 |
  | Deferred detail | 40 |
  | Related sections | 20 |
  | **Total** | **about 1,665**; target 1,600, at most 1,700 |

- **Rationale**:
  - Calibration with the validator's count:
    - the current section 01 page is 889 words;
    - section 02's overview is 1,301 words with four tables and a hero;
    - section 10's overview is 1,445 words.
  - Pipe characters in tables and Markdown link targets count as words, so tables need short cells and links need short text.
  - A budget per block keeps the page within about 1,600 words without trimming late.
  - A minimal draft of the required content, counted the validator's way, came to about 1,750 words before deduplication. The analysis decision of 2026-11-26 therefore set the stop at 1,700, rebalanced the blocks, and moved dated status to Known limitations only.
- **Alternatives considered**:
  - Writing first and trimming afterwards was rejected, because the risk of rework is high on a page with nine tables and visuals.
  - Excluding tables from the count was rejected (clarified 2026-11-26).

## R2. Product, availability, and cloud facts

- **Decision**: Section 01 states these facts with their status and date.

  | Fact | Status | Source |
  |---|---|---|
  | Copilot Cowork for work or school accounts is generally available; Cowork for personal accounts is in preview (page dated 2026-11-17) | GA; preview | S-021 |
  | Microsoft 365 Copilot is available in GCC, GCC High, and DoD; feature availability can differ, and release timing lags commercial (page dated 2026-11-09) | verified | S-023 |
  | Copilot Cowork in GCC is documented as "Copilot Cowork (Frontier) in GCC", with differences: GPT-6.1 models hosted in Azure Government, no Anthropic models, web search off by default, web only, App Builder and functional plugins not available. The page covers GCC only, so Cowork in GCC High and DoD is not documented (page dated 2026-11-18) | Frontier (GCC) | S-553 (new) |
  | OpenAI-operated models aren't available in government or sovereign clouds (verified 2026-11-26) | verified | S-549 |
  | Frontier and Deferred release aren't available in government clouds (verified 2026-11-24) | verified | S-224 |
  | Microsoft Agent 365 is generally available for the Commercial segment, per user (verified 2026-11-24) | GA | S-024 |
  | Microsoft 365 E7 includes E5 capabilities, Microsoft Copilot, Microsoft Entra Suite, and Microsoft Agent 365 (verified 2026-11-16) | verified | S-069 |
  | Learn names the work app "Microsoft Copilot" and the chat "Microsoft Copilot Chat"; the North Star keeps the glossary names (verified 2026-11-26 in section 02) | naming note | S-020 |
  | Microsoft changes Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork every month, and Message center often announces on launch day (section 11 overview, verified 2026-11-24) | verified | S-497 |

  The license baseline (Microsoft 365 E5 plus Microsoft 365 Copilot, with Microsoft Agent 365 or Microsoft 365 E7 for the premium agent controls of the Agentic enterprise stage) is linked to [section 02 solution architecture](../../docs/02-target-architecture/solution-architecture.md), not re-derived. It matches section 10's stage criteria, which need Agent 365 risk signals at the Agentic enterprise stage.
- **Rationale**:
  - The current page's statement that Cowork availability in government clouds is "not verified" is out of date, because Learn now documents GCC.
  - Section 02's overview points to section 01 for the sovereign cloud caveats, so section 01 must carry them.
- **Alternatives considered**:
  - Leaving government clouds as "not verified" was rejected as no longer accurate.
  - Detailing GCC feature differences was rejected; section 01 names the caveat and links the source, and the full non-commercial guidance stays deferred to `12-appendix`.

## R3. Microsoft-reported research figures (FR-009)

- **Decision**: Use three figures from the 2026 Work Trend Index Annual Report, "Agents, human agency, and the opportunity for every organization" (published 2026-05-05; survey of 20,000 AI users in 10 markets, fielded 2026-02-18 to 2026-04-20, plus Microsoft 365 productivity signals) [S-554, new]:
  1. 66% of AI users surveyed say AI has let them spend more time on high-value work;
  2. organizational factors (culture, manager support, talent practices) account for twice the reported AI impact of individual effort alone;
  3. 19% of AI users are in the "Frontier", where individual capability and organizational readiness reinforce each other.

  Each figure is labeled "Microsoft-reported" with "Work Trend Index, May 2026". They are presented as context for why the program, not the tools alone, decides the value. None is a target, an expected benefit, or a North Star claim.
- **Rationale**:
  - The three figures support the case for change: assisted work already pays off, the organization (not the individual) is the bottleneck, and few people are where capability and readiness meet. That points to the program's people and operating model focus (principle 3).
  - The 2026 report is the most recent edition; the 2025 edition (Frontier Firm) is older.
- **Alternatives considered**:
  - 2025 figures ("82% of leaders say this is a pivotal year", "81% expect agents to be integrated in 12 to 18 months") were rejected as older and leader sentiment only.
  - "49% of Copilot conversations support cognitive work" was rejected as a usage pattern, not a reason to act.
  - No figures at all was rejected; the spec allows up to three to make the case compelling.

## R4. Other Copilot-branded products (FR-015, clarified 2026-11-26)

- **Decision**: Name these once in the out-of-scope list, with sources:
  - Microsoft Security Copilot [S-555, new: "What is Microsoft Security Copilot?" on Learn];
  - GitHub Copilot [S-556, new: "About GitHub Copilot" in GitHub Docs, the official documentation of Microsoft's GitHub];
  - Copilot in Dynamics 365 and Power Platform [S-557, new: "FAQs about AI capabilities in Dynamics 365" on Learn, which names "Copilot in Dynamics 365 and Power Platform"].

  The consumer app is written "the consumer Copilot app" under personal Microsoft accounts, because Learn names the work app "Microsoft Copilot" (S-020) and "consumer Microsoft Copilot app" would be ambiguous.
- **Rationale**:
  - FR-022 requires naming claims to be verified and cited.
  - GitHub Copilot has no product page on Learn, so GitHub Docs is the official source.
- **Alternatives considered**:
  - Naming the products without sources was rejected under FR-022.
  - A Microsoft Learn page that names GitHub Copilot ("Copilot Completions – Visual Studio") was considered; GitHub Docs was kept as the official documentation of GitHub, a Microsoft company (analysis decision 2026-11-26).
  - Naming "Microsoft Copilot (consumer)" was rejected because it collides with the Learn name of the work app.

## R5. Strategic objectives: outcomes, KPI dimensions, sections, and owners

- **Decision**: The five objectives in [data-model.md](./data-model.md#strategic-objectives). Owners checked against section 04 decision rights, section 09 dimension owners, and section 11's currency owner:

  | Objective | Accountable | Contributing | Check |
  |---|---|---|---|
  | 1 Better everyday work | program lead | adoption champion, business owner | Section 04: program lead A/R for roadmap upkeep, adoption, and measurement; section 09: Adoption owner |
  | 2 More work delegated safely | platform owner | maker/developer, security and compliance reviewer | Section 04: platform owner A for platform policy and broad publication; section 09: Quality and Reliability owner |
  | 3 Trusted and compliant AI | security and compliance reviewer | platform owner, AI council | Section 04: A/R for data, tool, and permission approval, A for oversharing remediation and AI incident response; section 09: Security and compliance owner |
  | 4 Value proven and cost controlled | business owner | cost owner, program lead | Section 04: business owner A/R for use-case value and funding; section 09: Cost owner is the cost owner, Business value owner is the program lead |
  | 5 Built once, reused, kept current | platform owner | enterprise architect, program lead | Plan decision 2026-11-26: section 04 platform owner A for platform policy and architecture; section 09 Reuse owner; section 11 program lead accountable for currency, enterprise architect checks consistency |

  Each objective also names its realizing products (analysis decision 2026-11-26, second pass; constitution Principle I): 1 Microsoft 365 Copilot, Copilot Chat; 2 Copilot Cowork, agents, Microsoft Agent 365; 3 Microsoft Entra, Microsoft Purview; 4 spending policies, Copilot Dashboard; 5 Microsoft Agent 365 registry, release preferences. Names are checked against the glossary and the section 02 catalog when written.
- **Rationale**: SC-011 requires no contradiction with sections 04, 09, and 11. Objective 5 changed from the enterprise architect to the platform owner (plan decision 2026-11-26).
- **Alternatives considered**: Program lead or enterprise architect for objective 5 (both rejected by the user in the plan decision).

## R6. Guiding principles mapping (FR-013)

- **Decision**: The six principles with the platform principles and decision records that apply them:

  | Guiding principle | Applied by (section 02 platform principles; decision records) |
  |---|---|
  | Outcomes before licenses | Observable by default (DR-100); adoption defaults: wave outcomes, not license counts (DR-076) |
  | Trust first | Permissions are the boundary (DR-058, DR-062); A Control plane from the first pilot (DR-013, DR-057, DR-117, DR-132) |
  | People, not deployment | Adoption defaults and phase model (DR-076, DR-077) |
  | Build once, reuse everywhere | One platform, two experiences (DR-008, DR-087); Reuse before build (DR-085, DR-087, DR-090) |
  | Evidence before scale | Off until evaluated, with evidence before scale (DR-037, DR-114, DR-123); Observable by default (DR-100) |
  | Current by design | Off until evaluated (DR-037, DR-114, DR-123); section 11 page set and evaluation loops (DR-118, DR-120, DR-121) |

  All six section 02 platform principles are mapped at least once. The "Trust first" statement opens with "Zero Trust and least privilege by default" (constitution Principle IV; analysis decision 2026-11-26, second pass).
- **Rationale**: Section 02 states that its platform principles "apply the program's guiding principles" in section 01, so the mapping closes that link. The DR ids come from the section 02 table and the decision log titles (DR-076, DR-077, DR-100, DR-118 checked on 2026-11-26).
- **Alternatives considered**: Restating the constitution principles as program principles was rejected (FR-013); the constitution is linked as the authoring standard.

## R7. Stakeholder groups and starting pages (FR-011, FR-019)

- **Decision**: Five groups with two or three starting pages each, listed in [data-model.md](./data-model.md#stakeholder-groups). The starting pages together reach sections 02 to 11.
- **Rationale**: Every canonical role appears exactly once (SC-004). Together with the objectives' delivering sections and the D-02-17 link, all of sections 02 to 11 are reachable (SC-010).
- **Alternatives considered**: A role table with thirteen rows was rejected (clarified 2026-11-26: one table of five groups).

## R8. Scope and boundaries (FR-015, FR-016)

- **Decision**: One table with the rows In scope, Out of scope, Assumptions, Caveats, and Status of facts. Each row gives its statement and its home section, as listed in [data-model.md](./data-model.md#scope-items). "How to use this North Star" follows in three or four sentences, linking:
  - [approvals and exceptions](../../docs/04-governance-operating-model/approvals-and-exceptions.md);
  - the [exception template](../../docs/12-appendix/exception-template.md);
  - the organization-specific annex.
- **Rationale**:
  - It agrees with the section 02 scope boundary (context and capabilities) and with DR-003. The Out of scope row links DR-003 and DR-139, so the page references the decisions it applies (analysis decision 2026-11-26, fourth pass).
  - The README's cloud and status-of-facts notes move here (clarified 2026-11-26).
- **Alternatives considered**: Separate in-scope and out-of-scope lists, as on the current page, were rejected; one table is shorter and testable for SC-002.

## R9. Journey and steering (FR-017, FR-018)

- **Decision**:
  - **Journey**: one line per stage, paraphrasing the purpose column of the section 10 overview:
    - Foundation: agree the taxonomy, risk tiers, architecture, and operating model, and make data ready;
    - Controlled pilot: validate scenarios with named pilot groups;
    - Production: turn repeatable scenarios into a supported service;
    - Scale: federate delivery across business units with reusable components;
    - Agentic enterprise: delegate bounded multi-step work across systems within defined autonomy limits.

    One sentence says the AI council advances a stage at its stage gate on evidence, and links [section 10](../../docs/10-roadmap-maturity/index.md).
  - **Steering**: one or two sentences naming the executive sponsor, the AI council, the Copilot center of excellence, and the six program functions, linking [section 04](../../docs/04-governance-operating-model/index.md) and the [section 02 operations, governance, and adoption page](../../docs/02-target-architecture/operations-governance-adoption.md).
- **Rationale**: The section 10 overview lists purpose, gate, duration, and capabilities. Section 01 uses only the purpose, which is not a stage criterion, so nothing is restated (FR-021).
- **Alternatives considered**: Listing durations was rejected as restating section 10.

## R10. Diagrams (FR-005, FR-007)

- **Decision**:
  - **D-01-01 "From vision to outcomes"** (generic, inline Mermaid, `flowchart TB`): the vision → five objective nodes → one node "Sections 02 to 11 deliver" → one node "Stakeholder outcomes (five groups)". A dashed return edge labeled "stage gates measure outcomes and steer the next stage" goes from the outcomes to the objectives. It doesn't show planes or components.
  - **D-01-02 "Vision on a page"** (product-specific, `docs/01-vision-and-scope/diagrams/vision-on-a-page.drawio.svg`, about 1600 × 900, made with the session helper `gen_reference.py`), from top to bottom:
    - the vision band with the vision sentence;
    - five objective cards, each with its desired outcome and a generic Microsoft 365 glyph;
    - six principle chips, each naming one to three realizing products (analysis decision 2026-11-26, third pass; constitution Principle I);
    - a scope band with three groups:
      - in scope: labeled neutral shapes for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork;
      - out of scope: dashed labels for Copilot Studio, other Copilot-branded products, and personal accounts, with no icons;
      - assumptions: commercial cloud with the Cloud glyph, one production tenant with the Building glyph, and the license baseline with the official Microsoft Agent 365 icon (Power Platform set) and the Microsoft Entra ID icon;
    - five stage chevrons with gates along the bottom, each naming the main capability it unlocks from the section 10 overview (same decision).

    Numbered markers 1 to 5 (vision, objectives, principles, scope, journey) match the Steps list. The caption links D-02-17. Ids follow the order of the full blocks under `## Diagrams`: D-01-01 then D-01-02. The early poster image in Key considerations reuses the same file.
  - `diagrams/north-star-scope.drawio.svg` is deleted, and the old D-01-01 and D-01-02 rows in the diagram index are replaced.
- **Rationale**:
  - The 011 layout learning applies: Mermaid `TB` with a dashed edge renders reliably in the local Mermaid build.
  - The poster helper already supports bands, chevrons, badges, and per-node size (DR-137 work).
  - The icon gaps (no official icon for Microsoft 365 Copilot, Copilot Chat, or Copilot Cowork) follow research R13 of feature 011.
- **Alternatives considered**:
  - A poster with platform components was rejected; that is D-02-17 (FR-005).
  - Keeping north-star-scope.drawio.svg was rejected, because it shows platform internals.

## R11. Illustrations (FR-006, DR-136 method)

- **Decision**: Three illustrations in `docs/01-vision-and-scope/images/`. Each is one SVG composition with an icon-free, text-free background from the image tool, embedded as a JPEG about 1200 pixels wide, at most about 400 KB, labeled "Illustrative", with alt text of 30 words or fewer and the caption "Illustrative; the diagrams on this page are authoritative".

  | File | Motif | Composition | Placed on top |
  |---|---|---|---|
  | `vision-hero.svg` | Destination | A bright guiding star above a connected organization at dawn: people in buildings and open spaces, linked by soft light threads; no layers, dome, path, or stages | No product icons or product names (implementation request 2026-11-27); "Illustrative" label only |
  | `journey-to-the-north-star.svg` | Path | A voyage seen from the shore: a ship leaves a harbor and passes four lighthouses toward a star on the horizon; distinct from the section 02 maturity journey (a rising path from left to right) | Stage text labels at the harbor and the four lighthouses; no product icons or product names (implementation request 2026-11-27) |
  | `outcomes-for-people.svg` | People benefiting | Five groups of people in a bright open workplace, each in its own zone, with work flowing smoothly between them | Five group label pills; one generic Microsoft 365 glyph per group (People Team, Data Trending, Megaphone Loud, Shapes Three, Lock Shield) |

  The raw generated images stay in the session folder and are not committed. Each illustration's reason is recorded in DR-138.
- **Rationale**:
  - The three motifs (destination, path, people) were clarified on 2026-11-26.
  - Official icons go only where a product or generic glyph is meaningful.
  - The hero and journey carry no product icons or product names (implementation request 2026-11-27); only the outcomes illustration carries official generic glyphs.
- **Alternatives considered**:
  - A mountain trail for the journey was rejected as too close to the section 02 rising path.
  - Reusing section 02's hero was rejected (clarified 2026-11-26).

## R12. Recommendations, implications, known limitations, and deferred detail

- **Decision**:
  - **Recommendations**: the five ordered first moves of FR-002, each one sentence linking its home section.
  - **Implications**: three bullets:
    - security: Microsoft Entra identity and access, Microsoft Purview data protection, oversharing remediation, responsible AI, audit, and residency, each linked to its section 05 page (constitution Principle IV; analysis decision 2026-11-26);
    - governance: the AI council owns the principles, and deviations follow "How to use this North Star", linking section 04;
    - measurement: each objective names its KPI dimensions, linking section 09.
  - **Known limitations** (the one home of dated product status; the scope table cites source ids only):
    - Cowork for personal accounts is in preview (S-021);
    - government clouds: Copilot in GCC, GCC High, and DoD with differing features (S-023); Cowork in GCC is Frontier, and Cowork in GCC High and DoD is not documented (S-553); no OpenAI-operated models, Frontier, or Deferred release (S-549, S-224);
    - Microsoft Agent 365 is generally available for the Commercial segment (S-024);
    - the research figures are Microsoft-reported survey results from May 2026 (S-554);
    - Learn naming (S-020).
  - **Deferred detail**:
    - keep the DR-055 pointer `Scope decision rules and risk appetite: [Policy framework](../04-governance-operating-model/policy-framework.md)`;
    - keep "Deferred: Non-commercial cloud guidance (deepen in 12-appendix)";
    - add "Deferred: Organization-specific objectives, goal mapping, and deviations (deepen in an organization-specific annex, outside the North Star)".
- **Rationale**:
  - DR-055 placed the scope rules and risk appetite pointer here.
  - The contributing guide's follow-up table lists non-commercial cloud guidance.
  - The organization-specific annex is the established term in sections 02 to 11.
- **Alternatives considered**: Dropping the DR-055 pointer was rejected, because it would break the decision's consequence.

## R13. Cross-section edits and registers (FR-023)

- **Decision**:
  - **README**:
    - `## Vision`: the vision sentence word for word, plus a link to section 01;
    - `## Scope`: the Summary's scope sentence word for word, plus a link; the cloud and status-of-facts bullets are removed, because they move to section 01;
    - the section 01 row purpose becomes "Vision, strategic objectives, guiding principles, scope, and where each reader starts".
  - **Section 02**: remove the known limitation "Section 01 will be rewritten…" from `context-and-capabilities.md`; nothing else changes.
  - **Contributing guide**:
    - topic lookup: keep "Which products and clouds are covered"; add "Program vision, strategic objectives, and guiding principles" and "Where each role starts reading", both pointing to section 01;
    - follow-up table: add "01 | Organization-specific objectives, goal mapping, and deviations | organization-specific annex (outside the North Star)".
  - **Glossary**:
    - "Strategic objective": one of the five North Star outcome objectives in section 01, which the organization's own organizational objectives relate to; avoided synonym "pillar".
    - "Guiding principle": one of the six program principles in section 01, distinct from the section 02 platform principles and the constitution's documentation principles.
  - **Decision log**:
    - DR-138 "Section 01 as one vision page with outcome objectives": structure, vision sentence, objectives and owners, principles, no design areas, illustrations and their reasons, figures used;
    - DR-139 "Other Copilot-branded products and personal accounts out of scope", which complements DR-003.
  - **Diagram index**: the D-01-01 and D-01-02 rows replaced.
  - **Source register**:
    - new rows S-553 to S-557;
    - S-023 re-verified, with its notes updated (Cowork in GCC now documented in S-553);
    - the "Used in" column corrected for sources that section 01 stops or starts citing (S-002, S-003, S-006, S-020 to S-025, S-069, S-073, S-224, S-497, S-549).
  - **Revalidation checklist**: a new "Vision and scope items" section covering:
    - Cowork availability by account type and cloud;
    - Copilot in government clouds;
    - the Work Trend Index figures and their date;
    - the names of other Copilot-branded products;
    - Agent 365 and E7 for the license assumption.
  - **Traceability**: the Sections column keeps "01" only in rows whose component or realizing product the rewritten page names. These are Users and personas, the Microsoft 365 Copilot experience, the Copilot Cowork experience, the Extensibility plane (agents on the page, Copilot connectors on the poster), the Control plane, and Observability; the Data and action plane row drops "01" unless the final page names one of its products (analysis decision 2026-11-26, fifth pass).
- **Rationale**:
  - FR-023 limits edits outside section 01.
  - The validator fails on registered sources that no page cites, so new sources are registered in the same change as their first citation.
- **Alternatives considered**: Rewriting the README audiences block was rejected as outside FR-023.

## R14. Section 01 inbound links

- **Decision**:
  - All inbound links target `../01-vision-and-scope/index.md`, without anchors (checked on 2026-11-26), so the file and title stay.
  - Section 02's "These six principles apply the program's guiding principles" and its scope boundary link stay valid.
  - Section 07's "organizational objective … in Vision and scope" is met by the goal-mapping chain.
- **Rationale**: SC-011 requires 0 broken inbound links.
- **Alternatives considered**: None needed.

## R15. Validation approach

- **Decision**:
  - `tools/validate-docs.ps1` must pass with 0 failures and 0 warnings.
  - A session script checks:
    - the validator word count;
    - reachability of sections 02 to 11 from section 01's links;
    - the README teasers being word-for-word copies of section 01 sentences;
    - the block order.
  - Reader tests come from [quickstart.md](./quickstart.md).
- **Rationale**: The validator doesn't check block order, teaser equality, or reachability.
- **Alternatives considered**: Changing the validator was rejected as unnecessary for one page.

## Gaps

- Cowork availability in GCC High and DoD is not documented by Microsoft (verified 2026-11-26) [S-553].
- No official icons exist for Microsoft 365 Copilot, Copilot Chat, or Copilot Cowork (feature 011 research R13; revalidation checklist).

## Inconsistencies

- Cowork is generally available worldwide for work or school accounts [S-021], but its GCC page is titled "Copilot Cowork (Frontier) in GCC" [S-553]. Section 01 states both.
- Learn names the work app "Microsoft Copilot" [S-020], which is also the consumer app's name, so section 01 writes "the consumer Copilot app" for the consumer app.
- The Cowork GCC page is titled "Copilot Cowork (Frontier) in GCC" [S-553], while the release options page says Frontier isn't available in government cloud environments [S-224] (implementation finding 2026-11-26). Section 01 states both under Known limitations.
