# Contract: Measurement Page

Applies to `docs/09-measurement-kpis/index.md` and every new page in that folder. It extends the section subpage contract (`specs/002-licensing-cost-management/contracts/section-subpage.md`), the reference diagram contract (`specs/002-licensing-cost-management/contracts/reference-diagram.md`), and the length rule of `specs/003-governance-operating-model/contracts/governance-page.md`.

## Front matter

```yaml
---
title: <Page title>
section: 09-measurement-kpis
status: foundation
audience: [<roles from the glossary>]
last-reviewed: YYYY-MM-DD
diagram-style: reference
length-justification: <one sentence>   # optional; only when the page exceeds 900 words
---
```

## Rules

- Same ten required headings in order as all section pages.
- Every page has one generic Mermaid diagram and one product-specific `.drawio.svg` in reference style with a `**Steps**:` list. Diagram ids `D-09-01` to `D-09-18` are unique across section 09 and follow reading order (research R13); the Legend lists only the icon sets and icon gaps that diagram shows.
- Every page links back to `./index.md` in Related sections. The overview contains a reading path table with the question each page answers and the dimension owner table.
- North Star default values carry the label "North Star default, adjustable" on exactly one home page; other pages link to it:
  - `kpi-catalog.md`: dimension ownership, source-of-record rule (with the Cowork split), COS-O cost per task, change control;
  - `targets-and-thresholds.md`: minimum set, threshold approach, status rule with tolerance band and "no data", default numbers, risk-tier variants;
  - `value-measurement.md`: measurement windows, comparison approach, sample rule with the business impact report minimum, re-baselining, survey default, value-to-cost checks;
  - `reviews-and-actions.md`: review cadence, gate hold rule and release path;
  - `measurement-data-foundation.md`: staged foundation, scorecard as evidence of record, store contents and ownership, snapshot cadence, restricted load step (section 07 aggregation threshold, raw extracts deleted within 7 days), Purview audit aggregate (monthly audit query), reports without an API, cost pipeline, pull identities and automation classification, the drop zone, data protection including Power BI template use;
  - `measurement-privacy.md`: retention (the raw extract deletion rule is linked from the data foundation page, not labeled here), transparency (including voluntary participation), identification policy; plus the two North Star rules (no exceptions): no individual evaluation or ranking, and per-user use only for the section 03 license review and section 05 investigations.
- The scorecard tool, the store technology, and the reporting tool are labeled "the organization's choice".
- KPI ids, dimension names, and glossary terms (measure, source of record, status rule, tolerance band, gate hold, value study, value signal, Microsoft-estimated signal, measured and directional, consolidated measurement data store, restricted load step, restricted landing area, drop zone) are used exactly as in the glossary; avoid "restricted area". "Microsoft Copilot Dashboard" on first mention per page, "Copilot Dashboard" afterwards; "Consumption Dashboard" is canonical; Microsoft's alternate name "AI Cost Dashboard" is mentioned once on the data sources page. "ROI" and "time saved" (for assisted hours) are avoided.
- Microsoft-estimated signals (assisted hours, assisted value, Cowork Value tab, Agent 365 Business Analytics) are always labeled as estimates with status, never as value.
- Single homes are linked, not restated: licensing, credits, budgets, showback, unit economics (03); forums, decision rights, risk tiers, exceptions, access reviews (04); privacy controls, Purview configuration, incident response (05); extension testing and catalog (06); adoption reporting privacy default, waves, support targets, communication channels (07); integration signals and service levels (08); gate criteria and evidence pack templates (10).
- Section 09 is the single home of KPI definitions, thresholds, value measurement, measurement data, measurement privacy rules beyond section 07, and reporting views. Pages that produce KPI evidence link to `kpi-catalog.md`.
- Every product claim cites `[S-nnn]`; preview, beta, Frontier, or changing items carry status and date; gaps say "not documented by Microsoft (verified <date>)"; inconsistencies between Microsoft pages are stated (research "Inconsistencies").
- No customer data, tenant identifiers, real KPI values, or personal data; examples use placeholders in angle brackets or labeled illustrative values.
- Third-party systems are named by category only.
- Copilot Studio appears only as a scope statement.

## Length

Target 400–900 words outside Diagrams and References. A page, including an edited page in another section, may exceed 900 words only with a one-sentence `length-justification`.

## Validation (automated)

All checks of `tools/validate-docs.ps1` (no validator change is required for this feature).
