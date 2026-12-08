# Feature specifications

Each directory here holds one feature, named `<NNN>-<slug>`, where `NNN` is
the zero-padded GitHub issue number (issue #42 → `042-cowork-approval-tiers`). Spec Kit
commands create and maintain these directories. See
[the process guide](../docs/process.md).

| File | Purpose |
| --- | --- |
| `spec.md` | What and why: user stories, requirements (`FR-###`), success criteria (`SC-###`), and `## Clarifications` |
| `plan.md`, `research.md`, `data-model.md`, `contracts/` | How: pages, diagrams, records, and validator rules |
| `tasks.md` | Dependency-ordered tasks (`T###`) |
| `checklists/` | Requirement-quality checklists |
| `gates.md` | Gate ledger: the state of every human-gated loop (checked by `SDD gates`) |
| `questions.md` | Open questions waiting for a human answer |

Directories stay here after their pull request merges, as the permanent record
of what was written and why. Later changes get a new issue and a new directory.

**Features before the harness.** `001-*` to `015-*` were written before this
repository adopted the agentic SDD harness. Their numbers are sequential, not
issue numbers, and they have no `gates.md` or `questions.md`. They aren't
reopened: a change to their content gets a new issue and directory. New
features start at the next issue number (#18 or later), so no number collides.
