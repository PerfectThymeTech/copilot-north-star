---
name: Pwsh sandbox diagnostics b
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

The repository's documentation validator fails in some runs of this workflow
with "The term 'Split-Path' is not recognized". `diag/pwsh-probe.ps1` is a
short, read-only PowerShell script that reports whether PowerShell finds
`Split-Path`, the .NET runtime and CPU instruction-set support, startup
errors, PowerShell's own drives, and a few string operations.

Run each command once, one tool call each, in this order:

1. `pwsh -NoProfile -NonInteractive -File diag/pwsh-probe.ps1`
2. `DOTNET_EnableAVX512F=0 pwsh -NoProfile -NonInteractive -File diag/pwsh-probe.ps1`
3. `DOTNET_TieredCompilation=0 pwsh -NoProfile -NonInteractive -File diag/pwsh-probe.ps1`
4. `pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1`
5. `DOTNET_EnableAVX512F=0 pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1`

The two `DOTNET_` settings only change how .NET compiles code for this one
process. Don't change any files or run anything else. Then call `noop` with
the message `diagnostics done`.