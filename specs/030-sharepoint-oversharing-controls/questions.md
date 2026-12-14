---
feature: 030-sharepoint-oversharing-controls
gate: analyze
round: 1
status: open
---

# Open questions: analysis pass 1

All [three clarification rounds](spec.md#clarifications) are integrated.
These questions concern the [plan](plan.md) and [tasks](tasks.md), not
approval to implement. Reply on PR #54 in one comment starting with
`@copilot`, for example `@copilot Q1: A, Q2: B, Q3: A`, or answer in a
live session. Use a letter, `yes` for the recommendation, or your own
resolution in at most ten words. High findings require a fix.

## Q1: Publishing a complete page

**Question:** How should the tasks ensure the new page passes validation from its first commit, before the later diagram tasks? (I1, HIGH)

Why it matters: T004 creates the page but T007–T008 supply its diagrams and index rows, so [the validator](../../tools/validate-docs.ps1#L249-L250) would reject the intervening commits.

**Recommended:** Option A: Publish both valid diagrams and their index entries with the page. Later tasks can refine the examples and test branch coverage without leaving the branch broken.

| Option | Description |
| --- | --- |
| A | Move the tree, mapping, numbered product flow and diagram registrations into T004 in `tasks.md`. Keep T007 for O3 checks and T008 for visual and traceability checks. |
| B | Prepare the complete page and diagrams in the feature directory in T004–T007. In T008 publish them together, register sources and diagrams, enable O3 and remove the drafts. |
| Short | Your own resolution (10 words or fewer) |

## Q2: Required record fields

**Question:** How should the tasks identify exactly which evidence and approval fields each example must include? (C1, HIGH)

Why it matters: [The record definitions](data-model.md#documented-records-and-decisions) require fields such as the exception register ID, compensating controls, permanent restriction's annex ID, approver and site owner that T005–T007 don't explicitly map to the examples.

**Recommended:** Option A: Add the missing field references to the implementing tasks so the author can verify completeness without copying the rules into a second place.

| Option | Description |
| --- | --- |
| A | Add explicit `data-model.md` record and field citations for all remaining keys, required fields and relationships in T004–T007 and T013–T015, retaining the existing records. |
| B | Give the same fields short canonical names in `data-model.md` and use those names in each implementing task. Keep every constraint and example. |
| Short | Your own resolution (10 words or fewer) |

## Q3: Recently accessed files

**Question:** How should the baseline describe recently accessed files when Microsoft's two sources disagree about Restricted Content Discovery? (A1, HIGH)

Why it matters: [The spec's edge case](spec.md#edge-cases) follows the [license summary](https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license), but the [feature article](https://learn.microsoft.com/en-us/sharepoint/restricted-content-discovery) includes recently interacted files in the restriction and distinguishes documents already in use.

**Recommended:** Option A: Distinguish organization-wide discovery from work in an open document. Neither source says this control revokes permissions.

| Option | Description |
| --- | --- |
| A | Align the spec's facts and edge case with the feature article for discovery, note the conflicting S-092 caveat and require checking actual propagation before counting coverage. |
| B | Limit the spec to the common facts: discovery is restricted, direct access and open documents are unaffected. Label recent-file behavior unverified, cite both sources and require a tenant check before relying on it. |
| Short | Your own resolution (10 words or fewer) |
