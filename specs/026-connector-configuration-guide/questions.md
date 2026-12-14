---
feature: 026-connector-configuration-guide
gate: analyze
round: 1
status: open
---

# Open questions: analyze pass 1

Both [clarification rounds](./spec.md#clarifications) are complete. The
[round 2 answer](https://github.com/PerfectThymeTech/copilot-north-star/pull/52#issuecomment-7714376307)
requires separate index and result evidence for approved "Everyone" connections.
That decision stands.

Reply on PR #52 in one comment, for example `@copilot Q1: A, Q2: A, Q3: A`,
or answer in a live session. These answers resolve findings, not approval
to implement. No risks have been accepted.

## Q1: Sensitive result fields

**Question:** May a reviewer ever approve showing a sensitive source field in search results? (A1, HIGH)

Why it matters: FR-004 lists this as an approvable exception, while FR-005 and the sensitive-property edge case say only non-sensitive fields are retrievable.

**Recommended:** Option A: keep sensitive fields out of results even when source permissions allow access to the item. Field retrieval is separate from item visibility.

| Option | Description |
| --- | --- |
| A | In FR-004 remove sensitive retrieval as an exception. Keep FR-005, require a non-sensitive substitute or omit the field, and test that rule in V1. |
| B | Amend FR-005 and the edge case to permit a documented, time-limited exception only on source-trimmed connections after classification review and security and compliance approval. Test expiry and reject the exception for "Everyone". |
| Short | Give another resolution in ten words or fewer. |

## Q2: Roles for different admin actions

**Question:** How should the guide distinguish the administrator who deploys a synced connection from those who manage federated availability and Cowork plugins? (I1, HIGH)

Why it matters: user story 1 names AI Administrator for setup, but [Microsoft's action-specific instructions](./research.md#deploy-by-action-not-one-role-for-all-actions-fr-002-fr-005-fr-011013) name different roles for these controls.

**Recommended:** Option A: keep one responsible platform owner but name the least-privileged documented role for each action. Avoid granting broader access to resolve a documentation mismatch.

| Option | Description |
| --- | --- |
| A | Qualify user story 1 and FR-002: AI Administrator for synced deployment, Search Administrator for prebuilt federated availability, and the Copilot administrator named in S-126 for Cowork plugin deployment. Check effective rights before proceeding. |
| B | Limit the AI Administrator walkthrough to synced setup. Use separate role-specific handoff checklists for the other two actions, with the same documented roles and shared validation requirements. |
| Short | Give another resolution in ten words or fewer. |

## Q3: Licensing prerequisite

**Question:** How should the guide prevent a pay-as-you-go tenant from planning an unsupported connector pilot? (I2, HIGH)

Why it matters: the spec's licensing assumption suggests pay-as-you-go covers connector grounding, but the [Microsoft licensing matrix](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/prerequisites#licensing) limits it to synced use in agents, not Copilot grounding or federation.

**Recommended:** Option A: put the eligibility check before source selection and leave the full licensing matrix in section 03 and S-330.

| Option | Description |
| --- | --- |
| A | Correct Assumptions and require a dated FR-002 prerequisite distinguishing synced search, synced agent use, Copilot grounding and federation. Verify eligibility for the intended experience in V1. |
| B | Remove the inaccurate assumption and require documented eligibility against S-330 and section 03 for each audience before setup, without repeating the licensing distinctions in the guide. |
| Short | Give another resolution in ten words or fewer. |
