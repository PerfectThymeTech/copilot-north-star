---
title: Initial Copilot connector configuration guide
section: 06-extensibility
status: foundation
audience: [platform owner, security and compliance reviewer, operations and support]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: Keeping setup values, their approval rules and recovery steps together lets an administrator configure a pilot without switching between pages.
---

# Initial Copilot connector configuration guide

## Summary

Start with two or three sources that solve a recurring problem for the pilot group. Use a synced connector for searchable content and a federated connector for live lookups. Limit the audience before deployment. **Audience and item access are separate decisions**: a small pilot can still expose a restricted item to the wrong person.

## Purpose and audience

The platform owner selects the connections, verifies the administrator's rights and records each decision. The security and compliance reviewer checks access independently. Operations and support verifies that permission changes reach the index. These are the North Star defaults in [DR-145](../12-appendix/decision-log.md#dr-145--prove-connector-access-before-widening-the-audience), not Microsoft defaults.

## Key considerations

**Check eligibility before ranking sources.** For each intended user, verify the [entitlement](../03-licensing-and-cost/entitlements-and-license-planning.md) for the target experience. Microsoft 365 alone supports Microsoft Search over synced content. Copilot pay-as-you-go also supports synced agent use, **not** Copilot grounding or federation. The Microsoft 365 Copilot add-on or Microsoft 365 E7 supports all four [S-330] (verified 2026-12-15). Stop if the audience is ineligible.

Reject sources without an application owner, a data owner, remediated permissions or a controllable audience. Check classification, region, residency and [tier approval](../04-governance-operating-model/approvals-and-exceptions.md). Rank the rest by business value, preferring lower sensitivity at equal value. For example, index an approved knowledge base if scheduled refresh is sufficient. Use a live lookup for current case status. Exclude an ownerless archive even if it ranks first by demand.

Open the [gallery](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/connectors-gallery) [S-329]. For each choice, follow the source link in the [Microsoft-built catalog](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/connectors-gallery-microsoft) to its deployment instructions [S-600]. For a partner connector, use the publisher's instructions after [vendor review](./extension-threat-model.md); the admin center doesn't offer the same creation controls [S-593]. The connector's page takes precedence for supported settings, not for approval or validation. If a required safeguard is unavailable, stop. For on-premises indexing, check the [connector agent design](../08-integration-workflows/reference-designs.md#reference-design-for-on-premises-systems) and [network readiness](../08-integration-workflows/network-runbook.md).

### Connector settings

In Foundation, assess only. From Controlled pilot, use the following values for every new connection, including in Production and Scale. Verify effective rights before each action; stop if missing. Paths start in the Microsoft 365 admin center. **Gallery** and **Your connections** are under **Copilot > Connectors**; **Users**, **Content** and **Sync** below are tabs in **Custom setup** [S-274]. A synced-only row is **not applicable** to federation: no synced mapping, indexed schema or crawls [S-163], [S-164].

| Step | Applies to | Path | Role | Microsoft default | North Star value | Status | Sources |
|---|---|---|---|---|---|---|---|
| Prerequisites | All | Copilot > Connectors; Agents > Tools for Cowork | Platform owner | Not stated by Microsoft | Verify synced Search, synced agent, Copilot grounding and federated eligibility as above. Confirm source admin access for prebuilt sync and the action-specific rights below, including Copilot administrator for Cowork plugin deployment. | Verified 2026-12-15 | [S-330], [S-126] |
| Selection | Synced and federated | Gallery | Platform owner | Not stated by Microsoft | Choose the first two or three eligible Microsoft-built connectors: sync for search, federate when the answer must be live. | Verified 2026-12-15 | [S-329], [S-163] |
| Create | Synced; stage prebuilt federation instead | Gallery > source; Your connections > Staged rollout for federation | AI Administrator for sync; Search Administrator for federation | Suggested name for sync; federated availability depends on policy | Name the source, enter its URL, authenticate as below and target only `<validation-group>`. Finish Custom setup **before** Create. | Verified 2026-12-15 | [S-274], [S-595], [S-597] |
| Access | Synced; live rights for federation | Users > Access Permissions; Your connections for federation | AI Administrator for sync; Search Administrator for federated availability | Connector-specific for sync; user's rights for live queries | Select **Only users with access to the content**. You can't change this after creation. For live queries require each user's own identity. | Verified 2026-12-15 | [S-274], [S-331], [S-164] |
| Identity mapping | Synced with source permissions | Users > Map Identities | AI Administrator | Email to Microsoft Entra ID `UserPrincipalName` or `Mail` | Keep the default match. Verify both an allowed and a denied user. | Verified 2026-12-15 | [S-274] |
| Content and aliases | Synced only | Content > Manage properties | AI Administrator | Connector-specific content property; aliases not stated by Microsoft | Index the approved body text as Content property. Give equivalent fields the same alias across sources. | Verified 2026-12-15 | [S-274] |
| Semantic labels | Synced only | Content > Manage properties | AI Administrator | Connector-specific | Map `title` to the display name and `url` to the original item using non-sensitive, retrievable properties. Add only verified, non-sensitive, retrievable metadata matches below. | Verified 2026-12-15 | [S-274] |
| Schema attributes | Synced only | Content > Manage properties | AI Administrator | Connector-specific | SEARCH approved text, QUERY approved lookup keys, RETRIEVE only non-sensitive display fields and REFINE approved filters. Never RETRIEVE sensitive fields, even by exception. | Verified 2026-12-15 | [S-274] |
| Full crawl | Synced only | Sync > Full crawl | AI Administrator | Connector-specific | Schedule daily off-peak. Incrementals skip permissions: allow up to one day to the next scheduled full crawl (seven by exception), plus processing, delays and retries. | Verified 2026-12-15 | [S-274] |
| Incremental crawl | Synced only, where supported | Sync > Incremental crawl | AI Administrator | Connector-specific | Keep the connector's default schedule for content changes. Never substitute it for a full crawl. | Verified 2026-12-15 | [S-274] |
| Discovery | Synced only | Gallery > source > Name; success screen > description | AI Administrator | Suggested name; description not stated by Microsoft | Use the familiar source name and the description template below. | Verified 2026-12-15 | [S-274], [S-594] |

### Setting rationale

These approvers sign off on the stated deviation, not on a change to licensing or product limits. Nobody approves their own work. The security and compliance reviewer must approve any access or mapping change that widens visibility. Policy exceptions also require the [section 04 exception process](../04-governance-operating-model/approvals-and-exceptions.md#exception-process), including AI council approval, compensating controls and expiry within 90 days.

| Step | Why | Trade-off | Deviate when | Approver |
|---|---|---|---|---|
| Prerequisites | Prevent unsupported pilots and excessive privilege | More checks before setup | A different administrator must perform the action with the same verified rights | Platform owner |
| Selection | Prove value with a supported, manageable set | Less initial coverage | A required source has only a reviewed partner connector | Platform owner after vendor review |
| Create | Contain configuration errors | Slower reach | The validation group needs a different representative cohort, never broad release | Security and compliance reviewer |
| Access | Preserve source restrictions | Unmapped content may be unavailable | Only the employee-wide exception below qualifies | Security and compliance reviewer after written data owner confirmation |
| Identity mapping | Reuse existing identities | Email mismatches can hide results | Verified mismatches require a tested custom formula | Security and compliance reviewer |
| Content and aliases | Keep snippets relevant and queries consistent | Requires field review | A different approved text field better represents the item | Platform owner |
| Semantic labels | Make citations recognizable and usable | Metadata needs maintenance | The source uses another verified field for the same meaning; keep title and URL | Platform owner |
| Schema attributes | Limit field disclosure | Fewer filters and displayed details | A pilot query needs an additional reviewed, non-sensitive property | Security and compliance reviewer |
| Full crawl | Refresh revoked rights regularly | Higher source load | Only a large or rate-limited source unable to sustain daily crawls may use weekly | Security and compliance reviewer |
| Incremental crawl | Use the connector's supported refresh pattern | Content may lag | Measured freshness needs justify a timing change within supported limits | Platform owner |
| Discovery | Match users' terms to the right content | Descriptions need upkeep | Local terminology makes the standard wording ambiguous | Platform owner |

## Recommendations

**Before synced or live setup**, check the permissions the connector requests against [Consent and evidence](../05-security-compliance-responsible-ai/identity-baseline.md#consent-and-evidence). Follow that workflow and checklist for any required admin consent before deployment.

### Configure a synced connection

1. **Authenticate.** Use the deployment page's least-privileged supported authentication method. Where a service account is needed, name an application owner who keeps the credential in a vault and rotates it. Grant only required source permissions; don't reuse the setup administrator for ingestion [S-274], [S-330].
2. **Set access before Create.** In **Custom setup > Users > Access Permissions**, select **Only users with access to the content** to enforce source permissions [S-274]. **You cannot edit this choice after creation** [S-331]. If identities don't match, test a custom mapping formula with both users. A missing match is not proof of denial.
3. **Check scope.** Never use "Everyone" as a workaround for a failed permission test. Only when permissions cannot be mapped and no High-sensitivity content is included may the data owner confirm **in writing** that every employee already has access to every included item. The security and compliance reviewer must then approve that exact scope before creation. Retain both decisions. A change of scope invalidates the evidence. Select **Everyone in the organization** [S-274] only for this approved exception. If source permissions cannot be mapped and the exception doesn't apply, use an approved live lookup or omit the source.
4. **Check fields.** All properties mapped to semantic labels must be retrievable [S-274] and non-sensitive. Map Created By, Last modified by, Authors, Created date time, Last modified date time, File name and File extension only to matching fields that meet both conditions; otherwise omit the optional label mapping and don't retrieve the sensitive field. Use non-sensitive matching substitutes where available. `title` and `url` are required: stop if suitable non-sensitive, retrievable fields are unavailable. SEARCH indexes strings, QUERY enables property-specific queries, RETRIEVE exposes values in results and REFINE enables filters [S-274]. If a sensitive field is already retrievable, stop and follow the connector-specific guidance: Microsoft says the retrievable attribute can't be removed [S-274]. Exclude sensitive text from the body used for snippets too.
5. **Set Sync.** Recurrence runs from daily to monthly; the within-day repeat interval is 15 minutes to 12 hours [S-274]. Revoked access may persist until the full crawl succeeds. The platform owner may adjust timing within the cadence. After a permission fix, verify a successful full crawl and repeat the access or scope test.
6. **Limit and create.** Turn on **Rollout to limited audience**, add only `<validation-group>`, verify the audience and select **Create** [S-597]. On success, describe the connection: "`<source>` (also called `<alias>`) contains `<content type and scope>`. Use it when `<task>` to find `<keywords or distinguishing details>`." For on-premises description changes, follow Microsoft's [discovery guidance](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/enhance-copilot-discovery), not the portal editing path [S-594].

**Wrong access choice:** Restrict exposure immediately. In **Copilot > Connectors > Your connections**, inspect **Permissions**, delete the connection and verify deletion. Pausing or a failed deletion can leave indexed content searchable [S-593]. Re-create via **Custom setup** with the approved access choice and only the validation group [S-331]. If either "Everyone" approval is missing or no longer covers the exact scope, select **Only users with access to the content** [S-274] if source permissions can be mapped; otherwise stop without re-creating the synced connection. Record the replacement's access choice, link it to the retired record, wait for its first successful full crawl and rerun all pre-rollout checks. Do not reuse earlier results.

### Stage live lookups and Cowork plugins

- **Prebuilt federated connector:** The Search Administrator checks **Agents > Settings > Agent and plugin access** for publisher policy and **User access** for the maximum audience. An allowed publisher's connectors may already be available to all eligible users. Under **Your connections**, check individual enablement and select **Staged rollout > Add staging** for `<validation-group>` only. Individual settings can override publisher policy but cannot widen User access [S-595], [S-164]. Verify the effective audience. Test the same item live with both users and repeat after permission fixes.
- **Cowork plugin:** The Copilot administrator opens **Agents > Tools**, selects the containing plugin and limits availability on **Users** to `<validation-group>`. Target that same group under **Installed for**. Each user must enable the plugin and complete required connector sign-in [S-126]. Installation neither grants Cowork entitlement nor approves actions. Follow [section 06 publishing controls](./publishing-and-catalog.md#publishing-controls-and-licenses).

### Pre-rollout checks

**Synced access permissions cannot be changed after creation** [S-331]. Check Access first. If the mode is wrong or either required "Everyone" approval is missing or doesn't cover the configured scope, [restrict exposure immediately and delete the connection](#configure-a-synced-connection). If either approval is missing or out of scope, re-create with source permissions only if they can be mapped; otherwise stop after deletion. For any other mode mismatch, re-create in Custom setup with the approved access choice. For either replacement, wait for a successful full crawl and start all six checks again.

For each connection and wave, keep all six rows in the [Controlled pilot evidence pack](../10-roadmap-maturity/evidence-packs.md#evidence-packs-controlled-pilot-gate). Record the owner, method, expected and actual results, date, evidence reference and outcome: **pass**, **fail** or **not applicable** with reason. Missing or inconclusive evidence blocks rollout.

| Check | Owner | Method | Pass condition | Evidence |
|---|---|---|---|---|
| Access | Security and compliance reviewer | In **Your connections > Permissions**, expect **Only people with access to this data source** for source permissions, or **Visible to everyone** for the approved exception [S-331]. Compare the setting and staged audience with the decision. For federation check live source rights and effective availability [S-164], [S-595]. | Audience and access match. For "Everyone", both approvals cover the exact scope. | Decision, approvals and observed settings |
| Crawl | Operations and support | Match the full crawl run to **Your connections** state, last sync and item and mapping errors [S-593], [S-598]. | Full crawl succeeded after the latest fix. No unresolved errors affect the test. An incremental sync alone fails. | Run type, completion time and error review |
| Identity mapping | Platform owner | For both test users, compare source identities with mapped Entra accounts. Inspect the item's permissions and **Check user access** in Index browser [S-596]. | Both resolve correctly. A missing user is not a denial. | Mapping and effective access for each user |
| Query | Security and compliance reviewer | Run the applicable test below in the intended experience. | Only the permitted user receives the item, or the approved "Everyone" scope test passes. | Both query results and, for "Everyone", both index checks and scope comparison |
| Semantic labels | Platform owner | Compare the indexed `title` and `url` mappings [S-274], [S-596] with a permitted user's result. Open its link. | The correct title and URL appear and the link opens the original item. | Source item reference, rendered result and link test |
| Oversharing | Security and compliance reviewer | Include the source in the [section 05 wave process](../05-security-compliance-responsible-ai/oversharing-remediation.md#oversharing-wave-process) for every wave the connector reaches. | The recorded closure decision covers this source and wave. | Source permission review, findings, fixes, exceptions and closure record |

For generated answers, trace each claim about the test item to a source the user can open. Fail the Query check if the answer misrepresents the source or includes unattributed content.

**Source permissions (synced or live).** Choose a restricted test item. Confirm at the source that one user can read it and the other cannot. Both must be in the same validation group with the connector available. Have each run the same query under their own identity. For federation query the source live; mark Identity mapping, Crawl and Semantic labels not applicable because there is no index [S-164]. Fail if the permitted user gets no match or the denied user sees any item text, snippet, link or citation.

**Approved "Everyone" only.** Mark Identity mapping and per-user trimming not applicable, not passed. For Query, compare the configured source selection and actual indexed scope with the data owner's written confirmation and the reviewer's approval. After the full crawl, use connector-specific item IDs in **Index browser** [S-596] and separately query as a validation user. Attach both results for each ID to the Query row:

- An included employee-public item must be indexed **and** returned.
- A known harmless item outside the boundary must be **neither indexed nor returned**. Require item-level evidence of exclusion for this connection. A blank lookup, an indexing error, cumulative counts [S-598] or a search miss alone prove nothing. Even **Deny all** means the item is indexed [S-596]. If exclusion cannot be verified, stop.

**Wave closure.** Attach source-native permission and owner-review evidence for external content to the [section 04 wave decision](../04-governance-operating-model/data-governance-oversight.md#oversharing-remediation-decisions-per-wave). SharePoint reports alone don't establish external permissions. Apply the [same closure criterion](../05-security-compliance-responsible-ai/oversharing-remediation.md#wave-closure-criterion): high-risk findings fixed or temporarily controlled by recorded exceptions of at most 90 days, medium and low findings assigned with due dates, and owner reviews complete. This is the evidence for [section 10's Controlled pilot governance criterion](../10-roadmap-maturity/stage-criteria.md#stage-criteria-controlled-pilot), not a substitute for the other checks.

### Roll out by audience

Follow [section 10 capability limits](../10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-capability-unlock) and [section 11 scoping controls](../11-continuous-evaluation/pilots-and-release-timing.md#pilots-and-release-timing-scoping-controls). No deployment in Foundation. For each connection and step, record the actual audience, stage, owner, entry evidence and exit decision. **Changing the audience never changes item permissions or authorizes "Everyone".**

| Step and earliest stage | Audience | Owner | Entry | Exit |
|---|---|---|---|---|
| Validation group · Controlled pilot | `<validation-group>` only | Platform owner | Verify eligibility, source review, tier and access approvals, and a working audience control. | The security and compliance reviewer confirms all applicable [pre-rollout checks](#pre-rollout-checks), including closure for the proposed pilot wave. |
| Pilot wave · Controlled pilot | Named `<pilot-group>` | Platform owner | Record reviewer clearance, pilot dates, targets and rollback plan. Verify effective access after adding the group. | Require a [passing pilot result](../11-continuous-evaluation/pilots-and-release-timing.md#pilots-and-release-timing-pilot-result) and recorded adoption decision. A mixed result holds the audience; a failure triggers rollback. |
| Broad rollout · Production | One approved business unit and geography at a time | Platform owner | Review pilot results and conditions. Before each wave, repeat the checks for its scope, obtain reviewer confirmation of closure and verify Production readiness. | Confirm the intended audience, retest access and review measures and incidents before closing the wave or adding another. |

**Set targets before the pilot.** In the [pilot plan](../11-continuous-evaluation/pilots-and-release-timing.md#pilots-and-release-timing-pilot-plan), baseline group participation, useful answers and task time, permission failures and crawl cost against budget. Compare each wave with its baseline and [section 09 targets](../09-measurement-kpis/targets-and-thresholds.md). No unauthorized result is acceptable. Require targets met, no Critical or High incident caused by the connector, no failed blocking criterion and no unresolved support blocker. Keep preview use within the Frontier subset until general availability.

**Change only the approved scope.**

- For synced Search and Copilot, use **Your connections > Staged Rollout > Edit**, change membership and **Save**. Staging supports up to 100 users and 15 Microsoft 365 groups [S-597]. If the audience won't fit, hold the wave. **End Staging > Remove** opens results to all users with access. Use it only when that entire audience has cleared broad rollout, never to bypass the limit.
- For federation, adjust individual staging within **User access** [S-595]. For Cowork, keep plugin availability and installation aligned with the approved group [S-126]. Use the [corresponding controls](#stage-live-lookups-and-cowork-plugins).

After each scoped change, verify availability with users inside and outside the group. If the intended experience lacks an enforceable audience control, stop.

**Rollback.** On failure, stop expansion and return to the validation group only if safe. For unauthorized exposure, invoke [incident response](../05-security-compliance-responsible-ai/incident-response.md) immediately. Restrict access at the source and verify containment in the target experience. Neither a source edit nor pausing a synced connection proves indexed results are gone [S-593], [S-596]. Record the decision, fix the cause and repeat validation before release. After permission changes, require a successful full crawl for synced content and retest live lookups directly.

### Operate and retire a connector

**Daily review.** Operations and support opens **Copilot > Connectors > Your connections**. For each synced connection, record **Connection state**, **Last sync time** and the last successful **full** crawl separately. **Ready** means no crawl is running; the last success could be incremental [S-593]. Flag missed full crawls against the daily schedule. Use weekly only for a large or rate-limited source that cannot sustain daily crawls and has the reviewer's [recorded approval](#setting-rationale).

Compare discovered and indexed counts with the previous review. Investigate partial, out-of-sync and failed items and user or group mapping errors. Counts are cumulative [S-598]. Check **Errors** and use the [connector error report](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/error-responses) when the portal omits details [S-599].

**Recover from failure.**

1. Operations and support logs the affected connection, time, error and impact. Stop expansion. If access or scope is uncertain, [roll back](#roll-out-by-audience) to `<validation-group>` only if safe. Escalate suspected exposure immediately to the security and compliance reviewer through [incident response](../05-security-compliance-responsible-ai/incident-response.md). **Paused** and **Failed** can leave results searchable [S-593].
2. The application owner fixes source access or availability. The platform owner coordinates configuration fixes and has the authorized administrator retry the failed operation. If the retry fails, the platform owner escalates to the connector's support provider with the error evidence. Keep restrictions in place until validation succeeds.
3. **Synced:** After a permission fix, the AI Administrator starts an on-demand **full crawl** in the connection pane. This control is disabled while **Syncing**; on-premises it requires Microsoft Graph connector agent 2.1.0.0 or later [S-593]. If unavailable, keep containment until a supported full crawl succeeds. Record completion after the fix. Repeat the [two-user query or approved scope test](#pre-rollout-checks), explicitly checking the revoked user's denial where applicable. An incremental sync or a failed full crawl never closes the issue [S-596].
4. **Federated:** For a failed live lookup, check effective availability, user sign-in and source permissions [S-595], [S-164]. After repair, repeat the same live query as both users. There is no crawl to wait for.

**Retire.** Follow [catalog retirement](./publishing-and-catalog.md#catalog-retirement) for notice and immediate security removals. In **Your connections**, the AI Administrator deletes the synced connection. On **Delete failed**, retry and escalate if unresolved: indexing may continue [S-593]. For prebuilt federation, the Search Administrator disables the individual connector instead [S-595].

Operations and support verifies deletion or disablement and confirms that former users no longer receive results from that connection. A search miss alone is insufficient. The application owner revokes dedicated access without disrupting shared resources. Only then does the platform owner mark the [integration governance record](../08-integration-workflows/integration-operations.md#integration-operations-one-inventory) retired and record the date and evidence.

If the linked registry entry, where one exists, does not reflect the removal or block, the platform owner directs the authorized administrator to retire or block it using the [section 04 lifecycle controls](../04-governance-operating-model/agent-and-extension-lifecycle.md#lifecycle-stages-and-enforcing-controls). Operations and support verifies that the registry reflects the removal or block before closing retirement.

## Diagrams

### D-06-19 – Verify source permissions before releasing indexed content

**Tier**: generic

```mermaid
flowchart LR
    A["Source system and service account"] -->|Check scope and oversharing| B["Content connector"]
    B -->|Verify identity mapping| C["Index with per-item access lists"]
    C -->|Confirm full crawl and test both users| D["Answer limited to the reader"]
```

**Legend**: Arrows show synced content flow; labels are required checks. Live lookups bypass the index.

**Caption**: Widen the audience only after proving the source restrictions survive indexing.

**Description**: Review the source boundary, resolve both identities, then confirm only the authorized reader receives the test item. For approved employee-wide access, verify included and excluded scope instead.

**Sources**: [S-163], [S-164], [S-274], [S-331].

### D-06-20 – Synced connector setup and permission trimming

**Tier**: product-specific

![A service account reads the approved source. The admin center connector maps identities to item access lists in Microsoft Graph. Only the permitted test user receives the Copilot result.](./diagrams/connector-configuration-guide.drawio.svg)

**Legend**: Numbered boxes show the synced path. Arrow labels mark checks, not automatic enforcement. Federated lookups query the source live without this index.

**Caption**: Keep the connection in validation until the full crawl and both query outcomes are verified.

**Description**: The ingestion account's ability to read content must not become every user's access. The "Everyone" exception replaces the two-user test with proof of indexed scope and results.

**Steps**:

1. Review the line-of-business source for oversharing and restrict the service account.
2. Configure Copilot connectors in the Microsoft 365 admin center and verify identity mapping.
3. Confirm a successful full crawl and check item access control lists (ACLs) in the Microsoft Graph index.
4. Query the same item in Microsoft 365 Copilot as two validation users. Only the user with source access should see it.

**Sources**: [S-002], [S-163], [S-164], [S-274], [S-331], [S-558], [S-559].

## Security, governance, and measurement implications

Before deployment, the security and compliance reviewer checks regulatory and residency requirements for the source, any indexed copy and the results. Verify where [Microsoft Purview sensitivity labels and data loss prevention (DLP)](../05-security-compliance-responsible-ai/data-protection.md) apply. Record audit evidence for each required control, including source-side controls where coverage differs. Stop if a required control is missing.

Record the approved content boundary, classification, mapping, retrievable fields, crawl schedule and audience with the connection in the [integration inventory](../08-integration-workflows/integration-operations.md#integration-operations-one-inventory). Link approvals and evidence, never credentials. Track failed access tests and time since the last successful full crawl. Missing evidence blocks expansion.

## Known limitations and status

Commercial cloud. Verify availability in the target tenant and region. "Verified" dates describe the documented mechanism, not a guarantee for every gallery entry. Dates below apply to all citations outside the tables. Recheck [each setting quarterly](../12-appendix/revalidation-checklist.md#connector-configuration-items).

## Deferred detail

- Deferred: vendor-specific configuration steps (deepen in the organization's connector annex).

## Related sections

- [Extensibility](./index.md) and [Connectors and actions](./connectors-and-actions.md)
- [Oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md) and [stage criteria](../10-roadmap-maturity/stage-criteria.md)
- [Reference designs](../08-integration-workflows/reference-designs.md) and [pilots and release timing](../11-continuous-evaluation/pilots-and-release-timing.md)

## References

- Verified 2026-12-15: [S-126] Cowork plugin management, [S-163] connector overview, [S-164] federated connectors, [S-274] deployment, [S-329] gallery, [S-330] licensing prerequisites, [S-331] access permissions.
- Verified 2026-12-15: [S-593] connection management, [S-594] discovery, [S-595] federated availability, [S-596] Index browser, [S-597] staged rollout, [S-598] connection details, [S-599] connector errors, [S-600] Microsoft-built connector catalog.
- Diagram assets: [S-002] (limited, archived page checked 2026-11-13), [S-558] (verified 2026-11-28), [S-559] (verified 2026-12-01). See the [source register](../12-appendix/source-register.md) for URLs and the [icon register](../12-appendix/icon-register.md) for assignments.
