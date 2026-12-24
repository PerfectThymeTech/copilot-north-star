---
title: Security, compliance, and responsible AI
section: 05-security-compliance-responsible-ai
status: foundation
audience: [security and compliance reviewer, platform owner, AI council, enterprise architect, operations and support, business owner]
last-reviewed: 2026-12-15
diagram-style: reference
length-justification: The overview keeps the license baseline, the section 05 reading path for thirteen pages, and the Zero Trust mapping in one place, so every reader finds the right security page from here.
---

# Security, compliance, and responsible AI

## Summary

Microsoft 365 Copilot and Copilot Cowork return only content a user can already reach, so they amplify your existing identity, permission, and data-protection posture. This section is the single home for how Copilot and Cowork are secured, kept compliant, and used responsibly: a control baseline by layer and risk tier, identity and agent access, data protection and oversharing remediation before each rollout wave, AI threat protection and incident response, compliance obligations, and a responsible AI practice scaled by risk tier. Decisions and approvers stay in [Governance](../04-governance-operating-model/index.md). The baseline assumes Microsoft 365 E5; every E5-only control names an E3 fallback.

## Purpose and audience

Routes security, compliance, and responsible AI questions to the page that answers them and states the licenses the baseline assumes.

## Key considerations

### Licenses the baseline requires

- **Baseline**: Microsoft 365 E5 plus Microsoft 365 Copilot (Premium). Microsoft splits its own controls into Foundational (E3) and Optimized (E5) [S-102]; DLP for Copilot, Audit (Premium), Insider Risk Management, and Communication Compliance prompt analysis are E5 capabilities [S-236].
- **Extra licenses where used**: Microsoft Agent 365 for agent identity and runtime protection, Microsoft Entra ID Governance for access reviews, Microsoft Sentinel billed separately.
- Every E5-only or extra-license control on these pages names an E3 fallback. Licensing detail: [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md).

### Security reading path

| Question | Page |
|---|---|
| Which controls must be on before the pilot, and which does each tier add? | [Control baseline](./control-baseline.md) |
| Which value does each Copilot > Settings entry get, and who approves a change? | [Copilot settings baseline](./copilot-settings-baseline.md) |
| Which Teams meeting, event and calling policies does each population get? | [Teams policy baseline](./teams-meeting-policy-baseline.md) |
| Which devices, consent settings, and admin roles apply? | [Identity and access](./identity-and-access.md) |
| Which Conditional Access policies apply when? | [Identity baseline](./identity-baseline.md#reference-conditional-access-policies) |
| How are agents, plugins, and MCP servers checked and governed? | [Agent and extension security](./agent-and-extension-security.md) |
| How are labels, encryption, and DLP applied, and what are the Cowork gaps? | [Data protection](./data-protection.md) |
| How do we fix oversharing before each rollout wave? | [Oversharing remediation](./oversharing-remediation.md) |
| Which SharePoint control applies, and how do we verify and remove it? | [SharePoint oversharing controls](./sharepoint-oversharing-controls.md) |
| Which AI threats exist, and how are they detected? | [Threat protection](./threat-protection.md) |
| What do we do if an agent is compromised or data leaks? | [Incident response](./incident-response.md) |
| How are audit, retention, residency, and regulations covered? | [Compliance and privacy](./compliance-and-privacy.md) |
| What does a use case need for responsible AI? | [Responsible AI](./responsible-ai.md) |

### Mapping to Zero Trust and Copilot controls

Microsoft's Zero Trust guidance for Copilot uses seven layers [S-107]; the security and governance pillar of Copilot controls has three areas [S-102]. Neither names Copilot Cowork (verified 2026-11-18); the North Star pages cover it.

| Zero Trust layer or Copilot controls area | North Star page |
|---|---|
| Data protection; data security | [Data protection](./data-protection.md) |
| User permissions to data | [Oversharing remediation](./oversharing-remediation.md) |
| Identity and access; device management; app protection | [Identity and access](./identity-and-access.md) |
| Secure Teams collaboration | [Control baseline](./control-baseline.md) |
| Threat protection; AI security | [Threat protection](./threat-protection.md), [Agent and extension security](./agent-and-extension-security.md) |
| Compliance and privacy | [Compliance and privacy](./compliance-and-privacy.md) |

### Defaults at a glance

North Star defaults, adjustable: multifactor authentication plus a compliant device for Copilot and Cowork; web search, Anthropic models, OpenAI-operated models, and Cowork browsing on with documented controls; SpaceXAI models off until evaluated [S-550]; incident containment within 4 hours for Critical incidents; and responsible AI assessment depth scaled by risk tier. Microsoft documents Cowork browsing as off by default in GCC and does not state a worldwide tenant default [S-115], [S-657]. See [Compliance and privacy](./compliance-and-privacy.md) for Microsoft's model defaults [S-231], [S-549].

## Recommendations

1. Put the Low-tier controls of the [control baseline](./control-baseline.md) in place before the controlled pilot.
2. Close each rollout wave with the oversharing closure criterion.
3. Apply the [identity baseline](./identity-baseline.md) in report-only mode before enforcement: pilot first, all Copilot and Cowork users before Production.
4. Test incident containment (block an agent, remove Cowork access, revoke sessions) before production.
5. Scale responsible AI assessment and security evidence by [risk tier](../04-governance-operating-model/risk-tiers.md).

## Diagrams

### D-05-01 – Security, compliance, and responsible AI at a glance

**Tier**: generic

```mermaid
flowchart LR
    U["User and device"] --> A{"Access check: identity and device"}
    A -- "Pass" --> E["Assistant and agentic tasks"]
    A -- "Fail" --> X["Access denied"]
    E --> D["Data protection: labels and loss prevention"]
    E --> G["Agents and extensions: governed catalog"]
    E --> C["Compliance: audit, retention, discovery"]
    T["Threat detection"] --> R["Incident response"]
    C --> V["Responsible AI and governance review"]
    R --> V
```

**Legend**: Rectangles are control areas or outcomes; the diamond is the access decision; arrows show the flow from access to evidence and review.

**Caption**: Supports the decision on which control area protects each part of assisted and agentic work.

**Description**: A user and device pass an access check on identity and device or are denied. Assisted and agentic tasks are protected by data protection and a governed catalog of agents and extensions, and are recorded for audit, retention, and discovery. Threat detection feeds incident response. Compliance evidence and incident outcomes feed the responsible AI and governance review.

**Sources**: Facts only: [S-107], [S-102].

### D-05-02 – Security, compliance, and responsible AI with Microsoft products

**Tier**: product-specific

![Diagram of security for Copilot and Cowork: users pass Microsoft Entra Conditional Access with Intune device compliance to reach Microsoft 365 Copilot and Copilot Cowork; Microsoft Purview labels, DLP, and DSPM protect content; Cowork uses agents and extensions governed in the Microsoft Agent 365 registry; Purview audit, retention, and eDiscovery record interactions; Microsoft Defender XDR and the compliance evidence feed the AI council.](./diagrams/security-overview.drawio.svg)

**Steps**:

1. Users sign in through Microsoft Entra Conditional Access [S-108].
2. Intune device compliance is part of the access decision [S-114].
3. Allowed users reach Microsoft 365 Copilot and Copilot Cowork; the Office 365 app group contains the Copilot platform apps [S-113].
4. Microsoft Purview sensitivity labels, DLP, and DSPM protect prompts and grounding content [S-101], [S-112].
5. Cowork uses agents, plugins, and MCP servers governed in the Microsoft Agent 365 registry [S-082], [S-084].
6. Copilot and Cowork interactions are audited, retained, and discoverable in Microsoft Purview [S-100], [S-103].
7. Microsoft Defender XDR detects threats and feeds incident response and the governance review [S-117].
8. Compliance evidence goes to the AI council for the responsible AI and governance review.

**Legend**: Boundary boxes show control areas; numbered markers match the Steps list. Icons ([icon register](../12-appendix/icon-register.md)): Azure [S-005], Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Shows which Microsoft product enforces each control area and where evidence returns to governance.

**Description**: In identity and devices, users sign in through Conditional Access, which uses Intune device compliance. Allowed users reach Microsoft 365 Copilot and Copilot Cowork. Microsoft Purview labels, DLP, and DSPM protect content. Cowork uses agents and extensions governed in the Microsoft Agent 365 registry. Purview audit, retention, and eDiscovery record interactions and send compliance evidence to the AI council. Microsoft Defender XDR detects threats and feeds the same review.

**Sources**: [S-002], [S-004], [S-005], [S-073], [S-082], [S-084], [S-100], [S-101], [S-103], [S-108], [S-112], [S-113], [S-114], [S-117], [S-558], [S-559].

## Security, governance, and measurement implications

Decision rights, risk tiers, exceptions, and the AI incident response role allocation: [Governance](../04-governance-operating-model/index.md). Security KPIs SEC-L and SEC-O: [Measurement](../09-measurement-kpis/kpi-catalog.md). Security evidence per stage gate: [Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md).

## Known limitations and status

- Copilot Cowork has documented Microsoft Purview gaps (verified 2026-11-18) [S-100]; see [Data protection](./data-protection.md).
- The Office 365 app list doesn't establish Cowork coverage. [Verify the host app audience](./identity-baseline.md#verify-the-resource-and-impact) in tenant sign-ins [S-113], [S-312].
- Several DLP controls for Copilot are preview (verified 2026-11-18) [S-101].
- Anthropic models are outside the EU Data Boundary until they join starting December 2026 (verified 2026-11-18) [S-231].
- Government and sovereign clouds are not covered; commercial cloud is assumed.

## Deferred detail

- Threat models and red-team scenarios for skills and plugins are covered in [Extension threat model](../06-extensibility/extension-threat-model.md).
- Deferred: tenant-specific label taxonomy and DLP policy catalog (deepen in 12-appendix)

## Related sections

- [Target architecture](../02-target-architecture/index.md)
- [Control baseline](./control-baseline.md)
- [Copilot settings baseline](./copilot-settings-baseline.md)
- [Teams policy baseline](./teams-meeting-policy-baseline.md)
- [Governance and operating model](../04-governance-operating-model/index.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Extensibility](../06-extensibility/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)

## References

- [S-550] Connect to SpaceXAI models (as an independent processor): https://learn.microsoft.com/en-us/copilot/implement/connect-to-ai-models
- [S-549] OpenAI as a subprocessor in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/implement/openai-subprocessor
- [S-231] Claude models from Anthropic in Microsoft Online Services: https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor
- [S-236] Microsoft Purview service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description
- [S-112] Learn about Microsoft Purview Data Security Posture Management: https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about
- [S-113] Office 365 App in Conditional Access reference: https://learn.microsoft.com/en-us/entra/identity/conditional-access/reference-office-365-application-contents
- [S-114] Plan your Microsoft Entra Conditional Access deployment: https://learn.microsoft.com/en-us/entra/identity/conditional-access/plan-conditional-access
- [S-117] Microsoft Copilot prompt defense in depth: https://learn.microsoft.com/en-us/copilot/plan/copilot-prompt-defense-in-depth
- [S-115] Copilot Cowork local browser tasks: https://learn.microsoft.com/en-us/copilot/cowork/cowork-local-browser
- [S-657] Manage local browser use for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-manage-local-browser
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-102] Copilot controls security and governance: https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-controls/copilot-controls-security-governance
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-107] How do I apply Zero Trust principles to Microsoft Copilot?: https://learn.microsoft.com/en-us/security/zero-trust/copilots/zero-trust-microsoft-365-copilot
- [S-108] Microsoft Entra Conditional Access: Zero Trust policy engine: https://learn.microsoft.com/en-us/entra/identity/conditional-access/overview
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-004] Microsoft Purview referential architecture diagrams (Microsoft Community Hub): https://techcommunity.microsoft.com/blog/microsoft-purview-blog/microsoft-purview-referential-architecture-diagrams/4510925
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
