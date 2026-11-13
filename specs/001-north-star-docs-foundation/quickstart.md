# Quickstart: Validate the North Star Documentation Foundation

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

This guide shows how to confirm the documentation foundation works end to end once implemented.
Implementation steps live in `tasks.md`; contracts are in [contracts/](./contracts/).

## Prerequisites

- PowerShell 7 or later (`pwsh --version`)
- Git
- VS Code with the draw.io extension (`hediet.vscode-drawio`) if you edit product-specific diagrams

## 1. Run the structural validator

```powershell
pwsh -File tools/validate-docs.ps1
```

Expected: exit code 0 and a summary showing all checks passed (warnings for page length and
duplicate headings are reviewed but do not fail the run):

- sections 01–11 present with required front matter and headings, and `audience` values from the
  glossary ([section-page.md](./contracts/section-page.md)); README, contributing, and appendix pages
  exist with resolving links
- every diagram has tier, legend, caption, description, and source
  ([diagram.md](./contracts/diagram.md)); every content section has both tiers
- relative links resolve; every cited `[S-nnn]` exists in the register
  ([source-register.md](./contracts/source-register.md)); components exist in the traceability view
  ([traceability.md](./contracts/traceability.md))
- no secret or tenant-identifier patterns; no tracked files under `docs/assets/icons/`

## 2. Walk the navigation (SC-002, SC-007)

1. Open `docs/README.md`.
2. Confirm it states the scope (Copilot and Cowork in; Copilot Studio out), the audiences, and links
   to all twelve sections.
3. As the maintainer, perform a walkthrough as a first-time reader: name the scope and open the
   sections for governance, extensibility, adoption, and KPIs within 10 minutes.
4. Take ten sample topics and confirm at least nine are placed in one home section within 5 minutes
   using `docs/contributing.md`.

## 3. Review coverage against the spec

1. Open each section and confirm the topics required by its functional requirement (FR-006 to
   FR-016) appear.
2. Confirm each of the six user-requested topics maps to a section and requirement (SC-006):
   extensibility (06), adoption (07), security and governance (04, 05), measurement (09),
   roadmap (10), continuous evaluation (11).
3. Confirm Agent 365 appears in the governance section as a required control-plane component with
   its status and verification date (FR-007).
4. Search the docs for "Copilot Studio" and confirm every hit is a scope statement, or a short
   factual note in the glossary, decision log, or source register (FR-021, SC-005).
5. Open `docs/12-appendix/traceability.md` and confirm every component shown in a diagram has a
   row (constitution Principle III), and `docs/12-appendix/exception-template.md` shows owner,
   rationale, and expiry (FR-007).

## 4. Review sources and decisions

1. Open `docs/12-appendix/source-register.md`; confirm the researcher's draft is `draft-only` and
   each icon set has a source and retrieval date.
2. Open `docs/12-appendix/decision-log.md`; confirm each draft-versus-official discrepancy is
   recorded (SC-008).
3. Spot-check five product claims against Microsoft Learn; confirm status labels and dates match
   (SC-004).

## 5. Review diagrams

1. Open `docs/12-appendix/diagram-index.md`; confirm every diagram is listed once.
2. Render each Mermaid diagram on GitHub and open each `.drawio.svg` in the draw.io extension;
   confirm the source is editable, icons are unmodified official icons, and the file opens without
   the local `docs/assets/icons/` folder.
3. Print or view a diagram in grayscale and confirm it is still understandable.
4. Run `git ls-files docs/assets` and confirm it prints nothing (icon sets are never committed).

## 6. Maintainer review (SC-009)

The maintainer signs off for this first version using the checklist below, and records the result
in the pull request description. Confirm the consolidated list of follow-up topics in
`docs/contributing.md` exists.

| Perspective | Questions |
|---|---|
| Security and compliance | Are mandatory controls and accountable roles clear? Are known limitations labeled? Is the foundation-stage exit criteria list usable? |
| Adoption and change | Can a one-department rollout plan be derived? Are feedback loops and support defined? Are KPIs tied to adoption? |
| Platform and extensibility | Can a need be classified to an extension type? Is the lifecycle clear to retirement? Are integration readiness items listed? |

## Done

All automated checks pass and the maintainer review above is recorded in the pull request
description. Commit messages and the PR title follow `type(scope): description`.
