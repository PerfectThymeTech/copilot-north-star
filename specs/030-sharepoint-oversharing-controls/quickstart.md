# Validation guide

After approval and implementation, use PowerShell 7 and a Markdown viewer
with Mermaid and SVG support. From the repository root run:

```powershell
pwsh -File tools/validate-docs.ps1
```

Expect exit 0, no failures or new warnings. During implementation, test
each check locally by omitting an entry: a control for O1, a rationale or
revalidation entry for O2, and a branch mapping for O3. Confirm each check
fails, restore the entry and rerun before committing. No tenant, credentials or live
PowerShell administration commands are needed.

For O3, also insert `T -.-> F` on a new line in D-05-23 while leaving all
existing branches and mappings intact. Expect an unsupported-statement failure.
Use one labeled `-->` edge per line; remove the test edge before committing.

## Acceptance walkthrough

Use only sample data. Record the observed outcome against each scenario.

1. **Security and compliance reviewer (US1, SC-001–005).** Follow the wave
   link to the register. Compare a Confidential file exposed through each
   broad grant (high) with an unintended named recipient (medium), confirmed
   unlabeled broad access (low) and unknown label without E5 (medium gap).
   The gap can close with owner and due date if all other conditions pass;
   missing assignments or any pending owner review block closure.
2. **Reviewer (US1).** At day 30 use fresh activity and dated current checks
   of permissions and links, then reconcile at the next eligible run.
   Day 31 evidence or a pre-fix snapshot alone is insufficient. Confirm DSPM
   export before custom results expire. Migrate an existing RSS tenant only
   after fixes or effective RCD; never recommend enabling RSS.
3. **Site owner and platform owner (US2, SC-003–004).** Start at least 20
   business days ahead. At 10 unanswered days escalate for five; escalate
   ownerless sites immediately. For discovery only, check the runbook cites
   both RCD sources. A recently accessed file still found in organization-wide
   search or Copilot discovery means no coverage, even with RCD enabled.
   Summarizing an already open file doesn't test propagation.
   For a delayed large site or actual access restriction, verify the group
   and stopgap RAC. No verified group or no effect means no coverage.
   A restriction doesn't complete the review.
4. **Reviewer (US1–2).** Compare permanent RAC with annual group review
   against stopgap RAC and RCD. Reject a 91-day exception. Check council
   review at least 20 business days before expiry, separate renewal record,
   lapse with restriction retained and next wave blocked, and removal only
   after a verified fix. For OneDrive after 10 unanswered business days,
   confirm manager escalation, direct removal of the broad link, verification
   of remaining grants and cleanup of administrative access, not RAC.
5. **Platform owner (US3, SC-001–002).** Compare all six settings with
   FR-006, including guest extension versus disabled Anyone links. Check
   simulation before each pilot, active enforcement after three unanswered
   notices, one owner versus none, six months inactive plus six read-only,
   Archive unavailable and annual attestation. Check all FR-011 settings
   and distinguish extra licensing. Each value needs one reason, trade-off
   and approved deviation path, not a menu.
6. **Documentation maintainer (SC-006–007).** Check [table and diagram
   contracts](contracts/baseline.md), unique neutral branches, readable
   grayscale renderings, registered icons, source dates and matching runbook
   steps. Follow links from sections 04, 05, 10 and EP-01. Verify the old
   deferral is resolved, records are synthetic, and decision, sources,
   glossary, traceability and revalidation agree.
