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

The repository's documentation validator often fails in this workflow's shell
with "The term 'Split-Path' is not recognized". `diag/pwsh-probe.ps1` is a
short, read-only PowerShell script that reports whether PowerShell can find
`Split-Path` and, if not, PowerShell's startup errors, current location,
autoload preference, and visible module count.

1. Read `diag/pwsh-probe.ps1` if you want to check it.
2. Run it three times, one tool call each:
   `pwsh -NoProfile -NonInteractive -File diag/pwsh-probe.ps1`
3. Run once: `pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1`
4. Don't change any files or run anything else. Then call `noop` with the
   message `diagnostics done`.