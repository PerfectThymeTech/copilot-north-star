---
title: Capabilities and controls
section: 10-roadmap-maturity
status: foundation
audience: [platform owner, security and compliance reviewer, enterprise architect, program lead, cost owner]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: The capability unlock, controls by stage, and release audience tables must stay together to answer "when can we turn this on" in one place.
---

# Capabilities and controls

## Summary

This page answers "when can we turn this on, and which controls must be on first?". Copilot Chat opens to all employees at Foundation, with agent access limited to the platform test group. Agents, skills-only plugins, Microsoft 365 Copilot, Copilot Cowork, connectors, custom integrations, and pay-as-you-go agents open for named pilot groups in the Controlled pilot and for waves from Production; unattended work waits for Agentic enterprise. Microsoft settings are mapped to each stage's mandatory controls and clauses, adding no gate criteria, with Agent 365 licensing and release audiences by stage.

## Purpose and audience

Platform owners and security and compliance reviewers configure the settings. Enterprise architects time integrations, the program lead plans unlocks in the [roadmap](./roadmap-planning.md), and cost owners plan licenses. Copilot Studio is out of scope.

## Key considerations

### Capabilities and controls: capability unlock

North Star default, adjustable, including the rules for skills, prebuilt connectors, custom integrations, and pay-as-you-go agents. Waves follow [Adoption strategy](../07-adoption-change/adoption-strategy.md); prices are in [Entitlements and license planning](../03-licensing-and-cost/entitlements-and-license-planning.md). Statuses verified 2026-11-24.

| Capability | Pilot groups from | Waves or all users from | Prerequisite controls (home) | Autonomy | License (03) | Status (date) |
|---|---|---|---|---|---|---|
| Copilot Chat prompts | – | Foundation, all employees | Audit on ([control baseline](../05-security-compliance-responsible-ai/control-baseline.md)), Copilot settings reviewed ([Copilot settings baseline](../05-security-compliance-responsible-ai/copilot-settings-baseline.md)) | Outside the rule | Microsoft 365 license | GA; pinned, can't be unpinned since January 2026 [S-493], [S-486] |
| Agents in Copilot Chat (prebuilt, custom, Agent Builder) | Controlled pilot | Production | User access group; sharing limits ([maker enablement](../06-extensibility/maker-enablement.md)); tier approval ([approvals](../04-governance-operating-model/approvals-and-exceptions.md)) | Per agent tier | Public-data agents included; tenant-data agents pay-as-you-go [S-485] | GA; creation can't be turned off separately [S-087], [S-265] |
| Pay-as-you-go Copilot Chat agents | Controlled pilot | Production, approved wave groups | Billing policy, budget, alerts ([credit budgeting](../03-licensing-and-cost/credit-budgeting-and-forecasting.md)); agent approved and scoped by [S04 User access](../04-governance-operating-model/agent-365-settings.md#agent-365-settings). Keep billing wave-scoped unless the [billing scope checks](#capabilities-and-controls-pay-as-you-go-billing-scope) pass. | Per agent tier | Azure subscription billing policy [S-066] | No preview label (only Copilot Retrieval API billing is preview); off by default; billing can cover all users or one group; budget not enforced, alerts are [S-492], [S-066] |
| Microsoft 365 Copilot | Controlled pilot | Production, by wave | License groups ([license lifecycle](../03-licensing-and-cost/license-lifecycle.md)); section 05 Controlled pilot controls | Prompts outside the rule | Add-on license [S-061] | GA |
| Skills-only plugins (catalog, Low tier) | Controlled pilot | Production | Catalog approval ([publishing and catalog](../06-extensibility/publishing-and-catalog.md)) | Low | Host license or credits [S-269] | GA [S-042] |
| Personal skills | With Copilot Chat (Foundation) and Cowork access (Controlled pilot) | Same | Outside the catalog ([publishing and catalog](../06-extensibility/publishing-and-catalog.md)) | Low | Host license or credits [S-269] | GA in Copilot Chat [S-133] and Cowork [S-021] |
| Copilot Cowork | Controlled pilot | Production, by wave | Spending policy group that selects Cowork ([spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)); browsing policies and DLP ([control baseline](../05-security-compliance-responsible-ai/control-baseline.md)) | Medium | Microsoft 365 Copilot plus usage-based billing [S-045] | GA for work accounts; a policy at any limit grants access; customize the default setup first [S-006], [S-045], [S-064] |
| Prebuilt connectors (Copilot connectors, Cowork connectors), read-only or write-capable | Controlled pilot | Production | Integration record, owner, tier ([integration operations](../08-integration-workflows/integration-operations.md)); tier approval; source permissions reviewed ([oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md)) | Per tier | Copilot license or pay-as-you-go [S-270] | Per connector type ([connectors and actions](../06-extensibility/connectors-and-actions.md)) |
| Custom integrations (MCP servers, custom-engine agents, connector back ends, automation workflows) | Controlled pilot | Production, once the [release pipeline](../06-extensibility/release-pipeline.md) is live for Medium and High | Integration record and [reference design](../08-integration-workflows/reference-designs.md); tier approval | Per tier | Host license plus hosting cost ([showback](../03-licensing-and-cost/usage-tracking-and-showback.md)) | North Star design |
| Multi-step or scheduled work with approval | Controlled pilot | Production, all waves | Medium-tier approval ([risk tiers](../04-governance-operating-model/risk-tiers.md)) | Medium | Per capability | Cowork asks before sensitive actions [S-119] |
| Unattended work | – | Agentic enterprise only | High-tier approval, agent identity with sponsor, risk signals, tested block ([sustain and revert](./sustain-and-revert.md)) | High | Agent 365 or Microsoft 365 E7 for its users ([purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md)) | Agent 365 GA [S-024]; risk view rolling out (verified 2026-11-24) [S-082] |

A request to enable a capability before its stage goes through a section 04 exception or a scoped pilot under that stage's controls ([Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)).

### Capabilities and controls: Copilot Chat and agent access

North Star default, adjustable: Copilot Chat is open to all employees from Foundation, as Microsoft's default, once audit is on and the Copilot settings are reviewed against the [Copilot settings baseline](../05-security-compliance-responsible-ai/copilot-settings-baseline.md); promotion and the light track follow [Adoption strategy](../07-adoption-change/adoption-strategy.md). For agent access, follow the [Agent 365 settings baseline](../04-governance-operating-model/agent-365-settings.md#agent-365-settings) from the Foundation test group through Scale. User access doesn't control Agent Builder creation independently [S-265]. Researcher and Analyst sit outside agent settings and need a Microsoft 365 Copilot license [S-083].

### Capabilities and controls: Foundation agent access enforcement

North Star default, adjustable:

1. User access: "Specific users or groups", with only the platform test group, including designated maker testers [S-087]. Maker status alone doesn't grant access.
2. Agent Builder sharing: "No users" [S-265]; pay-as-you-go billing stays off, its default [S-066].
3. Test an unlicensed maker account and a licensed maker account outside the test group. Try opening and creating an agent with each. The test passes only if neither can open or create an agent. The record (date, placeholder accounts, result) evidences the security clause "agent access test recorded" at the Foundation gate, from Foundation to Controlled pilot ([Evidence packs](./evidence-packs.md)).
4. A failed test becomes a section 04 exception with an expiry and two compensating controls: no org-wide sharing and a weekly registry review [S-082].

Reason: Microsoft doesn't document what these settings cover (see Known limitations).

### Capabilities and controls: pay-as-you-go billing scope

At Production, approval and S04 still limit metered-agent access to approved wave groups. Before broadening billing, the platform owner verifies that [showback and reclamation](../03-licensing-and-cost/usage-tracking-and-showback.md) are running and records an isolated tenant test with no production data. Make both in-wave and out-of-wave test accounts billing-eligible and give them the same test-agent assignment, without widening S04. An approved wave account must be able to run the metered agent; out-of-wave accounts, including one without a Microsoft 365 Copilot add-on, must not. If the test is missing, inconclusive, or fails, keep billing wave-scoped; if that scope can't be enforced, hold expansion. Broader billing never authorizes a broader agent audience.

### Capabilities and controls: autonomy per stage

North Star default, adjustable. The rule covers agents and Cowork only and uses the autonomy criterion in [Risk tiers](../04-governance-operating-model/risk-tiers.md); Copilot Chat prompts without agents are outside it.

- **User-initiated work reviewed by the user (Low)**: named pilot groups from the Controlled pilot, waves from Production.
- **Multi-step or scheduled work with approval before sensitive actions (Medium, the Cowork default)**: named pilot groups from the Controlled pilot, all waves from Production.
- **Unattended work (High)**: Agentic enterprise only.

### Capabilities and controls: Microsoft controls by stage

North Star default, adjustable (the controls mapping). Tags name what a setting realizes on [Stage criteria](./stage-criteria.md): MC (a mandatory control), 05 (a section 05 baseline control for the stage, for the risk tiers in use), or clause (an evidence clause). Other settings are labeled "recommended, not a gate criterion"; the table adds no gate criterion. Configuration stays in sections 04 to 06 and 08, starting from [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md).

| Stage | Microsoft Entra | Microsoft Purview | Microsoft Agent 365 | Microsoft 365 admin center |
|---|---|---|---|---|
| Foundation | Security groups for test, pilot, and wave scopes (MC); user consent limited to verified publishers (05) [S-109]; Conditional Access in report-only (security clause) [S-490] | Audit on (MC, 05) [S-103]; DSPM data risk assessment (MC, 05) [S-106] | Registry visible (MC: asset inventory) [S-082]; unapproved plugins and MCP servers blocked (05) [S-084]; ownership rules (recommended, not a gate criterion; Agent 365) [S-087], [S-081] | User access for the test group only, Agent Builder sharing "No users", pay-as-you-go off (MC, security clause) [S-087], [S-265]; Copilot settings reviewed against the [Copilot settings baseline](../05-security-compliance-responsible-ai/copilot-settings-baseline.md) (MC) [S-486]; spending policies customized (MC, 05) [S-064] |
| Controlled pilot | Conditional Access (MFA, compliant device) enforced for pilot groups (MC, 05, security clause) [S-114] | Default label and auto-labeling (MC, 05, security clause) [S-102]; DLP for Copilot in simulation, then on (MC, 05) [S-101]; retention for Copilot experiences (05) [S-104]; audit review (MC) [S-488] | Pilot agents registered with owners (extensibility and integration clauses) [S-082]; per-agent availability for pilot groups (MC: ring-scoped rollout) [S-382] | User access and Cowork spending policy for pilot groups, with alerts (MC, cost clause) [S-087], [S-045]; pay-as-you-go billing policy for one pilot group (cost clause) [S-492]; Frontier for the Frontier subset (recommended, not a gate criterion) [S-223] |
| Production | Conditional Access for all users (MC, security clause) [S-114]; Microsoft Entra Agent ID sponsors for High-tier agents (05) [S-116] | Audit retention policy verified (security clause) [S-454]; Insider Risk Management risky AI usage policy for Medium tier (05) [S-225] | No agents without owners (governance clause) [S-082]. Hold High-tier publication until the reviewer verifies required licenses, Entra authentication and runtime enforcement against the [Agent 365 baseline](../04-governance-operating-model/agent-365-settings.md#agent-365-policies). Manual registry review is for inventory and follow-up only. | User access and spending policy groups widened per wave (MC: ring-scoped rollout); showback and license reclamation (cost clause) |
| Scale | Access reviews of license and spending policy groups (MC: quarterly access review) [S-202] | DSPM assessment before each business unit's wave (05) [S-106]; enforced DLP for regulated units (security clause) [S-101] | Registry reconciled with the inventory (MC, cross-cutting) [S-082] | Agent Builder sharing widened (extensibility clause) [S-265] |
| Agentic enterprise | Agent identity disabled in the block test (MC) [S-374]; Conditional Access for agents (recommended, not a gate criterion) [S-116] | Audit and DSPM findings feed continuous evaluation (MC) | Risk signals (MC: runtime risk monitoring) [S-082]; tested block (MC) [S-086] | Cowork access removal tested (MC) [S-045]; release preferences reviewed (recommended, not a gate criterion) [S-224] |

Section 05 controls outside these four products: compliant devices in Microsoft Intune [S-107], browsing policies for Cowork browser tasks [S-115], and built-in prompt injection protections at the Controlled pilot [S-117]; Defender runtime protection for High-tier agents at Production [S-227].

| Product | License (03) | Status (2026-11-24) |
|---|---|---|
| Microsoft Entra | Conditional Access: Microsoft Entra ID P1 [S-465]; access reviews: Microsoft Entra ID Governance or Microsoft Entra Suite, some capabilities P2 [S-202]; Entra features for agents: Agent 365 [S-116] | GA; policy impact view in preview [S-490] |
| Microsoft Purview | Audit (Standard) 180 days; Audit (Premium) Copilot records 180 days by default, up to one year with a retention policy [S-103], [S-454]; DLP on labeled files needs E5-level licensing, DLP for prompts covers Copilot Chat users [S-101], [S-236] | DSPM GA [S-491]; DLP for prompts in preview, rolling out [S-101] |
| Microsoft Agent 365 | [Agent 365 licensing by stage](#capabilities-and-controls-agent-365-licensing-by-stage) | GA, commercial, per user [S-024] |
| Microsoft 365 admin center | Cowork: Microsoft 365 Copilot license and usage-based billing [S-045], [S-006]; pay-as-you-go: Azure subscription billing policy [S-066], [S-492] | Frontier in preview [S-223] |

### Capabilities and controls: Agent 365 licensing by stage

- **Every stage**: the core registry and governance actions, including block, come with the Microsoft cloud subscription [S-081].
- **From Production**: the [High-tier agent controls](../05-security-compliance-responsible-ai/control-baseline.md) require Agent 365, standalone or in Microsoft 365 E7 [S-081]. A registry review cannot replace the [High publication checks](../04-governance-operating-model/agent-365-settings.md#agent-365-policies).
- **Agentic enterprise**: users of unattended agents need Agent 365 (Microsoft 365 E7 or stand-alone; [purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md)), because runtime risk monitoring needs its risk signals and the manual fallback can't provide them [S-082].

### Capabilities and controls: release audiences

North Star default, adjustable:

| Audience | Who | From stage | Home |
|---|---|---|---|
| Frontier | Named pilot groups and the Frontier subset; never regulated data or production processes | Controlled pilot | [Champions and community](../07-adoption-change/champions-and-community.md) |
| Standard release | Everyone else (default) | Foundation | Microsoft default [S-224] |
| Deferred release | Groups that need time to prepare, for the services it covers | Any stage | [Pilots and release timing](../11-continuous-evaluation/pilots-and-release-timing.md) |

- **Frontier**: preview; scoped to all users or specific users and groups; Frontier agents published since 2026-03-29 reach only enrolled users; doesn't override agent settings; no SLA or HIPAA BAA coverage (verified 2026-11-24) [S-223].
- **Deferred release**: about 30 days' delay for deferred-eligible major updates of Outlook, OneDrive, SharePoint, Office for the web, Teams, and the admin center; up to 10,000 exceptions; coverage of Copilot Chat, agents, and Cowork not documented by Microsoft (verified 2026-11-24) [S-224].
- **Targeted release** retires in January 2027 [S-224]. Preview and Frontier capabilities stay with these audiences until general availability, even after section 11 adopts them ([pilot result rule](../11-continuous-evaluation/pilots-and-release-timing.md)).

## Recommendations

1. Record the Foundation tenant test with both test accounts before the Foundation gate.
2. Customize the default spending policy before activating usage-based billing, so Cowork reaches only named groups [S-064].
3. Widen agent access, spending policies, and billing policies group by group per wave; none reaches All users before Production.
4. Map every new Microsoft setting to a mandatory control or clause, or label it "recommended, not a gate criterion".
5. License Agent 365 for the users of unattended agents before the first one goes live.

## Diagrams

### D-10-13 – Capability unlock sequence by stage

**Tier**: generic

```mermaid
flowchart LR
  subgraph F["Foundation"]
    direction TB
    F1["All employees: chat prompts, personal skills"]
    F2["Agents: platform test group only"]
  end
  subgraph C["Controlled pilot"]
    direction TB
    C1["Pilot groups: licensed assistant, agents, skills-only plugins"]
    C2["Pilot groups: agentic workspace, metered agents"]
    C3["Pilot groups: prebuilt connectors, custom integrations"]
    C4["Pilot groups: multi-step work with approval"]
  end
  subgraph P["Production"]
    direction TB
    P1["Waves: pilot capabilities widened"]
    P2["Approved waves: metered agents"]
    P3["Waves: custom integrations once the pipeline is live"]
  end
  subgraph S["Scale"]
    direction TB
    S1["Organization-wide agent sharing"]
    S2["Business units deliver their own scenarios"]
  end
  subgraph A["Agentic enterprise"]
    direction TB
    A1["Unattended work, High tier only"]
  end
  F --> C
  C --> P
  P --> S
  S --> A
```

**Legend**: The boxes are the five stages in order, and the arrows show the order in which they open. Each rectangle is a capability with the audience it opens for. Product names are in the capability unlock table.

**Caption**: Supports deciding the earliest stage at which a capability may open, and for which audience.

**Description**: At Foundation, all employees get chat prompts and personal skills, and only the platform test group gets agents. In the Controlled pilot, named pilot groups get the licensed assistant, agents, skills-only plugins, the agentic workspace, metered agents, prebuilt connectors, custom integrations, and multi-step work with approval. At Production, approved waves get the pilot capabilities, including metered agents, and get custom integrations once the release pipeline is live. Billing eligibility doesn't widen agent access. At Scale, agent sharing opens organization-wide and business units deliver their own scenarios. Unattended work opens only at Agentic enterprise, as High tier.

**Sources**: North Star design; no product facts.

### D-10-14 – Microsoft controls by stage

**Tier**: product-specific

![Diagram of Microsoft controls by stage. Five stage columns run from Foundation to Agentic enterprise, with a user group at the top of each. Microsoft 365 admin center, Microsoft Entra ID, Microsoft Purview, and Microsoft Agent 365 are rows on the left. Purview audit and admin center settings open Copilot Chat to all employees at Foundation. The admin center and Entra open access for named pilot groups in the Controlled pilot and for waves at Production. Microsoft Entra ID Governance access reviews cover business units at Scale. Agent 365 risk signals and a tested block cover users of unattended agents at Agentic enterprise. Release preferences keep Frontier for the Frontier subset.](./diagrams/capabilities-and-controls.drawio.svg)

**Steps**:

1. Foundation: Copilot Chat for all employees with audit on and Copilot settings reviewed.
2. Foundation: agent access only for the platform test group; Conditional Access in report-only; DSPM assessment.
3. Controlled pilot: pilot groups get agents, Cowork through a spending policy, and pay-as-you-go agents.
4. Controlled pilot: Conditional Access enforced and DLP on for pilot groups.
5. Production: waves widen access; Conditional Access for all users; audit retention verified; owners complete.
6. Scale: access reviews of license and spending policy groups; Agent Builder sharing widened.
7. Agentic enterprise: Agent 365 risk signals and a tested block for unattended agents.
8. Release preferences keep Frontier for the Frontier subset and Standard by default.

**Legend**: The boundary boxes are the five stage columns in order, plus a left column for the control planes and release audiences. The product rows are aligned across the stage columns, and the numbered markers match the Steps list. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft Entra [S-003], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Shows which Microsoft control plane opens each capability for which audience at each stage.

**Description**: The left column holds the release audiences and the Microsoft control planes: the Microsoft 365 admin center, Microsoft Entra ID, Microsoft Purview, and Microsoft Agent 365. Each of the five stage columns has a user group at the top. At Foundation, Purview audit and the reviewed Copilot settings open Copilot Chat to all employees, and the admin center keeps agent access to the platform test group, with Conditional Access in report-only and a DSPM assessment. In the Controlled pilot, the admin center opens agents, Cowork through a spending policy, and pay-as-you-go agents to named pilot groups; Entra enforces Conditional Access for them, and Purview DLP is on. At Production, the admin center widens access to the waves, with Conditional Access for all users, audit retention verified, and owners complete. At Scale, Microsoft Entra ID Governance runs access reviews of license and spending policy groups for the business units, and Agent Builder sharing widens. At Agentic enterprise, Agent 365 risk signals and a tested block cover the users of unattended agents. Throughout, the admin center's release preferences keep Frontier for the Frontier subset and Standard release for everyone else.

**Sources**: [S-002], [S-003], [S-073], [S-558], [S-559], [S-045], [S-082], [S-087], [S-101], [S-103], [S-106], [S-202], [S-223], [S-454], [S-490].

## Security, governance, and measurement implications

- A capability live before its stage is a section 04 exception with an expiry or a scoped pilot under that stage's controls.
- The tenant test, registry exports, and audit samples are group-level gate evidence ([Evidence packs](./evidence-packs.md)).
- Section 09 control KPIs show whether mandatory controls hold ([KPI catalog](../09-measurement-kpis/kpi-catalog.md)); a failed control is a risk trigger ([Sustain and revert](./sustain-and-revert.md)).
- Reverts use the same controls: a block, spending policy removal, narrower User access, or a disconnected billing policy [S-086], [S-045], [S-492].

## Known limitations and status

- Not documented by Microsoft (verified 2026-11-24): whether User access covers unlicensed Copilot Chat users and pay-as-you-go agents; whether "No users" stops Agent Builder creation; whether Standard or Deferred release governs Copilot Chat, agents, or Cowork; a Copilot-specific Conditional Access target or group-scoped enforcement report; access reviews named for license or spending policy groups (inferred from group membership reviews [S-202]); a DSPM license matrix.
- Inconsistency (verified 2026-11-24): Researcher and Analyst "will not fall under any agent-related settings" [S-083], yet the lifecycle actions page advises blocking them per agent [S-086]; a per-agent block is the only unambiguous control.
- Inconsistency (verified 2026-11-24): the pinning page gives two January 2026 dates for the end of unpinning [S-493].
- Pay-as-you-go: only the Copilot Retrieval API carries a preview label (verified 2026-11-24) [S-066].
- Purview capability tables still name "DSPM for AI (classic)" although the new DSPM is GA (verified 2026-11-24) [S-491].
- Government clouds: Deferred release and Frontier aren't available [S-224].

## Deferred detail

- Covered in [Adoption decisions](../11-continuous-evaluation/adoption-decisions.md).
- Deferred: Government and sovereign cloud availability of capabilities by stage (deepen in 12-appendix)

## Related sections

- [Roadmap and maturity overview](./index.md)
- [Stage criteria](./stage-criteria.md)
- [Gate reviews](./gate-reviews.md)
- [Evidence packs](./evidence-packs.md)
- [Federation](./federation.md)
- [Sustain and revert](./sustain-and-revert.md)
- [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)
- [Continuous evaluation and improvement](../11-continuous-evaluation/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-042] What Is a Microsoft 365 Copilot Plugin?: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugins-overview
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-061] License options for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/copilot-license-options
- [S-064] Set up usage-based billing for Copilot Credits: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-setup
- [S-066] Microsoft Copilot pay-as-you-go overview: https://learn.microsoft.com/en-us/copilot/plan/pay-as-you-go-overview
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-083] Manage agents in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-copilot-agents-integrated-apps
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-102] Copilot controls security and governance: https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-controls/copilot-controls-security-governance
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-104] Learn about retention for Copilot and AI apps: https://learn.microsoft.com/en-us/purview/retention-policies-copilot
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-107] How do I apply Zero Trust principles to Microsoft Copilot?: https://learn.microsoft.com/en-us/security/zero-trust/copilots/zero-trust-microsoft-365-copilot
- [S-109] Configure how users consent to applications: https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-user-consent
- [S-114] Plan your Microsoft Entra Conditional Access deployment: https://learn.microsoft.com/en-us/entra/identity/conditional-access/plan-conditional-access
- [S-115] Copilot Cowork local browser tasks: https://learn.microsoft.com/en-us/copilot/cowork/cowork-local-browser
- [S-116] What is Microsoft Entra Agent ID?: https://learn.microsoft.com/en-us/entra/agent-id/what-is-microsoft-entra-agent-id
- [S-117] Microsoft Copilot prompt defense in depth: https://learn.microsoft.com/en-us/copilot/plan/copilot-prompt-defense-in-depth
- [S-119] Application card: Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card
- [S-133] Build skills for Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/build-copilot-chat-skills
- [S-202] What are access reviews? (Microsoft Entra ID Governance): https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-225] Insider Risk Management policy templates: https://learn.microsoft.com/en-us/purview/insider-risk-management-policy-templates
- [S-227] Real-time protection for AI agents: https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-real-time-protection
- [S-236] Microsoft Purview service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description
- [S-265] Share and manage agents built in Agent Builder: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/agent-builder-share-manage-agents
- [S-269] Plan Licensing and Cost for Microsoft 365 Copilot Extensibility: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/cost-considerations
- [S-270] Set Up Your Development Environment for a Microsoft 365 Copilot Plugin: https://learn.microsoft.com/en-us/plugins/prerequisites
- [S-374] Manage agent identities in your organization: https://learn.microsoft.com/en-us/entra/agent-id/manage-agent-identities-admin
- [S-382] Agent details in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-details
- [S-454] Manage audit log retention policies: https://learn.microsoft.com/en-us/purview/audit-log-retention-policies
- [S-465] Conditional Access insights and reporting workbook: https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-conditional-access-insights-reporting
- [S-485] Manage agents in Copilot Chat: https://learn.microsoft.com/en-us/copilot/manage/manage-agents-copilot-chat
- [S-486] Configure Microsoft Copilot settings in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/copilot/implement/configure-copilot-admin-center
- [S-488] Search the audit log: https://learn.microsoft.com/en-us/purview/audit-search
- [S-490] Conditional Access report-only mode and policy insights: https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-report-only
- [S-491] What's new in Microsoft Purview: https://learn.microsoft.com/en-us/purview/whats-new
- [S-492] Configure pay-as-you-go billing for Copilot in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-365/commerce/services/pay-as-you-go-setup-copilot
- [S-493] Pin Microsoft Copilot Chat in the Microsoft 365 apps: https://learn.microsoft.com/en-us/copilot/implement/pin-copilot-chat-navbar
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
