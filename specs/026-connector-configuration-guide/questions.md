---
feature: 026-connector-configuration-guide
gate: clarify
round: 1
status: open
---

# Open questions: clarify round 1

The agent paused because these decisions need a human. Answer them from any
device (GitHub web, GitHub Mobile, VS Code, Copilot CLI, or the Copilot app):

- **On the pull request**, add one comment that starts with `@copilot`, for
  example: `@copilot Q1: A, Q2: A, Q3: B, Q4: A, Q5: A`.
- **In a live agent session**, answer in chat when the agent asks.

`yes` or `recommended` accepts the recommended option. You can also answer in
your own words in five words or fewer for short-answer questions. Write
`defer Qn: <reason>` to defer a low-impact clarify question. Q1 (visual
structure) and the scope questions (Q2, Q5) can't be deferred.

## Q1: Diagram structure and reading

**Question:** Should both diagrams (generic and product-specific) show one left-to-right flow from the source system and its service account, to the connector created in the Microsoft 365 admin center, to the Microsoft Graph index that stores each item's access control list (ACL), to Copilot answers trimmed per user, with a validation gate drawn between each step? (FR-014)

Why it matters: the diagram is what a reader sees first; it decides whether they take away "permissions flow from the source to the answer" or a different message.

**Recommended:** Option A: it is the issue's expected visual, and a single flow with gates shows at a glance where permissions come from and where each pre-rollout check sits. Synced and federated differences fit in the legend and the setting rows.

| Option | Description |
| --- | --- |
| A | One left-to-right flow: source and service account → connector (admin center) → Graph index with ACLs → Copilot answer trimmed per user, with a gate (identity mapping, permission-trimmed query, crawl success, oversharing check) between steps; generic tier uses neutral labels, product-specific tier uses official icons |
| B | Two lanes: the synced connector flow (with the Graph index) above, the federated connector flow (live lookup, no index) below, sharing the gates |
| C | Swimlanes by role (platform owner, security and compliance reviewer, operations) with the setup steps placed in each owner's lane |
| Short | Provide a different short answer (<=5 words) |

## Q2: Home of the guide

**Question:** Should the guide be a new page, `docs/06-extensibility/connector-configuration-guide.md`, linked from connectors and actions, or a new section inside `docs/06-extensibility/connectors-and-actions.md`? (FR-001)

Why it matters: it sets where readers and links land, and how long the existing section 06 page grows.

**Recommended:** Option A: connectors and actions is already a long page with a length justification; a separate page keeps the pattern decision and the configuration procedure apart and gives sections 05, 08, 10, and 11 one stable link target.

| Option | Description |
| --- | --- |
| A | New page `docs/06-extensibility/connector-configuration-guide.md`, linked from connectors and actions and from the section 06 index |
| B | New section inside `docs/06-extensibility/connectors-and-actions.md` |
| Short | Provide a different short answer (<=5 words) |

## Q3: Who approves "Everyone" visibility

**Question:** Who approves setting a connection's access permissions to "Everyone", given that it can't be changed after creation? (FR-006)

Why it matters: "Everyone" makes every indexed item visible to every user in the audience, regardless of source permissions, so the approver owns the oversharing risk.

**Recommended:** Option A: it matches the section 04 approvals rule that the security and compliance reviewer approves access for sensitive connectors, and the data owner is the only person who can confirm the content is already readable by every employee.

| Option | Description |
| --- | --- |
| A | Security and compliance reviewer, after the source's data owner confirms in writing that every employee may already read the content; recorded in the governance record |
| B | AI council (or its delegate), as for other cross-cutting governance decisions |
| C | Platform owner, as an operational setting |
| Short | Provide a different short answer (<=5 words) |

## Q4: Full-crawl cadence

**Question:** What full-crawl cadence should the North Star recommend for synced connectors, given that incremental crawls don't carry permission changes, so a revoked permission can still show in Copilot until the next full crawl? (FR-007)

Why it matters: the cadence is the longest time a user who lost access in the source can still get that content in a Copilot answer.

**Recommended:** Option A: daily bounds the stale-permission window to about 24 hours, which an enterprise can defend; the trade-off is more load on the source and more API calls, so a source owner who can't sustain it deviates to weekly with the security and compliance reviewer's approval.

| Option | Description |
| --- | --- |
| A | Daily full crawl for every synced connector; weekly only as an approved deviation for large or rate-limited sources |
| B | Weekly full crawl for every synced connector (stale-permission window up to 7 days) |
| C | Set per connector from how often the source's permissions change (no single default) |
| Short | Provide a different short answer (<=5 words) |

## Q5: Federated and Cowork connector scope

**Question:** How much of the guide should cover federated connectors and Cowork connectors, given that Microsoft's admin setup steps for them weren't verified at triage? (Assumptions, FR-002, FR-013)

Why it matters: it sets the scope of the setting rows and checklist, and whether the guide can be finished with what Microsoft documents today.

**Recommended:** Option A: synced connectors are the issue's focus; federated connectors still need the same validation, permission-trimmed query, rollout, and operations steps, and their setup is checked on Microsoft Learn at plan; Cowork connectors get only what Microsoft documents, with a link to [S-126].

| Option | Description |
| --- | --- |
| A | Synced connectors get every row; federated connectors share the validation, query test, rollout, and operations steps, with crawl, schema, and identity mapping rows marked not applicable; Cowork connectors covered only as far as their admin setup is documented, linked to [S-126] |
| B | Synced connectors only; federated and Cowork connectors go to Deferred detail |
| C | Full parity: every row and check written for synced, federated, and Cowork connectors |
| Short | Provide a different short answer (<=5 words) |
