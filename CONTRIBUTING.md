# Contributing

Thanks for your interest. This repository is the Microsoft 365 Copilot and
Cowork North Star. GitHub Copilot agents specify, write, and review its
content through [Spec-Driven Development](docs/process.md), and people make
the key decisions along the way. The documentation conventions (page structure,
diagrams, icons, sources, and decision records) are in
[docs/contributing.md](docs/contributing.md). Agents read issues and comments
as their instructions, so how you contribute depends on whether you're a
maintainer.

## Ideas, feature requests, and bugs

- **Share ideas and questions in Discussions.** Use the
  [Ideas](https://github.com/PerfectThymeTech/copilot-north-star/discussions/categories/ideas)
  category for proposals and
  [Q&A](https://github.com/PerfectThymeTech/copilot-north-star/discussions/categories/q-a)
  for questions. Describe the problem and why it matters; you don't need to
  propose a solution. **Agents never read or act on Discussions.**
- **Maintainers re-file accepted ideas as issues.** When a maintainer wants to
  pursue an idea, they open an issue with one of the forms (*Feature request
  (SDD)*, *Idea assessment*, or *Bug report*) in their own words and link your
  discussion. The agents work on that issue; you can follow along and comment
  in the discussion.
- **Issues work too, but agents act only on maintainers' requests.** You can
  open an issue with one of the forms. The intake workflows start an agent
  only when someone with write access adds `sdd:ready` or `assess:ready`, and
  only on issues that a maintainer wrote and where every comment comes from a
  maintainer. When a maintainer wants to pursue your issue, they re-file it in
  their own words and link it.
- Accepted issues are locked to collaborators while agents work on them.
  Comment on the original issue or discussion instead.

## Pull requests

- **Pull requests from forks never run the agents.** Workflows triggered by a
  fork's pull request get no secrets, and the review workflows check every
  pull request before any agent starts, also when a maintainer runs them by
  hand, and skip it if it comes from a fork. So no agent reviews, triages, or
  changes a fork's pull request. Maintainers review them by hand.
- A maintainer approves the workflow runs of every outside contributor's pull
  request, so checks may wait until someone looks at it.
- Keep the change small and focused, and follow the
  [pull request template](.github/pull_request_template.md). Changes to North
  Star guidance need a spec: open an issue first so a maintainer can run it
  through the process. Editorial fixes (typos, broken links, formatting) that
  change no guidance, and harness changes (agents, workflows, and tooling),
  use the `sdd:exempt` label. So does a correction that only makes published
  guidance meet an already approved requirement: link the issue that reports
  the error, and name the spec and requirement ID
  ([all conditions](docs/process.md#1-capture-the-request)).
- Use [Conventional Commits](https://www.conventionalcommits.org/) for commit
  messages and pull request titles, and end the message with `Refs #<issue>`
  when there is one.
- Harness changes add a line under **Unreleased** in
  [CHANGELOG.md](CHANGELOG.md) ([versioning policy](docs/versioning.md)).
- Pin every GitHub Action to a full commit SHA with a `# vX.Y.Z` comment
  (`.github/instructions/workflows.instructions.md`). CI rejects tags and
  branches.
- Change Spec Kit files in `tooling/speckit/`, not the generated copies in
  `.specify/` and `.github/skills/speckit-*`. Agentic workflows change in
  `.github/workflows/<name>.md`; run `gh aw compile` and commit the
  `.lock.yml`.

## Running the checks locally

```bash
pwsh -File tools/validate-docs.ps1
python3 -m unittest discover -s tooling/tests
python3 tooling/ci/check_action_pins.py
gh aw compile --validate --no-check-update   # gh-aw version: GH_AW_VERSION in .github/workflows/ci.yml
```

## Security

Report vulnerabilities privately, as described in [SECURITY.md](SECURITY.md),
not in issues or pull requests.

## License

By contributing, you agree that your contributions are licensed under the
[MIT License](LICENSE).
