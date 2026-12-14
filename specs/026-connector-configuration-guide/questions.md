---
feature: 026-connector-configuration-guide
gate: clarify
round: 2
status: open
---

# Open questions: clarify round 2

The [five round 1 decisions](./spec.md#clarifications) are recorded. This
question concerns the evidence needed for rollout, not who approves access.
Reply on PR #52 with `@copilot Q1: A` or `@copilot Q1: B`, or answer in a
live session. This security decision can't be deferred.

## Q1: Testing an approved "Everyone" connection

**Question:** When every employee may read every indexed item, what should the reviewer require instead of testing that one employee can find an item and another cannot? (FR-006, FR-009, SC-004)

Why it matters: ["Visible to everyone" grants organization-wide access](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/manage-access-permissions) [S-331], so two successful searches cannot prove that the connector checks each user's source permissions.

**Recommended:** Option A: test what the connection includes. Keep the two-user permission test mandatory for connections that enforce source permissions, and never record a skipped test as passed.

| Option | Description |
| --- | --- |
| A | Check the indexed scope against the data owner's written confirmation and the reviewer's approval. Verify an included public item is returned and a known, non-sensitive test item outside that scope is neither indexed nor returned. Mark source identity mapping and per-user trimming not applicable for this exception. Block rollout if the scope cannot be verified. |
| B | Require the two-user permission test for every pilot connection. If it cannot be demonstrated, hold the connection out of the pilot even with an approved "Everyone" decision. |
| Short | Provide a different test in five words or fewer. |
