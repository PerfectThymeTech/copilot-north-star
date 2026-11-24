# Quickstart: Validate Measurement and KPIs

**Plan**: [plan.md](./plan.md) | **Contracts**: [measurement-page.md](./contracts/measurement-page.md), [measurement-artifacts.md](./contracts/measurement-artifacts.md) | **Data model**: [data-model.md](./data-model.md) | **Research**: [research.md](./research.md)

## Prerequisites

- PowerShell 7+ at the repository root on branch `008-measurement-kpis`.
- Official icon sets extracted to the ignored `docs/assets/icons/` (only needed to regenerate diagrams).

## 1. Automated validation

```powershell
pwsh -File tools/validate-docs.ps1
```

**Expected**: `PASSED` with 0 failures.
- No uncited or unknown source ids; only cited ids from S-402 to S-467 are registered.
- Every diagram id D-09-01 to D-09-18 is in the diagram index.
- Every page has a "Deferred:" entry matching `(deepen in ...)`.
- Any page over 900 words carries a `length-justification` (WARN without it).

## 2. Structural checks

| Check | Expected |
|---|---|
| Section 09 pages | `index.md` plus the eight pages listed in [plan.md](./plan.md), each with the front matter of [measurement-page.md](./contracts/measurement-page.md) |
| Diagrams | Each page has a Mermaid diagram and a `.drawio.svg` with a `**Steps**:` list; 18 diagrams; `measurement-sources.drawio.svg` deleted; no broken image links |
| KPI catalog | All 16 ids present with every measure from research R3; every measure has a calculation, source of record with status, owner, cadence, and coverage gap; COS-O shows credits per Cowork task (labeled as threads; cost management ÷ Cowork report tasks), credits per Cowork session by group from Production (the one named source-of-record exception), and credits per successful task |
| Source of record | The rule names the admin center for tenant totals and license use, cost management for cost, the Copilot Dashboard for groups, and for Cowork the Cowork report (totals) and the Consumption Dashboard (groups) |
| North Star defaults | Each labeled "North Star default, adjustable" on exactly one home page, as listed in the page contract |
| Thresholds | Every measure has a default number (control and hygiene) or a baseline-relative rule; risk-tier variants only on SEC, REL, GOV; the section 04 policy framework no longer shows "*x*%" |
| Estimated signals | Assisted hours, assisted value, the Cowork Value tab, and Agent 365 Business Analytics are labeled estimates with status and never counted as value |
| Data foundation | Scorecard as evidence of record before Production; snapshots monthly (under 13 months of history) and weekly (30 days or less); audit queried monthly, not through the Management Activity API; the restricted load step covers audit, Viva Insights queries including the custom consumption query, the monthly Cowork CSV (by group only with privacy approval of identifiable reports), and the Consumption Dashboard export as a fallback, all entering through the write-only drop zone; aggregates at the section 07 minimum (source threshold or 10), merges agents with fewer than 10 users, and deletes raw extracts within 7 days; the Copilot usage report user table and the Copilot Dashboard export never loaded; reports without an API covered by automated paths or tenant-level readings; Cost Management API beta with the admin center export fallback |
| Identity and protection | A managed identity per automated pull with least-privilege permissions; a separate load-step identity; the all-services audit permission recorded as a section 04 exception; landing area with the highest confidential label, store and views Confidential, access logged and reviewed quarterly; Viva Insights Power BI templates only in a restricted analyst workspace; measurement automations High tier with a Medium service level; the load-step identity looks up Entra group attributes with `User.Read.All` and keeps no mapping table; labels where supported, otherwise a tag with the same controls; derived Cowork active and retained users labeled and reconciled monthly |
| Privacy | Links the section 07 default; voluntary participation with notice in surveys and time studies; no individual evaluation; per-user use limited to the section 03 license review and section 05 investigations; retention, notice, quarterly summary, works council; identification policy not created |
| Organization's choice | Scorecard tool, store technology, and reporting tool labeled the organization's choice |
| Single homes | Section 09 links to 03, 04, 05, 06, 07, 08, and 10 instead of restating them; producing pages link KPI definitions to `kpi-catalog.md` |
| Status labels | Beta, preview, and Frontier items (Cost Management API, Agents report, Copilot Dashboard export, Consumption Dashboard export, Cowork Value tab, Business Analytics, headlines and latest usage templates, risky AI usage indicators) carry status and date; gaps say "not documented by Microsoft (verified 2026-11-23)" |
| Placeholders | No tenant identifiers, real KPI values, or personal data |
| Copilot Studio | Mentioned only as a scope statement |

## 3. Reader tests

Run each test with a reader who has not seen the drafts. Record pass or fail in the PR description.

| Test | Scenario | Pass when |
|---|---|---|
| SC-001 | A controlled pilot in two business units | In under 30 minutes, using [kpi-catalog.md](../../docs/09-measurement-kpis/kpi-catalog.md) and [targets-and-thresholds.md](../../docs/09-measurement-kpis/targets-and-thresholds.md), the reader selects at least one leading and one outcome measure per dimension in use, plus the section 10 pilot KPIs, each with calculation, source, owner, and cadence |
| SC-002 | One section 07 scenario and one section 08 workflow | In under 45 minutes, using [value-measurement.md](../../docs/09-measurement-kpis/value-measurement.md), the reader defines baseline (metric, unit, source, sample, date), comparison wave, windows, result label, and the value report, and labels any assisted hours as an estimate |
| SC-003 | A Medium-tier integration at 99.2% availability in Production | In under 10 minutes, the reader names the status (watch), the owner (platform owner), the forum (operations review), and the action page (section 08 integration operations), and states the status after a second watch reading (act, which holds the gate as a control KPI) |
| SC-004 | The SC-001 pilot set | In under 30 minutes, using [data-sources.md](../../docs/09-measurement-kpis/data-sources.md), the reader names for each measure the source, least-privilege role, latency, and export option, including that Cowork group data comes from the Consumption Dashboard |
| SC-005 | A value study in a team of 12 | In under 15 minutes, using [measurement-privacy.md](../../docs/09-measurement-kpis/measurement-privacy.md), the reader states group-level reporting (12 is directional under the sample rule and above the default minimum group size of 10), the notice and voluntary participation, access, retention (90 days for raw responses), and whether works council consultation applies |
| SC-006 | Six audiences | Using [reporting-views.md](../../docs/09-measurement-kpis/reporting-views.md), the reader names each view's KPIs, sources, cadence, and access level |
| SC-007 | Catalog completeness | Every KPI id referenced in sections 03 to 08 and 10 has a complete catalog entry, and every measure has a threshold or a rule for setting one |
| SC-008 | Source check | Every product and licensing claim in section 09 cites a register source with a verification date; every preview, beta, Frontier, or changing claim is labeled |
| SC-009 | Conventions check | Automated validation passes and the structural checks above hold for all 9 pages |
| SC-010 | Five questions: "How is ADO-O calculated?", "How do we prove Cowork saves time?", "What threshold holds the pilot gate?", "Which role can see per-user Copilot data?", "Where do integration service levels show up?" | Right page found from the section overview within 5 minutes (catalog, value measurement, reviews and actions, data sources or privacy, reporting views) |
| SC-011 | Deferred entries | The 18 entries in sections 03, 07, 08, 09, and 10 that pointed to section 09 are resolved or replaced; the contributing follow-up table matches; no deferred entry points to section 09 without a matching page |

## 4. Diagram review

- Open each `.drawio.svg` in GitHub preview: white canvas, titled boundary boxes, official icons with product names, numbered steps matching the Steps list.
- Neutral shapes are used only for the icon gaps listed in research R13 (Microsoft 365 Copilot, Copilot Cowork, admin center, Viva Insights, Viva Pulse, Purview, Power BI, Fabric, business systems, the restricted load step with its drop zone, the store), each listed in the Legend.
- Grayscale legibility: step numbers and labels remain readable.
- Data flow diagrams show the boundaries: the Microsoft 365 tenant, the organization's Azure subscription (where the organization chooses Azure), the restricted load step, and the group-level store.
