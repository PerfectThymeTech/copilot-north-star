---
name: Pwsh sandbox diagnostics d
description: Throwaway diagnostics for pwsh in the gh-aw sandbox (never merged).
on:
  pull_request:
    types: [opened, synchronize]
permissions:
  contents: read
engine:
  id: copilot
  model: gpt-6.2-sol?effort=high
model-routing: false
timeout-minutes: 10
inlined-imports: true
network: defaults
checkout:
  pull-request-floating-head: true
tools:
  bash: ["git:*", "python3:*", "python:*", "pwsh:*"]
safe-outputs:
  report-failure-as-issue: false
  noop:
    report-as-issue: false
---

# Pwsh sandbox diagnostics

Check that the repository's documentation validator runs in this workflow's
shell. Run these two commands with your shell tool, one tool call each, in
this order, and don't run anything else:

1. `pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1`
2. `pwsh -NoProfile -NonInteractive -File tooling/ci/run-validate-docs.ps1`

The second one is the repository's entry point for agentic workflows: it
repairs PowerShell's root drive when the sandbox's mount order breaks it, then
runs the same validator. Then call `noop` with the message
`direct: <exit code>, entry point: <exit code>`.