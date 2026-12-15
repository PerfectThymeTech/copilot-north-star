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

Start with the agent's [risk tier](./risk-tiers.md) and the program's [maturity stage](../10-roadmap-maturity/stage-criteria.md). Use **Agents > Settings** in the Microsoft 365 admin center to configure access and controls. Use **Agents > All agents** to review requests and act on registry entries [S-087], [S-082], [S-667]. A setting can make an action possible. It doesn't authorize the action or a wider audience.

## Purpose and audience

The platform owner selects the configuration for each rollout wave. The security and compliance reviewer verifies prerequisites and evidence. The AI council uses the decision record to distinguish who approved a change from who made it. The [agent and extension lifecycle](./agent-and-extension-lifecycle.md) remains the policy home.

## Key considerations

### Agent 365: reading the register

1. Find the **Key** in [Settings](#agent-365-settings) (S), [Policies](#agent-365-policies) (P), [Requests](#agent-365-requests) (Q), [Actions](#agent-365-actions) (A) or [Roles](#agent-365-roles) (R). **Path**, **Options** and **Microsoft default** describe the product, not the recommendation.
2. Read one stage column, then apply **Tier**. An explicit tier override takes precedence. A later stage never relaxes a tier requirement. *Same* repeats the immediately preceding stage. Agentic enterprise inherits Scale. Use the narrowest approved audience in the [wave plan](../07-adoption-change/adoption-strategy.md#adoption-strategy-wave-plan). Replace groups such as `<pilot-group>` only in the tenant's change record.
3. *Linked* means use the decision at the linked home. For Agent Builder sharing follow [Foundation enforcement](../10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement), then [maker enablement](../06-extensibility/maker-enablement.md#documented-enablers). Use [tier requirements](./risk-tiers.md#risk-tier-requirements) for approvers and recertification, and the [ownerless target](./agent-and-extension-lifecycle.md#lifecycle-ownerless-and-unmanaged-agents) for follow-up.
4. Look up the same key in [Rationale](#agent-365-rationale) for the reason, trade-off and conditions for a deviation. Check [Prerequisites](#agent-365-prerequisites) for a policy, [Decisions](#agent-365-decisions) for a request or action, and [Permissions](#agent-365-permissions) for a role. **Role** names the least-privileged executor, not the decision approver. If a required record is missing, hold the change.

### Agent 365: Settings

Both **Agent and plugin access** (S01–S03) and **User access** (S04) apply to agents and plugins [S-087]. The publisher switches control which items users can see and install. S04 sets the audience for each stage. For plugin-specific controls, see [issue #25](https://github.com/PerfectThymeTech/copilot-north-star/issues/25).

Enabling a publisher category doesn't approve individual items. Turning a category off hides its items in the Agent store, except that Microsoft items remain visible but can't be installed [S-087]. Check existing assignments separately.

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| S01 | Allow agents and plugins built by Microsoft | Agents > Settings > Agent and plugin access | On, Off | Not stated on Learn (2026-12-15) | On | Same | Same | Same | All; retain agent approvals | AI Administrator | Unverified (2026-12-15); Check: confirm publisher controls in the tenant plan; Fallback: hold new installations | Unverified (2026-12-15); Check: test store installation in the approved group; Fallback: defer rollout | [S-081], [S-087], [S-089] |
| S02 | Allow agents and plugins built by your organization | Agents > Settings > Agent and plugin access | On, Off | Not stated on Learn (2026-12-15) | On | Same | Same | Same | All; publish only within approved scope | AI Administrator | Unverified (2026-12-15); Check: confirm organization catalog entitlement; Fallback: pause publication | Unverified (2026-12-15); Check: test visibility inside and outside the audience; Fallback: withhold deployment | [S-081], [S-083], [S-087], [S-089] |
| S03 | Allow agents and plugins built by external publishers | Agents > Settings > Agent and plugin access | On, Off | Not stated on Learn (2026-12-15) | Off | Same | Same | Same | Medium or High only; vendor review required | AI Administrator | Unverified (2026-12-15); Check: confirm external catalog controls in the plan; Fallback: prohibit external rollout | Unverified (2026-12-15); Check: run the isolation test below; Fallback: keep Off and block unreviewed agents | [S-081], [S-083], [S-087], [S-089], [S-667] |
| S04 | User access | Agents > Settings > User access | All users, No users, Specific users or groups | All users | Specific users or groups: `<platform-test>` only, including designated maker testers | Specific users or groups: `<pilot-groups>` | Specific users or groups: approved [wave groups](../07-adoption-change/adoption-strategy.md#adoption-strategy-wave-plan) | All users unless an S03 exception is active; then Specific users or groups only | All; retain narrower agent assignments | AI Administrator | Unverified (2026-12-15); Check: confirm group targeting entitlement; Fallback: stop audience expansion | Unverified (2026-12-15); Check: test access across the group boundary; Fallback: hold the wave | [S-081], [S-087], [S-089], [S-265] |
| S05 | Sharing (Agent Builder only) | Agents > Settings > Sharing | All users, Specific users or groups, No users (still permits named recipients) | All users | [Linked: Foundation](../10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement) | [Linked: maker enablement](../06-extensibility/maker-enablement.md#documented-enablers) | Same | [Linked: maker enablement at Scale](../06-extensibility/maker-enablement.md#documented-enablers) | All; organization-wide sharing only | AI Administrator | Unverified (2026-12-15); Check: verify sharing policy entitlement; Fallback: defer broad sharing | Unverified (2026-12-15); Check: test a new organization-wide share; Fallback: review and remove unauthorized shares manually | [S-081], [S-087], [S-089], [S-265] |
| S06 | Security templates | Agents > Settings > Security templates (Templates in [S-088]) | Microsoft default or custom template | Not stated on Learn (2026-12-15) | Select Microsoft's default for the agent type at activation | Same | Same | Same | All; complete setup before Medium or High publication. High also requires independent Entra controls. See [Policies](#agent-365-policies). | AI Administrator; specialists for setup | Agent 365 or Microsoft 365 E7 | Unverified (2026-12-15); Check: verify template availability and applied policies on a test activation; Fallback: use section 05 controls and monthly review, hold High | [S-081], [S-087], [S-088], [S-089] |
| S07 | Agent feedback sharing | Agents > Settings > Agent feedback sharing | No agents, Selected agents, All agents | Not stated on Learn (2026-12-15) | No agents | Selected agents: reviewed organization-built agents only | Same | Same | All; external recipients require a separate exception | AI Administrator | Unverified (2026-12-15); Check: verify feedback controls in the tenant plan; Fallback: withhold developer feedback | Unverified (2026-12-15); Check: verify recipients with synthetic feedback; Fallback: select No agents or hold rollout if not enforceable | [S-081], [S-087], [S-089] |
| S08 | Tags | Agents > Settings > Tags | Add, edit description, filter, delete; 50 per tenant | Not stated on Learn (2026-12-15) | Reserve 3 risk, 6 state and up to 41 ownership tags as below | Same | Same | Same | All; tags never authorize access | AI Administrator | Unverified (2026-12-15); Check: confirm tag management entitlement; Fallback: classify in the catalog | Unverified (2026-12-15); Check: test tag editing and counts; Fallback: reconcile against catalog fields without tags | [S-081], [S-087], [S-089] |
| S09 | Install Microsoft agents | Agents > Settings > Agent management rules | Install selected Microsoft agents for all users | Not stated on Learn (2026-12-15) | Don't run | Same | Same | Run once per new catalog approval for everyone, only if S04 permits everyone | All; no group-only approvals | AI Administrator | Agent 365 or Microsoft 365 E7 | Unverified (2026-12-15); Check: verify selected agents and tenant-wide audience; Fallback: deploy individually within scope | [S-081], [S-086], [S-087], [S-089] |
| S10 | Reassign ownerless agents created with Agent Builder to manager | Agents > Settings > Agent management rules | Transfer to the previous owner's Microsoft Entra ID manager | Not stated on Learn (2026-12-15) | Weekly: reassign ownerless Agent Builder agents with a confirmed manager | Same | Same | Same | All; Agent Builder only | AI Administrator | Agent 365 or Microsoft 365 E7 | Unverified (2026-12-15); Check: verify eligibility and manager in the affected list; Fallback: arrange manual ownership with the platform owner | [S-081], [S-086], [S-087], [S-089] |
| S11 | Block ownerless agents without usage | Agents > Settings > Agent management rules | Block matching agents in bulk | Not stated on Learn (2026-12-15) | Weekly: block unused agents still ownerless after 30 days as a backstop | Same | Same | Same | All; no usage evidence is not proof of inactivity | AI Administrator | Agent 365 or Microsoft 365 E7 | Unverified (2026-12-15); Check: compare candidates with loss dates and usage; Fallback: block unresolved cases individually on day 30 | [S-081], [S-082], [S-086], [S-087], [S-089] |
| S12 | Apply a template | Agents > Settings > Agent management rules > Add rule > Apply template | Existing template or custom configuration; all matches or subset | Not stated on Learn (2026-12-15) | Once after each template or tier change: apply S06 to affected existing agents with an agent identity | Same | Same | Same | All; exclude blueprints and AI teammates | AI Administrator | Agent 365 or Microsoft 365 E7 | Unverified (2026-12-15); Check: verify effective policies on a test identity after the run; Fallback: enforce directly and hold unprotected agents | [S-081], [S-087], [S-088], [S-089] |
| S13 | Reject agent publish requests older than a specified number of days | Agents > Settings > Agent management rules | Set age threshold in days and reject matches | Not stated on Learn (2026-12-15) | Weekly: review requests older than 30 days. Set N = 30 and run only if every match has a recorded tier rejection. | Same | Same | Same | All; age never authorizes rejection | AI Administrator | Agent 365 or Microsoft 365 E7 | Unverified (2026-12-15); Check: reconcile the entire batch with recorded decisions; Fallback: reject individually only on a recorded rejection | [S-081], [S-087], [S-089], [S-667] |

**S03–S04: external publishers.** After [vendor review](./risk-tiers.md#risk-tier-rules-for-preview-and-third-parties), prefer a documented per-agent route with S03 off. Neither individual management nor a Microsoft-only install request proves such an override [S-083], [S-667]. If there is no documented route:

1. In an isolated test, compare a vetted external agent with an unreviewed one. Show that `<exception-group>` can install and use the vetted agent but can neither install nor use the other, including an existing installation. Verify that other groups gain no external access. A group restriction alone doesn't filter publishers.
2. Before enabling S03 in production use, the AI council must verify the results and approve an [exception](./approvals-and-exceptions.md#exception-process) with owner, rationale, compensating controls and expiry. Without proof, keep S03 off. Limit S04 to approved groups even at Scale; never expand the current stage's audience for an exception.
3. The platform owner reviews installed external agents weekly. Block any without vendor review immediately. Turn S03 off if isolation fails or approval expires, and remove access that depended on the exception.

**S04–S05: Foundation test.** Confirm a designated maker inside `<platform-test>` can perform the approved test. Outside it, test both a licensed and an unlicensed maker: neither may open or create an agent. User access doesn't control Agent Builder creation independently [S-265]. Record the results and hold expansion on failure; follow [Foundation enforcement](../10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement). Sharing changes affect new shares only. Review existing and direct shares separately [S-265].

**S06–S07: protection and feedback.** Treat custom template scenarios as preview and Frontier-only (checked 2026-12-15); don't count on custom policies being supported [S-088]. S07 routes ratings and comments to developers. It changes neither who can rate an agent nor the agent's data access [S-087]. Sending feedback to an external developer needs vendor review and an AI council exception distinct from S03. [In-product feedback to Microsoft](../05-security-compliance-responsible-ai/control-baseline.md#control-baseline-default-settings) is a separate decision.

**S08: tag budget.** Use Low, Medium and High for risk; Draft, In review, Published, Deprecated, Blocked and Retired for state. Subtract any other retained tags from the 41 ownership slots. For 42 units, group units under their parent division and keep the exact business unit in the [catalog](../06-extensibility/publishing-and-catalog.md). Monthly, the platform owner compares user-applied tags with catalog records and corrects discrepancies. Remap affected agents and verify zero remaining uses before deleting a tag: deletion removes it everywhere [S-087].

**S09–S13: running the rules.** Start at the first licensed stage, subject to S09's Scale restriction. These are administrator review intervals, not assumed product schedules. Before each run, the AI Administrator reviews the affected list, eligibility, approved scope and recorded decisions. Skip a run if the affected set can't be verified. Confirm the result for each agent [S-087].

- **S09:** Obtain the platform owner's deployment approval within the tier decision. The rule installs for everyone, so don't use it while an S03 exception restricts S04 to groups. Without the rule, deploy approved agents individually to the authorized audience [S-086].
- **S10–S11:** Follow the [ownerless procedure](#agent-365-ownerless-agents). Weekly rules don't replace the day-30 intervention.
- **S12:** A template edit affects new activations, not existing approvals [S-088]. The separate *Apply template* operation is one-time, not scheduled [S-087]. Compare the run results with the eligible identities. For each affected agent, check the effective policies in the service portals and repeat the runtime tests below. Record failures and exclusions, verify controls manually and hold or block agents with protection gaps. A completed run isn't proof of enforcement.
- **S13:** Exactly 30 days is outside the batch. If even one request lacks a recorded rejection, skip the bulk run. Apply recorded rejections individually and refer undecided requests to their [tier approvers](./risk-tiers.md#risk-tier-requirements). Don't change the High-tier decision time in business days.

Without Agent 365 or Microsoft 365 E7, the platform owner reviews **Agents > All agents** manually each month [S-082]. Use individual deployment, reassignment, blocking and request decisions instead of bulk actions. Keep the weekly request review and ownership deadlines. For S12 check [section 05 controls](../05-security-compliance-responsible-ai/control-baseline.md) individually; inventory review never substitutes for enforcement or permits High-tier publication.

### Agent 365: Policies

**S06** means **Agents > Settings > Security templates** (*Templates* in [S-088]). The AI Administrator selects Microsoft's default at activation for Low, Medium and High. Use the default for all agents except AI teammates, which have a separate Frontier-only default (preview, 2026-12-15) [S-087], [S-088]. P01–P12 are locked inclusions, not switches. **Role** below identifies the specialist for the [prerequisite](#agent-365-prerequisites), not the template operator.

**Low** is the first tier covered by the default. **Before Medium or High publication**, the security and compliance reviewer must confirm all twelve setup steps against the agent's actual resources. Record the scope, test result and evidence for each key. Don't count unsupported traffic as protected. Without Agent 365 or Microsoft 365 E7, use each key's fallback at every tier: monthly manual registry review plus the linked section 05 safeguard. Verify equivalent protection before Medium publication. **Hold High**.

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| P01 | Purview audit enabled | S06 > Default | Locked | Automatic for Agent 365 instances | Verify an agent audit event | Same | Same | Same | All | View-Only Audit Logs | Microsoft 365 audit; Agent 365 or E7 for template | Unverified (2026-12-15); Check: find a test interaction in Audit; Fallback: restrict use until logged | [S-088], [S-081], [S-670], [S-488] |
| P02 | Detect sensitive information (DSPM) in AI interaction | S06 > Default | Locked | Automatic classification for Agent 365 instances | Verify sensitive-data detection | Same | Same | Same | All | Purview Data Security AI Viewer | Agent 365 or E7 | Unverified (2026-12-15); Check: confirm a synthetic match in DSPM; Fallback: exclude sensitive sources | [S-088], [S-081], [S-670], [S-449] |
| P03 | Purview AI compliance assessment | S06 > Default | Locked | Agent 365 instances included automatically | Verify assessment coverage | Same | Same | Same | All | Compliance Manager Reader | Agent 365 or E7 | Unverified (2026-12-15); Check: confirm agent scope in the AI assessment; Fallback: assess gaps manually | [S-088], [S-081], [S-670], [S-671] |
| P04 | Identity protection | S06 > Default | Locked | Included | Monitor agent identity risk | Same | Same | Same | All | Security Reader | E7 or Agent 365 with Entra ID P2 or Microsoft 365 E5 | Risky agents report: preview (2026-12-15) | [S-088], [S-527] |
| P05 | Network visibility | S06 > Default | Locked | Included | Verify visibility of external destinations or deny unverified paths | Same | Same | Same | All | Global Secure Access Administrator | Unverified (2026-12-15); Check: confirm entitlement for the actual agent type and traffic path; Fallback: deny unmonitored connections | Unverified (2026-12-15); Check: match a test call to an observed destination on a supported path; Fallback: restrict outbound access or hold publication | [S-088], [S-081], [S-672], [S-095] |
| P06 | Lifecycle management for agents | S06 > Default | Locked | Included | Require sponsor reconfirmation | Same | Same | Same | All | Lifecycle Workflows Administrator | E7 or Agent 365 with Entra P1 or Microsoft 365 E3 | Agent ID lifecycle policies: preview (2026-12-15) | [S-088], [S-245], [S-641] |
| P07 | Agent access insights | S06 > Default | Locked | Included; report manual | Review agent access to sites | Same | Same | Same | All | SharePoint Administrator | Agent 365 or E7 plus tenant Microsoft 365 Copilot license | Unverified (2026-12-15); Check: generate an agent access report; Fallback: review site access with owners | [S-088], [S-086], [S-081] |
| P08 | Restrict external sharing of sites and its content | S06 > Default | Locked | Included; site setup manual | Restrict external sharing on in-scope sites | Same | Same | Same | All | SharePoint Administrator | Agent 365 or E7 plus tenant Microsoft 365 Copilot license | Unverified (2026-12-15); Check: verify denied external sharing and restricted discovery separately; Fallback: exclude exposed sites | [S-088], [S-086], [S-081] |
| P09 | Access control for sites and OneDrive | S06 > Default | Locked | Included | Limit access to approved identities | Same | Same | Same | All | SharePoint Administrator | Agent 365 or E7 plus tenant Microsoft 365 Copilot license | Unverified (2026-12-15); Check: test an excluded identity on a direct link; Fallback: remove broad grants | [S-088], [S-086], [S-081] |
| P10 | Content permissions insights | S06 > Default | Locked | Included; report manual | Review effective content permissions | Same | Same | Same | All | SharePoint Administrator | Agent 365 or E7 plus tenant Microsoft 365 Copilot license | Unverified (2026-12-15); Check: find a known grant in the report; Fallback: inspect permissions directly | [S-088], [S-086], [S-081] |
| P11 | AI real time protection and investigation | S06 > Default | Locked | Included | Verify runtime blocking on covered tools | Same | Same | Same | All | Security Administrator | Agent 365 or E7 | Template protection: preview (2026-12-15); Agent 365 tooling servers GA, Copilot Studio and Foundry preview | [S-088], [S-086], [S-081], [S-227], [S-673] |
| P12 | Advanced hunting | S06 > Default | Locked | Included | Verify agent events are searchable | Same | Same | Same | All | Security Reader | Agent 365 or E7 | Agent investigation: public preview (2026-12-15) | [S-088], [S-081], [S-526], [S-601] |
| P13 | Conditional access | S06 > Add a New Template; Microsoft Entra > Conditional Access | Existing agent policy | Not in default template | Enforce directly in Entra for High | Same | Same | Same | High; no template addition at Low or Medium | Conditional Access Administrator | E7 or Agent 365 with at least Entra P1 or Microsoft 365 E3 | Unverified (2026-12-15); Check: confirm supported scope and an enforced denial for the agent; Fallback: hold High | [S-088], [S-322], [S-095] |
| P14 | Access packages | S06 > Add a New Template; Microsoft Entra > ID Governance > Entitlement management | Existing agent access package | Not in default template | Assign approved access directly in Entra for High | Same | Same | Same | High; no template addition at Low or Medium | Access package manager in existing catalog | E7 or Agent 365 with at least Entra P1 or Microsoft 365 E3 | Unverified (2026-12-15); Check: verify agent assignment and effective removal of access; Fallback: hold High | [S-088], [S-086], [S-093], [S-668], [S-641] |
| P15 | Custom security attribute | S06 > Add a New Template; Microsoft Entra > Custom security attributes | Existing attribute and value | Not in default template | Leave unassigned | Same | Same | Same | None required | Attribute Assignment Administrator | Agent 365 or E7 for template | Unverified (2026-12-15); Check: confirm agent support and scoped assignment in a test tenant; Fallback: keep explicit identity scope | [S-088], [S-081], [S-669] |

**High publication check.** Keep the default and enforce P13 and P14 directly in Microsoft Entra. The security and compliance reviewer must verify all four conditions before publication, even in a licensed tenant:

1. **Licenses.** Check every required service and the agent type, not just the template entitlement. E7 covers the Entra plans. Standalone Agent 365 with Entra P1 meets P13 and P14, but not P04 without P2 or Microsoft 365 E5. Check the tenant Copilot license separately for P07–P10 [S-322], [S-093], [S-527], [S-088].
2. **Authentication.** With the developer, confirm the running agent uses its own Entra identity on each protected path. An assigned policy may have no effect otherwise [S-088]. API-key calls aren't covered by Conditional Access [S-322].
3. **Direct Entra runtime tests.** For P13 show an allowed request and a denied request under the enforced policy, not just report-only results. For P14 show access to the approved resource, denial outside the package and loss of access after removing the test assignment.
4. **Default policy safeguards.** For each preview, Frontier-only or unverified default prerequisite, verify a supported safeguard that addresses the same requirement for the actual agent, resources and paths. Use the checks below. If the scope or equivalence can't be verified, hold publication.

**Licensed High: independent safeguards and evidence.** These checks are separate from the monthly registry review. Record the identity, resource, time and result for each control test.

- **P01–P03 (Purview):** For P01, use [supported source audit](../05-security-compliance-responsible-ai/compliance-and-privacy.md) and find the same test action with the expected identity and time. For P02, use [supported labels and DLP](../05-security-compliance-responsible-ai/data-protection.md) on the actual data path and verify detection and denial on a synthetic sensitive item; if the required detection is not visible, hold. For P03, use a [documented compliance assessment](../05-security-compliance-responsible-ai/compliance-and-privacy.md) that covers the agent, and attach evidence that required controls passed and gaps were closed.
- **P04 (identity risk):** [S-527] documents a preview report. No supported equivalent for agent-risk detection is verified here. Hold High until a supported control can demonstrate detection for the required agent identity signals. Passing P13 doesn't prove identity-risk detection.
- **P05 (network visibility):** Apply the [P05 coverage check](#agent-365-prerequisites); prove approved external destinations are observable or that unverified paths have been excluded and are unreachable.
- **P06 (lifecycle):** Use a [manual sponsor check and source-access revocation](../05-security-compliance-responsible-ai/agent-and-extension-security.md#agent-identities-with-microsoft-entra-agent-id) independent of the preview workflow. Simulate losing a test sponsor; show a tracked reassignment or a block, and verify denial on source paths when blocked.
- **P07–P10 (SharePoint and OneDrive):** Use supported [site access, sharing and permissions controls](../05-security-compliance-responsible-ai/oversharing-remediation.md). For P07, corroborate a test read in supported source audit and reconcile accessed sites to approved scope. For P08, show an external share denied and test excluded discovery separately. For P09, verify allowed and denied direct access. For P10, reconcile effective permissions with site owners and find a known test grant. Missing coverage isn't proof of no access.
- **P11 (runtime protection):** Verify an enforced block for each required tool on the documented GA Defender route for Agent 365 tooling servers [S-227], or prove that a supported [tool restriction](../05-security-compliance-responsible-ai/agent-and-extension-security.md#plugin-mcp-server-and-tool-controls) makes the unsafe action unreachable. Hold if a required path can only be protected by preview blocking.
- **P12 (investigation):** [S-526] documents preview agent hunting. No supported equivalent for the required agent investigation coverage is verified here. Hold High until supported evidence can trace a test event to the agent identity, action and affected resource across the required paths. A successful query against general hunting tables doesn't prove agent coverage.

**Hold High if any required evidence is missing**, even after a manual review. Independent safeguards, a template assignment and the P13/P14 runtime tests don't substitute for one another.

**Custom templates.** [S-088] describes the picker but also says AI template scenarios are preview, Frontier-only and custom policies aren't supported yet (2026-12-15). This restriction concerns the template route, not the status of each direct Entra control. At [revalidation](../12-appendix/revalidation-checklist.md), once Microsoft confirms general availability for the agent type and both additions, move P13 and P14 into a High custom template retaining the locked defaults. Create the policies in Entra first. Retest enforcement before retiring any direct configuration. Leave P15 out.

### Agent 365: Requests

Open **Agents > All agents > Requests**. Match the entry, publisher, version and requested audience to the review record. In [Decisions](#agent-365-decisions), **tier approver** means the authority in [risk tier requirements](./risk-tiers.md#risk-tier-requirements), including the security and compliance review before the AI council decides High cases. Record the decision, evidence, scope, approver and date. A separate AI Administrator acts on that record, never on the request alone. Keep the audience within S04 at every stage.

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Q01 | Pending review | Requests > agent | Publish to store, Reject submission | Not applicable | Apply the recorded submission decision | Same | Same | Same | All | AI Administrator | Microsoft 365 for publication and approval; S06 separate | Unverified (2026-12-15); Check: open a test submission; Fallback: keep unpublished | [S-667], [S-081], [S-089] |
| Q02 | Pending update | Requests > agent | Update in store, reject submission | Not applicable | Require a new decision on the version | Same | Same | Same | All | AI Administrator | Unverified (2026-12-15); Check: verify update entitlement; Fallback: withhold update | Unverified (2026-12-15); Check: confirm update controls; Fallback: retain only a safe prior version | [S-667], [S-081], [S-089] |
| Q03 | Pending activate | Requests > agent | Activate, reject | Not applicable | Activate only for the approved creators | Same | Same | Same | All | AI Administrator | Unverified (2026-12-15); Check: verify activation and instance licenses; Fallback: withhold activation | Unverified (2026-12-15); Check: test creator scope; Fallback: keep inactive | [S-667], [S-086], [S-081], [S-089] |
| Q04 | Allow user to install | Requests > agent > Requests | Approve, Reject | Not applicable | Require fresh review before unblocking a Microsoft-built agent | Same | Same | Same | All; Microsoft only | AI Administrator | Microsoft 365 for approval; check usage separately | Unverified (2026-12-15); Check: verify the requester and available actions; Fallback: keep blocked | [S-667], [S-081], [S-089] |

### Agent 365: Actions

Paths start at **Agents > All agents**. Confirm that the selected publisher record offers the action. A user-shared copy and an organization-published copy can coexist; changing one doesn't change the other [S-082]. Check the result in each affected host with an in-scope and an excluded account. Record the executor, time, observed result and outstanding work. If an action fails or is unavailable, escalate to the platform owner and service administrator. Don't mark it complete or widen access to make it work.

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A01 | Publish | Requests > Publish to store | Publish audience, optional deployment | Not applicable | Publish only to the approved audience without preinstall | Same | Same | Same | All | AI Administrator | Microsoft 365; S06 separate | Unverified (2026-12-15); Check: verify store visibility; Fallback: withhold release | [S-667], [S-082], [S-081] |
| A02 | Deploy (Install) | Registry > Available > Install | Everyone, users or groups | Not applicable | Preinstall only for approved deployment targets | Same | Same | Same | All | AI Administrator | Microsoft 365 | Unverified (2026-12-15); Check: verify host installation; Fallback: leave undeployed | [S-086], [S-081] |
| A03 | Block | Registry > agent > Block | Organization-wide block | Not applicable | Block the affected entry on approval or immediately in an incident | Same | Same | Same | All | AI Administrator | Microsoft 365 | Unverified (2026-12-15); Check: verify denial per host; Fallback: contain at source | [S-086], [S-081] |
| A04 | Unblock | Registry > agent > Unblock | Lift organization-wide block | Not applicable | Keep blocked until fresh tier approval | Same | Same | Same | All | AI Administrator | Unverified (2026-12-15); Check: confirm unblock entitlement; Fallback: keep blocked | Unverified (2026-12-15); Check: verify effective audience on a test entry; Fallback: retain block | [S-086], [S-081] |
| A05 | Delete | Registry > agent > Delete | Delete where supported | Not applicable | Delete after the applicable waiting period | Same | Same | Same | All | AI Administrator | Microsoft 365 | Unverified (2026-12-15); Check: confirm deletion type and retention; Fallback: maintain containment | [S-082], [S-086], [S-081] |
| A06 | Restore | Deleted > agent > Restore agent | Restore during retention | Not applicable | Restore only after fresh tier approval | Same | Same | Same | All | AI Administrator | Unverified (2026-12-15); Check: confirm restore entitlement; Fallback: keep unavailable | Unverified (2026-12-15); Check: verify recovery eligibility; Fallback: require new submission if unrecoverable | [S-086], [S-081] |
| A07 | Approve | Requests > agent | State-specific approval (Q01–Q04) | Not applicable | Apply only the recorded tier approval | Same | Same | Same | All | AI Administrator | Microsoft 365 for approval; check Q02–Q03 separately | Unverified (2026-12-15); Check: confirm workflow and scope; Fallback: leave pending | [S-667], [S-081] |
| A08 | Reject | Requests > agent | Reject submission, Reject | Not applicable | Require a recorded tier rejection per request | Same | Same | Same | All | AI Administrator | Unverified (2026-12-15); Check: confirm individual rejection rights; Fallback: withhold release and escalate | Unverified (2026-12-15); Check: verify rejection state; Fallback: track unresolved requests | [S-667], [S-081], [S-087] |
| A09 | Assign new owner | Registry > agent > Assign new owner | Individual in the organization | Not applicable | Assign a named, accountable successor | Same | Same | Same | All | AI Administrator | Microsoft 365 | Unverified (2026-12-15); Check: confirm transfer and acceptance; Fallback: track manual cover and block on deadline | [S-086], [S-081] |
| A10 | Pin | … > Manage pinned agents > Pin agent | All deployed users or a subset, priority | Not applicable | Pin only for the approved deployed audience | Same | Same | Same | All | AI Administrator | Microsoft 365 | Unverified (2026-12-15); Check: verify visibility after propagation; Fallback: leave unpinned | [S-082], [S-081] |

### Agent 365: Roles

Use the [permissions matrix](#agent-365-permissions) to choose a holder. **Path** is where the person works, **Role** is the executor for that work, and **Options** describes assignment, not a switch in Agents. R01–R09 follow [S-089] in order. R10 onward are separate specialist permissions, not additional Agents roles.

Make read and write access eligible through Microsoft Entra Privileged Identity Management (PIM), not permanent. Activate AI Reader for each review and AI Administrator only for an authorized change by a non-maker. PIM requires Entra ID P2, Entra ID Governance, Entra Suite or Microsoft 365 E7, not standalone Agent 365 [S-641]. **PIM** in License refers to activation, not the underlying service. Check the action or policy license separately. For service roles, verify eligible group membership actually confers and removes the scoped access; don't assume direct PIM support. Without activation licensing use the [section 05 quarterly manual assignment review](../05-security-compliance-responsible-ai/identity-and-access.md#least-privileged-administrative-roles), grant only for the task and verify removal. Policy design belongs to [issue #28](https://github.com/PerfectThymeTech/copilot-north-star/issues/28).

| Key | Name | Path | Options | Microsoft default | Foundation | Controlled pilot | Production | Scale | Tier | Role | License | Status | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| R01 | Global Administrator | Agents | Tenant-wide management | Not applicable | No routine assignment | Same | Same | Same | All | Global Administrator | PIM | Unverified (2026-12-15); Check: review emergency access records; Fallback: use R02 for routine work | [S-089], [S-641] |
| R02 | AI Administrator | Agents | Read and manage | Not applicable | Activate for approved work only | Same | Same | Same | All | AI Administrator | PIM | Unverified (2026-12-15); Check: test an approved change and removal; Fallback: suspend writes | [S-089], [S-641] |
| R03 | Global Reader | Agents | Tenant-wide read | Not applicable | Don't assign for agent reviews | Same | Same | Same | All | Global Reader | PIM | Unverified (2026-12-15); Check: verify read-only scope; Fallback: use R04 | [S-089], [S-641] |
| R04 | AI Reader | Agents | Read only | Not applicable | Activate per review | Same | Same | Same | All | AI Reader | PIM | Unverified (2026-12-15); Check: verify read access and denied writes; Fallback: supervised evidence review | [S-089], [S-641] |
| R05 | Security Administrator | Agents; Entra; Defender | View Agents, service administration | Not applicable | Activate for P04 remediation and P11 setup only | Same | Same | Same | All | Security Administrator | PIM + P04 or P11 as applicable | Unverified (2026-12-15); Check: confirm service scope and no Agents writes; Fallback: hold change | [S-089], [S-527], [S-673], [S-641] |
| R06 | Security Reader | Agents; Entra; Defender | View | Not applicable | Activate for P04 and P12 investigation | Same | Same | Same | All | Security Reader | PIM + applicable P04 or P12 license | Unverified (2026-12-15); Check: verify report and query access; Fallback: request scoped evidence | [S-089], [S-527], [S-601], [S-641] |
| R07 | Reports Reader | Agents | View | Not applicable | Don't grant for registry review | Same | Same | Same | All | Reports Reader | PIM | Unverified (2026-12-15); Check: verify reporting scope; Fallback: restrict to approved reports | [S-089], [S-641] |
| R08 | User Experience Success Manager | Agents | View | Not applicable | Don't grant for registry review | Same | Same | Same | All | User Experience Success Manager | PIM | Unverified (2026-12-15); Check: confirm visible data; Fallback: share aggregates only | [S-089], [S-641] |
| R09 | User Account Administrator | Agents | Insights only | Not applicable | Don't grant for agent operations | Same | Same | Same | All | User Account Administrator | PIM | Unverified (2026-12-15); Check: verify registry denial; Fallback: refer review to R04 | [S-089], [S-641] |
| R10 | View-Only Audit Logs | Purview > Audit | Search | Not applicable | Limit to P01 evidence | Same | Same | Same | All | View-Only Audit Logs | PIM + P01 | Unverified (2026-12-15); Check: verify scoped search; Fallback: request audit evidence | [S-488], [S-641] |
| R11 | Purview Data Security AI Viewer | Purview > DSPM | View AI data security | Not applicable | Limit to P02 verification | Same | Same | Same | All | Purview Data Security AI Viewer | PIM + P02 | Unverified (2026-12-15); Check: verify view-only metrics; Fallback: exclude sensitive sources | [S-449], [S-641] |
| R12 | Compliance Manager Reader | Purview > Compliance Manager | Read assessments | Not applicable | Limit to P03 verification | Same | Same | Same | All | Compliance Manager Reader | PIM + P03 | Unverified (2026-12-15); Check: verify assessment access; Fallback: request assessment evidence | [S-671], [S-641] |
| R13 | Global Secure Access Administrator | Entra > Global Secure Access | Network administration | Not applicable | Limit to P05 setup | Same | Same | Same | All | Global Secure Access Administrator | PIM + check P05 | Unverified (2026-12-15); Check: confirm forwarding scope; Fallback: deny unmonitored traffic | [S-095], [S-672], [S-641] |
| R14 | Lifecycle Workflows Administrator | Entra > Lifecycle Workflows | Lifecycle administration | Not applicable | Limit to P06 setup | Same | Same | Same | All | Lifecycle Workflows Administrator | PIM + P06 | Unverified (2026-12-15); Check: test scoped policy access; Fallback: manual sponsor review | [S-245], [S-641] |
| R15 | SharePoint Administrator | SharePoint admin center | Reports and site controls | Not applicable | Activate for P07–P10 setup | Same | Same | Same | All | SharePoint Administrator | PIM + P07–P10 | Unverified (2026-12-15); Check: verify report and site actions; Fallback: exclude unchecked sites | [S-088], [S-095], [S-641] |
| R16 | Conditional Access Administrator | Entra > Conditional Access | Policy administration | Not applicable | Activate for P13 enforcement | Same | Same | Same | High | Conditional Access Administrator | PIM + P13 | Unverified (2026-12-15); Check: verify agent targeting rights; Fallback: hold High | [S-095], [S-322], [S-641] |
| R17 | Access package manager | Entra > Entitlement management | Existing catalog resources | Not applicable | Scope P14 to one catalog | Same | Same | Same | High | Access package manager | PIM + P14 | Unverified (2026-12-15); Check: verify catalog boundary; Fallback: hold assignment | [S-668], [S-641] |
| R18 | Identity Governance Administrator | Entra > ID Governance | Tenant governance | Not applicable | Reserve for P14 work beyond catalog delegation | Same | Same | Same | High | Identity Governance Administrator | PIM + P14 | Unverified (2026-12-15); Check: verify policy rights; Fallback: hold High | [S-668], [S-086], [S-088], [S-641] |
| R19 | Attribute Definition Administrator | Entra > Custom security attributes | Define sets and attributes | Not applicable | No assignment without P15 exception | Same | Same | Same | None required | Attribute Definition Administrator | PIM + P15 for templates | Unverified (2026-12-15); Check: verify definition scope; Fallback: omit P15 | [S-669], [S-641] |
| R20 | Attribute Assignment Administrator | Entra > Custom security attributes | Assign values | Not applicable | No assignment without P15 exception | Same | Same | Same | None required | Attribute Assignment Administrator | PIM + P15 for templates | Unverified (2026-12-15); Check: test set-scoped rights; Fallback: omit P15 | [S-088], [S-669], [S-641] |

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
| P01 | Ties actions to an agent for investigations. | Audit access needs oversight. | A regulator requires additional audit evidence. | AI council |
| P02 | Surfaces sensitive data in interactions. | Reviewers must triage false positives. | Regulated data requires stricter source exclusions. | AI council |
| P03 | Exposes gaps before launch. | Owners must document remediation. | A jurisdiction requires an additional assessment. | AI council |
| P04 | Flags suspicious use of an identity. | Risk signals need investigation. | A critical identity needs tighter monitoring. | AI council |
| P05 | Reveals unexpected external destinations. | Unobservable integrations lose access. | A workload needs a separately monitored network path. | AI council |
| P06 | Keeps a sponsor accountable for access. | Sponsors must reconfirm continuing need. | A short engagement requires earlier review. | AI council |
| P07 | Shows which sites agents actually use. | Reports need site-owner review. | Sensitive sites need more frequent reports. | Platform owner |
| P08 | Reduces disclosure outside the tenant. | Partner collaboration is harder. | Approved partner work requires a separately controlled site. | AI council |
| P09 | Prevents broad grants from exposing files. | Access changes need group maintenance. | A restricted project needs a narrower group. | AI council |
| P10 | Finds excess permissions even before first use. | Owners must inspect and correct grants. | A migration requires additional report runs. | Platform owner |
| P11 | Stops unsafe tool actions during execution. | Legitimate calls may be interrupted. | An unsupported tool needs independently enforced restrictions. | AI council |
| P12 | Lets investigators correlate activity across services. | Queries require scoped access to telemetry. | A regulated workload needs a separate investigation boundary. | AI council |
| P13 | Enforces access conditions independently of template availability. | Each protected path needs an Entra identity test. | A lower tier needs equivalent protection for a sensitive resource. | AI council |
| P14 | Limits standing access to approved resource roles. | Catalog owners must maintain package contents. | A lower tier needs the same governed access lifecycle. | AI council |
| P15 | Explicit identity scope avoids dependence on unmaintained metadata. | More identities must be scoped individually. | A supported policy needs an authoritative attribute with a named steward. | AI council |
| Q01 | Ties publication to reviewed evidence. | Incomplete submissions wait. | A wave needs earlier review without skipping approval. | Platform owner |
| Q02 | Catches new permissions before an update. | Users may stay on the previous release. | An urgent fix needs expedited tier review. | Platform owner |
| Q03 | Limits who can create instances. | New creators must wait. | A new business unit needs a separate activation cohort. | AI council |
| Q04 | Prevents a personal request lifting a tenant restriction unnoticed. | Legitimate installs can be delayed. | A stricter policy excludes the agent entirely. | AI council |
| A01 | Makes discovery possible without forcing deployment. | Users must install it themselves. | Preinstallation has separate A02 approval. | Platform owner |
| A02 | Targets users who need the agent. | Deployment groups need maintenance. | A smaller group must go first within scope. | Platform owner |
| A03 | Contains unsafe use quickly. | A block disrupts all affected users. | An uncovered host needs additional containment. | AI council |
| A04 | Prevents reintroducing the original exposure. | Service recovery takes longer. | A host needs extra tests before release. | AI council |
| A05 | Preserves the agreed migration or recovery period. | Blocked records remain in inventory. | A legal hold requires delayed deletion. | AI council |
| A06 | Rechecks access before old settings return. | Review must fit the recovery window. | A changed configuration requires a new submission instead. | AI council |
| A07 | Keeps execution separate from the decision. | The operator must check the record. | A sensitive case needs additional sign-off. | AI council |
| A08 | Prevents age alone deciding a case. | Pending cases need follow-up. | A backlog needs an extra individual review. | Platform owner |
| A09 | Keeps one person accountable for continuity. | Teams must maintain succession cover. | A supported agent needs additional owners. | Platform owner |
| A10 | Highlights relevant agents without granting access. | Admin pin slots are scarce. | A different priority is needed within the same audience. | Platform owner |
| R01 | Avoids tenant-wide privilege for daily work. | Emergency recovery needs a separate process. | A documented emergency requires tenant recovery. | AI council |
| R02 | Separates makers from operators. | Changes wait for activation. | Sensitive actions require a second operator. | AI council |
| R03 | Avoids tenant-wide reads for narrow reviews. | Cross-service checks need coordination. | An authorized tenant audit spans multiple services. | AI council |
| R04 | Keeps reviewers independent of execution. | Each review needs activation. | An investigation needs narrower service evidence instead. | AI council |
| R05 | Keeps security writes out of routine reviews. | Remediation needs a specialist. | An incident needs additional service containment. | AI council |
| R06 | Gives investigators read access without write authority. | Remediation needs handoff. | An investigation needs a narrower dataset. | AI council |
| R07 | Avoids unrelated reporting access. | Reports require a separate request. | A reporting duty independently requires the role. | AI council |
| R08 | Limits unnecessary exposure of registry details. | Adoption teams rely on aggregates. | An approved adoption review needs direct insights. | AI council |
| R09 | Avoids account privileges for inventory work. | Departures need coordination with identity staff. | A separate account duty requires access. | AI council |
| R10 | Keeps audit searches read-only. | Readers can't change logging. | Restricted records need a separate evidence custodian. | AI council |
| R11 | Limits exposure of interaction content. | Findings can need specialist follow-up. | A privacy review requires narrower metrics. | AI council |
| R12 | Protects assessment integrity. | Remediation requires a separate owner. | An auditor needs assessment-specific access. | AI council |
| R13 | Limits network changes to qualified operators. | Setup depends on network staff. | A separate network boundary needs its own operator. | AI council |
| R14 | Separates identity automation from registry changes. | Sponsor changes need coordination. | A sensitive population needs separate lifecycle administration. | AI council |
| R15 | Avoids tenant-wide administration for site work. | Site checks need a specialist. | A restricted site requires additional owner validation. | AI council |
| R16 | Keeps access enforcement independent of publication. | Policy changes require coordination. | A lower tier needs P13 under an approved exception. | AI council |
| R17 | Contains grants within a catalog. | New resources need catalog-owner involvement. | A separate catalog needs its own delegate. | AI council |
| R18 | Avoids tenant rights for routine package work. | Escalated changes take longer. | A tenant-wide policy needs a second specialist. | AI council |
| R19 | Separates definition from assignment. | Schema changes need coordination. | A new approved attribute set needs a steward. | AI council |
| R20 | Limits who can affect attribute-based access. | Assignments require separate activation. | A new approved set needs its own assigner. | AI council |

### Agent 365: Prerequisites

For each key check **License** in [Policies](#agent-365-policies) first. The **Fallback** column pairs section 05 safeguards with the platform owner's manual review of **Agents > All agents** at every tier without advanced licensing. Licensed High deployments use the separate [publication checks](#agent-365-policies) above. Neither path waives a publication gate.

For Agent 365 instances, Purview starts P01–P03 automatically [S-670]. Verify the results rather than granting policy administration to readers. For P07–P10, after template selection the SharePoint Administrator must create the reports and apply **Restrict Content** discovery where required [S-088]. Test external sharing separately [S-086]: hiding a site from discovery doesn't revoke access.

**P05 coverage.** [S-081] lists premium network controls. The gateway route in [S-672] calls out E7 and only documents forwarded Copilot Studio traffic, which is outside this baseline's scope. Coverage for in-scope agents is unverified (2026-12-15). For each approved external path, confirm that the tenant license and official documentation cover the actual agent type and traffic path. Then make a synthetic test call and match the observed destination to the approved data flow. Where coverage or evidence is missing, [restrict the unapproved connection](../05-security-compliance-responsible-ai/agent-and-extension-security.md#extension-security-checks-by-tier) by removing or disabling the tool or connector. Verify that a test call can't reach the excluded destination; record the narrower scope, not a visibility pass. Hold Medium or High publication if a required path still lacks verified visibility or a restriction can't be verified.

| Key | Portal | Prerequisite role | Setup | Lowest tier | Fallback |
| --- | --- | --- | --- | --- | --- |
| P01 | Microsoft Purview > Audit | View-Only Audit Logs | Search by test activity and time. Confirm the record identifies the agent. | Low | Monthly review + [audit](../05-security-compliance-responsible-ai/compliance-and-privacy.md) of source activity |
| P02 | Microsoft Purview > Data Security Posture Management (DSPM) | Purview Data Security AI Viewer | Check classification results for a synthetic interaction without reading user prompts. | Low | Monthly review + [labels and encryption](../05-security-compliance-responsible-ai/data-protection.md) |
| P03 | Microsoft Purview > Compliance Manager | Compliance Manager Reader | Confirm AI assessment coverage and send gaps to accountable owners. | Low | Monthly review + [documented compliance assessment](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| P04 | Microsoft Entra > ID Protection | Security Reader; Security Administrator for remediation | Verify report access and identity coverage. Route risk decisions to the administrator. | Low | Monthly review + [identity and access checks](../05-security-compliance-responsible-ai/identity-and-access.md) |
| P05 | Microsoft Entra > Global Secure Access | Global Secure Access Administrator | For in-scope agents, use the coverage check above. Verify the documented path and observed destination, or prove the unverified path is blocked. | Low | Monthly review + [restrict unapproved connections](../05-security-compliance-responsible-ai/agent-and-extension-security.md#extension-security-checks-by-tier); hold Medium or High if the coverage check fails |
| P06 | Microsoft Entra > ID Governance > Lifecycle Workflows > Lifecycle Policies > Agent ID | Lifecycle Workflows Administrator | Scope the policy to the identity. Test sponsor notification and reconfirmation separately from S10–S11. | Low | Monthly review + [manual sponsor checks](../05-security-compliance-responsible-ai/agent-and-extension-security.md) |
| P07 | SharePoint admin center | SharePoint Administrator | Create the agent access insights report. Check accessed SharePoint and OneDrive sites against approved scope. | Low | Monthly review + [site-owner review](../05-security-compliance-responsible-ai/oversharing-remediation.md) |
| P08 | SharePoint admin center | SharePoint Administrator | Restrict external sharing and apply discovery restrictions on excluded sites. Test each boundary. | Low | Monthly review + [remove external links](../05-security-compliance-responsible-ai/oversharing-remediation.md) |
| P09 | SharePoint admin center | SharePoint Administrator | Apply site and OneDrive access controls. Test approved and excluded identities. | Low | Monthly review + [correct group membership](../05-security-compliance-responsible-ai/oversharing-remediation.md) |
| P10 | SharePoint admin center | SharePoint Administrator | Create the content permissions report. Have owners reconcile grants with intended access. | Low | Monthly review + [manual permissions review](../05-security-compliance-responsible-ai/oversharing-remediation.md) |
| P11 | Microsoft Defender | Security Administrator | Onboard cloud agents, connect the Microsoft 365 app connector and verify a blocked test action. Check coverage per tool. | Low | Monthly review + [restrict tools and require approval](../05-security-compliance-responsible-ai/agent-and-extension-security.md) |
| P12 | Microsoft Defender > Advanced hunting | Security Administrator for P11 onboarding; Security Reader for queries | Confirm the agent sends observability data. Find a test event in the permitted tables. | Low | Monthly review + [correlate audit records and alerts](../05-security-compliance-responsible-ai/threat-protection.md) |
| P13 | Microsoft Entra > Conditional Access | Conditional Access Administrator | Create and enforce the agent policy first. Target at least one individual agent identity for picker visibility. An all-agent policy is automatically selected and can't be overridden [S-088]. | High | Monthly review + [restrict resource access](../05-security-compliance-responsible-ai/identity-and-access.md); hold High |
| P14 | Microsoft Entra > ID Governance | Access package manager within catalog; Identity Governance Administrator for tenant policy | Create the package and assignment policy first. Scope the resource roles to the approved agent identity. Check for separate grants. | High | Monthly review + [review grants with the sponsor](../05-security-compliance-responsible-ai/agent-and-extension-security.md); hold High |
| P15 | Microsoft Entra > Custom security attributes | Attribute Definition Administrator for definitions; Attribute Assignment Administrator for values | Only for an approved exception: define the set and attribute first. Scope assignment to the set. Even AI and Global Administrators need the assignment role [S-088], [S-669]. | None | Monthly review + [explicit identity scoping](../05-security-compliance-responsible-ai/identity-and-access.md); hold High |

**Who configures P14?** [S-088] says an AI Administrator can create and apply packages, but [S-086] excludes configuring Entra access package policies. Use the [Entra specialist](../05-security-compliance-responsible-ai/identity-and-access.md#least-privileged-administrative-roles) for policy setup and verify delegated catalog permissions [S-668]. Don't rely on the AI Administrator role alone. Recheck both sources before changing this split.

### Agent 365: Decisions

The decision approver authorizes the change; the **AI Administrator** executes it [S-089]. Any scope change goes back to the [tier approver](./risk-tiers.md#risk-tier-requirements) before operational approval. Review requested permissions and obtain any required admin consent from an authorized administrator before publishing, installing or activating [S-667], [S-086]. Neither tier approval nor a pin supplies that consent.

| Key | Preconditions | Decision approver | Effect |
| --- | --- | --- | --- |
| Q01 | Review owner, tier evidence, audience, S06 and permissions. | Tier approver for Publish to store or Reject submission | Follow A01 after approval or A08 after rejection. |
| Q02 | Compare version, data, permissions and rollback plan. | Tier approver for the update | *Update pending* leaves the previous version accessible. Apply Update in store only after approval [S-667]. |
| Q03 | Check owner, data, tools, creators and effective policies. | Tier approver for activation | *Allow activation* permits instance creation for the approved audience, not general publication [S-086]. |
| Q04 | Confirm Microsoft publisher, requester and reason for the block. | Tier approver for installation and any A04 | Unblock before approval. Higher-level restrictions still apply. Even Global Administrators can't approve third-party access through this route [S-667]. |
| A01 | Approved submission and audience, tier checks complete. | Platform owner after tier approval | Publish to store makes the agent discoverable for installation, not preinstalled. |
| A02 | Available agent, approved deployment subset and permissions. | Platform owner after tier approval | Install preinstalls for targets. Sign-in may still be necessary. Uninstall reverses deployment, not publication [S-086]. |
| A03 | Record the reason and affected hosts. In an [incident](../05-security-compliance-responsible-ai/incident-response.md#incident-containment-actions), block immediately. | Platform owner beforehand; record the incident decision afterward | Tenant block affects Agent Builder and Copilot Studio across hosts, but SharePoint and Foundry only in Copilot Chat. Check connected permissions and other hosts separately [S-086]. |
| A04 | Verify remediation and resulting tenant-wide exposure before lifting the block. | Fresh tier decision | Removes the block, not other access restrictions. Recheck each affected host. |
| A05 | Confirm [retirement notice](../06-extensibility/publishing-and-catalog.md#catalog-retirement) completed or unresolved for 30 days since actual ownerless block. | Platform owner | Supported soft deletion starts 30 days of recovery. Remove or Block alone isn't deletion. Permanent deletion is irreversible [S-082], [S-086]. |
| A06 | Still soft-deleted within 30 days. Check prior ownership, connections and audience first. | Fresh tier decision | Returns the agent to active use with its previous configuration. No restore after permanent deletion [S-086]. |
| A07 | Match the exact request, version, audience and tier decision. | Tier approver | Use the corresponding Q01–Q04 action, not a blanket grant. |
| A08 | Match each request to its recorded rejection, including S13. | Tier approver for each rejection | Stops the requested change. If a batch mixes decisions, skip bulk rejection, reject decided cases individually and refer pending cases. |
| A09 | Confirm successor eligibility and acceptance. | Platform owner within tier-approved scope | Transfer supported shared Agent Builder or Copilot Studio agents only, not Microsoft-built agents. Adding a co-owner isn't reassignment [S-086]. |
| A10 | Deployed, discoverable and unblocked; confirm an available slot. | Platform owner within tier-approved scope | Up to three administrator pins in Copilot. Allow up to six hours for visibility. Unpinning doesn't uninstall [S-082]. |

### Agent 365: Permissions

The first four columns after Key describe **Agents** access, not permissions in the specialist portal. *Not listed* means [S-089] gives no separate settings entitlement; don't assume one. A dash means no Agents grant is inferred from a specialist role. Holder and Assignment are North Star recommendations. Don't grant R05–R09 just to read the registry. Use R17 rather than R18 where delegated scope suffices; the [P14 permission difference](#agent-365-prerequisites) doesn't authorize R02 alone.

| Key | Insights | Registry | Settings | Manage | Holder | Assignment |
| --- | --- | --- | --- | --- | --- | --- |
| R01 | Yes | Yes | Manage | Yes | Emergency access custodian | No routine assignment |
| R02 | Yes | Yes | Manage | Yes | Non-maker platform operator | PIM eligible per change |
| R03 | Yes | Yes | Read-only tools and settings | No | Tenant auditor | PIM eligible for separate audit only |
| R04 | Yes | Yes | Read-only tools and settings | No | Security and compliance reviewer | PIM eligible per review |
| R05 | Yes | Yes | Not listed | No | Security operator | PIM eligible per service change |
| R06 | Yes | Yes | Not listed | No | Security investigator | PIM eligible per investigation |
| R07 | Yes | Yes | Not listed | No | Reporting analyst | PIM eligible for separate reporting duty only |
| R08 | Yes | Yes | Not listed | No | Adoption lead | PIM eligible for separate adoption duty only |
| R09 | Yes | No | Not listed | No | Account administrator | PIM eligible for account work only |
| R10 | — | — | — | — | Audit reviewer | PIM eligible per search |
| R11 | — | — | — | — | Data security reviewer | PIM eligible per review |
| R12 | — | — | — | — | Compliance reviewer | PIM eligible per assessment |
| R13 | — | — | — | — | Network administrator | PIM eligible per change |
| R14 | — | — | — | — | Identity lifecycle operator | PIM eligible per change |
| R15 | — | — | — | — | SharePoint operator | PIM eligible per report or change |
| R16 | — | — | — | — | Identity policy operator | PIM eligible per change |
| R17 | — | — | — | — | Catalog delegate | PIM eligible per package change |
| R18 | — | — | — | — | Identity governance operator | PIM eligible per escalated change |
| R19 | — | — | — | — | Attribute steward | PIM eligible per approved definition |
| R20 | — | — | — | — | Attribute assigner | PIM eligible per approved assignment |

### Agent 365: Ownerless agents

Use the [lifecycle resolution target](./agent-and-extension-lifecycle.md#lifecycle-ownerless-and-unmanaged-agents) even without management rules. The platform owner approves assignments, routine blocks and deletion. The AI Administrator performs and verifies [A09, A03 and A05](#agent-365-decisions).

1. **At departure**, check all publisher records and remaining owners. A hard-deleted account can surface on **Agents > All agents > Registry > Agents without owners** [S-082]. Don't wait for that card. When accountability is lost, record the actual loss date, temporary cover and a follow-up due 30 calendar days later. If discovered late, investigate the date and act immediately on overdue cases.
2. **Find a successor.** The platform owner takes temporary responsibility. Weekly, check the previous owner's Entra manager for eligible Agent Builder agents before running S10 [S-087]. If there's no eligible manager, the agent is another type or rules aren't licensed, arrange an individual transfer where supported. Record the permanent owner's acceptance and date in the catalog and verify the product owner separately. A temporary transfer never resets the deadline, even if the card clears.
3. **At loss + 30 days**, manually block every unresolved agent not already blocked, **even with usage**. Schedule approval in advance. S11 is only a weekly backstop for confirmed unused ownerless agents. Never wait for a later inventory review. Record the actual block date and confirm containment across hosts.
4. **At actual block + 30 days**, delete unresolved cases with platform owner approval. Record deletion separately. If a permanent owner accepts while blocked, require fresh tier approval before unblocking. Microsoft's separate 30-day recovery window starts at supported soft deletion, not at ownership loss or block [S-086].

If transfer, blocking or deletion isn't available, record the failed action and escalate immediately to the platform owner and originating service administrator. Restrict access at the source, track the named resolver and due date, and report the open case at [governance reviews](./monitoring-and-improvement.md#governance-reviews). Don't invent a block date or treat temporary cover as resolution.

### Agent 365: Monthly registry review

The **platform owner** runs this review monthly at every stage and tier, including when rules run. Without Agent 365 or Microsoft 365 E7, perform the same comparison manually. Rules don't find every missing catalog entry, and a monthly meeting never postpones a dated action.

1. **Capture the inventory.** In the Microsoft 365 admin center open **Agents > All agents > Registry > Export**. Choose **All agents**, not *Filtered agents* or the separate active-users report. Record the review date, reviewer, scope, actual file format, selected columns and a protected evidence link. Learn describes both CSV and Excel and lists example columns, not a fixed schema [S-082]. If export fails, work through the unfiltered registry manually and record any coverage gap.
2. **Record each entry separately.** Take the registry entry reference, Name, Publisher, Publisher type, Platform, Channel, Status, Version, Date created, Last modified and Owner from the export or agent details. Add deployed audience, tags and available usage evidence with its observation period. Mark missing facts unknown, never zero usage. Omit instructions, comments and individual activity from the review log. Restrict the export and apply [retention and privacy controls](../05-security-compliance-responsible-ai/compliance-and-privacy.md).
3. **Match both ways.** Follow the registry link in each [section 06 catalog record](../06-extensibility/publishing-and-catalog.md#catalog-model) and check the publisher and version. For every organization publication find its governance record, then check every expected publication against the registry. Flag either missing side. Keep *Shared by creator* separate from *Published by your org*, even for the same name [S-082]. A shared copy doesn't satisfy a missing publication. Investigate ambiguous links with the business owner rather than merging by name.
4. **Compare scope.** Check the approved owner and audience, exact business unit, risk tier, lifecycle state, support contact, recertification due date, decision and exception references. Compare user-applied S08 tags to the catalog, including the parent-division mapping. Correct mismatches and remap affected agents before retiring a tag. Check expired exceptions and overdue reviews. Start the [ownerless procedure](#agent-365-ownerless-agents) immediately for missing ownership. Separately count unmanaged agents and route them for [onboarding or blocking](./agent-and-extension-lifecycle.md#lifecycle-ownerless-and-unmanaged-agents).
5. **Close the review.** For each entry record match, discrepancy or not applicable with a reason. Give each finding a corrective owner, due date and action. Use the [decision table](#agent-365-decisions) before changes; escalate unsafe exposure immediately through [incident response](../05-security-compliance-responsible-ai/incident-response.md#incident-containment-actions). Report ownerless and unmanaged counts, actions taken and unresolved differences to [monitoring and improvement](./monitoring-and-improvement.md#governance-reviews). Carry open findings forward until the reviewer verifies the correction and attaches dated closure evidence.

## Recommendations

The design decisions cover [access and feedback by stage](../12-appendix/decision-log.md#dr-147--agent-access-and-feedback-by-stage), [policy enforcement](../12-appendix/decision-log.md#dr-148--enforce-agent-protections-independently-of-template-selection) and [registry decisions and ownership deadlines](../12-appendix/decision-log.md#dr-149--registry-decisions-and-ownership-deadlines).

Check **License** and **Status** before applying a value. Microsoft 365 includes basic registry actions. Conditions-based rules and policy templates require Microsoft Agent 365 or Microsoft 365 E7 [S-081]. An unavailable control isn't an Off setting. Verify the effective result with test accounts before broadening access.

Check permissions in the portal that enforces each policy. For example, an access package manager can use only resources already in the catalog [S-668]. Defining a custom security attribute and assigning its value require different permissions [S-669]. Don't infer those permissions from an agent management role [S-089].

Follow the [Copilot settings approval split](../05-security-compliance-responsible-ai/copilot-settings-baseline.md#copilot-settings-register-rules). The AI council approves changes to who can install external agents, data flows or tier security controls. The platform owner approves operational adjustments such as tag grouping, run timing or membership within an approved group scope. For a linked value, follow its home.

Record the owner, rationale, compensating controls, approval and expiry in the [exception record](../12-appendix/exception-template.md). A policy exception still requires the [exception process](./approvals-and-exceptions.md#exception-process). Keep makers separate from approvers. For urgent containment follow [incident response](../05-security-compliance-responsible-ai/incident-response.md#incident-containment-actions).

## Diagrams

### D-04-19 – Agent lifecycle decisions and licensing

**Tier**: generic

```mermaid
flowchart LR
    R["1. Requested<br/>Tier approver<br/>○ Review submission<br/>Reject: stop"] -->|Accept| A["2. Approved<br/>Tier approver<br/>○ Record decision<br/>Check consent<br/>◆ Select default template"]
    A -->|Medium or High: verify controls| P["3. Published<br/>Platform owner<br/>○ Release to<br/>approved audience"]
    P --> O["4. Operating<br/>Platform owner<br/>○ Review inventory and<br/>recheck effective controls"]
    O -->|Owner lost| L["5. Ownerless<br/>Platform owner<br/>○ Assign owner<br/>◆ Transfer rule"]
    L -->|If unresolved: Manually block on day 30| B["6. Retired or blocked<br/>Platform owner<br/>○ Manual block<br/>○ Delete after notice or if unresolved<br/>30 days after actual block<br/>◆ Unused-agent backstop"]
    L -->|New owner accepts| O
    O -->|Retire after notice| B
```

**Legend**: ○ Core action or manual check. ◆ Advanced license required. Arrows show decisions, not elapsed time.

**Caption**: Decide whether to publish, return an agent to operation or contain it when ownership lapses.

**Description**: Rejection ends the request. After approval, select the licensed default template at activation and verify controls before Medium or High publication. During operation, review inventory and recheck effective controls; don't wait for this review to select a template. A permanent successor resolves ownership loss. Otherwise, if not already blocked, manually block on day 30 even with usage. Delete only if still unresolved 30 days after the actual block. Planned retirement follows a separate notice path and doesn't require ownership loss.

**Sources**: DR-148, DR-149, North Star [lifecycle and approval gates](./agent-and-extension-lifecycle.md#diagrams), [S-081], [S-082], [S-086], [S-087].

### D-04-20 – Agent 365 lifecycle decisions

**Tier**: product-specific

![Microsoft 365 admin center: tier review, template selection at activation, and pre-publication control checks precede operation. Unresolved ownerless agents not yet blocked are manually blocked on day 30. Delete only if still unresolved 30 days after the actual block. Planned retirement follows notice.](./diagrams/agent-365-settings.drawio.svg)

**Legend**: ○ Microsoft 365 core action. ◆ Microsoft Agent 365 or Microsoft 365 E7 required for the marked feature. The AI Administrator executes the recorded decision. The platform owner remains accountable for follow-up.

**Steps**:

1. **Requested.** The [tier approver](./risk-tiers.md#risk-tier-requirements) reviews Q01 under **Agents > All agents > Requests**. Reject submission stops the release.
2. **Approved.** Record the tier decision and check consent. At activation select S06 under **Agents > Settings**. Complete the [policy checks](#agent-365-policies) before Medium or High publication.
3. **Published.** With platform owner approval use **Publish to store** for the agreed audience. Deployment is separate.
4. **Operating.** The platform owner runs the [monthly registry review](#agent-365-monthly-registry-review) and rechecks effective controls. This is separate from selecting the initial template at activation. Follow the notice route for planned retirement.
5. **Ownerless.** The platform owner schedules day 30 and authorizes **Assign new owner**. S10 helps with eligible transfers. Permanent acceptance before blocking returns the case to operation.
6. **Retired or blocked.** If still unresolved and not already blocked, the AI Administrator manually uses **Block** on day 30 with platform owner approval, even with usage. S11 is a backstop only for unused agents. The platform owner authorizes **Delete** if still unresolved 30 days after the actual block. Planned retirement follows a separate path: authorize **Delete** after notice.

**Caption**: Choose the administrative action and approval needed at each transition, distinguishing licensed automation from manual intervention.

**Description**: The request and registry controls share one administrative boundary. The activation callout marks the licensed template selection and verification before Medium or High publication. Operation rechecks effective controls rather than selecting the initial template. The return arrow is reassignment, not permission to unblock. A blocked or deleted agent needs a fresh tier decision before recovery. Manual review never replaces High-tier enforcement.

**Sources**: DR-148, DR-149, [S-081], [S-082], [S-086], [S-087], [S-088], [S-089], [S-667]. Icons: [S-073], [S-559].

## Security, governance, and measurement implications

- **Security:** Verify [Microsoft Entra access](../05-security-compliance-responsible-ai/identity-and-access.md) and remove excessive source permissions. Conditional Access for agents doesn't cover API-key calls [S-322]. Hold High-tier publication until the [publication checks](#agent-365-policies) pass, including direct Entra runtime tests and independent safeguards for preview or unverified defaults. Manual inventory review can't enforce access.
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

- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent registry: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-083] Manage agents: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-copilot-agents-integrated-apps
- [S-086] Agent actions: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-087] Agent settings: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-088] Policy templates: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/policy-template
- [S-089] Agent management roles and permissions: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-roles-perms
- [S-093] Governing agent identities and access: https://learn.microsoft.com/en-us/entra/id-governance/agent-id-governance-overview
- [S-095] Microsoft Entra built-in roles: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/permissions-reference
- [S-227] Real-time protection for AI agents: https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-real-time-protection
- [S-245] Entra Agent ID lifecycle policies: https://learn.microsoft.com/en-us/entra/id-governance/agent-lifecycle-policies
- [S-265] Share and manage agents built in Agent Builder: https://learn.microsoft.com/en-us/plugins/agent-builder-share-manage-agents
- [S-322] Conditional Access for Agents in Microsoft Entra: https://learn.microsoft.com/en-us/entra/identity/conditional-access/agent-id
- [S-449] DSPM permissions: https://learn.microsoft.com/en-us/purview/data-security-posture-management-permissions
- [S-488] Search the audit log: https://learn.microsoft.com/en-us/purview/audit-search
- [S-526] Investigate agent threats in Defender: https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-detection-protection
- [S-527] Risky agents: https://learn.microsoft.com/en-us/entra/id-protection/concept-risky-agents
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
- [S-667] Agent requests: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-requests
- [S-668] Create an access package in entitlement management: https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-access-package-create
- [S-669] Custom security attributes in Microsoft Entra ID: https://learn.microsoft.com/en-us/entra/fundamentals/custom-security-attributes-overview
- [S-670] Purview for Agent 365: https://learn.microsoft.com/en-us/purview/ai-agent-365
- [S-671] Compliance Manager roles: https://learn.microsoft.com/en-us/purview/compliance-manager-setup
- [S-672] Secure Web and AI Gateway for Copilot Studio agents: https://learn.microsoft.com/en-us/entra/global-secure-access/concept-secure-web-ai-gateway-agents
- [S-641] Entra ID Governance licensing: https://learn.microsoft.com/en-us/entra/id-governance/licensing-fundamentals
- [S-673] Enable security for AI agents: https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/get-started-defender-security-for-ai
- [S-601] Advanced hunting permissions: https://learn.microsoft.com/en-us/defender-xdr/advanced-hunting-overview
