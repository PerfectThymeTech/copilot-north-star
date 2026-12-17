---
title: Security control baseline
section: 05-security-compliance-responsible-ai
status: foundation
audience: [security and compliance reviewer, platform owner, cost owner]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: The baseline, tier, and settings tables must stay together to build the pilot baseline from one page.
---

# Security control baseline

## Summary

One baseline protects Microsoft 365 Copilot and Copilot Cowork across six layers. Low controls form the pilot readiness baseline; Medium and High add controls. The baseline assumes Microsoft 365 E5 plus Microsoft 365 Copilot (Premium), with E3 fallbacks. Web search, Anthropic models, and Cowork browsing stay on unless the AI council approves a documented reason.

## Purpose and audience

Security and compliance reviewers and platform owners configure and check these controls. Copilot Studio is out of scope.

## Key considerations

### Control baseline table

Licenses: Microsoft 365 E5 and Microsoft 365 Copilot, plus Microsoft Agent 365 for High-tier agents ([purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md)). E3 and E5 split per [S-102], [S-236]; verified 2026-11-18.

| Layer | Control | Enforcing capability | Owner | Min tier | Stage | License (E3 fallback) | Status |
|---|---|---|---|---|---|---|---|
| Identity and access | Multifactor authentication (MFA) plus compliant device for Copilot and Cowork | [Conditional Access policies](./identity-baseline.md#reference-conditional-access-policies) and [Cowork audience check](./identity-baseline.md#verify-the-resource-and-impact) [S-113], [S-114], [S-312] | platform owner | Low | Controlled pilot | E3 and E5 | GA |
| Identity and access | User consent limited to verified publishers | [Identity baseline](./identity-baseline.md) and user consent settings [S-109] | platform owner | Low | Foundation | E5 baseline | GA |
| Devices and endpoints | Compliant devices | Intune compliance policies [S-107] | platform owner | Low | Controlled pilot | E5 baseline | GA |
| Devices and endpoints | Browsing policies for Cowork browser tasks | Edge allow and block lists [S-115] | platform owner | Low | Controlled pilot | E5 baseline | GA |
| Data protection | Default sensitivity label and auto-labeling | Purview sensitivity labels [S-102] | security and compliance reviewer | Low | Controlled pilot | E5 (E3: default label, manual labeling) | GA |
| Data protection | DLP for prompts with sensitive information and for labeled files | Purview DLP for Copilot and Cowork [S-101] | security and compliance reviewer | Low | Controlled pilot | E5 (E3: encryption without EXTRACT [S-111], restricted content discovery) | Files GA; prompts preview, rolling out (2026-11-18) |
| Data protection | Oversharing assessment before each wave | Data Security Posture Management (DSPM) assessment [S-106] | security and compliance reviewer | Low | Foundation | E5 (E3: SharePoint Advanced Management reports [S-092]) | GA |
| Apps, agents, and extensions | Cowork access limited to users in a spending policy that selects Cowork | Spending policy [S-006] | cost owner | Low | Foundation | E5 baseline | GA |
| Apps, agents, and extensions | Blocking an unapproved plugin or MCP server | Agents > Tools [S-084] | platform owner | Low | Foundation | Included with Microsoft 365, including tenant-wide tool control [S-081] | GA |
| Apps, agents, and extensions | Agent identities with sponsors; runtime protection | Microsoft Entra Agent ID; Defender real-time protection [S-116], [S-227]. Check [Conditional Access by subject](./identity-baseline.md#reference-conditional-access-policies) separately from Controlled pilot. | platform owner | High | Production | Microsoft Agent 365 [S-081] (no E3-only fallback; hold publication until the [High publication checks](../04-governance-operating-model/agent-365-settings.md#agent-365-policies) pass) | GA; lifecycle policies preview (2026-11-18) |
| Threat protection | Built-in prompt injection and jailbreak protections | Copilot prompt defense [S-117] | operations and support | Low | Controlled pilot | E5 baseline | GA |
| Threat protection | Insider Risk Management risky AI usage policy | "Risky AI usage" template [S-225] | security and compliance reviewer | Medium | Production | E5 (E3: monthly audit review) | GA |
| Compliance and audit | Audit of Copilot and Cowork interactions | Purview Audit [S-103] | security and compliance reviewer | Low | Foundation | E5 (E3: Audit (Standard), 180 days [S-229]) | GA |
| Compliance and audit | Retention for Copilot experiences | Retention policies [S-104] | security and compliance reviewer | Low | Controlled pilot | E5 baseline | GA |

A change to a control's stage or minimum tier is a stage criteria change and follows the criteria change control in [Stage criteria](../10-roadmap-maturity/stage-criteria.md).

### Control baseline tier add-ons

Cumulative; criteria and approvers: [risk tiers](../04-governance-operating-model/risk-tiers.md).

| Tier | Additional controls | Additional security evidence |
|---|---|---|
| Medium | Insider Risk Management policy; plugins and agents scoped to named groups [S-084] | DLP simulation results [S-101]; audience recorded |
| High | Agent identities and runtime protection; Communication Compliance (E5; E3: sampled audit review) [S-226]; enforced DLP; dedicated Cowork spending policy; approved plugins and MCP servers only | Monthly audit sample; containment test |

### Control baseline default settings

| Setting | North Star default, adjustable | Who may change it, and when |
|---|---|---|
| Web search grounding | On; DLP blocks web search for sensitive prompts [S-101]. Microsoft default: on [S-230] | AI council, for a documented reason (regulatory, contractual, data residency, verified risk), not preference |
| Anthropic models | On. Microsoft default: off in the EU, EFTA, and UK; outside the EU Data Boundary until December 2026 [S-231], [S-238] | Same rule |
| OpenAI-operated models | On. Microsoft default: on since 2026-07-24 unless set to "No users"; inside the EU Data Boundary [S-549] | Same rule |
| SpaceXAI models | Off until evaluated in [section 11](../11-continuous-evaluation/model-evaluation.md). Microsoft default: off, opt-in for Cowork; outside the DPA and residency commitments [S-550] | AI council, after the section 11 evaluation |
| Cowork browsing | On, under device and Edge policies. Check [tenant and profile permissions](./identity-and-access.md#cowork-browser-tasks-and-devices) [S-657] | Same rule |
| In-product feedback to Microsoft | Feedback and in-product surveys on; screenshots and attachments, log files and content samples, and Microsoft follow-up off; feedback portal access at Microsoft's default. Microsoft default: Not Configured behaves as Enabled; Microsoft recommends enabling feedback and content samples [S-162]. Feedback loop: [Support and feedback](../07-adoption-change/support-and-feedback.md) | Same rule; a regulated business unit may turn feedback and surveys off with a documented reason |
| Device access | [MFA plus compliant device](./identity-baseline.md#reference-conditional-access-policies) for Copilot and Cowork; no unmanaged access | Exception only ([approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)) |
| Cowork action approvals | Cowork asks before sensitive actions; "Don't ask again" lasts only for the current conversation [S-119]; no tiered pre-authorization rule | No admin setting; High tier relies on DLP, spending policy and audience scope, plugin and MCP tool blocking, audit review |
| Sensitivity labeling | Default label for new documents and email; auto-labeling (E5); encryption on highest labels; mandatory labeling only for regulated business units | [Decision rights](../04-governance-operating-model/decision-rights-and-forums.md) |

For every other entry under Copilot > Settings, the [Copilot settings baseline](./copilot-settings-baseline.md) gives the value per stage, the path, and who approves a deviation. It links back here for the defaults above.

### Control baseline for regulated business units

Scope the unit with a Microsoft Entra security group. Grant Cowork through a dedicated spending policy with lower limits [S-006] ([spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)). Require mandatory labeling and enforced DLP. Models and web stay on unless the AI council approves a documented reason. Approvals follow risk tiers.

## Recommendations

1. Put every Low control in place before the controlled pilot; test Conditional Access in report-only mode [S-114].
2. Add tier controls before the first request of that tier is approved.
3. Record each E3 fallback as a compensating control.
4. Apply the regulated business unit pattern before onboarding a regulated unit.

## Diagrams

### D-05-03 – Layered control baseline with tier add-ons

**Tier**: generic

```mermaid
flowchart LR
    subgraph B["Baseline layers"]
        I["Identity and access"] --> D["Devices and endpoints"] --> P["Data protection"] --> A["Apps, agents, and extensions"] --> T["Threat protection"] --> C["Compliance and audit"]
    end
    B --> L["Low: pilot readiness baseline"]
    L --> M["Medium: add insider risk policy and scoped audiences"]
    M --> H["High: add agent identity, communication review, enforced data loss prevention, dedicated access"]
```

**Legend**: The box groups the six layers in order; the tier boxes are cumulative add-ons.

**Caption**: Supports deciding which controls must be in place for each risk tier.

**Description**: The baseline runs through six layers: identity and access, devices and endpoints, data protection, apps, agents, and extensions, threat protection, and compliance and audit. All Low controls across these layers form the pilot readiness baseline. Medium adds an insider risk policy and scoped audiences. High adds agent identity, communication review, enforced data loss prevention, and dedicated access.

**Sources**: Facts only: [S-102], [S-107].

### D-05-04 – Control baseline in Microsoft products

**Tier**: product-specific

![Diagram of the security control baseline: a user signs in through Microsoft Entra Conditional Access with Microsoft Entra ID Protection risk and Microsoft Intune device compliance, reaches Microsoft 365 Copilot and Copilot Cowork, Microsoft Purview sensitivity labels and DLP protect data, Agents > Tools in the Microsoft 365 admin center governs plugins and MCP servers next to the agent registry and Copilot settings and Cost management, Microsoft Defender XDR detects threats, and Microsoft Purview audit, retention, and eDiscovery record interactions.](./diagrams/control-baseline.drawio.svg)

**Steps**:

1. The user signs in; Conditional Access checks multifactor authentication and uses sign-in risk from Microsoft Entra ID Protection (E5; dashed line).
2. Conditional Access checks device compliance in Microsoft Intune; only a compliant device reaches Microsoft 365 Copilot and Copilot Cowork.
3. Microsoft Purview sensitivity labels and DLP protect prompts, grounding data, and created content [S-101].
4. Agents > Tools governs plugins and MCP servers [S-084]; the agent registry, Copilot settings, and Cost management (the spending policy that grants Cowork) apply in the same admin center.
5. Microsoft Defender XDR detects threats such as jailbreak attempts [S-117].
6. Microsoft Purview audit, retention, and eDiscovery record the interactions [S-103].

**Legend**: Boundary boxes show the layers; numbered markers match the Steps list; the dashed line is an unnumbered risk signal. Icons ([icon register](../12-appendix/icon-register.md)): Azure [S-005], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558]. The Microsoft 365 admin center is a labeled boundary box.

**Caption**: Shows which Microsoft product enforces each layer of the baseline for Copilot and Cowork.

**Description**: In Microsoft Entra ID, Conditional Access checks the user's sign-in and uses risk from Microsoft Entra ID Protection. Conditional Access then checks device compliance in Microsoft Intune before the user reaches Microsoft 365 Copilot and Copilot Cowork. Microsoft Purview sensitivity labels and DLP protect data. In the Microsoft 365 admin center, Agents > Tools governs plugins and MCP servers, next to the agent registry, Copilot settings, and Cost management. Microsoft Defender XDR detects threats, and Microsoft Purview audit, retention, and eDiscovery record interactions.

**Sources**: [S-002], [S-005], [S-073], [S-084], [S-101], [S-103], [S-114], [S-117], [S-558], [S-559].

## Security, governance, and measurement implications

Baseline status is Foundation stage evidence in the [roadmap](../10-roadmap-maturity/stage-criteria.md) and feeds SEC-L in [measurement](../09-measurement-kpis/kpi-catalog.md). Exceptions follow [approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md).

## Known limitations and status

- Preview (2026-11-18): DLP for prompts with sensitive information types (rolling out), and DLP external email blocking, which does not cover Cowork [S-101].
- Not documented by Microsoft: whether the Cowork host app belongs to the Office 365 app group (verified 2026-11-20) [S-113], [S-312]; the license plan for the current DSPM version (verified 2026-11-18).

## Deferred detail

- Deferred: tenant-specific label taxonomy and DLP policy catalog (deepen in 12-appendix)

## Related sections

- [Security, compliance, and responsible AI overview](./index.md)
- [Identity and access](./identity-and-access.md)
- [Agent and extension security](./agent-and-extension-security.md)
- [Copilot settings baseline](./copilot-settings-baseline.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)
- [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)

## References

- [S-550] Connect to SpaceXAI models (as an independent processor): https://learn.microsoft.com/en-us/copilot/implement/connect-to-ai-models
- [S-549] OpenAI as a subprocessor in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/implement/openai-subprocessor
- [S-312] Cowork network endpoints: https://learn.microsoft.com/en-us/copilot/cowork/cowork-network-endpoints
- [S-230] Data, privacy, and security for web search in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/manage-public-web-access
- [S-231] Claude models from Anthropic in Microsoft Online Services: https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor
- [S-236] Microsoft Purview service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description
- [S-238] Enable Claude models only for Copilot experiences in Microsoft 365 apps: https://learn.microsoft.com/en-us/copilot/implement/copilot-anthropic-apps
- [S-225] Insider Risk Management policy templates: https://learn.microsoft.com/en-us/purview/insider-risk-management-policy-templates
- [S-226] Communication compliance for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/purview/communication-compliance-copilot
- [S-227] Real-time protection for AI agents: https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-real-time-protection
- [S-229] Learn about auditing solutions in Microsoft Purview: https://learn.microsoft.com/en-us/purview/audit-solutions-overview
- [S-162] Manage Microsoft feedback for your organization: https://learn.microsoft.com/en-us/privacy/microsoft-365/feedback/feedback-manage
- [S-111] Configure usage rights for the Azure Rights Management service: https://learn.microsoft.com/en-us/purview/rights-management-usage-rights
- [S-113] Office 365 App in Conditional Access reference: https://learn.microsoft.com/en-us/entra/identity/conditional-access/reference-office-365-application-contents
- [S-114] Plan your Microsoft Entra Conditional Access deployment: https://learn.microsoft.com/en-us/entra/identity/conditional-access/plan-conditional-access
- [S-115] Copilot Cowork local browser tasks: https://learn.microsoft.com/en-us/copilot/cowork/cowork-local-browser
- [S-116] What is Microsoft Entra Agent ID?: https://learn.microsoft.com/en-us/entra/agent-id/what-is-microsoft-entra-agent-id
- [S-117] Microsoft Copilot prompt defense in depth: https://learn.microsoft.com/en-us/copilot/plan/copilot-prompt-defense-in-depth
- [S-119] Application card: Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-102] Copilot controls security and governance: https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-controls/copilot-controls-security-governance
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-104] Learn about retention for Copilot and AI apps: https://learn.microsoft.com/en-us/purview/retention-policies-copilot
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-107] How do I apply Zero Trust principles to Microsoft Copilot?: https://learn.microsoft.com/en-us/security/zero-trust/copilots/zero-trust-microsoft-365-copilot
- [S-109] Configure how users consent to applications: https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-user-consent
- [S-092] SharePoint Advanced Management features in Microsoft Copilot licenses: https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
