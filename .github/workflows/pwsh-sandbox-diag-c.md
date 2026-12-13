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
  model: claude-haiku-5.5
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

Run this one command with your shell tool, exactly once, and don't run
anything else:

pwsh -NoProfile -NonInteractive -File diag/pwsh-drives.ps1

It's a read-only PowerShell diagnostic of PowerShell's own drive table. Then
call `noop` with the message `diagnostics done`.