# Changelog

Changes to how this repository is built: the delivery harness (agents,
agentic workflows, CI, Spec Kit, and tooling) and its process. Changes to the
North Star guidance itself are recorded in their feature specs (`specs/`) and
the [decision log](docs/12-appendix/decision-log.md). The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Harness pull
requests (`sdd:exempt`) add a line under **Unreleased**.

## [Unreleased]

### Added

- The agentic Spec-Driven Development harness from
  [PerfectThymeTech/agentic-engineering](https://github.com/PerfectThymeTech/agentic-engineering),
  adopted from `main` at `cbdcb0a9a98c640d614b38db2f2c2d3954e31bbc`
  (2026-12-08). That commit is template version 1.0.0 plus the template's
  unreleased changes, so `tooling/TEMPLATE_VERSION` says `1.0.0`. For the next
  upgrade ([versioning](docs/versioning.md)), diff from that commit, not from
  the `v1.0.0` tag. The harness includes:
  - custom agents `sdd-developer`, `spec-reviewer`, `review-triager`, and
    `idea-assessor`;
  - agentic workflows (SDD intake, Assess intake, spec-conformance review,
    review triage, daily dashboard), compiled with gh-aw v1.4.8 (v1.4.4 at
    adoption; see **Changed**). They stay off
    until `tooling/repo/enable-agentic-workflows.sh` sets
    `AGENTIC_WORKFLOWS=on`;
  - the `SDD gates`, `CI` (`Harness checks`, `Dependency review`,
    `Project checks`), SDD triage sweep, SDD conflicts, Assessment outcome,
    Spec Kit sync, and Copilot setup steps workflows, and Dependabot for
    action pins;
  - the Spec Kit 1.4.7 project in `.specify/` with the `git`, `github`, and
    `assess` extensions, the `agentic` extension, and the `agentic-sdd` preset
    (sources in `tooling/speckit/`), and the generated skills in
    `.github/skills/`;
  - issue forms (feature request, idea assessment, bug), the Ideas discussion
    form, the pull request template, `REVIEW.md`, `CONTRIBUTING.md`,
    `SECURITY.md`, `.github/CODEOWNERS`, and path-specific instructions;
  - `tooling/` (gate, triage, notification, and outcome logic with unit tests;
    labels, rulesets, and setup scripts) and the process docs
    ([process](docs/process.md), [assessment](docs/assessment.md),
    [devices](docs/devices.md), [setup](docs/setup.md),
    [research](docs/research.md), [versioning](docs/versioning.md),
    [diagrams](docs/diagrams/overview.md)).
- Constitution 1.5.0: the Delivery Process section (D1–D7) adapts the
  template's principles I–VII and Technology Constraints to this repository.

### Changed

- **gh-aw v1.4.8** (was v1.4.4), from Dependabot's `setup-cli` bump (#19). The
  agentic workflow lock files and `.github/aw/actions-lock.json` are
  recompiled. This moves the Copilot CLI to 1.0.115, the gh-aw firewall to
  0.29.23, the MCP gateway to v0.5.17, and `actions/setup-node` to v7.2.0.
  `GH_AW_VERSION` in `ci.yml` and the docs say v1.4.8. None of the release's
  breaking changes apply: the workflows use no `goal: cost-speed`, no `repos`
  next to `allowed-repos`, no `create-pull-request` review credentials, and
  only the Copilot engine. v1.4.6 also fixes safe-output target authorization
  bypasses.

Adaptations of the template to a documentation repository:

- **SDD gates:** North Star content (`README.md`, `docs/README.md`,
  `docs/contributing.md`, the numbered sections and appendix, `docs/images/`,
  and `tools/`) counts as behavior, so a change needs a feature spec or the
  `sdd:exempt` label. The template treats every `docs/*` and `*.md` path as
  non-behavioral; its own process docs still are.
- **`sdd:exempt`:** covers the harness, CI, dependencies, and editorial fixes
  that change no recommendation, decision, fact, or diagram meaning (D1), in
  the spec-conformance review, `REVIEW.md`, `CONTRIBUTING.md`, the process
  docs, and the label description.
- **Pull request titles:** Conventional Commits (`type(scope): description`,
  `docs(assess): ...` for assessments) instead of `[#N] Title`, because the
  constitution requires Conventional Commits and squash merges use the title.
- **Project checks** runs `tools/validate-docs.ps1`. Copilot setup steps
  verify `pwsh`.
- **Reviews:** the spec-conformance reviewer and `REVIEW.md` check content and
  validator rules instead of code and tests, and add the constitution's
  review rule for North Star content.
- **Wording:** the pull request template adds the core-principle check. The
  issue forms, Copilot instructions, `sdd-developer`, `idea-assessor`,
  `SECURITY.md`, and `specs/README.md` describe North Star content.
- **Repository values:** the issue chooser and `CONTRIBUTING.md` point to this
  repository's Discussions, the Spec Kit manifests name this repository, and
  `.github/CODEOWNERS` adds `tools/`.
- `.gitignore` keeps `docs/reference/` and `docs/assets/icons/` out of Git and
  now tracks `.specify/`. `.gitattributes` normalizes line endings.
- **Root README:** a closing *How this repository is built* section links the
  process, Discussions, contributing guide, security policy, and this
  changelog. The validator excludes it from the README's 200-word cap
  (`specs/013-main-readme` FR-003) and caps it at 100 words of its own.
- **LICENSE:** keeps the template's copyright notice next to this
  repository's, as the template's reuse terms ask.

### Fixed

Fixes to the adopted harness that upstream doesn't have yet:

- `tooling/ci/check_action_pins.py` also checks flow-style (`- {uses: ...}`)
  and quoted-key (`"uses": ...`) declarations, and reports `uses` forms it
  can't read (a value on the next line, block scalars, aliases, tags) instead
  of skipping them. In `.github/workflows/*.md` it checks only the
  frontmatter, because the body is the agent's prompt.
- `/speckit-agentic-pr` builds absolute artifact links
  (`https://github.com/<owner>/<repo>/blob/<head-sha>/...`), as
  `tooling/ci/status_block.py` does. The relative links it built resolved
  against the pull request's page and broke.
- `/speckit-agentic-pr` builds a new pull request body from
  `.github/pull_request_template.md`, including its constitution check,
  instead of a fixed layout that skipped it.
- The implement and converge loops stop on an open question without marking it
  answered when no answer exists. Before, a run without an answer could close
  the human gate.
- A scope change during converge reopens clarify, plan, tasks, analyze, and
  approval, even if clarify finds nothing more to ask. Before, the old approval
  could stand.
- Regenerating tasks supersedes open analyze and approval questions and sets
  `awaiting=agent`, as a plan change does. Before, the feature stayed blocked
  on an obsolete approval question.
- Copilot setup steps provide PyYAML to `python3`. Spec Kit's `common.sh`
  needs it to resolve templates through the preset, and the Specify CLI's own
  copy is in its isolated uv environment.
- **Assessment outcome** no longer half-applies a verdict from a merged fork
  pull request, whose run has a read-only token. It skips the automatic job
  for forks and fails with the `gh workflow run assess-outcome.yml -f pr=<n>`
  command, which a maintainer runs from the default branch.

### Removed

- The `speckit-bug-assess`, `speckit-bug-fix`, and `speckit-bug-test` skills,
  which wrote to `.specify/bugs/`: bugs now run as issue-numbered features.
  The deprecated `speckit-taskstoissues` skill is replaced by
  `speckit-github-taskstoissues`.
- Spec Kit's machine-local files are no longer committed, and `.gitignore`
  covers them: the dev-install skill cache
  (`.specify/extensions/agentic/.specify-dev/`, which duplicates
  `.github/skills/speckit-agentic-*` and is regenerated by every
  `specify extension add --dev`) and Spec Kit's bundled workflow engine
  (`.specify/workflows/`, a specify-to-implement run that skips the
  human-gated ledger and that nothing in the harness uses).

### Not adopted

- The template's own features (`specs/037-*`, `specs/038-*`), its
  `README.md` and `CHANGELOG.md`. Features `specs/001-*` to `specs/015-*`
  predate the harness and keep their sequential numbers without gate ledgers.
