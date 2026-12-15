---
feature: 024-agent-365-settings-baseline
gate: analyze
round: 2
status: answered
---

# Open questions: analysis pass 2

The [five pass 1 decisions](./spec.md#clarifications) are recorded. All 24
requirements, eight success criteria and 12 constrained fields still map to
the 21 tasks. One conflict remains between the weekly rule and tier approval.

Reply on [PR #51](https://github.com/PerfectThymeTech/copilot-north-star/pull/51)
with `@copilot Q1: A`, `@copilot Q1: B` or a short resolution, or answer in a
live session with `/speckit-agentic-start 24`. Implementation approval is a
separate decision after a clean pass.

## Q1: Publish requests older than 30 days

**Question:** What should the AI Administrator do when the weekly rejection rule includes a request still awaiting its tier approver? (I5, HIGH)

Why it matters: [FR-009](./spec.md#functional-requirements) calls for a weekly bulk rejection after 30 days, but FR-014 gives each decision to the tier approver. Across holidays, a High-tier request can be 31 days old and still within [section 04's 20-business-day target](../../docs/04-governance-operating-model/risk-tiers.md).

**Recommended:** Option A: Run the rule only if every affected request has a recorded rejection. This preserves the weekly review without treating age as approval to reject.

| Option | Description |
| --- | --- |
| A | In FR-009 and T006, require recorded tier rejections for the entire batch. For a mixed batch, skip the rule, apply recorded rejections individually and refer undecided requests to their tier approvers. |
| B | In FR-009 and T006, keep the weekly 30-day review but never run the bulk rule. Apply each recorded tier decision individually and refer undecided requests to their approvers. |
| Short | Your own resolution (10 words or fewer). |

For either option, align FR-014 and [T012](./tasks.md) and add a
[walkthrough](./quickstart.md) with one recorded rejection and one pending
High-tier decision. The pending request must not be rejected based on age.
