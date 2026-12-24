# Feature Specification: Teams Meeting and Calling Policy Baseline for Copilot

**Feature Branch**: `copilot/feature-teams-meeting-calling-policy-baseline`

**Created**: 2026-12-24

**Status**: Draft

**Issue**: #35

**Input**: User description: "Issue #35: [Feature]: Teams meeting and calling policy baseline for Copilot (Copilot policy, transcription, Facilitator). A Teams policy baseline for Copilot: per-population meeting and calling policy values (Copilot, transcription, recording), meeting template use, Facilitator, and the custom dictionary, each with the North Star value, the rationale, the privacy and retention implications, and how to assign it to groups, with exactly one opinionated recommended value per setting, its reason, trade-off, and deviation rule."

## Scope

**Observed**: the North Star has no Teams meeting or calling policy guidance for Copilot. The [Copilot settings baseline](../../docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md) lists "Copilot in Teams meetings" as *Linked elsewhere* and defers its value to this issue (#35). The [identity baseline](../../docs/05-security-compliance-responsible-ai/identity-baseline.md) names the role for setting Copilot in Teams meeting policies, but no page says which value to set. Microsoft's default meeting policy value, *On with saved transcript required*, forces organizers to keep a transcript before anyone can use Copilot, which is a privacy and retention decision that no North Star owner has made.

**Expected**: one Teams policy baseline page gives, for every Copilot-relevant Teams meeting, event, and calling policy setting, exactly one North Star value per population and stage with its reason, trade-off, deviation rule, and approver, plus how to assign the policies to groups in step with the section 07 waves. Section 05 compliance and privacy, section 07, and the Copilot settings register link to it, and two diagrams show what a policy value means for a meeting.

```sdd-scope
{
  "repair": false,
  "expected": "One Teams policy baseline page gives each Copilot-relevant Teams meeting, event and calling setting one North Star value per population and stage, with reason, trade-off, deviation rule, approver, privacy and retention notes, group assignment, and two diagrams; section 05, section 07 and the Copilot settings register link to it, and the documentation validator passes.",
  "source": null,
  "impact": {
    "internalOnly": {"value": "no", "fact": "Adds reader-facing North Star guidance: a new section page, two diagrams, decision and source register entries, and links from published section 05 and 07 pages."},
    "intentChanged": {"value": "yes", "fact": "Adds new recommendations (Teams meeting and calling policy values per population and stage) that no existing page or decision record states."},
    "interaction": {"value": "yes", "fact": "Readers get a new page, a generic and a product-specific diagram, and new links from the Copilot settings register, compliance and privacy, and section 07 change management or communication templates."},
    "interface": {"value": "no", "fact": "No script parameter, file format, page heading anchor, diagram ID or decision ID that other pages use is changed; new IDs are only added."},
    "data": {"value": "no", "fact": "The change adds Markdown and draw.io SVG files only; no stored data, schema or migration is involved."},
    "access": {"value": "yes", "fact": "The baseline recommends which user populations may use Copilot in Teams meetings and calls through group-assigned meeting and calling policies, which sets an access boundary customers apply."},
    "security": {"value": "no", "fact": "No authentication, encryption or threat-protection control is recommended or changed; end-to-end encrypted meetings stay unsupported for Copilot as Microsoft Learn states."},
    "privacy": {"value": "yes", "fact": "The baseline recommends whether meeting and call transcripts are saved and explains which Copilot prompts and responses Purview retains without a transcript, a privacy and works council decision."},
    "breaking": {"value": "no", "fact": "Existing pages only gain links and one register row is updated from a deferred reference to a link; nothing is renamed or removed."},
    "destructive": {"value": "no", "fact": "No existing content, register row or decision record is deleted."},
    "irreversible": {"value": "no", "fact": "A git revert restores the documentation; tenants apply the recommended settings themselves and can change them back in the Teams admin center."}
  }
}
```

Visual decision: required. A generic, vendor-neutral decision diagram (policy value, then organizer default option, then whether a transcript is saved, then Copilot availability during and after the meeting) and a product-specific diagram of the same path in the Teams admin center and Teams meeting options, each with a title, legend, caption, description, sources, and a diagram index entry.

Acceptance scenarios: a platform owner configures and group-assigns one meeting and one calling policy per population before a wave; a compliance reviewer reads which settings keep transcripts and which Copilot interactions Purview retains without one; a change manager explains Copilot meeting behavior to employees and works councils from a section 07 link.

## Context

Copilot in Teams meetings, events, and calls is among the most-used Copilot experiences, and its behavior depends on Teams admin center policies, not the Microsoft 365 admin center Copilot settings page. The Copilot settings register already owns the Copilot custom dictionary (platform owner, AI Administrator) and links "Copilot in Teams meetings" to this issue. The identity baseline names Teams Communications Administrator as the least-privileged role for Teams meeting policies ([S-632], [S-633]). Section 10 [federation](../../docs/10-roadmap-maturity/federation.md) makes a region's works council requirements an entry requirement before its first wave, and `docs/contributing.md` defers country-specific works council detail to section 05. Facilitator is used in the engineering projects appendix to draft AI council notes ([S-571]).

### Facts checked during specify (Microsoft Learn, 2026-12-24)

The issue's table was verified on 2026-12-11; this specify run re-checked it and opened the pages the issue left unverified.

| Fact | Finding | Source |
|---|---|---|
| Copilot meeting policy | Teams admin center > **Meetings** > **Meeting policies** > **Recording & transcription** > **Copilot**; `Set-CsTeamsMeetingPolicy -Identity <policy> -Copilot <value>`. **On** (`Enabled`): organizer default *Only during the meeting*, changeable. **On with saved transcript required** (`EnabledWithTranscript`): Microsoft default, organizer default *During and after the meeting*, enforced. **On with transcript saved by default** (`EnabledWithTranscriptDefaultOn`): default *During and after the meeting*, changeable to *Only during the meeting* or *Off*. **Off** (`Disabled`): default *Off*, organizers can change it to either other option. Applies to meetings and events (events up to 1,000 attendees; in events optimized for large audiences only organizers, co-organizers, and presenters can use Copilot). Page updated 2026-11-25. | https://learn.microsoft.com/en-us/microsoftteams/copilot-teams-transcription ([S-633]) |
| Organizer option *Off* | When organizers turn Copilot off for a meeting, recording and transcription are also turned off. | same |
| Transcription interplay | `-AllowTranscription` (meeting policy, **Transcription** toggle, On by default for new policies) combined with the organizer's option decides Copilot availability: transcription Off plus *During and after the meeting* means licensed users can't use Copilot unless another participant who can transcribe starts a transcript. Transcription is both a per-organizer and per-user setting. | same; https://learn.microsoft.com/en-us/microsoftteams/meeting-transcription-captions |
| Retention without a transcript | *Only during the meeting* uses speech-to-text data that isn't saved, but Copilot prompts and responses might be retained by Purview retention policies (Commercial, GCC, GCC High, DoD). | copilot-teams-transcription; [S-104] |
| End-to-end encryption | Copilot isn't available in end-to-end encrypted meetings or calls. | copilot-teams-transcription; copilot-teams-calling-transcription |
| Copilot calling policy | Teams admin center > **Voice** > **Calling policies** > **Copilot**; `Set-CsTeamsCallingPolicy -Identity <policy> -Copilot <value>`. **On** (`Enabled`): **Microsoft default**, Copilot with or without transcription. **On with saved transcript required** (`EnabledWithTranscript`): Copilot only once a licensed user starts transcription. **Off** (`Disabled`). Calling policies govern 1:1 and group calls; meeting policies govern scheduled meetings and Meet now. With Copilot On and call transcription Off, Copilot is only during the call and nothing is retained after it ends. Page updated 2026-10-01. | https://learn.microsoft.com/en-us/microsoftteams/copilot-teams-calling-transcription |
| Call transcription and recording | Calling policy **Transcription** (`-AllowTranscriptionForCalling`) is **off by default**; **Cloud recording for calling** is `-AllowCloudRecordingForCalls`; `-ExplicitRecordingConsent` asks call participants to consent and records consent in the Purview audit log. | https://learn.microsoft.com/en-us/microsoftteams/call-recording-transcription-captions |
| Calls licensing | 1:1 Teams calls need a Copilot license; PSTN calls also need Teams Phone and a calling plan. | copilot-teams-calling-transcription; [S-160] |
| Participant agreement (meetings) | Meeting policy setting requiring participants to consent to recording and transcription; **Off** (`Disabled`) is the Microsoft default. | https://learn.microsoft.com/en-us/microsoftteams/participant-agreement-recording-transcription (search result, page not opened) |
| Custom meeting templates | Teams admin center > **Meetings** > **Meeting templates**; **Allow Copilot** under Recording & transcription, with default value, visibility, and lock per option; up to 50 templates; visible to users within 24 hours. **Requires Teams Premium.** Page updated 2026-10-30. | https://learn.microsoft.com/en-us/microsoftteams/create-custom-meeting-template |
| Facilitator | Allowed by default; controlled as a Teams app (**Teams apps** > **Manage apps** > Facilitator, Allow or Block, or app-centric management assignment); needs *Loop experiences in Teams* on; AI-generated notes are a tenant-wide `IsCollabMeetingNotesFluidEnabled` setting. Notes are stored as a `.loop` file in the initiator's OneDrive and treated as meeting transcript data; notes don't inherit the meeting sensitivity label and aren't collected as cloud attachments by eDiscovery. Planner tracking and PowerPoint creation are preview; Loop file generation was discontinued on 2026-07-31. Page updated 2026-12-09. | [S-571] |
| Custom dictionary | Copilot > Settings > Other settings > Copilot custom dictionary (Microsoft 365 admin center); AI Administrator; tenant-level, one dictionary per language, up to 1,000 terms; enhances transcripts for meetings organized or started by Copilot-licensed users. Already owned by the Copilot settings register. | [S-486], [S-583] |
| Policy assignment precedence | A direct assignment wins; otherwise the highest-ranked group assignment; otherwise the Global (Org-wide default) policy. Microsoft recommends setting Global first. Page updated 2026-12-09. | https://learn.microsoft.com/en-us/microsoftteams/policy-assignment-overview |
| Role | Teams Communications Administrator manages meeting and calling policies; Teams Reader views them. | [S-632] |

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Configure and assign Teams policies per population before a wave (Priority: P1)

As the platform owner, I create one Teams meeting policy and one calling policy per population (general workforce, works council or regulated regions, sensitive roles), set the Global policy, and assign the custom policies to groups before the section 07 wave that includes those users.

**Why this priority**: without the values and the assignment procedure the Microsoft default applies to every licensed user, which decides transcript retention for the organization by default.

**Independent Test**: from the baseline page alone, a reviewer can name, for each population and stage, the Teams admin center path, the PowerShell parameter and value, the Microsoft default, the North Star value, the role, and the group assignment rank.

**Acceptance Scenarios**:

1. **Given** a new Controlled pilot wave with users in a works council region, **When** the platform owner reads the baseline, **Then** they find the meeting and calling policy values for that population, the Teams admin center path and PowerShell for each, and the group assignment rank that keeps the regional policy above the general workforce policy.
2. **Given** a user who is in both the sensitive roles group and the general workforce group, **When** the reviewer checks precedence, **Then** the baseline states which policy is effective and why (direct assignment, then group rank, then Global).
3. **Given** the Microsoft default *On with saved transcript required*, **When** the platform owner applies the baseline, **Then** the Global policy is set to the North Star value, not left at the default.

---

### User Story 2 - Know what is retained (Priority: P2)

As the security and compliance reviewer, I see which policy values save a transcript, which Copilot prompts and responses Purview can retain without a transcript, and where Facilitator notes are stored, so I can match the settings to retention and eDiscovery obligations.

**Why this priority**: retention and eDiscovery obligations, and works council agreements, depend on it; getting it wrong is a compliance finding.

**Independent Test**: a reviewer can answer "is a transcript saved, and is anything retained?" for every row of the transcription and Copilot option matrix using only the baseline and its linked Learn table.

**Acceptance Scenarios**:

1. **Given** a meeting with the organizer option *Only during the meeting*, **When** the reviewer reads the baseline, **Then** it states that no transcript is saved but Copilot prompts and responses may still be retained by Purview retention policies, with a link to the retention guidance.
2. **Given** an end-to-end encrypted meeting, **When** the reviewer reads the baseline, **Then** it states that Copilot isn't available there.

---

### User Story 3 - Explain meeting Copilot to employees and works councils (Priority: P3)

As the change manager (program lead), I can explain to employees and works councils what Copilot does in meetings and calls under our settings, using a user-facing explanation that section 07 links to.

**Why this priority**: adoption and co-determination need a plain explanation, but it builds on the decided values in stories 1 and 2.

**Independent Test**: from the section 07 link, a reader finds a short, non-technical explanation of when Copilot runs, whether a transcript is kept, who sees prompts and responses, and how an organizer turns it off.

**Acceptance Scenarios**:

1. **Given** a works council consultation, **When** the program lead follows the section 07 link, **Then** they find a plain-language explanation consistent with the baseline's values for that population.

---

### Edge Cases

- A user is in two population groups: the group assignment ranking decides, and the baseline states the required rank order.
- A user has a direct policy assignment from an earlier project: the direct assignment wins over every group; the baseline says to remove direct assignments before group assignment.
- Transcription is Off in the meeting policy, but the organizer picks *During and after the meeting*: no one can use Copilot unless another participant who can transcribe starts a transcript.
- An organizer sets Copilot to *Off* for a meeting: recording and transcription are also off, whatever the policy.
- An external participant or unlicensed user joins: only licensed users can use Copilot or start Facilitator; unlicensed users still see Facilitator's shared notes and responses.
- An end-to-end encrypted meeting or call: Copilot isn't available.
- A 1:1 call becomes a group call: the recording, transcript, and related content stay with the original 1:1 chat (Learn known limitation).
- A town hall (event optimized for large audiences): only organizers, co-organizers, and presenters can use Copilot.
- Teams Premium isn't licensed: custom meeting templates aren't available, so the baseline gives a policy-only fallback.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The North Star MUST have one Teams policy baseline for Copilot on one page, [NEEDS CLARIFICATION: home of the page — a new section 05 page next to the Copilot settings baseline, or an addition to section 08 tenant and environments?], holding the policy register, the transcription and Copilot option matrix, the assignment procedure, and both diagrams.
- **FR-002**: The register MUST have one row for each setting in scope: the meeting policy Copilot setting; meeting transcription (`-AllowTranscription`); meeting cloud recording; meeting participant agreement for recording and transcription; events policy transcription for events up to 1,000 attendees and for events optimized for large audiences; the calling policy Copilot setting; call transcription (`-AllowTranscriptionForCalling`); call cloud recording; call recording consent (`-ExplicitRecordingConsent`); the custom meeting template *Allow Copilot* option; Facilitator app availability; AI-generated meeting notes (`IsCollabMeetingNotesFluidEnabled`); and the Copilot custom dictionary.
- **FR-003**: Each row MUST give: the Teams admin center path (or Microsoft 365 admin center path for the dictionary); the PowerShell cmdlet, parameter, and value where Learn documents one (or "not documented on Learn"); the Microsoft default as Learn states it (or "Not stated on Learn (date)"); the North Star value per population and per stage where it changes; the least-privileged role; the license; privacy and retention notes; the status with its verification date; and sources.
- **FR-004**: Each setting MUST state exactly one recommended value per population and per stage (Foundation, Controlled pilot, Production, Scale) where the value changes, never a list of options, and MUST give, in one line each, why the value is right for an enterprise, the trade-off it accepts, and the condition under which a customer should deviate and who approves the deviation.
- **FR-005**: The populations MUST be: general workforce (the reference default), works council or regulated regions (the regulated-region variant), and sensitive roles. Both the reference default and the regulated-region variant MUST be marked "North Star default, adjustable" through the AI council. The meeting and calling Copilot values per population are [NEEDS CLARIFICATION: which meeting policy Copilot value (Enabled, EnabledWithTranscript, EnabledWithTranscriptDefaultOn, Disabled) and which calling policy Copilot value (Enabled, EnabledWithTranscript, Disabled) apply to each population?].
- **FR-006**: The transcription and Copilot option matrix MUST appear once, as a short table of the North Star policy values and the resulting user experience (Copilot during the meeting, after the meeting, transcript saved), linking to the Learn behavior table rather than copying it.
- **FR-007**: The baseline MUST state that *Only during the meeting* saves no transcript but Copilot prompts and responses can still be retained by Purview retention policies, that Copilot isn't available in end-to-end encrypted meetings or calls, and where Facilitator notes are stored and how they are governed. It MUST link to the section 05 retention guidance and name the audit and retention companion baseline (#31) for retention policy design.
- **FR-008**: Policy assignment MUST follow the section 07 waves: set the Global (Org-wide default) policy first, assign custom policies to groups before each wave, state the group assignment rank order across the populations, and state the precedence rule (direct assignment, then group rank, then Global) with the instruction to remove conflicting direct assignments.
- **FR-009**: Custom meeting templates MUST get one North Star value for sensitive meeting types (for example HR or board meetings), stating the Teams Premium requirement and the policy-only fallback where Teams Premium isn't licensed.
- **FR-010**: Facilitator MUST get one value per stage, consistent with its use in the engineering projects appendix, with preview capabilities (Planner tracking, PowerPoint creation) marked preview with the verification date. The Facilitator value per stage is [NEEDS CLARIFICATION: is Facilitator blocked until a section 11 evaluation (Off until evaluated), allowed only for a pilot group from Controlled pilot, or allowed for all licensed users from Foundation?].
- **FR-011**: The custom dictionary MUST NOT be restated: the baseline links to its row in the Copilot settings register, which keeps the owner and update process.
- **FR-012**: The Copilot settings register's "Copilot in Teams meetings" row MUST link to the new baseline instead of naming issue #35. Section 05 compliance and privacy MUST link to the baseline. Section 07 change management or communication templates MUST link to a user-facing explanation of meeting and call Copilot behavior.
- **FR-013**: The baseline MUST have two diagrams, each with a title, legend, caption, description, sources, and a diagram index entry: a generic decision diagram (policy value, organizer default option, transcript saved, Copilot during and after the meeting) with vendor-neutral labels, and a product-specific diagram of the same path with official icons from the icon register.
- **FR-014**: The role MUST be the least-privileged one, consistent with the identity baseline (Teams Communications Administrator for meeting and calling policies; AI Administrator for the custom dictionary), with a Teams Reader verification view.
- **FR-015**: Every new source MUST be added to the source register; [S-571], [S-633], and [S-104] MUST be re-verified; every register row MUST be on the revalidation checklist.
- **FR-016**: The baseline MUST NOT contain tenant identifiers or real group or policy names; it uses `<placeholder>` values.
- **FR-017**: The decisions MUST be recorded in a decision record, the page MUST follow the page structure, decision log, and source citation conventions in `docs/contributing.md`, and `pwsh -File tools/validate-docs.ps1` MUST pass.

### Key Entities

- **Population**: a set of users who share one meeting and one calling policy (general workforce, works council or regulated regions, sensitive roles), realized as a group with an assignment rank.
- **Policy setting row**: one Teams or Microsoft 365 admin setting with its path, parameter, default, North Star values, role, license, status, and sources.
- **Organizer option**: the per-meeting Copilot option (*During and after the meeting*, *Only during the meeting*, *Off*) that a policy defaults or enforces.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of the settings listed in FR-002 appear in the register with every FR-003 field filled, or "not documented on Learn" where Learn has no parameter.
- **SC-002**: 100% of settings state exactly one value per population and stage, with a reason, a trade-off, and a deviation condition with an approver; 0 rows offer options without a recommendation.
- **SC-003**: For every North Star meeting policy value, a reader can answer from the matrix alone whether Copilot works during the meeting, after it, and whether a transcript is saved.
- **SC-004**: A platform owner can configure and assign the policies for one population from the page alone, without consulting other North Star pages.
- **SC-005**: The Copilot settings register, compliance and privacy, and one section 07 page each link to the baseline, and the documentation validator passes.

## Assumptions

- Commercial cloud only; Learn notes that Purview retention for Copilot in meetings applies in all clouds.
- Microsoft's Global policy is reconfigured to the general workforce value rather than left at the Microsoft default; custom policies cover the other populations.
- The role follows the identity baseline (Teams Communications Administrator) rather than the issue's "Teams Administrator", because the identity baseline already decided the least-privileged role for Teams meeting policies ([S-632]).
- The legal assessment of works council requirements stays with the organization; the baseline gives a regulated-region variant, not legal advice.
- Teams app permission and setup policies for agents (other than Facilitator's availability), and general Teams governance, are out of scope.
- Retention policy design stays with the audit and retention companion baseline (#31); this baseline states only the retention consequences of its values.
- Facts not opened during specify (participant agreement page) are verified in plan research before any value relies on them.
