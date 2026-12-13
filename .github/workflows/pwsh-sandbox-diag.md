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

This run debugs why PowerShell can't load its built-in modules when this
workflow's agent runs `pwsh` (the repository's documentation validator fails
with "The term 'Split-Path' is not recognized"). The script
`diag/pwsh-sandbox.sh` runs a one-line PowerShell probe (`Split-Path` and
the current location) under a few variations, such as a clean environment or
without `LD_PRELOAD`, to find which one fails. It prints no environment values.

1. Read `diag/pwsh-sandbox.sh` if you want to check it.
2. Run it once with your shell tool: `bash diag/pwsh-sandbox.sh`
3. Don't run anything else, even if the output shows errors: the errors are
   what this run collects.
4. Call `noop` with the message `diagnostics done`.