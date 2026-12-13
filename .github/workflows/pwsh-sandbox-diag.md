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

Run each of these commands with your shell tool, one tool call per command,
exactly as written and in this order. Don't change, combine, or retry them,
and don't run anything else. Some may fail; that's expected, so continue
with the next one.

1. pwsh -File tools/validate-docs.ps1
2. pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1
3. pwsh -NoProfile -Command '"PWD=$PWD"; "HOME=$HOME"; "PSModulePath=$env:PSModulePath"; "CurDir=$([IO.Directory]::GetCurrentDirectory())"; (Get-PSDrive -PSProvider FileSystem | ForEach-Object { "drive=[$($_.Name)] root=[$($_.Root)] cur=[$($_.CurrentLocation)]" })'
4. bash diag/pwsh-sandbox.sh
5. bash -c 'pwd; echo "PS=$PSModulePath"; ls -la /opt/microsoft/powershell/7/profile.ps1 "$HOME/.config/powershell" "$XDG_CONFIG_HOME/powershell" 2>&1; head -30 /opt/microsoft/powershell/7/profile.ps1 2>&1'

Then call `noop` with the message `diagnostics done`.