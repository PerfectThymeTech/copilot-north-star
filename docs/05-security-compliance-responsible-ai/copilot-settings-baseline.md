---
title: Copilot settings baseline
section: 05-security-compliance-responsible-ai
status: foundation
audience: [platform owner, security and compliance reviewer, AI council, cost owner]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: The register's two tables must stay on one page so a tenant can be configured and checked from it.
---

# Copilot settings baseline

## Summary

This register covers every entry under Copilot > Settings in the Microsoft 365 admin center, plus the Microsoft Copilot app controls that are managed elsewhere [S-486]. For each setting, the values table gives:

- the path or policy and the scope
- the Microsoft default and one North Star value per maturity stage
- the least-privileged role, the license, the status, and the sources

The rationale table then gives, one line each: why the value fits an enterprise, the trade-off, when to deviate, who approves, how to verify, and how to roll back. New data flows stay off until evaluated. A value that another page owns is linked, not restated. [DR-144](../12-appendix/decision-log.md#dr-144--copilot-settings-register) records the decisions behind the register.

## Purpose and audience

The AI Administrator and the platform owner configure a new tenant from this page. The security and compliance reviewer compares a tenant with it at each [gate review](../10-roadmap-maturity/gate-reviews.md). The AI council and the cost owner use it to see which defaults they may change. Group names are `<placeholders>`, and the page holds no tenant identifiers.

## Key considerations

### Copilot settings register: rules

- **Stages**: Foundation, Controlled pilot, Production, and Scale follow the [stage criteria](../10-roadmap-maturity/stage-criteria.md). Agentic enterprise inherits Scale. "Same" repeats the previous stage.
- **Off until evaluated**: the setting turns on from Controlled pilot once a [section 11 evaluation](../11-continuous-evaluation/adoption-decisions.md) passes, unless section 10 names a later stage. If a row's named review isn't a section 11 evaluation, the setting stays Off at every stage until that review approves a deviation. Copilot Frontier needs no prior evaluation: it opens for the Frontier subset at Controlled pilot, the stage section 10 sets, because section 11 evaluates preview features in that subset.
- **Value classes** (the Class column describes the Foundation value):
  - On: on for everyone in scope from Foundation.
  - Scoped to groups: on only for named `<placeholder>` groups.
  - Off until evaluated: off at Foundation, as described above.
  - Off (decided): a deliberate Off at every stage. Changing it is a deviation.
  - Fixed by Microsoft: Microsoft enforces the behavior or only informs; there's nothing to decide.
  - Linked elsewhere: another North Star page, a companion baseline, or another service owns the value. Out-of-scope entries are listed this way, with a link.
- **Fixed and linked rows**: Trade-off is "Not applicable" and the approver is "none". *Deviate when* is "Not applicable: Microsoft enforces it" for Fixed by Microsoft rows and "Decided at the linked home" for Linked elsewhere rows. A companion baseline that has no page yet is named by its issue, and its value is deferred there.
- **Approver split**: this register keeps the rule in [Control baseline default settings](./control-baseline.md#control-baseline-default-settings) and changes no existing default there. An existing default changes only when the AI council approves a documented reason, not a preference. A deviation from a register value extends that rule by the kind of setting:
  - AI council: a setting that changes a data flow, a provider, or a user-facing AI capability. Examples are the Frontier scope, the Admin agent, Azure DevOps data, People Skills, image generation, Screen and camera sharing, Advanced package uploads, Pages and Notebooks, and code previews.
  - Platform owner: an operational setting. Examples are pinning timing, the brand kit managers group, licensing recommendations, the custom dictionary, diagnostics log submissions, and membership of the groups a row already scopes to. For self-service purchases, the platform owner decides after consulting the cost owner.
  - None: Fixed by Microsoft and Linked elsewhere rows. Any deviation happens at the linked home.
- **Microsoft default**: as current Microsoft Learn states it, or "Not stated on Learn (2026-12-11)". In that case the row's Verify step records the tenant's observed state at Foundation. Superseded pages aren't cited.
- **Role and status**: the role is the least-privileged one Learn names. Global Administrator appears only where Learn requires it and documents no narrower role, with the reason in the cell. Status is GA unless Learn marks the entry as preview, or as limited ("where available").
- **Coverage test**: before rollout, the security and compliance reviewer exercises the feature with test identities and synthetic data, including a sensitivity-labeled source item where supported. Record the test identity, item or session, time, and eligible Purview policy. In Audit, find the event for that action. For DLP, trigger the configured test rule and confirm both the match and its expected enforcement (for example, a block when the rule is set to block). An unrelated audit event or DLP match does not count.
  - **Pages, Notebooks, and code previews (Foundation)**: as Office Apps Administrator, explicitly set both Cloud Policies to *Disabled* for the broad audience; leaving them unconfigured does not disable them [S-575]. In Cloud Policy, use a higher-priority *Enabled* configuration for a dedicated test group only. After propagation, verify a tester can use the feature under test and a non-member can't create a Page or Notebook or render a code preview. *Disabled* stops creation and Copilot integration only: people with permission can still view and edit existing Pages and Notebooks [S-575]. Test Pages/Notebooks before code previews. Create a labeled Page and a test Notebook; verify their actual storage and search by test user, time, and item (`.page` and `.pod` [S-576]). Use the user's OneDrive for newly created content; use the `Loop` container only where testing legacy SharePoint Embedded content [S-577]. Verify the label on the Page; don't expect a Notebook label [S-576]. For each tested Page and Notebook, record the intended Purview retention policy and evidence that it is active and that its scope includes the item's actual storage location without an exclusion: the user's OneDrive for new items [S-577] and, where legacy content exists, the "All SharePoint Sites" scope that covers the `Loop` container [S-576]. Evidence for one location doesn't cover the other. If retention coverage is missing or inconclusive for any tested location, keep the Pages and Notebooks rollout policy *Disabled*. For code previews, generate and render a harmless test preview or lightweight app in Copilot Chat and Pages; seek audit and DLP evidence attributable to the preview or app, not just its source prompt or Page.
  - **Screen and camera sharing (section 11 evaluation)**: exercise both screen and camera sharing with synthetic test content in a [dedicated test tenant](../08-integration-workflows/tenant-and-environments.md#tenant-and-environments-test-default), recording why isolation is needed and which production Purview policies the test represents. Keep the tenant-wide setting Off in production during evaluation. Confirm the audit and DLP evidence relates to what was shared on screen or camera, not just to a text prompt or transcript [S-582].

  Enable each setting for its rollout audience only after its own test passes (and, for Vision, the section 11 evaluation passes). Remove temporary test enablement when the test ends. Missing or inconclusive evidence is a failure: keep the rollout setting Disabled or Off and record the gap under *Known limitations and status*.

### Copilot settings register: values

| Setting | Category | Path or policy | Scope | Microsoft default | Foundation | Controlled pilot | Production | Scale | Class | Role | License | Status | Sources |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Copilot Frontier | User access | Copilot > Settings > View all > Copilot Frontier: *Turn on Frontier*, then *Specific users and groups* | Users and groups | Not stated on Learn (2026-12-11) | Off: *Turn on Frontier* stays off | Specific users and groups: `<frontier-subset>` | Same | Same | Off until evaluated | AI Administrator (Security Administrator and Office Apps Administrator also can) | None to enroll; Microsoft 365 Copilot for Frontier features in Copilot | GA setting that grants preview features; applies within 3 hours; verified 2026-12-11 | [S-223], [S-486] |
| Microsoft Copilot self-service purchases | User access | In MSCommerce PowerShell, find the Microsoft Copilot product with `Get-MSCommerceProductPolicies -PolicyId AllowSelfServicePurchase`, then use `Update-MSCommerceProductPolicy -PolicyId AllowSelfServicePurchase -ProductId <product-id> -Value Disabled`. UI alternative: Settings > Org settings > Self-service trials and purchases. Copilot shortcut: Copilot > Settings > User access > Microsoft Copilot self-service purchases. | Tenant, per product | Allow (new products allow self-service purchases and trials) | Do not allow | Same | Same | Same | Off (decided) | Billing Administrator for MSCommerce; Global Administrator for the documented Org settings UI; Learn doesn't name the role for the Copilot shortcut | None | GA; applies within 72 hours; verified 2026-12-11 | [S-486], [S-580], [S-587] |
| Pin Microsoft Copilot Chat | User access | Copilot > Settings > User access > Pin Copilot Chat | Tenant | Pinned, and can't be unpinned | Fixed | Fixed | Fixed | Fixed | Fixed by Microsoft | None: nothing to set (AI Administrator views it) | Copilot Chat, no extra license | GA; nothing to change (Learn still states up to 48 hours for pinning changes); verified 2026-12-11 | [S-493] |
| Pin the Microsoft Copilot app to the Windows taskbar | User access | Copilot > Settings > View all > Pin the Microsoft Copilot app to the Windows taskbar | All devices, paid Copilot users, or selected groups (Intune-managed Windows 11 only) | Do not pin | Pin for all devices at the [section 07 Copilot Chat launch](../07-adoption-change/adoption-strategy.md) | Same | Same | Same | On | Intune Administrator | None extra; the Microsoft Copilot app must be installed | GA; applies within 8 hours; verified 2026-12-11 | [S-486], [S-579] |
| Microsoft Copilot in admin centers | User access | Copilot > Settings > User access > Microsoft Copilot in admin centers | Tenant (Learn documents no group scope) | On: the Microsoft 365 Admin agent is pre-installed for all admins | Off | On for all admins | Same | Same | Off until evaluated | AI Administrator | None extra | GA; propagation time not stated; verified 2026-12-11 | [S-486], [S-573] |
| Copilot in Bing, Edge, and Windows | User access | Copilot > Settings > User access > Copilot in Bing, Edge, and Windows (information only) | Tenant | Information only; configured outside this page | Fixed | Fixed | Fixed | Fixed | Fixed by Microsoft | None: nothing to set | None | GA; propagation time not stated; verified 2026-12-11 | [S-486] |
| Copilot in Edge | User access | Settings > Microsoft Edge > Configuration policies; Edge and Copilot key baseline (#34; value deferred there) | Users and groups, per #34 | See #34 | Linked | Linked | Linked | Linked | Linked elsewhere | Per #34 | Per #34 | GA; propagation time not stated; verified 2026-12-11 | [S-486] |
| Copilot pay-as-you-go billing | User access | Billing & usage > Pay-as-you-go services; pay-as-you-go baseline (#36; value deferred there) | Users and groups, per billing policy | Off | Linked | Linked | Linked | Linked | Linked elsewhere | AI Administrator or Billing Administrator | Azure subscription for billing | GA; propagation time not stated; verified 2026-12-11 | [S-066], [S-486] |
| Access to usage-based billing experiences | User access | Copilot > Settings > All settings > Access to usage-based billing experiences: *Choose who can request a spending policy*; usage-based billing baseline (#27; value deferred there) | Who may request a spending policy: All users, Specific users and groups, or No users | All users: any user without a spending policy can request one | Linked | Linked | Linked | Linked | Linked elsewhere | AI Administrator | Not stated in the cited Microsoft guidance (2026-12-15); granted access is billed in Copilot Credits through a spending policy [S-063] | GA; not shown on the Learn settings page [S-486], documented in its own article; up to 24 hours; verified 2026-12-15 | [S-063], [S-486], [S-591] |
| Microsoft Security Copilot | User access | Out of scope: a separate service; the entry, when shown, opens the Security Copilot portal ([scope and boundaries](../01-vision-and-scope/index.md#scope-and-boundaries)) | Not applicable | Not applicable | Linked | Linked | Linked | Linked | Linked elsewhere | Not applicable | Not applicable | Shown only if its entry appears; propagation time not stated; verified 2026-12-11 | [S-486], [S-555] |
| Agents | Data access | Copilot > Settings > Data access > Agents; [Agent 365 settings baseline](../04-governance-operating-model/agent-365-settings.md#agent-365-settings) | See S01–S04 | See each setting | Linked | Linked | Linked | Linked | Linked elsewhere | AI Administrator | See each setting | Copilot entry: GA; propagation time not stated; verified 2026-12-11. See each agent control for its status. | [S-486] |
| AI providers operating as Microsoft subprocessors | Data access | Copilot > Settings > View all > AI providers operating as Microsoft subprocessors; values in [Control baseline default settings](./control-baseline.md#control-baseline-default-settings) | Per provider, as the control baseline states | Per provider, as the control baseline states | Linked | Linked | Linked | Linked | Linked elsewhere | AI Administrator | Per provider | GA; propagation time not stated; verified 2026-12-11 | [S-486] |
| AI providers operating as independent processors | Data access | Copilot > Settings > Data access > AI providers operating as independent processors; values in [Control baseline default settings](./control-baseline.md#control-baseline-default-settings) | Per provider, as the control baseline states | Per provider, as the control baseline states | Linked | Linked | Linked | Linked | Linked elsewhere | AI Administrator | Per provider | GA; propagation time not stated; verified 2026-12-11 | [S-486] |
| Web search for Microsoft Copilot and Microsoft Copilot Chat | Data access | Cloud Policy *Allow web search in Copilot* in the Microsoft 365 Apps admin center, linked from Copilot > Settings; value in [Control baseline default settings](./control-baseline.md#control-baseline-default-settings) | Users and groups | On in commercial tenants (not configured means available unless optional connected experiences are off) | Linked | Linked | Linked | Linked | Linked elsewhere | Office Apps Administrator | None extra | GA; propagation time not stated; verified 2026-12-11 | [S-230], [S-486] |
| Azure DevOps data in Microsoft 365 Copilot | Data access | Copilot > Settings > All settings > Azure DevOps data in Microsoft 365 Copilot | Users and groups | Not stated on Learn (2026-12-11) | No users | Specific users and groups: `<engineering-groups>` | Same | Same | Off until evaluated | AI Administrator | Not stated on Learn (2026-12-11) | Limited (where available); propagation time not stated; verified 2026-12-11 | [S-486] |
| People Skills in Microsoft Copilot | Data access | Copilot > Settings > Data access > People Skills in Microsoft Copilot, or Settings > Viva > Data management > People Skills | Tenant, group, or user (the most restrictive policy wins) | Not set up; once set up, user experiences and AI inferencing are on, with user opt-out | Off: leave setup incomplete in a new tenant; in a configured tenant, disable People Skills user experiences and AI inferencing at the organization level | Same | Same | Same | Off until evaluated | AI Administrator or Knowledge Administrator | Inferencing applies to Microsoft 365 E3 and E5 users once allowed | GA; changes take up to 24 hours (72 end to end); verified 2026-12-11 | [S-486], [S-581], [S-590] |
| Recommendations for Microsoft Copilot licensing | Data access | Copilot > Settings > Data access > Recommendations for Microsoft Copilot licensing | Tenant | Not stated on Learn (2026-12-11) | On | Same | Same | Same | On | AI Administrator; viewing also needs license-management permissions | None | GA; report within 72 hours; verified 2026-12-11 | [S-157], [S-486] |
| Data security and compliance | Data access | Shortcuts to the Microsoft Purview portal; protections in [Data protection](./data-protection.md) | Per Purview policy | See Data protection | Linked | Linked | Linked | Linked | Linked elsewhere | Per Data protection | Per Data protection | GA; propagation time not stated; verified 2026-12-11 | [S-486] |
| Copilot in Power Platform and Dynamics 365 | Data access | Out of scope: shortcut to the Power Platform admin center ([scope and boundaries](../01-vision-and-scope/index.md#scope-and-boundaries)) | Not applicable | Not applicable | Linked | Linked | Linked | Linked | Linked elsewhere | Not applicable | Not applicable | GA; propagation time not stated; verified 2026-12-11 | [S-486], [S-557] |
| Copilot image generation | Copilot actions | Copilot > Settings > Copilot actions > Copilot image generation | Tenant | Not stated on Learn (2026-12-11) | On | Same | Same | Same | On | AI Administrator | Not stated in the cited Microsoft guidance (2026-12-13) | GA; propagation time not stated; verified 2026-12-11 | [S-486] |
| Screen and camera sharing | Copilot actions | Copilot > Settings > Copilot actions > Screen and camera sharing | Tenant | Not stated on Learn (2026-12-11) | Off | On after the section 11 evaluation, including the coverage test, passes | Same | Same | Off until evaluated | AI Administrator | Not stated in the cited Microsoft guidance (2026-12-13) | GA; propagation time not stated; verified 2026-12-11 | [S-486], [S-582] |
| Advanced package uploads | Copilot actions | Copilot > Settings > All settings > Advanced package uploads | Users or groups | Not stated on Learn (2026-12-11) | Specific users or groups: `<release-pipeline-identities>`, `<maker-test-group>` | Same | Same | Same | Scoped to groups | AI Administrator | Not stated in the cited Microsoft guidance (2026-12-13) | GA; propagation time not stated; verified 2026-12-11 | [S-486], [S-578] |
| Copilot in Teams meetings | Copilot actions | Shortcut to the Teams admin center; [Teams policy baseline](./teams-meeting-policy-baseline.md#teams-policy-register-values) | Per population, in the linked baseline | On with saved transcript required | Linked | Linked | Linked | Linked | Linked elsewhere | See the linked baseline | See the linked baseline | GA; propagation time not stated; verified 2026-12-11; Microsoft default verified 2026-12-24 | [S-486], [S-633] |
| Copilot custom dictionary | Other settings | Copilot > Settings > Other settings > Copilot custom dictionary | Tenant only (no group or user dictionaries) | No dictionary uploaded | Uploaded and maintained by the platform owner | Same | Same | Same | On | AI Administrator | Microsoft Copilot license | GA; available within 24 hours; verified 2026-12-11 | [S-486], [S-583] |
| Copilot diagnostics logs | Other settings | Copilot > Settings > Other settings > Copilot diagnostics logs | One named user per submission | No submissions until an admin submits one | No standing submissions; one submission per Microsoft support case after a security and compliance review | Same | Same | Same | Off (decided) | Global Administrator: Learn's only steps require it, and no narrower role is documented | None | GA; propagation time not stated; verified 2026-12-11 | [S-486], [S-584] |
| Search | Copilot app | Settings > Search & intelligence (Microsoft Search and item insights); the Microsoft Search owner decides for all of Microsoft 365 ([data and action plane](../02-target-architecture/logical-architecture.md#logical-architecture-data-and-action-plane)) | Organization or groups (item insights) | Item insights on for the organization | Linked | Linked | Linked | Linked | Linked elsewhere | Search Administrator for Microsoft Search settings [S-588]; Global Administrator only for item insights, which Learn requires [S-589] | None extra | GA; item insights changes take up to 48 hours; verified 2026-12-11 | [S-486], [S-586], [S-588], [S-589] |
| Create (brand kit) | Copilot app | Cloud Policies *Elevated role for Brand Managers* (priority 0) and *Restrict brand kit creation* in the Microsoft 365 Apps admin center | Assign both to all users; `<brand-managers>` is the allowed mail-enabled security group, not the assignment scope | *Elevated role for Brand Managers* Not configured; *Restrict brand kit creation* not stated on Learn (2026-12-11) | Enable both policies and enter the `<brand-managers>` email address in *Security group email address* in each | Same | Same | Same | On | Office Apps Administrator | Not stated in the cited Microsoft guidance (2026-12-13); needs an organization assets library connected to Copilot | GA; up to 24 hours; verified 2026-12-11 | [S-486], [S-585] |
| Copilot key | Copilot app | Windows policies or the Intune settings catalog; Edge and Copilot key baseline (#34; value deferred there) | Devices, per #34 | See #34 | Linked | Linked | Linked | Linked | Linked elsewhere | Per #34 | Per #34 | GA; propagation time not stated; verified 2026-12-11 | [S-486] |
| Create and view Copilot Pages and Copilot Notebooks | Copilot app | Cloud Policy *Create and view Copilot Pages and Copilot Notebooks* in the Microsoft 365 Apps admin center | Users and groups | Enabled | Disabled for rollout until the coverage test passes; then Enabled for all users | Same | Same | Same | On | Office Apps Administrator | Pages: a OneDrive license and an active OneDrive site [S-592]. Notebooks: a Microsoft Copilot or Copilot Chat license [S-592], plus a SharePoint or OneDrive service plan to create them [S-568] | GA; up to 90 minutes, or 24 hours when no policy existed; verified 2026-12-11 | [S-486], [S-568], [S-575], [S-576], [S-577], [S-592] |
| Enable code previews for AI-generated content in Microsoft Copilot Chat and Copilot Pages | Copilot app | Cloud Policy *Enable code previews for AI-generated content in Microsoft Copilot Chat and Copilot Pages* in the Microsoft 365 Apps admin center | Users and groups | Enabled | Disabled for rollout until the coverage test passes; then Enabled for all users | Same | Same | Same | On | Office Apps Administrator | Not stated in the cited Microsoft guidance (2026-12-13) | GA; up to 90 minutes, or 24 hours when no policy existed; verified 2026-12-11 | [S-575] |

### Copilot settings register: rationale

| Setting | Why | Trade-off | Deviate when | Approver | Verify | Roll back |
|---|---|---|---|---|---|---|
| Copilot Frontier | Preview features get a [section 11 evaluation](../11-continuous-evaluation/adoption-decisions.md) in the [section 07 Frontier subset](../07-adoption-change/champions-and-community.md) before broad exposure, starting at Controlled pilot as [section 10](../10-roadmap-maturity/capabilities-and-controls.md) sets, once the Foundation controls are in place | Slower access for enthusiasts outside the subset, and no Frontier features during Foundation | Enrolling the subset before Controlled pilot is a deviation; widen only through a section 11 adoption decision, never tenant-wide; regulated business units stay out while Frontier lacks ISO 27001, 27002, 27018, and HIPAA BAA coverage | AI council | Foundation records the observed state before configuration, then verifies *Turn on Frontier* is off. From Controlled pilot, the entry shows *Specific users and groups* with only `<frontier-subset>`; after 3 hours, a member sees a Frontier feature and a non-member doesn't | Remove the group or turn Frontier off; the change applies within 3 hours |
| Microsoft Copilot self-service purchases | Licenses follow the [section 03 entitlement and wave plan](../03-licensing-and-cost/entitlements-and-license-planning.md), and self-bought licenses bypass the cost owner and showback | Blocks individual initiative | *Allow trials only* during a funded discovery phase, after consulting the cost owner | platform owner | Re-run `Get-MSCommerceProductPolicies -PolicyId AllowSelfServicePurchase` and verify `Disabled` for the same product ID (*Do not allow* in the UI); allow up to 72 hours to apply | Restore the previously approved per-product value; licenses bought meanwhile go through the [license lifecycle](../03-licensing-and-cost/license-lifecycle.md) |
| Pin Microsoft Copilot Chat | Microsoft pins Copilot Chat in the Microsoft 365 apps for every tenant | Not applicable | Not applicable: Microsoft enforces it | none | Copilot Chat is pinned in the Microsoft 365 apps | Not applicable: it can't be unpinned |
| Pin the Microsoft Copilot app to the Windows taskbar | Copilot Chat is everyone's default entitlement, and being easy to find drives adoption | Users see the pin before training | Hold until the [section 07 launch communication](../07-adoption-change/communication-templates.md) goes out | platform owner | A test Intune-managed Windows 11 device with the app installed shows the pin within 8 hours | Set *Do not pin*, then check a test device |
| Microsoft Copilot in admin centers | An agent acting in admin centers needs evaluation like any new tool, so the North Star deliberately changes Microsoft's default (on for all admins) | Admins wait for the productivity gain | Earlier use requires an AI council-approved deviation; scope the agent in the registry using the [Agent 365 settings baseline](../04-governance-operating-model/agent-365-settings.md) | AI council | Expect Off and no access for a test admin until Controlled pilot with a passing section 11 evaluation, unless there is an approved early-use deviation. Then check the tenant-wide setting is On and an eligible test admin can open the agent. | Restore the previously approved value in the same entry; if rolling back enablement, set it to Off and verify a test admin can't open the agent. The agent asks before every write when enabled. |
| Copilot in Bing, Edge, and Windows | The entry only points to where those experiences are configured | Not applicable | Not applicable: Microsoft enforces it | none | The entry is still information only | Not applicable: nothing to change |
| Copilot in Edge | One home per topic: the Edge and Copilot key baseline (#34) owns the value | Not applicable | Decided at the linked home | none | In Settings > Microsoft Edge > Configuration policies, compare the assigned Edge policy and its scope to the approved change record; if none, record the observed configuration | Restore the recorded prior configuration and assignment in the Edge management service |
| Copilot pay-as-you-go billing | One home per topic: the pay-as-you-go baseline (#36) owns the value | Not applicable | Decided at the linked home | none | In Billing & usage > Pay-as-you-go services, check the Copilot policy and its assigned audience against the approved billing record; if no policy or approval exists, record what is present | Restore the previously approved billing policy and assignments at Billing & usage; no rollback in Copilot > Settings |
| Access to usage-based billing experiences | One home per topic: the usage-based billing baseline (#27) owns the value; this setting controls who may request a spending policy, not who has access | Not applicable | Decided at the linked home | none | In Copilot > Settings > All settings > Access to usage-based billing experiences, compare the saved request audience and any selected users and groups with the approved record; if none exists, record the observed audience. Allow up to 24 hours for changes to apply [S-591] | Restore the previous request audience and any selected users and groups in the same entry; allow up to 24 hours, then recheck. Leave the spending policy unchanged |
| Microsoft Security Copilot | One home per topic: the North Star scope excludes Microsoft Security Copilot | Not applicable | Decided at the linked home | none | The entry, if shown, still only opens the Security Copilot portal | Not applicable |
| Agents | The [Agent 365 settings baseline](../04-governance-operating-model/agent-365-settings.md) owns agent access and the registry. | Not applicable | Decided at the linked home | none | In Copilot > Settings > Data access > Agents, check the effective access setting and scope against the approved record; if none, record the observed state. Check corresponding agent assignments in Agents > All agents > Registry where applicable. | Restore the prior access setting and scope in the same entry; restore any agent-specific assignment in Agents > All agents > Registry. |
| AI providers operating as Microsoft subprocessors | One home per topic: the control baseline already decides each provider | Not applicable | Decided at the linked home | none | Open the entry and compare each provider's setting with the control baseline or its approved exception | Restore the previously approved value for each changed provider in the same entry |
| AI providers operating as independent processors | One home per topic: the control baseline already decides each provider | Not applicable | Decided at the linked home | none | Open the entry and compare each provider's setting with the control baseline or its approved exception | Restore the previously approved value for each changed provider in the same entry |
| Web search for Microsoft Copilot and Microsoft Copilot Chat | One home per topic: the control baseline owns the value; this row adds the Cloud Policy path, scope, and role | Not applicable | Decided at the linked home | none | Compare the effective *Allow web search in Copilot* policy and assignment with the control baseline or approved exception; check web search with a prompt that needs current web data | Restore the prior Cloud Policy value and assignment and re-test; Learn states no propagation time |
| Azure DevOps data in Microsoft 365 Copilot | It's a new data source, and section 02 keeps new tools off until evaluated | Engineers wait for Azure DevOps grounding | None before the section 11 evaluation; widen beyond `<engineering-groups>` only through a section 11 adoption decision | AI council | Foundation records the observed default; the entry shows no users, then only `<engineering-groups>` after the evaluation | Set *No users* |
| People Skills in Microsoft Copilot | It infers skills from people's work data, which raises works council and privacy questions | No skills-based discovery | After the [section 09 privacy review](../09-measurement-kpis/measurement-privacy.md), and with AI council approval | AI council | Foundation records the observed state. Under Settings > Viva > Data management > People Skills, verify either incomplete setup or that user experiences and AI inferencing are both Off for the organization. If a deviation is approved, verify both settings and their effective scope against the decision. Check with test users after up to 72 hours end to end. | To end enablement, turn off AI inferencing and user experiences; turning user experiences off permanently deletes historical user-level data [S-581]. |
| Recommendations for Microsoft Copilot licensing | It feeds the [section 03 entitlement](../03-licensing-and-cost/entitlements-and-license-planning.md) and [reclamation](../03-licensing-and-cost/license-lifecycle.md) decisions, and only admins with license permissions see it | Uses activity data for license recommendations | When the section 09 privacy review or a works council rejects activity-based recommendations | platform owner | Foundation records the observed default; the Readiness tab shows recommendations within 72 hours | Turn it off |
| Data security and compliance | One home per topic: [Data protection](./data-protection.md) owns the Microsoft Purview protections | Not applicable | Decided at the linked home | none | Open the shortcut and confirm it lands in the Microsoft Purview portal; review protections there against Data protection | Not applicable in Copilot > Settings: it is a shortcut; revert policy changes in Purview |
| Copilot in Power Platform and Dynamics 365 | One home per topic: the North Star scope excludes Copilot in Dynamics 365 and Power Platform | Not applicable | Decided at the linked home | none | The entry still only links to the Power Platform admin center | Not applicable |
| Copilot image generation | Image creation is a common content task, and blocking it pushes users to unmanaged tools | Users can create off-brand or misleading images | When a regulated business unit or a legal review restricts generated images | AI council | Foundation records the observed default; a test user can create an image in Copilot | Prevent image generation |
| Screen and camera sharing | Vision sends screen and camera images to Copilot, and Learn states no DLP, audit, retention, or eDiscovery coverage for them | Users can't show Copilot their screen or camera | None before the section 11 evaluation | AI council | Foundation records the observed default. Until Controlled pilot with a passing section 11 evaluation and coverage test, verify Off and no screen or camera sharing for a test user. After enablement, verify On and that both sharing options work in the supported experience. | Turn it off; voice stays on, and audio and video already captured are kept 48 hours for feedback |
| Advanced package uploads | Packages with actions or an MCP server can act on data, so only the [release pipeline](../06-extensibility/release-pipeline.md) and makers testing it upload them | Makers outside the test group can't try advanced packages | Add a `<maker-sandbox-group>` for a [maker enablement](../06-extensibility/maker-enablement.md) cohort; membership changes of the named groups go to the platform owner | AI council | Foundation records the observed default; the entry lists only the named groups, and a non-member can't upload a package with actions | Set *No users*, or remove the added group |
| Copilot in Teams meetings | One home per topic: the [Teams policy baseline](./teams-meeting-policy-baseline.md) owns the value | Not applicable | Decided at the linked home | none | Confirm the shortcut lands in the Teams admin center; under Meetings > Meeting policies, compare the effective Copilot meeting policy and assignment to the linked baseline and the approved record | No rollback on the shortcut; restore the previous setting and assignment in the Teams meeting policy |
| Copilot custom dictionary | Organization terms such as product names and acronyms improve Copilot in Teams meetings | The platform owner maintains the list | When the 1,000-term limit per language forces a choice between business units' terms | platform owner | Each language's dictionary is uploaded and holds no confidential or personal terms | Remove the dictionary; the change applies within 24 hours |
| Copilot diagnostics logs | A submission sends a user's prompts, responses, content samples, and logs to Microsoft and temporarily overrides their [in-product feedback policies](./control-baseline.md#control-baseline-default-settings) | Slower Microsoft support investigations | Never as a standing practice; each submission follows a security and compliance review of its support case | platform owner | Each submission is recorded in its support case with its review | Stop submitting; the user's feedback policies apply again after the temporary override |
| Search | One home per topic: the Microsoft Search owner manages search and item insights for all of Microsoft 365, not only Copilot | Not applicable | Decided at the linked home | none | Under Settings > Search & intelligence, compare Microsoft Search configuration and the scope of item insights to the Microsoft Search owner's approved record | Restore the prior configuration and scope at the same surface; allow up to 48 hours for item insights changes |
| Create (brand kit) | Brand kits keep Create output on brand, and only the brand team should define them | The brand team maintains the kits and the organization assets library | When a business unit runs its own brand and needs its own managers group | platform owner | At Foundation, record the observed *Restrict brand kit creation* state before changing it. Verify both policies target all users, are Enabled, and name the group email; check priority 0 for the elevated-role policy. Within 24 hours a test manager can create a kit, and a non-member can use it but can't create one. | Restore the previous policy values, assignments, and priority; allow up to 24 hours. |
| Copilot key | One home per topic: the Edge and Copilot key baseline (#34) owns the value | Not applicable | Decided at the linked home | none | In Windows policy or the Intune settings catalog, check the assigned Copilot key policy and verify how the key behaves on an in-scope test device; compare with the approved record or capture the observed behavior | Restore the prior policy value and assignment at the same device-management surface |
| Create and view Copilot Pages and Copilot Notebooks | Pages and Notebooks turn Copilot answers into shared work, and Purview supports eDiscovery, retention, DLP, and audit for them | Sensitivity labels cover Pages only, information barriers aren't supported, and content from before November 2025 sits in a SharePoint Embedded container named `Loop` | When the coverage test fails, or a business unit needs information barriers; keep it Disabled for that group, and review that group's permissions on existing Pages and Notebooks separately, because Disabled doesn't remove access to them [S-575] | AI council | In Foundation, run the coverage test against the applicable storage, including retention evidence for OneDrive and any legacy `Loop` content. Verify the rollout audience can't create Pages or Notebooks before a pass and can create and view them after enablement; while the policy is Disabled, existing items stay viewable and editable for people with permission [S-575]. Allow up to 90 minutes, or 24 hours if no policy existed. | Set the Cloud Policy to Disabled for the affected audience and remove any overriding test configuration; after propagation, recheck that the audience can't create Pages or Notebooks. Existing items aren't deleted and stay accessible to people with permission, so review their sharing separately if access must end [S-575]. |
| Enable code previews for AI-generated content in Microsoft Copilot Chat and Copilot Pages | Previews let users check generated code and lightweight apps inside Chat and Pages instead of copying them into unmanaged tools | Learn states no Purview coverage for previewed code, so the coverage test carries that risk | When the coverage test fails or a security review restricts generated apps; disable it for the affected groups | AI council | In Foundation, run the coverage test for code previews. Verify the rollout audience cannot render previews before a pass and can render them in Chat and Pages after enablement. Allow up to 90 minutes, or 24 hours if no policy existed. | Set the Cloud Policy to Disabled for the affected audience and remove any overriding test configuration; recheck that previews and lightweight apps no longer render. |

## Recommendations

1. Configure a new tenant from the values table in Foundation, and record the observed state of every default that Learn doesn't state in that row's Verify step.
2. Keep every Off until evaluated row off until the gate its row names passes: a [section 11 evaluation](../11-continuous-evaluation/adoption-decisions.md) for most rows, and the [section 09 privacy review](../09-measurement-kpis/measurement-privacy.md) with AI council approval for People Skills. Copilot Frontier is the exception: it opens for `<frontier-subset>` at Controlled pilot without a prior evaluation. Run the coverage test before Pages, Notebooks, and code previews go on.
3. Create the placeholder groups the rows name (`<frontier-subset>`, `<brand-managers>`, `<engineering-groups>`, `<maker-sandbox-group>`, `<maker-test-group>`, and `<release-pipeline-identities>`) and record their tenant names in the organization-specific annex.
4. Compare the tenant with the register at each [gate review](../10-roadmap-maturity/gate-reviews.md), and record every difference as a deviation with the approver its row names.
5. Change a Linked elsewhere value only at its home: the control baseline, data protection, or the companion baseline the row names.

## Diagrams

### D-05-21 – Copilot settings map

**Tier**: generic

```mermaid
flowchart LR
    ADM["Admin center Copilot settings"]
    subgraph UA["User access"]
        UA1{{"Copilot Frontier: Off until evaluated"}}
        UA2>"Microsoft Copilot self-service purchases: Off"]
        UA3(["Pin Microsoft Copilot Chat: Fixed"])
        UA4["Pin the Microsoft Copilot app to the Windows taskbar: On"]
        UA5{{"Microsoft Copilot in admin centers: Off until evaluated"}}
        UA6(["Copilot in Bing, Edge, and Windows: Fixed"])
        UA7[/"Copilot in Edge: Linked"/]
        UA8[/"Copilot pay-as-you-go billing: Linked"/]
        UA9[/"Access to usage-based billing experiences: Linked"/]
        UA10[/"Microsoft Security Copilot: Linked"/]
    end
    subgraph DA["Data access"]
        DA1[/"Agents: Linked"/]
        DA2[/"AI providers operating as Microsoft subprocessors: Linked"/]
        DA3[/"AI providers operating as independent processors: Linked"/]
        DA4[/"Web search for Microsoft Copilot and Microsoft Copilot Chat: Linked"/]
        DA5{{"Azure DevOps data in Microsoft 365 Copilot: Off until evaluated"}}
        DA6{{"People Skills in Microsoft Copilot: Off until evaluated"}}
        DA7["Recommendations for Microsoft Copilot licensing: On"]
        DA8[/"Data security and compliance: Linked"/]
        DA9[/"Copilot in Power Platform and Dynamics 365: Linked"/]
    end
    subgraph CA["Copilot actions"]
        CA1["Copilot image generation: On"]
        CA2{{"Screen and camera sharing: Off until evaluated"}}
        CA3("Advanced package uploads: Scoped")
        CA4[/"Copilot in Teams meetings: Linked"/]
    end
    subgraph OS["Other settings"]
        OS1["Copilot custom dictionary: On"]
        OS2>"Copilot diagnostics logs: Off"]
    end
    subgraph AP["Copilot app"]
        AP1[/"Search: Linked"/]
        AP2["Create (brand kit): On"]
        AP3[/"Copilot key: Linked"/]
        AP4["Create and view Copilot Pages and Copilot Notebooks: On"]
        AP5["Enable code previews for AI-generated content in Microsoft Copilot Chat and Copilot Pages: On"]
    end
    subgraph SV["Services and owning homes"]
        CO["Commerce policy service"]
        OP["Office app policy service"]
        MA["Meetings admin"]
        BM["Browser management"]
        CP["Compliance portal"]
        EE["Employee experience admin"]
        BI["Billing"]
        LC["Low-code admin"]
        SA["Security AI portal"]
        SR["Search admin"]
        DM["Device management"]
        AG["Agent settings baseline (#24)"]
        UB["Usage-based billing baseline (#27)"]
        CB["Control baseline default settings"]
    end
    ADM --> UA & DA & CA & OS & AP
    UA2 -.-> CO
    DA4 & AP2 & AP4 & AP5 -.-> OP
    CA4 -.-> MA
    UA7 -.-> BM
    DA8 -.-> CP
    DA6 -.-> EE
    UA8 -.-> BI
    UA9 -.-> UB
    DA1 -.-> AG
    DA2 & DA3 -.-> CB
    DA9 -.-> LC
    UA10 -.-> SA
    AP1 -.-> SR
    UA4 & AP3 -.-> DM
```

**Legend**: Shapes and tags show each row's value class: rectangle "On" (on for everyone in scope from Foundation), rounded rectangle "Scoped" (on only for named groups), hexagon "Off until evaluated", flag "Off" (a decided Off at every stage), stadium "Fixed" (Microsoft enforces it), and parallelogram "Linked" (another page, companion baseline, or service holds the value). Solid arrows group settings by category on the left; dashed arrows point to services or owning homes on the right.

**Caption**: Supports deciding which Copilot settings to set, scope, keep off until evaluated, or leave to another home. See [DR-144](../12-appendix/decision-log.md#dr-144--copilot-settings-register) for the value classes and governance rationale.

**Description**: Five categories list the settings on the left. On the right, User access hands self-service purchases to commerce policy, the taskbar pin to device management, Copilot in Edge to browser management, pay-as-you-go to billing, usage-based access to its companion baseline, and Security Copilot to the security AI portal. Data access hands Agents to its companion baseline, both AI provider settings to the control baseline, web search to the Office app policy service, People Skills to employee experience admin, data security and compliance to the compliance portal, and Power Platform and Dynamics 365 to low-code admin. Copilot actions hands Teams meetings to meetings admin. Other settings have no handoff. Copilot app hands Search to search admin, the Copilot key to device management, and the brand kit, Pages and Notebooks, and code previews to the Office app policy service.

**Sources**: Facts only: [S-486], [S-575], [S-585], [S-588].

### D-05-22 – Copilot settings in Microsoft products

**Tier**: product-specific

![Copilot settings map in Microsoft products: the Microsoft 365 admin center leads to five categories on the left, with value-class shapes and dashed arrows to the Microsoft services and owning North Star homes on the right. The description below lists the destinations.](./diagrams/copilot-settings-baseline.drawio.svg)

**Steps**:

1. The AI Administrator opens Copilot > Settings in the Microsoft 365 admin center [S-486].
2. User access settings set who gets Frontier, purchases, pins, and the Admin agent.
3. Data access settings decide which data sources and providers Copilot uses.
4. Copilot actions settings decide image generation, Vision (screen and camera sharing), and package uploads.
5. Other settings hold the custom dictionary and diagnostics logs.
6. Copilot app controls hand off to Cloud Policy in the Microsoft 365 Apps admin center [S-575].
7. Linked settings hand off to their owning services and North Star homes.

**Legend**: Boundary boxes are the admin center's categories, and numbered markers match the Steps list. Shapes and tags show each setting's value class, as in D-05-21: rectangle "On", rounded rectangle "Scoped", hexagon "Off until evaluated", flag "Off", stadium "Fixed", and parallelogram "Linked"; the Value class key repeats them. Solid arrows lead to the categories on the left; dashed arrows point to the controlling service or a documented home (outlined text box) on the right. Icons ([icon register](../12-appendix/icon-register.md)): Azure [S-005], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows where each Copilot setting is set in Microsoft products, and which service holds the value when it isn't Copilot > Settings. See [DR-144](../12-appendix/decision-log.md#dr-144--copilot-settings-register) for the decisions this map implements.

**Description**: The AI Administrator opens Copilot > Settings in the Microsoft 365 admin center and reviews the five categories on the left. Handoffs on the right show MSCommerce for self-service purchases, Intune for the taskbar pin and Copilot key, the Edge management service for Copilot in Edge, Billing & usage for pay-as-you-go (#36), the usage-based billing baseline (#27), the Security Copilot portal, the Agent 365 settings baseline (#24), and Control baseline default settings for both AI provider rows. The remaining destinations are Microsoft 365 Apps admin center Cloud Policy (web search, brand kit, Pages and Notebooks, code previews), Viva settings (People Skills), Microsoft Purview (data security and compliance), the Power Platform admin center, the Teams admin center, and Search & intelligence in the Microsoft 365 admin center.

**Sources**: [S-002], [S-005], [S-073], [S-486], [S-559], [S-575].

## Security, governance, and measurement implications

The register is Foundation evidence for the [stage criteria](../10-roadmap-maturity/stage-criteria.md), and each [gate review](../10-roadmap-maturity/gate-reviews.md) checks the tenant against it. Deviations follow [approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md), with the approver each row names. New data sources, providers, and agents stay off until a [section 11 evaluation](../11-continuous-evaluation/adoption-decisions.md) passes, and People Skills waits for the [section 09 privacy review](../09-measurement-kpis/measurement-privacy.md). Licensing recommendations feed [license lifecycle](../03-licensing-and-cost/license-lifecycle.md) decisions.

## Known limitations and status

- Not stated on Learn (2026-12-11): the Microsoft defaults for Copilot Frontier, Azure DevOps data, licensing recommendations, image generation, Screen and camera sharing, Advanced package uploads, and the *Restrict brand kit creation* Cloud Policy [S-486], [S-585]. Each row's Verify step records the observed tenant state in Foundation.
- Not stated in the cited Microsoft guidance (2026-12-13): the user license for Copilot image generation [S-486], Screen and camera sharing [S-582], Advanced package uploads [S-578], Create (brand kit) [S-585], and code previews [S-575]. The Pages and Notebooks entitlements come from their own requirements page [S-592] and, for creating notebooks, [S-568]; they aren't assumed for the other rows.
- Not stated on Learn (2026-12-11): Purview coverage (DLP, audit, retention, eDiscovery) for Screen and camera sharing content [S-582] and for code previews [S-575]. The coverage test checks it in each tenant.
- Pages and Notebooks storage: content created from November 2025 is stored in the user's OneDrive, and earlier content stays in a SharePoint Embedded container that Purview and audit show as `Loop` [S-577]. The compliance summary still describes only the container [S-576].
- Propagation times not stated on Learn (2026-12-11): Microsoft Copilot in admin centers [S-573]; Azure DevOps data; Copilot image generation; Screen and camera sharing [S-582]; Advanced package uploads [S-578]; Copilot diagnostics logs [S-584]; Copilot in Bing, Edge, and Windows; web search [S-230]; and every other Linked elsewhere row except Search and Access to usage-based billing experiences [S-486], [S-591]. Their Status says *propagation time not stated*, and their Verify step checks the applied value instead. Pin Microsoft Copilot Chat has nothing to change, though Learn still states up to 48 hours for pinning changes [S-493]. The other rows give the time Learn states.
- Access to usage-based billing experiences isn't shown on the Learn settings page [S-486]; its own article documents the path, the request audiences, the All users default, the AI Administrator role, and up to 24 hours to apply (verified 2026-12-15) [S-591].

## Deferred detail

- Deferred: Tenant group names behind the register's placeholder groups, and tenant-specific values (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Security, compliance, and responsible AI overview](./index.md)
- [Control baseline](./control-baseline.md)
- [Data protection](./data-protection.md)
- [Teams policy baseline](./teams-meeting-policy-baseline.md)
- [Adoption decisions](../11-continuous-evaluation/adoption-decisions.md)
- [Gate reviews](../10-roadmap-maturity/gate-reviews.md)
- [Entitlements and license planning](../03-licensing-and-cost/entitlements-and-license-planning.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-066] Microsoft Copilot pay-as-you-go overview: https://learn.microsoft.com/en-us/copilot/plan/pay-as-you-go-overview
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-157] Microsoft Copilot Readiness Report: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-readiness
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-230] Data, privacy, and security for web search in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/manage-public-web-access
- [S-486] Configure Microsoft Copilot settings in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/copilot/implement/configure-copilot-admin-center
- [S-493] Pin Microsoft Copilot Chat in the Microsoft 365 apps: https://learn.microsoft.com/en-us/copilot/implement/pin-copilot-chat-navbar
- [S-555] What is Microsoft Security Copilot?: https://learn.microsoft.com/en-us/copilot/security/microsoft-security-copilot
- [S-557] FAQs about AI capabilities in Dynamics 365: https://learn.microsoft.com/en-us/dynamics365/copilot/faqs-about-ai-dynamics365
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
- [S-568] Get started with Microsoft Copilot Notebooks: https://support.microsoft.com/en-us/microsoft-365-copilot/get-started-with-microsoft-365-copilot-notebooks
- [S-573] Microsoft 365 Admin agent: https://learn.microsoft.com/en-us/copilot/manage/copilot-ai-admin-agent
- [S-575] Manage Copilot Pages and Copilot Notebooks in your organization: https://learn.microsoft.com/en-us/microsoft-365/loop/cpcn-admin-configuration
- [S-576] Summary of governance, lifecycle, and compliance capabilities for Copilot Pages and Copilot Notebooks: https://learn.microsoft.com/en-us/microsoft-365/loop/cpcn-compliance-summary
- [S-577] Overview of Copilot Pages and Copilot Notebooks storage: https://learn.microsoft.com/en-us/microsoft-365/loop/cpcn-storage
- [S-578] Manage advanced package uploads for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/manage/configure-copilot-advanced-package-uploads
- [S-579] Pin Microsoft Copilot to the Windows taskbar: https://learn.microsoft.com/en-us/copilot/implement/pin-copilot-taskbar
- [S-580] Self-service purchase FAQ: https://learn.microsoft.com/en-us/microsoft-365/commerce/subscriptions/self-service-purchase-faq
- [S-581] Manage Privacy and Sharing controls in People Skills: https://learn.microsoft.com/en-us/copilot/manage/people-skills-sharing-inferencing-controls
- [S-582] How vision in Microsoft Copilot works: https://support.microsoft.com/en-us/microsoft-365-copilot/how-vision-microsoft-365-works
- [S-583] Manage custom dictionaries for Microsoft Teams meetings and events: https://learn.microsoft.com/en-us/microsoftteams/copilot-custom-dictionary
- [S-633] Manage Microsoft Copilot in Teams meetings and events: https://learn.microsoft.com/en-us/microsoftteams/copilot-teams-transcription
- [S-584] Enable feedback for your declarative agents for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/plugins/declarative-agent-enable-feedback
- [S-585] Configure brand kit governance and organizational assets: https://learn.microsoft.com/en-us/copilot/implement/configure-brand-kit-governance-organizational-assets
- [S-586] Item insights in Microsoft Graph: https://learn.microsoft.com/en-us/graph/item-insights-overview
- [S-587] Use AllowSelfServicePurchase for the MSCommerce PowerShell module: https://learn.microsoft.com/en-us/microsoft-365/commerce/subscriptions/allowselfservicepurchase-powershell
- [S-588] Set up Microsoft Search: https://learn.microsoft.com/en-us/microsoftsearch/setup-microsoft-search
- [S-589] Customize item insights privacy in Microsoft Graph: https://learn.microsoft.com/en-us/graph/insights-customize-item-insights-privacy
- [S-590] Set Up People Skills for Your Organization: https://learn.microsoft.com/en-us/copilot/manage/people-skills-setup
- [S-591] Access requests to usage-based billing experiences: https://learn.microsoft.com/en-us/copilot/implement/request-access-usage-based-billing-experiences
- [S-592] Requirements for Copilot Pages and Copilot Notebooks: https://learn.microsoft.com/en-us/microsoft-365/loop/cpcn-requirements
