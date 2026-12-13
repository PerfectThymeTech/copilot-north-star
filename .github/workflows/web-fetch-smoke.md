---
name: Web fetch smoke test
description: Throwaway check of review triage's network allowlist and web-fetch on a runner (never merged).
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
network:
  allowed:
    - defaults
    - learn.microsoft.com
    - github.com
    - gitlab.com
    - bitbucket.org
    - atlassian.net
    - linear.app
    - notion.so
    - notion.site
    - docs.google.com
    - stackoverflow.com
    - stackexchange.com
tools:
  web-fetch:
safe-outputs:
  noop:
---

# Web fetch smoke test

This run checks the workflow's network allowlist. Call the `web_fetch` tool
once for each URL below, in order, with `max_length` 300. Don't retry and
don't use any other tool to fetch.

1. https://learn.microsoft.com/en-us/microsoft-365/copilot/microsoft-365-copilot-overview
2. https://learn.microsoft.com/en-us/copilot/microsoft-365/microsoft-365-copilot-overview
3. https://example.com/
4. https://github.com/github/gh-aw/releases/download/v1.4.8/checksums.txt

Then call `noop` with one line per URL: the number, `OK` or `FAILED`, and
the first 80 characters of the result or the error.