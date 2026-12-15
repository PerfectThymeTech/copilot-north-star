---
title: SharePoint oversharing controls
section: 05-security-compliance-responsible-ai
status: foundation
audience: [security and compliance reviewer, platform owner, business-unit governance lead, operations and support]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: Keeping the control paths, evidence rules and rollback steps together lets a reviewer follow a finding to a wave decision without switching runbooks.
---

# SharePoint oversharing controls

## Summary

Set the [tenant sharing defaults](#tenant-sharing-defaults) and simulate the [lifecycle policies](#lifecycle-policy-plan) before the first wave. For each [oversharing wave](./oversharing-remediation.md#oversharing-wave-process), follow the [site remediation runbook](#site-remediation-runbook) and use the [control register](#control-register) for the exact action. Fix the grant whenever possible. Hiding a site from search doesn't stop someone opening a file they can already reach.

## Purpose and audience

The security and compliance reviewer decides whether the evidence supports wave closure. Operations and support collect reports, site owners correct permissions, and the platform owner applies approved restrictions. These are commercial-cloud recommendations (DR-145 in the [decision log](../12-appendix/decision-log.md)), not Microsoft defaults.

## Key considerations

Paths start in the **SharePoint admin center** unless otherwise stated. **SAM** means the SharePoint Advanced Management capabilities available to SharePoint administrators with an eligible base subscription and at least one assigned Microsoft Copilot license. Check entitlement before relying on them. Restricted site creation by apps requires the SAM Plan 1 add-on and is out of scope [S-092], [S-610].

Use the current SharePoint Online Management Shell as a SharePoint Administrator. Connect with `Connect-SPOService -Url <admin-url>` and replace placeholders only in the organization's annex [S-610]. Read the **Removal** column before making a change. A report or a review isn't a persistent restriction to undo.

### Control register

Fixed recommendations apply from Foundation through Scale. **Site settings** means **Sites > Active sites > select site > Settings**. **Reports** below means **Reports > Data access governance**. **Lifecycle** means **Policies > Site lifecycle management**.

| Control | Wave step | Path | PowerShell | North Star use | Removal | License | Status | Sources |
|---|---|---|---|---|---|---|---|---|
| Restricted Content Discovery | Temporary control | Site settings > Restrict content from Microsoft Copilot > Save | `Set-SPOSite -Identity <site-url> -RestrictContentOrgWideSearch $true`; `Set-SPOTenant -DelegateRestrictedContentDiscoverabilityManagement $false` | RCD off unless discovery alone needs temporary protection. Keep delegation off; only SharePoint administrators apply it. | After a verified fix, set `-RestrictContentOrgWideSearch $false` on that site. Leave delegation off. | SAM with Copilot | Available 2026-12-14 | [S-092], [S-593] |
| Restricted SharePoint Search | Scope | PowerShell only; inspect the allow list (up to 100 sites) | `Get-SPOTenantRestrictedSearchMode`; `Get-SPOTenantRestrictedSearchAllowedList` | Don't enable RSS or extend its allow list. New enablement blocked since 2026-07-31. Fix affected sites or verify temporary RCD before switching off. | `Set-SPOTenantRestrictedSearchMode -Mode Disabled`; recheck mode. No re-enablement plan. | Existing tenants; SAM prerequisites | Retiring 2026-12-14 | [S-595], [S-596] |
| Restricted Access Control | Fix or temporary control (SharePoint) | Tenant prerequisite: Policies > Access control > Site-level access restriction > Allow access restriction. SharePoint: Site settings > Restricted site access > Edit. [Individual OneDrive](#individual-onedrive-access-restriction): PowerShell after tenant enablement. | `Set-SPOTenant -EnableRestrictedAccessControl $true`; for SharePoint, `Set-SPOSite -Identity <site-url> -RestrictedAccessControl $true` and `Set-SPOSite -Identity <site-url> -AddRestrictedAccessControlGroups <group-id>`. See the [OneDrive inputs](#individual-onedrive-access-restriction). | SharePoint: verified group only, permanent by design or temporary under the [decision rule](#site-remediation-runbook). Individual OneDrive: a group boundary for one library, not OneDrive link remediation. | SharePoint: use `Set-SPOSite -Identity <site-url> -ClearRestrictedAccessControl` only for a [wholly temporary policy after a verified fix](#review-and-remove-temporary-controls) or [approved permanent retirement](#retire-permanent-rac). Never clear on expiry. See [individual OneDrive rollback](#individual-onedrive-access-restriction). | SAM | Available 2026-12-15 | [S-092], [S-594], [S-597], [S-598] |
| Data access governance reports | Report | Reports > Site permissions across your organization, Sharing links, Shared with "Everyone except external users", Sensitivity label applied to files | `Start-SPODataAccessGovernanceInsight -ReportEntity PermissionedUsers -ReportType Snapshot -Workload SharePoint -CountOfUsersMoreThan 0 -Name "<wave>"` | Before every wave, compare permissions and link audiences with actual file labels. See [report commands](#report-commands). | No access change. Reconcile with the next report. | SAM; file label report also needs E5 | Available 2026-12-14 | [S-092], [S-599], [S-600], [S-601] |
| Site access review | Review | Reports > View reports > select report and sites > Initiate site access review > Send | `Start-SPOSiteReview -ReportID <report-id> -SiteID <site-id> -Comment "<scope and due date>"` | [Start at least 20 business days before the decision](#sharepoint-owner-review). Owners have 10 business days, then the business-unit governance lead has 5 business days to act. | Owner: Site reviews > Complete review with comments > Submit. Check My review requests. Pending reviews block closure. | SAM | Available 2026-12-14 | [S-600], [S-602] |
| Site ownership | Fix | Lifecycle > Site ownership policies > Open > Create policy | Policy creation not documented on Learn | Apply the [Site ownership stage plan](#lifecycle-policy-plan) to flag missing owners. | Disable policy, assign owners, then unlock affected sites separately. | SAM | Available 2026-12-14 | [S-092], [S-603] |
| Inactive sites | Fix | Lifecycle > Inactive site policies > Open > Create policy | Policy creation not documented on Learn | Apply the [Inactive sites stage plan](#lifecycle-policy-plan) to retire unused sites. | Disable policy; unlock or reactivate affected sites separately. | SAM; archiving needs Microsoft 365 Archive | Available 2026-12-14 | [S-092], [S-604] |
| Site attestation | Fix | Lifecycle > Site attestation policies > Open > Create a policy | Policy creation not documented on Learn | Apply the [Site attestation stage plan](#lifecycle-policy-plan) to confirm continued need and permissions. | Disable policy; after confirmation use Sites > Active sites > select site > Unlock. | SAM | Available 2026-12-14 | [S-092], [S-605] |
| Block download | Fix | SharePoint Online Management Shell, per site | `Set-SPOSite -Identity <site-url> -BlockDownloadPolicy $true` | Off except for reviewer-approved, permanent browser-only access to Highly Confidential content needed by a broad audience. | After approval, set `-BlockDownloadPolicy $false` on the same site. | SAM | Available 2026-12-14 | [S-092], [S-606] |
| Content management assessment | Assess | Advanced Management > Start assessment | Start not documented on Learn | Run at Foundation and before each wave's Assess step, subject to the evidence rule below. | No access change. Rerun to check progress. | SAM | Available 2026-12-14 | [S-092], [S-607] |
| SharePoint agent insights | Report | Reports > sharing links or file sensitivity labels > Get AI insights | Not documented on Learn | Use with supported reports for triage, never as proof of access. | Dismiss insights; verify any suggested change separately. | SAM; label report needs E5 | Available 2026-12-14 | [S-092], [S-608] |
| Authentication context | Fix | Purview > Information protection > Highly Confidential > Edit label > Groups and sites > External sharing and Conditional Access settings > Choose an existing authentication context | Direct site equivalent: `Set-SPOSite -Identity <site-url> -ConditionalAccessPolicy AuthenticationContext -AuthenticationContextName "<name>"` | Apply the [Conditional Access policy (#28)](https://github.com/PerfectThymeTech/copilot-north-star/issues/28) through the Highly Confidential site label, not a second direct assignment. | Restore the approved label configuration, save and retest affected sites. | SAM plus Microsoft 365 E5 Compliance or E5 Information Protection and Governance; check Entra prerequisites | Available 2026-12-14 | [S-092], [S-609] |
| DSPM oversharing assessment | Assess | Purview > DSPM > Discover > Data risk assessments > Microsoft 365 > Default assessment > View details | Assessment creation not documented on Learn | Review the weekly top 100 SharePoint sites by usage. Create custom assessments for uncovered wave sites. [Purview setup #32](https://github.com/PerfectThymeTech/copilot-north-star/issues/32). | No access change. Export custom results before 30-day expiry; duplicate to rerun. | E5 | Available 2026-12-14 | [S-102], [S-106] |

#### Individual OneDrive access restriction

This policy limits who can open content in one personal library. It does not grant access or remove links: a user still needs both permission and membership in an allowed group. It is not the SharePoint stopgap RAC procedure or **Policies > Access control > Restrict OneDrive access**, which limits use of the OneDrive service across the tenant. For a broad link, use [direct link removal](#onedrive-link-removal), not either OneDrive policy [S-597], [S-598].

1. Enable the tenant site access restriction prerequisite in the register. Use the personal site's URL, not the SharePoint admin URL. Capture the current policy and groups with `Get-SPOSite -Identity <onedrive-site-url> | Select-Object RestrictedAccessControl, RestrictedAccessControlGroups` [S-597].
2. Verify up to ten Microsoft Entra security or Microsoft 365 groups, including the OneDrive owner in at least one group. For a new policy run `Set-SPOSite -Identity <onedrive-site-url> -RestrictedAccessControl $true`, then `Set-SPOSite -Identity <onedrive-site-url> -AddRestrictedAccessControlGroups <group-ids>` with comma-separated group IDs. Read the policy back and test that the owner and an authorized member retain access and a previously permissioned nonmember cannot open the same item [S-597].
3. Before rollback, check underlying grants and links: removing the boundary can restore access through them. If RAC was previously off, run `Set-SPOSite -Identity <onedrive-site-url> -ClearRestrictedAccessControl`. If it was on, restore the recorded groups with `Set-SPOSite -Identity <onedrive-site-url> -RestrictedAccessControlGroups <prior-group-ids>`; don't clear the policy or disable the tenant prerequisite. Read back the setting and groups, and verify that access matches the approved pre-change policy and grants [S-597].

### Tenant sharing defaults

At Foundation the platform owner records current settings, then applies these values through Controlled pilot, Production and Scale. Paths start at **Policies > Sharing**. Select **Save** after editing. Use the workload-specific parameters below: `Set-SPOTenant -SharingCapability` affects both services. The scope and role parameters replace `-DefaultSharingLinkType` and `-DefaultLinkPermission` [S-613], [S-615].

**Foundation preflight.** Inventory all SharePoint sites, not just the wave. Record each site's `SharingCapability` and `OverrideSharingCapability` alongside the tenant and SharePoint limits. A `$true` override skips the SharePoint partition limit, leaving only the tenant and site limits. On each site where that could allow more than **New and existing guests**, run `Set-SPOSite -Identity <site-url> -OverrideSharingCapability $false`. Preserve stricter site settings [S-616].

| Setting | Path | PowerShell | Microsoft default | North Star value | Site override | Sources |
|---|---|---|---|---|---|---|
| Default link type | File and folder links > link type | `Set-SPOTenant -CoreDefaultLinkToExistingAccess $false -OneDriveDefaultLinkToExistingAccess $false -CoreDefaultShareLinkScope SpecificPeople -OneDriveDefaultShareLinkScope SpecificPeople` | `Uninitialized`; effective link type not documented on Learn | Specific people | `-DefaultShareLinkScope` within permitted sharing levels | [S-613], [S-614], [S-615], [S-616] |
| Default link permission | File and folder links > permission | `Set-SPOTenant -CoreDefaultShareLinkRole View -OneDriveDefaultShareLinkRole View` | Edit | View | `-DefaultShareLinkRole` changes the offered permission, not existing grants | [S-614], [S-615], [S-616] |
| SharePoint external sharing | External sharing > SharePoint | `Set-SPOTenant -CoreSharingCapability ExternalUserSharingOnly` | Anyone | New and existing guests | Keep `-SharingCapability` at or below this limit; check `-OverrideSharingCapability` in preflight | [S-613], [S-614], [S-615], [S-616] |
| OneDrive external sharing | External sharing > OneDrive | `Set-SPOTenant -OneDriveSharingCapability ExistingExternalUserSharingOnly` | Anyone | Existing guests | Never more permissive than SharePoint; an individual OneDrive can restrict further | [S-613], [S-614], [S-615], [S-616] |
| Anyone link expiration | Advanced settings for Anyone links > Link expiration | `Set-SPOTenant -RequireAnonymousLinksExpireInDays` (not run) | Expiration period not documented on Learn | Anyone links off in both services; no value to set | A site expiration override cannot enable Anyone links | [S-613], [S-615], [S-616] |
| Guest expiration | More external sharing settings > Guest access to a site or OneDrive will expire automatically | `Set-SPOTenant -ExternalUserExpirationRequired $true -ExternalUserExpireInDays 90` | Off | 90 days; site owners can extend | `-OverrideTenantExternalUserExpirationPolicy $true` allows a different `-ExternalUserExpirationInDays` | [S-613], [S-614], [S-615], [S-616], [S-617] |

The two `DefaultLinkToExistingAccess` switches must be off: either one set to `$true` overrides its workload's scope with **People with existing access** [S-615].

**Verify before rollout.** Read back both workload settings and retest every affected site. Confirm effective sharing allows at most **New and existing guests** on SharePoint and **Existing guests** on OneDrive. Check that **Anyone** is unavailable when creating a link in both services and on every affected site. Record the results in the annex. Don't sign off with an incomplete inventory or a failed check [S-613], [S-616].

Check **Sites > Active sites > select site > Settings > More sharing settings**. Keep **Same as organization-level setting** unless a deviation is approved. Site parameters above follow `Set-SPOSite -Identity <site-url>`. Test the proposed link and permission in both services. These defaults don't prevent a user choosing a different permitted link or remove old grants. Before relaxing a restriction, review existing shares: restoring sharing can restore guest access [S-613], [S-614], [S-616].

Guest expiration applies to new direct and link-based access, not earlier grants or separate group membership. To extend, the site owner with site admin rights checks **all** access for that guest on the site, removes unneeded grants, then selects **Settings > Site permissions > Guest Expiration > Manage > select guest > Extend > Yes, extend**. This renews site access for the configured period, not just one file [S-617].

### Lifecycle policy plan

The platform owner opens each policy wizard from the [control register](#control-register). Scope each policy to **all eligible SharePoint sites tenant-wide**, not just the wave. Set the threshold, recipients and action below. Name the policy, choose the stage's mode and select **Finish**. Simulation runs once without enforcement. Download and review each report with the business-unit governance leads before enabling active mode. Check affected sites, recipients and proposed locks; correct scope errors and repeat simulation [S-603], [S-604], [S-605].

| Control | Foundation | Controlled pilot | Production | Scale | Threshold | Active action | Simulation reviewers |
|---|---|---|---|---|---|---|---|
| Site ownership | Simulate once | Simulate before each wave | Active monthly | Active monthly | At least two owners | Zero owners: read-only. One owner: request a second; keep writable. | Platform owner and business-unit governance leads |
| Inactive sites | Simulate once | Simulate before each wave | Active monthly | Active monthly | Six months without activity | Read-only for six months, then archive. Without Microsoft 365 Archive, keep read-only. | Platform owner and business-unit governance leads |
| Site attestation | Simulate once | Simulate before each wave | Active monthly | Active monthly | Confirm every 12 months | Make unattested sites read-only. | Platform owner and business-unit governance leads |

**Eligibility.** Exclude OneDrive. Ownership and inactivity also exclude system-created, app catalog, root, home and tenant admin sites. Inactivity excludes private and shared Teams channel sites. Check retention scope and existing locks; a lock by another policy can remove a site from evaluation. For attestation, both site creation and the last attestation must predate the threshold. Record gaps in the annex rather than counting excluded sites as reviewed [S-603], [S-604], [S-605].

**Notifications.** Notify site owners and site admins; for ownership also include managers of previous owners or admins where available. Escalate sites with no reachable recipient to the business-unit governance lead immediately. Apply the active action only after **three unanswered monthly notifications**. Check the execution report rather than counting calendar months. A single-owner site gets a three-month pause before reminders resume [S-603].

Owners who still need an inactive site select **Certify site** in the email; this suspends inactivity checks for a year. Attestation requires reviewing continued need, owners, membership, permissions and sharing [S-604], [S-605].

**Inactivity check.** Six months is the North Star target, not a documented selector default. Verify it in simulation. Neither the report's six-month window nor the assessment's 180-day count proves the selector is available. If unavailable, flag sites manually at six months and obtain a [deviation decision](#rationale-and-deviations) before activating a different threshold. The separate read-only period starts after the notices. Select the archive action only if Microsoft 365 Archive is enabled in the Microsoft 365 admin center; otherwise select **Read-only access** [S-604], [S-607].

**Recovery.** Disable the affected policy to stop future actions. This doesn't undo a lock or archive. Confirm the business need, restore ownership and check permissions. A tenant administrator selects **Sites > Archived sites > select site > Reactivate** for an archived site and **Sites > Active sites > select site > Unlock** for a lifecycle lock. Verify access and rerun simulation before resuming enforcement. Unlocking isn't evidence of an oversharing fix [S-603], [S-604], [S-605].

### Rationale and deviations

The security and compliance reviewer approves deviations to oversharing controls and thresholds. The platform owner approves operational deviations, including lifecycle policy settings. Neither can waive licensing or product limits. The AI council separately approves formal [exceptions](../04-governance-operating-model/approvals-and-exceptions.md#exception-process), including every temporary RCD or stopgap RAC exception.

For all three lifecycle policies, simulation avoids unintended pilot locks but delays enforcement. Monthly active runs catch new gaps at scale but can interrupt work if notices go unanswered. If simulations show incorrect targeting, the approver in the corresponding row must agree to defer activation.

| Setting | Why | Trade-off | Deviate when | Approver |
|---|---|---|---|---|
| Restricted Content Discovery | Limits discovery while owners fix grants | Search misses useful files | Access itself must narrow; use verified RAC | Security and compliance reviewer |
| RCD delegation | Central admins track every expiry | Slower response | A delegated team can enforce the same register and reviews | Security and compliance reviewer |
| Restricted SharePoint Search | Avoids a retiring allow list | Migration takes site reviews | Delay switch-off only until replacement protection works | Security and compliance reviewer |
| Restricted Access Control | Group membership adds a boundary to permissions | Wrong membership locks people out | A verified permission fix removes the business need | Security and compliance reviewer |
| Data access governance reports | Finds broad grants before rollout | Large snapshots take days | A rerun isn't eligible; require current checks | Security and compliance reviewer |
| Site access review | Owners know intended recipients | Review takes lead time | No owner is available; follow the [ownerless escalation](#sharepoint-owner-review) and move the decision if needed, not the review deadline | Security and compliance reviewer |
| Site ownership | Two owners cover absences; locking only ownerless sites preserves work | Backup assignments and escalation take time | A managed site has a documented backup process | Platform owner |
| Inactive sites | Simulation catches false positives; read-only gives seasonal teams time to recover before archiving | Stale content persists longer, indefinitely without Archive | The selector is unavailable or a business cycle exceeds six months | Platform owner |
| Site attestation | Annual confirmation and a lock after unanswered reminders limit stale permissions | Changes can occur between reviews; missed notices interrupt work | A regulated site needs more frequent confirmation | Platform owner |
| Block download | Reduces local copies without denying browser use | No download, print or sync | An approved process needs managed offline copies | Security and compliance reviewer |
| Content management assessment | Finds ownership and sharing issues together | A snapshot ages | Collection is delayed; postpone the decision if evidence expires | Security and compliance reviewer |
| SharePoint agent insights | Helps prioritize large reports | Suggestions need validation | The report doesn't support insights; inspect it manually | Security and compliance reviewer |
| Authentication context | The site label consistently triggers stronger checks | Some client apps can't comply | An unsupported client needs an equivalent approved control | Security and compliance reviewer |
| DSPM oversharing assessment | Custom scans cover sites outside the usage ranking | Extra scan time and E5 cost | Without E5, use SAM reports and owner evidence | Security and compliance reviewer |
| Default link type | Named recipients limit accidental disclosure | Senders must identify recipients | An internal publishing site needs organization-wide distribution | Security and compliance reviewer |
| Default link permission | Readers don't need write access | Authors must request editing explicitly | A dedicated coauthoring site requires editing by default | Security and compliance reviewer |
| SharePoint external sharing | Partners must authenticate before collaborating | New invitations need oversight | A regulated site must exclude guests | Security and compliance reviewer |
| OneDrive external sharing | Personal storage cannot introduce new guests | Partners must be onboarded first | A business unit must prohibit external sharing altogether | Security and compliance reviewer |
| Anyone link expiration | Disabling anonymous links removes the forwarding risk rather than timing it | OneDrive file requests are unavailable | A public intake process requires anonymous uploads and a separately approved expiry | Security and compliance reviewer |
| Guest expiration | Quarterly renewal checks continuing need | Owners must review access to avoid disruption | A shorter engagement requires earlier expiry | Security and compliance reviewer |

## Recommendations

### Site remediation runbook

1. **Assess and report.** Start with the wave's site list. Collect the [evidence](#evidence-window) before reviews begin. Compare each file's intended audience with its current links, inherited permissions, direct grants and group membership. Use the E5 file report where available and have the owner confirm the affected file's label. A label and a broad link on the same site need not concern the same file [S-599].
2. **Review.** Apply the [ratings](#rate-the-grant). Start the [SharePoint owner review](#sharepoint-owner-review) at least 20 business days before the decision. The owner has 10 business days to complete it before the reviewer escalates. For personal files follow the [OneDrive procedure](#onedrive-link-removal) instead.
3. **Fix or restrict.** Verify permission fixes. If access must stay limited by design, apply permanent RAC. Use the [temporary control procedure](#choose-and-test-a-restriction) only for high SharePoint findings that can't be fixed before the wave decision: obtain AI council approval and verify the restriction is effective. For medium and low findings, including evidence gaps, follow the [rating table](#rate-the-grant) and record an owner and due date.
4. **Decide.** Record the [wave closure checks](./oversharing-remediation.md#wave-closure-criterion). Block for stale evidence, any pending owner review, any unresolved lapse, a high finding without a verified fix or effective approved protection, or a medium or low finding without an owner and due date.
5. **Follow up.** Reconcile reports and [review each exception](#review-and-remove-temporary-controls) before expiry. Review permanent groups every 12 months.

### Evidence window

Allow two to 72 hours for the content management assessment and up to five days for the first site permissions snapshot [S-607], [S-601]. For Microsoft Purview Data Security Posture Management (DSPM), allow about four days for first default results and at least 48 hours for custom results. Under **Custom assessments**, select the completed assessment > **Export** before day 30. Results don't refresh. Duplicate the assessment for new results. Optional item-level scanning covers at most ten SharePoint sites, not OneDrive [S-106].

At the decision, require a content management assessment and permissions snapshot **each at most 30 days old** plus fresh activity reports. Refresh activity every 24 hours during the decision window [S-600]. Microsoft recommends monthly assessments; the 30-day evidence limit is our policy, not a claim that SAM results expire like DSPM results.

Rerun eligible reports to verify each fix. Between runs, date a direct check of the item's current links and effective permissions. Confirm the former unintended audience has no remaining route and intended access still works. Never accept the pre-fix snapshot alone. Rerun at the first opportunity and reconcile each check. Reopen and rerate discrepancies. On day 30 a current check and fresh activity can support the snapshot; on day 31 wait for fresh evidence.

### Rate the grant

Only unintended access to a **Confidential or higher** file puts a site in remediation scope on report evidence. Broad means *Everyone*, *Everyone except external users*, *People in your organization* links or *Anyone* links. Incomplete labeling can hide sensitive content. Don't infer “unlabeled” from an absent report.

| Evidence on the affected file | Rating | Required response |
|---|---|---|
| Confidential or higher, unintended broad access | High | Verify a fix or effective protection under an approved active exception. |
| Confidential or higher, unintended named user or group | Medium | Correct the grant through review. Record an owner and due date. |
| Broad access, report unavailable and owner can't confirm the label | Medium evidence gap | Assign an owner and due date to establish the label. Not confirmed oversharing; doesn't block if all other checks pass. |
| Broad access, owner confirms no label | Low | Assign an owner and due date to check classification. Don't restrict the site on this evidence. |

### SharePoint owner review

The **20/10/5 business-day schedule is North Star policy**. Microsoft documents no deadline or automatic expiry. A sent review stays pending until the owner completes it [S-602].

**Before sending.** Check the site ownership policy report for missing owners [S-603]. If there is no owner, the security and compliance reviewer escalates immediately to the business-unit governance lead. The lead has five business days to name a new owner or have the site fixed. Assign an owner before sending. Start this check early enough to preserve the full 20-business-day lead time; move the decision if necessary. The fallback below applies even if no review could be sent.

**Send at least 20 business days before the wave decision.** In the SharePoint admin center, open **Reports > Data access governance > View reports**. Choose the relevant sharing links report, *Content shared with "Everyone except external users"* or the permissions baseline. Select the affected sites > **Initiate site access review > Customize and preview email**. Give the owner the grant to check, intended audience, completion deadline and wave decision date. Confirm the dates before each **Send**: saved customizations carry over by report type [S-602].

The web view supports up to 100 sites at a time. For larger batches, use `Start-SPOSiteReview` from the [register](#control-register) for each site's report and site IDs. The *Site permissions across your organization* report permits up to 1,000 reviews per calendar month, including PowerShell requests [S-600], [S-602].

**Site owner: complete within 10 business days of the request.** Follow the email link or open the site's gear menu > **Site settings > Site reviews**. Open each pending request. Compare the reported audience with who needs the content. Use **Manage Access** to delete unintended links, correct group membership or adjust item permissions. Select **Complete review**, comment on what changed and what still needs a fix, then submit [S-602]. Completing the review doesn't prove remediation.

**Reviewer: track and escalate.** Check **Data access governance > My review requests**. For the permissions report, match the review ID in `Get-SPOSiteReview -ReportEntity PermissionedUsers` [S-600]. Record the status against each wave finding. For completed reviews capture the owner's name, completion time and comments. If delivery failed, correct the contact and resend; a failed request isn't completion [S-602].

If the review is incomplete after 10 business days, escalate to the business-unit governance lead. The lead has **five business days** to name a replacement owner or have the site fixed. Keep tracking the review through escalation. On the minimum schedule for a sent review, only five business days remain after the lead's deadline.

**Fallback after either escalation.** If a high finding is still unfixed when the lead's five business days end, the lead owns any temporary exception. After AI council approval, the platform owner must [apply and verify timely RCD or stopgap RAC with a verified group](#choose-and-test-a-restriction) by the decision. **Block the wave until every required owner review is complete**, including a review not yet sent because the site has no owner. Effective temporary protection does not complete the review.

### Worked wave (synthetic)

Wave W1 decides on 30 April 2026. Both SAM snapshots are from 1 April. The reviewer sends requests for A, B and C that day and checks fresh activity on 30 April. Each item's intended audience is its project team. These examples count business days Monday to Friday, excluding the start date and assuming no holidays.

| Finding: site / item | Report and actual grant | Label evidence and rating | Owner, due date and review | Action and dated verification | Next reconciliation |
|---|---|---|---|---|---|
| W1-A: site A / budget | 1 April permissions: Everyone | File report: Confidential, high | Site owner A, 15 April; review complete 14 April | Removed grant; 14 April check confirms only the team has access | 1 May snapshot: matches |
| W1-B: site B / forecast | 1 April links: organization-wide | Owner confirms Highly Confidential, high | Site owner B, fix due 20 June; review complete 15 April | Owner reported the link still open. On 30 April the reviewer confirms the grant and tests [temporary RCD under E1](#review-and-remove-temporary-controls). | 1 May snapshot: broad grant still open |
| W1-C: site C / draft | 1 April permissions: extra named group | Owner confirms Confidential, medium | Site owner C, fix due 6 May; review complete 15 April | 30 April check confirms extra group; removal scheduled | 1 May snapshot: retain task until verified |
| W1-D: site D / notes | 30 April links: organization-wide | Owner confirms unlabeled, low | Site owner D, 5 May; no pending review | 30 April check confirms link; classify next | 1 May activity: compare with link inventory |
| W1-E: site E / plan | 30 April activity: Everyone except external users | No file report or owner confirmation, medium gap | Site owner E, 4 May; no pending review | 30 April permissions confirmed; request classification | 1 May snapshot: reconcile grant, still need label |

At decision time W1-A is fixed. W1-B needs effective, approved protection; otherwise block. W1-C through W1-E have owners and dates. A pending owner review would independently block W1. The May checks are follow-up, not April evidence.

### Escalation example: HR archive

In the separate [blocked wave](./oversharing-remediation.md#worked-wave-example-sample-data-only), the decision is due on 29 April 2026. The reviewer sends the HR request on 1 April. With no completed review on 15 April, the reviewer escalates. By 22 April the business-unit governance lead has neither named a replacement nor secured a fix. Five business days remain.

The archive has more than 500,000 items. RCD may take over a week [S-593], so the reviewer verifies the allowed group before requesting stopgap RAC. The governance lead owns **exception EX-003** for the unresolved HR link, freezes new sharing and checks membership daily. The AI council approves it on 23 April, with review on 18 May and expiry on 22 June (60 days).

On 29 April the platform owner confirms permitted member access and nonmember denial. EX-003 is active and RAC is effective, but the owner review is still pending: **block**. Without a verified group the high finding would also be uncovered. Follow the [temporary control procedure](#review-and-remove-temporary-controls). If still unfixed at expiry without a new approval, retain RAC and block the next wave until the fix is verified.

### Choose and test a restriction

Before configuring a temporary limit, the reviewer assesses the risk and submits the [exception](../04-governance-operating-model/approvals-and-exceptions.md#exception-process) to the AI council. Name the owner, rationale, compensating controls, review date and expiry **at most 90 days after approval**. Reject 91 days. After an unresolved escalation the business-unit governance lead owns the exception. Neither an approval nor a restriction completes an owner review.

**Discovery only, with time to propagate:** prefer temporary RCD. It removes on-site AI entry points and limits organization-wide discovery, not indexing, permissions or direct access. It isn't available for OneDrive [S-593]. Above 500,000 items an update can take more than a week. Don't assume smaller sites update instantly.

- Before applying RCD, identify a permitted test user's discoverable files, including one recently accessed. After applying it, check `Get-SPOSite -Identity <site-url> | Select-Object RestrictContentOrgWideSearch`. Inventory affected sites with `Start-SPORestrictedContentDiscoverabilityReport` and `Get-SPORestrictedContentDiscoverabilityReport` [S-593].
- Retest the same files in organization-wide search and a fresh Copilot discovery query, without attaching or opening the files. Confirm a comparable unrestricted result still appears. Record time, scope and results. The detailed feature guidance includes recently accessed files [S-593]; the SAM license summary describes a recent-interaction exception [S-092]. Follow the feature guidance, but **don't count coverage** if either surface still finds a restricted file or the test is inconclusive. Summarizing an already open document doesn't test discovery.

**Access must narrow, or discovery protection will be late:** use stopgap RAC only if the reviewer has verified the allowed group against the intended audience. Allow up to an hour for tenant enablement. In **Restricted site access > Edit**, select the restriction, set the verified group and save. Check the default group on a group-connected site; don't leave an unintended group in the list. Configure RAC separately for each affected private or shared channel site; it doesn't inherit the parent team's policy [S-594].

- Check `Get-SPOSite -Identity <site-url> | Select-Object RestrictedAccessControl, RestrictedAccessControlGroups`. Inspect membership as well as the IDs. Microsoft supports up to ten groups. Membership doesn't grant access: users subject to RAC need both membership and an existing permission [S-594].
- Test the same file with an authorized member and a previously permissioned nonmember. Require success for the first and denial for the second. Record the outcomes. An unverified group, a failed test or a restriction still propagating leaves the high finding uncovered. Block rather than rely on it.

**Permanent by design:** for a site that must stay limited to one group, the security and compliance reviewer approves permanent RAC and the site owner maintains it. Use the same membership and access tests. Correct unintended grants and verify the intended audience before recording a fix. Never treat an outstanding high finding as closed just because a permanent policy exists.

**Teams shared channels (stopgap and permanent RAC).** RAC checks only internal users on these sites. External participants from other tenants retain access according to the channel and site permissions, regardless of RAC group membership [S-594]. Never count RAC as protection for that exposure. Correct unintended channel membership in Teams and remove unintended site grants and sharing links. Test the same file: the unintended external participant must be denied and intended participants must still have access. Record both results and the date in the restricted annex. Keep the finding open until the underlying fix is verified.

**Sample annex record P1:** site P; approved group `<group-id>`; approved by the security and compliance reviewer on 30 April 2026; accountable site owner P. That day the reviewer checked membership, confirmed authorized member access and verified nonmember denial. Next group review: 30 April 2027. No exception expiry.

#### Retire permanent RAC

Keep RAC if the site still needs a group boundary or if the site owner can't verify that the underlying grants and links are safe without it. A denial under RAC isn't proof. The security and compliance reviewer must confirm that the boundary is no longer needed, check the corrected grants and links against the intended audience and approve retirement. Exception expiry never authorizes removal.

Only then may the platform owner clear the site policy with the [register command](#control-register) [S-594]. Retest the same content: intended users must retain access and unintended users must be denied. Update the restricted annex with the approval, grants and links checked, removal date and both results. If either test fails, restore the recorded restriction, investigate and keep the finding open.

### Review and remove temporary controls

**Sample register E1:** W1-B, site B, temporary RCD. Site owner B owns the exception and needs time to replace the broad link without disrupting a scheduled handover. Direct access can continue during the handover. The owner freezes new sharing and checks links daily. AI council approval: 20 April; review: 18 May; expiry: 30 June. **Approval: active. Effect: verified** on 30 April in both discovery tests, including the recently accessed file. Successor: none. With all other checks met, W1 can close. Keep the grant on the remediation list.

The security and compliance reviewer returns to the AI council **at least 20 business days before expiry**. Keep the approval status separate from the latest effectiveness check.

| Outcome | Action |
|---|---|
| Underlying fix verified | Check the corrected grants and links independently of the restriction. Only then remove the temporary setting using the register. If a group alone was temporary, use `Set-SPOSite -Identity <site-url> -RemoveRestrictedAccessControlGroups <group-id>` without clearing permanent protection [S-594]. Retest discovery and intended access, record the date and close the exception. |
| Still unfixed, renewal approved by expiry | Keep the restriction. Link E1 to a **new** council-approved record E2 with its own owner, rationale, controls, review and expiry within 90 days of approval. Reverify effectiveness before counting coverage. |
| Still unfixed at expiry without renewal | Keep the restriction on, mark E1 **lapsed** and open a high finding regardless of label. Block the next wave until the site is fixed. Continued protection doesn't extend approval. |

### OneDrive link removal

The reviewer asks the OneDrive owner to remove each affected broad link within **10 business days**. On silence escalate to the owner's manager. The platform owner then removes the links directly. Don't start a site access review, apply RCD or RAC, or open an exception for this path.

1. If authorized access is needed, have a SharePoint Administrator open **More features > User profiles > Open > People > Manage User Profiles**. Find the owner, right-click > **Manage site collection owners**. Record existing administrators. Add the authorized operator temporarily for this OneDrive only. Never replace or remove the owner [S-611].
2. Select the file or folder > **Share**. For a broad main link, under **File link settings** select the current audience > **Only people added**. This removes the broad grant without deleting the URL. Under **Other links**, select **X > Remove link** for each affected additional link. In the older interface, use **Details > Has Access > Manage access > Links > X > Remove link**. Don't stop all sharing or remove unrelated grants [S-612].
3. Record the item, changed links, operator, date and remaining permissions. Verify the unintended audience no longer has access, including through parent folders. If access persists, leave the finding open. Remove only the temporary assignment through **Manage site collection owners**, even if the fix failed. Verify and record cleanup [S-611].

**Separate OneDrive example:** On 1 April 2026 the reviewer checks the OneDrive permissions snapshot (`-Workload OneDriveForBusiness` in the register's permissions command [S-600]). An organization-wide link exposes a Confidential workbook intended for the finance team (high). The reviewer requests removal that day. The owner hasn't responded by 15 April, so the reviewer escalates to the manager. On 16 April the platform owner removes the link, the reviewer confirms only the intended team can open the workbook, and the operator verifies cleanup. Reconcile the dated check with the next permissions snapshot. A manager notification alone isn't a fix.

### Report commands

Use `Get-SPODataAccessGovernanceInsight -ReportEntity PermissionedUsers` to check the snapshot. If collection is required and not yet active, start it for the activity report, for example `Start-SPOAuditDataCollectionForActivityInsights -ReportEntity SharingLinksAnyone`. Allow 24 hours. For report generation, use the separate `SharingLinks_Anyone` value: `Start-SPODataAccessGovernanceInsight -ReportEntity SharingLinks_Anyone -Workload SharePoint -ReportType RecentActivity`. Repeat report generation for `SharingLinks_PeopleInYourOrg`, `SharingLinks_Guests`, `EveryoneExceptExternalUsersAtSite` and `EveryoneExceptExternalUsersForItems`, giving the latter two distinct `-Name` values. These reports cover the last 28 days, not all outstanding grants [S-599], [S-600].

For each relevant label, run `Start-SPODataAccessGovernanceInsight -ReportEntity SensitivityLabelForFiles -Workload SharePoint -ReportType Snapshot -FileSensitivityLabelGUID <label-id> -FileSensitivityLabelName "<label>"` [S-600].

## Diagrams

### D-05-23 – Choose a response for each site

**Tier**: generic

```mermaid
flowchart TD
    accTitle: Choose a response for each site
    accDescr: Verify a fix first. Review permanent boundaries annually. Temporary limits need approval and verification. Remove after a fix, renew with approval, or keep the limit and block on lapse.
    S["In wave scope"] -->|B01 Check exposure| T{"Above the remediation threshold?"}
    T -->|B02 No| L["Track any lower risks and evidence gaps"]
    T -->|B03 Yes| F{"Can the owner fix it in time?"}
    F -->|B04 Yes| V["Correct and verify permissions"]
    F -->|B05 No| P{"Must access stay limited to a group?"}
    P -->|B06 Yes| A["Verify permanent restriction and review annually"]
    P -->|B07 No| Q{"Is the finding high risk?"}
    Q -->|B20 No| M["Assign an owner and a due date for the fix"]
    Q -->|B21 Yes| D{"Is timely discovery protection sufficient?"}
    D -->|B08 Yes| H["Approve temporary discovery limit"]
    D -->|B09 No| G{"Allowed group verified?"}
    G -->|B10 No| X["Block uncovered high risk"]
    G -->|B11 Yes| R["Approve temporary access limit"]
    H -->|B12 Apply| E{"Owner, approval, 90-day cap and effect verified?"}
    R -->|B13 Apply| E
    E -->|B14 No| X
    E -->|B15 Yes| C{"Underlying fix verified?"}
    C -->|B16 Yes| U["Remove temporary limit"]
    C -->|B17 No| N{"Fresh approval by expiry?"}
    N -->|B18 Yes| W["Record renewal and recheck effect"]
    N -->|B19 No| B["Keep limit and block next wave"]
```

### Branch controls

| ID | Control or command | Runbook step |
|---|---|---|
| B01 | DSPM and Data access governance reports | 1 |
| B02 | Compare the file label with grants in Manage Access; record follow-up | 1 |
| B03 | Initiate site access review | 2 |
| B04 | Site reviews > Manage Access > Complete review; verify the grant | 2–3 |
| B05 | Check **Manage Access** against the intended audience and any permanent group requirement | 3 |
| B06 | Restricted site access; verify approved permanent RAC and log the annual group review | 3, 5 |
| B07 | [Rate the grant](#rate-the-grant) using the file label and **Manage Access** | 1, 3 |
| B08 | Obtain council approval before enabling **Restrict content from Microsoft Copilot** | 3 |
| B09 | Check **Restricted site access > Edit** and verify the group's membership | 3 |
| B10 | Withhold RAC; record uncovered high risk | 4 |
| B11 | Approve stopgap RAC for the verified group | 3 |
| B12 | `Set-SPOSite -Identity <site-url> -RestrictContentOrgWideSearch $true` | 3 |
| B13 | Restricted site access > Edit; apply approved group | 3 |
| B14 | Withhold coverage if approval or the [RCD or RAC tests](#choose-and-test-a-restriction) fail | 4 |
| B15 | Check current permissions and links in **Manage Access** | 4–5 |
| B16 | Use the [register's removal command](#control-register) for RCD or temporary RAC; preserve permanent restrictions | 5 |
| B17 | Review RCD or RAC in the exception register | 5 |
| B18 | Link the new approval and repeat the RCD or RAC checks | 5 |
| B19 | Keep RCD or RAC on; mark approval lapsed and block | 5 |
| B20 | Record the site access review outcome and assign the medium finding, as in W1-C. A pending review still blocks closure. | 2, 4 |
| B21 | For an unfixed high finding, [check RCD timing and direct access needs](#choose-and-test-a-restriction) | 3 |

**OneDrive**: use the [direct link procedure](#onedrive-link-removal), not this SharePoint site tree.

**Legend**: Diamonds are tests; rectangles are actions. Each edge ID identifies one row above.

**Caption**: Decide whether to fix a grant, limit discovery, restrict access or block the wave.

**Description**: Check exposure and owner remediation first. A permanent group boundary gets annual review. Temporary coverage needs approval and verification; a fix permits removal, a renewal needs a fresh check, and a lapse blocks the next wave. Apply the full closure checks even at a terminal node.

**Sources**: DR-145, [S-092], [S-593], [S-594].

### D-05-24 – SharePoint remediation and exception review

**Tier**: product-specific

![SharePoint reports feed owner review, verified fixes or restrictions, a wave decision and exception follow-up.](./diagrams/sharepoint-oversharing-controls.drawio.svg)

**Steps**:

1. Combine DSPM assessments and SharePoint data access governance reports.
2. Request site access review and have the site owner inspect the grants.
3. Fix permissions or apply the approved RCD or RAC decision.
4. Verify the outcome and record the wave decision.
5. Check the exception register for removal, renewal or lapse.

**Legend**: Numbered boxes show the runbook steps from left to right. The locked document means temporary discovery protection (RCD); the shield means group access control (RAC). See the [icon register](../12-appendix/icon-register.md) [S-002], [S-559].

**Caption**: Decide when a site has enough evidence for rollout and who must follow up.

**Description**: The SharePoint admin center supplies reports and review requests. Site owners fix grants. The platform owner applies restrictions. The reviewer checks coverage independently of approval and tracks temporary protection until a verified fix.

**Sources**: [S-002], [S-559], [S-092], [S-106], [S-593], [S-594], [S-602].

## Security, governance, and measurement implications

Keep dated evidence and the [exception record](../12-appendix/exception-template.md) in the restricted annex. Count only sites meeting the closure criterion toward [SEC-L](../09-measurement-kpis/kpi-catalog.md). Neither an insight nor an enabled switch proves a site is safe.

## Known limitations and status

Authentication context doesn't apply on the root site. Test affected clients before rollout; SharePoint mobile apps don't support it [S-609]. Microsoft gives no final RSS shutdown date. Its allow list isn't an access boundary [S-595].

## Deferred detail

- Deferred: local group membership, tenant-specific evidence and exception register entries (deepen in the organization-specific annex)

## Related sections

- [Security, compliance, and responsible AI overview](./index.md)
- [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)
- [Conditional Access design #28](https://github.com/PerfectThymeTech/copilot-north-star/issues/28) and [label and DLP design #29](https://github.com/PerfectThymeTech/copilot-north-star/issues/29)

## References

- [S-002] Microsoft 365 architecture glyphs (limited, verified 2026-11-13) and [S-559] Fluent UI System Icons: [icon register](../12-appendix/icon-register.md).
- [S-092] [SAM features with Copilot](https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license); [S-610] [SAM prerequisites](https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-prerequisites).
- [S-096] [Copilot deployment blueprint](https://learn.microsoft.com/en-us/copilot/plan/secure-govern-copilot-foundational-deployment-guidance); [S-102] [security and governance](https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-controls/copilot-controls-security-governance); [S-106] [DSPM assessments](https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing).
- [S-593] [RCD](https://learn.microsoft.com/en-us/sharepoint/restricted-content-discovery); [S-594] [RAC](https://learn.microsoft.com/en-us/sharepoint/restricted-access-control); [S-595] [RSS retirement](https://learn.microsoft.com/en-us/sharepoint/restricted-sharepoint-search); [S-596] [RSS PowerShell](https://learn.microsoft.com/en-us/sharepoint/restricted-sharepoint-search-admin-scripts).
- [S-597] [Individual OneDrive restrictions](https://learn.microsoft.com/en-us/sharepoint/onedrive-site-access-restriction); [S-598] [tenant OneDrive restrictions](https://learn.microsoft.com/en-us/sharepoint/limit-access).
- [S-599] [Governance reports](https://learn.microsoft.com/en-us/sharepoint/data-access-governance-reports); [S-600] [report and review commands](https://learn.microsoft.com/en-us/sharepoint/powershell-for-data-access-governance); [S-601] [permissions snapshot](https://learn.microsoft.com/en-us/sharepoint/data-access-governance-site-permissions-report); [S-602] [site access review](https://learn.microsoft.com/en-us/sharepoint/site-access-review).
- [S-603] [Ownership](https://learn.microsoft.com/en-us/sharepoint/site-ownership-policy); [S-604] [inactivity](https://learn.microsoft.com/en-us/sharepoint/inactive-site-policy); [S-605] [attestation](https://learn.microsoft.com/en-us/sharepoint/request-site-attestations).
- [S-606] [Block download](https://learn.microsoft.com/en-us/sharepoint/block-download-from-sites); [S-607] [content management assessment](https://learn.microsoft.com/en-us/sharepoint/content-management-assessment); [S-608] [agent insights](https://learn.microsoft.com/en-us/sharepoint/ai-insights); [S-609] [authentication context](https://learn.microsoft.com/en-us/sharepoint/authentication-context-example).
- [S-611] [OneDrive administrators](https://learn.microsoft.com/en-us/sharepoint/manage-user-profiles); [S-612] [remove a sharing link](https://support.microsoft.com/en-gb/onedrive/sharepoint/manage-sharing-and-permissions-in-onedrive-and-sharepoint).
- [S-613] [Tenant sharing](https://learn.microsoft.com/en-us/sharepoint/turn-external-sharing-on-or-off); [S-614] [site overrides](https://learn.microsoft.com/en-us/sharepoint/change-external-sharing-site); [S-615] [Set-SPOTenant](https://learn.microsoft.com/en-us/powershell/module/microsoft.online.sharepoint.powershell/set-spotenant?view=sharepoint-ps); [S-616] [Set-SPOSite](https://learn.microsoft.com/en-us/powershell/module/microsoft.online.sharepoint.powershell/set-sposite?view=sharepoint-ps); [S-617] [guest extensions](https://support.microsoft.com/en-au/sharepoint/admin/manage-guest-expiration-for-a-site).
