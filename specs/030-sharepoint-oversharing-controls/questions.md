---
feature: 030-sharepoint-oversharing-controls
gate: clarify
round: 2
status: answered
---

# Open questions: clarify round 2

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot Q1: A, Q2: A, Q3: yes, Q4: A, Q5: B`.
- **In a live agent session**, answer in chat when the agent asks.

`yes` or `recommended` accepts the recommended option. You can also answer in
your own words in five words or fewer where a question offers *Short*. Write
`defer Qn: <reason>` to defer a low-impact clarify question; none of the
questions below can be deferred, because each one changes scope or security.

Round 1 is integrated in `spec.md` (section *Clarifications*). This round
covers what the fresh scan found still open: the report thresholds (FR-008),
the lifecycle policy plan (FR-007), the other SharePoint Advanced Management
(SAM) controls (FR-011), what happens when a temporary control reaches its
expiry, and overshared OneDrive accounts. Facts were checked on Microsoft Learn
on 2026-12-13 and 2026-12-14.

## Q1: Report thresholds and risk ratings

**Question:** Which data access governance report findings should put a site in a wave's remediation scope, and at which risk rating? (FR-008)

Why it matters: the thresholds decide how many sites each wave must fix
before it can close, and the wave closure criterion blocks a wave only on
high findings. Learn gives report types but no thresholds.

**Recommended:** Option A: it keeps today's North Star default (labeled
confidential content reachable by everyone except external users is high) and
adds the other two ways content becomes reachable by the whole organization
(organization-wide and *Anyone* links), so Copilot can't surface confidential
content through a gap the reports already show; broad access to unlabeled
content stays medium, so waves aren't blocked on low-risk sites.

| Option | Description |
| --- | --- |
| A | **Reports**: *Site permissions across your organization* (snapshot, rerun every 30 days) at the wave's *Assess* step, plus the *Sharing links* and *Shared with "Everyone except external users"* activity reports at the *Report* step. **High**: content labeled Confidential or higher that is reachable through "Everyone except external users", "Everyone", a *People in your organization* link, or an *Anyone* link. **Medium**: the same broad-access patterns on sites with no Confidential or higher labels, or a site that more than 1,000 users can access. **Low**: a site with fewer than 2 owners or with no activity for 6 months, and no broad access. **Without E5** (no sensitivity label report): broad access on a site that its business-unit governance lead marks as holding confidential content is high. |
| B | Stricter: any site reachable through "Everyone except external users", "Everyone", or an *Anyone* link is high, whatever its labels. Simpler and safer, but most early waves stay blocked until every broad-access site is fixed. |
| C | Label-only: only content labeled Confidential or higher counts; broad access to unlabeled content is low. Fewer findings, but it relies on labeling coverage that most tenants don't have at Foundation. |
| Short | Provide a different short answer (<=5 words) |

## Q2: Lifecycle policy plan

**Question:** Which plan per stage should the site ownership, inactive sites, and site attestation policies follow? (FR-007)

Why it matters: ownerless and inactive sites are where oversharing goes
unnoticed, and active policies can set sites to read-only. Learn: simulation
mode runs once and reports; active mode runs monthly and acts after three
monthly notifications (do nothing, read-only, or read-only for 3, 6, 9, or 12
months and then archive through Microsoft 365 Archive). The site ownership
policy sets read-only only on sites with no owner. Policies never delete sites,
and turning a policy off doesn't undo its actions.

**Recommended:** Option A: simulation at Foundation shows the size of the
problem without disrupting anyone, the Controlled pilot rerun lets the pilot
waves fix the findings first, and active mode by Production stops new ownerless
and inactive sites from building up as Copilot reaches everyone; read-only
before archive gives owners a last, visible chance to respond.

| Option | Description |
| --- | --- |
| A | **Foundation**: all three policies in simulation, tenant-wide; the platform owner and the business-unit governance leads review the reports. **Controlled pilot**: simulation rerun before each wave. **Production and Scale**: active. **Values**: site ownership, minimum 2 owners, action read-only (ownerless sites only); inactive sites, 6 months without activity, action read-only for 6 months and then archive (read-only only, if Microsoft 365 Archive isn't enabled); site attestation, every 12 months, action read-only. |
| B | As A, but every active policy only notifies and reports (*Do nothing*); business-unit governance leads follow up by hand. No disruption, but nothing happens when owners ignore the notifications. |
| C | As A, but active from the Controlled pilot onward. Earlier enforcement, while the pilot is still learning the process. |
| Short | Provide a different short answer (<=5 words) |

## Q3: Other SAM controls

**Question:** Should the North Star adopt these values for the other SAM controls as proposed? (FR-011)

Why it matters: each of these is in the Copilot license SAM set, and the
control register needs one value per stage for each.

**Recommended:** Option A: the assessment and the AI insights speed up the
report step at no extra license cost; block download and authentication context
protect the few sites where viewing in a browser is acceptable but copying out
isn't, without slowing down every site; delegating RCD to site administrators
would let a site hide itself from Copilot without the exception record that
principle IV requires.

| Option | Description |
| --- | --- |
| A | Adopt as proposed. **Content management assessment**: run at Foundation and before each wave's *Assess* step (results stay 30 days). **Block download policy**: off by default; applied per site, as a permanent control approved by the security and compliance reviewer, to sites with Highly Confidential content that a broad audience must view in the browser. **SharePoint agent insights**: used with the data access governance reports at the *Report* step. **Authentication context**: applied through the Highly Confidential sensitivity label (E5), with the Conditional Access policy designed in #28. **RCD management by site administrators** (`-DelegateRestrictedContentDiscoverabilityManagement`): off; only SharePoint administrators apply RCD. |
| B | As A, but no authentication context until the identity baseline (#28) is merged; the row says "not used" until then. |
| C | As A, but block download is on for every site labeled Highly Confidential, through the label, from Foundation. Broader protection, but it blocks sync and desktop apps on those sites. |
| Short | Provide a different short answer (<=5 words) |

## Q4: Temporary control at expiry

**Question:** What happens when a temporary control (RCD or stopgap RAC) reaches its 90-day expiry and the site still isn't fixed? (FR-009, edge case on expiry)

Why it matters: section 04 says an exception that isn't renewed lapses and the
control applies again. Here the "control" is the oversharing rule, so removing
RCD at expiry would make the content visible to Copilot again while the site is
still overshared.

**Recommended:** Option A: it never reopens overshared content to Copilot,
keeps renewal a new decision by the AI council (as section 04 requires), and
makes an unrenewed exception visible as a high finding that blocks the next
wave decision, so it can't drift.

| Option | Description |
| --- | --- |
| A | The control stays on. At least 20 business days before expiry, the security and compliance reviewer brings the exception to the AI council, which renews it as a new exception of at most 90 days or not. If it isn't renewed, the exception is recorded as lapsed, the control stays on, and the site is an open high finding that blocks the next wave decision until the owner fixes it. |
| B | The control is removed at expiry, and the site leaves Copilot scope for the wave (the wave is blocked) until it's fixed. Strictly follows section 04, but it re-exposes the content to Copilot. |
| C | The control stays on, and the platform owner renews the exception once for up to 90 days without the AI council; a second renewal needs the AI council. Faster, but it changes the section 04 renewal rule. |
| Short | Provide a different short answer (<=5 words) |

## Q5: Overshared OneDrive

**Question:** How should an overshared OneDrive be handled, given that RCD and site access reviews don't apply to OneDrive? (US1 scenario 4)

Why it matters: OneDrive is where personal files are shared most widely, and
Copilot can reach anything a user has access to. Learn: RAC works per OneDrive
(the owner must be in an allowed group) or tenant-wide by security group.

**Recommended:** Option A: it gives OneDrive the same timeline and escalation
as a site, and uses the only control Learn documents for a single OneDrive;
blocking the whole tenant's OneDrive by group would hit everyone for one
user's links.

| Option | Description |
| --- | --- |
| A | The security and compliance reviewer asks the OneDrive owner to remove the broad links (for example *People in your organization* or *Anyone* links) within the same 10 business days as a site access review. If they don't, the reviewer escalates to the owner's manager, and the platform owner applies per-OneDrive RAC as an exception of at most 90 days. |
| B | As A, but the platform owner removes the broad links directly, with no exception, after the owner doesn't respond. Faster, but admins change a user's sharing without the user. |
| C | OneDrive is out of the wave's remediation scope; only the tenant sharing defaults (OneDrive limited to existing guests, no *Anyone* links) protect it. |
| Short | Provide a different short answer (<=5 words) |
