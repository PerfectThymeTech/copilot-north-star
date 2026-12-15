# Feature Specification: Initial Copilot Connector Configuration Guide

**Feature Branch**: `copilot/feature-initial-copilot-connector-configuration`

**Created**: 2026-12-13

**Status**: Draft

**Issue**: #26

**Input**: User description: "Issue #26: [Feature]: Initial Copilot connector configuration guide (setup, permissions, crawl, staged rollout). An initial connector configuration guide that covers how to pick the first connectors, how to configure them with secure defaults, how to validate them with a pilot group, and how to operate them, with recommended values and rationale and a vendor-neutral checklist that works for any gallery connector. For every setting, exactly one recommended North Star value (per stage where the value changes), with why it's right for an enterprise, the trade-off it accepts, and when a customer should deviate and who approves the deviation."

## Context

Section 06 [connectors and actions](../../docs/06-extensibility/connectors-and-actions.md) chooses the connection pattern ("synced connector for searchable content, federated connector for live lookups") and recommends periodic full crawls, but it leaves "vendor-specific connector configurations" to an organization annex. No page tells an administrator how to set up the **first** Copilot connectors safely: the admin center path, the access-permission choice and its oversharing risk, identity mapping, semantic labels and schema attributes, crawl schedules, staged rollout to a validation group, how to check that answers respect source permissions, and the fact that access permissions can't be changed after the connection is created.

Section 10 [stage criteria](../../docs/10-roadmap-maturity/stage-criteria.md) already requires, at Controlled pilot, "pilot oversharing remediated, including the sources of pilot connectors", and section 10 [capabilities and controls](../../docs/10-roadmap-maturity/capabilities-and-controls.md) opens prebuilt connectors to pilot groups at Controlled pilot and to waves at Production once "source permissions reviewed". Section 11 [pilots and release timing](../../docs/11-continuous-evaluation/pilots-and-release-timing.md) names "connector staged rollout" as a pilot mechanism. None of these has a procedure behind it. Constitution principle I doesn't accept a design that stays conceptual without stating how it's realized at scale, and principle IV requires least privilege and oversharing hygiene by default.

### Facts checked during specify (Microsoft Learn, 2026-12-13)

| Fact | Finding | Source |
|---|---|---|
| Role and prerequisites | Deploying a synced connector needs the AI Administrator role, the data source credentials and permissions, and, where the connector uses one, a service account with the roles or permissions it needs. Page updated 2026-11-30 (the register still says 2026-10-26). | [S-274] |
| Create path | Microsoft 365 admin center > Copilot > Connectors > Connectors tab > Gallery: select the data source, enter a name (shown to users in Copilot and search results), the data source URL, and an authentication method, deploy to a subset of users for validation before a broader rollout, then Create. The connector starts indexing with default settings; most connectors have optimized defaults for access permissions, schema, and sync. The setup differs per connector, so each connector's own deployment guide applies. | [S-274] |
| Description on the success screen | Learn asks for a description that says what content the connection holds, how users refer to it, when they use it in their workflow, and its key characteristics. | [S-274], new source (enhance Copilot discovery) |
| Custom setup | Custom setup has three tabs: **Users**, **Content**, **Sync**. | [S-274] |
| Access permissions | Users tab > Access Permissions: "Only users with access to the content" or "Everyone in the organization". The connection details pane (Copilot > Connectors > Your Connections) shows "Only people with access to this data source" (respects source ACLs) or "Visible to everyone". "Everyone" can lead to oversharing. **Updating access permissions after the connection is created isn't supported**; the fix is to delete the connection and re-create it with Custom setup, setting access permissions explicitly. Page updated 2026-11-13 (the register still says 2026-11-09). | [S-274], [S-331] |
| Identity mapping | By default, users are mapped by matching their email to `UserPrincipalName` or `Mail` in Microsoft Entra ID; the Map Identities section takes a custom mapping formula. | [S-274] |
| Content and schema | Content tab > Manage properties: a content property (full-text index, snippets, ranking), aliases, semantic labels (title, url, Created By, Last modified by, Authors, Created date time, Last modified date time, File name, File extension), and the search schema attributes SEARCH, QUERY, RETRIEVE, and REFINE. Only RETRIEVE properties appear in results. **title** is the most important label; incorrect label mappings degrade search. Only string properties can be searchable; `int` properties can't be refined. | [S-274] |
| Sync | Sync tab: full crawl (all data at scheduled intervals) and incremental crawl (new or changed data). **Incremental crawls don't support permission updates**; run full crawls periodically. Scheduling: recurrence daily, weekly, biweekly, or monthly; days of the week; a repeat interval of 15 minutes to 12 hours; a start time; reset to default. Blank fields mean the system sets optimal crawl times. | [S-274] |
| Connection name and description | A representative, concise name; the description should give the content type, its scope, keywords users would use, and alternative names. Microsoft-built connectors' name and description can be edited at any time in the admin center (updates usually show within minutes); on-premises connectors need the Copilot connectors API. Page updated 2026-09-22. | new source (enhance Copilot discovery) |
| Federated connectors | Federated connectors use MCP to fetch data live with the user's identity and permissions, don't index data into Microsoft 365, are managed and governed in the Microsoft 365 admin center, and, where a connector provides the tools, can create, update, or delete data with the user's approval; admins audit activity in Microsoft Purview. Page updated 2026-12-04. | [S-164] |
| Still to verify in plan research | The admin center steps for federated connectors compared with synced ones; how a connection's audience is widened from the validation group to a pilot wave and to everyone (the "staged rollout" mechanism); where crawl status, errors, and item counts show; whether an admin can start a full crawl on demand; what deleting a connection removes from the index; the admin steps for Cowork connectors [S-126]; and the prerequisites, gallery, FAQ, and API limit pages [S-330], [S-329], [S-275], [S-332], [S-333], [S-260]. | — |

## Clarifications

### Session 2026-12-14

[Round 1 answers on PR #52](https://github.com/PerfectThymeTech/copilot-north-star/pull/52#issuecomment-7694217328):

- Q: How should both diagrams read? → A: One left-to-right synced flow, with validation gates showing how source permissions reach the answer.
- Q: Where does the guide live? → A: A separate section 06 page linked from the section index and connectors and actions.
- Q: Who approves "Everyone"? → A: The security and compliance reviewer, after the source's data owner confirms in writing that every employee already has access. Record both in the governance record.
- Q: How often should synced connectors run a full crawl? → A: Daily. Weekly is an exception only for large or rate-limited sources with security and compliance reviewer approval.
- Q: Which connector types does the guide cover? → A: All settings for synced connectors, shared checks, rollout and operations for federated connectors, and only documented Cowork administration [S-126].

[Round 2 answer on PR #52](https://github.com/PerfectThymeTech/copilot-north-star/pull/52#issuecomment-7714376307):

- Q: How should reviewers test an approved "Everyone" connection? → A: Verify the approved indexed scope using included and excluded items instead of testing per-user access. Block rollout if scope cannot be verified.

[Analysis pass 1 answers on PR #52](https://github.com/PerfectThymeTech/copilot-north-star/pull/52#issuecomment-7715509602):

- Q: Can a reviewer approve retrieval of a sensitive field? → A: No. Use a non-sensitive substitute or omit the field.
- Q: Who handles each admin action? → A: One platform owner verifies effective rights for each action: AI Administrator for synced deployment, Search Administrator for prebuilt federated availability and Copilot administrator for Cowork plugin deployment.
- Q: When is licensing checked? → A: Before selecting sources, check the intended experience and audience against the dated licensing prerequisites [S-330].

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Set up the first connectors with secure defaults (Priority: P1)

One platform owner is accountable for the first two or three pilot connectors. They check licensing before selecting sources and verify the administrator's effective rights for each action: AI Administrator for synced deployment, Search Administrator for prebuilt federated availability and Copilot administrator for Cowork plugin deployment. The guide gives the admin center path, recommended value, rationale, trade-off and deviation rule for each setting. Every connector starts with a validation group, not with everyone.

**Why this priority**: This is the core gap. Without it, every tenant re-derives the same decisions, and the most dangerous one, "Everyone" visibility, can't be undone without deleting the connection.

**Independent Test**: Take the guide and, for each configuration step, confirm that a reader can name the path, the role, and the single North Star value to apply for the controlled pilot without opening another North Star page.

**Acceptance Scenarios**:

1. **Given** a platform owner creating a gallery connector, **When** they read any applicable setting row, **Then** the row states exactly one North Star value for each stage where the value changes, with a one-line reason, trade-off, deviation condition, and approver.
2. **Given** the access-permission step, **When** the platform owner reads it, **Then** the guide warns that the choice can't be changed after creation and gives the delete-and-recreate procedure.
3. **Given** a candidate list of data sources, **When** the platform owner applies the guide's selection criteria, **Then** they rule out unsupported experiences for the pilot audience before ranking the remaining synced and federated candidates.

---

### User Story 2 - Confirm a connector honors source permissions before rollout (Priority: P2)

A security and compliance reviewer runs a vendor-neutral pre-rollout checklist in the validation group. They test source permissions with two users or, for an approved "Everyone" connection, verify the indexed scope. Both paths require a source oversharing check and, for synced connectors, semantic label and crawl checks.

**Why this priority**: The section 10 Controlled pilot criterion "pilot oversharing remediated, including the sources of pilot connectors" has no procedure behind it; the checklist is its evidence.

**Independent Test**: Run the checklist against one connector and confirm that each check has a pass condition, an owner, and evidence that a gate review can file, and that the oversharing check satisfies the section 10 criterion.

**Acceptance Scenarios**:

1. **Given** a connector enforcing source permissions, **When** two validation users run the same query, **Then** only the user with access sees the test item and the reviewer records both results.
2. **Given** a connector set to "Everyone", **When** the reviewer checks it, **Then** the governance record must contain the data owner's written confirmation and the security and compliance reviewer's approval; if either is missing, delete and re-create the connection with source permissions.
3. **Given** a passed checklist, **When** the connector moves from the validation group to the pilot wave and then to broad rollout, **Then** each step has exit checks, and the guide links to section 11 pilots and release timing.
4. **Given** an approved "Everyone" connection, **When** the excluded test item is absent from results but the reviewer cannot verify its absence from the index, **Then** rollout remains blocked. A search miss alone is not proof of exclusion.

---

### User Story 3 - Operate connectors after rollout (Priority: P3)

Operations and support monitor crawl health, handle failures, run a full crawl after permission remediation, and retire a connector cleanly. They know that incremental crawls don't refresh source permissions on synced connectors.

**Why this priority**: A connector that drifts from its source's permissions after rollout reopens the oversharing risk that the checklist closed.

**Independent Test**: Read the operations section and confirm that it says where crawl status shows, who watches it and how often, what to do on a failure, how a permission remediation reaches Copilot, and how to retire a connector.

**Acceptance Scenarios**:

1. **Given** a synced source whose permissions were remediated, **When** operations reads the guide, **Then** it distinguishes the daily schedule from an approved weekly exception and requires a successful full crawl and a repeat query test before treating the fix as effective.
2. **Given** a failed crawl, **When** operations reads the guide, **Then** it gives the failure handling steps, the owner, and the escalation.
3. **Given** a connector that is no longer needed, **When** operations retires it, **Then** the guide gives the retirement steps, including the governance record.

### Edge Cases

- The access permission was set wrongly at creation: it can't be edited, so the guide's delete-and-recreate procedure applies, followed by a fresh full crawl and the full checklist again.
- A source's identities don't match Microsoft Entra ID by email: the default mapping fails silently for those users; the identity mapping test with users who have and don't have access catches it before the pilot wave, and a custom mapping formula is the deviation.
- A connector's own deployment page differs from the generic flow (for example, other authentication methods or no Custom setup for a setting): the connector's page wins for that setting, and the guide's checklist still applies.
- Source permissions change between full crawls: a revoked user may still see indexed content. A delayed or failed crawl can extend exposure beyond the scheduled interval.
- A synced connector's source holds sensitive properties (for example, personal data in a custom field): only non-sensitive properties are retrievable.
- For a federated connector, test live results with both users' source permissions instead of treating a successful crawl as evidence. Repeat the live test after permission remediation.
- An on-premises source needs the Microsoft Graph connector agent: the guide links to the existing section 08 guidance instead of repeating it.
- A connector becomes unavailable in a tenant or region, or Microsoft changes a setting: the verification date and the revalidation checklist catch it at the next quarterly review.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The North Star MUST have a separate initial connector configuration guide at `docs/06-extensibility/connector-configuration-guide.md` for Copilot connectors set up in the Microsoft 365 admin center. The section 06 index and connectors and actions MUST link to it.
- **FR-002**: The guide MUST have one setting row for each configuration step: role and prerequisites; create (gallery, name, URL, authentication, audience); access permissions; identity mapping; content property and aliases; semantic labels; search schema attributes; full crawl; incremental crawl; discovery (name and description); and first-connector selection. Each row MUST give the admin center path, the Microsoft default (or "not stated by Microsoft"), the North Star value, the least-privileged role, the status with its verification date, and at least one source id. Synced connectors get every row. Federated connectors MUST share validation, permission-trimmed queries, rollout and operations, with synced identity mapping, indexed schema and crawls marked not applicable in settings and checks.
  - Before source selection, the prerequisites row MUST distinguish Microsoft Search over synced content, synced use in agents, Copilot grounding and federated lookups. Check the intended audience's eligibility against [S-330] and give the verification date. Do not proceed with an unsupported experience.
  - The platform owner MUST verify effective rights before each action. Use AI Administrator for synced deployment [S-274], Search Administrator for [prebuilt federated availability](https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/manage-federated-connectors) and Copilot administrator for Cowork plugin deployment [S-126] (verified 2026-12-14). Do not assume one role covers all three.
- **FR-003**: Each row MUST state exactly one recommended North Star value for each maturity stage where the value changes (Foundation, Controlled pilot, Production, Scale), never a list of options without a recommendation.
- **FR-004**: Each row MUST give, in one line each, why the value is right for an enterprise, the trade-off it accepts, and the condition under which a customer should deviate and who approves the deviation. The security and compliance reviewer approves access or identity mapping changes that widen visibility under section 04. The platform owner approves operational deviations (names, descriptions, labels and crawl timing within the North Star bounds). Neither item access nor an exception permits retrieval of a sensitive field. Use a non-sensitive substitute or omit the field from retrieval.
- **FR-005**: The North Star values MUST start from the issue's proposals: the service account least-privileged, owned by a named application owner, with its credential held in a vault and rotated; every connection created for a validation group first and named and described for Copilot discovery; access permissions "Only people with access to this data source" by default; the default identity mapping for synced connections enforcing source permissions, tested per FR-009 before the pilot wave; title and url always mapped; only non-sensitive properties retrievable; the incremental crawl at the Microsoft default schedule; a description from the guide's template; and the first connectors chosen by value, source readiness (permissions remediated), sensitivity, freshness, and synced or federated. A value changes only where plan research finds a verified fact that differs, recorded with its reason and shown at analyze.
- **FR-006**: Before creating a connection with "Everyone" visibility, the source's data owner MUST confirm in writing that every employee may already read all included content in the source. The security and compliance reviewer MUST then approve the exception. The governance record MUST contain both the confirmation and the decision. Broadening the rollout audience does not grant this exception.
- **FR-007**: The guide MUST recommend a daily full crawl for every synced connector. Weekly is permitted only when a large or rate-limited source cannot sustain daily crawls and the security and compliance reviewer approves the recorded exception. The row MUST explain that incremental crawls don't update permissions: the wait for the next scheduled full crawl can be up to one day (seven for the exception), plus processing time and any delays or retries. After remediation, verify successful full crawl completion and repeat the applicable permission or scope test in FR-009.
- **FR-008**: The guide MUST warn, at the access-permission step and in the checklist, that access permissions can't be changed after the connection is created, and MUST give the delete-and-recreate procedure: delete the connection from Your Connections, re-create it with Custom setup and the intended access permission, wait for the first full crawl, and run the pre-rollout checklist again.
- **FR-009**: The guide MUST have six vendor-neutral pre-rollout checks, each with an owner, pass condition and evidence: identity mapping; permission-trimmed query; semantic labels (title and url show, links open the source item); crawl success; access permission against the recorded decision; and source oversharing remediation for the section 10 Controlled pilot criterion. Never record an inapplicable check as passed.
  - For connections enforcing source permissions, test the same item with at least one user with access and one without. Verify both mappings where applicable and require the two-user query test even for live lookups.
  - For an approved "Everyone" connection, mark source identity mapping and per-user trimming **not applicable**. Instead, compare the indexed scope with the data owner's written confirmation and the reviewer's approval (FR-006). Verify that an included employee-public item is returned and that a known, non-sensitive test item outside the approved scope is **neither indexed nor returned**. Block rollout on any mismatch or missing evidence.
- **FR-010**: The guide MUST state that a connector's source counts toward the oversharing scope of the wave whose users the connector reaches (sections 04 and 05), and the checklist's oversharing check MUST use the section 05 oversharing remediation wave process instead of a new one.
- **FR-011**: The guide MUST give a rollout sequence of validation group, pilot wave, then broad rollout, with exit checks for each step, aligned with section 10 capabilities and controls (prebuilt connectors for pilot groups from Controlled pilot, waves from Production), and MUST link to section 11 pilots and release timing ("connector staged rollout").
- **FR-012**: The guide MUST have an operations section that covers crawl monitoring (where status shows, who watches, how often), failure handling (owner, retry, escalation, and when to pull the connector back to its validation group), a full crawl after permission remediation, and retirement (delete the connection and update the governance record and the registry).
- **FR-013**: The guide MUST tell the reader to follow each connector's own deployment page for connector-specific settings and MUST keep vendor-specific steps in an organization-specific annex (Deferred detail). Cover Cowork connectors only where Microsoft documents their admin setup and link to the section 06 Cowork guidance [S-126]. The guide MUST NOT cover custom connector development with the Graph connectors API (the section 06 build standard), MCP server governance, or Power Platform connectors.
- **FR-014**: The guide MUST have a generic diagram with neutral labels and a product-specific diagram with official icons, each with a title, legend, caption, description, and sources, listed in the diagram index. Both MUST show one left-to-right synced flow: source system and service account → connector in the Microsoft 365 admin center → Microsoft Graph index with item access control lists (ACLs) → Copilot answers trimmed per user. Show the source oversharing check, identity mapping, crawl success and permission-trimmed query as gates between steps. The legend MUST distinguish federated live lookups from this indexed flow.
- **FR-015**: Section 06 connectors and actions MUST link to the guide, and its Deferred detail MUST be updated so that the initial configuration is covered by the guide and only vendor-specific configurations stay in the organization annex. Section 08 reference designs, section 05 oversharing remediation, and the section 10 stage criteria (the Controlled pilot governance criterion) MUST link to the guide.
- **FR-016**: Every product claim MUST cite a source id with its verification date. The new source (enhance Copilot discovery) MUST be added to the source register; S-274 and S-331 MUST be re-verified and their notes updated (page dates, Custom setup tabs, delete-and-recreate). Every setting row MUST be on the revalidation checklist.
- **FR-017**: The guide MUST NOT contain tenant URLs, service account names, credentials, or tenant identifiers; group names MUST stay `<placeholders>`.
- **FR-018**: The guide MUST follow the page structure, decision log, and source citation conventions in `docs/contributing.md`, and `pwsh -File tools/validate-docs.ps1` MUST pass.

### Key Entities

- **Setting row**: one configuration step. Attributes: step, admin center path, Microsoft default, North Star value per stage, reason, trade-off, deviation condition and approver, least-privileged role, status and verification date, source ids, and whether it applies to synced, federated, or both.
- **Validation check**: one pre-rollout checklist item. Attributes: check, how to run it, pass condition, owner, evidence for the gate review, and the section 10 criterion it supports.
- **Rollout step**: validation group, pilot wave, or broad rollout. Attributes: audience, stage, entry condition, exit checks, owner.
- **Connector decision record**: the governance record entry for a connection: source, owner, pattern (synced or federated), access permission and its approval, identity mapping, retrievable properties, crawl cadence, audience, and retirement date.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of setting rows state exactly one North Star value per stage where it changes, with a reason, a trade-off, a deviation condition, and an approver; no row offers options without a recommendation.
- **SC-002**: 100% of setting rows give the admin center path, the role, the status with a verification date, and at least one source id.
- **SC-003**: A platform owner can configure a new gallery connector for its validation group from the guide alone, without opening another North Star page for a setting value.
- **SC-004**: A reviewer can file all six FR-009 outcomes as section 10 Controlled pilot evidence, including both users' query results for source permissions or the approved "Everyone" scope comparison and both item tests. Missing index evidence blocks the latter even when the excluded item isn't returned.
- **SC-005**: The section 06 index, connectors and actions, section 08 reference designs, section 05 oversharing remediation, and section 10 stage criteria each link to the guide.
- **SC-006**: Both diagrams carry a title, legend, caption, description, and sources, read in grayscale, and appear in the diagram index; `pwsh -File tools/validate-docs.ps1` reports 0 failures.

## Assumptions

- The deviation approver split in FR-004 follows the section 04 approvals rule for sensitive connectors (security and compliance reviewer) and the operational split used by the Copilot settings baseline (platform owner).
- The validation group is a small named Microsoft Entra group (`<connector-validation-group>`) that includes users with and without access for the two-user test; approved "Everyone" connections use the scope test instead. Pilot waves reuse the section 10 Controlled pilot groups.
- The first connectors are Microsoft-built gallery connectors; partner-built connectors follow the same guide, with their support model checked against the gallery page [S-329].
- The full licensing matrix stays in section 03 and [S-330]. Microsoft 365 supports synced Microsoft Search. Pay-as-you-go also supports synced use in agents, but does not grant Copilot grounding or federated access. For those, check for the Microsoft 365 Copilot add-on or Microsoft 365 E7 (verified 2026-12-14).
- The on-premises Microsoft Graph connector agent and network requirements stay in section 08; the guide links to them.
