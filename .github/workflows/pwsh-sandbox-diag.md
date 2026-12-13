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
workflow's shell. Your very first action, before reading any file or using
any other tool, is to run it with your shell tool:

pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1

Then run it once more the same way, and call `noop` with the message
`validator first run: <passed or failed>, second run: <passed or failed>`.
Don't change any files or run anything else.