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
  first adopted from `main` at `cbdcb0a9a98c640d614b38db2f2c2d3954e31bbc`
  (2026-12-08, template 1.0.0 plus unreleased changes) and upgraded to
  release v2.0.0 (2026-12-25; see **Changed**), plus the documentation fixes
  that followed it (`c8a7daaf8f`). `tooling/TEMPLATE_VERSION` says `2.0.0`,
  so the next upgrade can take its diff from the `v2.0.0` tag again
  ([versioning](docs/versioning.md)). The harness includes:
  - custom agents `sdd-developer`, `spec-reviewer`, `review-triager`, and
    `idea-assessor`;
  - agentic workflows (SDD intake, Assess intake, spec-conformance review,
    review triage, daily dashboard), compiled with gh-aw v1.4.8 (v1.4.4 at
    adoption; see **Changed**). They stay off
    until `tooling/repo/enable-agentic-workflows.sh` sets
    `AGENTIC_WORKFLOWS=on`;
  - the `SDD gates`, `CI` (`Harness checks`, `Dependency review`,
    `Project checks`), SDD triage sweep, SDD continuation wait, SDD
    conflicts, Assessment outcome, Spec Kit sync, and Copilot setup steps workflows, and Dependabot for
    action pins;
  - the Spec Kit 1.4.7 project in `.specify/` with the `git`, `github`, and
    `assess` extensions, the `agentic` extension (1.4.0) and the
    `agentic-sdd` preset (1.4.1; sources in `tooling/speckit/`), the
    generated skills in `.github/skills/`, and the Copilot hooks in
    `.github/hooks/speckit.json`;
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

- **Constitution 2.1.0** (was 2.0.0): D5 lets review triage record an agent
  reviewer's finding as a follow-up after its second batch of fixes, not after
  its single batch. It still never does so for a person's comment, a wrong
  result, a security hole, or a broken main flow. The upgrade to template
  v2.0.0 (#65) makes triage work this way.
- **Constitution 2.0.0** (was 1.7.0): D2 no longer asks a person to answer
  every clarify question and every analyze finding. A person answers the
  first clarify round and decides CRITICAL and HIGH findings. An agent may
  settle the smaller follow-ups within the limits that D2 lists. The approval
  request lists each of its decisions, so a person can confirm or overturn
  them. Approval before implementation and the merge stay human decisions.
  D1 lets a correction to published North Star content skip its own spec with
  the `sdd:exempt` label, if it only makes the content meet an already
  approved requirement. The pull request must link the issue and name the
  requirement ([conditions](docs/process.md#1-capture-the-request)).
- **Template v2.0.0** (was `main` at `089846c`), with the documentation fixes
  that followed it (template #305;
  [upgrade notes](docs/versioning.md#160-to-200)). Most of 2.0.0 arrived with
  the two upgrades below, so this one takes its diff from `089846c`. It
  brings:
  - **Claude Opus 5.6 for development and the intakes**, at High. The
    dashboard uses it too. The reviewers keep GPT-6.2 Sol
    ([models](docs/setup.md#models-per-agent), template #300).
  - **Review ends sooner.** Triage fixes two batches of findings on its own,
    instead of one, and Copilot reviews at most twice. After that, `SDD
    gates` only lists what changed since the last review. A Copilot change
    request still blocks. Fixes made in review no longer undo a finished
    converge pass; a changed design does (template #299).
  - **Triage starts without waiting for an `SDD gates` run.** The
    `sdd:review-triage` label alone blocks the merge while a round runs
    (template #299).
  - **Task lines may end in a colon** (template #302).
  - **Dependabot leaves `setup-cli` alone.** The pin stays at v1.4.8, the
    release in `GH_AW_VERSION`. Dependabot can't tell gh-aw's prereleases
    from stable releases, so a [gh-aw upgrade](docs/setup.md#upgrade-gh-aw)
    changes both (template #296).
  - **Three corrections that the template still needs:** a Copilot change
    request counts as one of the two reviews, though it still blocks.
    `gates.py` reports a final reassessment that isn't a JSON object as
    missing evidence instead of crashing. Repeating a repair's test after a
    finished converge pass no longer undoes that pass.

  The template now has this repository's correction to the clarify command
  (see the next entry). Constitution 2.1.0 writes the two batches into D5 in
  its own pull request, which merges after this one. The other adaptations
  are unchanged.
- **Template `main` at `089846c`** (was `f0745b9`), applied with the same
  `git diff | git apply --3way`. It brings five template changes:
  - **Fewer rounds of questions.** The clarify and analyze commands follow the
    new D2. See [what the agent decides
    itself](docs/process.md#what-the-agent-decides-itself) (template #294,
    #297).
  - **Findings that were only in the review text now block.** When a spec
    review requests changes without an inline comment, the workflow opens a
    review thread with its findings (template #293).
  - **A pull request behind `main` can pass the merge queue.** `SDD gates`
    repeats each queued merge and requires the same result, instead of
    rejecting a stale base or a file that both sides changed (template #295).
  - **Automatic continuation waits up to 20 minutes** for Copilot to finish
    after a pause, instead of five (template #295).
  - **Unused reporting scripts are gone:** `actions_latency.py`,
    `sdlc_duration.py`, `sdlc_github.py`, the checkpoint prototype in
    `tooling/tests/`, `docs/actions-latency.md`, and the process page's
    section on delivery time (template #298).
  - **One correction that the template still needs:** an agent settles
    clarify questions only once no first-round question is open. The
    template also accepted a partly answered first round.

  This repository's other adaptations are unchanged.
- **Constitution 1.7.0** (was 1.6.0): D5 has one exception. After its single
  batch of fixes, review triage may record an agent reviewer's minor finding
  as a follow-up that the pull request lists. It never covers a person's
  comment, a wrong result, a security hole, or a broken main flow.
- **Simplified harness: template `main` at `f0745b9`** (was v1.4.0), through
  the template's v1.5.0 and v1.6.0 releases and the changes after v1.6.0
  ([upgrade notes](docs/versioning.md#upgrade-notes)), applied with the same
  `git diff | git apply --3way`. The target is a commit, not a release,
  because the simplification isn't released yet. It brings:
  - **Fewer automatic reviews.** The checked-in ruleset no longer asks
    Copilot to review every push. `SDD gates` asks for a Copilot review that
    covers the final material revision of a ready feature pull request.
    Assessments and `sdd:exempt` pull requests are unaffected.
  - **One batch of triage fixes**, down from three rounds. After it, triage
    lists minor agent findings as follow-ups and escalates the rest.
  - **A smaller triage sweep.** It has no schedule anymore. It still posts
    `@copilot continue` for paused work, and the new *SDD continuation wait*
    workflow gives it a bounded recheck. The template's CI recovery, its
    automatic *Ready for review* for cloud drafts, and its *Review decisions*
    comment with coded bulk replies came after v1.4.0 and are already gone
    from the target, so they never reached this repository. Decide each
    escalation with a `triage:` reply in its own thread, as before.
  - **Less Spec Kit evidence for small changes.** Narrow repairs need less
    than features (`sdd-scope` in `spec.md`), converge passes are focused,
    reused decisions aren't asked again, and an oversized feature is flagged
    early (`agentic-sdd` preset 1.4.1).
  - **Clearer pull requests.** The status block opens with a short table and
    keeps the ledger under *Gate details*.
  - **Models.** The intakes and the dashboard move to Claude Opus 5.5 at
    High, and triage's cheap tier to GPT-6.2 Sol at Medium. The developer
    and the reviewers keep their models. An intake run costs about 35 to 50
    AI credits instead of about 1
    ([models](docs/setup.md#models-per-agent)).
  - **Optional tool:** a read-only preflight (`tooling/repo/doctor.py`).

  The upgrade keeps this repository's adaptations, listed below. The
  template's `mktemp:*` and `node:*` join `pwsh:*` in triage's shell rules.
- **Constitution 1.6.0** (was 1.5.0): D2 says a maintainer decides every
  merge, and an agent may add a pull request to the merge queue after the
  maintainer's explicit approval for that pull request (see **Merging**
  below).
- **Template v1.4.0** (was v1.2.1; #49), through the template's v1.3.0 and
  v1.4.0 releases ([upgrade notes](docs/versioning.md#130-to-140)), applied
  with the same `git diff | git apply --3way`, excluding the parts not
  adopted here (see **Not adopted**). It brings:
  - One source for the agents' rules: the *SDD agents' rules* section of
    `.github/copilot-instructions.md`, between the `sdd-agents:start` and
    `sdd-agents:end` markers, replaces the *Every agent session* section, and
    the `sdd-developer` and `idea-assessor` profiles keep only their front
    matter and a pointer. `Harness checks` runs the drift check
    (`tooling/tests/test_agent_rules.py`). The rules now say the repository
    explicitly requests every Spec Kit and assessment artifact, and how to
    merge the default branch into a shallow cloud agent clone.
  - A Copilot `postToolUse` hook checks the session time budget after every
    tool call (`agentic` extension 1.4.0, `speckit.agentic.budget`); Copilot
    setup steps copy the session start for it, and `.gitignore` ignores
    `**/extensions/agentic/.runtime/`. *Spec Kit sync* writes the hook into
    `.github/hooks/speckit.json` after the merge.
  - Review triage picks a model tier per round: up to 3 short Copilot
    threads in round 1 or 2, with nothing security-relevant, run on
    `gpt-6.1-terra` at medium effort, everything else on `gpt-6.2-sol` at
    high effort. `gpt-6.1-terra` is in the `COPILOT_GITHUB_TOKEN` account's
    catalog (the AWF model inventory of this repository's triage runs, from
    `gh aw models`), so `TIERS` stays as shipped. The `lock` job writes the
    thread snapshot, a round with nothing left doesn't run the agent, and
    **Re-run failed jobs** fails on purpose (use **Re-run all jobs** or
    `sdd:re-triage`).
  - A 🔔 names each shell command or URL the Copilot CLI denied triage, and
    the triager never works around a denied check.
  - The docs name all four answers to an escalated thread, and the workflow
    locks are compiled with gh-aw v1.4.8 (already used here).

  The upgrade keeps this repository's adaptations. The rules block carries
  them (see **SDD agents' rules** below). Review triage keeps `pwsh:*` (see
  **Fixed**) and the research hosts with `web-fetch`, now next to the
  template's new comments at `bash:` and `network:`, and the triager's
  step 4 keeps the documentation validator, through
  `tooling/ci/run-validate-docs.ps1` (#50), as the North Star content check.
- **Template v1.2.1** (was v1.2.0; #40), a patch release, applied with the
  same `git diff | git apply --3way`
  ([upgrade notes](docs/versioning.md#120-to-121)). It brings:
  - A person's `triage: apply` or `triage: <instructions>` in an escalated
    thread that was already resolved is now carried out: triage replies there
    without resolving it again, and `SDD gates` waits for that reply. You no
    longer unresolve the thread first (template #109, #112).
  - A decision posted before triage's first reply in a thread counts
    (template #112).
  - The pin check catches anchored and tagged flow mappings (template #112).
  - Without `GH_AW_AGENT_TOKEN`, a triage push that starts no checks gets
    `CI` and `SDD gates` dispatched, plus a 🔔.

  The upgrade keeps this repository's review triage changes:
  - `pwsh:*` (see **Fixed**);
  - the research hosts and `web-fetch` (see the adaptations below).

  They're merged with the new pre-check, thread snapshot, guard 3, and
  procedure step 7, and the lock is recompiled with gh-aw v1.4.8. A fix that
  triage carries out in a resolved thread runs the documentation validator
  like any other fix.
- **Template v1.2.0** (was `cbdcb0a`), through the template's v1.1.0, v1.1.1,
  and v1.2.0 releases ([upgrade notes](docs/versioning.md#upgrade-notes)),
  applied with the documented `git diff | git apply --3way` and our
  adaptations kept. What it brings:
  - Implementation runs in bounded, pushed sessions: one commit per task,
    one `tasks.md` phase (at most 10 tasks) per session, a time-budget check
    (`gates.py budget`) before each task and loop round, and a clean pause.
    `@copilot continue` starts the next session. Copilot setup steps record
    the session start and allow the full 59 minutes (was 15).
  - Optional automatic continuation (`SDD_AUTO_CONTINUE`) and intake
    assignment mode (`SDD_INTAKE_ASSIGN`), set by `setup-repo.sh`.
  - Review triage pushes its fixes with `GH_AW_AGENT_TOKEN`, so their checks
    count; `triage: explain <question>`; decisions carried out at the round
    limit; an escalated thread resolved without a decision keeps failing
    `SDD gates`.
  - `SDD gates` runs `tooling/ci` from the default branch and reads Actions
    runs; the triage sweep waits for Copilot reviews more reliably and no
    longer dispatches triage twice; *SDD conflicts* asks to update pull
    requests that run an older copy of the review automation.
  - Clarify asks about the structure of visual output, and the *Feature
    request (SDD)* form has an optional *Expected visuals or UX* field.
  - The *Every agent session* rules in `.github/copilot-instructions.md`, for
    `@copilot` follow-up sessions that run without the custom agent; here
    they re-run the documentation validator instead of tests.
- **gh-aw v1.4.8** (was v1.4.4), from Dependabot's `setup-cli` bump (#19). The
  agentic workflow lock files and `.github/aw/actions-lock.json` are compiled
  with it, which moves the Copilot CLI to 1.0.115, the gh-aw firewall to
  0.29.23, the MCP gateway to v0.5.17, and `actions/setup-node` to v7.2.0.
  `GH_AW_VERSION` in `ci.yml` and the docs say v1.4.8. The template still
  compiles with v1.4.4, so its workflow changes in v1.2.0 were recompiled here
  with v1.4.8. None of gh-aw's breaking changes apply: the workflows use no
  `goal: cost-speed`, no `repos` next to `allowed-repos`, no
  `create-pull-request` review credentials, and only the Copilot engine.
  v1.4.6 also fixes safe-output target authorization bypasses.
- **Automatic continuation on, manual intake assignment** (were `off` and
  `auto` at the v1.2.0 upgrade), the template's own values, set with
  `SDD_AUTO_CONTINUE=on SDD_INTAKE_ASSIGN=manual tooling/repo/setup-repo.sh`.
  The triage sweep posts `@copilot continue` for paused implementations (at
  most 8 sessions per approval). After the SDD or Assess intake's 🔔, a
  maintainer assigns Copilot from the issue's **Assign** → **Copilot** dialog
  with the agent, Claude Opus 5.6, and High
  ([setup](docs/setup.md#intake-assignment)).

Adaptations of the template to a documentation repository:

- **SDD gates:** North Star content (`README.md`, `docs/README.md`,
  `docs/contributing.md`, the numbered sections and appendix, `docs/images/`,
  and `tools/`) counts as behavior, so a change needs a feature spec or the
  `sdd:exempt` label. The template treats every `docs/*` and `*.md` path as
  non-behavioral; its own process docs still are.
- **`sdd:exempt`:** covers the harness, CI, dependencies, and editorial fixes
  that change no recommendation, decision, fact, or diagram meaning (D1), in
  the spec-conformance review, `REVIEW.md`, `CONTRIBUTING.md`, the process
  docs, and the label description. Since constitution 2.0.0 it also covers a
  correction that only makes published content meet an already approved
  requirement. The template has no such rule, so keep it in all of these
  places, in `docs/contributing.md`, `.github/copilot-instructions.md`, and
  the review triage agent when you upgrade.
- **Pull request titles:** Conventional Commits (`type(scope): description`),
  because the constitution requires them and squash merges use the title. The
  template does the same for features since v1.6.0. Assessments use
  `docs(assess): ...` here instead of the template's `[#N] Assess: ...`.
- **Merging:** a deliberate deviation from the template, chosen by the
  maintainer. In the template, agents never merge, enable auto-merge, or add
  a pull request to the merge queue. Here an agent may add a pull request to
  the merge queue only after the maintainer explicitly approved merging that
  pull request.
  - The approval must be in the maintainer's own words: in the agent's
    session, in a comment on the pull request, or forwarded by the
    maintainer's coordinating Copilot app Project as the user's input. A
    coordinating agent's summary doesn't count.
  - The agent adds the pull request only once the approval's conditions
    hold and every required check is green, and comments on the pull
    request whose approval it acted on.
  - It never merges directly, uses `--admin`, or bypasses a ruleset. It
    must not enable auto-merge without that approval.
  - The rule is in `.github/copilot-instructions.md`, `docs/process.md`
    (stage 9), and constitution 1.6.0 (D2). The pages that describe merging
    say the same.
- **Project checks** runs `tools/validate-docs.ps1`. Copilot setup steps
  verify `pwsh`.
- **Reviews:** the spec-conformance reviewer and `REVIEW.md` check content and
  validator rules instead of code and tests, and add the constitution's
  review rule for North Star content.
- **Review triage research access:** triage can check a product fact against
  its source. Its firewall allows Microsoft Learn and the template's research
  hosts (`docs/assessment.md`), the same list as the Copilot cloud agent's,
  instead of `defaults` only, and `web-fetch` gives it GET-only page fetches
  without approval prompts. On #39 every round was denied its `curl` checks of
  Microsoft Learn pages. Shell `curl` stays off: Copilot CLI would also need
  an `--allow-url` rule per host, and curl can send data. Spec review checks
  citations against the source register without fetching pages, so it keeps
  `defaults`.
- **Wording:** the pull request template adds the core-principle check. The
  issue forms, Copilot instructions, `SECURITY.md`, and `specs/README.md`
  describe North Star content.
- **SDD agents' rules:** the marked block in `.github/copilot-instructions.md`
  is the template's, with the rules that change how the agents work here: the
  developer re-runs `pwsh -File tools/validate-docs.ps1` instead of tests
  after merging the default branch, follows `docs/contributing.md` with the
  constitution, and keeps a Conventional Commit pull request title; the
  maintainer decides the merge (see **Merging**); and the assessor never
  changes North Star content. The rest of the file stays outside the
  markers.
- **Repository values:** the issue chooser and `CONTRIBUTING.md` point to this
  repository's Discussions, the Spec Kit manifests name this repository, and
  `.github/CODEOWNERS` adds `tools/`.
- `.gitignore` keeps `docs/reference/` and `docs/assets/icons/` out of Git and
  now tracks `.specify/`. `.gitattributes` normalizes line endings.
- **Root README:** a closing *How this repository is built* section links the
  process, Discussions, contributing guide, security policy, and this
  changelog. The validator excludes it from the README's 200-word cap
  (`specs/013-main-readme` FR-003) and caps it at 100 words of its own.
- **Links to the template's own features** in the process docs point to the
  template at the adopted commit, because its `specs/` directory isn't
  copied here.
- **LICENSE:** keeps the template's copyright notice next to this
  repository's, as the template's reuse terms ask.

### Fixed

Fixes to the adopted harness that the template (v2.0.0) doesn't have yet:

- The implement loop stops on an open question without marking it answered
  when no answer exists. Before, a run without an answer could close the
  human gate.
- Copilot setup steps provide PyYAML to `python3`. Spec Kit's `common.sh`
  needs it to resolve templates through the preset, and the Specify CLI's own
  copy is in its isolated uv environment.
- `tooling/ci/check_action_pins.py` also fails closed on `uses` keys in
  multiline flow mappings and on a quoted `uses` key after a multiline quoted
  scalar, instead of letting them pass unchecked (Copilot review on #21).
  This repository's checker keeps its state across lines. Template v1.2.1
  now also catches anchored and tagged flow mappings, which this checker
  already did (template #112). The template's checker still passes the
  multiline cases: 4 of the 14 pin tests fail against it. So the local
  checker stays. GitHub's `sha_pinning_required` setting already rejects
  unpinned actions at run time; this keeps the lint check honest.
- Review triage can run the documentation validator. The template's
  `sdd-review-triage.md` allows only `git` and Python in the agent's shell, so
  on #39 every triage round was denied `pwsh -File tools/validate-docs.ps1`
  and escalated fixes it could have pushed. `tools.bash` now adds `pwsh:*`,
  and `review-triager.agent.md` names the validator as the check for North
  Star content (template
  [#131](https://github.com/PerfectThymeTech/agentic-engineering/issues/131)).
  Copilot CLI matches shell rules on the command name only, so the rule allows
  any `pwsh` command, as `python3:*` already allows any Python; the sandbox
  and safe outputs stay the limits.
- Review triage's validator runs in the gh-aw sandbox. PowerShell names
  every Linux mount `/` and builds its `/` drive from the first mount .NET
  lists. In the sandbox (a chroot), `/` isn't a mount point and the mount
  order varies by runner. When a mount such as `/sys` comes first, PowerShell
  marks the `/` drive auto-mounted and checks it on every lookup. It finds no
  root directory, then hands out a new Windows-style drive with a `drive:path`
  separator that it can't store. Paths turn into `/:/...`, module autoload
  fails, and `tools/validate-docs.ps1` stops with "The term 'Split-Path' is
  not recognized". This hit about a third of runs, including #47's triage
  round.
  - The new entry point `tooling/ci/run-validate-docs.ps1` replaces that
    drive with an ordinary `/` drive, using engine APIs only, then runs the
    validator. It changes nothing where the drive is right, and fails if the
    repair or the validator can't run.
  - `review-triager.agent.md` tells triage to run it instead of the
    validator.
  - A unit test recreates the broken drive table.

Local fixes from #18 that the template now covers, replaced by its versions in
the v1.2.0 upgrade:

- The action pin check fails closed on quoted keys and flow mappings (template
  #79), and skips `uses:` text in comments and block scalars.
- A converge answer that changes scope reopens the design gates, and converge
  stops without an explicit decision (template #76).
- Changed tasks supersede open analyze questions and set `awaiting=agent`
  (template #77).
- *Assessment outcome* stops with a re-run command for a pull request from a
  fork (template #78).

Local fixes that the template covers since v1.6.0, replaced by its versions:

- `/speckit-agentic-pr` builds absolute artifact links and starts a new pull
  request body from `.github/pull_request_template.md`, now through
  `tooling/ci/status_block.py`. One local line stays: it fills this
  repository's *Constitution check*.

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

- The template's vision page (`docs/vision.md`, added in v1.2.0, with v1.3.0's
  project stages) and its diagram assets (`docs/diagrams/assets/`). Its detailed diagram uses unofficial
  GitHub marks and hand-drawn stand-ins for Microsoft products, which
  constitution Principle II and DR-142 rule out here, and the harness doesn't
  need the page (#21).
- The template's own features (its `specs/` directory), its `README.md` and
  `CHANGELOG.md`. Features `specs/001-*`
  to `specs/015-*` predate the harness and keep their sequential numbers
  without gate ledgers.
- The rest of the template's constitution changes. This repository keeps its
  own constitution and took over only who answers questions (D2) and the
  follow-up exception (D5).
