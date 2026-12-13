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

Your only task is to run one command with your shell tool, exactly once:

bash diag/pwsh-sandbox.sh

Don't read files, and don't run any other command first or afterwards, even
if the output shows errors: the errors are what this run collects. Then call
`noop` with the message `diagnostics done`.