# Connector configuration decisions

Checked Microsoft Learn on 2026-12-14. Existing IDs refer to the [source register](../../docs/12-appendix/source-register.md). Recheck the specific connector's deployment page and availability at publication.

## ID reservations (T001)

Reserve DR-145 for the setup decision and D-06-19 and D-06-20 for the generic and product diagrams. Recheck availability against main before use. Register each page below with its first citation and add section 06 to existing entries when the guide cites them.

| Reserved ID | Learn page linked below | Page updated |
|---|---|---|
| S-593 | Manage connectors | 2026-11-13 |
| S-594 | Enhance Copilot discovery | 2026-09-22 |
| S-595 | Manage federated connector availability | 2026-10-16 |
| S-596 | Search and validate indexed connector content | 2026-11-06 |
| S-597 | Staged rollout for connectors | 2026-09-22 |
| S-598 | View connection details | 2026-09-25 |
| S-599 | Monitor connector errors | 2026-09-25 |

## Choose the first sources (FR-001–005, FR-013)

Use a separate section 06 subpage: the existing page compares patterns, not settings. Rank eligible sources by business value, lower sensitivity and freshness fit, after requiring an owner, source review, licensing and a controllable audience. Prefer Microsoft-built gallery entries for the first two or three. [S-329] distinguishes support models; [Manage connectors](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/manage-connector) does not offer the same create/edit actions for partners. Apply the checks to partners but follow their deployment instructions.

[S-163] and [S-330] distinguish synced search from live federated access. Before ranking sources, check section 03 and the [S-330 licensing matrix](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/prerequisites#licensing). Microsoft 365 supports synced search. Pay-as-you-go also permits synced use in agents, not Copilot grounding or federation. Don't infer eligibility from the ability to index. Keep API limits [S-332], custom federation [S-260] and network requirements [S-333] with section 08, not as universal gallery settings.

## Deploy by action, not one role for all actions (FR-002, FR-005, FR-011–013)

- **Synced**: [S-274] (updated 2026-11-30) and [S-330] specify AI Administrator, source admin prerequisites and appropriate source credentials. Separate setup privileges from ongoing least-privileged ingestion. Use Copilot > Connectors > Gallery, Custom setup > Users, Content and Sync before Create. Optimized defaults vary, so never assume they enforce source access. On success add a concise name and [discovery description](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/enhance-copilot-discovery); don't promise portal editing for on-premises descriptions.
- **Prebuilt federated**: use [Manage federated connector availability](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/manage-federated-connectors) for the specific availability action. It names Search Administrator or Global Administrator; recommend Search Administrator rather than elevating or assuming [S-330]'s generic AI Administrator suffices. Verify effective rights before rollout. Check publisher policy, individual enablement and the User access ceiling; use Your connections > Staged rollout > Add staging. Some connections can already be available. Test live as each signed-in user, not through the index [S-164]. Refer writes to existing action controls.
- **Cowork**: [S-126] (updated 2026-12-09) documents the containing plugin, not a separate crawl wizard. Use the documented Copilot administrator role, Agents > Tools, scope availability on Users and target Installed for to the group. Users enable and authenticate individually. Don't apply Installed for to federated staging or equate plugin installation with Cowork entitlement.

## Prove access or scope (FR-006, FR-008–010)

[S-331] (updated 2026-11-13) distinguishes source access lists from organization-wide visibility. An incorrect choice requires deletion and re-creation, not a change in audience. [S-275] and [Search and validate indexed connector content](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/indexed-content) document the Index browser, connector-specific item IDs and Check user access. Missing user mappings are not evidence of a correct denial.

For approved "Everyone", compare the signed scope to the actual source selection and indexed items. Check both known IDs after a successful full crawl, verify the included item as a positive control, and separately test what search returns. Learn does not promise an exhaustive exclusion report. A blank lookup, aggregate count, bad ID, indexing error or search miss alone cannot prove exclusion. Require reliable item-level evidence for this connection; if unavailable, block rollout. Do not insert confidential documents to test a boundary.

## Widen and operate (FR-007, FR-011–012)

- [Staged rollout](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/staged-rollout): turn on Rollout to limited audience before Create. The documented limit is 100 users and 15 Microsoft 365 groups. Edit the audience in Your Connections > Staged Rollout and save; End Staging > Remove opens to all applicable users. Never end staging to work around the limit.
- [S-274] and [S-275]: incremental crawls omit permission changes. Daily full crawls and the controlled weekly exception are North Star choices, not a Microsoft guarantee. Monitor full crawl completion separately from last sync. Manage connectors documents on-demand full crawls when not Syncing; check agent prerequisites for on-premises sources.
- [Connection details](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/view-details) and [errors](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/error-responses) distinguish indexed, partial, stale and failed items. Counts are cumulative, not a per-item authorization test. Manage connectors warns that Paused and Failed can leave data searchable and Delete failed can leave data indexed. Restrict exposure, verify, escalate and retry; don't assume immediate removal or promise a deletion deadline.
