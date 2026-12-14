---
title: SharePoint oversharing controls
section: 05-security-compliance-responsible-ai
status: foundation
audience: [security and compliance reviewer, platform owner, business-unit governance lead, operations and support]
last-reviewed: 2026-12-14
diagram-style: reference
length-justification: Keeping the control paths, evidence rules and rollback steps together lets a reviewer follow a finding to a wave decision without switching runbooks.
---

# SharePoint oversharing controls

## Summary

Use this page before each [oversharing wave](./oversharing-remediation.md#oversharing-wave-process). Start with the [site remediation runbook](#site-remediation-runbook) and use the [control register](#control-register) for the exact action. Fix the grant whenever possible. Hiding a site from search doesn't stop someone opening a file they can already reach.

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
| Restricted SharePoint Search | Scope | PowerShell only; inspect the allow list (up to 100 sites) | `Get-SPOTenantRestrictedSearchMode`; `Get-SPOTenantRestrictedSearchAllowedList` | Don't enable RSS. New enablement blocked since 2026-07-31. Fix affected sites or verify temporary RCD before switching off. | `Set-SPOTenantRestrictedSearchMode -Mode Disabled`; recheck mode. No re-enablement plan. | Existing tenants; SAM prerequisites | Retiring 2026-12-14 | [S-595], [S-596] |
| Restricted Access Control | Fix or temporary control | Policies > Access control > Site-level access restriction > Allow access restriction; Site settings > Restricted site access > Edit | `Set-SPOTenant -EnableRestrictedAccessControl $true`; then `Set-SPOSite -Identity <site-url> -RestrictedAccessControl $true` and `Set-SPOSite -Identity <site-url> -AddRestrictedAccessControlGroups <group-id>` | RAC for a verified group only: permanent by design or temporary under the [decision rule](#site-remediation-runbook). No RAC for OneDrive link remediation. | After verifying a temporary fix, `Set-SPOSite -Identity <site-url> -ClearRestrictedAccessControl` only for a wholly temporary policy. Never clear a permanent boundary on expiry. | SAM | Available 2026-12-14 | [S-092], [S-594], [S-597], [S-598] |
| Data access governance reports | Report | Reports > Site permissions across your organization, Sharing links, Shared with "Everyone except external users", Sensitivity label applied to files | `Start-SPODataAccessGovernanceInsight -ReportEntity PermissionedUsers -ReportType Snapshot -Workload SharePoint -CountOfUsersMoreThan 0 -Name "<wave>"` | Before every wave, compare permissions and link audiences with actual file labels. See [report commands](#report-commands). | No access change. Reconcile with the next report. | SAM; file label report also needs E5 | Available 2026-12-14 | [S-092], [S-599], [S-600], [S-601] |
| Site access review | Review | Reports > View reports > select affected sites > Initiate site access review > Send | `Start-SPOSiteReview -ReportID <report-id> -SiteID <site-id> -Comment "<scope>"` | Send affected SharePoint sites to owners at least 20 business days before the decision. | Owner: Site reviews > Complete review with comments. Check My review requests. | SAM | Available 2026-12-14 | [S-600], [S-602] |
| Site ownership | Fix | Lifecycle > Site ownership policies > Open > Create policy | Policy creation not documented on Learn | Two owners minimum. Simulate at Foundation and before each Controlled pilot wave; active at Production and Scale. Only zero owners triggers read-only. | Disable policy, assign owners, then unlock affected sites separately. | SAM | Available 2026-12-14 | [S-092], [S-603] |
| Inactive sites | Fix | Lifecycle > Inactive site policies > Open > Create policy | Policy creation not documented on Learn | Target six months inactive. Same rollout as ownership. Six months read-only, then archive if enabled; otherwise retain read-only. | Disable policy; unlock or reactivate affected sites separately. | SAM; archiving needs Microsoft 365 Archive | Available 2026-12-14 | [S-092], [S-604] |
| Site attestation | Fix | Lifecycle > Site attestation policies > Open > Create a policy | Policy creation not documented on Learn | Annual confirmation. Same rollout as ownership. Read-only if unanswered. | Disable policy; after confirmation use Sites > Active sites > select site > Unlock. | SAM | Available 2026-12-14 | [S-092], [S-605] |
| Block download | Fix | SharePoint Online Management Shell, per site | `Set-SPOSite -Identity <site-url> -BlockDownloadPolicy $true` | Off except for reviewer-approved, permanent browser-only access to Highly Confidential content needed by a broad audience. | After approval, set `-BlockDownloadPolicy $false` on the same site. | SAM | Available 2026-12-14 | [S-092], [S-606] |
| Content management assessment | Assess | Advanced Management > Start assessment | Start not documented on Learn | Run at Foundation and before each wave's Assess step, subject to the evidence rule below. | No access change. Rerun to check progress. | SAM | Available 2026-12-14 | [S-092], [S-607] |
| SharePoint agent insights | Report | Reports > sharing links or file sensitivity labels > Get AI insights | Not documented on Learn | Use with supported reports for triage, never as proof of access. | Dismiss insights; verify any suggested change separately. | SAM; label report needs E5 | Available 2026-12-14 | [S-092], [S-608] |
| Authentication context | Fix | Purview > Information protection > Highly Confidential > Edit label > Groups and sites > External sharing and Conditional Access settings > Choose an existing authentication context | Direct site equivalent: `Set-SPOSite -Identity <site-url> -ConditionalAccessPolicy AuthenticationContext -AuthenticationContextName "<name>"` | Apply through the Highly Confidential site label, not a second direct assignment. | Restore the approved label configuration, save and retest affected sites. | E5 with Compliance or Information Protection and Governance; check Entra prerequisites | Available 2026-12-14 | [S-609] |
| DSPM oversharing assessment | Assess | Purview > DSPM > Discover > Data risk assessments > Microsoft 365 > Default assessment > View details | Assessment creation not documented on Learn | Review the weekly top 100 SharePoint sites by usage. Create custom assessments for uncovered wave sites. [Purview setup #32](https://github.com/PerfectThymeTech/copilot-north-star/issues/32). | No access change. Export custom results before 30-day expiry; duplicate to rerun. | E5 | Available 2026-12-14 | [S-102], [S-106] |

The platform owner simulates all three policies across eligible sites tenant-wide and reviews results with business-unit governance leads. Active policies run monthly; enforce only after three unanswered monthly notices. Verify the six-month inactivity selector in simulation, not from the assessment's 180-day report. Disabling a policy stops future actions but doesn't unlock or unarchive sites [S-603], [S-604], [S-605], [S-607].

Don't confuse per-site RAC with **Policies > Access control > Restrict OneDrive access**, which limits OneDrive use across the tenant. The individual OneDrive policy uses the RAC commands with the personal site's URL and requires the owner in an allowed group. Neither is the response to a broad link [S-597], [S-598].

### Rationale and deviations

These approvers decide deviations from the recommendation. They cannot waive licensing or product limits. The AI council separately approves every temporary exception.

| Setting | Why | Trade-off | Deviate when | Approver |
|---|---|---|---|---|
| Restricted Content Discovery | Limits discovery while owners fix grants | Search misses useful files | Access itself must narrow; use verified RAC | AI council |
| RCD delegation | Central admins track every expiry | Slower response | A delegated team can enforce the same register and reviews | AI council |
| Restricted SharePoint Search | Avoids a retiring allow list | Migration takes site reviews | Delay switch-off only until replacement protection works | AI council |
| Restricted Access Control | Group membership adds a boundary to permissions | Wrong membership locks people out | A verified permission fix removes the business need | Security and compliance reviewer |
| Data access governance reports | Finds broad grants before rollout | Large snapshots take days | A rerun isn't eligible; require current checks | Security and compliance reviewer |
| Site access review | Owners know intended recipients | Review takes lead time | No owner is available; appoint a replacement immediately | Business-unit governance lead |
| Site ownership | Two owners cover absences without locking single-owner sites | More assignments | A managed site has a documented backup process | Business-unit governance lead |
| Inactive sites | Simulation and read-only recovery protect seasonal work | Stale content persists longer | A documented business cycle exceeds six months | Business-unit governance lead |
| Site attestation | Annual review limits stale permissions | Changes can occur between reviews | A regulated site needs more frequent confirmation | Security and compliance reviewer |
| Block download | Reduces local copies without denying browser use | No download, print or sync | An approved process needs managed offline copies | Security and compliance reviewer |
| Content management assessment | Finds ownership and sharing issues together | A snapshot ages | Collection is delayed; postpone the decision if evidence expires | Security and compliance reviewer |
| SharePoint agent insights | Helps prioritize large reports | Suggestions need validation | The report doesn't support insights; inspect it manually | Security and compliance reviewer |
| Authentication context | The site label consistently triggers stronger checks | Some client apps can't comply | An unsupported client needs an equivalent approved control | AI council |
| DSPM oversharing assessment | Custom scans cover sites outside the usage ranking | Extra scan time and E5 cost | Without E5, use SAM reports and owner evidence | Security and compliance reviewer |

## Recommendations

### Site remediation runbook

1. **Assess and report.** Start with the wave's site list. Compare the latest assessment and permission snapshot with fresh activity and file labels. Rate the actual grant, not the site's aggregate counts.
2. **Review.** Send supported SharePoint findings to site owners. In Site reviews, use **Manage Access** to check the intended audience and correct permissions. Record completion [S-602].
3. **Fix or restrict.** Verify a correction first. Use permanent RAC for a required group boundary. Otherwise, if a fix must wait, get AI council approval for a named owner and expiry within 90 days. Use RCD for discovery alone if effective in time, or RAC with a verified group when access must narrow or RCD will be late.
4. **Decide.** Record the [wave closure checks](./oversharing-remediation.md#wave-closure-criterion). Block if a review is pending, a high finding lacks a verified fix or effective approved protection, or a medium or low finding lacks an owner or due date.
5. **Follow up.** Remove temporary protection after verifying the fix. If still unfixed, obtain a new approval or retain protection, record the lapse as high and block the next wave. Review permanent groups annually.

### Report commands

Use `Get-SPODataAccessGovernanceInsight -ReportEntity PermissionedUsers` to check the snapshot. If collection is required and not yet active, start it for the activity report, for example `Start-SPOAuditDataCollectionForActivityInsights -ReportEntity SharingLinks_Anyone`. Allow 24 hours. Run `Start-SPODataAccessGovernanceInsight -ReportEntity SharingLinks_Anyone -Workload SharePoint -ReportType RecentActivity`. Repeat for `SharingLinks_PeopleInYourOrg`, `SharingLinks_Guests`, `EveryoneExceptExternalUsersAtSite` and `EveryoneExceptExternalUsersForItems`, giving the latter two distinct `-Name` values. These reports cover the last 28 days, not all outstanding grants [S-599], [S-600].

For each relevant label, run `Start-SPODataAccessGovernanceInsight -ReportEntity SensitivityLabelForFiles -Workload SharePoint -ReportType Snapshot -FileSensitivityLabelGUID <label-id> -FileSensitivityLabelName "<label>"`. Track reviews with `Get-SPOSiteReview -ReportEntity PermissionedUsers` [S-600].

## Diagrams

### D-05-23 – Choose a response for each site

**Tier**: generic

```mermaid
flowchart TD
    S["In wave scope"] -->|B01 Check exposure| T{"Above the remediation threshold?"}
    T -->|B02 No| L["Assign lower risks and evidence gaps"]
    T -->|B03 Yes| F{"Can the owner fix it in time?"}
    F -->|B04 Yes| V["Correct and verify permissions"]
    F -->|B05 No| P{"Must access stay limited to a group?"}
    P -->|B06 Yes| A["Approve permanent restriction and review annually"]
    P -->|B07 No| D{"Is timely discovery protection sufficient?"}
    D -->|B08 Yes| H["Approve temporary discovery limit"]
    D -->|B09 No| G{"Allowed group verified?"}
    G -->|B10 No| X["Block uncovered high risk"]
    G -->|B11 Yes| R["Approve temporary access limit"]
    H -->|B12 Apply| E{"Owner, approval, expiry within 90 days and effect verified?"}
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
| B02 | Check label evidence in Manage Access review and record follow-up | 1 |
| B03 | Initiate site access review | 2 |
| B04 | Site reviews > Manage Access > Complete review; verify the grant | 2–3 |
| B05 | Check site permissions against the intended audience | 3 |
| B06 | Restricted site access; record permanent RAC in the annex | 3, 5 |
| B07 | Check RCD propagation time and direct access needs | 3 |
| B08 | Approve the RCD exception | 3 |
| B09 | Check allowed group membership for RAC | 3 |
| B10 | Withhold RAC; record uncovered high risk | 4 |
| B11 | Approve stopgap RAC for the verified group | 3 |
| B12 | `Set-SPOSite -RestrictContentOrgWideSearch $true` with site identity | 3 |
| B13 | Restricted site access > Edit; apply approved group | 3 |
| B14 | Check RCD or RAC effect; withhold coverage | 4 |
| B15 | Check current SharePoint permissions and links | 4–5 |
| B16 | Turn off RCD or remove only the temporary RAC policy | 5 |
| B17 | Review RCD or RAC in the exception register | 5 |
| B18 | Link the new approval and repeat the RCD or RAC checks | 5 |
| B19 | Keep RCD or RAC on; mark approval lapsed and block | 5 |

**OneDrive**: use the [direct link procedure](#site-remediation-runbook), not this SharePoint site tree.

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

**Legend**: Numbered boxes show the runbook steps from left to right. Icons use the [icon register](../12-appendix/icon-register.md) [S-002], [S-559].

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
