---
feature: 028-identity-baseline
gate: analyze
round: 1
status: open
---

# Open questions: analyze pass 1

Answer on [PR #53](https://github.com/PerfectThymeTech/copilot-north-star/pull/53)
with one comment such as `@copilot Q1: A`, or answer in a live session.
This resolves a finding, not approval to implement. The [three rounds of
clarification](spec.md#clarifications) are recorded in the spec.

## Q1: High user risk for passwordless and external users

**Question:** How should the baseline handle High user risk for people who sign in without a password or whose account belongs to another organization? (I1, HIGH)

Why it matters: FR-003(b) requires a secure password change for all users, but [Microsoft's risk remediation](https://learn.microsoft.com/en-us/entra/id-protection/concept-identity-protection-policies#require-risk-remediation-control) can require reauthentication instead for passwordless users and doesn't support guests or external users.

**Recommended:** Option A - Keep protection for all users without requiring a password change where it cannot work. The extra policy lets [guests resolve risk in their home organization](https://learn.microsoft.com/en-us/entra/id-protection/concept-identity-protection-b2b).

| Option | Description |
| --- | --- |
| A | Amend FR-003(b) and FR-008: for internal users require risk remediation with MFA strength and *Every time*. Describe secure password change for password compromise and session revocation with reauthentication for passwordless risk. Separately block guests and external users at High user risk until resolved. Update the plan, model, contract, T003 and V1 for nine policy rows and test both scopes. |
| B | Amend FR-003(b) and FR-008 to block all High-risk users until risk is resolved. Keep eight rows, specify the recovery path and test it in T003 and V1. This loses in-session self-remediation. |
| Short | Your own resolution (10 words or fewer). |

Both options retain the emergency-account exclusion, all resources, Foundation
report-only, enforcement from Controlled pilot and the separate sign-in risk
policy. Neither changes the E3 fallbacks or agent policies.
