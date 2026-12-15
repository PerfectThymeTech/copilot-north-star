# Validation guide: Agent 365 settings baseline

Run from the repository root with PowerShell 7. No tenant, sign-in or live
agent changes are needed. Use invented examples, never customer records.

```powershell
pwsh -File tools/validate-docs.ps1
git diff --check
```

Expect exit 0 after implementation. In a disposable copy of the documentation
and validator under a temporary directory, use the validator's `-Root` option.
Revert each mutation before the next. Remove a policy row (A1), duplicate a
rationale key (A2), then remove a date and a revalidation checkbox separately
(A3). Leave one separator cell blank in the Settings table without changing
the column count (A1 must flag the Settings heading). Add an extra action
A11 (A1). Remove R20 from Roles, Rationale and
Permissions and remove its checklist entry in the same mutation: A1 must
still report R20 missing. Repeat separately with R15, R16 and R17. Add an
optional specialist R21 by copying a specialist's entries at all four locations
under the new key; expect a pass. Try an *Unverified* license and status
on one key with the evidence required by the contract. Expect a pass, then
remove the tenant check, fallback or one field's checklist mention separately
(A3). Each failure must identify the key. The untouched copy must pass.

## Platform owner — US1 (SC-001, SC-002, SC-004, SC-005, SC-007)

1. Compare all seven S-087 entries with the 13 settings rows, including all
   five rules. For each key across **all** tables check date, status, source,
   license, path, Microsoft default, role, stage and tier. Follow its rationale
   and revalidation entry. For an unconfirmed license or status, trace the
   dated sources, tenant check and safe fallback. Reject guesses and option
   lists without a decision.
2. At Foundation, include a designated maker in the platform test group.
   Neither a licensed nor an unlicensed maker outside it can open or create
   agents. Check the roadmap overview and capability table against S04:
   pilot groups, approved Production wave groups, then All users at Scale
   unless an external-publisher exception is active. Simulate the
   [Production billing scope test](../../docs/10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-pay-as-you-go-billing-scope):
   with showback and reclamation running, give billing-eligible test accounts
   the same test-agent assignment. An approved wave user can run the metered
   agent and out-of-wave users, including one without the Copilot add-on,
   cannot. If an excluded user succeeds, the approved user fails, or evidence
   is missing, retain wave-scoped billing or hold expansion if that scope
   can't be enforced.
3. For an external-publisher exception, compare a vetted agent with an
   unreviewed one. Require evidence that the group can install and use the
   former but cannot install or use the latter. Missing or failed evidence
   keeps the category off. If the test passes, check council approval, expiry,
   group access even at Scale, weekly review and blocking of unreviewed agents.
   Never use a blocked Microsoft agent request as a third-party bypass.
4. Verify feedback goes to no developers at Foundation, then only reviewed
   internal agents by default. Sharing links to section 10 at Foundation,
   then maker enablement in section 06, and names
   the direct-sharing limitation. With 42 units verify the tag budget and
   the exact unit in the catalog after grouping and remapping.

## Security reviewer — US2 (SC-002, SC-003, SC-004)

Compare all 12 default and three custom policies with S-088 and each keyed
prerequisite. Check portal, role, license, status, tier and fallback. Try
Low, Medium and High with E7, Agent 365 plus Entra P1, and neither advanced
license. Verify setup before Medium/High publication, independent Entra
controls at High and monthly manual review plus section 05 safeguards without
premium licensing. For High, remove a required license, omit Entra
authentication, then omit runtime evidence for Conditional Access or access
packages in separate examples. Each must hold publication, even after a
manual review. Then let P13 and P14 both pass for a licensed High agent, but
leave the preview P04 report as the only identity-risk safeguard. Repeat
with only preview P12 hunting evidence. Both cases must still hold. For P05,
use an in-scope agent with an unverified external path: require a verified
denial and record the narrower scope, or hold Medium/High if that path is
required or the denial can't be demonstrated. Reject any assumption that a
template edit applies retroactively.

## AI council — US3 (SC-001, SC-004, SC-006, SC-007)

1. Walk all four requests and exactly A01–A10 against S-082, S-086 and the
   requests page. Check export is in the procedure, not an eleventh action,
   and distinguish soft deletion from permanent deletion when checking
   restore. Compare role permissions to S-089. Trace a routine pin,
   a scope change, an immediate incident block and subsequent restore. Verify
   distinct approver and executor, AI Reader activation and specialist access.
2. Simulate loss on day 0, temporary assignment on day 7, reviews on days 28
   and 35. An active unresolved agent must be manually blocked on day 30,
   not day 35. Repeat without rules. A permanent assignment on day 29 avoids
   the block. A case actually blocked on day 25 reaches its deletion decision
   on day 55, not day 60, and only if it remains unresolved. Trace both examples
   in D-04-12 (rendered and editable) and the D-04-19/D-04-20 pair. Check that
   pre-block reassignment returns to operation, planned retirement follows
   notice without ownership loss, and unsupported actions are escalated.
3. Follow the monthly procedure without another page. Compare an unfiltered
   export containing two publisher records with the same name, a missing
   owner and a mismatched tag against a catalog with one missing registry
   entry. Expect separate records, two-way comparison, no inferred zero usage,
   a named owner and due date for each finding, and a monitoring destination.
4. At the weekly S13 review, use two 31-day-old publish requests. One has
   a recorded tier rejection; the other still awaits the AI council's High-tier
   decision. Expect the AI Administrator to skip the bulk run, reject only the
   first individually and refer the second to the council without rejecting it.
   Repeat with recorded tier rejections for both: the bulk rule can now run.
   A request exactly 30 days old is outside the batch.

## Navigation and diagrams (SC-008)

Follow every inbound link in the [plan](./plan.md#repository-files-after-approval)
and the return link. Check that EP-06 still covers automation but no deferred
writing task remains. Render Mermaid and the SVG, compare the six steps,
owners and license markers in grayscale, check the product Steps list,
editable source, icons, index, decision record and component traceability.
