# Research: Licensing and Cost Management

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md) | **Date**: 2026-11-15

Product facts below were checked on Microsoft Learn on 2026-11-15 to shape the design. Every fact used in the documentation is re-verified at authoring time and cited in the source register (FR-023).

## R1. Page set inside section 03

- **Decision**: Rewrite `docs/03-licensing-and-cost/index.md` as the section overview and add seven pages in the same folder:
  1. `entitlements-and-license-planning.md` – entitlements, prerequisites, persona-to-entitlement method with five worked personas, subscription planning per wave (FR-004–FR-006).
  2. `purchasing-and-bundles.md` – purchasing channel overview, bundles (for example Microsoft 365 E7), Microsoft Agent 365 licensing (FR-006 channels, FR-008). Split from page 1 during analysis because the validator counts table text and page 1 would exceed 900 words.
  3. `license-lifecycle.md` – group-based assignment, inactivity signals, 30/60-day review and reclamation, reassignment, approvals (FR-007).
  4. `credit-budgeting-and-forecasting.md` – services billed in Copilot Credits, funding approaches, forecasting worksheet, translating budgets to limits, Copilot Chat pay-as-you-go (FR-009–FR-011).
  5. `spending-policy-patterns.md` – pilot and broad-audience patterns, overlaps, alerts, auto-apply, credit requests, administrative roles, full cost responsibility allocation (FR-012–FR-014).
  6. `usage-tracking-and-showback.md` – data sources, attribution, showback and chargeback, monthly cost review (FR-015–FR-017).
  7. `optimization-and-unit-economics.md` – optimization levers, unit economics, total cost of extensions, quarterly review, gate evidence production (FR-018–FR-020).
- **Rationale**: One page per user story keeps each page within about one to two pages (400–900 words) and gives every topic one home. File names describe the question a reader brings, which supports SC-009.
- **Alternatives considered**: Three larger pages (exceed the length target); one page per functional requirement (too fragmented); a subfolder per topic (deeper paths for no benefit).

## R2. Services in scope and billing methods (verified 2026-11-15)

- **Decision**: Describe two billing paths:
  - **Copilot Credits in Microsoft 365 admin center cost management** (Copilot > Cost management): Cowork (Copilot license required), advanced work in SharePoint and OneDrive (Copilot license required), Work IQ API, Copilot Managed Runtime, Teams Phone Agent, Code (Frontier). Funding by Copilot Credit Pre-purchase Plan (P3), pay-as-you-go through a connected Azure subscription, or existing prepaid capacity packs; prepaid credits are consumed before pay-as-you-go.
  - **Microsoft Copilot pay-as-you-go service** (Billing > Pay-as-you-go): Copilot Chat agents, SharePoint agents, and Copilot Retrieval API (preview) through billing policies linked to an Azure subscription, with budgets and percentage notifications.
- **Rationale**: Matches the clarified scope (Cowork in depth, other credit services at overview, Copilot Chat pay-as-you-go as a separate method). The service list changes, so the page states it as of the verification date and points to the official list.
- **Sources**: Usage-based billing overview (S-062), pay-as-you-go overview (new), manage spending policies (S-063).

## R3. License options and prerequisites (verified 2026-11-15)

- **Decision**: Use Learn's current framing: Microsoft Copilot is available with Microsoft 365 E7 or as an add-on for eligible plans (enterprise and frontline Microsoft 365 and Office 365 plans and others); Microsoft Copilot Business serves organizations with up to 300 users. Keep the North Star canonical names (Microsoft 365 Copilot, Basic and Premium) and note Learn's "Microsoft Copilot" naming, as the glossary already does.
- **Rationale**: Prerequisite lists change; the page lists license families, links to the official table, and tells readers to confirm in Product Terms and the service description.
- **Sources**: License options (S-061), compare E3/E5/E7 (new), service description (new).

## R4. Inactivity signal for license reclamation

- **Decision**: Use the Microsoft 365 Copilot usage report in the Microsoft 365 admin center (per-user last activity date; period views of 7, 28, 90, and 180 days) as the signal. The North Star defaults (review at 30 days without activity, reclaim at 60 days unless justified) are applied to the per-user last activity date, not to the report's period views. Assign through Microsoft Entra group-based licensing so reclamation is a group change.
- **Rationale**: The report's fixed windows (28 days, 90 days) don't match 30/60 exactly; the last activity date does. Group-based licensing keeps assignment auditable.
- **Alternatives considered**: Align defaults to report windows (28/90) – rejected because the clarified defaults are 30/60.
- **Sources**: Copilot usage report (new), assign licenses (new), group-based licensing (new).

## R5. Purchasing channels

- **Decision**: Give a short, channel-neutral overview of planning considerations (commitment term and renewal or true-up timing, mid-term quantity increases and decreases, who can buy Copilot Credit plans, and that terms come from the agreement). Name Enterprise Agreement, Microsoft Customer Agreement, and Cloud Solution Provider only as examples, and cite only what official Microsoft pages state; anything not found on an official page is phrased as "confirm with your agreement".
- **Rationale**: Clarified depth is overview only; channel terms vary and change.

## R6. Additional official icon sets

- **Decision**: Add the Microsoft Power Platform icon set (Microsoft Learn), which since December 2025 contains an official **Microsoft Agent 365** icon. Continue to use the Azure icons for cost concepts (Cost Management, Cost Budgets, Cost Alerts, Cost Analysis, Subscriptions, Reservations) and the Microsoft Entra icons (including Entra ID and the Licenses icon). The Copilot Studio icon in the same set MUST NOT be used (out of scope). No official icon set found for Microsoft 365 Copilot, Copilot Cowork, Microsoft Purview, or the Microsoft 365 admin center; the fallback rule (generic Microsoft 365 glyph or labeled neutral shape) still applies and is stated in each legend.
- **Rationale**: FR-002b allows additional official sets; Agent 365 is a required control-plane component and now has an official icon. Community icon collections were found but are not official and are excluded (spec edge case).
- **Storage**: Downloaded to the ignored `docs/assets/icons/powerplatform/` and never committed; recorded in the source register with retrieval date and terms (no cropping, flipping, rotating, or distortion; product name near the icon).
- **Sources**: Power Platform icons (new), Azure icons (S-005), Entra icons (S-003), Microsoft 365 icons (S-002).

## R7. Reference-architecture diagram style

- **Decision**: Product-specific diagrams in section 03 use: white canvas; light rounded boundary boxes with a title for each scope (for example "Microsoft 365 tenant", "Microsoft 365 admin center", "Azure subscription", "Finance"); official icons at a consistent size with the product name beneath; numbered circular step markers on connectors; and a `**Steps**:` numbered list below the diagram that explains each step. Built as editable `.drawio.svg` with uncompressed XML. A decision record captures the change and recommends evaluating it for other sections later.
- **Rationale**: Clarified design direction; numbered steps carry meaning without color (grayscale legibility).
- **Tooling**: Extend the session diagram helper with a "reference" layout (groups, nodes with fixed positions, numbered edges) outside the repository, consistent with the earlier decision to keep generators out of the repo; contributors edit the `.drawio.svg` in draw.io.

## R8. Validator changes

- **Decision**: Extend `tools/validate-docs.ps1` so that every Markdown page in section folders 01–11 (not only `index.md`) is checked against the section-page contract (front matter, headings, Deferred entries, related links, references, length warning, both diagram tiers). Add: when front matter has `diagram-style: reference`, each product-specific diagram block must contain a `**Steps**:` numbered list. Add canonical roles "cost owner" and "finance partner" through the glossary (no code change; the validator reads roles from the glossary).
- **Rationale**: New pages must meet the same contract (SC-007); the style rule becomes checkable without hard-coding section 03.

## R9. Where cross-section content goes

- **Decision**: Sections 04–11 are placeholders that later specs expand, so edits there are minimal and keep their structure. Section 10: a short "Cost evidence: …" clause appended to each stage's Exit criteria cell (no new column). Section 09: the existing COS-L and COS-O definitions are extended with the cost measures (no new KPI ids, so section 10 references stay valid), and the unit-economics deferred entry becomes a one-line pointer to the section 03 optimization page. Section 04: one line under the responsibility table names cost owner (accountable for budgets, spending policies, and license reclamation) and finance partner (consulted on funding and forecasts); the full cost responsibility allocation lives on the section 03 spending-policy page. Each edited page trims equivalent words to stay within 900. Traceability rows get updated products and sections only; the Requirements column keeps foundation (001) ids because no new components are introduced and the validator resolves ids against the 001 spec.
- **Rationale**: One home per topic (clarification); placeholder pages are near the word limit and will be reworked by later specs.

## R10. Forecasting worksheet

- **Decision**: A Markdown table with columns: persona, users, Cowork tasks per user per month, credits per task (from Microsoft's Copilot Credit Estimator), monthly credits, scenario multiplier (pilot, expected, high volume, retry), and a labeled illustrative example with invented numbers. Microsoft's minimum per-user limit (2,000 credits per user per month, verified 2026-11-13 in S-063) is shown as a constraint.
- **Rationale**: Clarified format; unit-based only (no prices).
