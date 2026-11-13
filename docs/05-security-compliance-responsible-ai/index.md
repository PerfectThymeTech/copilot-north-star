---
title: Security, compliance, and responsible AI
section: 05-security-compliance-responsible-ai
status: foundation
audience: [security and compliance reviewer, platform owner, AI council, enterprise architect, operations and support]
last-reviewed: 2026-11-13
---

# Security, compliance, and responsible AI

## Summary

Microsoft 365 Copilot and Copilot Cowork work within the Microsoft 365 service boundary and return only content a user is already allowed to access. They therefore inherit, and amplify, your existing identity, permission, and data-protection posture. Fix that foundation first: enforce Conditional Access, remediate oversharing, label and encrypt sensitive content, and enable audit and retention. Cowork supports most Microsoft Purview controls, but some are not supported for Cowork interactions, so plan compensating controls. Responsible AI is a shared responsibility: Microsoft engineers the platform, and you decide use cases, human review, and monitoring.

## Purpose and audience

This section sets the security, compliance, and responsible AI baseline for security and compliance reviewers, platform owners, the AI council, enterprise architects, and operations and support. Who approves what is defined in [Governance](../04-governance-operating-model/index.md).

## Key considerations

### Identity and access

Microsoft Entra Conditional Access is the policy engine for access decisions [S-108]. Microsoft recommends applying Zero Trust across seven layers before introducing Copilot, including identity, devices, and user permissions to data [S-107]. Apply least privilege and restrict user consent to verified publishers [S-109]. Cowork browser tasks run on the user's device and inherit your Conditional Access, DLP, and browsing policies [S-006]. Automated tasks run with the creating user's permissions; by default Cowork asks for approval before sending, posting, or changing shared systems, but users can pre-authorize actions, which widens blast radius [S-006].

### Data classification, protection, and oversharing

Copilot honors sensitivity labels and encryption: for encrypted content the user needs both VIEW and EXTRACT rights [S-102]. Purview DLP can stop Copilot, Copilot Chat, and Cowork from processing prompts with sensitive information types, from using labeled files and emails, and from using web search for sensitive prompts [S-101]. Oversharing is the main risk: Purview Data Security Posture Management runs a default weekly data risk assessment on the top 100 SharePoint sites and supports custom assessments [S-106]. Remediate before broad rollout.

### Audit and retention

Copilot and Cowork interactions are audited automatically under Audit (Standard) [S-103]. Cowork audit events include conversations, skill or plugin changes, scheduled prompts, browser tasks, and uploads [S-100]. Retention policies use the **Microsoft Copilot experiences** location [S-100][S-104]. eDiscovery covers Cowork transcripts, created files, scheduled prompts, and uploaded files [S-100].

### Regulatory and data residency

Cowork follows the Copilot residency model, with an at-rest commitment for prompts and responses when the tenant's default geography is in a listed set of 15 countries or regions; workspace files and custom skills follow SharePoint and OneDrive residency [S-105][S-006]. Cowork processes user files in a temporary, isolated environment inside the service boundary [S-006]. Admins can disable Anthropic models [S-006]. Validate regulatory fit against Product Terms; commercial cloud is assumed.

### Responsible AI responsibilities

| Microsoft | Your organization |
|---|---|
| Platform safety engineering, evaluation, and transparency documentation [S-110] | Choose use cases and prohibited boundaries |
| Product disclosures and action-approval mechanisms [S-006] | Assess use-case impact and risk; define mandatory human review |
| Continuous service improvement | Monitor quality, misuse, incidents, and changed models or data |

## Recommendations

1. Require Conditional Access for Copilot and Cowork users, starting in report-only mode; limit consent and standing privileges.
2. Run oversharing assessments and remediate permissions and labels before each rollout wave. *Trade-off: this delays the pilot but removes the largest exposure.*
3. Apply sensitivity labels with encryption and DLP for sensitive prompts, labeled files, and web search.
4. Retain and audit Copilot and Cowork activity, and test that investigators can search and export events.
5. Use compensating controls for known Cowork gaps (see below) instead of waiting for platform parity.
6. Record, per use case, the impact assessment, human-review rules, data residency, and monitoring owner.

## Diagrams

### D-05-01 – Data protection and identity flow

**Tier**: generic

```mermaid
flowchart LR
    U["User"] --> I{"Identity check"}
    I -- "Fail" --> B["Access blocked"]
    I -- "Pass" --> P{"Prompt policy check"}
    P -- "Restricted" --> BL["Request restricted"]
    P -- "Allowed" --> G["Ground in content the user may access"]
    G --> L{"Label and encryption check"}
    L -- "Not permitted" --> X["Content withheld"]
    L -- "Permitted" --> R["Response"]
    R --> A["Audit record"]
    A --> T["Retention and investigation"]
```

**Legend**: Diamonds are checks, rectangles are steps; failing a check ends the flow with a restricted outcome.

**Caption**: Supports the decision on where identity, prompt, and data-protection checks must sit before a response is allowed.

**Description**: A user passes an identity check or is blocked. The prompt is checked against policy and may be restricted. Allowed prompts are grounded in content the user may access. A label and encryption check withholds content the user is not permitted to use. The response is returned, an audit record is written, and the record feeds retention and investigation.

**Sources**: Facts only: [S-101], [S-102], [S-103], [S-108].

### D-05-02 – Protection flow with Microsoft products

**Tier**: product-specific

![Diagram of the protection flow: users sign in through Microsoft Entra Conditional Access to Microsoft 365 Copilot and Copilot Cowork, which ground in Microsoft 365 content protected by Microsoft Purview sensitivity labels and DLP, with interactions flowing to Purview audit and retention and activity explorer.](./diagrams/protection-flow.drawio.svg)

**Legend**: Lanes group identity, experience, Microsoft Purview controls, and data and operations. Arrows without labels repeat the flow of the labeled arrow beside them. The Entra icon is official; Microsoft Purview has no official icon in the available sets, so generic Microsoft 365 glyphs carry the product name in the label.

**Caption**: Shows where Microsoft Entra and Microsoft Purview enforce protection for Copilot and Cowork.

**Description**: Users and personas sign in through Microsoft Entra Conditional Access, which allows access to the Microsoft 365 Copilot experience and the Copilot Cowork experience. Both experiences pass prompts and grounding requests through Purview sensitivity labels and DLP, which protect Microsoft 365 content in the data and action plane. Both also write interactions to Purview audit and retention, whose events appear in activity explorer under observability.

**Sources**: [S-002], [S-003], [S-004], [S-100], [S-101], [S-103].

## Security, governance, and measurement implications

This section is the home for security controls. Decision rights and exceptions are in [Governance](../04-governance-operating-model/index.md); security KPIs are in [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

Cowork and Microsoft Purview, verified 2026-11-13 [S-100]:

- Data classification and Compliance Manager are not supported for Cowork interactions.
- Cowork activity appears in activity explorer (AI activities) but not in the DSPM Apps and agents dashboard or AI observability page.
- Label inheritance for Cowork-created content does not support user-defined permission labels; no label is applied for files over 50 MB or labels unavailable to the user.
- The DLP control for external email is preview (2026-11-13) and is described for Copilot and Copilot Chat, not Cowork [S-101].
- Copilot Managed Runtime is preview (2026-11-13) [S-006].
- Residency commitments for Cowork interactions apply only to the listed geographies [S-105].
- Government and sovereign clouds: not verified here.

## Deferred detail

- Deferred: threat model and red-team scenarios for skills and plugins (deepen in 06-extensibility)
- Deferred: tenant-specific label taxonomy and DLP policy catalog (deepen in 12-appendix)

## Related sections

- [Governance](../04-governance-operating-model/index.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Extensibility](../06-extensibility/index.md)

## References

- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-102] Data protection and auditing for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/architecture-data-protection-auditing
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-104] Learn about retention for Copilot and AI apps: https://learn.microsoft.com/en-us/purview/retention-policies-copilot
- [S-105] Data Residency for Microsoft 365 Copilot and Copilot Chat: https://learn.microsoft.com/en-us/microsoft-365/enterprise/m365-dr-service-copilot
- [S-106] Prevent oversharing with data risk assessments from Microsoft Purview DSPM: https://learn.microsoft.com/en-us/purview/data-security-posture-management-oversharing
- [S-107] How do I apply Zero Trust principles to Microsoft Copilot?: https://learn.microsoft.com/en-us/security/zero-trust/copilots/zero-trust-microsoft-365-copilot
- [S-108] Microsoft Entra Conditional Access: Zero Trust policy engine: https://learn.microsoft.com/en-us/entra/identity/conditional-access/overview
- [S-109] Configure how users consent to applications: https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-user-consent
- [S-110] Application card: Microsoft Copilot (for organizations): https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-application-card
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-004] Microsoft Purview referential architecture diagrams (icon gap): https://techcommunity.microsoft.com/blog/microsoft-purview-blog/microsoft-purview-referential-architecture-diagrams/4510925
