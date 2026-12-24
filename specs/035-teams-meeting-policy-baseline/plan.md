# Implementation Plan: Teams meeting and calling policy baseline for Copilot

**Branch**: `copilot/feature-teams-meeting-calling-policy-baseline` | **Date**: 2026-12-24 | **Spec**: [#35](spec.md)

## Summary

Add one section 05 page, `teams-meeting-policy-baseline.md`, that gives 16
Teams settings one value per population, with the reason, trade-off, deviation
rule, retention effect and group assignment. Link to it from the Copilot
settings register, compliance and privacy, and section 07. A new check in the
documentation validator keeps the register complete.

Rationale: one page lets a platform owner configure a population without
opening other pages (SC-004), and keeps a single home for a decision that
security, adoption and licensing readers all need. A validator check is worth
adding because the acceptance criteria are about completeness (every setting,
every field), which reviewers miss and a script doesn't. Rejected: extending
the Copilot settings register (it covers the Microsoft 365 admin center, and
its columns are per stage, not per population), one page per policy type
(readers would combine four pages for one population), and a JSON or script
export of the policies (it would need tenant testing that this repository
can't do). Details are in [research](research.md).

## Technical Context

- **Language and format**: GitHub Markdown, one inline Mermaid diagram and one
  editable `.drawio.svg` with uncompressed XML, as `docs/contributing.md` requires.
- **Tooling**: PowerShell 7 validator (`tools/validate-docs.ps1`), extended with
  its existing helpers. No new dependency.
- **Hosting and storage**: files in this repository; nothing is deployed and no
  data is stored.
- **Scope**: commercial cloud, 16 settings, 3 populations, 4 stages, 2 diagrams,
  1 message template. Placeholders only, no tenant data.
- **Constraints**: no page states a value twice. The custom dictionary stays in
  the Copilot settings register, and retention policy design stays with #31.
- **Unknowns**: none open. Two Learn conflicts about settings and one rollout in
  progress are shown as dated status; a third conflict, about the Activity log, has a
  fallback step; a fourth, about who can start a transcript, has a test
  ([research](research.md), R6 and R7).

## Constitution Check

Before research: pass. After design: pass. No deviation to justify.

| Principle | How the design meets it |
|---|---|
| I. Implementation-grounded | Each setting has its admin center path, PowerShell parameter, Microsoft default, role, license, dated status and source. |
| II. Visual-first | One generic and one product-specific diagram of the same path. Registered icons only. |
| III. Consistent, traceable | One home. The settings register, compliance and privacy, and section 07 link to it. Roles match the identity baseline. |
| IV. Secure and governed | Least-privileged role per setting, stated retention effects, and stricter values for regulated regions and sensitive roles. |
| V. Phased adoption | Policies are in place before each section 07 wave; Facilitator opens stage by stage; each value has a reason, trade-off and deviation rule. |

**Delivery process D1–D7**: one issue, one feature directory, one draft pull
request. Implementation waits for recorded approval. No harness files change.

**Engineering projects**: yes, a small change. Comparing tenant policies with the
register at each gate is a manual procedure, so the existing "Gate comparison of
tenant Copilot settings" row also names this page. Facilitator's dated status
there is refreshed when [S-571] is re-verified.

## Design

Flow: a platform owner reads the population rules, looks up the values table,
finds the path and command in the configuration table, assigns the policies with
the numbered steps, and confirms them before Global changes. A reviewer starts at
the matrix and the retention section. A change manager starts at the section 07
message and follows its link back.

Layout: the page follows the section subpage contract. Under Key considerations,
in this order: populations and mixed meetings; values; what each value means for
a meeting (the matrix); configuration; rationale; retention and privacy;
Facilitator by stage, with its setup steps. The assignment steps are under Recommendations and the two
diagrams under Diagrams. Three narrow tables share the setting name as key,
because one table with all fields would have more than 15 columns. The page is longer
than 900 words, so its front matter has a one-sentence `length-justification`.

Reading order: who gets which value comes before how to set it, and how to set it
comes before why. Both diagrams read left to right: policy value, organizer
default, transcript saved, Copilot during and after the meeting.

Accessible use: every diagram has alt text and a description that repeats its
content in words. Meaning never depends on color alone: each outcome is written
as "Yes", "No" or "Only if". Tables have header rows and no merged or empty
cells. The message template is plain text at a general reading level.

Diagram: D-05-27, generic, inline Mermaid, and D-05-28, product-specific,
`diagrams/teams-meeting-policy-baseline.drawio.svg`. Each has three rows, one per
population's meeting value, with title, legend, caption, description and sources.
The product diagram uses the registered Microsoft Teams, Copilot and Purview icons.
It follows the `diagram-style: reference` rules, with a numbered **Steps** list beside it.

Diagram index: add one row each for D-05-27 and D-05-28 to
`docs/12-appendix/diagram-index.md`. If another pull request takes these numbers
first, use the next free ones everywhere.

## Risk, rollout and recovery

Impact: readers who apply the page change meeting behavior for every Teams user,
because the Global policy also covers people without a Copilot license. The main
privacy effects are that general workforce meetings save a transcript by default
once transcription starts, and that attendees from stricter populations are
covered by the organizer's setting. The page states both next to the values.

Rollout: for the documentation, one squash merge. For tenants, the page gives this
order (Q25): export the current policies with their group assignments (group, policy
and rank) and direct assignments (user, policy type and policy name), and note Facilitator's
availability and the Loop and notes settings; create the custom policies; assign the
sensitive roles group at rank 1 and the regulated regions group at rank 2; once the
assignments have completed, remove conflicting direct assignments; confirm both
groups as described below; then change Global. Microsoft recommends Global first; the
page says why this order differs. Large groups can take 24 hours or more, so all of this
is complete at least two working days before the first section 07 wave. Before each
later wave, membership is checked again and every member added since the last check is
looked up one by one, because Learn doesn't say that the log lists membership changes.
The section 07 wave readiness checklist gets one row for this, so a wave can't launch
without the evidence (Q35).

Facilitator (Q34, Q36): at Foundation it runs as a scoped pilot under the Controlled pilot
controls, which section 10 allows before a capability's stage. Its members are named AI
council and program team members with Copilot licenses. The page gives the steps: create
`<Facilitator group>`, leave out sensitive roles and regions the works council hasn't
cleared, make the app available to that group only, and test that a sensitive-role user
can't start it. The group grows with each wave.

Success and failure checks: before Global changes (Q27), the Teams admin center's
Activity log shows every group assignment (meeting, events, calling and template
policies) as *Completed* without errors, for the expected number of users. Then
`Get-CsUserPolicyAssignment` returns the expected policies for one test user per group,
if possible one whose direct assignment was removed. If the log doesn't list an
assignment, every member of that group is checked with the same command. After Global
changes, a general workforce test user has no custom policy, so the command returns
none; the Global policies are read directly, for example with
`Get-CsTeamsMeetingPolicy -Identity Global`. A test meeting per population then shows the
expected organizer default and transcript behavior. In the sensitive-role test meeting,
a general workforce user also tries to start a transcript and can't (Q32). It has failed
if the log shows errors or too few users, a direct assignment wins, a nested-group member
gets Global, anyone can start a transcript in the sensitive-role test meeting, or a
sensitive role can start Facilitator. Until the group checks pass,
Global stays unchanged; the wave waits until every failure is fixed.

Recovery: a git revert restores the documentation. In a tenant, undo the steps in
this order, after pausing the wave: restore the exported Global values; restore each removed
direct assignment from the export; restore the exported group assignments, or remove the new
ones, which returns users to the next rank or Global; do the same for the meeting template
policy; restore Facilitator's exported availability and any changed Loop or notes setting,
or remove one person from `<Facilitator group>`. Then compare the effective policies of every
user with a restored direct assignment, and one test user per group, with the export. The wave
resumes only when they match. Transcripts, recordings and notes that already exist stay until
they expire or are deleted. Editing the template isn't a recovery step, because it also
changes meetings already scheduled with it.

Limits the page states: the policies bind our own people only. An external participant's
organization can still make a compliance recording, and a user in a trusted organization can
record a 1:1 call. Participant agreement asks people, when they unmute, use the camera or
share content; room and video devices are consented automatically and only notified.

## Project Structure

### Documentation (this feature)

[research](research.md), [data model](data-model.md), [quickstart](quickstart.md),
then `tasks.md`. There is no `contracts/` directory: no interface changes. Gates and
evidence are in `gates.md`.

### Source (after approval)

| Location | Work | Requirements |
|---|---|---|
| `tools/validate-docs.ps1` | Teams policy register check, T1 to T5 in the [data model](data-model.md#mechanical-checks) | SC-001, SC-002, SC-005 |
| `docs/05-security-compliance-responsible-ai/teams-meeting-policy-baseline.md` | New page | FR-001 to FR-011, FR-013, FR-014, FR-016 |
| `docs/05-…/diagrams/teams-meeting-policy-baseline.drawio.svg` | Product-specific diagram | FR-013 |
| `docs/05-…/index.md`, `copilot-settings-baseline.md`, `compliance-and-privacy.md` | Links; the register row stops deferring to #35 | FR-012 |
| `docs/07-adoption-change/communication-templates.md`, `change-management.md` | Ninth template and a link to it, checked by T5 with its exact anchor; correct the "eight templates" wording | FR-012 |
| `docs/07-adoption-change/adoption-strategy.md` | One Teams policy row in the wave readiness checklist, linked to the page (Q35) | FR-008 |
| `docs/12-appendix/` source register, decision log, diagram index, revalidation checklist, engineering projects | Sources, DR-153 with the limit on recordings by other organizations, two diagrams, 16 checklist items, gate comparison row | FR-013, FR-015, FR-017 |
| `docs/12-appendix/traceability.md` | One paragraph after the component table that maps both diagrams to existing components; no new component. Ships with the page. | FR-013, FR-017 |
| `docs/12-appendix/glossary.md` | Four terms: Facilitator, intelligent recap, sensitive roles group, regulated regions group. Ships with the page. | FR-005, FR-017 |
| `docs/contributing.md` | One-home entry for the topic; one "Follow-up topics" row for the page's deferred entry | FR-017 |

IDs (DR-153, S-674 onward, D-05-27, D-05-28) are the next free ones on 2026-12-24
and are checked again before use.

## Validation

Checks: `pwsh -File tools/validate-docs.ps1` from the repository root, which
`Project checks` also runs in CI, plus
`python3 .specify/extensions/agentic/scripts/python/gates.py check --feature-dir specs/035-teams-meeting-policy-baseline`,
which `SDD gates` runs, and `git diff --check`. The new register check is written
first and must fail while the page is missing, then pass once the content is in.
Each of T1 to T5 is also shown to fail on a deliberately broken copy. The
[quickstart](quickstart.md) covers what a script can't judge.

## Complexity Tracking

No constitution violations.

Evidence: {"track": "high-risk", "reason": "intentChanged, interaction, access, privacy", "required": ["spec", "ledger", "scope", "expected outcome", "visual decision", "acceptance scenarios", "plan", "rationale", "checks", "research", "data model", "quickstart", "flow", "layout", "reading order", "accessible use", "impact", "rollout", "success and failure checks", "recovery", "diagram", "diagram index", "tasks", "current scope"]}
