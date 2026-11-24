# Quickstart: Validate Roadmap and Maturity

**Plan**: [plan.md](./plan.md) | **Contracts**: [roadmap-page.md](./contracts/roadmap-page.md), [roadmap-artifacts.md](./contracts/roadmap-artifacts.md) | **Data model**: [data-model.md](./data-model.md) | **Research**: [research.md](./research.md)

## Prerequisites

- PowerShell 7+ at the repository root on branch `009-roadmap-maturity`.
- Official icon sets extracted to the ignored `docs/assets/icons/` (only needed to regenerate diagrams).

## 1. Automated validation

```powershell
pwsh -File tools/validate-docs.ps1
```

**Expected**: `PASSED` with 0 failures and 0 warnings.
- No uncited or unknown source ids; every new id from S-484 is cited by at least one page.
- Every diagram id D-10-01 to D-10-18 is in the diagram index; `maturity-controls.drawio.svg` and its index row are gone.
- Every page has a "Deferred:" entry matching `(deepen in ...)`.
- Any page over 900 words carries a `length-justification`.

## 2. Structural checks

| Check | Expected |
|---|---|
| Section 10 pages | `index.md` plus the eight pages listed in [plan.md](./plan.md), each with the front matter of [roadmap-page.md](./contracts/roadmap-page.md) |
| Diagrams | Each page has a Mermaid diagram and a `.drawio.svg` with a `**Steps**:` list; 18 diagrams; no broken image links |
| Stage criteria | Five stage tables; every stage has a mandatory controls row (control criteria of its own gate, including the section 05 baseline controls for that stage and the risk tiers in use), a cross-cutting row, and one evidence clause per dimension, including the new measurement clause; every clause has a level, a class, and a producing page; the five stage names and their order are unchanged |
| Testable definitions | "Several business units" (at least three, or all in scope), "two stable release cycles" (two consecutive monthly releases with REL-L and REL-O on track, no unplanned rollback, no critical incident), and "operational acceptance" (handover signed by operations and support, co-signed by the business owner) are defined once; the two Production release criteria and the pipeline-dependent mandatory controls are not applicable without Medium- or High-tier items |
| Clause labels | The labels quoted in sections 06, 07, and 08 match the section 10 clause text word for word (first-letter case aside), including the changed adoption clauses with champion coverage |
| Assessment | Placement counts from Foundation; statuses are met, not met, or not applicable with inventory proof; organization and business-unit criterion levels; routine scope is the next gate plus all mandatory controls; no maturity score |
| Gates | Gate names follow the stage they close; a gate checks the exit criteria and mandatory controls of the stage it closes plus the mandatory controls of earlier stages; seven decision options including target confirmed; conditions only on "other" criteria, due within one quarter; gate risk acceptance by the executive sponsor on the reviewer's rating; the section 09 gate hold rule linked, not restated |
| Evidence packs | One template per gate plus placement and target confirmed variants; one item for the mandatory controls of earlier stages (control KPI status or dated confirmations); no duplicate item for a control evidenced by a clause; KPI extract laid out with the section 09 fields; audit sample as Purview search criteria, date, count, and result; evidence age 90 days for readings, approvals valid until changed; group-level only; kept 3 years |
| Roadmap | Five workstreams with owners; three horizons; target stage; duration ranges labeled planning estimates; critical-path dependencies with the requiring page; roadmap communication with the quarterly all-employee summary |
| Capabilities | Copilot Chat from Foundation with agent access off; skills-only plugins for pilot groups from the Controlled pilot, personal skills with Copilot Chat and Cowork access; agents, prebuilt connectors, custom integrations, pay-as-you-go agents, and Cowork for named pilot groups from the Controlled pilot and waves from Production; unattended work only at Agentic enterprise; autonomy rule applies to agents and Cowork only |
| Microsoft controls | Entra, Purview, Agent 365, and admin center settings per stage mapped to the stage criteria mandatory controls and clauses, with other settings labeled "recommended, not a gate criterion", with status, license link, and verification date; configuration linked to sections 04 to 06 and 08, not restated |
| Federation | Business units live at the organization's Production gate take Scale; later units start at Controlled pilot or take a fast track; failed fast track leads to conditions or a scoped revert; regions hold no stage; financial services integration example |
| Sustain and revert | Re-check triggers split into risk (10 business days) and planned (monthly prepare, quarterly decide); major Microsoft change and policy change defined; hold by default, scoped revert first, organization revert only for an organization-wide control failure beyond its section 05 containment target; path back without a full gate; units capped during an organization revert |
| North Star defaults | Each labeled "North Star default, adjustable" on exactly one home page, as listed in the page contract |
| Cross-section edits | Section 06 states the monthly release cadence; section 09 has the ADO-L champion coverage threshold row (band 0); producing pages link to `stage-criteria.md`; the contributing guide and appendix registers are updated |
| Status labels | Frontier and preview items carry status and date; gaps say "not documented by Microsoft (verified 2026-11-24)" |
| Placeholders | No tenant identifiers, real dates, or personal data |
| Copilot Studio | Mentioned only as a scope statement |

## 3. Reader tests

Run each test with a reader who has not seen the drafts. Record pass or fail in the PR description.

| Test | Scenario | Pass when |
|---|---|---|
| SC-001 | Copilot Chat on for all employees, 300 Microsoft 365 Copilot licenses in two business units, Cowork not enabled, audit on, no oversharing assessment | In under 30 minutes, using [maturity-assessment.md](../../docs/10-roadmap-maturity/maturity-assessment.md) and [stage-criteria.md](../../docs/10-roadmap-maturity/stage-criteria.md), the reader places the organization in Foundation (counting from Foundation; the Foundation mandatory control "oversharing assessment" and the clause "baseline controls in place" are unmet), lists the unmet Foundation criteria per dimension with owners and producing pages, and brings the live licenses under Foundation controls or records exceptions with an expiry |
| SC-002 | The gate from Controlled pilot to Production with one control KPI without data | In under 30 minutes, using [evidence-packs.md](../../docs/10-roadmap-maturity/evidence-packs.md), the reader assembles the pack (every item with producer, producing page, and acceptance rule); in under 5 minutes, using [gate-reviews.md](../../docs/10-roadmap-maturity/gate-reviews.md), states that the gate holds under the section 09 gate hold rule, with release only through a time-limited section 04 exception |
| SC-003 | An organization entering the Controlled pilot | In under 45 minutes, using [roadmap-planning.md](../../docs/10-roadmap-maturity/roadmap-planning.md), the reader drafts the committed, planned, and indicative horizons with workstreams, items, dependencies, owners, and the gate criterion each item serves |
| SC-004 | Cowork for a business unit, a write-capable connector, an unattended scheduled agent | In under 10 minutes, using [capabilities-and-controls.md](../../docs/10-roadmap-maturity/capabilities-and-controls.md), the reader names the earliest stage (Controlled pilot for named groups, Controlled pilot for named groups, Agentic enterprise), the prerequisite controls with home pages, the license, and the status |
| SC-005 | A new business unit joins while the organization is at Scale | In under 15 minutes, using [federation.md](../../docs/10-roadmap-maturity/federation.md), the reader names the entry requirements, the starting stage (Controlled pilot, or the organization's stage on a fast track), and the evidence for its own gates |
| SC-006 | A critical agent incident at Scale | In under 10 minutes, using [sustain-and-revert.md](../../docs/10-roadmap-maturity/sustain-and-revert.md), the reader decides hold and scoped revert of the agent (organization revert only if a mandatory control fails organization-wide beyond its containment target), names the Agent 365 block, the targeted re-check scope, and the path back |
| SC-007 | Single home | Every stage criterion is in section 10; every clause links its producing page; no page in sections 03 to 09 adds or changes a criterion, except through the section 05 control baseline under the section 10 criteria change control; every quoted clause label matches |
| SC-008 | Source check | Every product and licensing claim in section 10 cites a register source with a verification date; every preview, Frontier, or changing claim is labeled |
| SC-009 | Conventions check | Automated validation passes and the structural checks above hold for all 9 pages |
| SC-010 | Five questions: "Which stage are we in?", "What goes into the evidence pack for the next gate?", "When can we turn on write-capable connectors?", "How does a new business unit join?", "What happens after a critical agent incident?" | Right page found from the section overview within 5 minutes (assessment, evidence packs, capabilities and controls, federation, sustain and revert) |
| SC-011 | Deferred entries | The six entries in sections 07, 08, 09, and 10 that pointed to section 10 are resolved or re-pointed; the contributing follow-up table matches; no deferred entry points to section 10 without a matching page |

## 4. Diagram review

- Open each `.drawio.svg` in GitHub preview: white canvas, titled boundary boxes, official icons with product names, numbered steps matching the Steps list.
- Neutral shapes are used only for the icon gaps listed in research R11, each listed in the Legend.
- Grayscale legibility: step numbers and labels remain readable.
- Stage diagrams keep the five stage names and their order; gate diamonds are named by the stage they close.
