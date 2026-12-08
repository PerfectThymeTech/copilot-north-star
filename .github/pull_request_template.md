Closes #

<!-- Title: a Conventional Commit, `type(scope): description` (for example `docs(governance): add Cowork approval tiers`). Squash merges use it as the commit title. -->

## Summary

<!-- One to three sentences: what this pull request changes and why. -->

<!-- sdd-status:start -->
<!-- SDD gates and /speckit-agentic-pr keep this block current from the ledger (specs/<feature>/gates.md). -->
<!-- sdd-status:end -->

## Constitution check

<!-- How the change meets each core principle; justify any deviation (.specify/memory/constitution.md). -->

- I. Enterprise architecture first, implementation-grounded:
- II. Visual-first communication (two diagram tiers, official icons):
- III. Layered and consistent views, traceability:
- IV. Secure, governed, and compliant by design:
- V. Scalable, phased, and measurable adoption:
- Engineering projects page affected (Deferred detail, known limitations, manual procedures): yes / no

## Checklist

- [ ] Links an issue, and either owns one feature directory (`specs/<NNN>-<slug>/`) or carries the `sdd:exempt` label with a reason
- [ ] `pwsh -File tools/validate-docs.ps1` passes, and the `SDD gates` and `CI` checks are green
- [ ] Copilot code review and spec-conformance review comments are addressed or resolved with a reason
