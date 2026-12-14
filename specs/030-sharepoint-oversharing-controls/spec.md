# Feature Specification: SharePoint Oversharing Control Baseline

**Feature Branch**: `copilot/feature-sharepoint-oversharing-control`

**Created**: 2026-12-13

**Status**: Draft

**Issue**: #30

**Input**: User description: "Issue #30: [Feature]: SharePoint oversharing control baseline (Restricted Content Discovery, Restricted Access Control, SAM policies, sharing defaults). A SharePoint oversharing control baseline: for each control, the path or cmdlet, the North Star value, when to use it in the wave process, how to remove it, and the sharing and site-governance defaults to set before the first wave, with exactly one opinionated recommended value per setting, its reason, trade-off, and deviation rule."

## Context

Section 05 [oversharing remediation](../../docs/05-security-compliance-responsible-ai/oversharing-remediation.md) defines the wave process: scope, assess, report, review, fix, temporary control, and record. It names Microsoft Purview Data Security Posture Management (DSPM) assessments, SharePoint Advanced Management (SAM) data access governance reports, site access reviews, Restricted Content Discovery (RCD), and Restricted Access Control (RAC), and caps temporary controls at 90 days as an [exception](../../docs/04-governance-operating-model/approvals-and-exceptions.md). It defers the "tenant-specific site remediation runbook for SharePoint administrators". No page gives admin center paths, PowerShell, recommended tenant sharing defaults, or the setup of the SAM policies that come with a Copilot license. Engineering project [EP-01](../../docs/12-appendix/engineering-projects.md) depends on these controls, the section 10 Foundation exit criteria require the oversharing assessment, and the Controlled pilot exit requires the pilot wave to be closed ([stage criteria](../../docs/10-roadmap-maturity/stage-criteria.md)).

Microsoft is retiring Restricted SharePoint Search (RSS) and points customers to RCD. Older Microsoft guidance still describes RSS, so the baseline must say explicitly not to plan on it.

### Facts checked during specify (Microsoft Learn, 2026-12-13)

The issue's table was verified on 2026-12-11; this specify run re-checked it and fetched the pages the issue left unverified.


| Fact | Finding | Source |
|---|---|---|
| Restricted Content Discovery (RCD) | SharePoint admin center > **Sites** > **Active sites** > site > **Settings** > **Restrict content from Microsoft Copilot**; `Set-SPOSite -Identity <site-url> -RestrictContentOrgWideSearch $true` (off: `$false`; check with `Get-SPOSite`). Report: `Start-SPORestrictedContentDiscoverabilityReport`. Only SharePoint administrators manage it unless `Set-SPOTenant -DelegateRestrictedContentDiscoverabilityManagement $true` delegates it to site administrators, who then must give a justification. Not supported for OneDrive. Sites over 500,000 items can take more than a week to update. Permissions and the index stay unchanged; the Copilot button, AI actions (including creating agents), and *Create pages with AI* disappear on the site, and a "Restricted" tag shows. Learn calls it "a temporary governance control". Content already in use (for example an open document) isn't affected; [S-092] words this as "unless a user had a recent interaction". Needs a Copilot license and SAM. Page updated 2026-10-31. | new source; [S-092] |
| Restricted SharePoint Search (RSS) | "Restricted SharePoint Search is retiring. Starting July 31, 2026, new enablement is blocked. Use comprehensive data controls such as Restricted Content Discovery (RCD)." Learn gives no date when RSS stops working. Turn off: `Set-SPOTenantRestrictedSearchMode -Mode Disabled` (status: `Get-SPOTenantRestrictedSearchMode`). Allow list of up to 100 sites; "isn't a security boundary". Page updated 2026-08-18. | new source |
| Restricted Access Control (RAC) | Tenant: **Policies** > **Access control** > **Site-level access restriction** > **Allow access restriction**, or `Set-SPOTenant -EnableRestrictedAccessControl $true` (up to one hour). Site: **Active sites** > site > **Settings** > **Restricted site access** > **Edit**, or `Set-SPOSite -Identity <site-url> -RestrictedAccessControl $true -AddRestrictedAccessControlGroups <group-ids>`; remove with `-RemoveRestrictedAccessControlGroups` or `-ClearRestrictedAccessControl`. Up to 10 Microsoft Entra security groups or Microsoft 365 groups per site; a group-connected site uses its Microsoft 365 group by default; shared and private channel sites are set separately. A user needs both a permission and group membership. OneDrive: per OneDrive with the same cmdlets (the owner must be in a group), or tenant-wide by security group. Reports: `Start-SPORestrictedAccessForSitesInsights`. Page updated 2026-08-18. | new source |
| Site access review | Started from **Reports** > **Data access governance** > a supported report > select sites > **Initiate site access review** (up to 100 sites in the web view; more with PowerShell; up to 1,000 reviews per month from the site permissions report). Supported reports: sharing links, "Everyone except external users", and the oversharing baseline report using permissions. The owner gets an email, reviews on the **Site reviews** page, and selects **Complete review** with comments. **Learn documents no deadline or expiry**: a review stays "pending" until the owner completes it. Admins track it on **My review requests**. SharePoint sites only, not OneDrive. Page updated 2026-07-09. | new source |
| SAM features with a Copilot license | With at least one Copilot license assigned: site ownership, inactive sites, and site attestation policies (simulation and active mode); content management assessment; block download policy; SharePoint agent insights; Conditional Access (authentication contexts); RAC (SharePoint, OneDrive by security group, specific OneDrive sites); RCD; data access governance reports (sharing links, sensitivity labels "(Requires E5 or G5)", "Everyone except external users", permission state); site access review. Restricted site creation by apps needs the SAM Plan 1 add-on. Page updated 2026-08-18 (S-092 says 2026-06-30: re-verify). | [S-092] |
| Data access governance reports | **Reports** > **Data access governance**. Snapshot: *Site permissions across your organization* (recommended; rerun every 30 days; first run up to 5 days), *Site permissions for users or groups*, *Sensitivity label applied to files*. Activity (last 28 days, rerun every 24 hours): *Sharing links* (Anyone, People in the organization, Specific people), *Shared with "Everyone except external users"*. Learn suggests snapshots quarterly and activity reports monthly. Page updated 2026-11-20. | new source |
| Site lifecycle policies | **Policies** > **Site lifecycle management** > *Site ownership*, *Inactive site*, or *Site attestation* policies. Simulation runs once and reports; active runs monthly, notifies, and after three monthly notifications applies the chosen action: do nothing, read-only, or read-only for 3, 6, 9, or 12 months then archive (needs Microsoft 365 Archive). Policies don't delete sites. Attestation frequency 3, 6, or 12 months. Ownership sets a minimum number of owners (example: 2), and its read-only action applies only to sites with no owner. Learn doesn't list the inactivity periods in text; a site certified as still needed isn't checked again for a year. Up to 100 excluded sites; OneDrive excluded. Pages updated 2026-08-19 and 2026-09-20. | new sources |
| Other SAM controls | Block download: per site, `Set-SPOSite -Identity <site-url> -BlockDownloadPolicy $true` (browser-only; no download, print, or sync; exclusions for owners and groups), updated 2026-07-01. Content management assessment: **Advanced Management** > **Start assessment** (inactive sites, ownership, broken inheritance, "Everyone except external users", sharing links; 2 to 72 hours; rerun every 30 days), updated 2026-07-01. SharePoint agent insights: **Get AI insights** on the sharing links, sensitivity label, inactive site policy, and change history reports, updated 2026-06-25. Authentication context: `Set-SPOSite -Identity <site-url> -ConditionalAccessPolicy AuthenticationContext -AuthenticationContextName <name>` or through a sensitivity label; not on the root site; known app limits (OneDrive sync, SharePoint mobile, Outlook, Viva Engage); needs E5 Compliance or E5 Information Protection and Governance, updated 2026-12-08. | new sources |
| Tenant sharing defaults | **Policies** > **Sharing**. External sharing levels: *Anyone*, *New and existing guests*, *Existing guests*, *Only people in your organization*; OneDrive can be equal or more restrictive than SharePoint, and each site equal or more restrictive than the tenant. *File and folder links* default: *Specific people* ("most restrictive"), *Only people in your organization*, or *Anyone with the link* (only when sharing is *Anyone*). Anyone links: expiration in days and View-only permission. Guests: "Guest access to a site or OneDrive will expire automatically after this many days". PowerShell: `Set-SPOTenant -SharingCapability` (Microsoft default `ExternalUserAndGuestSharing`, which is *Anyone*), `-CoreDefaultShareLinkScope` (replaces `-DefaultSharingLinkType`), `-CoreDefaultShareLinkRole` (replaces `-DefaultLinkPermission`; Microsoft default Edit), `-RequireAnonymousLinksExpireInDays`, `-ExternalUserExpirationRequired` (default False) with `-ExternalUserExpireInDays` (30 to 730). Site overrides: **Active sites** > site > **Sharing**, or `Set-SPOSite -DefaultShareLinkScope`, `-DefaultShareLinkRole`, `-SharingCapability`. Learn doesn't state the Microsoft default for the default link type. Pages updated 2026-07-01 (cmdlet references 2026-11-11 and 2026-10-23). | new sources |
| Microsoft Copilot guidance | [S-096] (updated 2026-11-19) names remediate oversharing, set up guardrails, and meet regulations, and links a blueprint deck that recommends RCD as interim protection, site access reviews for high-risk sites, removing interim protections once remediated, RAC by default for business-critical sites, and restricting company-wide sharing groups and Anyone links. [S-102] (updated 2026-12-08) says to use RCD or RAC "while remediating risks". | [S-096], [S-102] |
| Still to verify in plan research | The inactivity periods of the inactive sites policy; the proposed 30-day availability of content management assessment results (distinct from the rerun interval); the administrative path and permissions for removing broad OneDrive links; the date RSS stops working, if Learn publishes one; whether site owners can extend guest access when it expires. | — |

## Clarifications

### Session 2026-12-14

- Q: Should the two diagrams be a per-site decision tree (generic) and a left-to-right flow from report to site owner review to fix or temporary control (product-specific), as the issue describes? → A: Yes (A). Use the top-to-bottom SharePoint decision tree with branch labels and a OneDrive note, and the numbered left-to-right runbook flow in FR-013. Round 2 replaces the original expiry step with the rule in FR-009.
- Q: Should the control baseline be a new section 05 page linked from the oversharing remediation page, rather than new subsections on that page? → A: Yes (A). A new page, `docs/05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md` ("SharePoint oversharing controls"), holds the control register, the tenant sharing defaults, the lifecycle policy plan, the runbook, and both diagrams. Oversharing remediation links to it from the wave process and replaces its *Deferred detail* runbook entry with the link.
- Q: Which set of tenant sharing defaults should the North Star recommend from Foundation onward? → A: A. Default link *Specific people* with *View*; external sharing *New and existing guests* for SharePoint and *Existing guests* for OneDrive; *Anyone* links off, so there is no *Anyone* expiration to set; guest access expires after 90 days, and site owners can extend it. The same values apply at every stage from Foundation.
- Q: When a site must stay limited to one group for business reasons (for example HR or legal), should Restricted Access Control be a permanent control with an owner and a yearly review, rather than a 90-day exception? → A: Yes (A). By-design RAC is a permanent control: the security and compliance reviewer approves it, the site owner owns it, it's recorded in the organization-specific annex, and its groups are reviewed every 12 months. Stopgap RAC (used only until a permission fix is done) stays an exception of at most 90 days.
- Q: How long should a site owner have to complete a site access review, and what happens when they don't respond in time? → A: A. The owner has 10 business days, and reviews start at least 20 business days before the wave decision. With no response, the security and compliance reviewer escalates to the business-unit governance lead, who has 5 business days to name a new owner or have the site fixed; after that, the platform owner applies RCD (or RAC) as an exception owned by the governance lead, with an expiry of at most 90 days.

- Q: Which report findings put a site in remediation scope? → A: C. Only overshared content labeled Confidential or higher crosses the threshold. Broad access to unlabeled content is low risk.
- Q: How should the three site lifecycle policies roll out? → A: A. Simulate tenant-wide at Foundation and before each Controlled pilot wave. Activate all three at Production and keep them active at Scale, with the enforcement rules in FR-007.
- Q: Should the baseline adopt the other proposed SAM settings? → A: A. Use the assessment and agent insights in the wave, target block download and authentication context to Highly Confidential content as specified in FR-011, and keep RCD delegation off.
- Q: What happens if a temporary control expires before the fix? → A: A. The reviewer brings it to the AI council at least 20 business days before expiry. Without new approval the exception lapses, the restriction stays on, and an open high finding blocks the next wave until fixed.
- Q: How should an overshared OneDrive be handled? → A: B. Give the owner 10 business days to remove broad links. On nonresponse, escalate to the owner's manager and have the platform owner remove the links directly, without an exception.

- Q: Which exposures of Confidential or higher content are high rather than medium? → A: A. Everyone, Everyone except external users, organization-wide links and Anyone links are high. Unintended named users or groups are medium.
- Q: Can a wave close if a broadly shared file's label can't be confirmed? → A: B. Yes, if all other criteria pass. Track a medium evidence gap with an owner and due date, not confirmed oversharing.
- Q: What evidence counts between report runs? → A: A. Use the latest assessment and snapshot, each at most 30 days old, with fresh activity reports. Check current permissions and links for each fix, date the evidence and reconcile at the first available rerun.
- Q: When should a temporary restriction limit access rather than discovery? → A: A. Prefer RCD for discovery alone. Use stopgap RAC with a verified group if access must narrow or RCD won't take effect by the decision. Verify effectiveness; outstanding owner reviews still block closure.
- Q: Where should SharePoint controls and commands appear for each branch? → A: A. Use neutral actions and branch IDs in the generic tree. Map each ID to its control or command in a table immediately below it.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Remediate overshared sites before a wave (Priority: P1)

A security and compliance reviewer compares permission and sharing reports with sensitivity labels and, where licensed, the DSPM assessment. For overshared content labeled Confidential or higher, the reviewer follows the SharePoint site remediation path or the OneDrive link removal procedure. The reviewer tracks broad access to unlabeled content as low risk with an owner and due date. Every action names the admin center path or PowerShell cmdlet and how to remove any restriction.

**Why this priority**: This is the deferred runbook. Without it, the wave process names controls that no one can apply consistently, and EP-01 and the section 10 Foundation and Controlled pilot criteria have no procedure to evidence.

**Independent Test**: Take the worked wave example and, for each finding, identify the report, label evidence, rating, action and path or cmdlet. For temporary controls, also identify the exception owner, expiry, renewal decision and removal step using only the control register and runbook.

**Acceptance Scenarios**:

1. **Given** a high SharePoint finding, **When** the reviewer follows the runbook, **Then** it identifies the applicable action and path or cmdlet: owner fix, permanent RAC by design, or an approved temporary restriction (RCD or stopgap RAC under FR-010).
2. **Given** a site that the owner can't fix before the wave, **When** RCD is applied, **Then** the runbook requires an exception with an owner and an expiry of at most 90 days, and gives the removal step after a verified fix.
3. **Given** a tenant that already uses Restricted SharePoint Search, **When** the platform owner reads the RSS row, **Then** the row says it's retiring, not to enable or extend it, and how to move to RCD and turn RSS off.
4. **Given** an overshared OneDrive, **When** its owner hasn't responded within 10 business days, **Then** the reviewer escalates to the owner's manager and the platform owner removes the broad links directly, without RAC or an exception.
5. **Given** a site that must stay limited to one group by design (for example HR or legal), **When** RAC is applied, **Then** the runbook records it as a permanent control approved by the security and compliance reviewer, owned by the site owner, recorded in the organization-specific annex, with its groups reviewed every 12 months, not as a 90-day exception.
6. **Given** Confidential files shared outside their intended audience, **When** one is shared with "Everyone except external users" and another with a named project group, **Then** the reviewer rates the first high and the second medium. Broad access to a confirmed unlabeled file is low.
7. **Given** an unfixed site under RCD or stopgap RAC, **When** the exception expires without fresh AI council approval, **Then** the restriction remains in place but no longer satisfies wave closure. The next wave is blocked until the owner fixes the site.
8. **Given** an unavailable label report and an owner unable to confirm the label, **When** the reviewer assigns the evidence gap an owner and due date, **Then** the wave can close if all other criteria pass. The unknown label counts as neither confirmed oversharing nor confirmed absence of a label.
9. **Given** a permission fix after a snapshot, **When** the report can't yet be rerun, **Then** a dated check of current permissions and links can verify the fix, but the old snapshot alone cannot. The reviewer reconciles the check with the first available rerun.

---

### User Story 2 - Respond to a site access review as a site owner (Priority: P2)

A site owner receives a site access review for their site at least 20 business days before the wave decision. The North Star tells them what the review asks, that they have 10 business days to complete it, and what happens if they don't act: the security and compliance reviewer escalates to the business-unit governance lead, who has 5 business days to name a new owner or have the site fixed, and after that the platform owner applies RCD (or RAC) as an exception owned by the governance lead.

**Why this priority**: Site owners do the permanent fixes; without a deadline and a consequence, reviews stall and the wave stays blocked.

**Independent Test**: Read the site access review row and the runbook step for owners, and confirm they state the deadline relative to the wave decision, the escalation path, and the consequence of no response.

**Acceptance Scenarios**:

1. **Given** a site access review sent to a site owner, **When** 10 business days pass without a completed review, **Then** the runbook says the security and compliance reviewer escalates to the business-unit governance lead, who has 5 business days to name a new owner or have the site fixed; after that, the platform owner applies RCD (or RAC) as an exception owned by the governance lead, with an expiry of at most 90 days.
2. **Given** a site with no owner, **When** a review would be sent, **Then** the runbook says the business-unit governance lead names a new owner (the site ownership policy finds such sites) before the review is sent, within the same 20-business-day lead time.
3. **Given** RCD won't take effect before the decision, **When** the reviewer confirms the allowed group, **Then** the platform owner uses approved stopgap RAC. An unverified restriction cannot cover a high finding, and even a verified restriction cannot replace an incomplete owner review.

---

### User Story 3 - Set tenant sharing defaults and SAM policies at Foundation (Priority: P3)

A platform owner sets the tenant sharing defaults and turns on the SAM site lifecycle policies once, at Foundation, and knows when each policy moves from simulation to active mode in later stages.

**Why this priority**: Defaults reduce new oversharing between waves; they matter after the first wave's remediation path exists.

**Independent Test**: For each tenant sharing default and each SAM policy, confirm one North Star value per stage, with the path or cmdlet, a one-line reason, trade-off, and deviation rule with an approver.

**Acceptance Scenarios**:

1. **Given** a new tenant at Foundation, **When** the platform owner reads the tenant sharing defaults, **Then** each setting has exactly one North Star value, the path and the PowerShell parameter where Learn documents it, and a one-line reason, trade-off, and deviation rule.
2. **Given** a Controlled pilot wave, **When** the platform owner reruns all three simulations, **Then** the platform owner and business-unit governance leads review the reports without enforcing restrictions.
3. **Given** active policies at Production or Scale, **When** three monthly notifications go unanswered, **Then** the ownership policy flags a single-owner site but only makes an ownerless site read-only, and the inactivity policy never archives a site without Microsoft 365 Archive.
4. **Given** a site with Highly Confidential content, **When** a broad audience needs browser-only access, **Then** the reviewer approves block download for that site rather than enabling it tenant-wide.

---

### Edge Cases

- A tenant already has RSS turned on: the baseline gives the move to RCD and the turn-off step, and doesn't treat the RSS allow list as a control to keep.
- On sites over 500,000 items, RCD can take more than a week. The minimum review schedule leaves only five business days after escalation. Check timing before relying on RCD and follow FR-010 if it won't be effective in time.
- A user recently interacted with content on a site under RCD: the content can still appear for that user, so RCD isn't a permission fix.
- An overshared OneDrive: neither RCD nor a SharePoint site access review applies. Use direct link removal (FR-012).
- An exception lapses before the fix: keep the restriction, record a high finding regardless of label and block the next wave decision (FR-009).
- A site has no owner or an unresponsive owner: the security and compliance reviewer escalates to the business-unit governance lead, who has 5 business days to name a new owner or have the site fixed; after that, the platform owner applies RCD (or RAC) as an exception owned by the governance lead (FR-010).
- Without the E5 sensitivity label report, ask the owner to check the affected files. If the label remains unknown, apply the medium evidence gap rule (FR-008).
- No Copilot license is assigned yet: the SAM features for Copilot aren't available until at least one Copilot license is assigned [S-092].
- A site must stay restricted to a group for business reasons (not a temporary measure): RAC applies as a permanent control, approved by the security and compliance reviewer, owned by the site owner, recorded in the organization-specific annex, with its groups reviewed every 12 months (FR-009).
- Microsoft changes a control (status, path, or cmdlet) after the verification date: the row's status and verification date and the revalidation checklist catch it.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The North Star MUST have one SharePoint oversharing control baseline in section 05, on a new page, `docs/05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md` ("SharePoint oversharing controls"), that holds the control register, the tenant sharing defaults, the lifecycle policy plan, the site remediation runbook, and both diagrams. The oversharing remediation page MUST link to it from the wave process and replace its *Deferred detail* entry for the site remediation runbook with the link.
- **FR-002**: The baseline MUST have a control register with one row for each control in scope: Restricted Content Discovery; Restricted SharePoint Search (retiring); Restricted Access Control for SharePoint sites and for OneDrive; the data access governance reports; site access review; the site ownership, inactive sites, and site attestation policies; the block download policy; the content management assessment; SharePoint agent insights; Conditional Access through authentication context for sites; and the DSPM oversharing assessment. Restricted site creation by apps (SAM Plan 1) MUST be mentioned as out of scope, without a value.
- **FR-003**: Each control row MUST give: the SharePoint admin center path; the PowerShell cmdlet and parameter where Microsoft Learn documents one (or "not documented on Learn"); the North Star use and value per stage where the value changes; the wave process step it belongs to; the removal procedure; the license (Copilot license SAM, SAM Plan 1, or E5); the status with its verification date; and the source.
- **FR-004**: Each setting with a North Star value MUST state exactly one recommended value per stage (Foundation, Controlled pilot, Production, Scale), never a list of options without a recommendation, and MUST give, in one line each, why the value is right for an enterprise, the trade-off it accepts, and the condition under which a customer should deviate and who approves the deviation.
- **FR-005**: Restricted SharePoint Search MUST be marked as retiring, with the dates Learn gives, a "don't enable" North Star value, and a migration note: move the sites that need hiding to RCD or fix them, then turn RSS off.
- **FR-006**: The baseline MUST have a tenant sharing defaults table: the default sharing link type, the default link permission, the external sharing level for SharePoint and for OneDrive, the expiration of "Anyone" links, and guest access expiration. Each row gives the path, the PowerShell parameter, the Microsoft default, one North Star value with its reason, trade-off, and deviation rule, and the site-level override rule. The North Star values, the same at every stage from Foundation, are: default link *Specific people*; default permission *View*; external sharing *New and existing guests* for SharePoint and *Existing guests* for OneDrive; *Anyone* links off, so the *Anyone* expiration row states that there is no value to set; guest access expires after 90 days, and site owners can extend it.
- **FR-007**: The platform owner MUST simulate all three policies across eligible sites tenant-wide at Foundation and before each Controlled pilot wave, reviewing results with the business-unit governance leads. All three run in active mode at Production and Scale. After three unanswered monthly notifications:
  - **Ownership**: require at least two owners; set only sites with zero owners to read-only.
  - **Inactivity**: flag sites after six months without activity. Set them to read-only for six months before archiving; if Microsoft 365 Archive isn't enabled, keep them read-only instead.
  - **Attestation**: require confirmation every 12 months; set unattested sites to read-only.
- **FR-008**: Before each wave, the reviewer MUST compare site permissions, sharing links and "Everyone except external users" findings with file sensitivity labels (E5 report where available). Only oversharing of content labeled Confidential or higher puts a site in remediation scope on report evidence. Explain the risk of incomplete labeling and apply the existing wave closure criterion:
  - **High**: Confidential or higher content exposed beyond its intended audience through *Everyone*, *Everyone except external users*, organization-wide links or *Anyone* links. Require a verified fix or an effective temporary restriction with an approved, active exception.
  - **Medium**: the same sensitivity level shared with unintended named users or groups. Record an owner and due date.
  - **Medium evidence gap**: if the report is unavailable and the owner can't confirm a broadly shared file's label, record an owner and due date. This is not confirmed oversharing and does not block closure if all other criteria pass.
  - **Low**: broad access to confirmed unlabeled content. Record an owner and due date, not a site restriction.
- **FR-009**: Temporary controls MUST stay exceptions, not fixes: RCD, and stopgap RAC (used only until a permission fix is done), need an exception with an owner, a rationale, and an expiry of at most 90 days (constitution principle IV and the existing wave rule). RAC on a site that must stay limited to one group by design (for example HR or legal) MUST be a permanent control instead: the security and compliance reviewer approves it, the site owner owns it, it's recorded in the organization-specific annex, and its groups are reviewed every 12 months.
  - At least 20 business days before expiry, the security and compliance reviewer MUST bring the exception to the AI council. Renewal requires approval of a **new** exception of at most 90 days.
  - If the site is still unfixed at expiry, keep the restriction on. Without renewal, mark the exception **lapsed** and record an open high finding that blocks the next wave decision until the owner fixes the site. Keeping the restriction on does not extend approval.
- **FR-010**: Reviews MUST start at least 20 business days before the wave decision. The site owner has 10 business days to complete the review. With no response or no owner, the security and compliance reviewer escalates to the business-unit governance lead, who has 5 business days to name a new owner or have the site fixed. After that, the governance lead owns any temporary exception (FR-009).
  - When a SharePoint site can't be fixed in time, the platform owner MUST prefer RCD for discovery alone if it will take effect by the decision. If access must narrow or RCD won't take effect in time, use stopgap RAC only for a group the reviewer has verified.
  - Count only effective restrictions verified under an approved exception of at most 90 days. If the required group can't be verified, do not rely on RAC. Uncovered high findings and incomplete owner reviews each block the wave.
- **FR-011**: From Foundation onward, the baseline MUST prescribe these SAM settings:
  - Run the content management assessment at Foundation and before each wave's *Assess* step, using FR-012 between eligible runs. Use SharePoint agent insights with supported data access governance reports at *Report*.
  - Leave block download off by default. Where a broad audience needs browser-only access to Highly Confidential content, the security and compliance reviewer approves it as a permanent per-site control.
  - Apply authentication context through the Highly Confidential sensitivity label (E5). Link to the identity baseline (#28) for Conditional Access policy design.
  - Keep RCD delegation to site administrators off. Only SharePoint administrators apply RCD.
- **FR-012**: The runbook MUST give the lead time and map each decision branch to its SharePoint admin center control or cmdlet. Apply FR-008, seek an owner fix before the wave decision, and distinguish permanent group restrictions from temporary controls (FR-009). Verify the fix before removing temporary controls. Expiry alone MUST NOT trigger removal.
  - **Evidence**: rerun the report to verify a fix when eligible. Within the 30-day rerun interval, use the latest content management assessment and permissions snapshot (each at most 30 days old) with fresh activity reports. Accept a dated check of current permissions and links for each fix, never an earlier snapshot alone. Rerun at the first opportunity and reconcile the results with the dated checks.
  - **OneDrive**: the security and compliance reviewer asks the owner to remove broad links, such as *People in your organization* or *Anyone*, within 10 business days. On nonresponse the reviewer escalates to the owner's manager and the platform owner removes the links directly. Document and verify the fix. Do not initiate a site access review, apply RCD or RAC, or open an exception for this path.
- **FR-013**: The baseline MUST have two diagrams, each with a title, legend, caption, description, sources and a diagram index entry.
  - **Generic**: top-to-bottom per-site decision tree with vendor-neutral actions and branch IDs. *In wave scope* → *Above the remediation threshold?* (no: record and track any lower-risk findings) → *Can the owner fix it before the wave decision?* (yes: fix through the review and verify) → if not, *Must access stay limited to a group?* (yes: permanent group restriction; no: distinguish temporary discovery and access restrictions under FR-010, with owner and expiry). Map every branch ID to its SharePoint control or command in a table immediately below the tree. Add a note pointing to the OneDrive link removal procedure (FR-012).
  - **Product-specific**: left-to-right flow across the SharePoint admin center (data access governance report, site access review, RCD or RAC), site owner and exception register. Number the steps to match the runbook.
  - Both diagrams MUST distinguish removal after a verified fix from renewal or lapse while unfixed (FR-009).
- **FR-014**: The section 04 data governance oversight page MUST link to the baseline. The section 10 stage criteria evidence for the oversharing assessment MUST link to the procedure. The engineering projects content-work row "Site remediation runbook" MUST be resolved or updated to point to the runbook, and EP-01 MUST link to the baseline. The `docs/contributing.md` deferred-detail register MUST drop or update the site remediation runbook entry.
- **FR-015**: The DSPM row MUST link to the Purview AI risk configuration baseline (#32) for DSPM and Purview policy setup and MUST say to export results before they expire after 30 days [S-106]. Sensitivity label design stays with the label and DLP catalog (#29).
- **FR-016**: Every new source MUST be added to the source register; S-092, S-096, and S-106 MUST be re-verified; every control row MUST be on the revalidation checklist.
- **FR-017**: The baseline MUST NOT contain real site URLs, tenant identifiers, or real group names: it uses `<site-url>` and `<placeholder>` values. Tenant-specific values stay in the organization-specific annex.
- **FR-018**: The decisions behind the baseline MUST be recorded in a decision record, and the page MUST follow the page structure, decision log, and source citation conventions in `docs/contributing.md`; `pwsh -File tools/validate-docs.ps1` MUST pass.

### Key Entities

- **Control row**: one oversharing control; path, cmdlet, North Star value per stage, wave step, removal, license, status and verification date, source, reason, trade-off, deviation rule and approver.
- **Tenant sharing default**: one tenant-level sharing setting; path, PowerShell parameter, Microsoft default, North Star value, reason, trade-off, deviation rule, site-level override rule.
- **Lifecycle policy stage plan**: a SAM policy's mode (simulation or active) per stage, its threshold, active-mode action and reviewers of simulation results.
- **Site remediation decision**: a wave finding or evidence gap; report and date, affected content, label evidence, access, rating, action, owner, due date, dated verification and reconciliation, and any temporary restriction's expiry and removal step.
- **Temporary control exception**: an RCD or stopgap RAC record in the existing exception template with owner, rationale, review date, expiry of at most 90 days and status (active, lapsed or closed). Track whether the restriction is on separately from approval status.
- **By-design RAC record**: a permanent RAC on a site that must stay limited to one group; the approver (security and compliance reviewer), the owner (site owner), the record in the organization-specific annex, the allowed groups, and the next 12-month group review date.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of the controls listed in FR-002 appear in the control register with every FR-003 field filled, or "not documented on Learn" where Learn has no cmdlet.
- **SC-002**: 100% of settings with a North Star value state exactly one value per stage, with a reason, a trade-off, and a deviation condition with an approver.
- **SC-003**: For every finding in the worked example, a reader can identify its rating and action from the baseline alone, including the path or cmdlet for each fix or restriction. For every temporary control, the reader can also identify the exception owner, expiry, renewal or lapse outcome and removal step.
- **SC-004**: 0 temporary controls (RCD and stopgap RAC) in the baseline or its examples lack an owner and an expiry of at most 90 days, and 100% of by-design RAC examples name the approver, the owner, the annex record, and the next group review date.
- **SC-005**: Restricted SharePoint Search appears only as retiring, with a migration note, and 0 recommendations to enable it.
- **SC-006**: The documentation validator passes with the new content, diagrams, sources, and links.
- **SC-007**: Every generic decision branch has a neutral action and a unique ID with exactly one matching row in the adjacent control table. No product names or commands appear inside the generic tree.

## Assumptions

- Commercial cloud only; SAM availability follows [S-092]. Government and sovereign clouds stay out of scope.
- The existing wave process, closure criterion, risk ratings, 90-day exception cap, and roles (security and compliance reviewer accountable, site owners responsible, platform owner for tenant controls) stay as they are; the baseline adds the procedure and the values, not a new process.
- Approvers for deviations follow the existing roles: the security and compliance reviewer for oversharing controls and thresholds, and the platform owner for operational settings. The AI council approves exceptions under section 04.
- DSPM and Purview policy setup (#32), sensitivity label design (#29), and Conditional Access policy design (#28) stay with their companion baselines; this baseline links to them.
- Restricted site creation by apps needs the SAM Plan 1 add-on and is mentioned only.
- Facts not yet checked in specify (marked in the facts table) are verified in plan research before any value relies on them.
