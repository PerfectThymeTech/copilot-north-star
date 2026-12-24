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

Visual decision: a left-to-right decision flow in both tiers, one row per North Star policy value: policy value, then the organizer's default option, then whether a transcript is saved, then Copilot during and after the meeting; a reader follows one policy value to its outcome at a glance (Q9: A, @marvinbuss, P60-C1).

Diagram decision: required

Acceptance scenarios: a platform owner configures and group-assigns one meeting and one calling policy per population before a wave; a compliance reviewer reads which settings keep transcripts and which Copilot interactions Purview retains without one; a change manager explains Copilot meeting behavior to employees and works councils from a section 07 link.

## Context

Copilot in Teams meetings, events, and calls is among the most-used Copilot experiences, and its behavior depends on Teams admin center policies, not the Microsoft 365 admin center Copilot settings page. The Copilot settings register already owns the Copilot custom dictionary (platform owner, AI Administrator) and links "Copilot in Teams meetings" to this issue. The identity baseline names Teams Communications Administrator as the least-privileged role for Teams meeting policies ([S-632], [S-633]). Section 10 [federation](../../docs/10-roadmap-maturity/federation.md) makes a region's works council requirements an entry requirement before its first wave, and `docs/contributing.md` defers country-specific works council detail to section 05. Facilitator is used in the engineering projects appendix to draft AI council notes ([S-571]).

### Facts checked during specify (Microsoft Learn, 2026-12-24)

The issue's table was verified on 2026-12-11; this specify run re-checked it and opened the pages the issue left unverified.

| Fact | Finding | Source |
|---|---|---|
| Copilot meeting policy | Teams admin center > **Meetings** > **Meeting policies** > **Recording & transcription** > **Copilot**; `Set-CsTeamsMeetingPolicy -Identity <policy> -Copilot <value>`. **On** (`Enabled`): organizer default *Only during the meeting*, changeable. **On with saved transcript required** (`EnabledWithTranscript`): Microsoft default, organizer default *During and after the meeting*, enforced. **On with transcript saved by default** (`EnabledWithTranscriptDefaultOn`): default *During and after the meeting*, changeable to *Only during the meeting* or *Off*. **Off** (`Disabled`): default *Off*, organizers can change it to either other option. Applies to meetings and events (events up to 1,000 attendees; in events optimized for large audiences only organizers, co-organizers, and presenters can use Copilot). Page updated 2026-11-25. | https://learn.microsoft.com/en-us/microsoftteams/copilot-teams-transcription ([S-633]) |
| Organizer option *Off* | When organizers turn Copilot off for a meeting, recording and transcription are also turned off. | same |
| Transcription interplay | `-AllowTranscription` (meeting policy, **Transcription** toggle, On by default for new policies) combined with the organizer's option decides Copilot availability: transcription Off plus *During and after the meeting* means licensed users can't use Copilot unless another participant who can transcribe starts a transcript. Transcription On plus *Only during the meeting* still lets licensed users start a transcript, so that option doesn't prevent one. Under *During and after the meeting* a transcript is saved once someone starts transcription. Transcription is both a per-organizer and per-user setting: a meeting has a transcript only when the organizer and the person who starts it have it on. **Learn pages differ** when the organizer has it Off: the Copilot page says another participant with permission can start a transcript and doesn't say whose policy is Off; the transcription page says the organizer needs it too. This spec follows the transcription page (Q32). | same; https://learn.microsoft.com/en-us/microsoftteams/meeting-transcription-captions |
| Retention without a transcript | *Only during the meeting* uses speech-to-text data that isn't saved, but Copilot prompts and responses might be retained by Purview retention policies (Commercial, GCC, GCC High, DoD). | copilot-teams-transcription; [S-104] |
| End-to-end encryption | Copilot isn't available in end-to-end encrypted meetings or calls. | copilot-teams-transcription; copilot-teams-calling-transcription |
| Copilot calling policy | Teams admin center > **Voice** > **Calling policies** > **Copilot**; `Set-CsTeamsCallingPolicy -Identity <policy> -Copilot <value>`. **On** (`Enabled`): **Microsoft default**, Copilot with or without transcription. **On with saved transcript required** (`EnabledWithTranscript`): Copilot only once a licensed user starts transcription. **Off** (`Disabled`). Calling policies govern 1:1 and group calls; meeting policies govern scheduled meetings and Meet now. With Copilot On and call transcription Off, Copilot is only during the call and nothing is retained after it ends. Page updated 2026-10-01. | https://learn.microsoft.com/en-us/microsoftteams/copilot-teams-calling-transcription |
| Call transcription and recording | Calling policy **Transcription** (`-AllowTranscriptionForCalling`) is **off by default**; **Cloud recording for calling** is `-AllowCloudRecordingForCalls`; `-ExplicitRecordingConsent` asks call participants to consent and records consent in the Purview audit log. **Learn conflicts**: the `Set-CsTeamsCallingPolicy` reference (updated 2026-12-09) says the call consent parameter "has not been released yet". | https://learn.microsoft.com/en-us/microsoftteams/call-recording-transcription-captions; https://learn.microsoft.com/en-us/powershell/module/microsoftteams/set-csteamscallingpolicy |
| Group calls | Calling policies control Copilot in 1:1 and group calls, but meeting policies control recording, transcription, and consent in group calls. | copilot-teams-calling-transcription; https://learn.microsoft.com/en-us/microsoftteams/recording-transcription-overview; call-recording-transcription-captions |
| Meeting and event recording | Meeting policy **Meeting recording** (`-AllowCloudRecording`); the organizer and the person who records both need it. Who can record or transcribe defaults to organizers and presenters. Events policies have their own settings (`Set-CsTeamsEventsPolicy -RecordingForWebinar`, `-RecordingForTownhall`, `-TranscriptionForWebinar`, `-TranscriptionForTownhall`), all `Enabled` by default; events are recorded automatically unless the organizer stops it. | https://learn.microsoft.com/en-us/microsoftteams/meeting-recording; https://learn.microsoft.com/en-us/microsoftteams/meeting-transcription-captions; https://learn.microsoft.com/en-us/powershell/module/microsoftteams/set-csteamseventspolicy |
| Calls licensing | 1:1 Teams calls need a Copilot license; PSTN calls also need Teams Phone and a calling plan. | copilot-teams-calling-transcription; [S-160] |
| Participant agreement (meetings) | Meeting policy setting **Require participant agreement for recording and transcription** (`-ExplicitRecordingConsent`); **Off** (`Disabled`) is the Microsoft default. **It follows the organizer**: On covers all meetings of organizers with the policy, and Off means their participants aren't asked. When On, starting a recording or transcript mutes all other participants and turns their cameras and content sharing off. **People** are asked Yes or No when they decide to unmute, use the camera or share content; *No* gives a view-only meeting. The person who starts it counts as having agreed. **Devices** that can't answer are consented automatically and only notified: Teams Rooms on Android and Windows, third-party video devices that join through Cloud Video Interop or Direct Guest Join, and PSTN endpoints in 1:1 calls. Endpoints that don't support the prompt, such as CarPlay, older native clients and Teams Displays, are view-only. Consent is in the Purview audit log, and in the attendance report when that report is on and includes the person. Page updated 2026-05-11, re-read 2026-12-24. | https://learn.microsoft.com/en-us/microsoftteams/participant-agreement-recording-transcription |
| Recordings by other organizations | An external participant whose organization requires compliance recording causes that organization to record the meeting or call, whatever the host's Meeting recording value is; organizers, co-organizers and presenters are notified and can remove the person. Separately, a user in a trusted organization can record an unscheduled 1:1 call, whoever called, under their own organization's calling policy. They can't start a recording in meetings the host organizes, and guests can't start one at all. Read 2026-12-24. | https://learn.microsoft.com/en-us/microsoftteams/meeting-recording; https://learn.microsoft.com/en-us/microsoftteams/teams-recording-policy |
| Custom meeting templates | Teams admin center > **Meetings** > **Meeting templates**; **Allow Copilot** under Recording & transcription, with default value, visibility, and lock per option; up to 50 templates; visible to users within 24 hours. **Requires Teams Premium.** Page updated 2026-10-30. | https://learn.microsoft.com/en-us/microsoftteams/create-custom-meeting-template |
| Meeting template availability | A meeting template policy decides who sees a template; the Global one shows every custom template by default. The policy can also set one custom template as the **default**, which is applied automatically to new meetings its users schedule. Organizers need a Teams Premium license for default templates. A template can limit who can record and transcribe, but Learn lists no template option that turns transcription off. Users can't choose a custom template in Outlook on the web or Outlook for Mac; default templates do work there. Known issue: default templates can cause errors when the meeting policy's Copilot value is *On with saved transcript required*. Pages updated 2026-10-30 and 2025-03-31. | https://learn.microsoft.com/en-us/microsoftteams/custom-meeting-templates-set-default; https://learn.microsoft.com/en-us/microsoftteams/custom-meeting-templates-overview; https://learn.microsoft.com/en-us/microsoftteams/manage-meeting-templates; https://learn.microsoft.com/en-us/microsoftteams/enhanced-teams-experience |
| Facilitator | Allowed by default; controlled as a Teams app (**Teams apps** > **Manage apps** > Facilitator, Allow or Block, or app-centric management assignment); needs *Loop experiences in Teams* on; AI-generated notes are a tenant-wide `IsCollabMeetingNotesFluidEnabled` setting (on by default). Notes are stored as a `.loop` file in the initiator's OneDrive and treated as meeting transcript data; notes don't inherit the meeting sensitivity label, can't be opened in Teams once they are labeled in the Loop app or OneDrive, and aren't collected as cloud attachments by eDiscovery. Planner tracking and PowerPoint creation are preview; Loop file generation was discontinued on 2026-07-31. Page updated 2026-12-09. | [S-571] |
| Facilitator without a transcript | Facilitator can be turned on when the meeting's Copilot option is *Only during the meeting* or *During and after the meeting*; if Copilot is set to start without transcription, Facilitator starts without transcription as well. Only organizers and presenters with a Copilot license can turn it on, in scheduled meetings. The pages read don't say how it behaves when the policy turns transcription Off. | https://support.microsoft.com/en-us/teams/copilot/facilitator-in-microsoft-teams-meetings |
| Intelligent recap without a saved transcript | **On by default** in meeting policies. When the organizer has a Copilot license, the option is *Only during the meeting* and nobody starts a recording or transcript, a scheduled meeting can still produce an AI summary: a read-only Word document in the organizer's OneDrive, open to attendees in the same organization with a Copilot license. It can name participants and what they said, is covered by eDiscovery and legal hold, and expires after 120 days by default (`-IntelligentRecapDocxFileExpirationDays`). Setting: **Meetings** > **Meeting policies** > **Copilot and other AI** > **Intelligent recap**: *For all meetings*, *Only for transcribed meetings* or *Off* (`-IntelligentRecapForEphemeralMeetings`, `-IntelligentRecapForTranscribedMeetings`). These controls are **still rolling out**; `-AllowIntelligentRecap $false` turns recap off for both meeting types. Not for events or calls. Pages updated 2026-12-02. | https://learn.microsoft.com/en-us/microsoftteams/intelligent-recap-without-saving-transcripts; https://learn.microsoft.com/en-us/microsoftteams/manage-intelligent-recap-meetings |
| Intelligent recap values | *Only for transcribed meetings* is a Teams admin center preset. In PowerShell it is `-IntelligentRecapForEphemeralMeetings DefaultDisabledUserOverrideDisabled` (off, organizers can't turn it on) with `-IntelligentRecapForTranscribedMeetings` left at `DefaultEnabledUserOverrideEnabled`; both apply only while `-AllowIntelligentRecap` is `$true`. Changes apply to newly created meetings. Page updated 2026-12-11. | https://learn.microsoft.com/en-us/powershell/module/microsoftteams/set-csteamsmeetingpolicy |
| Expiry of recordings, transcripts and AI summaries | **Meetings** > **Meeting policies** > **Recording & transcription** > **Recordings and transcriptions automatically expire** and **Default expiration time** (`-NewMeetingRecordingExpirationDays`): 120 days by default, 1 to 99999, or -1 for never. AI summary files have their own value (`-IntelligentRecapDocxFileExpirationDays`, 120 days by default). Applies to meetings and events and only to new files; expired files go to the OneDrive or SharePoint recycle bin. Published event recordings expire after 30 days, extendable to 90. Page updated 2026-08-31. | https://learn.microsoft.com/en-us/microsoftteams/manage-teams-recording-expiration-policy; https://learn.microsoft.com/en-us/powershell/module/microsoftteams/set-csteamsmeetingpolicy |
| Voice and face enrollment | A separate Teams AI policy (`CsTeamsAIPolicy`, PowerShell only) allows enrollment by default; users must opt in. Profiles identify speakers and improve Copilot accuracy in Teams Rooms. Page updated 2026-12-03. | https://learn.microsoft.com/en-us/microsoftteams/rooms/voice-and-face-recognition |
| Facilitator retention | Purview covers Facilitator: interactions through the Teams chats retention location, notes through the OneDrive accounts location. | https://learn.microsoft.com/en-us/purview/ai-teams-facilitator |
| Custom dictionary | Copilot > Settings > Other settings > Copilot custom dictionary (Microsoft 365 admin center); AI Administrator; tenant-level, one dictionary per language, up to 1,000 terms; enhances transcripts for meetings organized or started by Copilot-licensed users. Already owned by the Copilot settings register. | [S-486], [S-583] |
| Group assignment limits | A policy reaches only direct members, not nested groups; groups with hidden membership can't be used; up to 50,000 users per group is recommended; one policy type can be assigned to at most 64 groups; propagation to a large group can take 24 hours or more. `Grant-CsTeams...Policy -Group -Rank` works for meeting, calling, events and meeting template policies. App availability takes a list of included users and groups, with no exclusion. Pages updated 2026-12-09 to 2026-12-11. | https://learn.microsoft.com/en-us/microsoftteams/assign-policies-users-and-groups; https://learn.microsoft.com/en-us/powershell/module/microsoftteams/new-csgrouppolicyassignment; https://learn.microsoft.com/en-us/microsoftteams/app-centric-management |
| Policy assignment precedence | A direct assignment wins; otherwise the highest-ranked group assignment; otherwise the Global (Org-wide default) policy. Microsoft recommends setting Global first. A direct assignment is removed with the `Grant` cmdlet and `-PolicyName $null`, and restored with the same cmdlet and the old policy name, so the old name must be known. Page updated 2026-12-09. | https://learn.microsoft.com/en-us/microsoftteams/policy-assignment-overview |
| Role | Teams Communications Administrator manages meeting and calling policies; Teams Reader views them. | [S-632] |

## Clarifications

### Session 2026-12-24

Round 1, presentation `P60-C1`, spec revision `38a3fc3`. @marvinbuss answered option A to every question in [one pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8031215513).

- Q1: Where should the Teams policy baseline live? → A: a new section 05 page next to the Copilot settings baseline. Covers: FR-001.
- Q2: Which meeting policy Copilot value should the Global policy (general workforce) use? → A: On with transcript saved by default (`EnabledWithTranscriptDefaultOn`); organizers can opt out. Covers: FR-005.
- Q3: Which meeting policy Copilot value should works council or regulated regions use? → A: On (`Enabled`), *Only during the meeting* by default; organizers may save a transcript. Covers: FR-005.
- Q4: How should Copilot be set for sensitive roles and meeting types? → A: On (`Enabled`) plus Teams Premium templates that lock *Only during the meeting*; policy-only fallback without Premium. Covers: FR-005, FR-009.
- Q5: Which calling policy Copilot and call transcription values should apply? → A: Copilot On (`Enabled`) and call transcription Off for all populations. Covers: FR-005.
- Q6: Should participants be asked to agree before recording and transcription? → A: On for works council or regulated regions only; Microsoft default Off elsewhere. Covers: FR-002, FR-005. Changed in round 2: Q17 replaces the meetings half, and Q16 adds sensitive roles to the calls half.
- Q7: When should Facilitator be available? → A: Foundation: AI council and program team only; then each wave's licensed users; regulated regions after works council clearance. Covers: FR-010. Narrowed in round 3: Q19 excludes sensitive roles.
- Q8: Which admin role should configure the policies? → A: Teams Communications Administrator, as the identity baseline states. Covers: FR-014.
- Q9: Should the diagrams read left to right from policy value to Copilot during and after the meeting? → A: yes, one row per North Star policy value. Covers: FR-013, visual decision.
- Q10: Are the two diagrams required? → A: required, both with legend, caption and sources. Covers: FR-013, diagram decision.
- Q11: Where in section 07 should the user-facing explanation live? → A: a short message template in communication templates, linked from the works council part of change management. Covers: FR-012.
- Added by @marvinbuss in the [same comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8031215513): mixed meetings. The meeting policy's Copilot value follows the organizer, not the attendees. The baseline says so where it describes the populations, and the user-facing explanation mentions it. It adds no setting and changes no answer above; a value it should change becomes a question. Covers: FR-005, FR-012, Edge Cases.
- Follows from Q2 and Q3, not asked: meeting transcription (`-AllowTranscription`) is On for the general workforce and for works council or regulated regions. With it Off, Learn's table makes Copilot unusable under Q2's *During and after the meeting* default, and Q3's organizers couldn't save a transcript.
- Follows from Q7, not asked: AI-generated meeting notes (`IsCollabMeetingNotesFluidEnabled`) stay on. The setting is tenant-wide, so turning it off would remove notes for the populations Q7 allows.

Round 2, presentation `P60-C2`, spec revision `49f140c`. @marvinbuss answered option A to every question in [one pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8031545409).

- Q17: Now that mixed meetings are in scope, which meeting policies should ask participants to agree before a meeting is recorded or transcribed? → A: On in all three meeting policies; an organization without works council or regulated regions may turn it Off. Replaces the meetings half of Q6. Covers: FR-002, FR-005, Edge Cases.
- Q12: Should people in sensitive roles be able to transcribe meetings? → A: Off for sensitive roles; Copilot works during the meeting only. Covers: FR-005, FR-009.
- Q13: Which populations should be able to record meetings? → A: On for the general workforce, Off for works council or regulated regions and sensitive roles. Covers: FR-005.
- Q14: How should recording and transcription be set for Teams events, such as webinars and town halls? → A: the same as each population's meeting values. Covers: FR-002, FR-005.
- Q15: Which populations should be able to record 1:1 and phone calls? → A: Off for all populations. Covers: FR-005.
- Q16: Which policy should apply to a person who is both in a sensitive role and in a works council or regulated region? → A: sensitive roles first, then regulated regions, then Global; the sensitive policies also take any stricter regional value, so recording consent for calls is On for sensitive roles. Covers: FR-005, FR-008.

Round 3, presentation `P60-C3`, spec revision `044f016`. @marvinbuss answered option A to both questions in [one pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8032746267).

- Q18: Should Teams save an AI summary after meetings that have no saved transcript? → A: No, in all three meeting policies: recap only for transcribed meetings. Until that setting reaches the tenant, recap is fully off for regulated regions and sensitive roles. Covers: FR-002, FR-005, FR-007.
- Q19: Should people in sensitive roles be able to use Facilitator? → A: No, at every stage; the AI council can approve an exception. Covers: FR-010.

Round 4, presentation `P60-C4`, spec revision `11d87af`. @marvinbuss answered option A to both questions in [one pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8034684471).

- Q20: Who should belong to the sensitive roles group? → A: named people who regularly handle board matters, personnel cases, legal advice or confidential deals, plus their assistants; their business owner nominates them. Covers: FR-005, FR-008.
- Q21: How should organizers get the template that locks Copilot to *Only during the meeting*? → A: applied automatically to new meetings of sensitive roles; other organizers with Teams Premium can choose it. Covers: FR-009.

Rescan after round 4, spec revision after the Q20 and Q21 answers. Three gaps remained. Nobody was asked about them: in the [round 4 comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8034684471) @marvinbuss accepted the recommended option for each further gap in advance and asked for no more rounds. Each is **decided by advance acceptance** and listed again when approval to implement is requested, so he can change it.

- Q22: How long should Teams keep recordings, transcripts and AI summaries before they expire? → recommended option, accepted in advance: 120 days in every meeting policy, the Microsoft default, set explicitly; never "no expiration". A works council agreement or a retention rule from #31 is the reason to change it. Not chosen: a shorter period for regulated regions and sensitive roles (no North Star basis for a number of days), and no expiration (keeps meeting records without an owner). Covers: FR-002, FR-005, FR-007.
- Q23: Who should belong to the works council or regulated regions group? → recommended option, accepted in advance: every user, licensed or not, in a country or region where works council consultation is required or where legal and privacy teams call for the stricter values, plus every user in a regulated business unit. Unlicensed users count because the meeting value follows the organizer and an unlicensed user can organize a meeting that others use Copilot in (corrected during planning from "every licensed user"). The program lead confirms the list of regions and units with legal and privacy teams; the platform owner maintains the group. Not chosen: only users whose works council objects (settings would differ between colleagues), and leaving it to each organization (the group can't be built from the page). Covers: FR-005, FR-008.
- Q24: Should this baseline set voice and face enrollment, which Teams uses to recognize speakers? → recommended option, accepted in advance: no. It is outside this baseline, and the page says so, including that enrollment is allowed by default, that users must opt in, and that it needs its own decision before works council consultation. Not chosen: a value per population here (it is biometric data in a separate Teams AI policy that the issue doesn't list), and leaving it out silently. Covers: FR-007, Assumptions.

Analyze pass 1, presentation `P60-A1`, design revision `20c226c`. @marvinbuss answered option A to both questions in [one pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8035686072) and confirmed Q22, Q23 and Q24 as recorded.

- Q25: In which order should the policies be rolled out? → A: groups first, Global last. Create the policies, assign both groups, remove direct assignments, confirm the effective policies, then change Global. The page says why this differs from Microsoft's order. Covers: FR-008, Edge Cases (analyze findings O1 and O2).
- Q26: Should the revalidation checklist entries ship in the same push as the new page? → A: yes; T004 moves into T003. Covers: FR-015 (analyze finding C1, `tasks.md` only).
- Wording aligned in the same edit, no new decision: FR-010 now states the AI-generated notes value that follows from Q7, and FR-013 says what "one row per policy value" means here: one row per population, because the same Copilot value (`Enabled`) has a different outcome when transcription is Off.

Analyze pass 2, presentation `P60-A2`, design revision `71ce634`. @marvinbuss answered option A in [one pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8037976602).

- Q27: How should the platform owner confirm that both groups have their policies before changing Global? → A: the Teams admin center's Activity log shows every group assignment as *Completed* without errors, for the expected number of users; then check one test user per group. If the log doesn't list an assignment, check every member. For the general workforce, expect no custom policy and read the Global policy itself. Covers: FR-008 (analyze finding V1).
- Wording aligned in the same edit, no new decision: User Story 1 scenario 2 no longer mentions a general workforce group, because that population is on Global.

Analyze pass 4, presentation `P60-A4`, design revision `80701a7`. The three answers came from @marvinbuss's account in [one pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8038452767), posted by his coordinating Copilot session under his standing instruction to apply all recommended options.

- Q31: Should the tasks name the six edge cases that they leave out? → A: yes, all six on the page, the group call and organizer *Off* cases in the employee message too, and one reader check. Covers: Edge Cases, FR-005, FR-007, FR-012 (analyze finding E1).
- Q32: Which statement should the design use for a meeting whose organizer has transcription Off? → A: nobody can start a transcript; if only an attendee's is Off, someone else can. The page says that two Learn pages differ, and a test meeting confirms it before the wave. Covers: FR-006, Edge Cases (analyze finding I1).
- Q33: Should the tasks say which topics the new page defers, and list them in the contributing guide? → A: yes, one deferred entry and one row in the follow-up table. Covers: FR-017 (analyze finding D1, `tasks.md` only).

Analyze pass 5, presentation `P60-A5`, design revision `bf4a0df`. The four answers came from @marvinbuss's account in [one pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8038756999), posted by his coordinating Copilot session under his standing instruction to apply all recommended options.

- Q34: How should Facilitator at Foundation fit section 10's rule on early use? → A: keep Q7. The page describes Foundation use as a scoped pilot: named AI council and program team members with Copilot licenses, under the Controlled pilot controls, with a link to section 10's rule. Section 10 doesn't change. Covers: FR-010 (analyze finding I2).
- Q35: Should the tasks cover the policy checks before each wave? → A: yes, both timing rules on the page, one row in the section 07 wave readiness checklist, and one reader check. Covers: FR-008 (analyze findings E2 and E3).
- Q36: Should the page give the steps to set up and check the Facilitator group? → A: yes, with the two preview features marked and one reader check. Covers: FR-010, SC-004 (analyze finding E4).
- Q37: Should the tasks name the remaining required points? → A: yes, every one, and check T5 also covers the section 05 index link. Covers: FR-005, FR-008, FR-009, FR-012, FR-014, FR-017 (analyze findings E5, E6, E7, C2 and V2; `tasks.md`, `data-model.md` and `quickstart.md` only).

Review corrections, design revision `9f38e4b`, directed by @marvinbuss's account in [one pull request comment](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8043504015) that says to follow the recommended option in each escalated review thread. The comment is not an approval. No policy value changes.

- [Participant agreement](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#discussion_r5049026294): stays On in all three policies (Q17). The design now separates people, who are asked when they unmute, use the camera or share content, from devices, which are consented automatically and only notified. Covers: FR-005, FR-012, Edge Cases.
- [First valid confirmation](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#discussion_r5049034367): an advance acceptance or a standing instruction doesn't count as a decision. The first valid confirmation is [P60-A1](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8035686072) for Q22 to Q24 and [P60-A6](https://github.com/PerfectThymeTech/copilot-north-star/pull/60#issuecomment-8039543225) for Q28 to Q37. The earlier notes above stay as written.
- Recordings by other organizations: the policies bind our own people only. Covers: FR-007, FR-012, Edge Cases.
- Recovery: the export includes direct assignments, and recovery restores and checks them. Covers: FR-008.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Configure and assign Teams policies per population before a wave (Priority: P1)

As the platform owner, I create one Teams meeting policy and one calling policy per population (general workforce, works council or regulated regions, sensitive roles), assign the custom policies to groups, and then set the Global policy, all before the section 07 wave that includes those users.

**Why this priority**: without the values and the assignment procedure the Microsoft default applies to every licensed user, which decides transcript retention for the organization by default.

**Independent Test**: from the baseline page alone, a reviewer can name, for each population and stage, the Teams admin center path, the PowerShell parameter and value, the Microsoft default, the North Star value, the role, and the group assignment rank.

**Acceptance Scenarios**:

1. **Given** a new Controlled pilot wave with users in a works council region, **When** the platform owner reads the baseline, **Then** they find the meeting and calling policy values for that population, the Teams admin center path and PowerShell for each, and the group assignment rank that keeps the regional policy above the general workforce policy.
2. **Given** a user in the sensitive roles group who would otherwise get the Global (general workforce) policy, **When** the reviewer checks precedence, **Then** the baseline states that the sensitive roles policy is effective and why (direct assignment, then group rank, then Global).
3. **Given** the Microsoft default *On with saved transcript required*, **When** the platform owner applies the baseline, **Then** the Global policy is set to the North Star value, not left at the default.

---

### User Story 2 - Know what is retained (Priority: P2)

As the security and compliance reviewer, I see which policy values save a transcript, which Copilot prompts and responses Purview can retain without a transcript, and where Facilitator notes are stored, so I can match the settings to retention and eDiscovery obligations.

**Why this priority**: retention and eDiscovery obligations, and works council agreements, depend on it; getting it wrong is a compliance finding.

**Independent Test**: a reviewer can answer "is a transcript saved, and is anything retained?" for every row of the transcription and Copilot option matrix using only the baseline and its linked Learn table.

**Acceptance Scenarios**:

1. **Given** a meeting with the organizer option *Only during the meeting*, **When** the reviewer reads the baseline, **Then** it states that Copilot itself saves no transcript, that a user who can transcribe can still start one, and that Copilot prompts and responses may still be retained by Purview retention policies, with a link to the retention guidance.
2. **Given** an end-to-end encrypted meeting, **When** the reviewer reads the baseline, **Then** it states that Copilot isn't available there.

---

### User Story 3 - Explain meeting Copilot to employees and works councils (Priority: P3)

As the change manager (program lead), I can explain to employees and works councils what Copilot does in meetings and calls under our settings, using a user-facing explanation that section 07 links to.

**Why this priority**: adoption and co-determination need a plain explanation, but it builds on the decided values in stories 1 and 2.

**Independent Test**: from the section 07 link, a reader finds a short, non-technical explanation of when Copilot runs, whether a transcript is kept, who sees prompts and responses, whose setting applies in a mixed meeting, and how an organizer turns it off.

**Acceptance Scenarios**:

1. **Given** a works council consultation, **When** the program lead follows the section 07 link, **Then** they find a plain-language explanation consistent with the baseline's values for that population.

---

### Edge Cases

- A user is in two population groups: the group assignment ranking decides: sensitive roles first, then works council or regulated regions, then Global. A person in both custom groups gets the sensitive roles policies, which are at least as strict as the regional ones.
- A user has a direct policy assignment from an earlier project: the direct assignment wins over every group; the baseline says to remove conflicting direct assignments once the group assignments have completed, and before Global changes. Each one is exported first, so recovery can restore it.
- The Global policy is stricter than the general workforce values when the rollout starts: it stays unchanged until both groups' effective policies are confirmed, so nobody in a stricter group runs on the general workforce values in between.
- Transcription is Off in the organizer's meeting policy, but the organizer picks *During and after the meeting*: no one can start a transcript, so no one can use Copilot. Two Learn pages differ on this, so the test meeting in FR-006 must confirm it. If only an attendee's transcription is Off, another participant who can transcribe can still start one.
- An organizer sets Copilot to *Off* for a meeting: Teams recording and transcription are also off, whatever the policy. An external participant's compliance recording can still run.
- An external participant or unlicensed user joins: only licensed users can use Copilot or start Facilitator; unlicensed people in the organization still see Facilitator's shared notes and responses, but external participants don't.
- An external participant's organization requires compliance recording: it records the meeting or call, even when the organizer is in a sensitive role.
- A 1:1 call with someone in a trusted organization: our users can't record it, but the other person can under their own organization's policy.
- A meeting started from a Teams Rooms or shared device account: an account in neither group is on Global. Learn doesn't state which values such a meeting takes, so the page says to test it.
- **Mixed meetings**: the meeting policy's Copilot value follows the organizer, not the attendees. An employee from a works council region or in a sensitive role who joins a meeting organized by the general workforce gets that organizer's setting, whose default saves a transcript once transcription starts. Participant agreement follows the organizer too; because it is On in every baseline policy, that employee is muted when recording or transcription starts and is asked when they want to unmute, use the camera or share content; *No* gives them a view-only meeting. Teams Rooms and other video devices are consented automatically and only notified, so people in a room aren't asked one by one. An external organizer's meeting follows that organization's settings. The reverse also holds: a general workforce attendee gets the stricter setting of a regulated-region organizer.
- Facilitator in a mixed meeting: it follows the person who starts it, and the notes are stored in that person's OneDrive, so attendees from a region without clearance, or in a sensitive role, can still be in its notes. Blocking Facilitator for sensitive roles doesn't stop a licensed presenter from another population from starting it in their meeting.
- A group call: Copilot follows the calling policy, but transcription, recording and consent follow the meeting policy, so a general workforce group call can be recorded or transcribed, while our users can't record or transcribe a 1:1 call.
- An end-to-end encrypted meeting or call: Copilot isn't available.
- A 1:1 call becomes a group call: the recording, transcript, and related content stay with the original 1:1 chat (Learn known limitation).
- A town hall (event optimized for large audiences): only organizers, co-organizers, and presenters can use Copilot.
- Teams Premium isn't licensed: custom meeting templates aren't available, so the baseline gives a policy-only fallback.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The North Star MUST have one Teams policy baseline for Copilot on one page, a new section 05 page next to the Copilot settings baseline, holding the policy register, the transcription and Copilot option matrix, the assignment procedure, and both diagrams.
- **FR-002**: The register MUST have one row for each setting in scope: the meeting policy Copilot setting; meeting transcription (`-AllowTranscription`); meeting cloud recording; intelligent recap; the expiry of recordings, transcripts and AI summaries; meeting participant agreement for recording and transcription; events policy recording and transcription, for webinars and for town halls; the calling policy Copilot setting; call transcription (`-AllowTranscriptionForCalling`); call cloud recording; call recording consent (`-ExplicitRecordingConsent`); the custom meeting template *Allow Copilot* option; Facilitator app availability; AI-generated meeting notes (`IsCollabMeetingNotesFluidEnabled`); and the Copilot custom dictionary.
- **FR-003**: Each row MUST give: the Teams admin center path (or Microsoft 365 admin center path for the dictionary); the PowerShell cmdlet, parameter, and value where Learn documents one (or "not documented on Learn"); the Microsoft default as Learn states it (or "Not stated on Learn (date)"); the North Star value per population and per stage where it changes; the least-privileged role; the license; privacy and retention notes; the status with its verification date; and sources.
- **FR-004**: Each setting MUST state exactly one recommended value per population and per stage (Foundation, Controlled pilot, Production, Scale) where the value changes, never a list of options, and MUST give, in one line each, why the value is right for an enterprise, the trade-off it accepts, and the condition under which a customer should deviate and who approves the deviation.
- **FR-005**: The populations MUST be: general workforce (the reference default), works council or regulated regions (the regulated-region variant), and sensitive roles. Both the reference default and the regulated-region variant MUST be marked "North Star default, adjustable" through the AI council. Where the page describes the populations, it MUST say plainly that a meeting takes its organizer's Copilot value, not its attendees', with the mixed-meeting consequence in Edge Cases. The sensitive roles group MUST be named people who regularly handle board matters, personnel cases, legal advice or confidential deals, plus their assistants. Their business owner nominates them; the platform owner approves and maintains the group. The works council or regulated regions group MUST be every user, with or without a Copilot license, in a country or region where works council consultation is required or where legal and privacy teams call for the stricter values, plus every user in a regulated business unit, because a meeting takes its organizer's value and an unlicensed user can organize it; the program lead confirms the list with legal and privacy teams and the platform owner maintains the group. The values, the same at every stage, are:

  | Setting | General workforce (Global policy) | Works council or regulated regions | Sensitive roles |
  |---|---|---|---|
  | Meeting Copilot | `EnabledWithTranscriptDefaultOn` | `Enabled` | `Enabled`, plus the FR-009 locked template |
  | Meeting transcription | On | On | Off |
  | Meeting recording | On | Off | Off |
  | Intelligent recap | Only for transcribed meetings | Only for transcribed meetings | Only for transcribed meetings |
  | Expiry of recordings, transcripts and AI summaries | 120 days | 120 days | 120 days |
  | Event recording | On | Off | Off |
  | Event transcription | On | On | Off |
  | Calling Copilot | `Enabled` | `Enabled` | `Enabled` |
  | Call transcription | Off | Off | Off |
  | Call recording | Off | Off | Off |
  | Participant agreement (meetings) | On | On | On |
  | Recording consent (calls) | Off | On | On |

  The deviation rule for participant agreement MUST say that an organization without works council or regulated regions may turn it Off.

  The intelligent recap row MUST give the interim value for tenants that don't have the meeting type controls yet: fully off (`-AllowIntelligentRecap $false`) for works council or regulated regions and sensitive roles, which also removes recap from their transcribed meetings; unchanged for the general workforce, whose *Only during the meeting* meetings can still save an AI summary until the controls arrive.

- **FR-006**: The transcription and Copilot option matrix MUST appear once, as a short table of the North Star policy values and the resulting user experience (Copilot during the meeting, after the meeting, transcript saved), linking to the Learn behavior table rather than copying it. It MUST say that two Learn pages differ on whether anyone can start a transcript when the organizer's transcription is Off, that the baseline follows the page that names the organizer, and that a test meeting confirms it before the wave.
- **FR-007**: The baseline MUST state that with *Only during the meeting* Copilot itself saves no transcript, that a user who can transcribe can still start one, that Teams can save an AI summary of a meeting without a transcript unless the intelligent recap value prevents it, that Copilot prompts and responses can still be retained by Purview retention policies, that Copilot isn't available in end-to-end encrypted meetings or calls, where Facilitator notes are stored and how they are governed, when recordings, transcripts and AI summaries expire, that the policies don't stop an external participant's compliance recording or a trusted organization's recording of a 1:1 call, and that voice and face enrollment is allowed by default and isn't set by this baseline. It MUST limit the statement that nothing is kept after a call to 1:1 calls without a transcript. It MUST link to the section 05 retention guidance and name the audit and retention companion baseline (#31) for retention policy design.
- **FR-008**: Policy assignment MUST be complete before each section 07 wave and follow this order: export the current policies and their group and direct assignments; create the custom policies; assign them to both groups; once those assignments have completed, remove conflicting direct assignments; confirm the effective policies; and only then change the Global (Org-wide default) policy. Recovery MUST undo every rollout step from the export, including removed direct assignments, the meeting template policy and Facilitator's availability, and check the effective policies before the wave resumes. The page MUST say that Microsoft recommends setting Global first, and why this order differs: a group assignment can take 24 hours or more to arrive, and until then its members would run on the general workforce values. The baseline MUST rank the sensitive roles group first and the works council or regulated regions group second, with the general workforce on Global, state that the sensitive roles policies therefore take every stricter regional value, and state the precedence rule (direct assignment, then group rank, then Global).
- **FR-009**: Custom meeting templates MUST get one North Star value for sensitive meeting types (for example HR or board meetings), a template that locks *Allow Copilot* to *Only during the meeting*. The baseline MUST state the Teams Premium requirement and the policy-only fallback (the sensitive roles policy, whose Copilot default organizers can change but whose transcription is Off) where Teams Premium isn't licensed. The template MUST be applied automatically to new meetings of sensitive roles, as the default template in a meeting template policy, and other organizers with Teams Premium MUST be able to choose it. The baseline MUST state that every organizer who uses it needs a Teams Premium license, and that the template can't turn transcription off, so an organizer outside the group can still start a transcript in a meeting that uses it.
- **FR-010**: Facilitator MUST get one value per stage, consistent with its use in the engineering projects appendix, with preview capabilities (Planner tracking, PowerPoint creation) marked preview with the verification date. At Foundation it is available to the AI council and program team only; from Controlled pilot, to each wave's licensed users; in works council or regulated regions, only after works council clearance. People in sensitive roles don't get it at any stage, even when their wave or the AI council group does; the AI council can approve an exception. AI-generated meeting notes (`IsCollabMeetingNotesFluidEnabled`) stay on, the same for every population and stage, because the setting is tenant-wide.
- **FR-011**: The custom dictionary MUST NOT be restated: the baseline links to its row in the Copilot settings register, which keeps the owner and update process.
- **FR-012**: The Copilot settings register's "Copilot in Teams meetings" row MUST link to the new baseline instead of naming issue #35. Section 05 compliance and privacy MUST link to the baseline. Section 07 communication templates MUST have a short message template that explains meeting and call Copilot behavior in plain language, including that the organizer's setting applies to the whole meeting, when people are asked to agree and which devices aren't asked, and that another organization can still record; the works council part of change management MUST link to it, and the validator MUST check that link and its exact heading anchor.
- **FR-013**: The baseline MUST have two diagrams, each with a title, legend, caption, description, sources, and a diagram index entry: a generic decision diagram (policy value, organizer default option, transcript saved, Copilot during and after the meeting) with vendor-neutral labels, and a product-specific diagram of the same path with official icons from the icon register. Both read left to right, with one row per North Star policy value: three rows, one for each population's combination of Copilot value, transcription and template.
- **FR-014**: The role MUST be the least-privileged one, consistent with the identity baseline (Teams Communications Administrator for meeting, events, calling and meeting template policies; AI Administrator for the custom dictionary; Teams Administrator for Facilitator, which is managed as a Teams app; SharePoint Administrator for the AI-generated notes setting), with a Teams Reader verification view.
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
- Voice and face enrollment (`CsTeamsAIPolicy`) is out of scope; the page names it as a separate decision (Q24).
- Retention policy design stays with the audit and retention companion baseline (#31); this baseline states only the retention consequences of its values.
- Where Learn pages disagree (call recording consent), the register shows the conflict and check date as the row's status instead of presenting the setting as verified.
