# Data model: Agent 365 settings and review records

These are documentation records, not a database. [The contract](./contracts/baseline.md)
defines the tables. The register describes policy; a tenant's review evidence
stays in its governed records, never in this repository.

## Register

`Row.key` uniquely joins one values row, one rationale row and one revalidation
item and remains stable across label changes. `Row.value` resolves to one
recommendation per stage and tier or the linked home, separate from Microsoft's
default. `Row.evidence` includes the source IDs, dated status, license and role.
For each unverified license or status, retain the date, sources checked,
tenant check and safe fallback. Revalidate each affected field under the
same key.

| Kind | Key range and meaning | Constraints |
| --- | --- | --- |
| `Setting.scope` | S01–S03 Microsoft, organization, external; S04 User access; S05 Sharing; S06 Security templates; S07 Feedback; S08 Tags; S09–S13 install, reassign, block, apply template, reject stale requests | Require a preventive test for the external exception. At Foundation only platform test group members qualify, including designated makers. Sharing links to section 10 at Foundation and section 06 thereafter. List prerequisites, affected scope and manual alternative for licensed rules. |
| `Policy.prerequisites` | P01–P12 in [S-088 default table order](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/policy-template#default-templates); P13 Conditional Access, P14 access packages, P15 custom security attributes | One prerequisite record per key: portal, prerequisite role, setup, license, lowest required tier or none, compensating control. High publication requires verified licenses, Entra authentication and runtime enforcement. Neither template membership nor manual review proves enforcement. |
| `Request.state` | Q01 Pending review, Q02 Pending update, Q03 Pending activate, Q04 Allow user to install | Record review evidence, tier decision and applicable action. Q04 is for Microsoft-built agents only. |
| `Action.approval` | A01–A10 publish, deploy/install, block, unblock, delete, restore, approve, reject, assign owner, pin | One row per action. State applicable type, preconditions, scope, operational approver, execution role and effect. A deployment doesn't itself approve a broader audience. |
| `Role.assignment` | R01–R09 in [S-089 order](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-roles-perms); specialist roles keyed separately from R10 | Distinguish insights, registry, read-only settings and management from the recommended holder and assignment mode. Link policy details to #28. |

The decision approver, `Row.deviationApprover` and administrator are separate
fields. A tier decision references section 04. A deviation references the
exception record (owner, rationale, compensating controls and expiry).
Never treat a tag, permission or license as approval.

## Registry review

`Review.record` for one monthly review has a date, platform owner, export scope, observed format,
column list and protected evidence reference. One review line per publisher
record links to the corresponding section 06 catalog record where applicable.

| Origin | Fields and constraints |
| --- | --- |
| Registry export or details | Registry entry reference and publisher type, name, publisher, platform, channel, status, version, creation and modification dates, owner, deployed audience, tags and available usage evidence. Missing usage evidence isn't zero usage. |
| Catalog and decision record | Exact business unit, approved owner, risk tier, approved audience, lifecycle state, support contact, recertification due date, decision and exception references. Compare organization-published entries both ways. Distinguish user-shared entries from missing publications. |
| Review result | Match, discrepancy or not applicable with reason; record finding, corrective owner, due date, action and closure evidence. Route unresolved differences to section 04 monitoring. Never merge ambiguous rows by name. |

`Setting.tags`: three risk + six lifecycle + at most 41 ownership tags, reduced
by any other retained tags. Group units under a parent when needed. Remap
before deleting an obsolete tag and track the exact unit independently.

## State and time

Request → tier decision → publication to approved audience → operation.
Rejection stops publication. Updates and reactivation return to tier review.
Unblock, restore or scope change requires a fresh tier decision. An incident
can interrupt operation immediately; record the block afterward. Ownership
loss is an exception, not a required step in every retirement.

`Review.timeline` records loss date, temporary owner, permanent reassignment date, block date
and deletion date as separate events. The follow-up is loss + 30 days;
temporary ownership doesn't restart it. A new permanent owner resolves the
case. Otherwise block on the due date, including active agents. For unresolved
cases deletion is due at actual block + 30 days. Check action availability;
escalate unavailable actions rather than recording success. Microsoft's
recovery window for a supported soft deletion starts at deletion, not block.
