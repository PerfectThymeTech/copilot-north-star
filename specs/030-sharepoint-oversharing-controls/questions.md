---
feature: 030-sharepoint-oversharing-controls
gate: clarify
round: 3
status: open
---

# Open questions: clarify round 3

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot Q1: A, Q2: A, Q3: yes, Q4: A, Q5: B`.
- **In a live agent session**, answer in chat when the agent asks.

`yes` or `recommended` accepts the recommended option. You can also answer in
your own words in five words or fewer where a question offers *Short*. Write
`defer Qn: <reason>` to defer a low-impact clarify question; none of the
questions below can be deferred, because they affect wave closure or the
diagrams. [Clarifications](spec.md#clarifications) records rounds 1 and 2.

## Q1: High and medium findings

**Question:** When content labeled Confidential or higher reaches people outside its intended audience, which findings should be high rather than medium? (FR-008)

Why it matters: [Wave closure](../../docs/05-security-compliance-responsible-ai/oversharing-remediation.md#wave-closure-criterion) requires a fix or approved temporary control for high findings, but an owner and due date for medium and low findings.

**Recommended:** Option A: It preserves the distinction between organization-wide exposure and a link shared with a specific group. Broad access to confirmed unlabeled content stays low under either option.

| Option | Description |
| --- | --- |
| A | High for *Everyone*, *Everyone except external users*, organization-wide links or *Anyone* links. Medium for unintended named users or groups. |
| B | High for every unintended recipient of Confidential or higher content, even a single named user. No medium rating for these findings. |
| Short | Provide a different short answer (<=5 words) |

## Q2: Missing label evidence

**Question:** If the sensitivity label report is unavailable and the owner can't confirm a broadly shared file's label, can the wave close? (FR-008)

Why it matters: A missing E5 report doesn't show that a file is unlabeled.

**Recommended:** Option A: Check the affected files directly before deciding. This preserves the label-only threshold without treating a gap in evidence as low risk.

| Option | Description |
| --- | --- |
| A | No. The owner checks the files and supplies evidence to the reviewer. If the label remains unknown, keep the assessment incomplete until verified or the broad access is removed. |
| B | Yes, if all other closure criteria pass. Record the unknown label as a medium evidence gap with an owner and due date, not as a confirmed oversharing finding. |
| Short | Provide a different short answer (<=5 words) |

## Q3: Evidence between report runs

**Question:** If another wave or a permission fix falls inside a report's 30-day rerun interval, what evidence may the reviewer accept before the next run? (FR-012)

Why it matters: A previous permissions snapshot can't prove a later fix, and waiting for a new one can delay the wave.

**Recommended:** Option A: Verify the affected permissions directly and reconcile them with the next report. This avoids relying on a stale snapshot without forcing waves a month apart.

| Option | Description |
| --- | --- |
| A | Use the latest assessment and snapshot (at most 30 days old) with fresh activity reports. Accept dated checks of current permissions and links for each fix, then rerun at the first opportunity. |
| B | Require a fresh assessment and snapshot for each wave and a new report after a fix. Wait for the next eligible run before counting the fix or removing a temporary control. |
| Short | Provide a different short answer (<=5 words) |

## Q4: Temporary restrictions on SharePoint sites

**Question:** When a site can't be fixed in time, when should the platform owner temporarily limit who can open it instead of hiding it from organization-wide search and Copilot? (FR-010)

Why it matters: Restricted Content Discovery (RCD) doesn't change permissions and can take over a week on sites with more than 500,000 items, while the minimum review and escalation schedule leaves only five business days.

**Recommended:** Option A: Use temporary Restricted Access Control (RAC) when actual access must be narrowed or RCD can't take effect in time, provided the reviewer can confirm the allowed group.

| Option | Description |
| --- | --- |
| A | Prefer RCD for discovery alone. Use stopgap RAC for a verified group when access must be narrowed or RCD won't be effective by the decision. |
| B | Use stopgap RAC only when access must be narrowed. If RCD is slow, delay the wave rather than changing who can open the site. |
| Short | Provide a different short answer (<=5 words) |

Both options keep the approved exception and 90-day cap, require verification
before counting a restriction, and leave incomplete owner reviews blocking
the wave. Neither changes permanent RAC or the OneDrive procedure.

## Q5: Branch labels in the decision tree

**Question:** Where should each branch's SharePoint control or command appear so the generic decision tree stays vendor-neutral? (FR-013)

Why it matters: Round 1 calls for a control or command per branch, while [principle II](../../.specify/memory/constitution.md#ii-visual-first-communication-non-negotiable) requires neutral labels in the generic diagram.

**Recommended:** Option A: Put a keyed mapping immediately below the tree so administrators can find each command without switching diagrams.

| Option | Description |
| --- | --- |
| A | Use neutral action labels and branch IDs in the tree. Match each ID to the SharePoint control or command in an adjacent table. |
| B | Use neutral labels and shared step numbers in the tree. Put the matching control or command on each numbered product-specific step and in the runbook, without a separate table. |
| Short | Provide a different short answer (<=5 words) |
