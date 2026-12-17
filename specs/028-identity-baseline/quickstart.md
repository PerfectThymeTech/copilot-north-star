# Validate the identity baseline

From the repository root on the feature branch, use Python 3, PowerShell 7 and a Markdown viewer with Mermaid support. No tenant access is needed for documentation review. After implementation, run:

```sh
python3 .specify/extensions/agentic/scripts/python/gates.py check --feature-dir specs/028-identity-baseline
pwsh -File tools/validate-docs.ps1
git diff --check
```

Expect a consistent ledger, zero documentation failures, no new warnings or whitespace errors. The ledger consistency check does not grant approval. Before accepting [I1–I4](contracts/baseline.md#mechanical-checks-in-toolsvalidate-docsps1), demonstrate a failure for each negative case in a disposable working copy, then a pass on restored content.

| Check and reviewer | Walkthrough and expected result |
| --- | --- |
| V1 · platform owner · US1, SC-001 | Reconstruct all nine required rows from the page alone. Check assignments, exclusions, resources, conditions, grants, session, all stage states, licensing, date and citation. Check the host app by its published ID, fallback for an unavailable target and required sign-in evidence. Confirm no extra device-policy session rule. |
| V1 · risk cases | With P2, check all three risk rows target all resources, exclude emergency accounts and move from report-only at Foundation to On at Controlled pilot. Medium or High sign-in risk independently requires MFA Every time for both populations. At High user risk, verify exactly one match: internal remediation (MFA strength, Every time) changes a compromised password or revokes sessions and prompts reauthentication for passwordless risk without password compromise. Guests and external users, including external members, must match only the block until resolved, with no session control. On E3 without P2 check all three rows are Not created and review is weekly. |
| V2 · security and compliance reviewer · US2, SC-002/006 | In under five minutes identify the subject, applicable policies and resource for a delegated mailbox request, an approved High-risk app-only agent and an agent user. Compare both diagrams at normal size and in grayscale, including Admins and both crossed links. A multi-pattern agent needs each mapping. API keys and blueprint provisioning are not covered. |
| V3 · security and compliance reviewer · US1/2, SC-001/002 | Compare E3 alone, E3 plus Agent 365 without P2, E5 plus Agent 365 and E7. For the second case verify no exclusions during enforcement and High-risk policy *Not created*. With both blocks On, an approved High-risk identity is still blocked. Agent users have a separate Production start. |
| V4 · AI council · US3, SC-003 | Map each FR-009 area to at least one qualifying operation, including read-only review. For every matrix task, verify the narrowest documented role, escalation reason, read-only scope and activation profile. Test 4 hours vs 1 hour with independent approval. E3 without PIM blocks routine Global Administrator work, including workflow setup; no emergency account workaround. |
| V5 · platform owner · US4, SC-005 | Follow the links from MCP hosting, connector recommendations and the connector guide's shared step before both synced and live setup. All three must reach section 05's single consent workflow and evidence checklist. Check ordinary consent, Graph application permissions, a missing approval and a 14-day expired request. No grant follows from reviewer membership, missing evidence or expiry. Check section 08 and its readiness list link without copying the table. |
| V6 · architecture reviewer · all stories, SC-004/007 | Trace every setting to one recommendation, rationale, trade-off, deviation condition and approver. Verify dates and preview labels on Learn, decisions and revalidation entries, section ownership and tenant placeholders. Inspect SVG labels and embedded source too. |

Record results and any gaps on the pull request. Document the sign-in evidence a tenant must collect; never claim tenant coverage from static checks or commit sign-in records.
