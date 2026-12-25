# Research: Teams meeting and calling policy baseline

All product facts were read on Microsoft Learn on 2026-12-24. The full list with
links is in the spec's [facts table](spec.md#facts-checked-during-specify-microsoft-learn-2026-12-24);
this file records the design decisions. Who decided each value is in the spec's
Clarifications.

## R1. Page and tables

- **Decision**: one page, `teams-meeting-policy-baseline.md`, with three register
  tables (values, configuration, rationale) that share the setting name as key.
- **Rationale**: the sibling Copilot settings register splits values and rationale
  the same way, so readers and the validator's helpers already know the pattern.
- **Alternatives considered**: one wide table (over 15 columns, unreadable on
  GitHub); one table per population (repeats the path and default three times).

## R2. Populations and policies

- **Decision**: Global carries the general workforce values. Regulated regions and
  sensitive roles each get a custom meeting, events and calling policy. Sensitive
  roles also get a meeting template policy with the locked template as default.
- **Rationale**: `Grant-CsTeamsMeetingPolicy`, `-CsTeamsCallingPolicy`,
  `-CsTeamsEventsPolicy` and `-CsTeamsMeetingTemplatePermissionPolicy` all accept
  `-Group` and `-Rank`, so only the stricter populations need an assignment.
- **Consequence**: Global also reaches people without a Copilot license, so the
  regulated regions group holds every user in scope, licensed or not.
- **Alternatives considered**: direct assignment (it silently beats every group and
  isn't updated when people move); policy packages (they bundle unrelated policies).

## R3. Assignment order and limits

- **Decision** (Q25): at Foundation, assign both groups, remove conflicting direct
  assignments once the group assignments have completed, confirm the effective
  policies, and change Global last. Finish at least two working days before the first
  wave. Before each later wave, re-check membership and look up each added member.
- **Confirming the groups** (Q27): every group assignment shows *Completed* without
  errors in the Activity log, for the expected number of users; then check one test user
  per group. If the log doesn't list an assignment, check every member. For the general
  workforce, expect no custom policy and read the Global policy itself, because
  `Get-CsUserPolicyAssignment` returns nothing for a user on Global.
- **Rationale**: once Global changes, a regulated-region organizer without a group
  assignment would get the general workforce values. Learn says propagation to large
  groups can take 24 hours or more; two working days is a North Star margin. The Activity
  log (**Dashboard** > **Activity log** > **View details**, last 30 days) gives the
  number of users and the status of a whole group assignment, which one test user can't
  show. Learn doesn't say that it lists later membership changes.
- **Recovery**: a direct assignment that is removed leaves no trace of the old policy
  name, so the export lists user, policy type and policy name first. The same `Grant` cmdlet
  restores it. Restoring only Global and the groups would leave those users on other values.
- **Difference from Learn**: Microsoft recommends setting Global first, so that most
  users are covered before exceptions are assigned. Here Global gets looser values than
  the two groups, so the exceptions go first. The general workforce waits longer.
- **Limits to state**: direct members only, no nested groups; groups with hidden
  membership can't be used; up to 50,000 users per group is recommended; at most 64
  groups per policy type.
- **Alternatives considered**: Global first, with a warning (Q25 decided against it);
  assigning each group only when its wave starts (leaves regulated users on Global
  until then); checking every member of both groups each time (most certain, but slow
  for a large group; Q27 keeps it as the fallback); one test user per population only
  (doesn't show that the whole group is covered).

## R4. Facilitator scope

- **Decision**: make the Facilitator app available to *Specific users or groups*,
  with one `<Facilitator group>` that grows with each wave and leaves out sensitive
  roles and regulated regions that haven't been cleared.
- **Rationale**: app availability is a list of who is included, with no exclusion,
  so the group's membership has to do the excluding.
- **Alternatives considered**: blocking the app for the tenant (contradicts Q7);
  app permission policies (Microsoft is moving tenants to app-centric management).

## R5. Admin roles

- **Decision**: Teams Communications Administrator for meeting, events, calling and
  template policies; Teams Administrator for Facilitator's app availability;
  SharePoint Administrator for `IsCollabMeetingNotesFluidEnabled`; AI Administrator
  for the dictionary; Teams Reader to verify.
- **Rationale**: Learn's role table gives Teams Communications Administrator meetings
  and voice but doesn't mention apps. The notes setting is a `Set-SPOTenant` parameter.
- **To confirm while implementing**: the role table names meeting and calling policies
  but not events or template policies. If a Learn page names another role, the row
  uses it; otherwise the row says "not stated on Learn (date)".
- **Alternatives considered**: Teams Administrator for everything, as the issue
  suggests (broader than needed; Q8 decided against it).

## R6. Where Learn pages disagree

- **Copilot values**: the `Set-CsTeamsMeetingPolicy` reference lists two values for
  `-Copilot`; the Copilot in Teams meetings page lists four. **Decision**: use the
  four, and show the difference in Status. The feature page is dated and describes
  each value's effect.
- **Call recording consent**: the `Set-CsTeamsCallingPolicy` reference says it "has not
  been released yet"; the call recording page documents it. **Decision**: keep the
  value, mark the status "conflicting", and have the reader test it before relying
  on it. Call recording is Off everywhere, so nothing depends on it yet.
- **Activity log**: the policy assignment overview says it lists group assignments made
  in the Teams admin center and in PowerShell; the Activity log page says it leaves out
  PowerShell assignments. **Decision** (Q27): use the log where it lists the assignment,
  and check every member where it doesn't.

- **Who can start a transcript**: the transcription page says the organizer and the person
  who starts it both need transcription on; the Copilot page says another participant with
  permission can start one, without saying whose policy is Off. **Decision** (Q32): follow
  the transcription page, say on the page that the two differ, and test it before the wave.

## R7. Intelligent recap controls still rolling out

- **Decision**: give the target value and the interim value in the same row, with the
  date checked.
- **Rationale**: tenants without the new controls would otherwise keep saving AI
  summaries of meetings that have no transcript.
- **Alternatives considered**: waiting for the rollout to finish (leaves the gap open);
  turning recap off everywhere (Q18 decided against it).

## R8. Diagrams

- **Decision**: a Mermaid flowchart for the generic tier and a draw.io SVG for the
  product tier, with the same three rows and four columns.
- **Rationale**: matching layouts let a reader move between them. Three rows are
  enough because every population's value is one row.
- **Alternatives considered**: drawing all four Microsoft values (shows options the
  North Star doesn't recommend); a swimlane by actor (hides the policy-to-outcome path).

## R9. Section 07 message

- **Decision**: a ninth template, "Copilot in your meetings and calls", next to the
  feature messages, linked from the works council part of change management.
- **Rationale**: employees and works councils then read the same wording.
- **Alternatives considered**: a separate section 07 page (too long for one message);
  placing it in section 05 (change managers don't look there).

## R10. Validator check

- **Decision**: add a register check, T1 to T5, to `tools/validate-docs.ps1`, using
  `Get-SectionTable`.
- **Rationale**: the settings, Agent 365 and identity registers each have one, and it
  gives the feature a test that fails first.
- **Alternatives considered**: manual review only (completeness across 16 settings and
  three tables is easy to miss).

## R11. Limits of recording and consent settings

- **Decision**: say on the page and in the message that the policies bind our own people
  only, and separate people from devices in the consent text. Keep every policy value.
- **Recording**: an external participant's organization can make a compliance recording of a
  meeting or call we host, whatever our recording value is. A user in a trusted organization
  can record a 1:1 call under their own calling policy.
- **Consent**: people are asked when they unmute, use the camera or share content, not before
  recording starts. Teams Rooms, third-party video devices and PSTN endpoints in 1:1 calls
  are consented automatically and only notified.
- **Not stated on Learn**: which policy a meeting started from a Teams Rooms account takes.
  The assignment rules put an account outside both groups on Global, so the page says to test it.
- **Alternatives considered**: blocking external participants for sensitive roles (a new
  access decision outside this feature); leaving the limits out (overstates the protection).

## Sources to register or re-verify

Register each page with its first citation: the Learn pages in the facts table that
have no source ID, plus the assignment, group assignment cmdlet, user policy assignment
cmdlet, Activity log and app-centric management pages. Re-verify [S-571], [S-633] and
[S-104]. [S-104] was only partly read before, so read its Teams meeting section in
full. Reuse [S-160], [S-486], [S-583] and [S-632]. The review corrections (R11) use [S-677],
[S-679] and [S-704], all read on 2026-12-24.
