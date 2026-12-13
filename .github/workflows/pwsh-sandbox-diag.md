---
name: Pwsh sandbox diagnostics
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
  bash: ["git:*", "python3:*", "python:*", "pwsh:*", "bash:*"]
safe-outputs:
  report-failure-as-issue: false
  noop:
    report-as-issue: false
---

# Pwsh sandbox diagnostics

Check whether the repository's documentation validator runs in this
workflow's shell, directly and through its wrapper.

1. Run: `pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1`
2. Run the wrapper, which starts the validator with a minimal, fixed
   environment (read `tooling/ci/validate-docs.sh` first if you want):
   `bash tooling/ci/validate-docs.sh`
3. Call `noop` with the message
   `direct: <passed or failed>, wrapper: <passed or failed>`.

Don't change any files or run anything else.