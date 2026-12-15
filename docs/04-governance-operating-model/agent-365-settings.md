---
title: Microsoft Agent 365 settings baseline
section: 04-governance-operating-model
status: foundation
audience: [platform owner, security and compliance reviewer, AI council]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: Keeping stage values, prerequisites and fallback actions together lets administrators check a decision without losing its license or approval conditions.
---

# Microsoft Agent 365 settings baseline

## Summary

Start with the agent's [risk tier](./risk-tiers.md) and the program's [maturity stage](../10-roadmap-maturity/stage-criteria.md). Use **Agents > Settings** in the Microsoft 365 admin center to configure access and controls. Use **Agents > All agents** to review requests and act on registry entries [S-087], [S-082], [S-593]. A setting can make an action possible. It doesn't authorize the action or a wider audience.

## Purpose and audience

The platform owner selects the configuration for each rollout wave. The security and compliance reviewer verifies prerequisites and evidence. The AI council uses the decision record to distinguish who approved a change from who made it. The [agent and extension lifecycle](./agent-and-extension-lifecycle.md) remains the policy home.

## Key considerations

### Agent 365: reading the register

1. Find the **Key** in [Settings](#agent-365-settings) (S), [Policies](#agent-365-policies) (P), [Requests](#agent-365-requests) (Q), [Actions](#agent-365-actions) (A) or [Roles](#agent-365-roles) (R). **Path**, **Options** and **Microsoft default** describe the product, not the recommendation.
2. Read one stage column, then apply **Tier**. An explicit tier override takes precedence. A later stage never relaxes a tier requirement. *Same* repeats the immediately preceding stage. Agentic enterprise inherits Scale. Use the narrowest approved audience in the [wave plan](../07-adoption-change/adoption-strategy.md#adoption-strategy-wave-plan). Replace groups such as `<pilot-group>` only in the tenant's change record.
3. *Linked* means use the decision at the linked home. For Agent Builder sharing follow [Foundation enforcement](../10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement), then [maker enablement](../06-extensibility/maker-enablement.md#documented-enablers). Use [tier requirements](./risk-tiers.md#risk-tier-requirements) for approvers and recertification, and the [ownerless target](./agent-and-extension-lifecycle.md#lifecycle-ownerless-and-unmanaged-agents) for follow-up.
4. Look up the same key in [Rationale](#agent-365-rationale) for the reason, trade-off and conditions for a deviation. Check [Prerequisites](#agent-365-prerequisites) for a policy, [Decisions](#agent-365-decisions) for a request or action, and [Permissions](#agent-365-permissions) for a role. **Role** names the least-privileged executor, not the decision approver. If a required record is missing, hold the change.

### Agent 365: Settings

Use S01–S03 together with S04. The publisher switches govern catalog visibility and installation, not individual approval. Turning a category off hides its items in the Agent store, except that Microsoft items remain visible but can't be installed [S-087]. Check existing assignments separately.

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| S01 | Allow agents and plugins built by Microsoft | Agents > Settings > Agent and plugin access | On, Off | Not stated on Learn (2026-12-15) | On | Same | Same | Same | All; retain agent approvals | AI Administrator | Unverified (2026-12-15); Check: confirm publisher controls in the tenant plan; Fallback: hold new installations | Unverified (2026-12-15); Check: test store installation in the approved group; Fallback: defer rollout | [S-081], [S-087], [S-089] |
| S02 | Allow agents and plugins built by your organization | Agents > Settings > Agent and plugin access | On, Off | Not stated on Learn (2026-12-15) | On | Same | Same | Same | All; publish only within approved scope | AI Administrator | Unverified (2026-12-15); Check: confirm organization catalog entitlement; Fallback: pause publication | Unverified (2026-12-15); Check: test visibility inside and outside the audience; Fallback: withhold deployment | [S-081], [S-083], [S-087], [S-089] |
| S03 | Allow agents and plugins built by external publishers | Agents > Settings > Agent and plugin access | On, Off | Not stated on Learn (2026-12-15) | Off | Same | Same | Same | Medium or High only; vendor review required | AI Administrator | Unverified (2026-12-15); Check: confirm external catalog controls in the plan; Fallback: prohibit external rollout | Unverified (2026-12-15); Check: run the isolation test below; Fallback: keep Off and block unreviewed agents | [S-081], [S-083], [S-087], [S-089], [S-593] |
| S04 | User access | Agents > Settings > User access | All users, No users, Specific users or groups | All users | Specific users or groups: `<platform-test>` only, including designated maker testers | Specific users or groups: `<pilot-groups>` | Specific users or groups: approved [wave groups](../07-adoption-change/adoption-strategy.md#adoption-strategy-wave-plan) | All users unless an S03 exception is active; then Specific users or groups only | All; retain narrower agent assignments | AI Administrator | Unverified (2026-12-15); Check: confirm group targeting entitlement; Fallback: stop audience expansion | Unverified (2026-12-15); Check: test access across the group boundary; Fallback: hold the wave | [S-081], [S-087], [S-089], [S-265] |
| S05 | Sharing (Agent Builder only) | Agents > Settings > Sharing | All users, Specific users or groups, No users (still permits named recipients) | All users | [Linked: Foundation](../10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement) | [Linked: maker enablement](../06-extensibility/maker-enablement.md#documented-enablers) | Same | [Linked: maker enablement at Scale](../06-extensibility/maker-enablement.md#documented-enablers) | All; organization-wide sharing only | AI Administrator | Unverified (2026-12-15); Check: verify sharing policy entitlement; Fallback: defer broad sharing | Unverified (2026-12-15); Check: test a new organization-wide share; Fallback: review and remove unauthorized shares manually | [S-081], [S-087], [S-089], [S-265] |
| S06 | Security templates | Agents > Settings > Security templates | Microsoft default or custom template | Not stated on Learn (2026-12-15) | Select Microsoft's default for the agent type at activation | Same | Same | Same | All; complete setup before Medium or High publication. High also requires independent Entra controls. See [Policies](#agent-365-policies). | AI Administrator; specialists for setup | Agent 365 or Microsoft 365 E7 | Unverified (2026-12-15); Check: verify template availability and applied policies on a test activation; Fallback: use section 05 controls and monthly review, hold High | [S-081], [S-087], [S-088], [S-089] |
| S07 | Agent feedback sharing | Agents > Settings > Agent feedback sharing | No agents, Selected agents, All agents | Not stated on Learn (2026-12-15) | No agents | Selected agents: reviewed organization-built agents only | Same | Same | All; external recipients require a separate exception | AI Administrator | Unverified (2026-12-15); Check: verify feedback controls in the tenant plan; Fallback: withhold developer feedback | Unverified (2026-12-15); Check: verify recipients with synthetic feedback; Fallback: select No agents or hold rollout if not enforceable | [S-081], [S-087], [S-089] |
| S08 | Tags | Agents > Settings > Tags | Add, edit description, filter, delete; 50 per tenant | Not stated on Learn (2026-12-15) | Reserve 3 risk, 6 state and up to 41 ownership tags as below | Same | Same | Same | All; tags never authorize access | AI Administrator | Unverified (2026-12-15); Check: confirm tag management entitlement; Fallback: classify in the catalog | Unverified (2026-12-15); Check: test tag editing and counts; Fallback: reconcile against catalog fields without tags | [S-081], [S-087], [S-089] |
| S09 | Install Microsoft agents | Agents > Settings > Agent management rules | Install selected Microsoft agents for all users | Not stated on Learn (2026-12-15) | Don't run | Same | Same | Run once per new catalog approval for everyone, only if S04 permits everyone | All; no group-only approvals | AI Administrator | Agent 365 or Microsoft 365 E7 | Unverified (2026-12-15); Check: verify selected agents and tenant-wide audience; Fallback: deploy individually within scope | [S-081], [S-086], [S-087], [S-089] |
| S10 | Reassign ownerless agents created with Agent Builder to manager | Agents > Settings > Agent management rules | Transfer to the previous owner's Microsoft Entra ID manager | Not stated on Learn (2026-12-15) | Weekly: reassign ownerless Agent Builder agents with a confirmed manager | Same | Same | Same | All; Agent Builder only | AI Administrator | Agent 365 or Microsoft 365 E7 | Unverified (2026-12-15); Check: verify eligibility and manager in the affected list; Fallback: arrange manual ownership with the platform owner | [S-081], [S-086], [S-087], [S-089] |
| S11 | Block ownerless agents without usage | Agents > Settings > Agent management rules | Block matching agents in bulk | Not stated on Learn (2026-12-15) | Weekly: block unused agents still ownerless after 30 days as a backstop | Same | Same | Same | All; no usage evidence is not proof of inactivity | AI Administrator | Agent 365 or Microsoft 365 E7 | Unverified (2026-12-15); Check: compare candidates with loss dates and usage; Fallback: block unresolved cases individually on day 30 | [S-081], [S-082], [S-086], [S-087], [S-089] |
| S12 | Apply a template | Agents > Settings > Agent management rules > Add rule > Apply template | Existing template or custom configuration; all matches or subset | Not stated on Learn (2026-12-15) | Once after each template or tier change: apply S06 to affected existing agents with an agent identity | Same | Same | Same | All; exclude blueprints and AI teammates | AI Administrator | Agent 365 or Microsoft 365 E7 | Unverified (2026-12-15); Check: verify effective policies on a test identity after the run; Fallback: enforce directly and hold unprotected agents | [S-081], [S-087], [S-088], [S-089] |
| S13 | Reject agent publish requests older than a specified number of days | Agents > Settings > Agent management rules | Set age threshold in days and reject matches | Not stated on Learn (2026-12-15) | Weekly: review requests older than 30 days. Set N = 30 and run only if every match has a recorded tier rejection. | Same | Same | Same | All; age never authorizes rejection | AI Administrator | Agent 365 or Microsoft 365 E7 | Unverified (2026-12-15); Check: reconcile the entire batch with recorded decisions; Fallback: reject individually only on a recorded rejection | [S-081], [S-087], [S-089], [S-593] |

**S03–S04: external publishers.** After [vendor review](./risk-tiers.md#risk-tier-rules-for-preview-and-third-parties), prefer a documented per-agent route with S03 off. Neither individual management nor a Microsoft-only install request proves such an override [S-083], [S-593]. If there is no documented route:

1. In an isolated test, compare a vetted external agent with an unreviewed one. Show that `<exception-group>` can install and use the vetted agent but can neither install nor use the other, including an existing installation. Verify that other groups gain no external access. A group restriction alone doesn't filter publishers.
2. Before enabling S03 in production use, the AI council must verify the results and approve an [exception](./approvals-and-exceptions.md#exception-process) with owner, rationale, compensating controls and expiry. Without proof, keep S03 off. Limit S04 to approved groups even at Scale; never expand the current stage's audience for an exception.
3. The platform owner reviews installed external agents weekly. Block any without vendor review immediately. Turn S03 off if isolation fails or approval expires, and remove access that depended on the exception.

**S04–S05: Foundation test.** Confirm a designated maker inside `<platform-test>` can perform the approved test. Outside it, test both a licensed and an unlicensed maker: neither may open or create an agent. User access doesn't control Agent Builder creation independently [S-265]. Record the results and hold expansion on failure; follow [Foundation enforcement](../10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement). Sharing changes affect new shares only. Review existing and direct shares separately [S-265].

**S06–S07: protection and feedback.** Treat custom template scenarios as preview and Frontier-only (checked 2026-12-15); don't count on custom policies being supported [S-088]. S07 routes ratings and comments to developers. It changes neither who can rate an agent nor the agent's data access [S-087]. Sending feedback to an external developer needs vendor review and an AI council exception distinct from S03. [In-product feedback to Microsoft](../05-security-compliance-responsible-ai/control-baseline.md#control-baseline-default-settings) is a separate decision.

**S08: tag budget.** Use Low, Medium and High for risk; Draft, In review, Published, Deprecated, Blocked and Retired for state. Subtract any other retained tags from the 41 ownership slots. For 42 units, group units under their parent division and keep the exact business unit in the [catalog](../06-extensibility/publishing-and-catalog.md). Monthly, the platform owner compares user-applied tags with catalog records and corrects discrepancies. Remap affected agents and verify zero remaining uses before deleting a tag: deletion removes it everywhere [S-087].

**S09–S13: running the rules.** Start at the first licensed stage, subject to S09's Scale restriction. These are administrator review intervals, not assumed product schedules. Before each run, the AI Administrator reviews the affected list, eligibility, approved scope and recorded decisions. Skip a run if the affected set can't be verified. Confirm the result for each agent [S-087].

- **S09:** Obtain the platform owner's deployment approval within the tier decision. The rule installs for everyone, so don't use it while an S03 exception restricts S04 to groups. Without the rule, deploy approved agents individually to the authorized audience [S-086].
- **S10–S11:** At ownership loss the platform owner books the [day-30 follow-up](./agent-and-extension-lifecycle.md#lifecycle-ownerless-and-unmanaged-agents) and takes temporary responsibility for cases S10 can't transfer, including non-Agent Builder agents. Confirm permanent acceptance; temporary ownership never resets the clock. Without a permanent owner, manually block on day 30 **even with usage**. Don't wait for S11 or the next review. Delete unresolved cases 30 days after the actual block. Obtain platform owner approval for assignments, blocks and deletion; escalate unsupported actions [S-086].
- **S12:** A template edit affects new activations, not existing approvals [S-088]. The separate *Apply template* operation is one-time, not scheduled [S-087]. Verify enforcement rather than assuming a successful edit protected existing agents.
- **S13:** Exactly 30 days is outside the batch. If even one request lacks a recorded rejection, skip the bulk run. Apply recorded rejections individually and refer undecided requests to their [tier approvers](./risk-tiers.md#risk-tier-requirements). Don't change the High-tier decision time in business days.

Without Agent 365 or Microsoft 365 E7, the platform owner reviews **Agents > All agents** manually each month [S-082]. Use individual deployment, reassignment, blocking and request decisions instead of bulk actions. Keep the weekly request review and ownership deadlines. For S12 check [section 05 controls](../05-security-compliance-responsible-ai/control-baseline.md) individually; inventory review never substitutes for enforcement or permits High-tier publication.

### Agent 365: Policies

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

### Agent 365: Requests

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

### Agent 365: Actions

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

### Agent 365: Roles

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

### Agent 365: Rationale

| Key | Why | Trade-off | Deviate when | Deviation approver |
| --- | --- | --- | --- | --- |
| S01 | Makes approved Microsoft agents available without forced installation. | Visible items may still need restrictions. | A regulated boundary requires disabling Microsoft installs. | AI council |
| S02 | Gives staff a route to approved internal agents. | Publishers need oversight. | Internal publication controls fail and access must be suspended. | AI council |
| S03 | Prevents unreviewed external data flows by default. | Vetted partners wait for access. | A reviewed business need has no documented per-agent route and isolation is proven. | AI council |
| S04 | Limits exposure to the current rollout wave. | Group maintenance can delay onboarding. | A staffing change requires different members within the approved scope. | Platform owner; AI council for the S03 exception |
| S05 | [Maker enablement](../06-extensibility/maker-enablement.md#documented-enablers) and [Foundation](../10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement) own the decision. | See linked stage guidance. | Follow the applicable home. | Decided at the linked home |
| S06 | Applies a common protection baseline at activation. | Prerequisites can delay publication. | A stricter tier control is required; never waive the High publication gate. | AI council |
| S07 | Limits disclosure of comments while supporting internal improvement. | Some developers receive no ratings. | Vendor review justifies a named external recipient and a time-limited data flow. | AI council |
| S08 | Makes ownership and review queues searchable. | Parent labels hide unit-level detail. | A reorganization or the tag cap requires regrouping. | Platform owner |
| S09 | Installs only agents cleared for the whole tenant. | Smaller waves need individual deployments. | Support capacity requires delaying a broad install. | Platform owner |
| S10 | Routes ownership to someone who knows the work. | A manager may lack support capacity. | The manager can't accept ownership and a qualified replacement is available. | Platform owner |
| S11 | Catches unused agents missed at the deadline. | It won't catch active or temporarily owned cases. | A backlog warrants more frequent checks, never a later block. | Platform owner |
| S12 | Brings existing identities under changed protections. | Each change needs a separate run and verification. | A policy needs stricter direct enforcement rather than a bulk update. | AI council |
| S13 | Clears stale submissions without overruling approvers. | Mixed batches need individual handling. | A backlog calls for more frequent review, with the same threshold and decision evidence. | Platform owner |

### Agent 365: Prerequisites

| Key | Portal | Prerequisite role | Setup | Lowest tier | Fallback |
| --- | --- | --- | --- | --- | --- |

### Agent 365: Decisions

| Key | Preconditions | Decision approver | Effect |
| --- | --- | --- | --- |

### Agent 365: Permissions

| Key | Insights | Registry | Settings | Manage | Holder | Assignment |
| --- | --- | --- | --- | --- | --- | --- |

## Recommendations

Check **License** and **Status** before applying a value. Microsoft 365 includes basic registry actions. Conditions-based rules and policy templates require Microsoft Agent 365 or Microsoft 365 E7 [S-081]. An unavailable control isn't an Off setting. Verify the effective result with test accounts before broadening access.

Check permissions in the portal that enforces each policy. For example, an access package manager can use only resources already in the catalog [S-594]. Defining a custom security attribute and assigning its value require different permissions [S-595]. Don't infer those permissions from an agent management role [S-089].

Follow the [Copilot settings approval split](../05-security-compliance-responsible-ai/copilot-settings-baseline.md#copilot-settings-register-rules). The AI council approves changes to who can install external agents, data flows or tier security controls. The platform owner approves operational adjustments such as tag grouping, run timing or membership within an approved group scope. For a linked value, follow its home.

Record the owner, rationale, compensating controls, approval and expiry in the [exception record](../12-appendix/exception-template.md). A policy exception still requires the [exception process](./approvals-and-exceptions.md#exception-process). Keep makers separate from approvers. For urgent containment follow [incident response](../05-security-compliance-responsible-ai/incident-response.md#incident-containment-actions).

## Diagrams

See the [lifecycle states and approval gates](./agent-and-extension-lifecycle.md#diagrams) for the policy behind the controls.

## Security, governance, and measurement implications

- **Security:** Verify [Microsoft Entra access](../05-security-compliance-responsible-ai/identity-and-access.md) and remove excessive source permissions. Conditional Access for agents doesn't cover API-key calls [S-322]. Hold High-tier publication until licensing, Entra authentication and runtime enforcement of Conditional Access and access packages are proven. Manual inventory review can't enforce access.
- **Privacy and compliance:** Minimize personal data in feedback and exports. Apply [Microsoft Purview sensitivity labels and data loss prevention](../05-security-compliance-responsible-ai/data-protection.md). Retain approval and audit evidence within [retention and residency rules](../05-security-compliance-responsible-ai/compliance-and-privacy.md), not in this repository.
- **Monitoring:** Compare actual audiences with approved scope. Route drift and overdue ownership decisions to [governance reviews](./monitoring-and-improvement.md#governance-reviews) and unsafe output to the [responsible AI review](../05-security-compliance-responsible-ai/responsible-ai.md).

## Known limitations and status

Commercial cloud, checked 2026-12-15. *Not applicable* means the field has no product meaning. *Not stated on Learn (date)* means the default wasn't documented. Record the observed tenant value before changing it.

Date each availability claim. When sources are silent or disagree, mark only the affected **License** or **Status** field `Unverified (YYYY-MM-DD); Check: …; Fallback: …`. Cite the sources checked, specify the tenant test and safe alternative, and name the affected field in the key's [revalidation item](../12-appendix/revalidation-checklist.md). Never infer general availability from silence or rely solely on preview, Frontier-only or unverified controls at High.

## Deferred detail

- Deferred: Conditional Access policy contents and privileged role activation design ([issue #28](https://github.com/PerfectThymeTech/copilot-north-star/issues/28)) (deepen in [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md)).

## Related sections

- [Governance operating model overview](./index.md)
- [Approvals and exceptions](./approvals-and-exceptions.md)
- [Publishing and catalog](../06-extensibility/publishing-and-catalog.md)

## References

- [S-081] Microsoft Agent 365 service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent registry: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-083] Manage agents: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-copilot-agents-integrated-apps
- [S-086] Agent actions: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-087] Agent settings: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-088] Policy templates: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/policy-template
- [S-089] Agent management roles and permissions: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-roles-perms
- [S-095] Microsoft Entra built-in roles: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/permissions-reference
- [S-265] Share and manage agents built in Agent Builder: https://learn.microsoft.com/en-us/plugins/agent-builder-share-manage-agents
- [S-322] Conditional Access for Agents in Microsoft Entra: https://learn.microsoft.com/en-us/entra/identity/conditional-access/agent-id
- [S-593] Agent requests: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-requests
- [S-594] Create an access package in entitlement management: https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-access-package-create
- [S-595] Custom security attributes in Microsoft Entra ID: https://learn.microsoft.com/en-us/entra/fundamentals/custom-security-attributes-overview
