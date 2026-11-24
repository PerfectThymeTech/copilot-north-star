# Contract: Roadmap Page

Applies to `docs/10-roadmap-maturity/index.md` and every new page in that folder. It extends the section subpage contract (`specs/002-licensing-cost-management/contracts/section-subpage.md`), the reference diagram contract (`specs/002-licensing-cost-management/contracts/reference-diagram.md`), and the length rule of `specs/003-governance-operating-model/contracts/governance-page.md`.

## Front matter

```yaml
---
title: <Page title>
section: 10-roadmap-maturity
status: foundation
audience: [<roles from the glossary>]
last-reviewed: YYYY-MM-DD
diagram-style: reference
length-justification: <one sentence>   # optional; only when the page exceeds 900 words
---
```

## Rules

- Same ten required headings in order as all section pages.
- Every page has one generic Mermaid diagram and one product-specific `.drawio.svg` in reference style with a `**Steps**:` list. Diagram ids `D-10-01` to `D-10-18` are unique across section 10 and follow reading order (research R11); the Legend lists only the icon sets and icon gaps that diagram shows.
- Every page links back to `./index.md` in Related sections. The overview contains the stage summary, a reading path table with the question each page answers, and the role table.
- North Star default values carry the label "North Star default, adjustable" on exactly one home page; other pages link to it:
  - `stage-criteria.md`: testable definitions (several business units, stable release cycle, operational acceptance, agentic processes within limits), the not-applicable rule for the Production release criteria and the pipeline-dependent mandatory controls, mandatory controls as control criteria of their own gate with the "evidenced by the <dimension> clause" mapping, champion coverage per stage in the adoption clauses (numbers linked to section 09), criteria change control, criterion levels, the clause label rule;
  - `maturity-assessment.md`: assessment method, placement rule (count from Foundation), not applicable status, assessment cadence and scope;
  - `gate-reviews.md`: gate names, gate scope (what a gate checks), decision options, conditional advance, gate risk acceptance;
  - `evidence-packs.md`: pack template per gate, including the "mandatory controls of earlier stages" item and the owner-supplied evidence row, evidence age, pack privacy and retention;
  - `roadmap-planning.md`: workstream ownership, target stage, horizons, stage durations, roadmap review and change, roadmap communication;
  - `capabilities-and-controls.md`: default capability sequence, Copilot Chat and agent access, Foundation agent access enforcement with its tenant test, skills, custom integrations, prebuilt connectors, pay-as-you-go agents, autonomy per stage, the controls mapping, release audiences per stage;
  - `federation.md`: stage unit, first business-unit stages, starting stage, fast track and the failed fast-track rule, integration rollout sequence;
  - `sustain-and-revert.md`: target reached, re-check triggers and timing, major Microsoft change, policy change, revert rule, path back, business-unit stages in an organization revert.
- The five stages are labeled a North Star design once on the overview, where Microsoft's Agentic AI adoption maturity model is named as a Microsoft diagnostic with an indicative mapping labeled "North Star interpretation, indicative" (overview only, never a gate criterion); Microsoft's adoption phases are stated once (they run inside each wave, section 07) and not mapped onto stages.
- The roadmap tool, the assessment tool, and the evidence pack store are labeled "the organization's choice".
- Gate names follow the stage they close ("the Production gate" is the gate from Production to Scale); each page writes a gate in full at its first mention.
- Canonical terms used exactly as in the glossary: maturity stage, stage gate, stage criterion, evidence clause, evidence pack, gate hold, gate condition, placement decision, target confirmed, targeted re-check, scoped revert, organization revert, fast track, criterion level, Frontier subset. "Re-gate" is avoided. "Maturity score" is not used.
- Single homes are linked, not restated: licensing, prices, spending policies, showback (03); decision rights, forums, risk tiers and the autonomy criterion, exceptions, recertification (04); control baseline, oversharing remediation, incident severities and containment targets, regulated units, residency (05); extension types, catalog, release pipeline, maker personas, Agent Builder sharing (06); waves, wave calendar template, champion program and ratio, Frontier subset, channels (07); readiness checklists, integration patterns, reference designs, hosting, integration records (08); KPI definitions, thresholds, review cadence, gate hold rule and release path, KPI extract fields, measurement privacy (09); feature evaluation and release monitoring (11, placeholder).
- Section 10 is the single home of the stage criteria and the evidence pack template. Pages in sections 03 to 09 that produce gate evidence link to `stage-criteria.md`; sections 06, 07, and 08 may quote clause text as a label that matches word for word (first-letter case aside).
- Every product claim cites `[S-nnn]`; preview, Frontier, or changing items carry status and date; gaps say "not documented by Microsoft (verified <date>)"; inconsistencies between Microsoft pages are stated (research "Inconsistencies").
- No customer data, tenant identifiers, real dates, or personal data; examples use placeholders in angle brackets or labeled illustrative values.
- Third-party systems are named by category only.
- Copilot Studio appears only as a scope statement.

## Length

Target 400–900 words outside Diagrams and References. A page, including an edited page in another section, may exceed 900 words only with a one-sentence `length-justification`. `stage-criteria.md` is expected to need one (five stages by eight dimension rows in one place).

## Validation (automated)

All checks of `tools/validate-docs.ps1` (no validator change is required for this feature).
