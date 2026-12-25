---
title: Teams meeting and calling policy baseline
section: 05-security-compliance-responsible-ai
status: foundation
audience: [platform owner, security and compliance reviewer, AI council, program lead]
last-reviewed: 2026-12-24
diagram-style: reference
length-justification: The three register tables, the assignment steps and the checks must stay on one page so a tenant can be configured and verified from it.
---

# Teams meeting and calling policy baseline

## Summary

Teams policies decide whether Copilot works in meetings, events and calls, and what is kept afterwards. This baseline sets one value per setting for three populations:

- **General workforce**: Copilot works during and after meetings, with a transcript saved by default once transcription starts. Organizers can opt out.
- **Works council or regulated regions**: Copilot works only during the meeting by default, and recording is off.
- **Sensitive roles**: Copilot works only during the meeting, and Teams transcription and recording are off.

In 1:1 calls, Copilot is on, and our users can't record or transcribe. These values don't bind other organizations: an external participant's organization can still [record a meeting or call](#recordings-by-other-organizations). **A meeting takes its organizer's values, not its attendees'.** Assign the two stricter groups and confirm them before you change the Global policy.

## Purpose and audience

The platform owner configures the Teams policies from this page before each adoption wave. The security and compliance reviewer compares a tenant with it at each [gate review](../10-roadmap-maturity/gate-reviews.md). The AI council decides deviations. The program lead uses it to explain meeting behavior to employees and works councils. Group and policy names are `<placeholders>`, and the page holds no tenant identifiers. The reasoning and the rejected alternatives are in [DR-153](../12-appendix/decision-log.md#dr-153--teams-meeting-and-calling-policies-for-copilot).

## Key considerations

### Teams policy populations

| Population | Who belongs | Who decides and maintains | Policies | Rank |
|---|---|---|---|---|
| Sensitive roles | Named people who regularly handle board matters, personnel cases, legal advice or confidential deals, plus their assistants | Their business owner nominates them; the platform owner approves and maintains the group | `<sensitive roles policies>` | 1 |
| Works council or regulated regions | Every user, with or without a Copilot license, in a country or region where works council consultation is required or where legal and privacy teams call for the stricter values, plus every user in a regulated business unit | The program lead confirms the list with legal and privacy teams; the platform owner maintains the group | `<regulated regions policies>` | 2 |
| General workforce | Everyone else | No group to maintain | Global (Org-wide default) | None |

- **Adjustable defaults**: the general workforce and regulated region values are each a *North Star default, adjustable* through the AI council.
- **One effective policy**: a direct assignment wins, then the group with the highest rank, then Global [S-687]. A person in both groups gets the sensitive roles policies, so those policies take every stricter regional value.
- **Unlicensed organizers count**: a meeting takes its organizer's values even if the organizer has no Copilot license. That's why the regional group includes unlicensed users.
- **Mixed meetings**: the organizer's values apply to the whole meeting. To start a recording or a transcript, a person also needs permission in their own policy [S-677], [S-678].
  - An employee from a works council region, or in a sensitive role, who joins a general workforce meeting gets that organizer's setting. Its default saves a transcript once transcription starts.
  - Participant agreement also follows the organizer [S-679]. It is On in all three policies. When recording or transcription starts, everyone except the person who started it is muted, with camera and content sharing off. That employee is asked to agree only when they want to unmute, use the camera or share content; *No* gives a view-only meeting.
  - Teams automatically records agreement and only sends a notification for Teams Rooms and supported third-party video devices. The same applies to people who join a one-to-one call by phone if participant agreement applies to that call. People who dial into a meeting or group call by phone are asked to agree when participant agreement applies [S-679].
  - The reverse holds too: a general workforce attendee gets the stricter values of a regulated-region organizer.
  - A meeting organized outside the organization follows that organization's settings.

### Teams policy register: values

Two privacy effects need attention before you apply these values:

1. General workforce meetings save a transcript by default once transcription starts.
2. People from the two stricter populations are covered by the organizer's setting whenever they join someone else's meeting.

The values are the same at every [maturity stage](../10-roadmap-maturity/stage-criteria.md), except for Facilitator.

| Setting | Microsoft default | General workforce | Works council or regulated regions | Sensitive roles | Stages |
|---|---|---|---|---|---|
| Meeting Copilot | On with saved transcript required (`EnabledWithTranscript`) | On with transcript saved by default (`EnabledWithTranscriptDefaultOn`) | On (`Enabled`) | On (`Enabled`), plus the locked [sensitive meeting template](#sensitive-meeting-template) | All stages |
| Meeting transcription | On for new policies | On | On | Off | All stages |
| Meeting recording | On in the Global policy | On | Off | Off | All stages |
| Intelligent recap | On for all meetings | Only for transcribed meetings; until the [new controls](#teams-policy-known-limitations) arrive, leave unchanged | Only for transcribed meetings; until the new controls arrive, Off | Only for transcribed meetings; until the new controls arrive, Off | All stages |
| Recording, transcript and summary expiry | 120 days | 120 days | 120 days | 120 days | All stages |
| Meeting participant agreement | Off (`Disabled`) | On | On | On | All stages |
| Event recording | On, for webinars and town halls | On for both | Off for both | Off for both | All stages |
| Event transcription | On, for webinars and town halls | On for both | On for both | Off for both | All stages |
| Calling Copilot | On (`Enabled`) | On (`Enabled`) | On (`Enabled`) | On (`Enabled`) | All stages |
| Call transcription | Off | Off | Off | Off | All stages |
| Call recording | Not stated on Learn (2026-12-24) | Off | Off | Off | All stages |
| Call recording consent | Off (`Disabled`) | Off | On | On | All stages |
| Sensitive meeting template | No custom template | Available to choose, with Teams Premium | Available to choose, with Teams Premium | Applied automatically, with *Allow Copilot* locked to *Only during the meeting* | All stages |
| Facilitator | Allowed for everyone | Scoped group, per the [Facilitator table](#facilitator-by-stage) | Scoped group, after works council clearance | Not available | By stage: [Facilitator table](#facilitator-by-stage) |
| AI-generated meeting notes | On, tenant-wide | On | On | On | All stages |
| Copilot custom dictionary | Linked | Linked | Linked | Linked | All stages |

**Group calls are different.** The three call settings below Calling Copilot cover 1:1 calls only. A group call takes Copilot from the calling policy, but transcription, recording and consent from the *meeting* policy [S-674], [S-675]. A general workforce group call can therefore be recorded and transcribed, although our users can't record or transcribe a 1:1 call.

### Copilot and transcripts by population

What the values above mean in a meeting, by the organizer's population. Learn has the [full table of policy values and organizer options](https://learn.microsoft.com/en-us/microsoftteams/copilot-teams-transcription#transcription) [S-633].

| Organizer's population and policy value | Organizer's default option | Transcript saved | Copilot during the meeting | Copilot after the meeting |
|---|---|---|---|---|
| General workforce: `EnabledWithTranscriptDefaultOn`, transcription On | *During and after the meeting*; can change it | Yes, once transcription starts | Yes, once transcription starts | Yes, from the transcript |
| Works council or regulated regions: `Enabled`, transcription On | *Only during the meeting*; can change it | No, unless someone starts transcription | Yes | No, unless a transcript is saved |
| Sensitive roles: `Enabled`, transcription Off, locked template | *Only during the meeting*; locked | No | Yes | No |

- **Sensitive roles without Teams Premium**: the option isn't locked. If the organizer picks *During and after the meeting*, Copilot needs a transcript. None can start with transcription Off, so nobody can use Copilot.
- **Transcription Off for the organizer**: this baseline takes it that nobody can start a transcript, and the *No* values for sensitive roles depend on it. Two Learn pages differ on this. This page follows the one that says both the organizer and the person who starts it need transcription [S-678]; the other suggests another participant can start it [S-633]. A [test meeting](#confirm-the-teams-policies) must confirm it before the wave.
- **Transcription Off only for an attendee**: someone else who can transcribe can still start one.

### Teams policy register: configuration

Paths are in the Teams admin center unless the cell names another one. Teams Reader is the role for checking values; the Role column gives the least-privileged role that changes them [S-632]. For `Set-CsTeamsMeetingPolicy`, `Set-CsTeamsEventsPolicy`, and `Set-CsTeamsCallingPolicy`, add `-Identity <policy>` to select the policy.

| Setting | Admin center path | PowerShell | Role | License | Status | Sources |
|---|---|---|---|---|---|---|
| Meeting Copilot | Meetings > Meeting policies > Recording & transcription > Copilot | `Set-CsTeamsMeetingPolicy -Copilot EnabledWithTranscriptDefaultOn` (Global) or `Enabled` (both groups) | Teams Communications Administrator | Microsoft 365 Copilot to use Copilot | GA; Learn pages differ: the feature page lists four values, the cmdlet reference two. This page follows the feature page. Verified 2026-12-24 | [S-633], [S-693] |
| Meeting transcription | Meetings > Meeting policies > Recording & transcription > Transcription | `Set-CsTeamsMeetingPolicy -AllowTranscription $true` or `$false` | Teams Communications Administrator | Teams | GA; needs both the organizer and the person who starts it; verified 2026-12-24 | [S-678], [S-693] |
| Meeting recording | Meetings > Meeting policies > Recording & transcription > Meeting recording | `Set-CsTeamsMeetingPolicy -AllowCloudRecording $true` or `$false` | Teams Communications Administrator | Teams | GA; needs both the organizer and the person who starts it; verified 2026-12-24 | [S-676], [S-677], [S-693] |
| Intelligent recap | Meetings > Meeting policies > Copilot and other AI > Intelligent recap > *Only for transcribed meetings* | `Set-CsTeamsMeetingPolicy -AllowIntelligentRecap $true -IntelligentRecapForEphemeralMeetings DefaultDisabledUserOverrideDisabled -IntelligentRecapForTranscribedMeetings DefaultEnabledUserOverrideEnabled`; interim for both groups: `-AllowIntelligentRecap $false` | Teams Communications Administrator | Microsoft 365 Copilot or Teams Premium | Meeting type controls still rolling out; `-AllowIntelligentRecap` available; new meetings only; verified 2026-12-24 | [S-685], [S-684], [S-676], [S-693] |
| Recording, transcript and summary expiry | Meetings > Meeting policies > Recording & transcription > Recordings and transcriptions automatically expire, then Default expiration time | `Set-CsTeamsMeetingPolicy -NewMeetingRecordingExpirationDays 120 -IntelligentRecapDocxFileExpirationDays 120` | Teams Communications Administrator | Teams | GA; new files only; published event recordings expire after 30 days, extendable to 90; verified 2026-12-24 | [S-686], [S-693] |
| Meeting participant agreement | Meetings > Meeting policies > Recording & transcription > Require participant agreement for recording and transcription | `Set-CsTeamsMeetingPolicy -ExplicitRecordingConsent Enabled` | Teams Communications Administrator | Teams | GA; follows the organizer; verified 2026-12-24 | [S-679], [S-693] |
| Event recording | Meetings > Events policies > Recording & transcription > Record events up to 1k attendees, and Record events optimized for a large audience | `Set-CsTeamsEventsPolicy -RecordingForWebinar` and `-RecordingForTownhall`, both `Enabled` or `Disabled` | Teams Communications Administrator; Learn doesn't name events policies in its role table (2026-12-24) | Teams | GA; events are recorded automatically unless the organizer stops it; verified 2026-12-24 | [S-677], [S-694] |
| Event transcription | Meetings > Events policies > Transcription for events up to 1k attendees, and Transcription for events optimized for a large audience | `Set-CsTeamsEventsPolicy -TranscriptionForWebinar` and `-TranscriptionForTownhall`, both `Enabled` or `Disabled` | Teams Communications Administrator; Learn doesn't name events policies in its role table (2026-12-24) | Teams | GA; verified 2026-12-24 | [S-678], [S-694] |
| Calling Copilot | Voice > Calling policies > Copilot | `Set-CsTeamsCallingPolicy -Copilot Enabled` | Teams Communications Administrator | Microsoft 365 Copilot; PSTN calls also need Teams Phone and a calling plan | GA; verified 2026-12-24 | [S-674], [S-695], [S-160] |
| Call transcription | Voice > Calling policies > Transcription | `Set-CsTeamsCallingPolicy -AllowTranscriptionForCalling $false` | Teams Communications Administrator | Teams | GA; 1:1 calls; verified 2026-12-24 | [S-675], [S-695] |
| Call recording | Voice > Calling policies > Cloud recording for calling | `Set-CsTeamsCallingPolicy -AllowCloudRecordingForCalls $false` | Teams Communications Administrator | Teams | GA; 1:1 calls; verified 2026-12-24 | [S-675], [S-695] |
| Call recording consent | Voice > Calling policies > Require participant agreement for recording and transcription | `Set-CsTeamsCallingPolicy -ExplicitRecordingConsent Enabled` (both groups) or `Disabled` (Global) | Teams Communications Administrator | Teams | Conflicting: the call recording page documents it, the cmdlet reference says it isn't released. Set it and test it; verified 2026-12-24 | [S-675], [S-695] |
| Sensitive meeting template | Meetings > Meeting templates (create it and lock *Allow Copilot*), then Meetings > Meeting template policies (set it as the default for sensitive roles; select *Show* where another policy hides it) | Creating the template and locking the option: not documented on Learn. Set the default in an existing policy with `Set-CsTeamsMeetingTemplatePermissionPolicy -Identity <template-policy> -DefaultMeetingTemplateId customtemplate_<template-guid>`. Assign it with `Grant-CsTeamsMeetingTemplatePermissionPolicy -PolicyName <template-policy> -Group <sensitive-roles-group-id> -Rank 1`. | Teams Communications Administrator; Learn doesn't name template policies in its role table (2026-12-24) | Teams Premium for each organizer who uses it | GA; visible within 24 hours; verified 2026-12-24 | [S-680], [S-681], [S-683], [S-700], [S-703], [S-708], [S-709] |
| Facilitator | Teams apps > Manage apps > Facilitator > Availability > Edit availability > Specific users or groups | `Update-M365TeamsApp -Id <Facilitator-app-id> -AppAssignmentType UsersAndGroups -OperationType Add -Groups <Facilitator-group-id>`. This adds to the list; remove other inclusions as described below. | Teams Administrator | Microsoft 365 Copilot, an eligible Microsoft 365 base license and Teams | GA; Planner tracking and PowerPoint creation are preview; availability changes take up to 24 hours, rarely up to six days; verified 2026-12-24 | [S-571], [S-690], [S-702] |
| AI-generated meeting notes | Not stated on Learn (2026-12-24) | `Set-SPOTenant -IsCollabMeetingNotesFluidEnabled $true` | SharePoint Administrator | Microsoft 365 Copilot to start Facilitator | GA; tenant-wide, with no group scope; verified 2026-12-24 | [S-571], [S-615] |
| Copilot custom dictionary | Linked: [Copilot settings register](./copilot-settings-baseline.md#copilot-settings-register-values), in the Microsoft 365 admin center | Not documented on Learn | AI Administrator | Microsoft 365 Copilot | Linked; verified 2026-12-24 | [S-486], [S-583] |

### Teams policy register: rationale

A deviation follows the [exception process](../04-governance-operating-model/approvals-and-exceptions.md) with an owner and an expiry.

| Setting | Why | Trade-off | Deviate when | Approver | Privacy and retention |
|---|---|---|---|---|---|
| Meeting Copilot | People get Copilot after the meeting where it's low risk, and no saved transcript is needed where it isn't | General workforce meetings keep more transcripts. Regulated regions have Copilot after the meeting only if someone starts transcription; sensitive roles don't have it, because transcription is Off | A works council agreement or regulator requires another value | AI council | A saved transcript holds what each person said; prompts and responses can be retained even without one [S-633] |
| Meeting transcription | Copilot after the meeting needs it, and Off for sensitive roles is meant to stop a transcript at the source | Sensitive roles have no transcript for minutes or accessibility review | A person in a sensitive role needs transcripts for accessibility | AI council | Off means no Teams transcript of meetings that sensitive roles organize, once the [test meeting](#confirm-the-teams-policies) confirms it [S-678] |
| Meeting recording | Recordings carry voice and video, which a works council or regulator reviews most closely | Meetings that regulated regions and sensitive roles organize have no replay | A region has a signed agreement that covers recording | AI council | Recordings are stored in the organizer's OneDrive or the channel's SharePoint site. Off doesn't stop an external participant's [compliance recording](#recordings-by-other-organizations) [S-677] |
| Intelligent recap | Without this value, a meeting with no transcript can still save an AI summary | The interim Off value also removes recap from the stricter groups' transcribed meetings | A works council agreement rules out AI summaries: keep Off. Moving from the interim to the target value isn't a deviation | AI council | The summary can name people and what they said; it's a Word file in the organizer's OneDrive [S-684] |
| Recording, transcript and summary expiry | 120 days covers a quarter plus follow-up, and it's the Microsoft default | Older meetings can't be replayed unless someone extends the file | A works council agreement or a retention rule from #31 requires another period | AI council | Expired files go to the recycle bin; a Purview retention policy can keep them longer |
| Meeting participant agreement | The prompt follows the organizer, so only On everywhere protects attendees from stricter regions | Participants are muted and asked when they unmute, use the camera or share content; *No* gives a view-only meeting. Room and video devices are only notified, so people in a room aren't asked one by one | The organization has no works council or regulated regions: it may turn this Off | AI council | Answers are in the Purview audit log. They are also in the attendance report, if that report is on and includes the person [S-679] |
| Event recording | Events reach a wide audience, so they follow the organizer's meeting values | Regulated regions and sensitive roles can't publish a replay | A regional event needs a published replay and attendees are told in advance | AI council | Published recordings are visible to the event's audience until they expire |
| Event transcription | One rule for meetings and events is easier to explain | Sensitive roles' events have no transcript | A public event needs a transcript for accessibility | AI council | The transcript names each speaker |
| Calling Copilot | Copilot helps during the call without needing a saved transcript | No Copilot after a 1:1 call, because our users can't transcribe it. A group call follows the meeting policy, so Copilot can work afterward if it was transcribed | A regulator bans AI assistance in calls | AI council | 1:1 calls: neither speech data nor prompts and responses are saved while call transcription is Off [S-674]. Group calls can leave a transcript and a recording where the meeting policy allows them [S-675] |
| Call transcription | A 1:1 call is personal, and callers rarely expect a written record | Sales and service teams have no call transcript | A team must document calls by law or contract | AI council | Off means our users can't create a transcript of a 1:1 call [S-675] |
| Call recording | Same expectation of privacy, and it also covers outside callers | No recording for training or disputes | A team must record calls by law or contract | AI council | Off means our users can't record a 1:1 call [S-675]. A person in a trusted organization still can, and [their organization keeps that recording](#recordings-by-other-organizations) [S-704] |
| Call recording consent | It protects the stricter groups if a deviation later turns call recording on | An extra prompt on calls once recording is allowed | A deviation turns on call recording for the general workforce: turn this On too | AI council | Consent is recorded in the Purview audit log [S-675] |
| Sensitive meeting template | A policy value is only a default that organizers can change; the template locks it | Teams Premium cost for each organizer who uses it | Teams Premium isn't licensed: use the policy-only fallback | AI council | Locks the organizer's option; preventing post-meeting Copilot also requires transcription Off [S-633], [S-678] |
| Facilitator | Its shared notes are a written record, so access opens with each reviewed wave | Teams outside the group take their own notes | A sensitive-role team has a documented need and accepts the written record | AI council | Notes are a file in the starter's OneDrive; Purview retains them through the OneDrive location [S-691] |
| AI-generated meeting notes | The setting is tenant-wide, so scoping happens through Facilitator's availability instead | No way to turn notes off for one group here | The AI council withdraws Facilitator for the whole tenant | AI council | Notes don't inherit the meeting's sensitivity label [S-571] |
| Copilot custom dictionary | Decided at the linked home | Decided at the linked home | Decided at the linked home | none | Decided at the linked home |

### Sensitive meeting template

One custom template covers sensitive meeting types, such as board, personnel and legal meetings. It locks *Allow Copilot* to *Only during the meeting* [S-680].

- **Sensitive roles**: a meeting template policy sets it as the default, so it's applied automatically to new meetings they schedule [S-681].
- **Everyone else**: any organizer with Teams Premium can choose it, as long as their own meeting template policy doesn't hide it [S-709]. A manager who holds a personnel meeting is the typical case.
- **License**: every organizer who uses it needs Teams Premium [S-683].
- **What it can't do**: Learn lists no template option that turns transcription off. An organizer outside the sensitive roles group can still start a transcript in a meeting that uses the template. If a transcript is saved, Copilot can be used after the meeting despite the locked option [S-633]. The sensitive roles meeting policy turns transcription off [S-678].
- **Where it can't be chosen**: people can't pick a custom template in Outlook on the web or Outlook for Mac, but a default template works there [S-682].
- **Fallback without Teams Premium**: rely on the sensitive roles policy alone. The organizer can then change the Copilot option. If they pick *During and after the meeting*, Copilot needs a transcript and none can start, so nobody can use Copilot in that meeting. Run the separate [unlocked-template test](#confirm-the-teams-policies) whenever a sensitive-role organizer doesn't have the locked template.

### Facilitator by stage

Facilitator writes shared AI notes in a meeting, even when no transcript is saved [S-692]. Its availability changes by stage.

| Stage | General workforce | Works council or regulated regions | Sensitive roles |
|---|---|---|---|
| Foundation | Scoped pilot: named AI council and program team members with a Copilot license | Scoped pilot: the same named, licensed members, only in regions the works council has cleared | Not available |
| Controlled pilot | Licensed users in the wave | Licensed users in the wave, once the works council has cleared their region | Not available |
| Production | Licensed users in every launched wave | Licensed users in every launched wave, in cleared regions | Not available |
| Scale | All licensed users | All licensed users in cleared regions | Not available |

- **Early use at Foundation**: section 10 opens Microsoft 365 Copilot at Controlled pilot, and allows earlier use as a scoped pilot under that stage's controls ([capability unlock](../10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-capability-unlock)). Those controls must be in place for the named members first.
- **Sensitive roles**: they stay out at every stage, even when their wave or the AI council group gets Facilitator. The AI council can approve an exception.
- **Preview**: Planner task tracking and PowerPoint creation are in public preview (verified 2026-12-24) [S-571]. Don't rely on them for records.

To set it up:

1. Before granting access, confirm that *Loop experiences in Teams* for Facilitator in meetings is on [S-571] and that the tenant-wide AI-generated meeting notes setting is on as listed in the register. If you have to change either one, note its old value for [recovery](#recover-from-a-wrong-teams-policy).
2. Create `<Facilitator group>`, leaving out everyone in the sensitive roles group and every region the works council hasn't cleared. Teams has no exclusion list for app availability [S-690], so the group itself must be right.
3. Note who has the app now: everyone, or which users and groups. Then, in the Teams admin center, select *Specific users or groups* and leave only `<Facilitator group>` in the availability list. Remove all other user and group inclusions. If using PowerShell, add the group with the command in the register, then use `Update-M365TeamsApp -Id <Facilitator-app-id> -AppAssignmentType UsersAndGroups -OperationType Remove` with `-Users <other-user-ids>` and/or `-Groups <other-group-ids>` for any remaining inclusions [S-690], [S-702]. Verify that the group is the only entry.
4. Allow time for changes to reach users (typically up to 24 hours; see the configuration table). Test that an eligible group member can start Facilitator and see the shared notes, and that a sensitive-role user can't start it.
5. Before each wave, add its eligible licensed users, then repeat the tests.

### What Teams keeps after a meeting or call

*Only during the meeting* means that Copilot itself saves no transcript. It doesn't mean that nothing is kept.

| Record | Kept without a transcript? | Where it's kept | What decides how long |
|---|---|---|---|
| Copilot prompts and responses in meetings | **Can be kept**, depending on Purview retention policies, even with recording and transcription off [S-633] | Teams meeting storage and eDiscovery search locations not verified here | Applicable Purview retention policy; Teams meeting policy location not verified here |
| AI summary (intelligent recap) | **Yes**, for a scheduled meeting whose organizer has a Copilot license [S-684], unless the Intelligent recap value prevents it. It can name people and what they said | A Word file in the organizer's OneDrive, covered by eDiscovery and legal hold [S-684] | Expires after 120 days |
| Facilitator notes | **Yes** | A file in the OneDrive of the person who started Facilitator [S-571] | Purview retention, location "OneDrive accounts" [S-691] |
| Prompts to Facilitator and its responses | **Yes** | The meeting chat, visible to everyone in the meeting except external participants [S-571] | Purview retention, location "Teams chats" [S-691] |
| Transcript | Not applicable | With the recording: the organizer's OneDrive, or the channel's SharePoint site [S-678], [S-686] | Expires after 120 days |
| Recording | Not applicable | The organizer's OneDrive, or the channel's SharePoint site [S-677] | Expires after 120 days; a published event recording after 30 days, extendable to 90 |

- **A transcript can still appear**: with *Only during the meeting*, anyone who can transcribe can start one [S-633]. Only the sensitive roles policy turns transcription off.
- **AI summaries until the new recap controls arrive**: both stricter groups have recap Off. General workforce meetings set to *Only during the meeting* can still save a summary ([known limitations](#teams-policy-known-limitations)).
- **Expiry isn't deletion**: an expired file moves to the recycle bin, and a Purview retention policy can keep it longer [S-686].
- **Facilitator notes and labels**: the notes don't inherit the meeting's sensitivity label [S-571]. If the content needs one, apply it to the notes file in the Loop app or OneDrive. Notes labeled there can't be opened in Teams afterward, so tell participants where to find them [S-571].
- **1:1 calls**: with call transcription Off, neither the speech data nor what a user asks Copilot is saved after the call [S-674]. Group calls follow the meeting policy, so they can leave a transcript and a recording.
- **End-to-end encryption**: Copilot isn't available in end-to-end encrypted meetings or calls [S-633], [S-674].
- **Learn gap (2026-12-24)**: the Teams page confirms that prompts and responses can be kept without a transcript [S-633]. The general Purview retention page [S-104] doesn't establish the storage, eDiscovery search, or retention policy location for Teams meeting prompts and responses. Confirm those details with the retention owner before relying on them for compliance evidence.
- **Voice and face profiles**: Teams allows enrollment by default, and this baseline doesn't set it ([known limitations](#teams-policy-known-limitations)).

This page doesn't set retention periods for Purview. Section 05 has the [retention guidance](./compliance-and-privacy.md#compliance-obligations-and-evidence), and the [audit and retention baseline (#31)](https://github.com/PerfectThymeTech/copilot-north-star/issues/31) will design the policies.

### Recordings by other organizations

Our Teams policies control what our own people can record. They don't stop these two recordings:

- **Compliance recording**: if an external participant's organization requires compliance recording, it records the meeting or call, whatever our Meeting recording value is. Organizers, co-organizers and presenters are notified and can remove that person [S-677].
- **1:1 calls with a trusted organization**: the other person can record the call if their own organization's calling policy allows it, no matter who called. They can't start a recording in meetings we host, and guests can't start one at all [S-704].

Before a sensitive role meets or calls someone outside the organization, treat a recording by the other side as possible.

### Teams meeting and call edge cases

| Case | What happens |
|---|---|
| Group call | Copilot follows the calling policy. Transcription, recording and consent follow the meeting policy, so a general workforce group call can be recorded and transcribed. Our users can't do that in a 1:1 call [S-674], [S-675] |
| 1:1 call that becomes a group call | The recording, transcript and related content stay with the original 1:1 chat. People added later can't open them after the call (Learn known limitation) [S-674] |
| Organizer sets Copilot to *Off* | Nobody can use Copilot in that meeting, and Teams recording and transcription are off, whatever the policies say [S-633]. An external participant's compliance recording can still run [S-677] |
| Facilitator in a mixed meeting | Facilitator follows the person who starts it, not the organizer, and the notes go to that person's OneDrive [S-571]. Attendees in a sensitive role or an uncleared region can therefore appear in the notes, because any licensed presenter with access can start it |
| External or unlicensed participant | Only licensed users can use Copilot or start Facilitator [S-633], [S-571]. Unlicensed people in our organization still see Facilitator's notes, prompts and responses; external participants don't. Facilitator isn't supported in external meetings (2026-12-24) [S-571] |
| External participant under compliance recording | Their organization records the meeting or call, even when recording is Off for a sensitive-role organizer [S-677]. See [Recordings by other organizations](#recordings-by-other-organizations) |
| 1:1 call with someone in a trusted organization | Our users can't record it. The other person can, under their own organization's policy [S-704] |
| Meeting organized by another organization | That organization's settings apply, so our stricter values don't protect our people there |
| Meeting started from a Teams Rooms or shared device account | A room account in neither stricter group is on Global, so plan for general workforce values [S-687]. Learn doesn't state which values a meeting started from a room takes (2026-12-24), so test it before a stricter group relies on it. In any meeting that requires participant agreement, a Teams Rooms device is consented automatically and only notified, so people in the room aren't asked one by one [S-679] |
| Town hall (event optimized for a large audience) | Only organizers, co-organizers and presenters can use Copilot during the event [S-633] |

## Recommendations

### Assign the Teams policies

Finish all steps **at least two working days before the first adoption wave**.

1. **Export** what recovery needs, before you change anything:
   - the current meeting, events and calling policies, including Global, with every value;
   - every group assignment of these policy types, with group, policy and rank, from `Get-CsGroupPolicyAssignment -PolicyType <type>` [S-688]. A group other than our two is an *older group* below;
   - the effective policy and its source for every in-scope user in all three populations: user, policy type, policy name, and direct or group. List Teams users with `Get-CsOnlineUser` and identify the general workforce as the in-scope users in neither group [S-705]. For each user and policy type, run `Get-CsUserPolicyAssignment -Identity <user> -PolicyType <type>` and expand `PolicySource`: `Direct` is a direct assignment, `Group` names the group [S-688], [S-697];
   - the effective policies of one recovery test user per population, including a general workforce user;
   - the same for meeting template policies, if you're rolling out the sensitive meeting template. `Get-CsTeamsMeetingTemplatePermissionPolicy` lists which templates each policy hides and which one is its default, including Global [S-708].
2. **Create** custom meeting, events and calling policies for both groups with the values above. If using the sensitive meeting template, create it and set it as the default in a custom meeting template policy for sensitive roles only. Don't change Global yet.
3. **Assign both groups** their meeting, events and calling policies, sensitive roles at rank 1 and regulated regions at rank 2. Use the `Grant` cmdlets, for example `Grant-CsTeamsMeetingPolicy -Group <group-id> -PolicyName <policy> -Rank 1` [S-699]. `New-CsGroupPolicyAssignment` will be deprecated [S-696]. If using the sensitive meeting template, assign its policy only to the sensitive roles group at rank 1, using the command in the register.
4. **Resolve conflicting assignments** once the group assignments have completed, for every policy type and all three populations. Change only what the export lists. Keep exceptions approved by the AI council; those aren't conflicts.
   - **Direct assignments**: a direct assignment takes precedence over both group and Global policies. Remove it if it would keep the user on a different policy than the one intended for their population. Use the `Grant` cmdlet for the policy type, for example `Grant-CsTeamsMeetingPolicy -Identity <user> -PolicyName $null` [S-688].
   - **Older group policies**: a group policy takes precedence over Global, so a general workforce member of an older group never gets Global, even without a direct assignment. It's a conflict if any value differs from the general workforce values. Remove the group's assignment, for example `Grant-CsTeamsMeetingPolicy -Group <older-group-id> -PolicyName $null` [S-688]. If some members have an approved exception, assign them that policy directly first. If the group still needs the policy's other settings, edit only the values that differ. First check everyone who gets that policy, directly or through any group: the new values must be right for all of them.
   - **Meeting template policies**: for sensitive roles, remove a direct assignment to any other template policy. For everyone else, find the policy in effect for each user. If it hides the sensitive meeting template, select the template under *Hidden templates*, then *Show* [S-709]. If it sets that template as the default, select *Remove as default* [S-681]. Leave Global for step 6.
5. **Confirm both groups**, and that no conflict is left, as described in the next section.
6. **Change Global last**, and only after step 5 passes. If the Global meeting template policy hides the sensitive meeting template, show it there too, but don't make it the default.

**Without Teams Premium:** use the policy-only fallback. Skip the template export, creation, assignment, visibility and confirmation; still apply and confirm the meeting, events and calling policies.

**Why Global comes last.** Microsoft recommends setting Global first [S-687]. This baseline differs on purpose: a group assignment can take 24 hours or more to reach everyone [S-688]. If Global changed first, people in the stricter groups would run on the general workforce values until then, for example with recording on.

**Group limits** [S-688], [S-696]:

- Only direct members get the policy; nested groups don't count.
- Groups with hidden membership can't be used.
- Up to 50,000 users per group are recommended.
- One policy type can be assigned to at most 64 groups.

**Before each later wave**, recheck the membership of both groups, `<Facilitator group>` and every older group that keeps its own policy. Look up every member added since the last check, one by one, because Learn doesn't say that the Activity log lists membership changes.

### Confirm the Teams policies

1. In the Teams admin center, open Dashboard > Activity log. The meeting, events and calling assignments for each group must show *Completed*, without errors and for the expected number of users. Check the sensitive roles template assignment the same way only if it was made.
2. Look up one test user per group, if possible one whose direct assignment you removed: `Get-CsUserPolicyAssignment -Identity <user> -PolicyType TeamsMeetingPolicy` [S-697]. Repeat for the other policy types assigned to that group. The result must name the expected policy. Then read every custom policy of both groups with the matching `Get` cmdlet and compare each value with the [values table](#teams-policy-register-values) [S-698], [S-706], [S-707]. The sensitive roles template policy must have the sensitive meeting template as its default [S-708].
3. **If the log doesn't list an assignment, look up every member of that group.** Learn pages differ on whether the log includes assignments made with PowerShell [S-687], [S-689]. In all cases, repeat the user lookup from the export step for every policy type and all three populations. No conflicting direct or older group assignment may remain, even when every test user passes. A user who still gets an older policy passes only if it's an approved exception or its values now match the values table.
4. After you change Global, look up general workforce test users who should get Global: if possible, one whose conflicting direct assignment was removed, and one member of each older group whose assignment was removed. The command returns nothing, which is correct: Global applies. One passing user doesn't replace the full lookup in step 3. Read the Global values directly with `Get-CsTeamsMeetingPolicy -Identity Global`, `Get-CsTeamsEventsPolicy -Identity Global` and `Get-CsTeamsCallingPolicy -Identity Global`, and compare each value with the values table [S-698], [S-706], [S-707].
5. Hold one test meeting and one 1:1 test call per population, and compare the results with the values above:
   - **Meeting**: check the organizer's default Copilot option, whether a transcript is saved and whether the organizer can record. Where a transcript or recording can start, check that another participant is asked to agree.
   - **1:1 call** between two of our users: a participant with a Microsoft 365 Copilot license can use Copilot, and neither user can record or transcribe.
6. Use the general workforce test meeting as a control for the sensitive-role test. After checking the organizer defaults, set both test meetings to *Only during the meeting* (leave it locked where the template applies). Use the same general workforce tester, with transcription enabled in their effective policy and the same eligible role (for example, presenter) in both meetings. Confirm that the tester can start transcription with the general workforce organizer, then that they can't with the sensitive-role organizer. Both results are required: failure in the control meeting makes the test inconclusive. Learn pages differ on this: one says the organizer and the person who starts it both need transcription [S-678], the other suggests a participant can start it [S-633]. This baseline follows the first.
7. If any sensitive-role organizers lack the locked template (always the case without Teams Premium), hold a separate sensitive-role test meeting without it. Have the organizer select *During and after the meeting*. The same transcription tester, in the same eligible role, must be unable to start transcription. A participant with a Microsoft 365 Copilot license must be unable to use Copilot. As a control, verify that the same licensed participant can use Copilot in the general workforce test meeting after transcription starts; otherwise the Copilot result is inconclusive.
8. If you rolled out the sensitive meeting template, test it in Teams on Windows, Mac or the web [S-683], at least 24 hours after the last template or template policy change:
   - For each template policy that a Teams Premium organizer outside the sensitive roles gets, including Global, one such organizer can select the template for a new meeting. It isn't applied unless they select it.
   - A new meeting of a sensitive-role organizer with Teams Premium has the template applied automatically, with *Allow Copilot* locked to *Only during the meeting*.

The check has failed if the log shows errors or too few users, a conflicting direct or older group assignment remains in any population, a value differs from the values table, an assignment or policy was changed that wasn't exported or wasn't a conflict, a nested-group member gets Global, a test meeting or call doesn't show the expected result, a required control fails, a template test fails, anyone can start a transcript in either sensitive-role test meeting, Copilot works in the unlocked *During and after the meeting* test, or a sensitive role can start Facilitator. Leave Global unchanged until steps 1 to 3 pass. **The wave waits until all required checks pass.**

### Recover from a wrong Teams policy

1. Pause the wave.
2. Restore the exported Global values first.
3. Undo the direct assignments you removed or added. Make exactly one change per user and policy type, with the `Grant` cmdlet for that type [S-688]:
   - **The export lists a direct policy for the user**: restore it, even if you added another one for an exception: `Grant-CsTeamsMeetingPolicy -Identity <user> -PolicyName <exported policy>`. Don't remove the added one first, or the user falls back to a group policy or Global in between. A direct assignment wins, so these users are back on their old policy whatever their group has.
   - **The export lists none**: remove the one you added: `Grant-CsTeamsMeetingPolicy -Identity <user> -PolicyName $null`.
4. Restore the exported values of every shared policy you edited. Then restore the group assignments: first remove the new ones of our two groups with `-Group <group-id> -PolicyName $null`, so that people fall back to the next rank or to Global [S-688]. Then assign the removed or replaced ones again from the export, starting with the highest rank, because a rank is a position in the list [S-696].
5. If you rolled out the sensitive meeting template, do steps 2 to 4 for the meeting template policies too. That restores which templates each policy hides, and its default.
6. For Facilitator, remove a single person from `<Facilitator group>`. To undo the whole rollout, restore the app availability you noted, and any Loop or meeting notes setting you changed.
7. Read the restored policies with `Get-CsTeamsMeetingPolicy -Identity Global`, `Get-CsTeamsEventsPolicy -Identity Global` and `Get-CsTeamsCallingPolicy -Identity Global` [S-698], [S-706], [S-707]. Do the same for every shared policy you edited, and for the meeting template policies if you rolled out the template [S-708]. Compare every returned policy value with the export. Check the restored group assignments and ranks against the export. For each affected policy type, look up every user whose direct assignment you restored or removed, every member of an older group whose assignment or policy you changed, and the recovery test user from each population, including the general workforce. Compare the assignments and effective policies with the export. An empty user result identifies Global; it doesn't verify Global's values [S-697]. **Keep the wave paused if any value or assignment differs.**

Keep the new policies until step 7 passes; an unassigned policy affects nobody. Don't edit the sensitive meeting template to recover: an edit also changes meetings already scheduled with it [S-680]. Check meetings that are already scheduled before you rely on the restored values. Transcripts, recordings and notes that already exist stay until they expire or someone deletes them.

## Diagrams

### D-05-27 – What a meeting policy value leads to

**Tier**: generic

```mermaid
flowchart LR
    accTitle: What a meeting policy value leads to
    accDescr: Three rows, one per population. General workforce: the default is during and after and can change; the transcript is saved and the assistant works during and after once transcription starts. Regulated regions: the default is only during and can change; the assistant works during, and after only if a transcript is saved. Sensitive roles: the default is only during and is locked; transcription is off, so no transcript is saved and the assistant works only during.
    A1["General workforce<br/>Transcript saved by default"] --> A2["Organizer default:<br/>during and after<br/>(can change)"] --> A3{"Transcript saved?<br/>Yes, once transcription starts"} --> A4["During: yes, once transcription starts<br/>After: yes, from the transcript"]
    B1["Regulated regions<br/>No transcript needed"] --> B2["Organizer default:<br/>only during<br/>(can change)"] --> B3{"Transcript saved?<br/>No, unless someone starts one"} --> B4["During: yes<br/>After: no, unless a transcript is saved"]
    C1["Sensitive roles<br/>Transcription off, locked template"] --> C2["Organizer default:<br/>only during<br/>(locked)"] --> C3{"Transcript saved?<br/>No"} --> C4["During: yes<br/>After: no"]
```

**Legend**: Each row is one population. From left to right: the policy value, the organizer's default, whether a transcript is saved, and when the AI assistant works. Rectangles are settings and outcomes; diamonds are the transcript question.

**Caption**: Supports deciding which meeting policy value a population gets, by what it saves and when the assistant works.

**Description**: For the general workforce, the default is *During and after the meeting*. Once transcription starts, a transcript is saved and the assistant works during and after. For regulated regions, the default is *Only during the meeting*. The assistant works during, and after only if someone starts transcription and a transcript is saved. Both groups can change the default. For sensitive roles, the template locks the choice to *Only during the meeting* and the policy turns transcription off, so no transcript is saved and the assistant is unavailable afterward. Every row follows the organizer, so attendees from another population get the organizer's row.

**Sources**: Facts only: [S-633], [S-678], [S-680].

### D-05-28 – Copilot in Teams meetings by policy value

**Tier**: product-specific

![Three rows from left to right show, for general workforce, regulated regions and sensitive roles, the Teams meeting policy value, the organizer's default, whether a transcript is saved and when Copilot works.](./diagrams/teams-meeting-policy-baseline.drawio.svg)

**Steps**:

1. The platform owner sets the meeting policy value for each population in the Teams admin center.
2. The organizer gets that value as the default Copilot option. Only the sensitive meeting template locks it.
3. The transcription value decides whether a transcript can be saved. A Microsoft Purview retention policy can keep prompts, responses and transcripts longer.
4. The result decides whether Copilot works during the meeting, after it, or both.

**Legend**: Each row is one population; the numbers match the steps. Solid arrows show how one setting leads to the next. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Teams [S-559], Microsoft Purview [S-559] and Microsoft 365 Copilot [S-558].

**Caption**: Supports deciding which Teams meeting policy to assign to each population.

**Description**: General workforce meetings use `EnabledWithTranscriptDefaultOn`: Copilot works during and after the meeting once transcription starts. Regulated regions use `Enabled`: Copilot works during the meeting, and after it only if someone saved a transcript. Sensitive roles use `Enabled` with transcription off and the locked template: Copilot works only during the meeting. Without Teams Premium, their organizers can change the option.

**Sources**: [S-633], [S-678], [S-693], [S-680], [S-681], [S-558], [S-559].

## Security, governance, and measurement implications

- **Security**: the two groups and `<Facilitator group>` decide who is protected. Treat changes to their membership as access changes, with a named owner and a record.
- **Governance**: the AI council approves deviations. A works council agreement can require stricter values than this page.
- **Measurement**: keep the exports, the Activity log result, the user lookups and the test meeting results as evidence for the wave and the next [gate review](../10-roadmap-maturity/gate-reviews.md).

## Known limitations and status

### Teams policy known limitations

- **Recap controls still rolling out (2026-12-24)**: the controls that separate transcribed meetings from others aren't in every tenant yet [S-685]. Until they arrive:
  - Regulated regions and sensitive roles use the interim value Off, which also removes recap from their transcribed meetings.
  - The general workforce stays unchanged. Its meetings set to *Only during the meeting* can still save an AI summary.
- **Call recording consent (2026-12-24)**: Learn pages conflict on whether it's released [S-675], [S-695]. Don't rely on the prompt until a test call shows it.
- **Meeting Copilot values (2026-12-24)**: the cmdlet reference lists two values and the feature page four [S-633], [S-693]. If the cmdlet rejects a value, set it in the admin center.
- **Template errors (2026-12-24)**: default templates can cause errors when the meeting Copilot value is *On with saved transcript required* [S-681]. No policy in this baseline uses that value.
- **Existing files**: expiry and recap values apply to new meetings and files only.
- **Voice and face enrollment isn't covered here (2026-12-24)**: Teams can recognize speakers from a voice and face profile. A separate policy, `CsTeamsAIPolicy`, allows enrollment by default, and each user must opt in [S-701]. The profile is biometric data, so decide on it separately before you consult a works council.

## Deferred detail

- Deferred: tenant group names, membership lists and assignment evidence (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Security, compliance, and responsible AI overview](./index.md)
- [Copilot settings baseline](./copilot-settings-baseline.md)
- [Identity baseline](./identity-baseline.md)
- [Decision log](../12-appendix/decision-log.md)
- [Compliance and privacy](./compliance-and-privacy.md)
- [Adoption strategy](../07-adoption-change/adoption-strategy.md)
- [Capabilities and controls](../10-roadmap-maturity/capabilities-and-controls.md)

## References

- [S-104] Learn about retention for Copilot and AI apps: https://learn.microsoft.com/en-us/purview/retention-policies-copilot
- [S-160] Microsoft Copilot requirements: https://learn.microsoft.com/en-us/copilot/plan/microsoft-copilot-requirements
- [S-486] Configure Microsoft Copilot settings in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/copilot/implement/configure-copilot-admin-center
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
- [S-571] Set up Facilitator in Microsoft Teams: https://learn.microsoft.com/en-us/microsoftteams/facilitator-teams
- [S-583] Manage custom dictionaries for Microsoft Teams meetings and events: https://learn.microsoft.com/en-us/microsoftteams/copilot-custom-dictionary
- [S-615] Set-SPOTenant: https://learn.microsoft.com/en-us/powershell/module/microsoft.online.sharepoint.powershell/set-spotenant?view=sharepoint-ps
- [S-632] Use Microsoft Teams administrator roles to manage Teams: https://learn.microsoft.com/en-us/microsoftteams/using-admin-roles
- [S-633] Manage Microsoft Copilot in Teams meetings and events: https://learn.microsoft.com/en-us/microsoftteams/copilot-teams-transcription
- [S-674] Manage Microsoft Copilot in Teams calls: https://learn.microsoft.com/en-us/microsoftteams/copilot-teams-calling-transcription
- [S-675] Configure call recording, transcription, and captions in Teams: https://learn.microsoft.com/en-us/microsoftteams/call-recording-transcription-captions
- [S-676] Overview- Recording and transcription for Teams meetings, events, and calls: https://learn.microsoft.com/en-us/microsoftteams/recording-transcription-overview
- [S-677] Manage Teams recording policies for meetings and events: https://learn.microsoft.com/en-us/microsoftteams/meeting-recording
- [S-678] Admins- Manage transcription and captions for Teams meetings: https://learn.microsoft.com/en-us/microsoftteams/meeting-transcription-captions
- [S-679] Manage participant agreement for recording and transcription: https://learn.microsoft.com/en-us/microsoftteams/participant-agreement-recording-transcription
- [S-680] IT admins - Create a custom meeting template in Microsoft Teams: https://learn.microsoft.com/en-us/microsoftteams/create-custom-meeting-template
- [S-681] Set a custom meeting template as the default in Microsoft Teams: https://learn.microsoft.com/en-us/microsoftteams/custom-meeting-templates-set-default
- [S-682] Overview of custom meeting templates in Microsoft Teams: https://learn.microsoft.com/en-us/microsoftteams/custom-meeting-templates-overview
- [S-683] Microsoft Teams Premium - Overview for admins: https://learn.microsoft.com/en-us/microsoftteams/enhanced-teams-experience
- [S-684] Intelligent recap in Teams meetings without saving transcripts: https://learn.microsoft.com/en-us/microsoftteams/intelligent-recap-without-saving-transcripts
- [S-685] Manage intelligent recap for Teams meetings: https://learn.microsoft.com/en-us/microsoftteams/manage-intelligent-recap-meetings
- [S-686] Manage Teams recording expiration policy: https://learn.microsoft.com/en-us/microsoftteams/manage-teams-recording-expiration-policy
- [S-687] Assign policies in Teams – getting started: https://learn.microsoft.com/en-us/microsoftteams/policy-assignment-overview
- [S-688] Assign policies to users and groups: https://learn.microsoft.com/en-us/microsoftteams/assign-policies-users-and-groups
- [S-689] View your policy assignments in the Activity log in the Microsoft Teams admin center: https://learn.microsoft.com/en-us/microsoftteams/activity-log
- [S-690] App centric management to manage user access to Teams apps: https://learn.microsoft.com/en-us/microsoftteams/app-centric-management
- [S-691] Use Microsoft Purview to manage data security & compliance for Microsoft Facilitator: https://learn.microsoft.com/en-us/purview/ai-teams-facilitator
- [S-692] Facilitator in Microsoft Teams meetings: https://support.microsoft.com/en-us/teams/copilot/facilitator-in-microsoft-teams-meetings
- [S-693] Set-CsTeamsMeetingPolicy: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/set-csteamsmeetingpolicy
- [S-694] Set-CsTeamsEventsPolicy: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/set-csteamseventspolicy
- [S-695] Set-CsTeamsCallingPolicy: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/set-csteamscallingpolicy
- [S-696] New-CsGroupPolicyAssignment: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/new-csgrouppolicyassignment
- [S-697] Get-CsUserPolicyAssignment: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/get-csuserpolicyassignment
- [S-698] Get-CsTeamsMeetingPolicy: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/get-csteamsmeetingpolicy
- [S-699] Grant-CsTeamsMeetingPolicy: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/grant-csteamsmeetingpolicy
- [S-700] Grant-CsTeamsMeetingTemplatePermissionPolicy: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/grant-csteamsmeetingtemplatepermissionpolicy
- [S-701] Overview and configuration of voice and face enrollment: https://learn.microsoft.com/en-us/microsoftteams/rooms/voice-and-face-recognition
- [S-702] Update-M365TeamsApp: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/update-m365teamsapp
- [S-703] Set-CsTeamsMeetingTemplatePermissionPolicy: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/set-csteamsmeetingtemplatepermissionpolicy
- [S-704] Introduction to recording Microsoft Teams calls, meetings, and events: https://learn.microsoft.com/en-us/microsoftteams/teams-recording-policy
- [S-705] Get-CsOnlineUser: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/get-csonlineuser
- [S-706] Get-CsTeamsEventsPolicy: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/get-csteamseventspolicy
- [S-707] Get-CsTeamsCallingPolicy: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/get-csteamscallingpolicy
- [S-708] Get-CsTeamsMeetingTemplatePermissionPolicy: https://learn.microsoft.com/en-us/powershell/module/microsoftteams/get-csteamsmeetingtemplatepermissionpolicy
- [S-709] Manage meeting templates in Microsoft Teams: https://learn.microsoft.com/en-us/microsoftteams/manage-meeting-templates
