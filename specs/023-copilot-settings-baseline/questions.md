---
feature: 023-copilot-settings-baseline
gate: analyze
round: 1
status: answered
---

# Open questions: analyze round 1

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot Q1: A, Q2: A, Q3: recommended, Q4: A, accept Q5: <reason>`.
- **In a live agent session**, answer in chat when the agent asks.

`yes` or `recommended` accepts the recommended option. You can also answer in
your own words in ten words or fewer. Write `accept Qn: <reason>` to accept a
MEDIUM or LOW finding as a known risk.

Analyze pass 1 compared `spec.md`, `plan.md`, `tasks.md`, `data-model.md`,
`contracts/`, and the constitution. Every FR and SC has at least one task
(17 of 17 FRs, 6 of 6 SCs). There are no constitution conflicts and no
CRITICAL findings. Plan research changed none of the values adopted in clarify
(FR-009, research R3); it only adds realization details. Q4 lists them.

Answers that change `spec.md` (Q1 option A, Q3 option A) reopen clarify for a
quick confirmation, then plan, tasks, and analyze run again on the updated
spec.

## Q1: Rows that stay Off at every stage

**Question:** How should the register classify rows whose North Star value is Off at every stage: *Microsoft Copilot self-service purchases* (Do not allow), *Copilot diagnostics logs* (no standing submissions; one per support case after review), and *People Skills in Microsoft Copilot* (setup not completed until the section 09 privacy review)? (U1, HIGH; FR-012, data-model.md Value class)

Why it matters: FR-012 fixes five value classes, and none fits a decided, permanent Off. "Off until evaluated" requires a later stage to name a value, which these rows never do. Validator check R3 fails on any other tag, so two contract rows still read "open (R4.1)".

**Recommended:** Option A: A decided Off is a real North Star choice that's different from "not yet evaluated". A separate tag lets a gate reviewer tell "we chose no" from "we haven't decided", and People Skills keeps its review-driven meaning without a new rule.

| Option | Description |
| --- | --- |
| A | Add a sixth class **Off (decided)** to FR-012 and data-model.md Value class (marker: flag shape, tag "Off"). Self-service purchases and diagnostics logs use it. People Skills stays **Off until evaluated**, and the data model notes that a row may stay Off at every stage until its named review (the section 09 privacy review) approves a deviation |
| B | No new class: all three rows use **Off until evaluated**, with the named review (cost owner consultation, support case review, privacy review) in *Deviate when*. The diagram then can't tell a decided Off from a pending one |
| C | Add **Off (decided)** and use it for all three rows, People Skills included |
| Short | Your own resolution (10 words or fewer) |

## Q2: The Purview coverage check that gates Pages, Notebooks, code previews, and Vision

**Question:** How should the register define the coverage check behind "on once Purview coverage is verified" (Pages and Notebooks, code previews) and "on after the section 11 evaluation confirms DLP and audit coverage" (Screen and camera sharing)? (A1, HIGH; FR-008, FR-011)

Why it matters: Learn documents Purview coverage for Pages and Notebooks [S-576], but says nothing for code previews (research R4.2) or Vision images and audio (R4.3). Without a defined test, nobody knows who runs it, what passes, or what the value is if it fails, so the security condition can't be checked at a gate.

**Recommended:** Option A: A named tenant test makes the condition checkable without changing any clarified value, and the fallback keeps unverified data flows off, in line with section 02.

| Option | Description |
| --- | --- |
| A | Define one **coverage test** in the rules subsection and use it in each row's *Verify* cell. The security and compliance reviewer runs it: a labeled test item, an audit search for the app (`Loop` for Pages and Notebooks), and a DLP test match. It runs in Foundation for Pages, Notebooks, and code previews, and inside the section 11 evaluation for Vision. If it fails, the row stays Off and the gap goes to *Known limitations*. Changes `contracts/register-page.md`, `data-model.md`, and T006, T009, and T010 |
| B | Same test as A, but code previews also become **Off until evaluated**, because Learn is silent on them. This changes the clarified value (clarify Q2: A) and reopens clarify |
| Short | Your own resolution (10 words or fewer) |

## Q3: Approver and deviation cells for Fixed and Linked rows

**Question:** Should SC-002 and FR-005 ("every row" has one value per stage, a deviation condition, and an approver) apply only to rows with a North Star value, with Fixed by Microsoft and Linked elsewhere rows recording "Fixed" or "Linked", approver "none", and a fixed *Deviate when* text? (I1, MEDIUM; SC-002, FR-005, data-model.md Setting row.Approver)

Why it matters: The data model allows approver "none" and "Fixed" or "Linked" stage cells for about 14 rows, so SC-002 as written can't reach 100%. A reviewer then can't tell whether those rows pass.

**Recommended:** Option A: It makes SC-002 measurable and matches FR-006 and FR-007, which already forbid Linked rows from setting a value.

| Option | Description |
| --- | --- |
| A | Amend SC-002 and FR-005 to say "every row with a North Star value". Fixed and Linked rows use approver "none" and *Deviate when* "Not applicable: Microsoft enforces it" or "Decided at the linked home" (spec change) |
| B | Keep the spec. Linked rows name the approver at their home (for example "AI council, at #24"), and Fixed rows use "Not applicable" as the approver. Changes data-model.md and validator check R6 |
| C | Accept as a known risk |
| Short | Your own resolution (10 words or fewer) |

## Q4: Roles above AI Administrator in research refinements

**Question:** Do you accept the research refinements in research R3, and should T001 also look for a narrower documented role wherever a row names Global Administrator (self-service purchases, diagnostics logs, Search and item insights)? (C1, MEDIUM; FR-003, FR-009, constitution IV)

Why it matters: FR-003 asks for the least-privileged role, and Global Administrator is the most privileged role in the tenant. Research took it from Learn's steps, which don't always list every role that can do the task. The other refinements: Frontier uses `<frontier-subset>` and excludes regulated business units; the taskbar pin uses Intune Administrator and "Pin for all devices"; People Skills "Off" means setup isn't completed; the brand kit uses `<brand-managers>`; Admin agent registry scoping links to #24.

**Recommended:** Option A: The refinements don't change any value. A recorded role check keeps the register least-privileged and costs one search per row during T001.

| Option | Description |
| --- | --- |
| A | Accept the refinements. Reword T001 to check each Global Administrator row for a narrower documented role (for example Billing Administrator for purchases). Record Global Administrator only where Learn requires it, and note the reason in the row's *Role* cell |
| B | Accept the refinements as they are, keeping Global Administrator wherever research found it |
| Short | Your own resolution (10 words or fewer) |

## Q5: Maturity assessment link missing from the plan

**Question:** Should the plan's records-and-links contract include `docs/10-roadmap-maturity/maturity-assessment.md`, which T016 edits (its "Copilot settings reviewed" mandatory control) but `contracts/records-and-links.md` and the plan's Project Structure don't list? (C2, LOW; FR-013, T016)

Why it matters: A task that edits a file the plan doesn't name can be skipped or questioned in review, and the maturity assessment is where gate reviewers look for the settings review (US2).

**Recommended:** Option A: The link serves US2 directly, and the fix is one contract row.

| Option | Description |
| --- | --- |
| A | Add the maturity assessment row to `contracts/records-and-links.md` and the plan's Project Structure. Keep T016 as it is |
| B | Drop the maturity assessment from T016 and rely on the capabilities and controls link |
| C | Accept as a known risk |
| Short | Your own resolution (10 words or fewer) |
