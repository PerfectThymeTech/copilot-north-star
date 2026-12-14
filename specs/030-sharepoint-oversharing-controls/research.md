# Research: SharePoint oversharing controls

Commercial cloud, 2026-12-14. This supplements the [spec's product facts](spec.md#context).
Product limits come from Microsoft; choices of risk, timing and enforcement
come from the [three human rounds](spec.md#clarifications).

## Discovery is not authorization

- **Decision:** Follow [S-096](https://learn.microsoft.com/en-us/copilot/plan/secure-govern-copilot-foundational-deployment-guidance)
  for the deployment context and [S-092](https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license)
  for SAM entitlement after at least one Copilot license assignment. Refresh
  their register dates (Learn updates 2026-11-19 and 2026-08-18 respectively).
  Keep E5 requirements separate. Mention restricted site creation by apps
  only as an add-on.
- **Rationale:** [RCD](https://learn.microsoft.com/en-us/sharepoint/restricted-content-discovery)
  removes AI entry points and limits organization-wide discovery, not
  permissions, site search or use of an open document. The article includes
  recently interacted files while S-092 notes a recent-interaction exception.
  Cite both, distinguish discovery from content in use and avoid promising
  universal suppression. Verify effectiveness, not just the setting.
  [RAC](https://learn.microsoft.com/en-us/sharepoint/restricted-access-control)
  requires both permission and membership. Never use it to grant access.
- **Rejected:** continuing [Restricted SharePoint Search](https://learn.microsoft.com/en-us/sharepoint/restricted-sharepoint-search).
  New enablement was blocked on 2026-07-31; the notice supplies no final
  shutdown date. Fix or protect affected sites before disabling it. A
  permanent discovery restriction would mask bad permissions.

## Evidence and ownership

- **Decision:** Correlate [permissions snapshots and 28-day activity reports](https://learn.microsoft.com/en-us/sharepoint/data-access-governance-reports)
  at the affected item. A site with both sensitive files and broad links
  does not prove that those files are exposed. Use the owner's evidence
  and distinguish unknown labels from confirmed unlabeled files.
  [Site access review](https://learn.microsoft.com/en-us/sharepoint/site-access-review)
  is for supported SharePoint reports; the 20/10/5 business-day schedule
  is a North Star rule, not an automatic timeout.
- **Rationale:** [Content management assessment](https://learn.microsoft.com/en-us/sharepoint/content-management-assessment)
  recommends monthly reruns, not 30-day retention. The 30-day evidence age
  limit is a local policy. [S-106](https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing)
  (updated 2026-12-08) distinguishes weekly top-100 DSPM coverage from
  point-in-time custom results that expire after 30 days. Export before
  expiry; duplicate to reassess. Don't confuse these two assessments.
- **Rejected:** treating an old snapshot as proof of a fix or making the wave
  wait for every rerun. Use fresh activity, dated direct checks, then
  reconcile at the earliest rerun. Do not infer low risk from missing E5.

## Sharing and OneDrive

- **Decision:** Follow [tenant sharing](https://learn.microsoft.com/en-us/sharepoint/turn-external-sharing-on-or-off)
  and [site overrides](https://learn.microsoft.com/en-us/sharepoint/change-external-sharing-site).
  Use Specific people, View and authenticated guests rather than anonymous
  links. [Guest extension](https://support.microsoft.com/en-au/sharepoint/admin/manage-guest-expiration-for-a-site)
  uses Settings → Site permissions → Guest Expiration → Manage → Extend.
  The site owner needs appropriate site administration rights. Extension
  uses the configured duration; the policy isn't retroactive or a guarantee
  that separate group access ends.
- **Rationale:** The [OneDrive administration path](https://learn.microsoft.com/en-us/sharepoint/manage-user-profiles)
  is More features → User profiles → Manage User Profiles → Manage site
  collection owners. Use authorized, time-limited access for the affected
  account only. [Sharing controls](https://support.microsoft.com/en-gb/onedrive/sharepoint/manage-sharing-and-permissions-in-onedrive-and-sharepoint)
  distinguish removing a specific additional link from narrowing the main
  link to *Only people added*. Check other grants. Remove any temporary
  administrator assignment, never the user's own administration rights.
- **Rejected:** tenant-wide restriction or blanket removal of all grants
  would affect unrelated users. The manager escalation and direct removal
  after nonresponse are a manual North Star procedure, not a product timer.

## Lifecycle and page design

- **Decision:** Test all eligible sites in simulation before monthly active
  enforcement. [Ownership](https://learn.microsoft.com/en-us/sharepoint/site-ownership-policy)
  distinguishes a two-owner target from zero-owner enforcement.
  [Attestation](https://learn.microsoft.com/en-us/sharepoint/request-site-attestations)
  supports annual review. [Inactive site policy](https://learn.microsoft.com/en-us/sharepoint/inactive-site-policy)
  describes six months in reporting, not an exhaustive set of selectable
  thresholds. Mark six months as the North Star target and verify the
  selector in simulation; do not claim a Microsoft default. The separate
  six-month read-only period before Archive is documented.
- **Rationale:** Three unanswered monthly notices precede enforcement.
  Disabling a policy doesn't reverse its actions; document restoring affected
  sites separately. Keep sites read-only without Microsoft 365 Archive.
- **Rejected:** enforcing during pilot risks unintended locks. Expanding
  the process page duplicates operator detail; embedding commands in the
  generic tree violates neutrality. Use linked, keyed tables and a numbered
  product view as in the [section conventions](../../docs/contributing.md).
