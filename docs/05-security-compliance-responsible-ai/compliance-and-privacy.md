---
title: Compliance and privacy
section: 05-security-compliance-responsible-ai
status: foundation
audience: [security and compliance reviewer, platform owner, AI council, enterprise architect]
last-reviewed: 2026-12-24
diagram-style: reference
length-justification: The obligation, data-handling, and regulatory mapping tables sit on one page so a reviewer can map any obligation to capability, owner, and evidence for Copilot and Cowork without leaving it.
---

# Compliance and privacy

## Summary

Microsoft 365 Copilot and Copilot Cowork interactions are audited automatically, retained through one retention location, and discoverable in eDiscovery. Copilot and Copilot Chat keep the existing Microsoft 365 residency commitments; Cowork stores interaction content in-country only for 15 listed geographies. Web search grounding, Anthropic and OpenAI-operated models, and Cowork browsing change where data is processed; the North Star keeps them on with documented controls, and keeps SpaceXAI models off until evaluated. A regulatory mapping links example obligations to capabilities, responsibilities, evidence, and owners. Legal interpretation stays with your organization.

## Purpose and audience

Security and compliance reviewers, with legal and privacy stakeholders, use this page to prepare compliance evidence for the production stage gate and regulated business units. Exceptions follow [approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md); licensing is in [purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md). Commercial cloud is assumed.

## Key considerations

### Compliance obligations and evidence

The baseline is Microsoft 365 E5 plus Microsoft 365 Copilot (Premium).

| Obligation | Capability and coverage | License (E3 fallback) | Owner | Evidence |
|---|---|---|---|---|
| Activity record, regulator inquiry | Copilot and Cowork logged automatically (`CopilotInteraction`) [S-103]; Audit (Standard) 180 days, Audit (Premium) up to 1 year, 10 years with an add-on [S-229] | Premium: E5 (E3: Standard plus scheduled export) | security and compliance reviewer | Audit export |
| Record retention | Location "Microsoft Copilot experiences", separate from Teams chats, covers Cowork; an auto-apply label policy on cloud attachments retains files Cowork references [S-104], [S-100] | E5 baseline (also E3 plus Copilot [S-236]) | security and compliance reviewer | Policy status |
| Legal hold, investigation | eDiscovery: Copilot activity in the user's mailbox; Cowork transcripts, created files, scheduled prompts, uploads [S-100] | Premium search: E5 (E3: search, hold, export [S-236]) | security and compliance reviewer | Case, hold, export |
| Data residency | See below [S-105] | E5 baseline | enterprise architect | Geography check, decision record |

Retention processing typically takes 1–7 days; items stay in a hold folder for at least 1 day [S-104].

**Teams meetings and calls**: what Teams keeps after a meeting, with or without a transcript, and for how long is in the [Teams meeting and calling policy baseline](./teams-meeting-policy-baseline.md#what-teams-keeps-after-a-meeting-or-call).

### Compliance residency and EU Data Boundary

- Copilot and Copilot Chat follow the existing Microsoft 365 residency commitments [S-105].
- Cowork stores prompts and responses at rest in-country only when the tenant's default geography is one of 15 listed geographies; Cowork files and custom skills follow SharePoint and OneDrive residency [S-105].
- EU traffic stays within the EU Data Boundary, but Anthropic models are excluded [S-232] until they join starting December 2026 [S-238]. Cowork uses Claude models [S-119]; a Cowork-specific EU Data Boundary statement is not documented by Microsoft (verified 2026-11-18).
- OpenAI-operated models are inside the EU Data Boundary but excluded from in-country processing commitments [S-549]. SpaceXAI models are processed outside Microsoft-managed environments, and Microsoft's residency commitments don't apply [S-550] (verified 2026-11-26).

### Compliance data-handling settings

Turning a setting off needs a specific documented reason (regulatory, contractual, or data residency obligation, or verified risk) approved by the AI council, not preference. For EU or regulated tenants, the EU Data Boundary status of Anthropic models and web search queries can be such a reason.

| Setting | Microsoft default | North Star default, adjustable | Data handling note | Turn-off rule |
|---|---|---|---|---|
| Web search grounding | On in commercial tenants [S-230] | On, with DLP blocking web search for sensitive prompts [S-101] | Bing gets queries and client IP, not identity; DPA, HIPAA, and EU Data Boundary do not apply to queries [S-230] | Documented reason; a Work mode option disables it for Researcher and Cowork [S-230] |
| Anthropic models | On in commercial cloud; off in EU, EFTA, and UK [S-231] | On | Microsoft subprocessor; "Anthropic models with Data Retention" is a separate opt-in under Anthropic's terms [S-231] | Documented reason; AI Administrator or Global Administrator changes it; Cowork access stays [S-231], [S-006] |
| OpenAI-operated models | On unless set to "No users" [S-549] | On | Microsoft subprocessor, inside the EU Data Boundary but excluded from in-country processing commitments; Azure OpenAI models operated by Microsoft are unaffected [S-549] | Documented reason; AI Administrator or Global Administrator changes it [S-549] |
| SpaceXAI models | Off; opt-in for Copilot Cowork [S-550] | Off until evaluated in [section 11](../11-continuous-evaluation/model-evaluation.md) | Independent processor outside Microsoft-managed environments; Product Terms, DPA, residency commitments, SLA, and Customer Copyright Commitment don't apply [S-550] | Turning it on needs the section 11 evaluation; a Global Administrator enables it [S-550] |
| Cowork browsing | Worldwide default not stated (verified 2026-12-15) [S-115], [S-657] | On, under device and browsing policies | Runs in Microsoft Edge on the device; Conditional Access, DLP, and browsing policies apply [S-115] | Documented reason; off stops browser tasks [S-006] |

### Compliance regulatory mapping

> **Examples only; not legal advice.** Your legal and privacy teams interpret your obligations.

| Framework (example) | Obligation | Microsoft capability | Organization responsibility | Evidence | Owner |
|---|---|---|---|---|---|
| EU AI Act (example) | AI transparency and risk management | Microsoft commits to comply with laws that apply to it [S-232]; Compliance Manager template [S-235] | Classify use cases by tier; inform users | Tier records, impact assessments | AI council |
| GDPR (example) | Privacy impact assessment, retention, residency | Residency [S-105], [S-232]; retention [S-104]; eDiscovery [S-100] | Privacy impact assessment per use case; data subject requests | Assessment, policy, eDiscovery case | security and compliance reviewer |
| ISO/IEC 42001 (example) | AI management system | Copilot and Copilot Chat in Microsoft's scope; Cowork not listed [S-234] | Own management system and assessor | Certificate, internal audit | AI council |
| NIST AI RMF (example) | Govern, map, measure, manage | Compliance Manager template [S-235]; audit [S-103] | Map functions to tiers and monitoring | Assessment score, KPI reports | security and compliance reviewer |

Compliance Manager premium templates (EU AI Act, ISO/IEC 23894, ISO/IEC 42001, NIST AI RMF 1.0) count toward purchased premium template licenses [S-235]. Compliance Manager is not supported for Cowork (verified 2026-11-18) [S-100]; track Cowork evidence manually as a compensating control.

## Recommendations

1. Before the pilot, test searching and exporting `CopilotInteraction` audit records.
2. Create a "Microsoft Copilot experiences" retention policy, plus a cloud attachments label policy for files Cowork references.
3. Check the default geography against the Cowork residency list and record the result.
4. Keep web search, Anthropic models, OpenAI-operated models, and Cowork browsing on, and SpaceXAI models off until evaluated; record every turn-off with its reason and AI council approval.
5. Complete the regulatory mapping with your legal and privacy teams.

## Diagrams

### D-05-17 – Obligation to evidence mapping

**Tier**: generic

```mermaid
flowchart LR
    O["Obligation (example framework)"] --> C{"Microsoft capability covers it?"}
    C -- "Yes" --> M["Configure capability"]
    C -- "Partly or no" --> R["Organization or compensating control"]
    M --> E["Evidence collected"]
    R --> E
    E --> W["Owner reviews evidence"]
    W --> G["Stage gate or regulator inquiry"]
```

**Legend**: The diamond is a decision; rectangles are steps; arrows show the order.

**Caption**: Supports deciding, per obligation, whether a Microsoft capability or an organization control produces the evidence.

**Description**: An obligation from an example framework is checked against Microsoft capabilities. If a capability covers it, the capability is configured. If it covers it only partly or not at all, an organization or compensating control applies. Both paths produce evidence, which the owner reviews before it is used at a stage gate or for a regulator inquiry.

**Sources**: Facts only: [S-100], [S-235].

### D-05-18 – Compliance and privacy with Microsoft products

**Tier**: product-specific

![Diagram of compliance and privacy: Microsoft 365 Copilot and Copilot Cowork store interaction content in the user's mailbox inside the Microsoft 365 service boundary; Microsoft Purview audits, retains, and makes the content discoverable; residency commitments apply by default geography; Compliance Manager covers Copilot but not Cowork; web search and AI model providers sit outside the boundary as optional connected services.](./diagrams/compliance-and-privacy.drawio.svg)

**Steps**:

1. Copilot and Cowork store prompts and responses in the user's mailbox; the dashed line shows Cowork doing the same.
2. Audit records each interaction as `CopilotInteraction`.
3. Retention keeps or deletes interactions through the "Microsoft Copilot experiences" location.
4. eDiscovery makes interactions and Cowork content discoverable for holds and investigations.
5. Residency commitments apply by the tenant's default geography.
6. Web search queries leave the boundary to Bing, outside the DPA and EU Data Boundary.
7. AI model providers process prompts where enabled: Anthropic and OpenAI-operated models as Microsoft subprocessors, with Anthropic outside the EU Data Boundary until December 2026; SpaceXAI models for Cowork only if opted in, as an independent processor.

**Legend**: Boundary boxes show the Microsoft 365 service boundary, Microsoft Purview, data residency, and optional connected services; numbered markers match the Steps list; dashed lines are unnumbered parallel flows. Icons ([icon register](../12-appendix/icon-register.md)): Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558], OpenAI [S-561]. The OpenAI logo is a trademark of OpenAI.

**Caption**: Shows where interaction content is stored, audited, retained, discoverable, and processed, and which optional services leave the boundary.

**Description**: Inside the Microsoft 365 service boundary, Microsoft 365 Copilot and Copilot Cowork store interaction content in the user's mailbox. Microsoft Purview audits it, retains it, and makes it discoverable in eDiscovery; Compliance Manager covers Copilot and Copilot Chat but not Cowork. Residency commitments apply by default geography. Outside the boundary, web search queries go to Bing and optional AI model providers process prompts: Anthropic and OpenAI-operated models as Microsoft subprocessors, and SpaceXAI models for Cowork only if opted in, as an independent processor under their own data-handling terms.

**Sources**: [S-002], [S-100], [S-103], [S-104], [S-105], [S-230], [S-231], [S-549], [S-550], [S-558], [S-559], [S-561].

## Security, governance, and measurement implications

Audit, retention, and eDiscovery evidence feeds the production stage gate in the [roadmap](../10-roadmap-maturity/stage-criteria.md) and security KPIs in [measurement](../09-measurement-kpis/index.md). Cowork Purview gaps and compensating controls are in [data protection](./data-protection.md).

## Known limitations and status

All verified 2026-11-18:

- Cowork in-country storage covers only the 15 listed geographies, and Cowork EU Data Boundary and ISO/IEC 42001 scope are not documented by Microsoft [S-105].
- Anthropic models join the EU Data Boundary starting December 2026 (announced, not yet in effect) [S-238].
- OpenAI-operated models aren't available in government or sovereign clouds, and SpaceXAI models are hosted outside Microsoft (verified 2026-11-26) [S-549], [S-550].
- Microsoft's EU AI Act guidance is on the Microsoft Trust Center; no Microsoft Learn compliance offering page for the EU AI Act, GDPR, or NIST AI RMF was found.

## Deferred detail

- Deferred: framework-specific control mappings and evidence templates for regulated industries (deepen in 12-appendix)
- Deferred: tenant-specific label taxonomy and DLP policy catalog (deepen in 12-appendix)

## Related sections

- [Security, compliance, and responsible AI overview](./index.md)
- [Data protection](./data-protection.md)
- [Teams meeting and calling policy baseline](./teams-meeting-policy-baseline.md)
- [Incident response](./incident-response.md)
- [Responsible AI](./responsible-ai.md)
- [Data governance oversight](../04-governance-operating-model/data-governance-oversight.md)
- [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)
- [Data, identity, and security flows](../02-target-architecture/data-identity-security-flows.md)

## References

- [S-550] Connect to SpaceXAI models (as an independent processor): https://learn.microsoft.com/en-us/copilot/implement/connect-to-ai-models
- [S-549] OpenAI as a subprocessor in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/implement/openai-subprocessor
- [S-230] Data, privacy, and security for web search in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/manage-public-web-access
- [S-231] Claude models from Anthropic in Microsoft Online Services: https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor
- [S-232] Data, privacy, and security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-privacy
- [S-234] ISO/IEC 42001:2023 Artificial Intelligence Management System – Microsoft compliance: https://learn.microsoft.com/en-us/compliance/regulatory/offering-iso-42001
- [S-235] Compliance Manager assessments: https://learn.microsoft.com/en-us/purview/compliance-manager-assessments
- [S-236] Microsoft Purview service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description
- [S-238] Enable Claude models only for Copilot experiences in Microsoft 365 apps: https://learn.microsoft.com/en-us/copilot/implement/copilot-anthropic-apps
- [S-229] Learn about auditing solutions in Microsoft Purview: https://learn.microsoft.com/en-us/purview/audit-solutions-overview
- [S-115] Copilot Cowork local browser tasks: https://learn.microsoft.com/en-us/copilot/cowork/cowork-local-browser
- [S-119] Application card: Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-104] Learn about retention for Copilot and AI apps: https://learn.microsoft.com/en-us/purview/retention-policies-copilot
- [S-105] Data Residency for Microsoft 365 Copilot and Copilot Chat: https://learn.microsoft.com/en-us/microsoft-365/enterprise/m365-dr-service-copilot
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
- [S-561] OpenAI brand guidelines and logos: https://openai.com/brand/
