---
name: Pwsh sandbox diagnostics c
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
  bash: ["git:*", "python3:*", "python:*", "pwsh:*", "bash:*", "ls:*", "PSModuleAnalysisCachePath=*", "XDG_CACHE_HOME=*"]
safe-outputs:
  report-failure-as-issue: false
  noop:
    report-as-issue: false
---

# Pwsh sandbox diagnostics

The repository's documentation validator fails in some runs of this workflow
with "The term 'Split-Path' is not recognized". One suspect is PowerShell's
shared cache in `~/.cache/powershell`, which another PowerShell process may be
writing at the same time. PowerShell lets a process use its own cache
location through `PSModuleAnalysisCachePath` or `XDG_CACHE_HOME`.

Run each command once, one tool call each, in this order:

1. `ls -la --time-style=+%T ~/.cache/powershell`
2. `pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1`
3. `PSModuleAnalysisCachePath=/tmp/gh-aw/agent/psmac pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1`
4. `XDG_CACHE_HOME=/tmp/gh-aw/agent/pscache pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1`
5. `ls -la --time-style=+%T ~/.cache/powershell`

These settings only change where PowerShell keeps its cache for that one
process. Don't change any files or run anything else. Then call `noop` with
the message `diagnostics done`.