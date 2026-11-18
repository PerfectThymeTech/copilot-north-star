# Feature Specification: Security, Compliance, and Responsible AI

**Feature Branch**: `004-security-compliance-rai`

**Created**: 2026-11-17

**Status**: Draft

**Input**: User description: "In this spec I want you to focus on the Security, compliance, and responsible AI aspect of implementing Microsoft 365 Copilot and Cowork within the organization. Also cover other platforms like Agent 365 or Purview if they are key for this. Document best practices, strategies, and considerations for establishing and managing a Security, compliance, and responsible AI for Microsoft 365 Copilot and Cowork within an organization. You are also allowed to completely rewrite the `docs\05-security-compliance-responsible-ai\index.md` and redesign all diagrams in this section and even change the design or get additional icons. Consider all other later sections after this one to only contain placeholder content, with the understanding that they will be expanded and refined in subsequent specifications. You can also redesign all existing diagrams in this section to better reflect the governance operating model and its components. Align to the design from previous sections. Consider the 900 word limit to be aspirational to ensure concise and focused documentation of the governance operating model. If you go beyond this limit, ensure that the additional content adds significant value and clarity to the governance framework being described."

## Context

The North Star documentation already has a foundation for section `05-security-compliance-responsible-ai`: one overview page with identity, data protection, audit, residency, and responsible AI basics, and two diagrams (D-05-01 generic, D-05-02 product-specific in the older swimlane style). Section 03 (licensing and cost) and section 04 (governance operating model) are complete and define the risk tiers (Low, Medium, High, Prohibited), the approvers, the policy framework, and the governance forums. Section 04 deliberately links all control configuration to section 05 ("one home per topic"), and five deferred entries in sections 03, 04, and 08 point to section 05.

This feature turns section 05 into the single home for **how** Microsoft 365 Copilot and Copilot Cowork are secured, kept compliant, and used responsibly: the control baseline, identity and agent access, data protection and oversharing, AI threat protection and incident response, compliance obligations, and responsible AI practice. Governance decisions (who approves, which tier) stay in section 04; section 05 states which controls each tier requires and how to configure and evidence them. Microsoft Purview, Microsoft Entra, Microsoft Defender, and Microsoft Agent 365 are covered where they secure or evidence Copilot and Cowork. Copilot Studio remains out of scope.

## Clarifications

### Session 2026-11-18

- Q: Which Microsoft 365 license level should the security control baseline assume? → A: Microsoft 365 E5 plus Microsoft 365 Copilot (Premium) as the baseline; E5-only controls are labeled with an E3 fallback or manual compensating control, and the guidance includes a short note listing the licenses the baseline requires (linking to section 03 for licensing detail).
- Q: Which default response targets should the AI incident process use? → A: Severity-based North Star defaults, adjustable: Critical (sensitive data left the organization or an agent acted harmfully) triage within 1 hour and containment within 4 hours; High triage within 4 hours and containment within 24 hours; Medium and Low triage within 1 business day and handled in the weekly operations review; root cause review within 10 business days for Critical and High.
- Q: Should the roadmap stage table get a short "Security evidence:" clause in each stage's exit criteria? → A: Yes; add a short "Security evidence:" clause to every stage's exit criteria and align the existing mandatory-control wording with the security baseline. The 900-word limit is aspirational for edited pages too: section 10 may exceed it with a recorded length-justification instead of trimming content that adds value.
- Q: How should section 05 handle the deferred topics from sections 03 and 08? → A: Resolve "spending policy templates for regulated business units" in section 05 as a short security pattern (a spending policy is the Cowork access grant), and keep "network, proxy, and identity configuration runbooks" deferred with its target re-pointed to 08-integration-workflows.
- Q: Which reference frameworks should the responsible AI and compliance guidance name? → A: Microsoft's six responsible AI principles (fairness, reliability and safety, privacy and security, inclusiveness, transparency, accountability) as the North Star default, adjustable; example regulatory mapping rows for the EU AI Act, GDPR, ISO/IEC 42001, and the NIST AI Risk Management Framework, all labeled as examples and not legal advice.
- Q: When should users be allowed to pre-authorize Cowork actions (sending, posting, or changing shared systems without per-action approval)? → A: Low tier: allowed. Medium tier: allowed only for actions on the user's own files, mail, and calendar. High tier: never; every external send or shared-system change needs per-action approval. Prohibited uses stay rejected. (Superseded during analysis on 2026-11-18: no admin control enforces a per-tier rule, and "Don't ask again" applies only to the current conversation, so the tiered rule is replaced by the documented built-in approval behavior plus enforceable controls for High-tier scenarios.)
- Q: Should section 05 also cover controlling employees' use of non-Microsoft AI apps (shadow AI)? → A: Yes, as a short subsection: discover AI app use, limit sensitive data flowing to unapproved AI apps, and steer users to Copilot, using documented Microsoft capabilities with licensing and status labels; a full shadow AI program is out of scope.
- Q: What default position should the guidance take on web search grounding, Anthropic models, and Cowork browsing? → A: Keep all three on by default with documented controls (DLP for sensitive prompts in web search, browsing under device and browsing policies); North Star default, adjustable. Turning a setting off, including for regulated business units, needs a specific documented reason (for example a regulatory, contractual, or data residency obligation, or a verified risk) approved by the AI council; preference alone (for example not liking a model provider) is not a valid reason.
- Q: How deep should the responsible AI impact assessment be at each risk tier? → A: Low: a 5-question self-check by the maker (purpose, data, affected people, human review, misuse). Medium: a short assessment form (purpose, affected people, potential harms, mitigations, transparency, monitoring owner) reviewed by the platform owner. High: the full impact assessment, independently reviewed by the security and compliance reviewer before the AI council decides.
- Q: Which devices should users be allowed to use Copilot and Cowork from by default? → A: Multifactor authentication plus a managed or compliant device for both Microsoft 365 Copilot and Copilot Cowork, with no access from unmanaged devices (North Star default, adjustable).
- Q: What evidence should count as "done" for oversharing remediation before a rollout wave can start? → A: All high-risk oversharing findings for in-scope sites are fixed or covered by a temporary control (for example restricted content discovery) recorded as an exception of at most 90 days; medium and low findings have an owner and a due date; site owners have completed their access review (North Star default, adjustable).
- Q: What minimum sensitivity labeling should be in place before broad Copilot rollout? → A: Published labels with a default label for new documents and email, automatic labeling of sensitive information types (E5), and encryption on the highest labels; mandatory labeling only for regulated business units (North Star default, adjustable). Tenant-specific label names stay in the deferred label taxonomy.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Establish the security control baseline (Priority: P1)

A security and compliance reviewer and a platform owner need one control baseline for Copilot and Cowork: which controls apply in which layer (identity, devices, data, apps and agents, network, threat protection, compliance), which Microsoft capability enforces each, which risk tier requires it, and which maturity stage it must be in place by. They use it to prepare the tenant for the controlled pilot and to know which additional controls Medium- and High-tier requests need.

**Why this priority**: Every other security and compliance activity depends on an agreed baseline, and section 04 already routes all control configuration questions here.

**Independent Test**: Using only the security guidance, a reviewer produces a pilot readiness baseline (controls, enforcing capability, owner, status) for a sample tenant and states the extra controls a High-tier Cowork scenario needs.

**Acceptance Scenarios**:

1. **Given** a tenant preparing the controlled pilot, **When** the reviewer reads the baseline, **Then** each control lists its layer, enforcing Microsoft capability, owner role, minimum risk tier, stage, and status with verification date.
2. **Given** a High-tier request classified in section 04, **When** the reviewer looks up its tier, **Then** the guidance lists the additional controls and evidence that tier requires, without restating tier criteria or approvers.
3. **Given** a reader familiar with Microsoft's Copilot controls framework, **When** they look for the security and governance pillar, **Then** they find a mapping from its capability areas to the North Star security pages.

---

### User Story 2 - Protect data and remediate oversharing before each rollout wave (Priority: P1)

A security and compliance reviewer and site owners need a repeatable way to find and fix oversharing, label and protect sensitive content, and prevent Copilot and Cowork from processing data they should not, before each rollout wave and continuously afterwards.

**Why this priority**: Copilot and Cowork surface whatever users can already reach; oversharing is the largest and most immediate exposure and gates every rollout wave.

**Independent Test**: For a sample wave, the reader lists the assessment to run, the remediation steps by owner, the protection controls (labels, encryption, DLP), the temporary controls allowed, and the Cowork-specific gaps with their compensating controls.

**Acceptance Scenarios**:

1. **Given** a wave scope of SharePoint sites, **When** the reviewer follows the remediation guidance, **Then** they know which assessment to run, which report each site owner reviews, which fixes are permanent versus temporary, and what evidence closes the wave.
2. **Given** content labeled with encryption, **When** a user asks Copilot or Cowork about it, **Then** the guidance explains which usage rights are needed and what happens without them.
3. **Given** a Cowork scenario, **When** a needed Purview control is not supported for Cowork, **Then** the guidance names the gap with status and date and a compensating control.

---

### User Story 3 - Secure identity, access, and agents (Priority: P2)

A platform owner and security and compliance reviewer need to configure who can use Copilot and Cowork under which conditions, which administrative roles manage them, how user consent and agent identities are controlled, and how plugins, connectors, and MCP servers authenticate and are authorized.

**Why this priority**: Identity is the first control layer and the boundary for Cowork actions, which run with the user's permissions; it is required before Medium- and High-tier agents go live.

**Independent Test**: The reader defines the Conditional Access approach, the administrative role assignments with least privilege, the consent setting, and the access requirements for a plugin that uses a remote MCP server.

**Acceptance Scenarios**:

1. **Given** Copilot and Cowork users, **When** the platform owner designs access policies, **Then** the guidance states the Conditional Access default (multifactor authentication plus a managed or compliant device for both Copilot and Cowork, no unmanaged access), how to roll it out safely, and how Cowork browser tasks inherit device and browsing policies.
2. **Given** administrators of Copilot, Cowork, and agents, **When** roles are assigned, **Then** the guidance names the least-privileged documented role for each task and the tasks that need a more privileged role.
3. **Given** an agent or plugin that calls an external service, **When** it is reviewed, **Then** the guidance lists the authentication, permission, and data-flow checks by risk tier and where agent identities are governed.

---

### User Story 4 - Detect and respond to AI threats and incidents (Priority: P2)

Operations and support and the security and compliance reviewer need to know the AI-specific threats to Copilot and Cowork (for example prompt injection through content or web pages, jailbreak attempts, data exfiltration through actions, risky or malicious insider use, compromised or misbehaving agents), which Microsoft capabilities detect them, and how to contain, investigate, and recover.

**Why this priority**: Agentic actions widen the blast radius; the organization needs a tested way to stop an agent or remove Cowork access and to investigate with audit evidence before the production stage.

**Independent Test**: For eight sample threat scenarios, the reader names the preventive control, the detection signal, the containment action, and the evidence source.

**Acceptance Scenarios**:

1. **Given** a suspected prompt injection that caused a Cowork action, **When** the responder follows the incident guidance, **Then** they know how to contain it (block the agent or plugin, remove Cowork access, revoke sessions), which audit and activity records to collect, and who decides recovery.
2. **Given** risky AI usage by a user, **When** it is detected, **Then** the guidance names the detection capability, the responsible role, and the link to the governance exception or disciplinary process.
3. **Given** a capability that is preview or licensed separately, **When** it is part of the response design, **Then** the guidance labels its status and licensing boundary and names a generally available fallback.

---

### User Story 5 - Meet compliance obligations (Priority: P2)

A security and compliance reviewer and legal and privacy stakeholders need to show that Copilot and Cowork meet audit, retention, eDiscovery, data residency, privacy, and regulatory obligations, and to know where Microsoft's commitments end and the organization's obligations begin.

**Why this priority**: Compliance evidence is required at the production stage gate and for regulated business units; gaps must be known before production.

**Independent Test**: The reader maps a sample set of obligations (record retention, legal hold, data residency, privacy impact assessment, regulator inquiry) to the Microsoft capability, configuration owner, and evidence for Copilot and Cowork.

**Acceptance Scenarios**:

1. **Given** a retention requirement for AI interactions, **When** the reviewer configures retention, **Then** the guidance states which location covers Copilot and Cowork interactions and what is and is not retained.
2. **Given** a legal hold or investigation, **When** eDiscovery is used, **Then** the guidance states which Copilot and Cowork content is discoverable.
3. **Given** a tenant whose default geography is outside the listed residency commitments, **When** the reviewer checks residency, **Then** the guidance states the limitation with status and date.
4. **Given** a regulatory framework the organization follows, **When** the reviewer maps it, **Then** the guidance provides a mapping structure and states that legal interpretation is the organization's responsibility.

---

### User Story 6 - Operationalize responsible AI (Priority: P3)

The AI council, business owners, and the security and compliance reviewer need a practical responsible AI practice for Copilot and Cowork: principles, a use-case impact assessment scaled by risk tier, human oversight rules for agentic actions, transparency to users, and monitoring of quality and harms.

**Why this priority**: Responsible AI review is part of the High-tier evidence in section 04 and becomes critical as the organization moves to agentic scenarios; it builds on the baseline and the governance model.

**Independent Test**: For a sample High-tier Cowork scenario, the reader completes an impact assessment outline (purpose, affected people, harms, mitigations, human oversight, monitoring, owner) using only the responsible AI guidance.

**Acceptance Scenarios**:

1. **Given** a request of any tier, **When** the business owner prepares evidence, **Then** the guidance states the responsible AI evidence required for that tier, consistent with the tier requirements in section 04.
2. **Given** a Cowork scenario with automated actions, **When** human oversight is designed, **Then** the guidance states which actions need user approval, how the built-in approval behavior works, which enforceable controls protect High-tier scenarios, and which actions are Prohibited without human review.
3. **Given** a use case in production, **When** quality or harm signals appear, **Then** the guidance states how they are monitored, reported, and fed back into the governance review.

### Edge Cases

- A Purview control is not supported for Cowork interactions (for example data classification or Compliance Manager): the guidance must state the gap with status and date and a compensating control instead of assuming parity.
- Content is protected with a label that uses user-defined permissions, or a Cowork-created file exceeds the size for label inheritance: the guidance must state the documented behavior.
- A control the design relies on is preview, rolling out, or available only with an additional license: the section 04 preview rule applies (a High-tier request must not rely solely on it); the guidance names the generally available or manual fallback and links licensing to section 03.
- A user needs Copilot on an unmanaged or personal device (for example a contractor or bring-your-own-device user): the default denies access; any exception follows the section 04 exception process with an expiry and compensating controls.
- Users choose "Don't ask again" for a Cowork approval: the approval applies only to the current conversation (documented behavior); no admin setting controls it, so High-tier scenarios rely on enforceable controls (DLP, access scoped through the spending policy and audience, blocking plugins and MCP tools, audit review) rather than user behavior, and acceptable use guidance tells users not to skip approvals for external sends or shared-system changes.
- A plugin connects to a remote MCP server or external service outside the Microsoft 365 service boundary: the guidance must state that data leaving the boundary falls under the external service's terms and requires vendor review.
- An organization wants to disable a model provider (for example Anthropic models), web search grounding, or Cowork browsing: the default is on with documented controls; turning a setting off needs a specific documented reason (regulatory, contractual, or data residency obligation, or a verified risk) approved by the AI council, and preference alone is not a valid reason. The guidance must state the documented settings and the effect of turning each off.
- The tenant's default geography is outside the listed residency commitments, or the organization uses a government or sovereign cloud: the guidance must label the limitation; commercial cloud is assumed.
- Restricted content discovery or a similar temporary control is used to unblock a wave: it must be recorded as an exception with expiry (section 04).
- A security incident involves an agent without an owner: the platform owner is the temporary owner (section 04) and containment must not wait for ownership.
- Microsoft renames or restructures a security capability during authoring: the guidance uses the current name, notes the former name once, and records the divergence in the decision log.

## Requirements *(mandatory)*

### Functional Requirements

**Scope, structure, and conventions**

- **FR-001**: The guidance MUST deepen the existing section `05-security-compliance-responsible-ai` by adding pages inside that section folder and linking them from the section page; changes to other sections are limited to the minimal additions required by FR-019 (measurement KPIs), FR-020 (roadmap "Security evidence:" clauses and control wording), FR-021 (appendix registers), FR-022 (resolved or re-pointed deferred entries), and links from existing pages, without restructuring them. Sections 06 to 11 remain placeholders.
- **FR-002**: The section overview page `docs/05-security-compliance-responsible-ai/index.md` MAY be completely rewritten; the rewritten page MUST remain a stand-alone overview that follows the section-page contract, MUST route readers to every new page through a reading path that states the question each page answers, and MUST keep or re-point the existing deferred entries.
- **FR-003**: All diagrams in section 05 (currently D-05-01 and D-05-02) MAY be redesigned or replaced. Product-specific diagrams MUST use the reference-architecture style used in sections 03 and 04 (white canvas, titled boundary boxes, official icons with product names, numbered steps explained in a Steps list below the diagram). Replaced or renumbered diagram ids MUST be updated everywhere they are referenced.
- **FR-004**: Every page in section 05 MUST carry both a generic and a product-specific diagram and follow the foundation conventions (summary, purpose and audience, key considerations, concise recommendations, security/governance/measurement implications, known limitations with status and verification date, deferred detail, related sections, Microsoft Learn references).
- **FR-005**: Additional official Microsoft icon sets MAY be obtained to improve product-specific diagrams (for example Microsoft Defender or security icons). Every set MUST come from an official Microsoft source, be recorded in the source register with retrieval date and usage terms, be used unmodified, and never be committed; where no official icon exists (for example Microsoft Purview), the existing fallback rule applies.
- **FR-006**: Pages SHOULD stay within about 400 to 900 words outside diagrams and references; the limit is aspirational. A page, including an existing page in another section edited by this feature (for example section 10), MAY exceed 900 words when the additional content adds significant value and records a one-sentence `length-justification`, which the documentation checks report as accepted.

**Control baseline (US1)**

- **FR-007**: The guidance MUST define one security control baseline for Copilot and Cowork organized by layer (at least identity and access, devices and endpoints, data protection, apps, agents and extensions, threat protection, compliance and audit). Each control MUST name the enforcing Microsoft capability, owner role, minimum risk tier (Low, Medium, High as defined in section 04), the maturity stage by which it is required, and its status with verification date. The baseline assumes Microsoft 365 E5 plus Microsoft 365 Copilot (Premium); controls that need E5 (or another additional license such as Microsoft Agent 365 or Microsoft Entra ID Governance) MUST be labeled and paired with an E3 fallback or a manual compensating control, and the guidance MUST include a short note listing the licenses the baseline requires, linking to section 03 for licensing detail rather than restating it.
- **FR-008**: The guidance MUST state the additional controls and security evidence required per risk tier (Medium adds to Low, High adds to Medium), linking to the section 04 risk tiers page for criteria and approvers rather than restating them. This resolves the "control configuration detail" deferred entries in section 04.
- **FR-009**: The guidance MUST map Microsoft's Zero Trust guidance for Copilot and the security and governance pillar of Copilot controls to the North Star security pages in one compact table each or one combined table, with verification date.

**Data protection (US2)**

- **FR-010**: The guidance MUST describe the oversharing remediation process per rollout wave (assessment, site owner review, permanent fixes, temporary controls such as restricted content discovery, evidence that closes the wave), consistent with the decision rights in section 04 (security and compliance reviewer accountable, site owners responsible). This resolves the deferred "wave remediation runbook for site owners" entry at the level of a process, not a tenant-specific runbook. A wave is closed (North Star default, adjustable) when all high-risk oversharing findings for in-scope sites are fixed or covered by a temporary control recorded as an exception of at most 90 days, medium and low findings have an owner and a due date, and site owners have completed their access review. The guidance MUST include one worked wave example that applies this criterion.
- **FR-011**: The guidance MUST describe sensitivity labels and encryption (including usage rights Copilot needs) with the minimum labeling baseline required before broad rollout (North Star default, adjustable: published labels with a default label for new documents and email, automatic labeling of sensitive information types under E5 with an E3 fallback, encryption on the highest labels, and mandatory labeling only for regulated business units; tenant-specific label names stay in the deferred label taxonomy), data loss prevention for Copilot, Copilot Chat, and Cowork (prompts with sensitive information, labeled files and emails, web search), and the documented Cowork label inheritance behavior and limits, with status and verification date.
- **FR-012**: The guidance MUST list every documented Microsoft Purview capability gap for Cowork with status, date, and a compensating control, and MUST name controls that are preview or licensed separately with their licensing boundary (linking to section 03).
- **FR-012a**: The guidance MUST include a short subsection on non-Microsoft AI apps (shadow AI): how to discover AI app use, how to limit sensitive data flowing to unapproved AI apps, and how to steer users to Microsoft 365 Copilot as the approved alternative, naming only documented Microsoft capabilities with licensing and status labels. A full shadow AI program (app approval process, network blocking design) is out of scope.

**Identity, access, and agents (US3)**

- **FR-013**: The guidance MUST describe Conditional Access for Copilot and Cowork with the North Star default, adjustable, of multifactor authentication plus a managed or compliant device for both Microsoft 365 Copilot and Copilot Cowork and no access from unmanaged devices (conditions, safe rollout such as report-only mode, and the documented way to target Copilot and Cowork in policies), device and browser considerations for Cowork browser tasks, user consent settings, and least-privilege administrative roles for Copilot, Cowork, and agent management, naming documented roles and the tasks that need more privileged roles.
- **FR-014**: The guidance MUST define security review checks for agents, plugins, skills, connectors, and MCP servers by risk tier (authentication, permissions, data flows inside and outside the Microsoft 365 service boundary, publisher, secrets handling) and describe where agent identities are governed (for example Microsoft Entra Agent ID), with status and verification date. Detailed threat models and red-team scenarios for extensions stay deferred to section 06.

**Threat protection and incident response (US4)**

- **FR-015**: The guidance MUST describe the AI-specific threat scenarios for Copilot and Cowork (at least prompt injection through content or web pages, jailbreak attempts, data exfiltration through actions or connectors, oversharing exposure, risky insider use, compromised or ownerless agents) and, for each, the preventive control, detection capability (for example Microsoft Defender, Microsoft Purview Insider Risk Management, Communication Compliance, Data Security Posture Management for AI), and containment action.
- **FR-016**: The guidance MUST define an AI incident response process (detection, triage with severity, containment including blocking an agent or plugin and removing Cowork access, investigation with audit and eDiscovery evidence, recovery, and lessons learned fed to the governance review), with roles from the glossary and these response targets labeled "North Star default, adjustable": Critical (sensitive data left the organization or an agent acted harmfully) triage within 1 hour and containment within 4 hours; High triage within 4 hours and containment within 24 hours; Medium and Low triage within 1 business day and handled in the next operations review (weekly in pilots, monthly in production, per section 04); root cause review within 10 business days for Critical and High.

**Compliance (US5)**

- **FR-017**: The guidance MUST describe audit, retention, and eDiscovery for Copilot and Cowork interactions and created content, data residency commitments and their limits, and model provider, web search grounding, and Cowork browsing settings that affect data handling, with status and verification date. The North Star default, adjustable, keeps web search grounding, Anthropic models, and Cowork browsing on with documented controls (DLP for sensitive prompts in web search, browsing under device and browsing policies); turning a setting off, including for regulated business units, MUST require a specific documented reason (regulatory, contractual, or data residency obligation, or a verified risk) approved by the AI council, not preference.
- **FR-018**: The guidance MUST provide a regulatory and privacy mapping structure (obligation, Microsoft capability, organization responsibility, evidence, owner) with example rows for the EU AI Act, GDPR, ISO/IEC 42001, and the NIST AI Risk Management Framework, covering common obligations such as privacy impact assessment, record retention, legal hold, data residency, and AI transparency and risk management. Every row MUST be labeled as an example, legal interpretation is the organization's responsibility, and no legal advice is given.

**Cross-section integration (US1–US6)**

- **FR-019**: Security KPIs introduced by this guidance MUST be defined in, or linked to, the measurement section's KPI table, preferring extensions of the existing SEC-L and SEC-O definitions over new KPI ids.
- **FR-020**: The roadmap section's stage table MUST stay the single home of stage controls and gate criteria. Each stage's exit criteria MUST gain a short "Security evidence:" clause (about 3–12 words, alongside the existing "Cost evidence:" and "Governance evidence:" clauses), and the existing mandatory-control wording MUST be aligned with the security baseline; no new columns are added. The security guidance MUST explain how to produce each security evidence item and link to the roadmap rather than restating gate criteria.
- **FR-021**: The guidance MUST update the appendix registers (glossary, source register, diagram index, decision log, traceability, revalidation checklist) and record divergences from earlier statements in the decision log.
- **FR-022**: The guidance MUST resolve the deferred entries pointing to section 05 that fall within its scope: "control configuration detail" (four section 04 pages) and the site-owner remediation process (section 04). "Spending policy templates for regulated business units" (section 03) MUST be resolved in section 05 as a short security pattern for regulated business units (scope, Cowork access, limits, models, approvals; cost mechanics stay in section 03), and the section 03 deferred entry MUST point to it. "Network, proxy, and identity configuration runbooks" (section 08) stays deferred with its target re-pointed to 08-integration-workflows. "Threat model and red-team scenarios" (to section 06) and "tenant-specific label taxonomy and DLP policy catalog" (to the appendix) stay deferred. No deferred entry may be orphaned.

**Responsible AI (US6)**

- **FR-023**: The guidance MUST describe the responsible AI practice: shared responsibility between Microsoft and the organization, principles (Microsoft's six responsible AI principles, fairness, reliability and safety, privacy and security, inclusiveness, transparency, and accountability, as the North Star default, adjustable), a use-case impact assessment scaled by risk tier (Low: a 5-question maker self-check covering purpose, data, affected people, human review, and misuse; Medium: a short assessment form covering purpose, affected people, potential harms, mitigations, transparency, and monitoring owner, reviewed by the platform owner; High: the full impact assessment, independently reviewed by the security and compliance reviewer before the AI council decides), human oversight for Cowork actions (the documented built-in approval of sensitive actions, the per-conversation scope of "Don't ask again", and the enforceable controls that protect High-tier scenarios), transparency to users, and monitoring of quality and harms, consistent with the Prohibited category and the High-tier evidence defined in section 04.

**Verification and confidentiality**

- **FR-024**: All product and licensing claims MUST be verified against official Microsoft sources (Microsoft Learn preferred), cited in the source register, and labeled with status and verification date where preview, limited, or changing. Copilot Studio MUST NOT be used as a design basis, and no customer-specific information, tenant identifiers, or legal advice MUST be included.

### Key Entities *(include if feature involves data)*

- **Security control**: a control in the baseline; attributes: layer, name, enforcing Microsoft capability, owner role, minimum risk tier, required maturity stage, status and verification date, license needed (E5 baseline or additional license) and E3 fallback where applicable.
- **Tier control set**: the additional controls and security evidence required for Medium and High tiers; references the risk tier defined in section 04.
- **Compensating control**: a control that covers a documented product gap (for example a Purview capability not supported for Cowork); attributes: gap, status and date, compensating measure, owner, review trigger.
- **Threat scenario**: an AI-specific threat; attributes: description, affected experience (Copilot, Cowork, agent, plugin), preventive control, detection capability, containment action, evidence source.
- **AI incident**: an event handled by the incident process; attributes: severity (Critical, High, Medium, Low), triage and containment targets, containment action, evidence, owner, root cause review date, lessons learned.
- **Compliance obligation mapping**: an obligation mapped to Microsoft capability, organization responsibility, evidence, and owner.
- **Responsible AI impact assessment**: per use case; depth by tier (Low self-check, Medium short form, High full assessment); attributes: purpose, data, affected people, potential harms, mitigations, human oversight design, transparency, monitoring owner, reviewer, tier.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A security and compliance reviewer produces a pilot readiness control baseline (controls, enforcing capability, owner, status) for a sample tenant in under 60 minutes using only the security guidance.
- **SC-002**: For ten sample controls, a reader finds the layer, enforcing capability, owner role, and minimum risk tier, with 10 of 10 correct.
- **SC-003**: For eight sample AI threat scenarios, a reader names the preventive control, detection capability, and containment action, with at least 7 of 8 correct.
- **SC-004**: 100% of documented Purview capability gaps for Cowork are listed with status, date, and a compensating control.
- **SC-005**: For a sample High-tier Cowork scenario, a reader completes a responsible AI impact assessment outline covering all required elements in under 30 minutes.
- **SC-006**: 100% of product and licensing claims in section 05 cite an official source with a verification date; 0 unlabeled preview or changing claims remain.
- **SC-007**: 100% of pages in section 05 meet the foundation conventions, carry both diagram tiers in the reference style, pass the documentation validator with 0 failures, and either stay within 900 words or record a justification.
- **SC-008**: A first-time reader finds the right security page for five sample questions (for example "which controls must be on before the pilot", "how do we fix oversharing", "which admin role manages agents", "what do we do if an agent is compromised", "what does a High-tier use case need for responsible AI") from the section overview in under 5 minutes.
- **SC-009**: The deferred entries in scope are resolved, out-of-scope entries are re-pointed where needed, and no deferred entry pointing to section 05 is orphaned.
- **SC-010**: For a sample Critical AI incident (an agent sends sensitive data externally), a responder using only the incident guidance names the containment actions that meet the 4-hour containment target and the evidence to collect, with all steps executable through documented Microsoft controls.
- **SC-011**: Every maturity stage in the roadmap stage table has a "Security evidence:" clause, and the security guidance explains how to produce each item without restating gate criteria.
- **SC-012**: For a sample rollout wave, a reviewer using only the data protection guidance decides whether the wave can start by applying the wave closure criterion, with the same outcome as the worked example.

## Assumptions

- Commercial cloud is assumed; government and sovereign cloud differences are labeled as caveats, not designed.
- Section 04 remains the single home for decision rights, risk tier criteria, approvers, forums, and the exception process; section 05 links to it and only adds controls and evidence per tier.
- Section 03 remains the single home for licensing. The security baseline assumes Microsoft 365 E5 plus Microsoft 365 Copilot (Premium); section 05 lists the required baseline licenses in a short note, labels controls that need E5 or an additional license (for example Microsoft Agent 365, Microsoft Entra ID Governance), gives E3 fallbacks, and links to section 03.
- Microsoft Purview, Microsoft Entra, Microsoft Defender, Microsoft Agent 365, and SharePoint Advanced Management are covered where they secure or evidence Copilot and Cowork, plus a short subsection on limiting sensitive data flowing to non-Microsoft AI apps; their general configuration beyond that, and a full shadow AI program, are out of scope.
- Responsible AI guidance builds on Microsoft's published responsible AI principles and transparency documentation; the six principles are the North Star default, adjustable, and organizations may adapt them.
- Regulatory mapping names the EU AI Act, GDPR, ISO/IEC 42001, and the NIST AI Risk Management Framework as examples only; it is not legal advice, and the organization interprets its own obligations.
- North Star defaults (for example the incident response targets per severity) are labeled "North Star default, adjustable" and are not Microsoft guidance.
- The existing validator, reference diagram helper, icon sets, and appendix registers from features 001 to 003 are reused; the `length-justification` rule from feature 003 applies.
- The researcher's draft in `docs/reference/` may be used as input only; official sources win where they differ.
