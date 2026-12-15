# Documented records and decisions

These are documentation fields, not a database. The [contract](contracts/baseline.md)
defines the published tables. Actual wave evidence stays in the organization's annex.

| Record and key | Fields and relationships |
|---|---|
| Control or default: stable name | One configuration row, one rationale row and one revalidation item. A setting has exactly one value per stage, or one explicitly covering all four. A sharing default also names the Microsoft default and site override limits. |
| Lifecycle policy: control name | One stage plan, scope, threshold, simulation reviewers, active action and recovery. Simulation at Foundation → repeat before each pilot wave → monthly active at Production and Scale. |
| Wave finding: wave + site or OneDrive + item + grant | Report and date, label evidence (confirmed label, confirmed unlabeled, unknown), intended and actual audience, rating, owner, due date, review status, action, dated verification, next report reconciliation. |
| Temporary exception: register ID | Finding, RCD or stopgap RAC, owner, rationale, compensating controls, AI council approval, expiry ≤90 days after approval, review date at least 20 business days before expiry, status and linked successor if renewed. Track effectiveness independently. |
| Permanent group restriction: annex ID | Site, approved group, security and compliance reviewer, site owner, verification and next group review in 12 months. No exception expiry. |
| Diagram branch: unique ID | One neutral action, one corresponding control or command row, and the runbook step it explains. |

## State transitions

1. **Assess → rate.** Apply FR-008 to the actual grant. A medium evidence
   gap is not confirmed oversharing. Medium and low records need an owner
   and due date, even if no immediate restriction is warranted.
2. **Review → act.** Pending SharePoint reviews remain open through
   escalation. Verify a permission fix or permanent restriction against the
   intended audience. If the high finding remains, apply FR-010; an
   unverified group or pending propagation cannot establish coverage.
   OneDrive follows direct link removal, not a site review or exception.
3. **Exception → renewal, lapse or closure.** A fresh approval creates a new
   record. Lapse while unfixed keeps the restriction on and blocks the next
   wave as high until fixed. After verification, remove temporary restrictions
   and record closure. Never remove permanent RAC on that schedule.
4. **Decide.** Require all owner reviews complete, high findings fixed or
   effectively covered under active approval, no unresolved lapse, and all
   medium/low assignments complete. Otherwise record a blocked wave. A
   decision doesn't cancel future reconciliation or exception review.
