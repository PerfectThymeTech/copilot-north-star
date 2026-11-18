# Research: Security, Compliance, and Responsible AI

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md) | **Verified**: 2026-11-18 on Microsoft Learn (commercial cloud)

Full verification notes with quotes are kept outside the repository (session research report). This file records the decisions and the facts the pages must respect.

## R1 – Page structure

- **Decision**: Rewrite the overview and add nine pages, one or two per user story:
  1. `control-baseline.md` (US1)
  2. `identity-and-access.md` (US3)
  3. `agent-and-extension-security.md` (US3)
  4. `data-protection.md` (US2)
  5. `oversharing-remediation.md` (US2)
  6. `threat-protection.md` (US4)
  7. `incident-response.md` (US4)
  8. `compliance-and-privacy.md` (US5)
  9. `responsible-ai.md` (US6)
- **Rationale**: Mirrors sections 03 and 04 (flat pages, one question per page). Splitting oversharing from data protection and threats from incident response keeps tables readable and pages close to 900 words.
- **Alternatives considered**: One page per user story (six pages, several far above 900 words); a single long page (contradicts the reading-path design).

## R2 – License baseline (clarification 1)

- **Decision**: Baseline = Microsoft 365 E5 plus Microsoft 365 Copilot (Premium). Each control carries "E5 baseline" or the extra license plus an E3 fallback.
- **Facts**:
  - Microsoft's own split matches this: Copilot controls security and governance defines "Foundational" (E3) and "Optimized" (E5) controls; the Zero Trust guidance for Copilot lists "Get started with E3" and "Next steps with E5" per step.
  - E5-only (Purview service description, 2026-11-06): DLP that restricts Copilot from processing files and emails; Audit (Premium) for Copilot interactions (up to 1 year); Premium search for Copilot interactions; Communication Compliance prompt and response analysis; Insider Risk Management; DSPM (classic) needs E5 or Purview Suite; auto-labeling and Defender for Cloud Apps are listed under E5.
  - Included with E3 plus Copilot: Audit (Standard, 180 days), retention for Copilot interactions, eDiscovery search, hold, and export, sensitivity labels with encryption, SharePoint Advanced Management features (with at least one Copilot license), built-in prompt injection and jailbreak protections.
  - Extra licenses: Microsoft Agent 365 (Entra and Defender for agents; included in Microsoft 365 E7); Microsoft Entra ID Governance or Entra Suite (access reviews); Microsoft Sentinel is billed separately.
  - Not documented: plan columns for the current DSPM version and for Edge and network DLP; verify before stating a plan.

## R3 – Frameworks to map (FR-009)

- **Zero Trust for Copilot** (updated 2026-11-03): seven layers: data protection; identity and access; app protection; device management and protection; threat protection; secure Teams collaboration; user permissions to data. The page does not mention Cowork or agents.
- **Copilot controls, security and governance pillar** (updated 2026-11-04): areas data security, AI security, compliance and privacy, each with Foundational (E3) and Optimized (E5) controls. Scope does not name Cowork.
- **Decision**: One combined mapping table on the overview: Zero Trust layer or Copilot controls area → North Star page. Cowork and agent coverage is added by the North Star and labeled as such.

## R4 – Data protection facts (US2)

- Sensitivity labels and encryption: Copilot needs both VIEW and EXTRACT usage rights to return content; with VIEW only, it can reference the item with a link without summarizing it. S/MIME and password-protected files have documented limits.
- Label inheritance: Copilot in Word, PowerPoint, and Outlook inherits the highest-priority label. Cowork inherits labels for new Word, Excel, PowerPoint, Outlook, and PDF content; labels with user-defined permissions are not supported yet; no label is applied above 50 MB or when the label is not available to the user. Behavior of user-defined permissions for Microsoft 365 Copilot is not documented.
- DLP location "Microsoft Copilot, Copilot Chat, and Copilot Cowork" (custom template only):
  - block web search for prompts with sensitive information types: available, includes Cowork;
  - block processing of prompts with sensitive information types: preview, rolling out, includes Cowork;
  - block labeled files and emails: available, includes Cowork (emails sent on or after 2025-01-01; no calendar invites);
  - block external email: preview, Copilot and Copilot Chat only, "not yet supported for Cowork";
  - DLP cannot scan files uploaded directly into prompts; policy changes take up to 4 hours; simulation mode is available.
- Purview matrix for Cowork: supported = DSPM and DSPM for AI (classic), auditing, sensitivity labels, encryption without labels, DLP, Insider Risk Management, Communication Compliance, eDiscovery, Data Lifecycle Management; **not supported = data classification, Compliance Manager**. Cowork appears in activity explorer but not in the Apps and agents dashboard or the AI observability page.
- DSPM naming: the current version is "Data Security Posture Management"; "DSPM for AI (classic)" and "DSPM (classic)" are legacy. **Custom data risk assessments are not labeled preview** (contradicts section 04, which says "custom assessments in preview"; correct it and record the divergence).
- **Decision**: Labeling baseline per clarification: default label, auto-labeling (E5; E3 fallback: default label plus manual labeling and recommended labels where available), encryption on highest labels, mandatory labeling for regulated units. DLP for Copilot is E5; E3 fallback: encryption without EXTRACT for the most sensitive content plus restricted content discovery.

## R5 – Oversharing (US2)

- Default DSPM data risk assessment runs weekly for the top 100 SharePoint sites by usage (first results after about 4 days); custom assessments scope users and sources, results after about 48 hours, expire after 30 days; item-level scanning limited to 10 sites.
- SharePoint Advanced Management with at least one Microsoft Copilot license: restricted content discovery, restricted access control, data access governance reports (including "Everyone except external users" insights), site access review delegated to site owners, block download policy, site ownership and inactive-site policies. Restricted site creation is not included.
- Microsoft's blueprint is now titled "Secure & Governed Data Foundation for Microsoft Copilot" with pillars remediate oversharing, set up guardrails, meet regulations.
- **Decision**: Wave process = scope → assess (DSPM, data access governance reports) → site owner access review → fix (permissions, labels, inactive sites) or temporary control (restricted content discovery or restricted access control, recorded as an exception of at most 90 days) → closure criterion from the clarification → record. One worked example.

## R6 – Identity and access (US3)

- Conditional Access: Microsoft's Copilot-specific Conditional Access page was removed (redirects to the planning page). "Enterprise Copilot Platform" and "Copilot Data Platform" are members of the **Office 365** app group in the Conditional Access reference ("subject to change"). Targeting Cowork as a separate resource is not documented.
- Planning guidance: grant control "Device marked as compliant"; report-only mode and policy impact before enforcement.
- Cowork browser tasks run in Microsoft Edge on the user's device and inherit Conditional Access, DLP, and tenant browsing policies; Edge allow, block, and view-only lists apply.
- User consent: Microsoft recommends allowing user consent only for apps from verified publishers for low-impact permissions, plus the admin consent workflow.
- Administrative roles: AI Administrator manages agents and Copilot settings including AI providers; AI Reader and Global Reader are read-only; AI Administrators cannot configure Conditional Access or access package policies (from feature 003).
- **Decision**: Default policy targets the Office 365 app group (which includes the Copilot platform apps) with MFA plus compliant device, rolled out in report-only first. State that a Cowork-specific target is not documented.

## R7 – Agent and extension security (US3)

- Microsoft Entra Agent ID is available to all Entra customers; agent identities are special service principals with sponsors. Lifecycle policies, agent risk in Conditional Access, and overprivileged-agent detection are preview. Extending Entra security features to agents requires Microsoft Agent 365; Conditional Access for agents needs Microsoft 365 E7, or Agent 365 plus Entra ID P1 or Microsoft 365 E3; agent risk needs Entra ID P2 or Microsoft 365 E5.
- Plugins, MCP servers, and individual MCP tools can be blocked or scoped to all users, no users, or specific users and groups; a single skill inside a plugin package cannot be blocked.
- Custom skills in Cowork are not validated by Microsoft (Cowork application card).
- Agent-specific access reviews are not documented.
- **Decision**: Security checks per tier: authentication method, permissions and scopes, data flows (inside versus leaving the Microsoft 365 service boundary), publisher, secrets handling, logging. Detailed threat models stay deferred to section 06.

## R8 – Threat protection (US4)

- Built-in protections ("Microsoft Copilot prompt defense in depth", updated 2026-11-03): block lists and classifiers for prompt injection and jailbreak at ingress, hidden Unicode sanitization, DLP, grounding controls, Safe Links, citations. Jailbreak detections surface in the Microsoft Defender portal and in audit (`JailbreakDetected`). Learn uses "prompt injection" (direct and indirect) and "jailbreak", not "XPIA".
- Defender for Office 365 Plan 2 detects prompt injection content in inbound email.
- Insider Risk Management "Risky AI usage" template: sensitive prompts and responses in Copilot and agents, browsing to generative AI sites; feeds Adaptive Protection (E5).
- Communication Compliance covers Copilot and Copilot Chat interactions (E5 plus Copilot).
- Defender for Cloud Apps "Generative AI" app category to discover and unsanction AI apps (E5).
- Defender real-time protection for Agent 365 tool invocations (Agent 365 license; works best with E5). Cowork-specific Defender coverage is not documented.
- Microsoft Security Dashboard for AI aggregates Defender, Entra, and Purview signals for AI; licensing not stated.
- **Decision**: Eight threat scenarios (data model) mapped to these capabilities with license and status.

## R9 – Incident containment (US4)

- Block an agent organization-wide: Microsoft 365 admin center > Agents > All agents > Block; blocking does not revoke connected-service permissions or credentials. Agent instances can be blocked individually.
- Remove Cowork access: remove the user from every spending policy that selects Cowork; a low credit limit does not block access; there is no other documented single kill switch.
- Block plugins, MCP servers, or MCP tools: Agents > Tools.
- Revoke sessions: Microsoft Graph `revokeSignInSessions` or `Revoke-MgUserSignInSession` (takes a few minutes).
- Other levers: Cowork browsing setting, model settings, web search policy (Work mode), DLP policy.
- **Decision**: Containment table uses only these documented actions; North Star targets from clarification 2.

## R10 – Compliance (US5)

- Audit: Copilot and Cowork interactions logged automatically (`CopilotInteraction`), Audit (Standard) 180 days, Audit (Premium) up to 1 year (E5); 10 years needs an add-on.
- Retention: location "Microsoft Copilot experiences" (separate from Teams chats), also covers Cowork; files referenced by Cowork are retained with an auto-apply label policy on cloud attachments.
- eDiscovery: Copilot activity in the user's mailbox; Cowork transcripts, created files, scheduled prompts, and uploads. Premium search needs E5.
- Residency: Copilot and Copilot Chat follow existing Microsoft 365 commitments; Cowork stores interaction content at rest in 15 listed geographies; files and custom skills follow SharePoint and OneDrive residency.
- EU Data Boundary: EU traffic stays in the boundary; Anthropic models are excluded from the EU Data Boundary until they join starting December 2026; a Cowork-specific EU Data Boundary statement is not documented.
- Web search: policy "Allow web search in Copilot"; on by default in commercial tenants; the DPA, HIPAA, and EU Data Boundary do not apply to generated search queries; Bing receives the user's IP address but not identity; a work-mode-off option disables web search for Researcher and Cowork.
- Anthropic: Microsoft subprocessor; on by default in commercial cloud except EU, EFTA, and UK (off there); setting under Copilot > Settings > AI providers operating as Microsoft subprocessors (AI Administrator or Global Administrator); "Anthropic models with Data Retention" are a separate opt-in under Anthropic's terms.
- Cowork browsing: setting "Allow browser access", **disabled by default**.
- ISO/IEC 42001: Microsoft Copilot and Copilot Chat are in scope; Cowork is not listed.
- Compliance Manager premium templates: EU Artificial Intelligence Act, ISO/IEC 23894, ISO/IEC 42001, NIST AI RMF 1.0 (count toward premium template licenses). Compliance Manager is not supported for Cowork.
- EU AI Act guidance is on the Microsoft Trust Center, not Learn; no Learn compliance offering page for the EU AI Act, NIST AI RMF, or GDPR.
- **Decision on defaults (clarification 3)**: The North Star default enables web search, Anthropic models, and Cowork browsing with controls. Where Microsoft's default differs (Cowork browsing off; Anthropic off in EU, EFTA, and UK), the guidance says so. Turning a setting off needs a documented reason approved by the AI council; the EU Data Boundary exclusion of Anthropic models (until December 2026) and the DPA and EU Data Boundary not applying to web search queries are examples of documented reasons for EU or regulated tenants, not preference.

## R11 – Responsible AI (US6)

- The six principles appear on Learn in the application card for Microsoft Copilot (for organizations) [S-110]; no standalone Learn article.
- The Cowork application card lists risk evaluations including "Unauthorized action execution", states that sensitive actions need explicit approval, that "Don't ask again" applies only to the current conversation, and that custom skills are not validated by Microsoft.
- **Decision**: Principles from the application card; assessment depth per clarification; the tiered pre-authorization rule from clarification is dropped because no admin control enforces it; state the built-in approval behavior and the per-conversation scope of "Don't ask again", and protect High-tier scenarios with enforceable controls (DLP, spending policy and audience scope, plugin and MCP tool blocking, audit review).

## R12 – Icons

- Azure icon set (S-005) includes Conditional Access, Microsoft Entra ID Protection, Intune, Microsoft Sentinel, Key Vault, and Microsoft Defender for Cloud. Entra set (S-003) includes Microsoft Entra ID and Microsoft Entra ID Governance.
- No official icon for Microsoft Defender XDR, Defender for Cloud Apps, Defender for Office 365, or Microsoft Purview. Defender for Cloud is an Azure workload product and must not stand in for Defender XDR.
- **Decision**: Use official Azure and Entra icons where the product matches; use labeled neutral shapes for Defender XDR and Purview, and say so in the Legend. Do not use the retired Azure Information Protection icon for Purview.

## R13 – Cross-section changes

- Section 09: extend SEC-L (add sites in wave scope remediated per closure criterion, label coverage, users under Conditional Access) and SEC-O (add AI incidents by severity and containment within target); no new ids.
- Section 10: append "Security evidence:" per stage (for example Foundation: baseline controls in place, Conditional Access tested in report-only; Controlled pilot: Conditional Access enforced for the pilot group, pilot wave closed, labeling baseline on; Production: Conditional Access enforced for all users, incident containment tested, audit retention verified; Scale: regulated-unit pattern applied; Agentic enterprise: High-tier impact assessments current); align mandatory-control wording.
- Section 04: replace "control configuration detail" deferred entries with pointers; correct "custom assessments in preview"; align the wave Timing line with the closure criterion; add an "AI incident response" row to the responsibility table (US4, T027).
- Section 03: replace the regulated-unit spending policy deferred entry with a pointer to `control-baseline.md`.
- Section 08: keep the network, proxy, and identity runbooks entry, re-pointed to 08-integration-workflows.
- Glossary, decision log, traceability, revalidation checklist, diagram index, source register, contributing, README.

## New sources

Section 05 id block free ids: S-102, S-111 to S-120; overflow continues at S-225. Existing sources reused: S-005, S-006, S-041, S-044, S-045, S-063, S-082, S-084, S-086, S-089, S-092, S-095, S-096, S-100, S-101, S-103, S-104, S-105, S-106, S-107, S-108, S-109, S-110, S-202, S-222.

| Id | Title | URL |
|---|---|---|
| S-102 | Copilot controls security and governance | https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-controls/copilot-controls-security-governance |
| S-111 | Configure usage rights for the Azure Rights Management service | https://learn.microsoft.com/en-us/purview/rights-management-usage-rights |
| S-112 | Microsoft Purview Data Security Posture Management | https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about |
| S-113 | Office 365 App in Conditional Access reference | https://learn.microsoft.com/en-us/entra/identity/conditional-access/reference-office-365-application-contents |
| S-114 | Plan your Microsoft Entra Conditional Access deployment | https://learn.microsoft.com/en-us/entra/identity/conditional-access/plan-conditional-access |
| S-115 | Copilot Cowork local browser tasks | https://learn.microsoft.com/en-us/copilot/cowork/cowork-local-browser |
| S-116 | What is Microsoft Entra Agent ID? | https://learn.microsoft.com/en-us/entra/agent-id/what-is-microsoft-entra-agent-id |
| S-117 | Microsoft Copilot prompt defense in depth | https://learn.microsoft.com/en-us/copilot/plan/copilot-prompt-defense-in-depth |
| S-118 | Security for Microsoft Copilot | https://learn.microsoft.com/en-us/microsoft-365/copilot/security-microsoft-copilot |
| S-119 | Application card: Copilot Cowork | https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card |
| S-120 | Manage generative AI apps | https://learn.microsoft.com/en-us/copilot/manage/manage-generative-ai-apps |
| S-225 | Insider Risk Management policy templates | https://learn.microsoft.com/en-us/purview/insider-risk-management-policy-templates |
| S-226 | Communication compliance for Copilot | https://learn.microsoft.com/en-us/purview/communication-compliance-copilot |
| S-227 | Real-time protection for AI agents (Microsoft Defender) | https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-real-time-protection |
| S-228 | Revoke user access in Microsoft Entra ID | https://learn.microsoft.com/en-us/entra/identity/users/users-revoke-access |
| S-229 | Microsoft Purview auditing solutions | https://learn.microsoft.com/en-us/purview/audit-solutions-overview |
| S-230 | Data, privacy, and security for web search in Microsoft Copilot | https://learn.microsoft.com/en-us/microsoft-365/copilot/manage-public-web-access |
| S-231 | Claude models from Anthropic in Microsoft Online Services | https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor |
| S-232 | Data, privacy, and security for Microsoft Copilot | https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-privacy |
| S-233 | Block sharing with unmanaged AI apps in Microsoft Edge | https://learn.microsoft.com/en-us/purview/dlp-create-policy-block-to-ai-via-edge |
| S-234 | ISO/IEC 42001:2023 – Microsoft compliance offering | https://learn.microsoft.com/en-us/compliance/regulatory/offering-iso-42001 |
| S-235 | Compliance Manager assessments | https://learn.microsoft.com/en-us/purview/compliance-manager-assessments |
| S-236 | Microsoft Purview service description | https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description |
| S-237 | Prompt injection protection in Microsoft Defender for Office 365 | https://learn.microsoft.com/en-us/defender-office-365/step-by-step-guides/prompt-injection-protection-defender-for-office-365 |
| S-238 | Claude models from Anthropic and the EU Data Boundary | https://learn.microsoft.com/en-us/copilot/implement/copilot-anthropic-apps |

Titles are re-checked when each page is written; the register task adds only the ids a page cites.
