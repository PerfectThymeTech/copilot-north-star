# Guide records and rules

These are documentation fields, not a new inventory. Keep real evidence in the organization's governance and integration records, not in Git.

## Setting (FR-002–007, FR-016)

`Setting.step`, `Setting.pattern`, `Setting.path`, `Setting.default`, `Setting.role`, `Setting.value`, `Setting.reason`, `Setting.tradeOff`, `Setting.deviation`, `Setting.approver`, `Setting.status`, `Setting.date`, `Setting.sources`

Key: step name. Each step has an applicable pattern, path, Microsoft default (or "not stated by Microsoft"), least-privileged role, one North Star value per applicable stage, reason, trade-off, deviation condition, approver, status, verification date and source IDs. A value persists until a named stage changes it. No deployment in Foundation. A non-applicable pattern is not an alternative recommendation.

## Connection decision (FR-006–008, FR-010–013, FR-017)

`Decision.connection`, `Decision.source`, `Decision.owners`, `Decision.pattern`, `Decision.tier`, `Decision.region`, `Decision.classification`, `Decision.scope`, `Decision.access`, `Decision.mapping`, `Decision.properties`, `Decision.cadence`, `Decision.audience`, `Decision.wave`, `Decision.exception`, `Decision.retirement`

One record per connection, linked to its source, application owner, data owner, pattern, tier approval, region, classification, approved content boundary, access model, mapping, retrievable properties, crawl schedule, audience, wave and retirement date. Reference approvals and evidence, never credentials. Each exception needs an owner, reason, compensating controls, approver and expiry per section 04 (at most 90 days). Access approval is additional to tier approval.

- Default: enforce source permissions. For "Everyone", record written confirmation of all-employee readability before security and compliance approval. A change to that boundary invalidates the evidence. A full crawl cannot turn "Everyone" into source-based permissions.
- `Decision.properties` contains only non-sensitive retrievable fields. An access exception cannot override this restriction.
- Daily full crawl for synced connections; weekly only for large or rate-limited sources that cannot sustain daily crawls, with security and compliance approval. The platform owner may adjust timing within a cadence, not authorize the weekly exception.
- Wrong access choice: restrict exposure, delete and verify deletion, re-create under Custom setup with explicit permissions and validation-only audience. Link the replacement to the retired record; never carry results across.

## Validation (FR-009–010, SC-004)

`Validation.connection`, `Validation.wave`, `Validation.check`, `Validation.owner`, `Validation.method`, `Validation.expected`, `Validation.outcome`, `Validation.date`, `Validation.evidence`

Key: connection, wave, check. Record owner, method, expected result, actual result, date and evidence reference. Outcomes: pass, fail, not applicable with reason. Missing evidence blocks advancement. Retain all six rows even when some do not apply.

| Check | Synced with source permissions | Approved "Everyone" | Federated |
|---|---|---|---|
| Identity mapping | Both test identities resolve correctly | Not applicable | No synced mapping |
| Query | Same item, permitted user only | Per-user trimming not applicable; require scope evidence below | Same test, live user identities |
| Semantic labels | Title and correct working source link | Same | No index labels |
| Crawl | Full crawl succeeds, no unresolved errors affecting the test | Same | No crawl |
| Access | Actual permissions match decision | Both approvals and matching boundary | Live source rights and audience match |
| Oversharing | Source covered by wave closure | Same | Same |

Both users must be in the same audience. Check returned text, snippets, links and citations. A missing positive result is not a successful denial. For "Everyone", attach the scope comparison and separate index and query evidence for both test IDs to the query row. An included employee-public item must be returned; a known harmless excluded item must be neither indexed nor returned. An inconclusive lookup blocks rollout.

## Rollout (FR-011–012)

`Rollout.connection`, `Rollout.step`, `Rollout.audience`, `Rollout.stage`, `Rollout.owner`, `Rollout.entry`, `Rollout.exit`

Key: connection and step. Record audience, maturity stage, owner, entry evidence and exit decision. The platform owner starts validation only after prerequisites and approvals. The security and compliance reviewer confirms all applicable checks and wave closure before the Controlled pilot wave. The platform owner reviews pilot results and repeat checks for each new audience before broad rollout from Production. Failed checks stop expansion and trigger containment, remediation and revalidation. Operations verifies retirement and closes the registry and governance entries.
