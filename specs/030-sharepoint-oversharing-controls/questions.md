---
feature: 030-sharepoint-oversharing-controls
gate: clarify
round: 1
status: answered
---

# Open questions: clarify round 1

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot Q1: A, Q2: A, Q3: B, Q4: yes, Q5: A`.
- **In a live agent session**, answer in chat when the agent asks.

`yes` or `recommended` accepts the recommended option. You can also answer in
your own words in five words or fewer where a question offers *Short*. Write
`defer Qn: <reason>` to defer a low-impact clarify question; none of the
questions below can be deferred, because each one changes scope, security, or
the structure of the diagrams.

Specify re-checked the issue's facts on Microsoft Learn on 2026-12-13 (the
facts table in `spec.md`). Learn gives no deadline for a site access review,
doesn't state the default link type, and calls Restricted Content Discovery
(RCD) "a temporary governance control", so these values are North Star
decisions. A fresh scan after your answers decides whether a second round is
needed; the report thresholds (FR-008), the lifecycle policy actions (FR-007),
and the other SharePoint Advanced Management (SAM) controls (FR-011) are the
likely candidates.

## Q1: Diagrams

**Question:** Should the two diagrams be a per-site decision tree (generic) and a left-to-right flow from report to site owner review to fix or temporary control (product-specific), as the issue describes? (FR-012, FR-013)

Why it matters: the diagrams are what a reviewer reads first before a wave,
and their parts and labels decide how the runbook steps are written.

**Recommended:** Option A: it's the issue's reading, and it shows at a glance
that every overshared site ends in a fix or a time-boxed control, never "left
open"; the product-specific flow then shows where each step happens and who
acts.

| Option | Description |
| --- | --- |
| A | **Generic**: a top-to-bottom decision tree per SharePoint site. *In wave scope* → *Overshared above a threshold?* (no: record and close) → *Can the owner fix it before the wave decision?* (yes: the owner fixes it through the site access review, and the report is rerun to verify) → if not, *Must the site stay limited to a group?* (yes: Restricted Access Control (RAC); no: RCD as an exception with an owner and an expiry of at most 90 days) → *Remove the control at fix or expiry*. Each branch is labeled with its admin center control or cmdlet. OneDrive is covered in a note under the diagram, because RCD doesn't apply to it. **Product-specific**: a left-to-right flow across boxes for the SharePoint admin center (data access governance report, site access review, RCD or RAC), the site owner, and the exception register, with numbered steps that match the runbook. |
| B | As A, but the product-specific diagram adds a Foundation lane above the per-site flow: the tenant sharing defaults and the lifecycle policies in simulation, set once by the platform owner. More complete, but busier. |
| C | As A, but the generic diagram is a swimlane by role (security and compliance reviewer, site owner, platform owner) instead of a decision tree. Shows who acts, but not the decision at each step. |
| Short | Provide a different short answer (<=5 words) |

## Q2: Page home

**Question:** Should the control baseline be a new section 05 page linked from the oversharing remediation page, rather than new subsections on that page? (FR-001)

Why it matters: it decides which page owns the control register, the sharing
defaults, and the runbook, and where sections 04 and 10 and engineering
project EP-01 link.

**Recommended:** Option A: the oversharing remediation page stays the process
page (what happens in a wave) and the new page holds the SharePoint
configuration (how to do it), like the Copilot settings baseline page; adding a
register of about 13 controls, a sharing defaults table, a runbook, and two
diagrams would more than double the process page.

| Option | Description |
| --- | --- |
| A | New page `docs/05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md` ("SharePoint oversharing controls") with the control register, tenant sharing defaults, lifecycle policy plan, runbook, and both diagrams. Oversharing remediation links to it from the wave process and replaces its *Deferred detail* runbook entry with the link. |
| B | New subsections on the oversharing remediation page itself, with a `length-justification` in its front matter. |
| C | Two new pages: a control baseline page (register, sharing defaults, lifecycle plan) and a separate site remediation runbook page (decision path and both diagrams), both linked from oversharing remediation. |
| Short | Provide a different short answer (<=5 words) |

## Q3: Tenant sharing defaults

**Question:** Which set of tenant sharing defaults should the North Star recommend from Foundation onward? (FR-006)

Why it matters: these defaults decide how much new oversharing appears
between waves, and customers copy them as-is; Microsoft's own defaults are
*Anyone* sharing and Edit links.

**Recommended:** Option A: *Specific people* is the most restrictive default
link Learn offers, and Microsoft's Copilot deployment blueprint recommends
restricting company-wide sharing and *Anyone* links; guest sharing stays on for
SharePoint sites so external collaboration keeps working, while OneDrive, where
personal files are shared ad hoc, is limited to existing guests.

| Option | Description |
| --- | --- |
| A | Default link *Specific people* with *View*; external sharing: SharePoint *New and existing guests*, OneDrive *Existing guests*; *Anyone* links off (so there is no *Anyone* expiration to set); guest access expires after 90 days, and site owners can extend it. |
| B | Default link *Only people in your organization* with *View*; external sharing *New and existing guests* for SharePoint and OneDrive; *Anyone* links off; guest access expires after 180 days. |
| C | Default link *Specific people* with *View*; *Anyone* links allowed for SharePoint only, View-only, expiring after 30 days; OneDrive *Existing guests*; guest access expires after 90 days. |
| D | Lockdown: default link *Specific people* with *View*; SharePoint *Existing guests*, OneDrive *Only people in your organization*; guest access expires after 60 days. |
| Short | Provide a different short answer (<=5 words) |

## Q4: Restricted Access Control by design

**Question:** When a site must stay limited to one group for business reasons (for example HR or legal), should Restricted Access Control be a permanent control with an owner and a yearly review, rather than a 90-day exception? (FR-009)

Why it matters: it decides whether correctly restricted sites need a new
exception every 90 days, and how the RAC branch of the decision tree is
labeled.

**Recommended:** Option A: RAC narrows who can open the site rather than hiding
a problem, so on such a site it's the target state, not a deviation; 90-day
exceptions would fill the exception register with renewals for sites that are
already right, while a yearly review keeps the group list current. RAC used
only until a permission fix is done stays an exception of at most 90 days.

| Option | Description |
| --- | --- |
| A | By-design RAC is a permanent control: the security and compliance reviewer approves it, the site owner owns it, it's recorded in the organization-specific annex, and its groups are reviewed every 12 months. Stopgap RAC stays an exception of at most 90 days. |
| B | Every use of RAC is an exception with an expiry of at most 90 days; by-design sites renew it as a new exception decision. |
| C | By-design RAC is ordinary site configuration with no record or review; only stopgap RAC is an exception. |
| Short | Provide a different short answer (<=5 words) |

## Q5: Site access review deadline

**Question:** How long should a site owner have to complete a site access review, and what happens when they don't respond in time? (FR-010)

Why it matters: Learn sets no deadline (a review stays pending until the owner
completes it), so without a North Star rule one silent owner blocks a wave
indefinitely.

**Recommended:** Option A: 10 business days matches the platform owner's
approval time in section 04, and starting 20 business days before the wave
decision leaves room for escalation and for RCD, which can take more than a
week on sites with over 500,000 items.

| Option | Description |
| --- | --- |
| A | The owner has 10 business days, and reviews start at least 20 business days before the wave decision. With no response, the security and compliance reviewer escalates to the business-unit governance lead, who has 5 business days to name a new owner or have the site fixed; after that, the platform owner applies RCD (or RAC) as an exception owned by the governance lead, with an expiry of at most 90 days. |
| B | As A, but the owner has 5 business days and reviews start at least 15 business days before the wave decision. Faster waves, less time for owners. |
| C | The owner has 10 business days; with no response, the wave stays blocked (as in today's worked example) until the governance lead completes the review. No temporary control is applied automatically. |
| Short | Provide a different short answer (<=5 words) |
