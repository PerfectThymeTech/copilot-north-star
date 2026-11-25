---
title: Detection rules
section: 11-continuous-evaluation
status: foundation
audience: [security and compliance reviewer, operations and support, platform owner, cost owner]
last-reviewed: 2026-11-25
diagram-style: reference
length-justification: The seven categories with their data sources, licenses, status, severity ranges, and playbooks must sit together so operations and support can route any AI detection from one page.
---

# Detection rules

## Summary

This page sets seven detection rule categories for AI incidents involving Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, agents, and extensions. Each category names what it detects, its Microsoft data source with status and license, and a typical section 05 severity range with its playbook; operations and support set the actual severity at triage. The security and compliance reviewer owns the categories, operations and support runs the detections, and the categories are reviewed quarterly, after each AI incident, and after each major Microsoft change. Unusual Copilot Credit consumption counts only when it suggests misuse; routine spending alerts stay with the section 03 cost review. The page holds no query content, and the SIEM is the organization's choice.

## Purpose and audience

The security and compliance reviewer owns and reviews the categories, operations and support run the detections and choose the playbook, the platform owner turns on the data sources, and the cost owner routes credit alerts. Section 05 stays the home of [threat protection](../05-security-compliance-responsible-ai/threat-protection.md) and [incident response](../05-security-compliance-responsible-ai/incident-response.md), linked, not restated. Copilot Studio is out of scope. Commercial cloud is assumed; Azure anomaly alerts, for example, aren't available in Azure Government [S-529].

## Key considerations

### Detection rules: categories

Typical severity ranges are a North Star default, adjustable. They follow the section 05 examples: a blocked attempt is Medium, confirmed exposure inside the organization is High, and data leaving the organization or a harmful action is Critical. Severities are defined by impact in [incident response](../05-security-compliance-responsible-ai/incident-response.md#incident-severity-and-targets), and operations and support set the actual severity at triage. Playbooks are the section 05 [threat scenarios](../05-security-compliance-responsible-ai/threat-protection.md#threat-scenarios) and [containment actions](../05-security-compliance-responsible-ai/incident-response.md#incident-containment-actions). Status verified 2026-11-24.

| Category | What it detects | Microsoft data source | Status and license | Typical severity and playbook (section 05) |
|---|---|---|---|---|
| Prompt injection and jailbreak | Jailbreak and injected instructions in prompts, files, mail, or agent tool use | Purview audit `JailbreakDetected` [S-103]; Defender XDR detection of threats to AI agents [S-526]; Defender for Office 365 detection in mail [S-237]; Prompt Shields for custom-engine agents [S-515] | Audit (Standard); Defender agent detection preview, needs Agent 365 onboarding; Defender for Office 365 Plan 2; Prompt Shields document attack detection off by default | Medium to Critical; scenarios 1 and 2 |
| Oversharing and sensitive data exposure | Sensitive or labeled content in prompts and responses; risky AI use | Audit `AccessedResources` with labels [S-103]; DSPM for AI (classic) activity explorer [S-531]; Insider Risk Management "Risky AI usage" [S-225], [S-452] | See licensing below | Low or Medium without exposure; High with exposure inside; Critical if data left; scenarios 4 and 5 |
| Risky agent activity | Compromised, ownerless, or misbehaving agents and agent identities | Agent 365 risk signals [S-082]; ID Protection for agents [S-527]; Defender real-time protection [S-227] | Risk signals: Agent 365 or Microsoft 365 E7 [S-081], [S-082]; ID Protection for agents will need Agent 365 (verified 2026-11-24); real-time protection GA for Agent 365 tooling servers, preview for Microsoft Foundry agents | Medium to Critical; scenario 6 |
| Data exfiltration through connectors or MCP servers | Unsafe tool calls, such as secret exfiltration or mail to unsafe domains | Defender real-time protection [S-227]; Agents > Tools block [S-255], [S-084] | As above; tool control is a core capability included with the Microsoft cloud subscription [S-081] | Medium (blocked) to Critical (data left); scenarios 3 and 7 |
| Inappropriate content | Harmful or risky Copilot and Copilot Chat interactions | Communication Compliance [S-226] | GA; E5 plus Copilot [S-236]; no pay-as-you-go charge for Microsoft 365 Copilot data [S-226] | Low or Medium; High for a confirmed breach; [responsible AI](../05-security-compliance-responsible-ai/responsible-ai.md) incident path |
| Unusual Copilot Credit consumption (suspected misuse only) | A spike from one identity or agent that suggests misuse or compromise | Spending policy threshold emails [S-063]; Cost Management anomaly alerts [S-529] | Admin center, GA; anomaly alerts per Azure subscription for pay-as-you-go meters, not prepaid credits, no charge | Low or Medium; High with confirmed exposure; remove Cowork access, revoke sessions, block the agent |
| Threats to the Azure OpenAI and Azure AI Model Inference resources of custom-engine agents | Jailbreak, data leakage, data poisoning, credential theft | Defender for Cloud AI threat protection [S-530] | GA; Defender for AI Services billed separately | Medium to Critical; block the agent |

Defender for Cloud doesn't name custom-engine agents (verified 2026-11-24); the category covers the resources they use ([hosting architecture](../08-integration-workflows/hosting-architecture.md)), and its alerts also appear in Defender XDR [S-530].

### Detection rules: licensing of DSPM for AI and Insider Risk Management

- **DSPM for AI (classic)**: needs auditing turned on and Copilot licenses, plus pay-as-you-go billing for AI apps other than Microsoft 365 Copilot [S-531]. Any further license requirement is checked during implementation.
- **Insider Risk Management**: needs a supported subscription such as Microsoft 365 E5 [S-225]. The "Risky AI usage" template has no preview label, while its indicators are preview [S-225], [S-452] (inconsistency, verified 2026-11-24); plan for preview behavior.

Prices and plans: [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md).

### Detection rules: unusual Copilot Credit consumption

North Star default, adjustable. Routine spending alerts, limit hits, and anomalies stay with the cost owner's [monthly cost review](../03-licensing-and-cost/usage-tracking-and-showback.md#monthly-cost-review). The category covers only patterns that suggest misuse or a compromised identity or agent, for example a sudden spike from one identity or agent. Operations and support treat these as security incidents, typically Low or Medium and High with confirmed exposure, and consult the cost owner. Spending policy alerts arrive by email [S-063]; webhook delivery is not documented by Microsoft (verified 2026-11-24). Azure anomaly alerts compare daily costs with 60 days of history [S-529].

### Detection rules: ownership and review

North Star default, adjustable:

- the security and compliance reviewer owns the categories, their data sources, and their severity ranges;
- operations and support run the detections, triage alerts, and start the playbook;
- the categories are reviewed quarterly, after each AI incident, and after each [major Microsoft change](../10-roadmap-maturity/sustain-and-revert.md#sustain-and-revert-change-tests); each review checks every category's data source, status, license, and severity range and records the last review date;
- new Microsoft detection capabilities enter through [Change intake](./change-intake.md) like any other change.

### Detection rules: the SIEM

The SIEM is the organization's choice. In Microsoft Sentinel, the "Microsoft Copilot" connector ingests Copilot activity into the `CopilotActivity` table (data lake only), and an Agent 365 connector exists [S-528]. Sentinel analytics rule templates for Copilot are not documented by Microsoft (verified 2026-11-24), so the organization writes its own rules. Sentinel is billed separately on Azure [S-248]. Automated containment: [ITSM integration](../08-integration-workflows/itsm-integration.md). This page holds no query content; queries stay organization-specific.

## Recommendations

1. Turn on the included sources first (audit, spending policy alerts, Agents > Tools), then add licensed sources as High-tier scenarios need them.
2. Map every category to its section 05 playbook in the operations runbook, and set the actual severity at triage.
3. Keep routine credit alerts in the monthly cost review; send only suspected misuse to operations and support.
4. Keep detection queries in the SIEM or the Defender portal with restricted access, outside the North Star.
5. Record each category review, and evaluate new Microsoft detection capabilities through change intake.

## Diagrams

### D-11-17 – Detection rule category cycle

**Tier**: generic

```mermaid
flowchart LR
  C["Detection rule category"] --> S["Microsoft data source"]
  S --> D["Detection run by operations and support"]
  D --> V["Section 05 severity set at triage"]
  V --> P["Section 05 playbook"]
  P --> R["Category review: quarterly, after each AI incident, after each major Microsoft change"]
  R --> C
  N["New detection capability from change intake"] -.-> R
```

**Legend**: Rectangles are steps; solid arrows are the detection cycle; the dashed arrow shows a new capability entering the review.

**Caption**: Supports deciding who runs, triages, and reviews each detection rule category, and when a category changes.

**Description**: A detection rule category names its Microsoft data source. Operations and support run the detection, set the section 05 severity at triage, and follow the section 05 playbook. The category is reviewed quarterly, after each AI incident, and after each major Microsoft change, and the review updates the category. A new Microsoft detection capability reaches the review through change intake.

**Sources**: North Star design; no product facts.

### D-11-18 – Detection signals from Microsoft security products

**Tier**: product-specific

![Diagram of detection signals: in the Microsoft 365 tenant, Microsoft Purview audit, DSPM for AI, Insider Risk Management, and Communication Compliance, Microsoft Defender XDR, Microsoft Agent 365 risk signals, and Microsoft Entra ID Protection for agents send signals to operations and support; spending policy emails from the Microsoft 365 admin center and Cost Management anomaly alerts from the Azure subscription reach the cost owner, who passes suspected misuse to operations and support; Microsoft Defender for Cloud and the Microsoft Sentinel Copilot connector in the Azure subscription also reach operations and support, who act on the section 05 severity and playbooks, while the security and compliance reviewer reviews the categories.](./diagrams/detection-rules.drawio.svg)

**Steps**:

1. Purview audit records jailbreak attempts and accessed resources with labels.
2. DSPM for AI, Insider Risk Management, and Communication Compliance flag oversharing and inappropriate content.
3. Defender XDR detects threats to AI agents and blocks unsafe tool calls in real time.
4. Agent 365 risk signals and ID Protection for agents flag risky agents.
5. Spending policy emails and Azure anomaly alerts reach the cost owner's monthly cost review; patterns that suggest misuse go to operations and support.
6. Defender for Cloud AI threat protection covers the Azure OpenAI and Azure AI Model Inference resources that custom-engine agents use.
7. The Sentinel Copilot connector brings Copilot activity into the SIEM.
8. Operations and support act on the section 05 severity and playbook; the security and compliance reviewer reviews the categories.

**Legend**: Boundary boxes show the Microsoft 365 tenant, with Microsoft Purview as a nested box, the program, and the organization's Azure subscription; numbered markers match the Steps list; markers 4, 5, and 8 each appear on two connectors, and the dashed arrow continues step 5 for suspected misuse. Official icons: Microsoft Agent 365 from the Power Platform set [S-073]; Microsoft Entra ID [S-003]; Microsoft Defender for Cloud, Microsoft Sentinel, and Cost Management from the Azure set [S-005]. Microsoft 365 generic glyphs [S-002]: Person for the security and compliance reviewer and the cost owner, Shield Error for the section 05 playbooks, Headset for operations and support. Microsoft Purview, Microsoft Defender XDR, and the Microsoft 365 admin center have no official icon and are shown as labeled neutral shapes.

**Caption**: Shows which Microsoft product feeds each detection rule category and how signals reach operations and support or the cost owner.

**Description**: In the Microsoft 365 tenant, Microsoft Purview audit records jailbreak attempts and accessed resources, and DSPM for AI, Insider Risk Management, and Communication Compliance flag oversharing and inappropriate content. Microsoft Defender XDR detects threats to AI agents and blocks unsafe tool calls. Microsoft Agent 365 risk signals and Microsoft Entra ID Protection for agents flag risky agents. These signals reach operations and support. Spending policy threshold emails from the Microsoft 365 admin center and Cost Management anomaly alerts in the organization's Azure subscription reach the cost owner, who passes patterns that suggest misuse to operations and support. Microsoft Defender for Cloud covers the Azure OpenAI and Azure AI Model Inference resources of custom-engine agents, and the Microsoft Sentinel Copilot connector brings Copilot activity into the SIEM. Operations and support act on the section 05 severity and playbook, and the security and compliance reviewer reviews the categories.

**Sources**: [S-002], [S-003], [S-005], [S-073], [S-103], [S-531], [S-225], [S-226], [S-526], [S-227], [S-082], [S-527], [S-063], [S-529], [S-530], [S-528]

## Security, governance, and measurement implications

- AI incidents by severity are measured in SEC-O ([KPI catalog](../09-measurement-kpis/kpi-catalog.md)); responsibilities are in [decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md).
- A category whose only source is preview isn't the sole control for a High-tier scenario ([preview rule](../04-governance-operating-model/risk-tiers.md#risk-tier-rules-for-preview-and-third-parties)).
- Alert data holds user and agent activity and follows [compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md).
- Review findings go to the quarterly governance review in [monitoring and improvement](../04-governance-operating-model/monitoring-and-improvement.md).

## Known limitations and status

- Not documented by Microsoft (verified 2026-11-24): prompt injection detection in DSPM for AI; a Graph API for Agent 365 risk signals; licensing for Defender real-time protection for AI agents [S-227].
- Defender detection of threats to AI agents is preview (verified 2026-11-24) [S-526].
- Agent 365 risk counts can lag up to an hour, and the new risk details experience is rolling out (verified 2026-11-24) [S-082].
- The Insider Risk Management "Risky AI usage" labels are inconsistent, as stated above [S-225], [S-452].

## Deferred detail

- Deferred: Detection and hunting queries and SIEM configuration (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Continuous evaluation and improvement overview](./index.md)
- [Change intake](./change-intake.md)
- [Automation catalog](./automation-catalog.md)
- [Threat protection](../05-security-compliance-responsible-ai/threat-protection.md)
- [Incident response](../05-security-compliance-responsible-ai/incident-response.md)
- [Usage tracking and showback](../03-licensing-and-cost/usage-tracking-and-showback.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-225] Insider Risk Management policy templates: https://learn.microsoft.com/en-us/purview/insider-risk-management-policy-templates
- [S-226] Communication compliance for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/purview/communication-compliance-copilot
- [S-227] Real-time protection for AI agents: https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-real-time-protection
- [S-236] Microsoft Purview service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description
- [S-237] Prompt injection protection in Microsoft Defender for Office 365: https://learn.microsoft.com/en-us/defender-office-365/step-by-step-guides/prompt-injection-protection-defender-for-office-365
- [S-248] Plan costs and understand Microsoft Sentinel pricing and billing: https://learn.microsoft.com/en-us/azure/sentinel/billing
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-452] Configure policy indicators in Insider Risk Management: https://learn.microsoft.com/en-us/purview/insider-risk-management-settings-policy-indicators
- [S-515] Prompt Shields: https://learn.microsoft.com/en-us/azure/ai-services/content-safety/concepts/jailbreak-detection
- [S-526] Detect and investigate threats to AI agents (preview): https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-detection-protection
- [S-527] ID Protection for agents: https://learn.microsoft.com/en-us/entra/id-protection/concept-risky-agents
- [S-528] Find your Microsoft Sentinel data connector: https://learn.microsoft.com/en-us/azure/sentinel/data-connectors-reference
- [S-529] Identify anomalies and unexpected changes in cost: https://learn.microsoft.com/en-us/azure/cost-management-billing/understand/analyze-unexpected-charges
- [S-530] AI threat protection in Microsoft Defender for Cloud: https://learn.microsoft.com/en-us/azure/defender-for-cloud/ai-threat-protection
- [S-531] Data Security Posture Management for AI (classic): https://learn.microsoft.com/en-us/purview/dspm-for-ai
