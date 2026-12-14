---
feature: 024-agent-365-settings-baseline
gate: analyze
round: 1
status: answered
---

# Open questions: analysis pass 1

Both [clarification rounds](./spec.md#clarifications) are recorded. This pass
compared the [spec](./spec.md), [plan](./plan.md), [research](./research.md),
[model](./data-model.md), [contract](./contracts/baseline.md), [walkthroughs](./quickstart.md)
and [tasks](./tasks.md) against the constitution and existing guidance.
All 24 requirements and eight success criteria map to the 21 tasks. All 12
constrained fields have implementing tasks. Five findings need decisions.

Answer in one [PR #51](https://github.com/PerfectThymeTech/copilot-north-star/pull/51)
comment, for example `@copilot Q1: A, Q2: yes, Q3: B, Q4: A, Q5: A`, or in
a live session with `/speckit-agentic-start 24`. Use a letter, `yes` for the
recommendation, or your own resolution in ten words or fewer. Implementation
approval is a separate decision after a clean pass.

## Q1: Foundation access

**Question:** Which makers should have agent access at Foundation? (I1, HIGH)

Why it matters: FR-008 includes makers, but [section 10](../../docs/10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement) tests that nobody outside the platform test group can use or create agents and sets broad sharing to *No users*.

**Recommended:** Option A: Include only makers assigned to the platform test group. This preserves the existing test and keeps general access closed.

| Option | Description |
| --- | --- |
| A | Clarify FR-008 and T005/T008: platform testers only, including designated maker testers. In FR-006 link Foundation sharing to section 10 and later stages to section 06. Keep the licensed and unlicensed negative tests. |
| B | Amend FR-008 to exclude makers until Controlled pilot. Limit Foundation to platform staff testing access; keep the same sharing and negative tests. |
| Short | Your own resolution (10 words or fewer). |

## Q2: Vendor review before first use

**Question:** What must the AI council verify before enabling external publishers for a group? (I2, HIGH)

Why it matters: FR-007 requires vendor review before use, but a weekly check can find unreviewed agents only after they become available, and [Learn](./research.md#access-and-feedback-fr-007-fr-008-fr-012-fr-013-fr-020) doesn't establish a per-agent bypass.

**Recommended:** Option A: Require a test showing unreviewed agents remain inaccessible. Keep external publishers off if that cannot be demonstrated.

| Option | Description |
| --- | --- |
| A | Add a precondition to FR-007, T005 and the platform-owner walkthrough: verify that only reviewed agents can be installed and used by the exception group. Retain council approval, expiry, group scope, weekly review and blocking. |
| B | Remove the category-wide exception from FR-007. Keep the category off until Microsoft documents a supported path for individual vetted agents. |
| Short | Your own resolution (10 words or fewer). |

## Q3: High-tier publication

**Question:** May a High-tier agent go live if a required Entra control is unavailable or cannot be verified at runtime? (A1, HIGH)

Why it matters: FR-011 requires Conditional Access and access packages, but monthly review cannot enforce access and an assigned policy may not apply if the agent doesn't authenticate with its Entra identity.

**Recommended:** Option A: Hold High-tier publication until the required controls are verified. Keep manual review for inventory and follow-up, not as proof of enforcement.

| Option | Description |
| --- | --- |
| A | Update FR-011, the policy prerequisites and T010 to require evidence of licensing and effective controls before High publication. Test the unavailable-license and missing-authentication paths in the security walkthrough. |
| B | Allow an equivalent, tested non-preview control only through a time-limited AI council exception after security and compliance review. Require documented evidence of equivalent enforcement; otherwise hold publication. |
| Short | Your own resolution (10 words or fewer). |

## Q4: Unverified license or release status

**Question:** What should a row say when Microsoft doesn't confirm the license or release status of a setting? (I3, HIGH)

Why it matters: FR-003 and FR-021 require definite labels, but S-081 doesn't itemize every setting and the contract prohibits inferring general availability from silence.

**Recommended:** Option A: Keep the row actionable with a dated “unverified” label, a verification step and a safe fallback rather than guessing.

| Option | Description |
| --- | --- |
| A | Extend FR-003, FR-021, SC-004, the evidence contract and T001/T003/T019. Require the sources checked, date, tenant verification step, fallback and revalidation item for each unsupported claim. Never rely on it alone for High. |
| B | Retain the current labels. Require additional official evidence in T001 and block completion of the baseline until every classification is verified. |
| Short | Your own resolution (10 words or fewer). |

## Q5: Registry action coverage

**Question:** Should the register cover the ten governance actions named in FR-002 or every action Microsoft lists? (I4, HIGH)

Why it matters: SC-001 says every action, while the model and validator target A01–A10 and [S-086](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions) also lists actions such as permanent deletion, adding owners and starting or stopping Foundry infrastructure.

**Recommended:** Option A: Use the ten named actions as the acceptance scope. Explain related operations and limitations without expanding into infrastructure management.

| Option | Description |
| --- | --- |
| A | Align FR-002, SC-001, US3 and T012 to the ten actions in the model. Keep export in the runbook and mention related operations where they affect scope or reversibility. |
| B | Broaden the inventory to all documented agent governance actions in S-082 and S-086. Extend the model, checks, approval matrix, role coverage and walkthroughs, including product-specific prerequisites. |
| Short | Your own resolution (10 words or fewer). |
