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

The repository's documentation validator fails in this workflow's shell with
"The term 'Split-Path' is not recognized", and paths such as `/home/...` turn
into `/:/ome/...`. Help find out why. `diag/pwsh-state.ps1` is a short,
read-only PowerShell script that prints PowerShell's own state (version,
startup errors, drives, current location, module paths) using only the engine
API, so it works even when modules don't load.

1. Read `diag/pwsh-state.ps1` if you want to check it.
2. Run: `pwsh -NoProfile -NonInteractive -File diag/pwsh-state.ps1`
3. Run: `pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1`
4. Don't change any files or run anything else. Then call `noop` with the
   message `diagnostics done`.