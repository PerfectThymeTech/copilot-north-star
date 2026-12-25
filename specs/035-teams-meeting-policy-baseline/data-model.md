# Data model: Teams policy register

These are Markdown records, not tenant objects. The values come from
[FR-005, FR-009 and FR-010](spec.md#functional-requirements); this file doesn't repeat them.

## Records

| Record and key | Fields and rules |
|---|---|
| Population: name | Membership (who belongs, who nominates or confirms), maintainer of the group, policy placeholder, rank. Sensitive roles rank 1, regulated regions rank 2, general workforce uses Global. The general workforce and regulated region values are marked "North Star default, adjustable". A user has one effective population. |
| Setting value: setting name | Microsoft default, value per population (general workforce, works council or regulated regions, sensitive roles), stages. Exactly one value per cell. Stages is "All stages" or "By stage" with a link to the Facilitator table. |
| Setting configuration: setting name | Admin center path, PowerShell cmdlet with parameter and value, role, license, status with date, sources. Where Learn has no parameter: "not documented on Learn". |
| Setting rationale: setting name | Why, trade-off, deviate when, approver, privacy and retention. One line each. |
| Meeting outcome: meeting value | Results: organizer default, can the organizer change it, transcript saved, Copilot during, Copilot after. Three rows. |
| Facilitator stage: stage | Availability for each population, at Foundation, Controlled pilot, Production and Scale. |
| Employee message | Fields: subject, audience, body, call to action, owner, like the other eight templates. Must mention the organizer rule; that people are muted when recording or transcription starts and are asked when they unmute, use the camera or share content; that Teams Rooms, supported third-party video devices and dial-ins to one-to-one calls are consented automatically and only notified when participant agreement applies; and that another organization can still record. |

## Settings

The 16 setting names, spelled the same in all three tables and the checklist:

1. Meeting Copilot
2. Meeting transcription
3. Meeting recording
4. Intelligent recap
5. Recording, transcript and summary expiry
6. Meeting participant agreement
7. Event recording
8. Event transcription
9. Calling Copilot
10. Call transcription
11. Call recording
12. Call recording consent
13. Sensitive meeting template
14. Facilitator
15. AI-generated meeting notes
16. Copilot custom dictionary

- Event recording and Event transcription each name both the webinar and the town
  hall parameter.
- Copilot custom dictionary is link-only. Its value and rationale cells say "Linked"
  or "Decided at the linked home", its approver is `none`, and its path links to the
  Copilot settings register.
- Every other approver is `AI council`.

## Meeting outcomes

| Population's meeting value | Organizer default | Transcript saved | Copilot during | Copilot after |
|---|---|---|---|---|
| General workforce: `EnabledWithTranscriptDefaultOn`, transcription On | During and after; can change | Yes, once transcription starts | Yes, once transcription starts | Yes, from the transcript |
| Regulated regions: `Enabled`, transcription On | Only during; can change | No, unless someone starts it | Yes | No, unless a transcript is saved |
| Sensitive roles: `Enabled`, transcription Off, locked template | Only during; locked (without Teams Premium: can change) | No | Yes | No |

Without Teams Premium, a sensitive-role organizer can pick *During and after the
meeting*. No transcript can start (the test meeting confirms it, FR-006), so Copilot then isn't available at all.

## State changes

- **Rollout**: policies, group and direct assignments exported → custom policies created →
  groups assigned → conflicting direct
  and older group assignments resolved, hidden template shown → effective policies confirmed → Global changed → wave starts. A
  failed check returns to group assignment, and Global stays unchanged until it passes.
- **Recovery**: wave paused → Global restored → direct assignments restored → edited shared policies, group and
  template policy assignments restored or removed → Facilitator availability restored →
  Global values, assignments and effective policies match the export → wave resumes.
- **Intelligent recap**: interim value → target value once the tenant has the controls.
- **Facilitator at Foundation**: Controlled pilot controls in place → named members with
  Copilot licenses added to the group → scoped pilot → each wave's users from Controlled pilot.
- **Facilitator in a regulated region**: not available → cleared by the works council →
  named, licensed members can join the scoped pilot at Foundation → the region's licensed
  users added to the group with its wave.

## Mechanical checks

Added to `tools/validate-docs.ps1`. Each failure names the check and the setting.

| Check | Fails when |
|---|---|
| T1 | The page or one of its three register tables is missing or malformed, a register heading is repeated, a register section has more than one table, or a table's columns differ from this model. |
| T2 | A row has a missing or empty cell. |
| T3 | One of the 16 settings is missing, repeated or unknown in any of the three tables. |
| T4 | A configuration row has no dated status or no `[S-nnn]` source, or an approver isn't `AI council` (`none` for the dictionary). |
| T5 | A setting doesn't have exactly one checkbox under "Teams policy register items" in the revalidation checklist, or a required inbound link is missing (section 05 index, Copilot settings register, compliance and privacy, communication templates), or the works council section of change management doesn't link to the employee message with its exact heading anchor. |
