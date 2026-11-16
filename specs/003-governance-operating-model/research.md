# Research: Governance Operating Model

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md) | **Date**: 2026-11-16

Product facts below were checked on Microsoft Learn on 2026-11-16 to shape the design. Every fact used in the documentation is re-verified at authoring time and cited in the source register (FR-024).

## R1. Page set inside section 04

- **Decision**: Rewrite `docs/04-governance-operating-model/index.md` as the section overview and add eight pages in the same folder:
  1. `operating-model.md`: governance bodies (AI council with charter, Copilot center of excellence, business-unit governance, security and compliance function), operating model options with hub-and-spoke as the North Star default, and what stays central or is federated (FR-007, FR-008, FR-023 AI council).
  2. `decision-rights-and-forums.md`: the responsibility allocation (one accountable role per activity) and the forum calendar with default cadences (FR-009, FR-010).
  3. `policy-framework.md`: the four policy layers, policy catalog, risk appetite statement structure, and scope decision rules (FR-011, FR-013, FR-023 scope and risk appetite).
  4. `risk-tiers.md`: Low, Medium, High, and Prohibited, with criteria, classification rule, minimum evidence, approver, decision time, recertification, and the third-party minimum (FR-012, FR-023 certification criteria).
  5. `agent-and-extension-lifecycle.md`: lifecycle stages mapped to Agent 365 and admin center controls, Cowork settings, ownerless and third-party agents, and licensing boundaries (FR-014, FR-015, FR-016).
  6. `data-governance-oversight.md`: oversharing remediation decisions, Purview and SharePoint Advanced Management evidence, and Cowork gaps (FR-017).
  7. `approvals-and-exceptions.md`: approval workflows per tier, separation of duties with alternative approvers, and the exception process (FR-018, FR-019).
  8. `monitoring-and-improvement.md`: governance KPIs, periodic reviews, stage gate evidence, incident feedback, and revalidation (FR-020, FR-021).
- **Rationale**: One or two pages per user story keeps each page near the 900-word target while still giving the operating model its own home. File names follow the questions readers bring (SC-008).
- **Alternatives considered**:
  - Five larger pages (each would exceed the target and need a justification).
  - Merging operating model with decision rights (the responsibility table alone fills half a page).

## R2. Microsoft governance framing ("Copilot controls")

- **Decision**: Learn now titles the framework **"Copilot controls"** (formerly Copilot Control System), with three pillars:
  - **Security and governance**: data security, AI security, compliance and privacy.
  - **Management controls**: licensing and metering, agent lifecycle, customization.
  - **Measurement and reporting**: readiness and adoption, productivity impact, business value.

  The overview page includes one compact table mapping these pillars to the North Star pages (FR-008a). It notes the former name once and states that the overview does not name Copilot Cowork or Agent 365 (verified 2026-11-16). Copilot Studio controls listed under agent lifecycle are excluded.
- **Rationale**: The framing is current and stable (pages dated 2026-02-25, updated 2026-11-04). A mapping helps readers move between Microsoft's documentation and the North Star.
- **Sources**: Copilot controls overview (new).

## R3. Microsoft Agent 365 governance capabilities (verified 2026-11-16)

- **Decision**: Map the lifecycle to these documented controls.
  - **Registry**: Agents > All Agents > Registry, with "Agents without owners" and "Unmanaged agents" cards (S-082).
  - **Actions**: install and uninstall, activate, block and unblock, delete and restore, assign a new owner, publish to store, reject submission (agent actions, new).
  - **Availability and deployment**: Just me, Entire organization, or Specific users or groups (agent availability, new).
  - **Rules**: reassign ownerless Agent Builder agents to the manager; block ownerless agents without usage; apply templates (agent settings, new).
  - **Policy templates**: bundles of Entra, Purview, SharePoint, and Defender protections (policy templates, new).
  - **Roles**: AI Administrator manages agents. AI Reader and Global Reader have read-only registry access. AI Administrators cannot configure Conditional Access or access package policies (roles, new; Entra roles reference, new).

  Licensing boundary (S-081): the following are included with Microsoft 365 plans:
  - registry inventory;
  - basic governance actions (publish, deploy, block, delete, approve, assign, reassign owner);
  - rules-based lifecycle actions.

  These need Agent 365 or Microsoft 365 E7:
  - policy templates;
  - observability;
  - tenant-wide tool control;
  - the Graph API;
  - Entra lifecycle and access packages for agents;
  - Purview, Defender, and Intune extensions;
  - registry risk signals.

  The lifecycle page states the baseline and gives a compensating process (manual monthly registry review, access reviews where licensed) when advanced capabilities are not licensed, linking to section 03 for licensing.
- **Rationale**: These capabilities make the governance decisions enforceable (constitution Principle I).
- **Preview or limited** (label with date):
  - Shadow AI (public preview, Frontier).
  - Local agents, agents on multiple tenants, and agents with their own identity (preview).
  - The MCP Requests tab (preview).
  - Tool-level MCP control (rolling out).

## R4. Plugins, skills, MCP servers, and Copilot Cowork settings

- **Decision**: The lifecycle page describes the following controls.
  - **Availability**: by publisher category (Microsoft, your organization, certified external publishers) and audience (all, none, specific users and groups); access requests; admin upload; block; MCP server approve or reject (S-084).
  - **Cowork access**: granted only by spending policy scope; to remove access, remove the user from every policy that selects Cowork (S-006, S-045).
  - **Cowork plugins**: organization-wide publication of user-uploaded plugins needs tenant admin approval; sharing with specific people does not; blocking removes access for everyone; there is no single tenant switch for plugin sharing (S-126).
  - **Cowork models and browsing**: models are disabled tenant-wide under Copilot > Settings, and model templates on spending policies control which models Cowork can use (S-063); browser use has its own tenant setting (S-006).
  - **Cowork approvals**: users approve before automated tasks send email, post messages, or change shared systems (S-006).
  - **Audit**: Cowork activity is recorded in the unified audit log (S-006, S-126).
- **Rationale**: FR-016 requires Cowork-specific settings and decision owners.
- **Note**: The cowork-admin-governance page says the Cowork entry under All Agents no longer controls access; the guidance states this to avoid a dead control.

## R5. Data governance evidence (Purview, SharePoint Advanced Management, Entra)

- **Decision**: Governance uses these evidence sources; control configuration stays in section 05.
  - **Purview DSPM**: weekly oversharing data risk assessment of the top 100 SharePoint sites (custom assessments in preview), plus activity explorer (S-106).
  - **Purview Audit**: Copilot and Cowork events (S-044, S-100, S-103).
  - **Purview insider risk and communication compliance**: Insider Risk Management (risky AI usage) and Communication Compliance.
  - **SharePoint Advanced Management**: included once at least one Microsoft Copilot license is assigned. It provides data access governance reports, site access review delegated to site owners, restricted content discovery (temporary control), and inactive site and ownership policies (SAM with Copilot license, new).
  - **Microsoft Entra access reviews**: reviews of group membership. They require Entra ID Governance or the Entra Suite (some P2 capabilities). No page links them specifically to Copilot licensing or spending-policy groups, so the guidance recommends reviewing those groups as a North Star practice (S-202).

  Documented Cowork gaps (S-100): no data classification or Compliance Manager support; not shown in the Apps and agents dashboard or AI observability; labels with user-defined permissions are not supported; fewer one-click DSPM policies. Each gap gets a compensating governance control (for example, the quarterly review samples Cowork activity in activity explorer).
- **Rationale**: Oversharing remediation is the main data governance decision per rollout wave; these are the documented evidence producers.

## R6. Center of excellence and roles

- **Decision**: Microsoft's center-of-excellence guidance on Learn is for agents. It defines a CoE as "the organizational vehicle that turns strategy and intent into repeatable, trusted execution" and names governance, platform, build, and adoption roles. No Copilot-specific CoE or governance-role page exists on Learn. The North Star models a "Copilot center of excellence" body staffed by existing canonical roles and adds only "business-unit governance lead" (clarification). The Microsoft roles are mapped to North Star roles in one sentence on the operating model page.
- **Sources**: Agents center of excellence roles (new).

## R7. Risk tiers replacing certification tiers

- **Decision**:
  - The risk tiers are Low, Medium, and High, plus a Prohibited category (clarification).
  - Criteria: audience, data sensitivity, write or action capability, external connectivity, autonomy.
  - Classification rule: the highest triggered criterion wins.
  - Third-party agents are never below Medium.
  - Migration: personal maps to Low, departmental to Medium, and enterprise or high-impact to High unless the criteria give a higher tier. Section 06 (lines 13, 46–52, 66–68, 74), section 10 (Scale controls "Certification tiers" becomes "Risk tiers"), and the glossary term are updated.
  - A new decision record supersedes DR-023, whose status changes to superseded.
- **Rationale**: One scheme with a deterministic rule makes SC-003 testable and avoids two parallel tier sets.

## R8. Validator change for the aspirational word limit

- **Decision**: Add an optional front-matter field `length-justification`.
  - Above 900 words with a non-empty justification: a NOTE ("accepted").
  - Above 900 words without one: a WARN.
  - A justification on a page at or below 900 words: a WARN (unnecessary).
  - Below 400 words: a WARN.

  Section 04 pages also use `diagram-style: reference`, which is already validated.
- **Rationale**: Implements FR-006 and keeps the concision principle visible; the reason travels with the page.
- **Alternatives considered**: Raising the limit globally (weakens concision); per-section limits in the validator (hidden rule).

## R9. Cross-section edits (minimal; sections 05–11 are placeholders)

- **Decision**:
  - **Section 01**: re-point the two deferred entries (scope decision rules, risk appetite) to `../04-governance-operating-model/policy-framework.md`.
  - **Section 06**: replace certification tier wording with risk tiers and link to `risk-tiers.md`. Its deferred entry for certification evidence templates stays and points to section 04.
  - **Section 09**: extend the GOV-L definition (assets with owner and current review; ownerless resolved within 30 days; recertification on time) and the GOV-O definition (orphaned assets, overdue exceptions, decision-time adherence). No new KPI ids.
  - **Section 10**: add a "Governance evidence:" clause to each stage's Exit criteria and replace "Certification tiers" with "Risk tiers".
  - **Appendix**:
    - Exception template: add a "Compensating controls" field and the default lapse at expiry.
    - Glossary: add the role "business-unit governance lead" and the terms risk tier, Prohibited, and Copilot center of excellence; retire "certification tier".
    - Also update the source register, diagram index, decision log, traceability (Control plane products), and revalidation checklist.
  - **Contributing and README**: add topic lookup rows; update the follow-up topics (resolved: scope decision rules, risk appetite, risk tiers, AI council charter; still deferred: certification evidence templates, champion program, support cost allocation).
  - Each edited placeholder page trims words to stay within 900 words.
- **Rationale**: One home per topic; placeholder sections keep their structure.

## R10. Icons and diagram style

- **Decision**:
  - Use the reference style and helper from feature 002.
  - Official icons:
    - Microsoft Entra ID and Entra ID Governance (Entra set, Azure Identity Governance icon);
    - Azure Policy and Compliance where they represent a governance concept rather than an Azure product;
    - Microsoft Agent 365 (Power Platform set);
    - Microsoft 365 generic glyphs.
  - No official icon exists for Microsoft Purview, Microsoft 365 Copilot, Copilot Cowork, or the Microsoft 365 admin center, so the fallback rule applies. The Wikimedia Purview logo is not an official Microsoft source and is excluded. Legends list only the icons and gaps each diagram shows.
  - The existing D-04-02 swimlane diagram (`control-plane.drawio.svg`) is replaced by the overview's reference diagram.
- **Sources**: S-002, S-003, S-005, S-073.

## R11. Default values (North Star default, adjustable)

- **Decision**:
  - Decision times: 5, 10, and 20 business days for Low, Medium, and High.
  - Ownerless agents: resolved within 30 days, with the platform owner as temporary owner.
  - Exceptions: at most 90 days; they lapse automatically.
  - Recertification: every 12, 6, and 3 months.
  - Forum cadences as clarified.
  - Alternative approver for separation of duties in small teams: the Copilot center of excellence or another business unit's governance lead.

  All values are labeled and recorded in one decision record.
- **Rationale**: Clarified defaults; the alternative approver default closes the remaining minor gap from clarification.

## New sources (section 04 id block S-085 to S-099)

| Planned id | Title | URL |
|---|---|---|
| S-085 | Copilot controls overview | https://learn.microsoft.com/en-us/copilot/implement/copilot-controls-overview |
| S-086 | Governance and Lifecycle actions for agents available in Microsoft 365 admin center | https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions |
| S-087 | Agent settings in Microsoft 365 admin center | https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings |
| S-088 | Policy templates | https://learn.microsoft.com/en-us/microsoft-agent-365/admin/policy-template |
| S-089 | Agent management roles and permissions in Microsoft 365 admin center | https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-roles-perms |
| S-090 | Agents admin guide for Microsoft 365 | https://learn.microsoft.com/en-us/microsoft-365/copilot/agent-essentials/m365-agents-admin-guide |
| S-091 | How do we start governing agents without slowing innovation? | https://learn.microsoft.com/en-us/microsoft-agent-365/guidance/govern-agents-support-innovation |
| S-092 | SharePoint Advanced Management features in Microsoft Copilot licenses | https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license |
| S-093 | Governing Agent Identities - Microsoft Entra ID Governance | https://learn.microsoft.com/en-us/entra/id-governance/agent-id-governance-overview |
| S-094 | Define roles, responsibilities, and decision rights | https://learn.microsoft.com/en-us/agents/center-of-excellence/roles-responsibilities |
| S-095 | Microsoft Entra built-in roles | https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/permissions-reference |
| S-096 | Secure & Governed Data Foundation for Microsoft Copilot - Foundational Deployment Guidance | https://learn.microsoft.com/en-us/copilot/plan/secure-govern-copilot-foundational-deployment-guidance |
| S-097 | Ecosystem partner agents available in Agent 365 | https://learn.microsoft.com/en-us/microsoft-agent-365/third-party-agents |

Existing sources reused: S-006, S-024, S-044, S-045, S-063, S-081 to S-084, S-100, S-103, S-106, S-126, S-202, S-222.
