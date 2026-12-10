---
name: speckit-agentic-pr
description: Open or refresh the feature pull request and its status block
compatibility: Requires spec-kit project structure with .specify/ directory
metadata:
  author: PerfectThymeTech/copilot-north-star
  source: extension:agentic
  version: 1.3.1
---

# Agentic Pr Skill

# Sync the feature pull request

## User Input

```text
$ARGUMENTS
```

## Goal

Keep exactly one pull request per feature. It links the issue, shows the gate
ledger and any open questions, and leaves draft state only when every gate
has passed. The pull request is the place people track progress and answer
questions from any device.

## Steps

1. Run `.specify/extensions/agentic/scripts/bash/resolve-feature.sh --json` from the repository root and parse `FEATURE_DIR`, `ISSUE`,
   and `BRANCH`. Read `<FEATURE_DIR>/spec.md` for the feature title and a one
   to three sentence summary.

2. Build the status block:

   ```markdown
   <!-- sdd-status:start -->
   ### SDD status
   <output of: python3 .specify/extensions/agentic/scripts/python/gates.py status --feature-dir <FEATURE_DIR>>

   Artifacts: [spec](<BLOB>/<FEATURE_DIR>/spec.md) · [plan](<BLOB>/<FEATURE_DIR>/plan.md) · [tasks](<BLOB>/<FEATURE_DIR>/tasks.md) · [gates](<BLOB>/<FEATURE_DIR>/gates.md) · [questions](<BLOB>/<FEATURE_DIR>/questions.md)

   <If questions are open: list "Q<n>: <question> (recommended: <option>)" lines and the answer instructions>
   <!-- sdd-status:end -->
   ```

   Link only to artifacts that exist. Links must be absolute, because a
   relative link in a pull request description resolves against the pull
   request's page: `<BLOB>` is `https://github.com/<owner>/<repo>/blob/<HEAD_SHA>`,
   where `<owner>/<repo>` comes from `git remote get-url origin` (without
   `.git` or credentials), `<HEAD_SHA>` is `git rev-parse HEAD` once your
   changes are committed (the links work once that commit is pushed in step
   4), and `<FEATURE_DIR>` is the repository-relative path with forward
   slashes. The `SDD gates` check also rewrites this block from the ledger on
   every run, with the same links (`tooling/ci/status_block.py`), so it
   catches up even if a session ends before this step.

3. Build or refresh the pull request body. Keep what people wrote outside the
   `sdd-status` markers, but refresh the **Summary** so it describes the pull
   request as it is now (for example, once implementation lands, not "specify
   stage only"). A new body starts from the repository's pull request
   template, `.github/pull_request_template.md`, when it exists. Keep its
   headings, HTML comments, and checklist in order, and fill every section it
   asks for. In this repository that includes the **Constitution check**: one
   line per core principle and the engineering projects line, taken from
   `plan.md`'s constitution check and the feature's changes. Put
   `Closes #<ISSUE>` first, the summary under **Summary**, and the status
   block between the template's `sdd-status` markers, then add the
   **How to continue from any device** section at the end. Without a
   template, use this layout:

   ```markdown
   Closes #<ISSUE>

   ## Summary
   <1-3 sentences from spec.md>

   <status block>

   ## How to continue from any device
   - Answer open questions: add one PR comment that starts with `@copilot`, such as `@copilot Q1: B, Q2: yes`.
   - Continue after a pause (the status block shows ⏸️ **Paused**): comment `@copilot continue`. Each session takes one phase of tasks, or stops early to stay within its time limit. With automatic continuation on, the status block shows 🔁 instead and the next session starts by itself.
   - Resume interactively: open the agent session from the Agents tab, GitHub Mobile, or the Copilot app, or run `/speckit-agentic-start <ISSUE>` in an IDE or CLI checkout.
   ```

4. Apply the body, depending on where you run:
   - **Copilot cloud agent** (GitHub created your `copilot/*` branch and pull
     request): don't call `gh`. Put the body in the pull request description
     with your normal progress reporting, and use a Conventional Commit title,
     `<type>(<scope>): <feature summary>` (for example
     `docs(governance): add Cowork approval tiers`).
   - **Workstation or Codespace** with an authenticated `gh`: push the branch
     (`git push -u origin HEAD`). Run `gh pr view --json number,isDraft`. If
     there is no pull request, create one with
     `gh pr create --draft --title "<type>(<scope>): <feature summary>" --body-file <tmpfile>`.
     Otherwise, update it with `gh pr edit --body-file <tmpfile>`.
   - **No GitHub access**: print the body and ask the human to paste it.

5. **Readiness.** Run
   `python3 .specify/extensions/agentic/scripts/python/gates.py check --feature-dir <FEATURE_DIR> --require merge`.
   - If the check passes, move the pull request out of draft. Use
     `gh pr ready` on a workstation. In a cloud agent session, finish the
     session and tell the human to select **Ready for review** if the pull
     request is still a draft. Moving out of draft triggers Copilot code
     review and the spec-conformance reviewer.
   - If the check fails, keep the pull request in draft and list the failing
     items in the status block.

6. Report the pull request URL and its draft state.
