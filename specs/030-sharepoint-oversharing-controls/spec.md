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
| Site lifecycle policies | **Policies** > **Site lifecycle management** > *Site ownership*, *Inactive site*, or *Site attestation* policies. Simulation runs once and reports; active runs monthly, notifies, and after three monthly notifications applies the chosen action: do nothing, read-only, or read-only for 3, 6, 9, or 12 months then archive (needs Microsoft 365 Archive). Policies don't delete sites. Attestation frequency 3, 6, or 12 months. Ownership sets a minimum number of owners (example: 2). Learn doesn't list the inactivity periods. Up to 100 excluded sites; OneDrive excluded. Pages updated 2026-08-19 and 2026-09-20. | new sources |
| Other SAM controls | Block download: per site, `Set-SPOSite -Identity <site-url> -BlockDownloadPolicy $true` (browser-only; no download, print, or sync; exclusions for owners and groups), updated 2026-07-01. Content management assessment: **Advanced Management** > **Start assessment** (inactive sites, ownership, broken inheritance, "Everyone except external users", sharing links; 2 to 72 hours; rerun every 30 days), updated 2026-07-01. SharePoint agent insights: **Get AI insights** on the sharing links, sensitivity label, inactive site policy, and change history reports, updated 2026-06-25. Authentication context: `Set-SPOSite -Identity <site-url> -ConditionalAccessPolicy AuthenticationContext -AuthenticationContextName <name>` or through a sensitivity label; not on the root site; known app limits (OneDrive sync, SharePoint mobile, Outlook, Viva Engage); needs E5 Compliance or E5 Information Protection and Governance, updated 2026-12-08. | new sources |
| Tenant sharing defaults | **Policies** > **Sharing**. External sharing levels: *Anyone*, *New and existing guests*, *Existing guests*, *Only people in your organization*; OneDrive can be equal or more restrictive than SharePoint, and each site equal or more restrictive than the tenant. *File and folder links* default: *Specific people* ("most restrictive"), *Only people in your organization*, or *Anyone with the link* (only when sharing is *Anyone*). Anyone links: expiration in days and View-only permission. Guests: "Guest access to a site or OneDrive will expire automatically after this many days". PowerShell: `Set-SPOTenant -SharingCapability` (Microsoft default `ExternalUserAndGuestSharing`, which is *Anyone*), `-CoreDefaultShareLinkScope` (replaces `-DefaultSharingLinkType`), `-CoreDefaultShareLinkRole` (replaces `-DefaultLinkPermission`; Microsoft default Edit), `-RequireAnonymousLinksExpireInDays`, `-ExternalUserExpirationRequired` (default False) with `-ExternalUserExpireInDays` (30 to 730). Site overrides: **Active sites** > site > **Sharing**, or `Set-SPOSite -DefaultShareLinkScope`, `-DefaultShareLinkRole`, `-SharingCapability`. Learn doesn't state the Microsoft default for the default link type. Pages updated 2026-07-01 (cmdlet references 2026-11-11 and 2026-10-23). | new sources |
| Microsoft Copilot guidance | [S-096] (updated 2026-11-19) names remediate oversharing, set up guardrails, and meet regulations, and links a blueprint deck that recommends RCD as interim protection, site access reviews for high-risk sites, removing interim protections once remediated, RAC by default for business-critical sites, and restricting company-wide sharing groups and Anyone links. [S-102] (updated 2026-12-08) says to use RCD or RAC "while remediating risks". | [S-096], [S-102] |
| Still to verify in plan research | The inactivity periods of the inactive sites policy; whether RAC applies to OneDrive per user or tenant-wide in the North Star; the date RSS stops working, if Learn publishes one. | — |

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Remediate overshared sites before a wave (Priority: P1)

A security and compliance reviewer prepares a rollout wave. They run the data access governance reports and the DSPM assessment for the wave's sites, apply the North Star thresholds to decide which sites are overshared, and for each overshared site follow one decision path: the site owner fixes it before the wave, or a temporary control (RCD, or RAC where the site must stay limited to a group) is applied as an exception with an owner and an expiry of at most 90 days. Every step names the SharePoint admin center path or the PowerShell cmdlet, and how to remove the control.

**Why this priority**: This is the deferred runbook. Without it, the wave process names controls that no one can apply consistently, and EP-01 and the section 10 Foundation and Controlled pilot criteria have no procedure to evidence.

**Independent Test**: Take the worked wave example and, for each overshared site, confirm that a reader can name the report that found it, the threshold it crossed, the control to apply, the exact path or cmdlet, the exception fields (owner, expiry), and the removal step, using only the control register and the runbook.

**Acceptance Scenarios**:

1. **Given** a wave site that a data access governance report flags above a North Star threshold, **When** the reviewer follows the runbook, **Then** the runbook leads to exactly one action: a permanent fix by the site owner, RCD as a temporary exception, or RAC, each with its path or cmdlet.
2. **Given** a site that the owner can't fix before the wave, **When** RCD is applied, **Then** the runbook requires an exception with an owner and an expiry of at most 90 days, and gives the removal step for when the fix is done or the exception expires.
3. **Given** a tenant that already uses Restricted SharePoint Search, **When** the platform owner reads the RSS row, **Then** the row says it's retiring, not to enable or extend it, and how to move to RCD and turn RSS off.
4. **Given** an overshared OneDrive, **When** the reviewer reads the RCD row, **Then** the row says RCD doesn't apply to OneDrive and names the control that does.

---

### User Story 2 - Respond to a site access review as a site owner (Priority: P2)

A site owner receives a site access review for their site. The North Star tells them what the review asks, the deadline before the wave, and what happens if they don't act: who is notified, and which temporary control the platform owner applies.

**Why this priority**: Site owners do the permanent fixes; without a deadline and a consequence, reviews stall and the wave stays blocked.

**Independent Test**: Read the site access review row and the runbook step for owners, and confirm they state the deadline relative to the wave decision, the escalation path, and the consequence of no response.

**Acceptance Scenarios**:

1. **Given** a site access review sent to a site owner, **When** the deadline passes without a response, **Then** the runbook names who is escalated to and which control is applied, recorded as an exception.
2. **Given** a site with no owner, **When** a review would be sent, **Then** the runbook names how ownership is restored (the site ownership policy, or the business-unit governance lead) before the review.

---

### User Story 3 - Set tenant sharing defaults and SAM policies at Foundation (Priority: P3)

A platform owner sets the tenant sharing defaults and turns on the SAM site lifecycle policies once, at Foundation, and knows when each policy moves from simulation to active mode in later stages.

**Why this priority**: Defaults reduce new oversharing between waves; they matter after the first wave's remediation path exists.

**Independent Test**: For each tenant sharing default and each SAM policy, confirm one North Star value per stage, with the path or cmdlet, a one-line reason, trade-off, and deviation rule with an approver.

**Acceptance Scenarios**:

1. **Given** a new tenant at Foundation, **When** the platform owner reads the tenant sharing defaults, **Then** each setting has exactly one North Star value, the path and the PowerShell parameter where Learn documents it, and a one-line reason, trade-off, and deviation rule.
2. **Given** the site ownership, inactive sites, and site attestation policies, **When** the platform owner reads their rows, **Then** each states the mode (off, simulation, or active) per stage.

---

### Edge Cases

- A tenant already has RSS turned on: the baseline gives the move to RCD and the turn-off step, and doesn't treat the RSS allow list as a control to keep.
- A site holds more than 500,000 items: RCD can take more than a week to take effect, so the runbook sets a lead time before the wave decision.
- A user recently interacted with content on a site under RCD: the content can still appear for that user, so RCD isn't a permission fix.
- An overshared OneDrive: RCD doesn't apply; the runbook names the control that does or the permission fix.
- A temporary control reaches its expiry before the fix: the runbook says what happens (renewal is a new exception decision, or the site leaves the wave scope).
- A site has no owner or an unresponsive owner: escalation path and consequence.
- A tenant has no E5 licenses: the sensitivity label report in the data access governance reports isn't available; the runbook names the fallback.
- No Copilot license is assigned yet: the SAM features for Copilot aren't available until at least one Copilot license is assigned [S-092].
- A site must stay restricted to a group for business reasons (not a temporary measure): RAC applies; whether that is an exception or a design decision follows the clarified rule (FR-009).
- Microsoft changes a control (status, path, or cmdlet) after the verification date: the row's status and verification date and the revalidation checklist catch it.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The North Star MUST have one SharePoint oversharing control baseline in section 05, home [NEEDS CLARIFICATION: a new section 05 page linked from oversharing remediation, or new subsections on the oversharing remediation page itself?]. The oversharing remediation page MUST link to it from the wave process and replace its *Deferred detail* entry for the site remediation runbook.
- **FR-002**: The baseline MUST have a control register with one row for each control in scope: Restricted Content Discovery; Restricted SharePoint Search (retiring); Restricted Access Control for SharePoint sites and for OneDrive; the data access governance reports; site access review; the site ownership, inactive sites, and site attestation policies; the block download policy; the content management assessment; SharePoint agent insights; Conditional Access through authentication context for sites; and the DSPM oversharing assessment. Restricted site creation by apps (SAM Plan 1) MUST be mentioned as out of scope, without a value.
- **FR-003**: Each control row MUST give: the SharePoint admin center path; the PowerShell cmdlet and parameter where Microsoft Learn documents one (or "not documented on Learn"); the North Star use and value per stage where the value changes; the wave process step it belongs to; the removal procedure; the license (Copilot license SAM, SAM Plan 1, or E5); the status with its verification date; and the source.
- **FR-004**: Each setting with a North Star value MUST state exactly one recommended value per stage (Foundation, Controlled pilot, Production, Scale), never a list of options without a recommendation, and MUST give, in one line each, why the value is right for an enterprise, the trade-off it accepts, and the condition under which a customer should deviate and who approves the deviation.
- **FR-005**: Restricted SharePoint Search MUST be marked as retiring, with the dates Learn gives, a "don't enable" North Star value, and a migration note: move the sites that need hiding to RCD or fix them, then turn RSS off.
- **FR-006**: The baseline MUST have a tenant sharing defaults table: the default sharing link type, the default link permission, the external sharing level for SharePoint and for OneDrive, the expiration of "Anyone" links, and guest access expiration. Each row gives the path, the PowerShell parameter, the Microsoft default, one North Star value with its reason, trade-off, and deviation rule, and the site-level override rule. [NEEDS CLARIFICATION: which North Star values for the default link type and the external sharing level?]
- **FR-007**: The site ownership, inactive sites, and site attestation policies MUST each have a simulation-to-active plan per stage: simulation from Foundation and active by Production (issue proposal, confirmed or changed in clarify), with the active-mode action and the owner who reviews simulation results.
- **FR-008**: The data access governance reports row MUST say which reports run before each wave and the North Star thresholds that put a site in a wave's remediation scope, and MUST map the result to the existing high, medium, and low ratings of the wave process.
- **FR-009**: Temporary controls MUST stay exceptions, not fixes: RCD, and RAC when it is used only until a fix is done, need an exception with an owner, a rationale, and an expiry of at most 90 days (constitution principle IV and the existing wave rule). [NEEDS CLARIFICATION: is RAC applied to a site that must stay limited to a group by design a permanent control recorded as a decision, or an exception with an expiry?]
- **FR-010**: The site access review row MUST give the owner deadline relative to the wave decision, the escalation path when an owner doesn't respond or the site has no owner, and the consequence (the control the platform owner applies, recorded as an exception).
- **FR-011**: The baseline MUST state when to use each of the other SAM controls (block download policy, content management assessment, SharePoint agent insights, Conditional Access through authentication context), with one North Star value per stage. Conditional Access policy design stays with the identity baseline (#28); the row links to it.
- **FR-012**: A site remediation runbook MUST give the per-site decision path (overshared? owner can fix before the wave? if not, RCD or RAC with an expiry), each branch labeled with its SharePoint admin center control or cmdlet, plus the lead time, verification, and removal steps.
- **FR-013**: The baseline MUST have a generic diagram (the per-site decision tree) and a product-specific diagram (report, site owner review, then fix or temporary RCD with an expiry), each with a title, legend, caption, description, and sources, and listed in the diagram index. Each branch of the decision tree MUST be labeled with the control or cmdlet.
- **FR-014**: The section 04 data governance oversight page MUST link to the baseline. The section 10 stage criteria evidence for the oversharing assessment MUST link to the procedure. The engineering projects content-work row "Site remediation runbook" MUST be resolved or updated to point to the runbook, and EP-01 MUST link to the baseline. The `docs/contributing.md` deferred-detail register MUST drop or update the site remediation runbook entry.
- **FR-015**: The DSPM row MUST link to the Purview AI risk configuration baseline (#32) for DSPM and Purview policy setup and MUST say to export results before they expire after 30 days [S-106]. Sensitivity label design stays with the label and DLP catalog (#29).
- **FR-016**: Every new source MUST be added to the source register; S-092, S-096, and S-106 MUST be re-verified; every control row MUST be on the revalidation checklist.
- **FR-017**: The baseline MUST NOT contain real site URLs, tenant identifiers, or real group names: it uses `<site-url>` and `<placeholder>` values. Tenant-specific values stay in the organization-specific annex.
- **FR-018**: The decisions behind the baseline MUST be recorded in a decision record, and the page MUST follow the page structure, decision log, and source citation conventions in `docs/contributing.md`; `pwsh -File tools/validate-docs.ps1` MUST pass.

### Key Entities

- **Control row**: one oversharing control; path, cmdlet, North Star value per stage, wave step, removal, license, status and verification date, source, reason, trade-off, deviation rule and approver.
- **Tenant sharing default**: one tenant-level sharing setting; path, PowerShell parameter, Microsoft default, North Star value, reason, trade-off, deviation rule, site-level override rule.
- **Lifecycle policy stage plan**: a SAM policy's mode (off, simulation, active) per stage, its active-mode action, and the reviewer of simulation results.
- **Site remediation decision**: one overshared site in a wave; the report and threshold that found it, the action (fix, RCD, or RAC), the owner, the expiry, and the removal step.
- **Temporary control exception**: an exception record from the existing exception template, with an owner, a rationale, and an expiry of at most 90 days.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of the controls listed in FR-002 appear in the control register with every FR-003 field filled, or "not documented on Learn" where Learn has no cmdlet.
- **SC-002**: 100% of settings with a North Star value state exactly one value per stage, with a reason, a trade-off, and a deviation condition with an approver.
- **SC-003**: For every overshared site in the worked example, a reader can name the action, its path or cmdlet, the exception owner and expiry, and the removal step from the baseline alone.
- **SC-004**: 0 temporary controls in the baseline or its examples lack an owner and an expiry of at most 90 days.
- **SC-005**: Restricted SharePoint Search appears only as retiring, with a migration note, and 0 recommendations to enable it.
- **SC-006**: The documentation validator passes with the new content, diagrams, sources, and links.

## Assumptions

- Commercial cloud only; SAM availability follows [S-092]. Government and sovereign clouds stay out of scope.
- The existing wave process, closure criterion, risk ratings, 90-day exception cap, and roles (security and compliance reviewer accountable, site owners responsible, platform owner for tenant controls) stay as they are; the baseline adds the procedure and the values, not a new process.
- Approvers for deviations follow the existing roles: the security and compliance reviewer for oversharing controls and thresholds, and the platform owner for operational settings, unless clarify decides otherwise.
- DSPM and Purview policy setup (#32), sensitivity label design (#29), and Conditional Access policy design (#28) stay with their companion baselines; this baseline links to them.
- Restricted site creation by apps needs the SAM Plan 1 add-on and is mentioned only.
- Facts not yet checked in specify (marked in the facts table) are verified in plan research before any value relies on them.
