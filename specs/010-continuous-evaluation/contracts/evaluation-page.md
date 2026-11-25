# Contract: Evaluation Page

Applies to `docs/11-continuous-evaluation/index.md` and every new page in that folder. It extends the section subpage contract (`specs/002-licensing-cost-management/contracts/section-subpage.md`), the reference diagram contract (`specs/002-licensing-cost-management/contracts/reference-diagram.md`), and the length rule of `specs/003-governance-operating-model/contracts/governance-page.md`.

## Front matter

```yaml
---
title: <Page title>
section: 11-continuous-evaluation
status: foundation
audience: [<roles from the glossary>]
last-reviewed: YYYY-MM-DD
diagram-style: reference
length-justification: <one sentence>   # optional; only when the page exceeds 900 words
---
```

The overview's title is "Continuous evaluation and improvement".

## Rules

- Same ten required headings in order as all section pages.
- Every page has one generic Mermaid diagram and one product-specific `.drawio.svg` in reference style with a `**Steps**:` list. Diagram ids `D-11-01` to `D-11-20` are unique across section 11 and follow reading order (research R12); the Legend lists only the icon sets and icon gaps that diagram shows.
- Every subpage links back to `./index.md` in Related sections. The overview contains the two evaluation loops at a glance, a reading path table with the question each page answers, and the role table.
- North Star default values carry the label "North Star default, adjustable" on exactly one home page; other pages link to it:
  - `change-intake.md`: monitoring cadence and owner, the Roadmap as early signal, triage time (clock from the post, or from logging when there is no post), change types, record identity, the vendor notice clause and its section 04 exception rule, the monthly cost owner check of service descriptions and licensing terms;
  - `evaluation-criteria.md`: the ten criteria and blocking criteria, the scoring rule, non-blocking fails, cost scoring, availability scoring, accessibility, legal and works council, scoring of undocumented evidence, record access, retention;
  - `pilots-and-release-timing.md`: pilot defaults (audiences, durations, extension), scoping control rule and early observation, pilot result rule, concurrent pilots, business change freezes;
  - `adoption-decisions.md`: decision options including accept and prepare, decision makers by tier, decision time, adopt with conditions, defer and revisit, business-unit scope, emergency switch-off, communication of every decision, off until evaluated (including Cowork model templates);
  - `quality-evaluation.md`: test pack structure and categories, metrics and thresholds, cadence and impact-based selection, ownership and standardization, red-team handling, test tooling (preview allowed), test run costs, wrong-answer test sets, how to produce the evidence for the section 10 "continuous evaluation" and "model-change regression" definitions;
  - `model-evaluation.md`: model and provider checks, the approved model list, selection criteria, retirement lead time;
  - `automation-catalog.md`: automation timing (manual procedure, Production, Scale), the use of beta or preview APIs with a fallback, and the data protection rule;
  - `detection-rules.md`: categories with their typical severity ranges, the routing of credit consumption alerts (suspected misuse only), ownership, review triggers;
  - `process-and-currency.md`: process targets (including launch-day changes and the "no qualifying changes" rule), prioritization order, reporting, the two revalidation levels, cadence, and owners.
- The testable definitions of "continuous evaluation" and "model-change regression" live in section 10 `stage-criteria.md` (single home of criteria); section 11 is their producing page and links them.
- The evaluation record store, the test tool, the automation tool, and the SIEM are labeled "the organization's choice".
- Canonical terms used exactly as in the glossary: change item, evaluation record, scoping control, early observation, accept and prepare, test pack, smoke set, approved model list, model template, automation catalog, detection rule category, emergency switch-off, business change freeze, Frontier subset, Message center, major Microsoft change, targeted re-check, maturity stage, risk tier.
- Single homes are linked, not restated: licensing, prices, spending policies, auto-apply, showback (03); decision rights, forums, risk tiers, decision times, exceptions, recertification (04); control baseline, threat protection, incident severities and playbooks, compliance and privacy including the Anthropic default (05); pre-release tests, recertification triggers, release pipeline, vendor review, maker personas (06); Frontier subset, champion program, communication templates, training, support (07); ITSM intake automation, hosting architecture, integration patterns, test environments (08); KPI definitions, thresholds, review cadence, measurement privacy and the restricted load step (09); release audiences, capability unlock table, change tests, targeted re-checks, stage criteria (10).
- Every product claim cites `[S-nnn]`; preview, Frontier, beta, or changing items carry status and date; gaps say "not documented by Microsoft (verified <date>)"; inconsistencies between Microsoft pages are stated (research "Inconsistencies").
- No customer data, tenant identifiers, real dates, personal data, red-team prompt content, or detection query content; examples use placeholders in angle brackets or labeled illustrative values.
- Third-party systems are named by category only.
- Copilot Studio appears only as a scope statement.

## Length

Target 400–900 words outside Diagrams and References. A page, including an edited page in another section, may exceed 900 words only with a one-sentence `length-justification`. `evaluation-criteria.md`, `adoption-decisions.md`, and `quality-evaluation.md` are expected to need one.

## Validation (automated)

All checks of `tools/validate-docs.ps1` (no validator change is required for this feature).
