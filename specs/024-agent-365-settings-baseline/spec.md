# Feature Specification: Microsoft Agent 365 Settings Baseline

**Feature Branch**: `copilot/feature-microsoft-agent-365-settings-baseline`

**Created**: 2026-12-13

**Status**: Draft

**Issue**: #24

**Input**: User description: "Issue #24: [Feature]: Microsoft Agent 365 settings baseline (Agents > Settings, policy templates, registry actions, roles). An Agent 365 settings baseline in section 04 that maps each Agents > Settings entry, agent request, registry action, and admin role to the section 04 risk tiers and the maturity stages, with exactly one opinionated North Star value per setting (per stage where it changes), its reason, trade-off, and deviation rule, the license boundary (included with Microsoft 365, or Microsoft Agent 365 / Microsoft 365 E7), a registry review procedure that replaces the deferred registry review runbook, and a generic and a product-specific lifecycle diagram."

## Context

Section 04 makes Microsoft Agent 365 a required control-plane component. [Agent and extension lifecycle](../../docs/04-governance-operating-model/agent-and-extension-lifecycle.md) sets the policy intent: seven lifecycle stages, a 30-day target for ownerless agents, and a monthly manual registry review without Agent 365 or Microsoft 365 E7. Section 06 [maker enablement](../../docs/06-extensibility/maker-enablement.md) already sets the North Star value for Agent Builder sharing. No page turns this intent into values for **Agents > Settings** in the Microsoft 365 admin center, says which management rules to run, which policy template applies at each risk tier, or which admin role may do what. The lifecycle page lists the registry review runbook as deferred, and [engineering projects](../../docs/12-appendix/engineering-projects.md) lists it as content work. The section 05 [Copilot settings baseline](../../docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md) links its *Agents* rows to issue #24 and defers the value here.

### Facts checked during specify (Microsoft Learn, 2026-12-13)

| Fact | Finding | Source |
|---|---|---|
| Agents > Settings structure | Seven entries: **Agent management rules**, **Agent and plugin access**, **Security templates**, **Sharing**, **User access**, **Agent feedback sharing**, and **Tags**. Page updated 2026-10-23. | [S-087] |
| Agent and plugin access | Three options: *Allow agents and plugins built by Microsoft*, *built by your organization*, and *built by external publishers*. Plugins include tools, MCP servers, connectors, and skills. A disabled category doesn't appear in the Agent store; Microsoft items stay visible but can't be installed. Learn doesn't state the Microsoft default. The section 06 pages and risk tiers still call the third option "certified external publishers (undefined on Learn)". | [S-087]; stale label in [S-084], [S-259] |
| User access | All users (the default), No users, or Specific users or groups; covers agents and plugins. | [S-087] |
| Sharing | All users, No users (users can still share with specific individuals), or Specific users; applies only to Agent Builder agents. Section 06 records All users as the Microsoft default and already sets the North Star value (trained makers; All users at Scale). | [S-087], [S-265] |
| Agent management rules | Five rule-based bulk actions; the admin reviews impacted agents before running a rule: *Install Microsoft agents* (installs selected Microsoft agents for all users); *Reassign ownerless agents created with Agent Builder to manager* (Agent Builder only, Microsoft Entra ID manager hierarchy); *Block ownerless agents without usage*; *Apply a template* (one-time bulk operation, not scheduled; only agents with an agent identity, not blueprints or AI teammates); *Reject agent publish requests older than a specified number of days* (Learn's example uses 30). Learn doesn't say whether the other rules can be scheduled. | [S-087] |
| Policy templates | The path reads *Agents > Settings > Security templates* on [S-087] and *Settings > Templates* on [S-088]. Twelve locked default policies: Purview audit enabled; Detect sensitive information (DSPM) in AI interaction; Purview AI compliance assessment; Identity protection; Network visibility; Lifecycle management for agents; Agent access insights; Restrict external sharing of sites and its content; Access control for sites and OneDrive; Content permissions insights; AI real time protection and investigation; Advanced hunting. Some are enabled automatically, others need configuration. The SharePoint policies need steps in the SharePoint admin center (Global or SharePoint Administrator) and a Microsoft 365 Copilot license in the tenant. Custom templates add Conditional access, Access packages, and Custom security attributes: the policies must exist in Microsoft Entra first, a Conditional Access policy must target at least one agent identity, and custom security attributes need the Attribute Assignment Administrator role. Two default templates exist: all agents except AI teammates, and AI teammates (Frontier preview). Learn also says "Scenarios for AI templates are in preview and available only for Frontier tenants. Custom policies aren't yet supported." Template edits apply only to new activations; the FAQ says a template can't be applied to approved agents, while [S-087] offers the Apply template rule for existing agents. Templates need Agent 365 or Microsoft 365 E7. | [S-088], [S-087], [S-081] |
| Agent feedback sharing | No agents, All agents, or Selected agents. Controls whether agent developers receive ratings and comments; doesn't affect whether people can rate agents. Learn doesn't state the Microsoft default. | [S-087] |
| Tags | Up to 50 tags per tenant; admins and users apply them; deleting a tag removes it from every agent. | [S-087] |
| Agent requests | Path: *Agents > All agents > Requests*. States: Pending review, Pending update, Pending activate, and *Allow user to install* for blocked Microsoft agents. Actions: **Publish to store** (audience, optional preinstall, policy template, permission consent) and **Reject submission**. The user request workflow supports only Microsoft-built agents: users can't request third-party agents, and admins, including Global Administrators, can't approve access to third-party agents in the admin center. Page updated 2026-10-23. | new source (agent requests) |
| Roles | Global Administrator and AI Administrator view and manage; Global Reader and AI Reader view, read-only for tools and settings; Security Administrator, Security Reader, Reports Reader, and User Experience Success Manager view insights and the registry; User Account Administrator views insights only. Page updated 2026-10-23. AI Administrators can create and apply access packages but can't configure Conditional Access or custom security attributes. | [S-089], [S-088] |
| Licensing | Registry, basic actions, and tenant-wide tool control are included with the Microsoft cloud subscription; conditions-based lifecycle rules and policy templates need Agent 365 or Microsoft 365 E7. Conditional Access for agents needs Microsoft 365 E7, or Agent 365 with Entra P1 or Microsoft 365 E3. | [S-081], [S-322] |
| Still to verify in plan research | The Microsoft defaults for Agent and plugin access and Agent feedback sharing; whether the ownerless rules can be scheduled; the registry export format and columns; whether one third-party agent can be deployed while its category is off; the pin and deploy actions; [S-485]; propagation times. | — |

## Clarifications

### Session 2026-12-14

[Round 1 answers on PR #51](https://github.com/PerfectThymeTech/copilot-north-star/pull/51#issuecomment-7714364254) (Q1–Q5: A).

- Q: How should a vetted third-party agent be made available? → A: Keep external publishers off at every stage. Use a documented per-agent route if one exists; otherwise require an AI council exception with group access, weekly review and blocking of unreviewed agents (FR-007).
- Q: When does User access widen to All users? → A: At Scale, after group-based rollout through Production, unless the external-publisher exception applies (FR-008).
- Q: Which template applies to each risk tier? → A: Use Microsoft's default for Low, Medium and High. Complete setup before publishing Medium and High agents, and apply High's additional controls directly in Microsoft Entra until custom templates are generally available (FR-011).
- Q: What should readers see at a glance in both lifecycle diagrams? → A: One left-to-right row from request to retirement or blocking, with the enforcing control, approver and license marker at each step (FR-018).
- Q: Which management rules run and when? → A: Review reassignment, blocking and stale requests weekly with a 30-day threshold for stale requests. Install approved Microsoft agents only from Scale and apply a template once per template or tier change (FR-009, FR-010).

[Round 2 answers on PR #51](https://github.com/PerfectThymeTech/copilot-north-star/pull/51#issuecomment-7715499647) (Q1–Q5: A).

- Q: What if the next review falls after the ownerless deadline? → A: At loss of ownership, schedule a day-30 follow-up. Manually block unresolved cases then, even with usage. Count the deletion period from the actual block (FR-010).
- Q: When should developers receive feedback? → A: No agents at Foundation; reviewed internal agents from Controlled pilot. External sharing requires vendor review and an AI council exception (FR-012).
- Q: Which actions require a fresh tier decision? → A: Unblock, restore and scope changes. The platform owner approves routine actions within scope; incident blocks happen immediately and are recorded afterward (FR-014, FR-015).
- Q: Should reviewers hold standing AI Reader access? → A: No. Activate it for each review; use eligible write roles for non-maker operators and specialists and the section 05 fallback without activation licensing (FR-016).
- Q: How should business units fit the tenant tag limit? → A: Reserve three risk and six state tags. Use up to 41 ownership tags, grouping units by parent division when needed. Keep the exact unit in the catalog (FR-013).

[Analysis pass 1 answers on PR #51](https://github.com/PerfectThymeTech/copilot-north-star/pull/51#issuecomment-7717932354) (Q1–Q5: A).

- Q: Which makers get Foundation access? → A: Only designated members of the platform test group. Follow section 10 for Foundation sharing and section 06 thereafter (FR-006, FR-008).
- Q: What must the AI council verify before an external-publisher exception? → A: A test must show the group cannot install or use unreviewed agents. Otherwise leave the category off (FR-007).
- Q: Can High-tier publication proceed without verified Entra controls? → A: No. Verify licensing and runtime enforcement first. Manual review is for inventory and follow-up only (FR-011).
- Q: How should missing license or release evidence be handled? → A: Mark the affected field unverified with the date, sources checked, tenant check, safe fallback and revalidation item (FR-003, FR-021).
- Q: Which registry actions count toward coverage? → A: The ten in FR-002. Keep export in the review procedure and explain related operations only where they affect scope or reversibility (SC-001).

### Session 2026-12-15

[Analysis pass 2 answer on PR #51](https://github.com/PerfectThymeTech/copilot-north-star/pull/51#issuecomment-7719034686) (Q1: A).

- Q: What if the weekly rejection batch includes an undecided request? → A: Skip the bulk rule, apply recorded rejections individually and refer undecided requests to their tier approvers. Run the rule only when every affected request has a recorded tier rejection (FR-009, FR-014).

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Configure Agents > Settings once from the baseline (Priority: P1)

A platform owner (acting with the AI Administrator role) opens one page and configures every Agents > Settings entry for the tenant's current maturity stage. For each setting the page shows its path, its options, the Microsoft default, the one North Star value for the stage (and the risk tier where it varies), why it's right, the trade-off, when to deviate and who approves, the role, and the license. The page also says which values change from Controlled pilot to Production.

**Why this priority**: This is the core gap. Section 04 requires Agent 365 as a control plane, but without values every tenant re-derives the same decisions, and the lifecycle's "enforcing controls" have nothing to check against.

**Independent Test**: For each row, confirm that a reader can identify the path, role, license or verification step, and single value to apply at Foundation and Production without opening another page, except for linked decisions.

**Acceptance Scenarios**:

1. **Given** a tenant at Controlled pilot, **When** the platform owner reads any row with a North Star value, **Then** the row states exactly one value for that stage, not a list of options.
2. **Given** a tenant at Controlled pilot, **When** the platform owner moves to Production, **Then** User access still uses specific groups, now following the section 07 waves. At Scale it changes to All users unless the FR-007 exception applies.
3. **Given** Agent Builder sharing, **When** the platform owner reads its row, **Then** it links to section 10 at Foundation and section 06 thereafter and states the named-person limitation without repeating the values.
4. **Given** a maker outside the platform test group at Foundation, **When** they try to open or create an agent, **Then** neither operation succeeds, with or without a license.
5. **Given** a proposed external-publisher exception, **When** the council lacks proof that the group cannot install or use unreviewed agents, **Then** the category stays off even if weekly reviews are planned.

---

### User Story 2 - Apply the policy template that fits each risk tier (Priority: P2)

A security and compliance reviewer sees which policy template applies to each risk tier, which default and custom policies it contains, the prerequisite each policy needs (Microsoft Entra, Microsoft Purview, SharePoint admin center, or Microsoft Defender), and which licenses it needs, including the fallback without Agent 365 or Microsoft 365 E7.

**Why this priority**: Templates are the main way Agent 365 enforces security controls per agent, but they need extra licensing, have prerequisites in four portals, and include preview elements that must not stand alone as a High-tier control.

**Independent Test**: For each default and custom template policy, confirm the page names its prerequisite portal and role, its license, its status, and the lowest risk tier that requires it or explicitly says none. Confirm that no High-tier requirement relies only on a preview feature.

**Acceptance Scenarios**:

1. **Given** a licensed tenant while custom templates are in preview, **When** the reviewer compares tiers, **Then** all three use the default template, Medium and High require setup before publication, and High adds Conditional Access and access packages directly in Microsoft Entra.
2. **Given** a tenant without Agent 365 or Microsoft 365 E7, **When** the reviewer reads the template rows, **Then** each tier uses monthly manual registry review and applicable section 05 controls, but High-tier publication remains on hold.
3. **Given** a licensed High-tier agent, **When** its Entra authentication or effective controls cannot be verified at runtime, **Then** publication remains on hold despite template assignment.

---

### User Story 3 - Map lifecycle decisions to admin center actions and roles (Priority: P3)

The AI council sees how each lifecycle decision (approve, publish, block, reassign, delete) maps to an admin center action, who approves it, and which role carries it out. The platform owner runs the ownerless-agent process and a monthly registry review from the same page.

**Why this priority**: Separation of duties needs a clear line between the person who decides and the role that applies the decision; the registry review runbook is the last deferred item on the lifecycle page.

**Independent Test**: For each of the ten FR-002 registry actions and each request state, confirm the page names the approver and the role; for the ownerless process, confirm it names the management rules, their conditions, and the fallback; for the registry review, confirm a reviewer can export, record the fields, and reconcile with the section 06 catalog from the page alone.

**Acceptance Scenarios**:

1. **Given** an agent loses its owner between reviews, **When** no permanent owner has been assigned by day 30, **Then** the page directs a manual block that day, with or without Agent 365, even if the agent is in use.
2. **Given** the monthly registry review, **When** the platform owner exports the registry, **Then** the page lists the fields to record and how to reconcile them with the section 06 catalog.
3. **Given** an admin needs to block an agent, **When** the AI council reads the roles matrix, **Then** it sees the least-privileged role, whether it's eligible through Privileged Identity Management, and who approves the block.
4. **Given** two publish requests older than 30 days, one rejected by its tier approver and one still awaiting a High-tier decision, **When** the AI Administrator reviews the weekly batch, **Then** the administrator skips bulk rejection, applies only the recorded rejection individually and refers the pending request to the AI council.

---

### Edge Cases

- The tenant has no Agent 365 or Microsoft 365 E7 license: name manual alternatives for inventory and operations, but hold High-tier publication under FR-011.
- An ownerless agent wasn't built with Agent Builder: the reassign rule doesn't apply; the platform owner becomes temporary owner and follows the section 04 resolution target.
- An ownerless agent still has usage: the unused-agent rule doesn't apply, but the manual block deadline still does.
- A vetted third-party agent is needed while *built by external publishers* is off: the Microsoft-only request workflow isn't an exception. Use the FR-007 decision even at Scale.
- A template changes after approval: edits don't update existing activations. Verify eligibility for the one-time action against [S-087] and [S-088] and state how to reconcile agents it can't update.
- An agent doesn't authenticate with its Microsoft Entra identity: template assignment cannot prove enforcement. Hold High-tier publication.
- A preview or Frontier-only template capability would be the only High-tier control: not allowed; the page names a non-preview control.
- A tenant has 42 business units: group by parent division rather than creating a 51st tag or losing the exact unit in the catalog.
- A setting doesn't appear in a tenant because of licensing or rollout: the row's status and verification date tell the reader, and the row is on the revalidation checklist.
- *Agent and plugin access* and *User access* also govern plugins: the row value applies to plugins too; plugin-specific controls belong to the Agent 365 tool configuration baseline (#25).

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The North Star MUST have one Agent 365 settings baseline page in section 04, `docs/04-governance-operating-model/agent-365-settings.md`, linked from the [agent and extension lifecycle](../../docs/04-governance-operating-model/agent-and-extension-lifecycle.md) page and the section 04 overview.
- **FR-002**: The baseline MUST have one row for each entry Microsoft Learn lists under Agents > Settings on the verification date: each of the five agent management rules, each of the three Agent and plugin access categories, Security templates, Sharing, User access, Agent feedback sharing, and Tags. It MUST also cover each request state, each agent management role Learn lists and exactly ten registry actions under Agents > All agents: publish, deploy (install), block, unblock, delete, restore, approve, reject, assign owner and pin. Explain related operations only where they affect scope or reversibility. Export belongs to FR-017, not the action register.
- **FR-003**: Each row MUST give: the setting or action name as the admin center shows it; its path; its options; the Microsoft default (or "not stated on Learn" with the date); the North Star value for Foundation, Controlled pilot, Production, and Scale, and per risk tier where the value differs by tier; the rationale; the least-privileged role; the license (included with Microsoft 365, or Agent 365 / Microsoft 365 E7); the status with its verification date; and at least one source id. For any license or status Microsoft doesn't confirm, use the dated *Unverified* rule in FR-021 instead of guessing.
- **FR-004**: Each row with a North Star value MUST state exactly one recommended value per stage (repeated or marked unchanged where it doesn't change), never a list of options without a recommendation.
- **FR-005**: Each row with a North Star value MUST give, in one line each, why the value is right for an enterprise, the trade-off it accepts, and the condition under which a customer should deviate and who approves the deviation. The approver follows the split the section 05 Copilot settings baseline states: the AI council for a setting that changes who can install agents from outside the organization, a data flow, or a security control per tier; the platform owner for an operational setting (for example tags, rule timing, and membership of groups a row already scopes to).
- **FR-006**: Values already set on another North Star page MUST be linked, not restated: Agent Builder sharing ([section 10 at Foundation](../../docs/10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement), [section 06 maker enablement](../../docs/06-extensibility/maker-enablement.md) thereafter), the 30-day ownerless target and the recertification intervals (section 04 lifecycle and risk tiers), and the tier approvers (section 04 risk tiers). The Sharing row MUST state the known limitation that "No users" still allows sharing with named people.
- **FR-007**: The Agent and plugin access rows MUST keep *built by Microsoft* and *built by your organization* on and *built by external publishers* off at every stage. Third-party agents MUST be at least Medium and pass vendor review before use. Use a documented per-agent path with the category off if available. Otherwise, before enabling the category, the AI council MUST verify test evidence that the exception group can install and use only reviewed agents. Without proof, keep it off. Record the exception with an owner, rationale and expiry, restrict User access to groups, review installed external agents weekly and block any without vendor review.
- **FR-008**: The User access row MUST set *Specific users or groups* at Foundation (only the platform test group, including designated maker testers), Controlled pilot (pilot groups) and Production (groups following the section 07 waves). Preserve section 10's tests that neither licensed nor unlicensed accounts outside the group can open or create agents at Foundation. From Scale set *All users*, except while the FR-007 exception requires group access.
- **FR-009**: From the first stage licensed for Agent 365 or Microsoft 365 E7, the baseline MUST specify these rule runs after reviewing affected agents, without assuming automatic scheduling:
  - Weekly: run the two ownerless rules in FR-010. Review the requests affected by *Reject agent publish requests older than a specified number of days* with N = 30. Run this rule only if every affected request has a recorded rejection from its tier approver. Otherwise skip the bulk run, apply recorded rejections individually and refer undecided requests to their tier approvers. The age threshold doesn't change the High-tier decision time in business days.
  - From Scale only: run *Install Microsoft agents* only for Microsoft agents the catalog approves for everyone.
  - Once after each template or tier change: run *Apply a template* for eligible agents with an agent identity, excluding blueprints and AI teammates.
- **FR-010**: The ownerless process MUST link to the section 04 resolution target. At loss of ownership the platform owner schedules a day-30 follow-up. Temporary ownership never resets the deadline. Assign a permanent owner by then or manually block the agent on day 30, even with usage. Delete unresolved agents after a further 30 days counted from the actual block.
  - Run *Reassign ownerless agents created with Agent Builder to manager* weekly using the previous owner's manager. The platform owner takes temporary ownership of other cases, including non-Agent Builder agents. Run *Block ownerless agents without usage* weekly as a backstop for unused agents still ownerless after 30 days.
  - Without Agent 365 or Microsoft 365 E7, use the monthly manual registry review and manual actions instead of rules. Neither review cadence delays the follow-up.
- **FR-011**: The policy template rows MUST list each of the twelve default and three custom policies, its prerequisite (Microsoft Entra, Microsoft Purview, SharePoint admin center, or Microsoft Defender), required role, license, status and lowest tier requiring it (or none).
  - Use Microsoft's default template for Low, Medium and High. Before publishing Medium or High agents, complete all default policy setup, including SharePoint, Defender and Purview.
  - For High, configure Conditional Access for agents and access packages directly in Microsoft Entra (#28). When custom templates become generally available, move both into a High-tier custom template at revalidation. Warn that Entra policies might not apply if the agent doesn't authenticate with its Entra identity.
  - Hold High-tier publication until the reviewer verifies required licenses, Entra authentication and runtime enforcement of all required controls, including Conditional Access and access packages.
  - Without Agent 365 or Microsoft 365 E7, each row MUST identify the applicable section 05 controls and monthly manual registry review for every tier. Manual review supports inventory and follow-up, not proof of enforcement or permission to publish High-tier agents.
- **FR-012**: Agent feedback sharing MUST be *No agents* at Foundation and *Selected agents* from Controlled pilot, limited to reviewed organization-built agents. Sending ratings or comments to an external publisher requires vendor review and an AI council exception. Distinguish sharing with developers from users' ability to rate agents and from section 05 in-product feedback to Microsoft.
- **FR-013**: Within the 50-tag tenant limit, the Tags row MUST reserve three risk tags (Low, Medium, High) and six state tags (Draft, In review, Published, Deprecated, Blocked, Retired). Use up to 41 ownership tags, grouping by parent division as needed. Keep the exact business unit in the section 06 catalog. The platform owner reconciles user-applied tags against the catalog monthly and retires obsolete tags only after remapping affected agents.
- **FR-014**: The agent request rows MUST map Publish to store and Reject submission to the section 04 tier approver. The tier approver decides each request, including Pending update, Pending activate and *Allow user to install* for blocked Microsoft agents. An AI Administrator applies the recorded decision. Request age alone never authorizes rejection, including in the FR-009 bulk rule.
- **FR-015**: Each registry action row MUST distinguish approval from execution by an AI Administrator. After tier approval, the platform owner approves publication, deployment, pinning and owner assignment within scope. Unblocking, restoring or changing scope requires a fresh tier decision. The platform owner approves blocks in advance except during an incident: block immediately and record the decision afterward. The platform owner approves deletion after the section 06 retirement notice or the FR-010 blocked period, as applicable.
- **FR-016**: The least-privilege matrix MUST state each role's permissions on the Agents pages and its holder. Reviewers activate AI Reader for each review. Reserve AI Administrator for operators who aren't makers and separate specialist roles for template prerequisites, including Attribute Assignment Administrator and SharePoint Administrator. Make these read and write assignments eligible through Privileged Identity Management, not permanent. No routine Global Administrator assignment. Link to the section 05 fallback where activation isn't licensed and to #28 for Privileged Identity Management and Conditional Access policy contents; don't define those policies here.
- **FR-017**: The page MUST have a registry review procedure for the Agents > All agents registry: the export, the fields to record, the cadence, the reconciliation with the section 06 [publishing and catalog](../../docs/06-extensibility/publishing-and-catalog.md) records, the owner, and where the findings go ([monitoring and improvement](../../docs/04-governance-operating-model/monitoring-and-improvement.md)). It MUST replace the "Registry review runbook" content-work row on the engineering projects page, and the lifecycle page's Deferred detail MUST link to it instead of listing it as deferred.
- **FR-018**: Both diagrams MUST show one row, left to right: Requested → Approved → Published → Operating → Ownerless → Retired or blocked. Each step MUST name the enforcing control and approver and show by shape and text whether advanced licensing is required, legibly in grayscale. The generic diagram uses neutral labels; the product-specific diagram names the Agents > Settings control or registry action and the Agent 365 or Microsoft 365 E7 requirement, using official icons from the icon register. Each diagram MUST have a title, legend, caption, description and sources and appear in the diagram index.
- **FR-019**: The section 04 [risk tiers](../../docs/04-governance-operating-model/risk-tiers.md), section 06 [maker enablement](../../docs/06-extensibility/maker-enablement.md) and [publishing and catalog](../../docs/06-extensibility/publishing-and-catalog.md), and section 10 [capabilities and controls](../../docs/10-roadmap-maturity/capabilities-and-controls.md) pages MUST link to the baseline. The section 05 Copilot settings baseline *Agents* rows MUST link to the baseline instead of to issue #24.
- **FR-020**: Where an existing North Star page names the third Agent and plugin access option "certified external publishers", it MUST use the current Learn label *built by external publishers*, with the verification date.
- **FR-021**: Every row MUST have a dated status (generally available, preview, Frontier, rolling out or *Unverified*). If official evidence is missing or conflicting, mark only the affected license or status *Unverified* with the date, sources checked, tenant verification step, safe fallback and revalidation item. No High-tier requirement may rely solely on a preview, Frontier-only or unverified capability.
- **FR-022**: Every new source MUST be added to the source register, and the reused sources ([S-081], [S-082], [S-083], [S-086], [S-087], [S-088], [S-089], [S-322]) MUST be re-verified with their notes updated. Every row MUST be on the revalidation checklist. New terms MUST be added to the glossary.
- **FR-023**: Group names MUST stay `<placeholders>`; the page MUST NOT contain tenant identifiers.
- **FR-024**: The page MUST follow the page structure, decision log, and source citation conventions in `docs/contributing.md`, and `pwsh -File tools/validate-docs.ps1` MUST pass.

### Key Entities

- **Setting row**: one Agents > Settings entry (or one rule or category within it). Attributes: area, admin center name, path, options, Microsoft default, North Star value per stage (and per tier where it varies), reason, trade-off, deviation condition and approver, least-privileged role, license, status and verification date, source ids.
- **Template policy row**: one default or custom policy in a policy template. Attributes: name, prerequisite portal, prerequisite role, license, status, lowest risk tier that requires it, compensating control without Agent 365 or Microsoft 365 E7.
- **Action row**: one agent request state or registry action. Attributes: name, path, approver, role that applies it, preconditions, license, status, source ids.
- **Role row**: one Microsoft Entra role on the Agents pages. Attributes: permissions, holder, permanent or eligible, link to the identity baseline.
- **Registry review record**: one monthly review. Attributes: export date, fields recorded per agent, exact business unit, tag and catalog reconciliation results, ownership loss, follow-up and block dates where applicable, findings, owner.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of the entries Learn lists under Agents > Settings on the verification date (with each management rule and access category as its own row), every agent request state, exactly the ten FR-002 registry actions, and every agent management role appear in the baseline.
- **SC-002**: 100% of rows with a North Star value state exactly one value per stage (and per tier where it varies), with a reason, a trade-off, and a deviation condition with an approver.
- **SC-003**: 100% of the fifteen template policies (twelve default, three custom) name a prerequisite portal, a role, a license, a status, and the lowest risk tier that requires them or explicitly state none; 0 High-tier requirements rely only on preview, Frontier-only or unverified capabilities.
- **SC-004**: 100% of rows have a status, a verification date, a license, and a source id, and appear on the revalidation checklist. Every *Unverified* field identifies the sources checked, check date, tenant verification step, safe fallback and corresponding checklist item.
- **SC-005**: A platform owner can determine the Foundation and Production values, path, and role for every setting from the page alone, except for rows that link to a value set elsewhere.
- **SC-006**: A reviewer can run the monthly registry review from the page alone: every field to record and every reconciliation check is named.
- **SC-007**: 0 rows restate a value another North Star page owns.
- **SC-008**: The documentation validator passes with the new page, diagrams, sources, and links.

## Assumptions

- The audience works in a commercial Microsoft 365 tenant; government clouds are out of scope.
- The maturity stages are the ones section 10 defines; Agentic enterprise inherits the Scale value unless a row says otherwise.
- The license baseline is the control baseline's (Microsoft 365 E5 plus Microsoft 365 Copilot). Agent 365 or Microsoft 365 E7 isn't assumed, so every row that needs it names a fallback.
- The section 04 rules stand: the narrowest audience first, third-party agents never below Medium, the tier approver decides and an AI Administrator applies the decision, and no High-tier control relies only on a preview feature.
- The deviation approver split is the one the section 05 Copilot settings baseline states (AI council for capability, data flow, and security changes; platform owner for operational changes).
- Out of scope: the Tools registry, plugins, skills, MCP servers, and gateways (#25); Conditional Access and Privileged Identity Management policy contents (#28); Purview and Defender policy contents (#32, #33); SharePoint site controls beyond the template prerequisite (#30); Copilot Studio and Power Platform environment settings; Agent 365 developer tooling; government clouds.
- The proposed North Star values in issue #24 are the starting point; clarify confirms or changes them, and plan research may change a value only for a verified fact that differs, recorded with its reason and shown at analyze.
