---
feature: 023-copilot-settings-baseline
gate: analyze
round: 2
status: answered
---

# Open questions: analyze round 2

The agent paused because this decision needs a human. Answer it from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot approve` (or `@copilot Q1: A`), or
  `@copilot Q1: B <the changes you want>`.
- **In a live agent session**, answer in chat when the agent asks.

Analyze pass 2 ran on the artifacts after the pass 1 answers (Q1 to Q5: A)
were applied. It compared `spec.md`, `plan.md`, `tasks.md`, `data-model.md`,
`contracts/`, `quickstart.md`, and the constitution, and found no unresolved
findings: every FR and SC has at least one task (17 of 17 FRs, 6 of 6 SCs),
every constrained data-model field is cited by an implementing task, and there
are no constitution conflicts. No risks were accepted.

What the pass 1 answers changed:

- **Value classes**: six, with Off (decided) for self-service purchases and
  diagnostics logs; People Skills stays Off until evaluated and is held Off
  until the section 09 privacy review approves a deviation (FR-012, data model).
- **Coverage test**: defined once in the rules subsection; Pages, Notebooks,
  and code previews run it in Foundation, Screen and camera sharing inside the
  section 11 evaluation; a failure keeps the row Off (data model, T006, T009,
  T010).
- **Scope of FR-004, FR-005, SC-002**: rows with a North Star value. Fixed by
  Microsoft and Linked elsewhere rows use approver "none" and a fixed
  *Deviate when* text. US1 scenario 1, US3's independent test, and SC-001 use
  the same scope.
- **Least privilege**: T001 also looks for a narrower role wherever a row names
  Global Administrator.
- **Links**: `maturity-assessment.md` is in the records-and-links contract and
  the plan; T005's DR-144 now names Off (decided) and the coverage test.

## Q1: Approval to implement

**Question:** Do you approve the spec, plan, and tasks for implementation?

Why it matters: implementation starts automatically once you approve. The
first implement session takes Phase 1 (T001, T002) and stops at the end of the
phase; later sessions take one phase each.

| Option | Description |
| --- | --- |
| A | Approve: start implementation |
| B | Request changes (describe them) |
